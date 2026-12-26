#!/usr/bin/env python3
"""Read WoW: Forever quest data from a QuestieDB checkout, as text: nothing in the checkout is executed.

QuestieDB (https://github.com/Questie/QuestieDB) keeps its data as Lua tables in layers, each correcting the
one before. This module parses those tables and applies the layers in QuestieDB's own order.
"""

from __future__ import annotations

import concurrent.futures
import hashlib
import pathlib
import pickle
import re

TOKEN = re.compile(
    r"""(?P<skip>\s+|--\[\[.*?\]\]|--[^\n]*)
  | (?P<str>"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*')
  | (?P<num>0[xX][0-9a-fA-F]+|\d+\.?\d*(?:[eE][+-]?\d+)?|\.\d+)
  | (?P<name>[A-Za-z_]\w*)
  | (?P<op>\.\.|==|~=|[{}\[\]()=,;.+\-*/:<>\#%])""",
    re.VERBOSE | re.DOTALL,
)
ESCAPES = {"n": "\n", "t": "\t", "r": "\r"}


class LuaTable(dict):
    """A Lua table: positional values under 1, 2, 3, ..."""

    def seq(self) -> list:
        out, i = [], 1
        while i in self:
            out.append(self[i])
            i += 1
        return out


def _unquote(raw: str) -> str:
    return re.sub(r"\\(.)", lambda m: ESCAPES.get(m.group(1), m.group(1)), raw[1:-1], flags=re.DOTALL)


class Parser:
    """Parse one Lua expression. Names are looked up in `symbols`; unknown ones become None."""

    def __init__(self, text: str, pos: int, symbols: dict):
        self.text, self.pos, self.symbols = text, pos, symbols
        self.kind = self.val = None
        self.advance()

    def advance(self) -> None:
        while True:
            m = TOKEN.match(self.text, self.pos)
            if not m:
                if self.pos >= len(self.text):
                    self.kind, self.val = "eof", ""
                    return
                line = self.text.count("\n", 0, self.pos) + 1
                raise ValueError(f"line {line}: cannot read {self.text[self.pos:self.pos + 30]!r}")
            self.pos = m.end()
            if m.lastgroup != "skip":
                self.kind, self.val = m.lastgroup, m.group()
                return

    def expect(self, value: str) -> None:
        if self.val != value:
            line = self.text.count("\n", 0, self.pos) + 1
            raise ValueError(f"line {line}: expected {value!r}, got {self.val!r}")
        self.advance()

    def expr(self):
        left = self.unary()
        while self.kind == "op" and self.val in ("+", "-", "*", ".."):
            op = self.val
            self.advance()
            right = self.unary()
            if left is None or right is None:
                left = None
            elif op == "..":
                left = f"{left}{right}"
            else:
                left = left + right if op == "+" else left - right if op == "-" else left * right
        return left

    def unary(self):
        if self.val == "-" and self.kind == "op":
            self.advance()
            value = self.unary()
            return None if value is None else -value
        kind, val = self.kind, self.val
        if kind == "op" and val == "{":
            return self.table()
        if kind == "op" and val == "(":
            self.advance()
            value = self.expr()
            self.expect(")")
            return self.chain(value)
        self.advance()
        if kind == "str":
            return _unquote(val)
        if kind == "num":
            return int(val, 0) if re.fullmatch(r"0[xX].*|\d+", val) else float(val)
        if kind == "name":
            if val in ("nil", "true", "false"):
                return {"nil": None, "true": True, "false": False}[val]
            return self.chain(self.symbols.get(val))
        raise ValueError(f"unexpected {val!r}")

    def chain(self, value):
        while self.kind == "op" and self.val in (".", "[", "(", ":"):
            op = self.val
            self.advance()
            if op in (".", ":"):
                key = self.val
                self.advance()
                value = value.get(key) if isinstance(value, dict) else None
            elif op == "[":
                key = self.expr()
                self.expect("]")
                value = value.get(key) if isinstance(value, dict) else None
            else:
                args = []
                while self.val != ")":
                    args.append(self.expr())
                    if self.val == ",":
                        self.advance()
                self.expect(")")
                value = args[0] if args else None  # l10n("text") is its text
        return value

    def table(self) -> LuaTable:
        self.expect("{")
        out, index = LuaTable(), 1
        while self.val != "}" or self.kind != "op":
            if self.kind == "op" and self.val == "[":
                self.advance()
                key = self.expr()
                self.expect("]")
                self.expect("=")
                value = self.expr()
                if key is not None:
                    out[key] = value
            else:
                mark = (self.pos, self.kind, self.val)
                named = False
                if self.kind == "name":
                    self.advance()
                    named = self.kind == "op" and self.val == "="
                if named:
                    self.advance()
                    out[mark[2]] = self.expr()
                else:
                    self.pos, self.kind, self.val = mark
                    value = self.expr()
                    if value is not None:
                        out[index] = value
                    index += 1
            if self.kind == "op" and self.val in (",", ";"):
                self.advance()
        self.expect("}")
        return out


