"""Travel steps and zone names for the RestedXP guides.

RestedXP shows no arrow while the place of a step is on the other continent. Before a step that may need a crossing,
build_plugin.py puts one that points to the nearest dock or zeppelin. It runs beside all the steps on that continent, so
it is there too when a guide is opened again halfway. It goes away as soon as the player is on that continent.

The steps also say which zone to go to: the first one always, the others when it isn't the zone of the step before.
With it comes the flight point to go to.
"""

from __future__ import annotations

import re
from typing import NamedTuple

from generate_quest_guides import ZONES, distance, world_xy

CONTINENTS = {
    "the Eastern Kingdoms": (
        "Alterac Mountains", "Arathi Highlands", "Badlands", "Blasted Lands", "Burning Steppes", "Deadwind Pass", "Dun Morogh", "Duskwood",
        "Eastern Plaguelands", "Elwynn Forest", "Hillsbrad Foothills", "Ironforge", "Loch Modan", "Redridge Mountains", "Searing Gorge",
        "Silverpine Forest", "Stormwind City", "Stranglethorn Vale", "Swamp of Sorrows", "The Hinterlands", "Tirisfal Glades", "Undercity",
        "Western Plaguelands", "Westfall", "Wetlands", "2548",
    ),
    "Kalimdor": (
        "Ashenvale", "Azshara", "Darkshore", "Darnassus", "Desolace", "Durotar", "Dustwallow Marsh", "Felwood", "Feralas", "Moonglade",
        "Mulgore", "Orgrimmar", "Silithus", "Stonetalon Mountains", "Tanaris", "Teldrassil", "The Barrens", "Thousand Needles",
        "Thunder Bluff", "Un'Goro Crater", "Winterspring", "2482", "2652",
    ),
}
# New in WoW: Forever, as .goto names them. RestedXP's flight paths join Mount Hyjal to Winterspring and Riverglades to
# Redridge Mountains, and Shen'dralas has the Valley of Bones, once in Desolace. The other two are islands on their own.
NEW_ZONES = {"2482": "Mount Hyjal", "2521": "Zephras Isle", "2524": "Darkspear Islands", "2548": "Riverglades", "2652": "Shen'dralas"}
CONTINENT_OF = {zone: continent for continent, zones in CONTINENTS.items() for zone in zones}

# (faction, continent to go to): how to get there, and where that leaves from
CROSSINGS = {
    ("Alliance", "Kalimdor"): (
        "a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay",
        ("Wetlands,4.24,57.21", "Stormwind City,22.61,56.08", "Stranglethorn Vale,25.90,73.10"),
    ),
    ("Alliance", "the Eastern Kingdoms"): (
        "a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens)",
        ("Darkshore,32.43,43.75", "Dustwallow Marsh,71.60,56.30", "The Barrens,63.70,38.60"),
    ),
    ("Horde", "Kalimdor"): (
        "a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay",
        ("Tirisfal Glades,61.78,59.18", "Stranglethorn Vale,31.43,29.91", "Stranglethorn Vale,25.90,73.10"),
    ),
    ("Horde", "the Eastern Kingdoms"): (
        "a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens)",
        ("Durotar,50.80,13.79", "The Barrens,63.70,38.60"),
    ),
}


WHOLE_MAPS = {"the Eastern Kingdoms": "1415", "Kalimdor": "1414"}  # the continent itself, for places that no zone covers


def travel_step(faction: str, continent: str, head: str, label: str, island: str) -> str:
    way, docks = CROSSINGS[faction, continent]
    # On an island just before, the step goes away too: its docks are no help there, and the way off isn't known.
    done_in = (*CONTINENTS[continent], WHOLE_MAPS[continent], *([island] if island else []))
    return "\n".join([
        head,
        f"    #completewith {label}",
        *(f"    .goto {dock},-1" for dock in docks),  # -1: the arrow takes the nearest of them
        f"    >>|cRXP_WARN_The next steps are in {continent}: take {way}, or any faster way you have|r",
        "    .zoneskip " + "/".join(done_in),
        f"    +I'm in {continent}",
        "",
    ])


