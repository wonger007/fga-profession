"""Travel steps and zone names for the RestedXP guides.

RestedXP shows no arrow while the place of a step is on the other continent. Before a step that may need a crossing,
build_plugin.py puts one that points to the nearest dock or zeppelin. It runs beside all the steps on that continent, so
it is there too when a guide is opened again halfway. It goes away as soon as the player is on that continent.

The steps also say which zone to go to: the first one always, the others when it isn't the zone of the step before.
"""

from __future__ import annotations

import re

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
                labels[last] = f"travel{len(labels) + 1}"
                while first and beside[first - 1]:
                    first -= 1  # "#completewith next" must stay right before its next step
                island = before if before in NEW_ZONES else ""
                travel.setdefault(first, []).append(travel_step(faction, side, heads[last], labels[last], island))
        before = side
    out = [intro]
    for n, step in enumerate(steps):
        out += travel.get(n, [])
        out.append(step.replace(heads[n], f"{heads[n]}\n    #label {labels[n]}", 1) if n in labels else step)
    return "".join(out)


# A step with one of these is skipped by some players, so the step after it can't count on them having been there.
SKIPPABLE = re.compile(r"(?m)^\s*\.(?:isOnQuest|isQuestTurnedIn|zoneskip|turnin -|(?:skill|maxskill|xp) [^\n>]*,1$)")


def for_all_readers(step: str, intro: str) -> bool:
    """Whether the class and race tags of the step fit everyone the guide itself is for."""
    tags = re.match(r"step *<<(.*)", step)
    readers = set(" ".join(re.findall(r"(?m)^<<(.*)", intro)).split())
    return not tags or any(set(tag.split()) <= readers for tag in tags[1].split("/"))


def names_zone(step: str, zone: str) -> bool:
    """Whether the text of the step names the zone, not only as part of what a person or thing is called."""
    text = " ".join(re.findall(r"(?m)^\s*>>(.*)", step))
    text = re.sub(r"\|cRXP_(?:LOOT|ENEMY|FRIENDLY|PICK)_[^|]*\|r", "", text)
    return bool(re.search(rf"\b{re.escape(zone.removesuffix(' City').removeprefix('The '))}\b", text))


def name_zones(body: str) -> str:
    """The guide with the zone named in its first step, and in each step that may be in another zone than the one before."""
    intro, *steps = re.split(r"(?m)^(?=step\b)", body)
    places = [list(dict.fromkeys(re.findall(r"(?m)^\s*\.goto ([^,\n]+),", step))) for step in steps]
    out = [intro]
    begun = False  # whether every player has had a step by now
    here: set[str] = set()  # the zones the player can be in by now
    for n, step in enumerate(steps):
        zones = places[n]
        if not begun and not zones:
            zones = next((later for later in places[n:] if later), [])
            here = here | set(zones)  # they know where to go
        names = [NEW_ZONES.get(zone, zone) for zone in zones]
        moved = len(zones) == 1 and here != set(zones) and not names_zone(step, names[0])
        if zones and (not begun or moved):
            line = f"    >>{'Next stop' if begun else 'Start in'}: |cRXP_PICK_{'|r or |cRXP_PICK_'.join(names)}|r\n"
            head = re.match(r"step[^\n]*\n(?:\s*(?:#|\.goto )[^\n]*\n)*", step + "\n" * (not step.endswith("\n")))[0]
            step = head + line + step[len(head):]
        out.append(step)
        skippable = SKIPPABLE.search(step) or not for_all_readers(step, intro)
        if places[n]:
            here = here | set(places[n]) if skippable else set(places[n])
        begun = begun or not skippable
    return "".join(out)
