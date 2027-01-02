#!/usr/bin/env python3
"""Validate plain-text RestedXP (#forever) guide files and the fga-guides and fga-market addons."""

from __future__ import annotations

import pathlib
import re
import shutil
import subprocess
import sys

from audience import people

sys.dont_write_bytecode = True

ROOT = pathlib.Path(__file__).resolve().parent.parent
GUIDES_DIR = ROOT / "guides"
ADDON_DIR = ROOT / "fga-guides"
TOC_FILE = ADDON_DIR / "fga-guides.toc"
MARKET_DIR = ROOT / "fga-market"
MARKET_TOC = MARKET_DIR / "fga-market.toc"

VALID_ZONES = {
    "Mulgore",
    "Durotar",
    "Tirisfal Glades",
    "Elwynn Forest",
    "Dun Morogh",
    "Teldrassil",
    "Darnassus",
    "Thunder Bluff",
    "Orgrimmar",
    "Undercity",
    "Stormwind City",
    "Ironforge",
    "The Barrens",
    "Silverpine Forest",
    "Westfall",
    "Loch Modan",
    "Darkshore",
    "Alterac Mountains",
    "Azshara",
    "Redridge Mountains",
    "Duskwood",
    "Wetlands",
    "Hillsbrad Foothills",
    "Stonetalon Mountains",
    "Ashenvale",
    "Thousand Needles",
    "Desolace",
    "Arathi Highlands",
    "Stranglethorn Vale",
    "Dustwallow Marsh",
    "Badlands",
    "Swamp of Sorrows",
    "Tanaris",
    "Feralas",
    "The Hinterlands",
    "Searing Gorge",
    "Blasted Lands",
    "Un'Goro Crater",
    "Felwood",
    "Burning Steppes",
    "Western Plaguelands",
    "Eastern Plaguelands",
    "Winterspring",
    "Silithus",
    "Moonglade",
    "Deadwind Pass",
    # New in WoW: Forever, by map ID
    "2521",  # Zephras Isle
    "2482",  # Mount Hyjal
    "2524",  # Darkspear Islands
    "2548",  # Riverglades
    "2652",  # Shen'dralas
}

VALID_SKILLS = {
    "alchemy",
    "blacksmithing",
    "enchanting",
    "engineering",
    "leatherworking",
    "tailoring",
    "herbalism",
    "mining",
    "skinning",
    "firstaid",
    "cooking",
    "fishing",
    "lockpicking",
}

# Folders of generated questing guides, whose quests must run accept -> objectives -> turn in.
ROUTED = ("zones", "dungeons")

ARGUMENTS = {
    ".accept": r"\d+(,1)? >>.+",  # with ",1" it only looks whether the quest is in the log: check_ready
    ".complete": r"-?\d+,[1-9]\d*",
    ".turnin": r"(\d+|-\d+(,1)?) >>.+",
    ".xp": r"[1-9]\d?|<[1-9]\d?,1",
    ".maxlevel": r"[1-5]?\d",
    ".isOnQuest": r"\d+(,\d+)*",
    ".isQuestTurnedIn": r"\d+(,\d+)*",
}

AUTOCOMPLETE_CMDS = (
    ".skill ",
    ".maxskill ",
    ".collect ",
    ".accept ",
    ".turnin ",
    ".complete ",
    ".zone ",
    ".fly ",
    ".train ",
    ".xp ",
)


def find_luac() -> str | None:
    """Prefer a Lua 5.1 compiler: WoW runs Lua 5.1, and newer luac accepts syntax it rejects."""
    for name in ("luac5.1", "luac"):
        path = shutil.which(name)
        if path:
            return path
    return None


def luac_syntax_errors(luac_bin: str, lua_path: pathlib.Path) -> list[str]:
    # One file per call: luac 5.4.4 crashes when given several files with -p.
    res = subprocess.run([luac_bin, "-p", str(lua_path)], capture_output=True, text=True, check=False)
    if res.returncode != 0:
        return [f"{lua_path}: Lua syntax error: {res.stderr.strip()}"]
    return []