def parse_after(text: str, marker: str, symbols: dict, start: int = 0):
    """The table that follows the first match of `marker` (a regex), or None."""
    m = re.compile(marker).search(text, start)
    return Parser(text, m.end(), symbols).expr() if m else None


class KeyNames(dict):
    """questKeys.name -> 'name', so rows read by field name and *_add / *_remove stay visible."""

    def get(self, key, default=None):  # noqa: D102
        return key


RACES = {
    "NONE": 0, "HUMAN": 1, "ORC": 2, "DWARF": 4, "NIGHT_ELF": 8, "UNDEAD": 16, "TAUREN": 32, "GNOME": 64,
    "TROLL": 128, "GOBLIN": 256, "SKYBORNE_ALLIANCE": 1 << 32, "SKYBORNE_HORDE": 1 << 33,
}
RACES["ALL_ALLIANCE"] = 1 + 4 + 8 + 64 + (1 << 32)
RACES["ALL_HORDE"] = 2 + 16 + 32 + 128 + (1 << 33)
CLASSES = {
    "NONE": 0, "WARRIOR": 1, "PALADIN": 2, "HUNTER": 4, "ROGUE": 8, "PRIEST": 16, "SHAMAN": 64, "MAGE": 128,
    "WARLOCK": 256, "DRUID": 1024, "ALL_CLASSES": 1503,
}


def load_symbols(root: pathlib.Path) -> dict:
    enum = root / "src/corrections/enum"
    read = lambda name: (enum / name).read_text(encoding="utf-8")  # noqa: E731
    get = lambda name, key: parse_after(read(name), rf"constants\.{key}\s*=\s*", {}) or {}  # noqa: E731
    quest_db = {
        "questKeys": KeyNames(), "npcKeys": KeyNames(), "itemKeys": KeyNames(), "objectKeys": KeyNames(),
        "raceKeys": RACES, "classKeys": CLASSES, "sortKeys": get("quests.lua", "sortKeys"),
        "specialFlags": get("quests.lua", "specialFlags"), "questFlags": get("quests.lua", "questFlags"),
        "factionIDs": get("factions.lua", "factionIDs"), "npcRanks": {"NORMAL": 0, "ELITE": 1, "RAREELITE": 2, "BOSS": 3, "RARE": 4},
        "npcFlags": get("npcs.lua", "npcFlags"), "itemClasses": {},
    }
    zones = {"zoneIDs": get("zones.lua", "zoneIDs")}
    professions = {
        name: parse_after(read("professions.lua"), rf"constants\.{name}\s*=\s*", {}) or {}
        for name in ("professionKeys", "specializationKeys", "rankNames")
    }
    symbols = {"QuestieDB": quest_db, "ZoneDB": zones, "QuestieProfessions": professions, "l10n": None}
    symbols.update(quest_db)
    symbols.update(zones)
    symbols.update(
        raceIDs=RACES, classIDs=CLASSES, profKeys=professions["professionKeys"],
        specKeys=professions["specializationKeys"], rankKeys=professions["rankNames"],
    )
    return symbols


FOREVER = "src/corrections/Forever"
STATIC = r":Load\(\).*?\n\s*return\s*"
ENTITIES = {
    "quest": ("Quest", "quest"), "npc": ("Npc", "npc"), "object": ("Object", "object"), "item": ("Item", "item"),
}