def stretches(sides: list[str | None]) -> list[tuple[str, list[int]]]:
    """The steps with a place, in runs on the same side."""
    runs: list[tuple[str, list[int]]] = []
    for n, side in enumerate(sides):
        if side is not None:
            if not runs or runs[-1][0] != side:
                runs.append((side, []))
            runs[-1][1].append(n)
    return runs


def travel_spans(run: list[int], heads: list[str]) -> list[tuple[int, int]]:
    """The first and last steps that one travel step each covers, so that every step of the run is covered.

    RestedXP leaves the steps for another class or race out, so a travel step must end with one that its players have:
    up to the last step for everyone there is one travel step, then one for each group of steps with the same tag.
    """
    everyone = [n for n in run if heads[n] == "step"]
    spans = [(run[0], everyone[-1])] if everyone else []
    for n in run:
        if everyone and n <= everyone[-1]:
            continue
        if spans and heads[spans[-1][1]] == heads[n] != "step":
            spans[-1] = (spans[-1][0], n)
        else:
            spans.append((n, n))
    return spans


def add_travel(body: str, faction: str) -> str:
    """The guide with a travel step before each run of steps that may be on another continent than the player."""
    intro, *steps = re.split(r"(?m)^(?=step\b)", body)
    heads = [step.split("\n", 1)[0].rstrip() for step in steps]
    beside = ["#completewith" in step for step in steps]
    sides = []  # per step: its continent or island, "" for several, None without a place or beside another step
    for n, step in enumerate(steps):
        places = {CONTINENT_OF.get(zone, zone) for zone in re.findall(r"(?m)^\s*\.goto ([^,\n]+),", step)}
        sides.append((places.pop() if len(places) == 1 else "") if places and not beside[n] else None)
    travel: dict[int, list[str]] = {}
    labels: dict[int, str] = {}
    before = ""
    for side, run in stretches(sides):
        if side in CONTINENTS:
            for first, last in travel_spans(run, heads):
                has = re.search(r"(?m)^\s*#label (\S+)", steps[last])  # RestedXP knows one label per step
                labels[last] = has[1] if has else f"travel{len(labels) + 1}"
                while first and beside[first - 1]:
                    first -= 1  # "#completewith next" must stay right before its next step
                island = before if before in NEW_ZONES else ""
                travel.setdefault(first, []).append(travel_step(faction, side, heads[last], labels[last], island))
        before = side
    out = [intro]
    for n, step in enumerate(steps):
        out += travel.get(n, [])
        out.append(step.replace(heads[n], f"{heads[n]}\n    #label {labels[n]}", 1) if n in labels and "#label" not in step else step)
    return "".join(out)