def extract_faction(tag: str | None) -> str | None:
    if not tag:
        return None
    tokens = tag.split()
    if "Horde" in tokens:
        return "Horde"
    if "Alliance" in tokens:
        return "Alliance"
    return None


ENEMY_CAPITALS = {"horde": {"Stormwind City", "Ironforge", "Darnassus"}, "alliance": {"Orgrimmar", "Undercity", "Thunder Bluff"}}


def check_capitals(path, lines: list[str]) -> list[str]:
    """Zone guides never send anybody into a capital of the other faction. Some dungeons do have their door there."""
    theirs = ENEMY_CAPITALS.get(path.parent.parent.name, set()) if path.parent.name == "zones" else set()
    return [
        f"{path}:{n}: leads into {m[1]}" for n, line in enumerate(lines, 1)
        if (m := re.match(r"\s*\.goto ([^,]+),", line)) and m[1] in theirs
    ]


def check_audience(path, lines: list[str]) -> list[str]:
    """Steps for everybody have something for everybody, and nobody is told to enter a dungeon they are in."""
    errors = []
    within: dict[tuple[str, str], str] = {}  # race and class -> the dungeon they are in
    steps = "\n".join(line.strip() for line in lines).split("\nstep")[1:]
    taken: set[int] = set()  # the quests accepted so far that need nothing from another guide
    for idx, step in enumerate(steps, 1):
        head, *body = step.split("\n")
        shared = "<<" not in head
        quests = [line for line in body if re.match(r"\.(accept|turnin) ", line)]
        sure = [line for line in quests if not line.startswith(".turnin -")]
        if shared and len(sure) < len(quests) and sure and all("<<" in line for line in sure) and not any(
            line.startswith((".isOnQuest", ".complete")) for line in body
        ):
            errors.append(f"{path}: step {idx}: shown to everybody, but only some can do anything there")
        enter = next((m[1] for line in body if (m := re.match(r">>\|cRXP_WARN_Enter (.+) with a group\|r", line))), None)
        if enter and "zones" in pathlib.Path(path).parts:
            errors.append(f"{path}: step {idx}: a zone guide enters {enter}")
        who = people(() if shared else head.partition("<<")[2].strip().split("/"))
        if enter and all(within.get(one) == enter for one in who):
            errors.append(f"{path}: step {idx}: says to enter {enter} right after a step inside")
        still = any(line.startswith(">>|cRXP_WARN_Still inside ") for line in body)
        # every step checks the log for what the player skipped; one for who did something in another guide counts for nobody
        needs = [{int(q) for q in re.findall(r"\d+", line)} for line in body if line.startswith((".isOnQuest", ".isQuestTurnedIn"))]
        conditional = any(line.startswith("*Only if you have done") for line in body) or any(not quests & taken for quests in needs)
        if not conditional:
            taken |= {int(m[1]) for line in body if (m := re.match(r"\.accept (\d+) ", line))}
        if enter and not conditional:
            within |= dict.fromkeys(who, enter)
        elif not enter and not still and not any(line.startswith((">>|cRXP_WARN_Along the way", ">>|cRXP_WARN_On the way", ">>|cRXP_WARN_Before you leave")) for line in body):
            within = {one: name for one, name in within.items() if one not in who}
    return errors


# Trips into a dungeon, and into the caves before its portal, that a guide can't do without. All others take one.
# Raise a number only after checking in the quest data that the extra trip is forced.
RUNS = {
    ("alliance", "Blackrock Depths"): 2, ("alliance", "Blackrock Spire"): 2, ("alliance", "Scholomance"): 4,
    ("alliance", "Stratholme"): 3, ("horde", "Uldaman"): 2, ("horde", "Blackrock Depths"): 3,
    ("horde", "Blackrock Spire"): 4, ("horde", "Scholomance"): 4, ("horde", "Stratholme"): 3,
}
CAVES = {("alliance", "Gnomeregan"): 2, ("alliance", "Uldaman"): 2}
CLASSES = ("Warrior", "Paladin", "Hunter", "Rogue", "Priest", "Shaman", "Mage", "Warlock", "Druid")
NOT_AN_EVENT = ("Kill", "Talk", "Go to", "Open", "Get", "Buy", "Bring", "Use", "Click", "You ")