def layer_specs(kind: str, faction: str) -> list[tuple[str, str]]:
    """(file, regex before the table) for each correction layer, lowest priority first."""
    title = ENTITIES[kind][0]
    legacy = {"npc": "classicNPCFixes"}.get(kind, f"classic{title}Fixes")
    prefix = {"npc": "NPC"}.get(kind, title)
    var = kind
    specs = [(f"{FOREVER}/legacy/{legacy}.lua", STATIC)]
    if kind == "quest":
        specs.append((f"{FOREVER}/legacy/classicQuestReputationFixes.lua", STATIC))
    if kind == "item":
        specs.append((f"{FOREVER}/legacy/itemStartFixes.lua", r":LoadAutomaticQuestStarts\(\).*?\n\s*return\s*"))
    specs.append((f"{FOREVER}/generated/foreverBase{title}.lua", STATIC))
    specs.append((f"{FOREVER}/traces/forever{title}Traces.lua", STATIC))
    if kind == "quest":
        specs.append((f"{FOREVER}/traces/foreverQuestRelationTraces.lua", STATIC))
    specs.append((f"{FOREVER}/forever{prefix}Fixes.lua", STATIC))
    by_faction = rf"local\s+{var}Fixes{faction}\s*=\s*"
    specs.append((f"{FOREVER}/legacy/{legacy}.lua", by_faction))
    if kind == "quest":
        specs.append((f"{FOREVER}/traces/foreverQuestDynamicTraces.lua", by_faction))
    specs.append((f"{FOREVER}/forever{prefix}Fixes.lua", by_faction))
    return specs


def _parse_job(job):
    """Parse one table, or reuse the copy in the cache folder if neither the file nor this parser changed."""
    root, path, marker, cache = job
    if not cache:
        return _parse(pathlib.Path(root), path, marker)
    names = sorted((pathlib.Path(root) / "src/corrections/enum").glob("*.lua"))  # the constants the tables use
    source = b"".join(f.read_bytes() for f in (pathlib.Path(root) / path, pathlib.Path(__file__), *names))
    entry = pathlib.Path(cache) / f"{hashlib.sha256(source + marker.encode()).hexdigest()}.pickle"
    if entry.is_file():
        return pickle.loads(entry.read_bytes())
    value = _parse(pathlib.Path(root), path, marker)
    entry.write_bytes(pickle.dumps(value, protocol=4))
    return value


def _parse(root: pathlib.Path, path: str, marker: str):
    text = (root / path).read_text(encoding="utf-8")
    if marker == "RAW":
        keys = parse_after(text, r"QuestieDB\.\w+Keys\s*=\s*", {})
        data = parse_after(text, r"QuestieDB\.\w+Data\s*=\s*\[\[\s*return\s*", {})
        names = {index: name for name, index in keys.items()}
        return {eid: {names[i]: v for i, v in row.items() if i in names} for eid, row in data.items()}
    return parse_after(text, "(?s)" + marker, load_symbols(root))


def _merge_add(old, new):
    if not isinstance(old, dict) or not old:
        return new
    if not isinstance(new, dict):
        return old
    listlike = all(isinstance(k, int) for k in new) and not any(isinstance(v, dict) for v in new.values())
    if listlike:
        out, have = LuaTable(old), list(old.values())
        nxt = max((k for k in old if isinstance(k, int)), default=0) + 1
        for value in new.values():
            if value not in have:
                out[nxt] = value
                nxt += 1
        return out
    out = LuaTable(old)
    for key, value in new.items():
        out[key] = _merge_add(old.get(key), value)
    return out


def _remove(old, gone):
    if not isinstance(old, dict) or not isinstance(gone, dict):
        return old
    if any(isinstance(v, dict) for v in gone.values()):
        out = LuaTable(old)
        for key, value in gone.items():
            if key in out:
                out[key] = _remove(out[key], value)
        return out
    return _dense([v for v in old.values() if v not in gone.values()])


def _dense(values) -> LuaTable:
    return LuaTable({i: v for i, v in enumerate(values, 1)})


# Fields whose top level is a plain list of rows, so *_add appends rows instead of merging groups.
ROW_FIELDS = {"reputationReward", "extraObjectives", "requiredRanks"}
# Fields grouped by zone or by kind, whose second level is a list of rows.
GROUP_ROWS = {"spawns", "waypoints", "objectives"}


def _append(old, new):
    out = list((old or {}).values())
    out += [v for v in new.values() if v not in out]
    return _dense(out)