# The flight points of each faction: place, zone as .goto names it, x, y (QuestieDB has the flight masters, RestedXP the names).
FLIGHT_POINTS = {
    "Horde": (
        ("Mount Hyjal", "2482", 68.6, 44.08),
        ("Rog'mar", "2548", 59.58, 45.12),
        ("Hammerfall", "Arathi Highlands", 73.02, 32.7),
        ("Splintertree Post", "Ashenvale", 73.18, 61.59),
        ("Zoram'gar Outpost", "Ashenvale", 12.24, 33.8),
        ("Valormok", "Azshara", 21.96, 49.62),
        ("Kargath", "Badlands", 3.99, 44.78),
        ("Flame Crest", "Burning Steppes", 65.69, 24.22),
        ("Shadowprey Village", "Desolace", 21.6, 74.13),
        ("Brackenwall Village", "Dustwallow Marsh", 35.56, 31.88),
        ("Light's Hope Chapel", "Eastern Plaguelands", 70.53, 47.55),
        ("Bloodvenom Post", "Felwood", 34.44, 53.96),
        ("Camp Mojache", "Feralas", 75.45, 44.36),
        ("Tarren Mill", "Hillsbrad Foothills", 60.14, 18.62),
        ("Nighthaven", "Moonglade", 32.09, 66.61),
        ("Orgrimmar", "Orgrimmar", 45.12, 63.89),
        ("Thorium Point", "Searing Gorge", 34.84, 30.87),
        ("Cenarion Hold", "Silithus", 48.68, 36.67),
        ("The Sepulcher", "Silverpine Forest", 45.62, 42.6),
        ("Sun Rock Retreat", "Stonetalon Mountains", 45.12, 59.84),
        ("Booty Bay", "Stranglethorn Vale", 26.87, 77.1),
        ("Grom'gol", "Stranglethorn Vale", 32.54, 29.35),
        ("Stonard", "Swamp of Sorrows", 46.07, 54.83),
        ("Gadgetzan", "Tanaris", 51.6, 25.44),
        ("Camp Taurajo", "The Barrens", 44.45, 59.15),
        ("Ratchet", "The Barrens", 63.08, 37.16),
        ("The Crossroads", "The Barrens", 51.5, 30.34),
        ("Revantusk Village", "The Hinterlands", 81.7, 81.76),
        ("Freewind Post", "Thousand Needles", 45.14, 49.11),
        ("Thunder Bluff", "Thunder Bluff", 47.0, 49.83),
        ("Marshal's Refuge", "Un'Goro Crater", 45.23, 5.83),
        ("Undercity", "Undercity", 63.25, 48.56),
        ("Everlook", "Winterspring", 60.47, 36.3),
    ),
    "Alliance": (
        ("Mount Hyjal", "2482", 68.6, 44.08),
        ("Farhold Keep", "2548", 60.62, 81.51),
        ("Refuge Pointe", "Arathi Highlands", 45.73, 46.1),
        ("Astranaar", "Ashenvale", 34.41, 47.99),
        ("Talrendis Point", "Azshara", 11.9, 77.59),
        ("Nethergarde Keep", "Blasted Lands", 65.54, 24.34),
        ("Morgan's Vigil", "Burning Steppes", 84.33, 68.33),
        ("Auberdine", "Darkshore", 36.34, 45.58),
        ("Nijel's Point", "Desolace", 64.66, 10.54),
        ("Darkshire", "Duskwood", 77.49, 44.29),
        ("Theramore", "Dustwallow Marsh", 67.48, 51.3),
        ("Light's Hope Chapel", "Eastern Plaguelands", 71.81, 49.6),
        ("Talonbranch Glade", "Felwood", 62.49, 24.24),
        ("Feathermoon", "Feralas", 30.24, 43.25),
        ("Thalanaar", "Feralas", 89.5, 45.85),
        ("Southshore", "Hillsbrad Foothills", 49.34, 52.27),
        ("Ironforge", "Ironforge", 55.5, 47.74),
        ("Thelsamar", "Loch Modan", 33.94, 50.95),
        ("Nighthaven", "Moonglade", 48.1, 67.34),
        ("Lakeshire", "Redridge Mountains", 25.5, 59.41),
        ("Thorium Point", "Searing Gorge", 37.94, 30.86),
        ("Cenarion Hold", "Silithus", 50.58, 34.45),
        ("Stonetalon Peak", "Stonetalon Mountains", 36.44, 7.18),
        ("Stormwind City", "Stormwind City", 71.29, 72.23),
        ("Booty Bay", "Stranglethorn Vale", 27.53, 77.79),
        ("Gadgetzan", "Tanaris", 51.01, 29.34),
        ("Rut'theran Village", "Teldrassil", 58.4, 94.02),
        ("Ratchet", "The Barrens", 63.08, 37.16),
        ("Aerie Peak", "The Hinterlands", 11.07, 46.15),
        ("Marshal's Refuge", "Un'Goro Crater", 45.23, 5.83),
        ("Chillwind Camp", "Western Plaguelands", 42.92, 85.06),
        ("Sentinel Hill", "Westfall", 56.55, 52.64),
        ("Menethil Harbor", "Wetlands", 9.49, 59.69),
        ("Everlook", "Winterspring", 62.33, 36.61),
    ),
}
# Where to fly to for a zone without a flight point: places with a road in. The straight line would lead over mountains.
# The zones in ALSO_NEAR have their own, but a part of them is much closer to that of a neighbour.
FLY_TO = {
    "Horde": {
        "Alterac Mountains": ("Tarren Mill",), "Blasted Lands": ("Stonard",), "Darkshore": ("Zoram'gar Outpost",), "Deadwind Pass": ("Stonard",),
        "Dun Morogh": ("Kargath",), "Durotar": ("Orgrimmar",), "Duskwood": ("Grom'gol", "Stonard"),
        "Elwynn Forest": ("Flame Crest", "Grom'gol"), "Ironforge": ("Kargath",), "Loch Modan": ("Kargath",), "Mulgore": ("Thunder Bluff",),
        "Redridge Mountains": ("Flame Crest",), "Stormwind City": ("Flame Crest", "Grom'gol"), "Tirisfal Glades": ("Undercity",),
        "Western Plaguelands": ("Undercity", "Light's Hope Chapel"), "Westfall": ("Grom'gol",), "Wetlands": ("Hammerfall",),
    },
    "Alliance": {
        "Alterac Mountains": ("Southshore", "Chillwind Camp", "Aerie Peak"), "Badlands": ("Thelsamar", "Thorium Point"), "Darnassus": ("Rut'theran Village",),
        "Deadwind Pass": ("Darkshire",), "Dun Morogh": ("Ironforge", "Thelsamar"), "Durotar": ("Ratchet",),
        "Elwynn Forest": ("Stormwind City", "Lakeshire"), "Mulgore": ("Ratchet",), "Orgrimmar": ("Talrendis Point",), "Silverpine Forest": ("Southshore",),
        "Swamp of Sorrows": ("Nethergarde Keep", "Darkshire"), "Thousand Needles": ("Thalanaar", "Gadgetzan"), "Thunder Bluff": ("Ratchet",),
        "Tirisfal Glades": ("Chillwind Camp",), "Undercity": ("Chillwind Camp",),
    },
}
ALSO_NEAR = {
    "Horde": {"The Barrens": ("Freewind Post",), "Thousand Needles": ("Gadgetzan",)},
    "Alliance": {
        "Duskwood": ("Sentinel Hill",), "Eastern Plaguelands": ("Chillwind Camp",), "Felwood": ("Astranaar",),
        "Stonetalon Mountains": ("Astranaar",), "Stranglethorn Vale": ("Darkshire",), "The Barrens": ("Theramore",),
        "Winterspring": ("Talonbranch Glade",),
    },
}
AREA_OF = {zone[1]: area for area, zone in ZONES.items()}