def split_steps(lines: list[str]) -> list[tuple[str, list[str]]]:
    """Each step's class or race tag and its lines."""
    steps = "\n".join(line.strip() for line in lines).split("\nstep")[1:]
    return [(head, body.split("\n")) for head, _, body in (step.partition("\n") for step in steps)]


def quest_names(lines: list[str]) -> dict[str, int]:
    found = (re.match(r"\s*\.accept (\d+) >>Accept (.+?)(?: \(level \d+\))?(?: <<.*)?$", line) for line in lines)
    return {m[2]: int(m[1]) for m in found if m}


def told(line: str, names) -> tuple[str, list[str]]:
    """What an instruction says, and the quests it is for. Some of the names have a comma themselves."""
    match = re.fullmatch(r">>(.*) \((.+)\)", line)
    if not match or line.startswith(">>|cRXP_WARN_"):
        return "", []
    titles, parts = [], match[2].split(", ")
    while parts:
        size = next((n for n in range(len(parts), 1, -1) if ", ".join(parts[:n]) in names), 1)
        titles.append(", ".join(parts[:size]))
        parts = parts[size:]
    return match[1], titles


def check_escorts(path, lines: list[str]) -> list[str]:
    """An escort starts on accepting the quest, so nothing for another quest comes in between."""
    from generate_quest_guides import ESCORT, ESCORTS

    errors, accepted, seen = [], {}, set()
    steps, names = split_steps(lines), quest_names(lines)
    for idx, (_, body) in enumerate(steps):
        for line in body:
            accepted |= {name: (idx, quest) for name, quest in quest_names([line]).items()}
            text, titles = told(line, names)
            for title in titles:
                start, quest = accepted.get(title, (idx, 0))
                escort = quest in ESCORTS or (ESCORT.search(text) and not text.startswith(NOT_AN_EVENT))
                if not quest or not escort or quest in seen or text.startswith("You already carry"):
                    continue
                seen.add(quest)
                between = {t for _, other in steps[start + 1 : idx] for row in other for t in told(row, names)[1]} - {title}
                stops = [row for _, other in steps[start + 1 : idx] for row in other if row.startswith((".accept", ".turnin"))]
                if between or stops:
                    errors.append(f"{path}: step {idx + 1}: the escort of {title} doesn't come right after accepting it")
    return errors


def trips(steps: list[tuple[str, list[str]]], there) -> int:
    """The most separate visits any class makes to where `there` says a step is."""
    most = 0
    for name in CLASSES:
        visits, inside = 0, False
        for head, body in steps:
            tags = set(re.findall(r"\w+", head)) & set(CLASSES)
            if tags and name not in tags:
                continue
            here = there(body)
            if here is None:
                continue
            visits += here and not inside
            inside = here
        most = max(most, visits)
    return most


def check_trips(path, lines: list[str]) -> list[str]:
    """Nobody is sent into a dungeon, or the caves before its portal, more often than needed."""
    path = pathlib.Path(path)
    title = next((m[1] for line in lines if (m := re.match(r"#displayname (.+?) \(from", line.strip()))), None)
    if path.parent.name != "dungeons" or not title:
        return []
    key, steps, errors = (path.parent.parent.name, title), split_steps(lines), []
    where = lambda body: next((m.groups() for line in body if (m := re.match(r"\.goto ([^,]+),([\d.]+),([\d.]+)", line))), None)
    is_cave = lambda body: any("outside the instance, before you go in" in line for line in body)
    caves = [where(body) for _, body in steps if is_cave(body)]

    def in_caves(body):
        if is_cave(body):
            return True
        at = where(body)
        close = at and any(at[0] == c[0] and max(abs(float(at[i]) - float(c[i])) for i in (1, 2)) < 5 for c in caves if c)
        return None if close else False  # by the door: neither a visit nor the end of one

    inside = lambda body: None if any(line.startswith("#completewith") for line in body) else any(line.startswith((f">>|cRXP_WARN_Enter {title} with", f">>|cRXP_WARN_Still inside {title}|r", f">>|cRXP_WARN_Before you leave {title}:")) for line in body)
    for what, there, limits in ((title, inside, RUNS), (f"the caves before {title}", in_caves, CAVES)):
        count, limit = trips(steps, there), limits.get(key, 1)
        if count > limit:
            errors.append(f"{path}: goes into {what} {count} times, {limit} at most")
    return errors