def apply_layer(rows: dict, layer: dict) -> None:
    for eid, fields in (layer or {}).items():
        if not isinstance(fields, dict):
            continue
        row = rows.setdefault(eid, {})
        for key, value in fields.items():
            if not isinstance(key, str):
                continue
            if key.endswith("_add"):
                name = key[:-4]
                if value is None:
                    continue
                old = row.get(name) or LuaTable()
                if name in ROW_FIELDS:
                    row[name] = _append(old, value)
                elif name in GROUP_ROWS:
                    merged = LuaTable(old)
                    for group, extra in value.items():
                        merged[group] = _append(old.get(group), extra)
                    row[name] = merged
                else:
                    row[name] = _merge_add(old, value)
            elif key.endswith("_remove"):
                name = key[:-7]
                if value is None:
                    continue
                old = row.get(name)
                if name in GROUP_ROWS and isinstance(old, dict):
                    merged = LuaTable(old)
                    for group, gone in value.items():
                        merged[group] = _dense([v for v in (old.get(group) or {}).values() if v not in gone.values()])
                    row[name] = merged
                elif name in ROW_FIELDS and isinstance(old, dict):
                    row[name] = _dense([v for v in old.values() if v not in value.values()])
                else:
                    row[name] = _remove(old, value)
            elif isinstance(value, dict) and not value:
                row.pop(key, None)  # {} deletes the field
            else:
                row[key] = value


def load(root: pathlib.Path, factions=("Horde", "Alliance"), cache: pathlib.Path | None = None) -> dict:
    """{faction: {'quest'|'npc'|'object'|'item': {id: {field: value}}}}, plus 'zones', 'xp' and 'dungeons'."""
    root = pathlib.Path(root)
    cache_dir = str(cache) if cache else ""
    jobs: dict[tuple, None] = {}
    for kind, (title, _) in ENTITIES.items():
        jobs[(str(root), f"data/Forever/forever{title}DB.lua", "RAW", cache_dir)] = None
        for faction in factions:
            for path, marker in layer_specs(kind, faction):
                jobs[(str(root), path, marker, cache_dir)] = None
    ordered = sorted(jobs, key=lambda j: -(root / j[1]).stat().st_size)
    with concurrent.futures.ProcessPoolExecutor(max_workers=2) as pool:
        parsed = dict(zip(ordered, pool.map(_parse_job, ordered)))

    out: dict = {}
    for faction in factions:
        out[faction] = {}
        for kind, (title, _) in ENTITIES.items():
            raw = parsed[(str(root), f"data/Forever/forever{title}DB.lua", "RAW", cache_dir)]
            rows = {eid: dict(row) for eid, row in raw.items()}
            for path, marker in layer_specs(kind, faction):
                apply_layer(rows, parsed[(str(root), path, marker, cache_dir)])
            out[faction][kind] = rows

    xp: dict = {}
    for name in ("xpDB-classic.lua", "xpDB-traces.lua"):
        text = (root / "support/Forever/QuestXP" / name).read_text(encoding="utf-8")
        for m in re.finditer(r"^\s*(?:QuestXP\.db)?\[(\d+)\]\s*=\s*\{(\d+),\s*(\d+)\}", text, re.MULTILINE):
            xp[int(m.group(1))] = (int(m.group(2)), int(m.group(3)))
    out["xp"] = xp

    zones_dir = root / "support/Forever/Zones"
    symbols = load_symbols(root)
    text = (zones_dir / "uiMapIdToAreaId.lua").read_text(encoding="utf-8")
    maps = parse_after(text, r"uiMapIdToAreaIdOverride\s*=\s*\[\[\s*return\s*", {})
    out["area_to_map"] = {area: uimap for uimap, area in maps.items()}
    text = (zones_dir / "subZoneToParentZone.lua").read_text(encoding="utf-8")
    out["parent"] = dict(parse_after(text, r"subZoneToParentZoneOverride\s*=\s*\[\[\s*return\s*", {}))
    base = re.search(r"subZoneToParentZone\s*=\s*(?:\[\[\s*return\s*)?(?=\{)", text)
    if base:
        merged = dict(Parser(text, base.end(), {}).expr())
        merged.update(out["parent"])
        out["parent"] = merged
    text = (zones_dir / "dungeons.lua").read_text(encoding="utf-8")
    out["dungeons"] = {}
    for m in re.finditer(r'^\s*\[(\d+)\]\s*=\s*(?=\{")', text, re.MULTILINE):
        body = text[m.end():text.index("\n", m.end())]
        if "isHorde" in body:
            continue
        out["dungeons"][int(m.group(1))] = Parser(body, 0, {}).expr()
    out["zoneIDs"] = symbols["zoneIDs"]
    return out