def flight_point(faction: str, zone: str, x: float, y: float) -> str | None:
    """The flight point to go to for this place, with its zone, or None where none is known."""
    others = FLY_TO[faction].get(zone, ()) + ALSO_NEAR[faction].get(zone, ())
    here = world_xy(AREA_OF[zone], x, y)
    points = [
        (distance(here, world_xy(AREA_OF[there], px, py)), place, NEW_ZONES.get(there, there))
        for place, there, px, py in FLIGHT_POINTS[faction] if there == zone or place in others
    ]
    if not points:
        return None
    _, place, there = min(points)
    return place if place == there else f"{place}, {there}"


# A step with one of these is skipped by some players, so the step after it can't count on them having been there.
class Viewers(NamedTuple):
    """The players who get to see a step: of these levels, who meet every condition by any one of its options."""

    first: int = 1
    last: int = 99
    conditions: frozenset[tuple[str, frozenset[str]]] = frozenset()

    def include(self, other: Viewers) -> bool:
        """Whether all of the others see this step too."""
        return self.first <= other.first and self.last >= other.last and all(
            any(kind == same and all(any(set(a.split()) <= set(b.split()) for a in options) for b in fewer) for same, fewer in other.conditions)
            for kind, options in self.conditions
        )


def viewers(step: str, intro: str) -> Viewers:
    first, last, conditions = 1, 99, set()
    if not for_all_readers(step, intro):
        conditions.add(("tag", frozenset(tag.strip() for tag in step.split("\n")[0].partition("<<")[2].split("/"))))
    for command, value in re.findall(r"(?m)^\s*\.(\w+) ([^\n>]*)", step):
        value = value.strip()
        if command == "maxlevel":
            last = min(last, int(value))
        elif command == "xp" and value.isdigit():  # done at once from that level on
            last = min(last, int(value) - 1)
        elif command == "xp" and (least := re.fullmatch(r"<(\d+),1", value)):
            first = max(first, int(least[1]))
        elif command in ("isOnQuest", "isQuestTurnedIn"):
            conditions.add(("on" if command == "isOnQuest" else "after", frozenset(value.split(","))))
        elif command in ("itemcount", "zoneskip") or command in ("skill", "maxskill", "xp") and value.endswith(",1"):
            conditions.add((command, frozenset([value.replace(" ", "")])))
    # a turn-in that goes away without the quest, unless there is something else to do in the step
    maybe = re.findall(r"(?m)^\s*\.turnin -(\d+)", step)
    if maybe and not re.search(r"(?m)^\s*(?:\+|\.(?:accept|turnin|complete|collect) \d)(?!.*<<)", step):
        conditions.add(("on", frozenset(maybe)))
    return Viewers(first, last, frozenset(conditions))