def check_tools(path, lines: list[str]) -> list[str]:
    """An item the quest gives to use has its button, and goes with the objective that sounds like it."""
    from generate_quest_guides import NO_TOOLS

    errors, wanted, tools, names, now = [], {}, [], quest_names(lines), {}
    words = lambda text: set(re.findall(r"[\w']{4,}", text.lower())) - {"empty", "filled", "full", "from", "with"}
    for idx, (_, body) in enumerate(split_steps(lines), 1):
        for line in body:
            now |= quest_names([line])  # two quests in a row may have the same name
            text, titles = told(line, names)
            tool = re.search(r"You need \|cRXP_LOOT_([^|]+)\|r for this, which the quest gives you", text)
            loot = re.findall(r"\|cRXP_LOOT_([^|]+)\|r", text[: tool.start()] if tool else text)
            for title in titles:
                wanted.setdefault((title, now.get(title)), set()).update(set(loot) - NO_TOOLS)
                if tool:
                    tools.append((idx, (title, now.get(title)), tool[1], loot))
            if tool and not any(row.startswith(".use ") for row in body):
                errors.append(f"{path}: step {idx}: {tool[1]} has no .use")
    for idx, quest, tool, loot in tools:
        fitting = {item for item in wanted[quest] if words(item) & words(tool)}
        if fitting and not fitting & set(loot):
            errors.append(f"{path}: step {idx}: {tool} belongs to {', '.join(sorted(fitting))} ({quest[0]})")
    return errors


def check_quest_order(path: pathlib.Path, text: str) -> list[str]:
    """Quests are accepted first, then done, then turned in. One brought from another guide needs .isOnQuest instead."""
    errors: list[str] = []
    accepted: set[int] = set()
    turned_in: set[int] = set()
    here = {int(q) for q in re.findall(r"^\s*\.accept (\d+) ", text, re.MULTILINE)}  # a check for a skipped quest is no excuse for these
    for idx, step in enumerate(re.split(r"^step\b.*$", text, flags=re.MULTILINE)[1:], 1):
        lines = [line.strip() for line in step.splitlines()]
        brought = {int(q) for line in lines if line.startswith(".isOnQuest ") for q in re.findall(r"\d+", line)}
        for line in lines:
            for command, form in ARGUMENTS.items():
                if line.startswith(command + " ") and not re.fullmatch(form, line[len(command) + 1 :]):
                    errors.append(f"{path}: step {idx}: malformed {line!r}")
            match = re.match(r"\.(accept|complete(?= -?\d)|turnin(?= -?\d)) (-?)(\d+)", line)
            if not match:
                continue
            command, maybe, quest = match.group(1), match.group(2), int(match.group(3))
            where = f"{path}: step {idx}: quest {quest}"
            if command == "accept" and re.match(r"\.accept \d+,1 ", line):
                continue
            if command == "accept":
                if quest in accepted:
                    errors.append(f"{where} is accepted twice")
                if quest in turned_in:
                    errors.append(f"{where} is accepted after its turn-in")
                accepted.add(quest)
                continue
            if quest not in accepted and (quest in here or (quest not in brought and not (command == "turnin" and maybe))):
                errors.append(f"{where} has .{command} before .accept" + ("" if quest in here else ", and no .isOnQuest"))
            if quest in turned_in:
                errors.append(f"{where} has .{command} after it was turned in")
            if command == "turnin":
                turned_in.add(quest)
    return errors


# a quest only some have, in the steps that list what to have
ALSO = r"^\s*\*Also (.+?)(?: \([^()]* only\))?, if (?:you could take it|you have done .*)$"


def check_ready(path: pathlib.Path, text: str) -> list[str]:
    """Before each visit to a dungeon, a step that asks for all the quests it takes, each picked up before it."""
    errors: list[str] = []
    accepted: set[int] = set()
    turned_in: set[int] = set()
    asked: set[int] = set()
    titles = {int(q): name for q, name in re.findall(r"^\s*\.accept (\d+) >>Accept (.+?)(?: \(level \d+\))?(?: <<.*)?$", text, re.MULTILINE)}
    ready = here = ""
    about = re.search(r"^#displayname (.+?)(?: \(from level \d+\))?$", text, re.MULTILINE)  # the guide's own dungeon
    entered: set[str] = set()
    last = 0  # the last step that accepts a quest
    done: list[int] = []  # the steps with an objective
    banner, banner_asks = 0, set()
    for idx, step in enumerate(re.split(r"^(?=step\b)", text, flags=re.MULTILINE)[1:], 1):
        where = f"{path}: step {idx}"
        checks = {int(q) for q in re.findall(r"^\s*\.accept (\d+),1 ", step, re.MULTILINE)}
        have_all = re.search(r"^\s*\+I have all the quests for (.+)$", step, re.MULTILINE)
        if have_all:
            if "dungeons" not in pathlib.Path(path).parts:
                errors.append(f"{where}: says you have all the quests in a guide that isn't for a dungeon")
            banner, banner_asks = idx, checks
            known = set(re.findall(r"^\s*\.accept \d+,1 >>(.+?)(?: <<.*)?$", step, re.MULTILINE))
            known |= set(re.findall(ALSO, step, re.MULTILINE))
            for line in re.findall(r"^\s*\*Next, outside the instance: (.+?)(?: <<.*)?$", step, re.MULTILINE):
                names = sorted(quest_names(text.split("\n")), key=len, reverse=True)
                while name := next((name for name in names if line == name or line.startswith(name + ", ")), ""):
                    if name not in known:
                        errors.append(f"{where}: {name} is next outside, but the step doesn't ask for it")
                    line = line[len(name) + 2 :]
                if line:
                    errors.append(f"{where}: next outside names {line!r}, which the guide never accepts")
            errors += [f"{where}: asks for quest {q}, which can't be in the log here" for q in sorted(checks - accepted | checks & turned_in)]
            continue
        door = re.search(r"^\s*\+Ready to enter (.+)$", step, re.MULTILINE)
        if door:
            if "dungeons" not in pathlib.Path(path).parts:
                errors.append(f"{where}: says ready to enter in a guide that isn't for a dungeon")
            also = set(re.findall(ALSO, step, re.MULTILINE))
            ready, here, asked = door[1], "", checks | {q for q, name in titles.items() if name in also}
            first = ready not in entered and (not about or about[1] == ready)
            if first and checks and banner < last and any(k > last for k in done):
                errors.append(f"{where}: no step after the last pick-up (step {last}) says that you have all the quests")
            if first and banner:
                errors += [f"{where}: asks for quest {q}, which step {banner} (all quests) doesn't" for q in sorted(checks - banner_asks)]
            errors += [f"{where}: asks for quest {q}, which can't be in the log here" for q in sorted(checks - accepted | checks & turned_in)]
            continue
        if checks:
            errors.append(f"{where}: .accept with ,1 outside a step that says ready to enter")
        inside = re.search(r"WARN_(?:Enter|Still inside|Along the way in|On the way in|Before you leave) (.+?)(?: with a group|: get what is still missing)?\|r", step)
        if inside:
            if inside[1] != here and inside[1] != ready:
                errors.append(f"{where}: goes into {inside[1]} without a step before it that says ready to enter")
            here, ready = inside[1], ""
            entered.add(here)
            for q in sorted({int(q) for q in re.findall(r"^\s*\.(?:complete|turnin) -?(\d+)", step, re.MULTILINE)} & accepted - asked):
                errors.append(f"{where}: needs quest {q}, which the step before going in doesn't ask for")
        else:
            ready = ""
            if "<<" not in step.split("\n")[0]:
                here = ""
        new = {int(q) for q in re.findall(r"^\s*\.accept (\d+) ", step, re.MULTILINE)}
        accepted |= new
        last = idx if new else last
        if re.search(r"^\s*(?:\.complete |\+.+ done$)", step, re.MULTILINE):
            done.append(idx)
        if inside:
            asked |= new
        turned_in |= {int(q) for q in re.findall(r"^\s*\.turnin -?(\d+)", step, re.MULTILINE)}
    return errors