def for_all_readers(step: str, intro: str) -> bool:
    """Whether the class and race tags of the step fit everyone the guide itself is for."""
    tags = re.match(r"step *<<(.*)", step)
    if not tags:
        return True
    readers = [set(kind.split()) for line in re.findall(r"(?m)^<<(.*)", intro) for kind in line.split("/")]
    return bool(readers) and all(any(set(tag.split()) <= kind for tag in tags[1].split("/")) for kind in readers)


def names_zone(step: str, zone: str) -> bool:
    """Whether the text of the step names the zone, not only as part of what a person or thing is called."""
    text = " ".join(re.findall(r"(?m)^\s*>>(.*)", step))
    text = re.sub(r"\|cRXP_(?:LOOT|ENEMY|FRIENDLY|PICK)_[^|]*\|r", "", text)
    return bool(re.search(rf"\b{re.escape(zone.removesuffix(' City').removeprefix('The '))}\b(?! (?:Keep|Lighthouse)\b)", text))


def name_zones(body: str, faction: str) -> str:
    """The guide with the zone and its flight point named in its first step, and in each step that may be in another zone than the one before."""
    intro, *steps = re.split(r"(?m)^(?=step\b)", body)
    places = [list(dict.fromkeys(re.findall(r"(?m)^\s*\.goto ([^,\n]+),", step))) for step in steps]
    out = [intro]
    begun = False  # whether every player has had a step by now
    here: set[str] = set()  # the zones the player can be in by now
    before: set[str] = set()  # the zones of the last step with a place
    told: list[Viewers] = []  # who has seen the zone of that step named
    quests: set[tuple[str, str]] = set()  # what players are on or have turned in only by a step in that zone
    for n, step in enumerate(steps):
        if "#completewith inside" in step or "WARN_On the way in " in step:  # beside the steps for the bosses, which say where to go
            out.append(step)
            continue
        zones, at = places[n], step
        first = not here
        if first and not zones:  # later on, the next place may be for one class only: that step names it itself
            zones, at = next(((later, there) for later, there in zip(places[n:], steps[n:]) if later), ([], step))
            here = here | set(zones)  # they know where to go
        names = [NEW_ZONES.get(zone, zone) for zone in zones]
        lines = ""
        seen = viewers(step, intro)
        skippable = seen != Viewers()
        start = not begun and (first or not skippable)  # the first step, and the first one that nobody skips
        if places[n] and before != set(places[n]):
            told, quests = [], set()
        know = any(who.include(seen) for who in told) or any(
            {(kind, quest) for quest in options} <= quests for kind, options in seen.conditions
        )
        if zones and (start or here and len(zones) == 1 and here != set(zones) and not know):
            told.append(seen)
            if start or not names_zone(step, names[0]):
                lines = f"    >>{'Start in' if start else 'Next stop'}: |cRXP_PICK_{'|r or |cRXP_PICK_'.join(names)}|r\n"
            x, y = re.search(rf"(?m)^\s*\.goto {re.escape(zones[0])},([\d.]+),([\d.]+)", at).groups()
            if len(zones) == 1 and (point := flight_point(faction, zones[0], float(x), float(y))):
                lines += f"    >>Nearest flight point: |cRXP_PICK_{point}|r\n"
        if lines:
            head = re.match(r"step[^\n]*\n(?:\s*(?:#|\.goto )[^\n]*\n)*", step + "\n" * (not step.endswith("\n")))[0]
            step = head + lines + step[len(head):]
        out.append(step)
        if places[n]:
            before = set(places[n])
            quests |= {("on", quest) for quest in re.findall(r"(?m)^\s*\.accept (\d+)", step)}
            quests |= {("after", quest) for quest in re.findall(r"(?m)^\s*\.turnin -?(\d+)", step)}
            here = here | set(places[n]) if skippable else set(places[n])
        begun = begun or not skippable
    return "".join(out)