def parse_guide(path: pathlib.Path) -> tuple[dict[str, str], list[str]]:
    errors: list[str] = []
    meta: dict[str, str] = {}
    lines = path.read_text(encoding="utf-8").splitlines()

    in_steps = False
    step_idx = 0
    step_lines: list[tuple[int, str]] = []

    def check_step(idx: int, slines: list[tuple[int, str]]) -> None:
        if not slines:
            return
        has_goto = False
        has_autocomplete = False
        for lineno, raw in slines:
            s = raw.strip()
            if not s or s.startswith("--"):
                continue

            opens = len(re.findall(r"\|c[A-Za-z0-9_]+", s))
            closes = len(re.findall(r"\|r", s))
            if opens != closes:
                errors.append(
                    f"{path}:{lineno}: unbalanced color codes ({opens} opens vs {closes} closes)"
                )

            if s == "#completewith next":
                has_autocomplete = True

            if s.startswith(("+", ">>", "*")):
                stripped = re.sub(r"\|c[A-Za-z0-9_]+[^|]*\|r", "", s)
                if re.search(r"::\d+", stripped):
                    errors.append(
                        f"{path}:{lineno}: uncolored Name::NpcID in step text (wrap in |cRXP_FRIENDLY_...|r): {s}"
                    )

            if s.startswith("+") and len(s) > 1:
                has_autocomplete = True

            if s.startswith(".clicknext"):
                target_part = s[len(".clicknext") :].split(">>")[0].strip()
                if not target_part:
                    errors.append(
                        f"{path}:{lineno}: bare .clicknext without target guide name (use +<label> for manual checkboxes)"
                    )
                else:
                    has_autocomplete = True

            if s.startswith(".goto "):
                has_goto = True
                body = s[len(".goto ") :].split(">>")[0].strip()
                parts = [p.strip() for p in body.split(",")]
                if len(parts) < 3:
                    errors.append(f"{path}:{lineno}: invalid .goto syntax: {s}")
                    continue
                zone, x_s, y_s = parts[0], parts[1], parts[2]
                if zone not in VALID_ZONES:
                    errors.append(f"{path}:{lineno}: unknown zone '{zone}' in .goto")
                try:
                    x, y = float(x_s), float(y_s)
                    if not (0.0 <= x <= 100.0 and 0.0 <= y <= 100.0):
                        errors.append(
                            f"{path}:{lineno}: coordinates out of 0..100 range: {x}, {y}"
                        )
                except ValueError:
                    errors.append(f"{path}:{lineno}: non-numeric coordinates: {x_s}, {y_s}")
                if len(parts) >= 4:
                    try:
                        radius = float(parts[3])
                        if radius > 0 and len(parts) == 4:
                            has_autocomplete = True
                        if radius == 0 and len(parts) == 4:
                            errors.append(f"{path}:{lineno}: a waypoint ending in ',0' has no arrow in RestedXP: {s}")
                    except ValueError:
                        errors.append(f"{path}:{lineno}: non-numeric radius: {parts[3]}")

            elif s.startswith(".skill ") or s.startswith(".maxskill "):
                cmd, rest = s.split(" ", 1)
                args = [a.strip() for a in rest.split(">>")[0].split(",")]
                if len(args) < 2:
                    errors.append(f"{path}:{lineno}: invalid {cmd} syntax: {s}")
                else:
                    if args[0] not in VALID_SKILLS:
                        errors.append(f"{path}:{lineno}: invalid skill '{args[0]}'")
                    if not re.fullmatch(r"<?\d+", args[1]):
                        errors.append(f"{path}:{lineno}: invalid skill level '{args[1]}'")
                    if len(args) < 3 or args[2] != "1":
                        has_autocomplete = True

            elif s.startswith((".buy ", ".collect ", ".use ", ".accept ", ".turnin ")):
                cmd, rest = s.split(" ", 1)
                args = [a.strip() for a in rest.split(">>")[0].split(",")]
                if not args or not re.fullmatch(r"-?\d+", args[0]):
                    errors.append(f"{path}:{lineno}: invalid ID in {cmd}: {s}")
                if cmd in (".buy", ".collect") and (len(args) < 2 or not args[1].isdigit()):
                    errors.append(f"{path}:{lineno}: missing/invalid qty in {cmd}: {s}")
                if cmd in (".collect", ".accept", ".turnin"):
                    has_autocomplete = True

            elif any(s.startswith(prefix) for prefix in AUTOCOMPLETE_CMDS):
                has_autocomplete = True

        if not has_goto and not any(raw.strip().startswith("+I have all the quests for ") for _, raw in slines):
            errors.append(f"{path}: step {idx} has no .goto waypoint")
        if not has_autocomplete:
            errors.append(f"{path}: step {idx} has no autocompleting objective")

    errors += check_audience(path, lines)
    errors += check_ready(path, "\n".join(lines))
    errors += check_capitals(pathlib.Path(path), lines)
    if path.parent.name in ROUTED:
        errors += check_escorts(path, lines) + check_trips(path, lines) + check_tools(path, lines)

    for lineno, raw in enumerate(lines, start=1):
        s = raw.strip()
        if not s or s.startswith("--"):
            continue
        if s == "step" or s.startswith("step "):
            if in_steps:
                check_step(step_idx, step_lines)
            in_steps = True
            step_idx += 1
            step_lines = []
            continue
        if not in_steps:
            if s == "#forever":
                meta["forever"] = "true"
            elif s.startswith("#"):
                parts = s[1:].split(" ", 1)
                meta[parts[0]] = parts[1].strip() if len(parts) > 1 else "true"
            elif s.startswith("<<"):
                meta["faction_tag"] = s[2:].strip()
        else:
            step_lines.append((lineno, raw))

    if in_steps:
        check_step(step_idx, step_lines)

    if step_idx == 0:
        errors.append(f"{path}: guide contains no steps")
    if path.parent.name in ROUTED:
        errors += check_quest_order(path, "\n".join(lines))

    faction = extract_faction(meta.get("faction_tag"))
    if faction:
        meta["faction"] = faction

    for req in ("forever", "version", "group", "name", "faction"):
        if req not in meta:
            errors.append(f"{path}: missing required header '{req}'")
    if meta.get("group", "").startswith("+"):
        errors.append(
            f"{path}: #group '{meta['group']}' starts with '+', which RXPGuides hides from Available Guides"
        )
    if "version" in meta and not meta["version"].isdigit():
        errors.append(f"{path}: #version must be an integer, got '{meta['version']}'")

    return meta, errors


def main() -> int:
    if not GUIDES_DIR.is_dir():
        print(f"ERROR: guides directory not found: {GUIDES_DIR}", file=sys.stderr)
        return 1

    files = sorted(GUIDES_DIR.rglob("*.txt"))
    if not files:
        print(f"ERROR: no .txt guide files found in {GUIDES_DIR}", file=sys.stderr)
        return 1

    from build_plugin import TARGETS, render_faction_lua

    all_errors: list[str] = []
    guides_by_faction: dict[str, set[str]] = {"Horde": set(), "Alliance": set()}
    metas: list[tuple[pathlib.Path, dict[str, str]]] = []

    for f in files:
        meta, errs = parse_guide(f)
        all_errors.extend(errs)
        metas.append((f, meta))
        faction = meta.get("faction")
        name = meta.get("name")
        folder = f.relative_to(GUIDES_DIR).parts[0]
        if faction and faction.lower() != folder:
            all_errors.append(f"{f}: is a {faction} guide but lies in guides/{folder}/")
        if faction in guides_by_faction and name:
            if name in guides_by_faction[faction]:
                all_errors.append(f"{f}: duplicate guide #name '{name}' for {faction}")
            guides_by_faction[faction].add(name)

    for f, meta in metas:
        nxt = meta.get("next")
        faction = meta.get("faction")
        if nxt and faction in guides_by_faction:
            if nxt not in guides_by_faction[faction]:
                all_errors.append(
                    f"{f}: #next target '{nxt}' not found among {faction} guides"
                )

    if not TOC_FILE.is_file():
        all_errors.append(f"missing addon TOC: {TOC_FILE}")
    else:
        toc_text = TOC_FILE.read_text(encoding="utf-8")
        if "## Dependencies: RXPGuides" not in toc_text:
            all_errors.append(f"{TOC_FILE}: missing '## Dependencies: RXPGuides'")
        if not re.search(r"^## Interface:\s*\d+", toc_text, re.MULTILINE):
            all_errors.append(f"{TOC_FILE}: missing valid '## Interface:' line")
        for _, _, lua_name in TARGETS:
            if lua_name not in toc_text.splitlines():
                all_errors.append(f"{TOC_FILE}: does not list {lua_name}")

    luac_bin = find_luac()

    for faction, folder, lua_name in TARGETS:
        lua_path = ADDON_DIR / lua_name
        if not lua_path.is_file():
            all_errors.append(f"missing generated addon file: {lua_path}")
        else:
            expected = render_faction_lua(faction, folder)
            actual = lua_path.read_text(encoding="utf-8")
            if actual != expected:
                all_errors.append(
                    f"{lua_path}: out of sync with guides/{folder}/*.txt (run python3 scripts/build_plugin.py)"
                )
            if luac_bin:
                all_errors.extend(luac_syntax_errors(luac_bin, lua_path))

    if not MARKET_TOC.is_file():
        all_errors.append(f"missing fga-market TOC: {MARKET_TOC}")
    else:
        market_toc_lines = MARKET_TOC.read_text(encoding="utf-8").splitlines()
        if not any(re.match(r"^## Interface:\s*\d+", line) for line in market_toc_lines):
            all_errors.append(f"{MARKET_TOC}: missing valid '## Interface:' line")
        if "## OptionalDeps: Darnast_BPTData, TradeSkillMaster" not in market_toc_lines:
            all_errors.append(f"{MARKET_TOC}: missing '## OptionalDeps: Darnast_BPTData, TradeSkillMaster'")
        for lua_name in ("Data.lua", "Second.lua", "Advice.lua", "Flip.lua", "UI.lua"):
            if lua_name not in market_toc_lines:
                all_errors.append(f"{MARKET_TOC}: does not list {lua_name}")
                continue
            market_lua = MARKET_DIR / lua_name
            if not market_lua.is_file():
                all_errors.append(f"missing fga-market Lua file: {market_lua}")
            elif luac_bin:
                all_errors.extend(luac_syntax_errors(luac_bin, market_lua))

        listed = [line for line in market_toc_lines if line.endswith(".lua")]
        if listed != ["Data.lua", "Second.lua", "Advice.lua", "Flip.lua", "UI.lua"]:
            all_errors.append(f"{MARKET_TOC}: must load Data.lua, Second.lua, Advice.lua, Flip.lua, UI.lua in that order, got {listed}")

    if all_errors:
        for err in all_errors:
            print(f"ERROR: {err}", file=sys.stderr)
        print(f"Validation failed with {len(all_errors)} error(s).", file=sys.stderr)
        return 1

    if luac_bin:
        version = subprocess.run([luac_bin, "-v"], capture_output=True, text=True, check=False)
        lua_note = f"Lua syntax checked with {(version.stdout or version.stderr).split('  ')[0].strip() or luac_bin}"
        if pathlib.Path(luac_bin).name != "luac5.1":
            lua_note += " (WoW runs Lua 5.1: install luac5.1 for an exact check)"
    else:
        lua_note = "Lua syntax not checked (no luac5.1 or luac found)"
    print(
        f"OK: validated {len(files)} guides (Horde: {len(guides_by_faction['Horde'])}, "
        f"Alliance: {len(guides_by_faction['Alliance'])}), fga-guides and "
        f"fga-market. {lua_note}."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
