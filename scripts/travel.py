"""Places and travel steps for the RestedXP guides, as build_plugin.py puts them in the addon.

A place in the .txt files is a zone and a percentage. In WoW: Forever, RestedXP showed no arrow for those: it asks the
game for the continent then, and hides the arrow if that isn't the one the player is on. So in the addon each place says its continent itself:
"1425/0,-1950.38,325.52" is map 1425, continent 0, and yards in the world, as in RestedXP's own guides.

RestedXP shows no arrow while the place of a step is on the other continent. Before a step that may need a crossing,
build_plugin.py puts one that points to the nearest dock or zeppelin. It runs beside the step it leads to, so it goes
away as soon as the player is on that continent, or has done that step already.
"""

from __future__ import annotations

import re

from generate_quest_guides import ZONES

CONTINENTS = {
    "the Eastern Kingdoms": (
        "Alterac Mountains", "Arathi Highlands", "Badlands", "Blasted Lands", "Burning Steppes", "Deadwind Pass", "Dun Morogh", "Duskwood",
        "Eastern Plaguelands", "Elwynn Forest", "Hillsbrad Foothills", "Ironforge", "Loch Modan", "Redridge Mountains", "Searing Gorge",
        "Silverpine Forest", "Stormwind City", "Stranglethorn Vale", "Swamp of Sorrows", "The Hinterlands", "Tirisfal Glades", "Undercity",
        "Western Plaguelands", "Westfall", "Wetlands",
    ),
    "Kalimdor": (
        "Ashenvale", "Azshara", "Darkshore", "Darnassus", "Desolace", "Durotar", "Dustwallow Marsh", "Felwood", "Feralas", "Moonglade",
        "Mulgore", "Orgrimmar", "Silithus", "Stonetalon Mountains", "Tanaris", "Teldrassil", "The Barrens", "Thousand Needles",
        "Thunder Bluff", "Un'Goro Crater", "Winterspring",
    ),
}
CONTINENT_OF = {zone: continent for continent, zones in CONTINENTS.items() for zone in zones}

# The game's map numbers.
MAPS = {
    "Durotar": 1411, "Mulgore": 1412, "The Barrens": 1413, "Alterac Mountains": 1416, "Arathi Highlands": 1417, "Badlands": 1418,
    "Blasted Lands": 1419, "Tirisfal Glades": 1420, "Silverpine Forest": 1421, "Western Plaguelands": 1422, "Eastern Plaguelands": 1423,
    "Hillsbrad Foothills": 1424, "The Hinterlands": 1425, "Dun Morogh": 1426, "Searing Gorge": 1427, "Burning Steppes": 1428,
    "Elwynn Forest": 1429, "Deadwind Pass": 1430, "Duskwood": 1431, "Loch Modan": 1432, "Redridge Mountains": 1433,
    "Stranglethorn Vale": 1434, "Swamp of Sorrows": 1435, "Westfall": 1436, "Wetlands": 1437, "Teldrassil": 1438, "Darkshore": 1439,
    "Ashenvale": 1440, "Thousand Needles": 1441, "Stonetalon Mountains": 1442, "Desolace": 1443, "Feralas": 1444,
    "Dustwallow Marsh": 1445, "Tanaris": 1446, "Azshara": 1447, "Felwood": 1448, "Un'Goro Crater": 1449, "Moonglade": 1450,
    "Silithus": 1451, "Winterspring": 1452, "Stormwind City": 1453, "Orgrimmar": 1454, "Ironforge": 1455, "Thunder Bluff": 1456,
    "Darnassus": 1457, "Undercity": 1458,
}
EDGES = {name: rest for name, _, *rest in ZONES.values() if name in MAPS}  # continent, left, right, top, bottom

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


def travel_step(faction: str, continent: str, head: str) -> list[str]:
    way, docks = CROSSINGS[faction, continent]
    return [
        head,
        "    #completewith next",
        *(f"    .goto {dock},-1" for dock in docks),  # -1: the arrow takes the nearest of them
        f"    >>|cRXP_WARN_The next step is in {continent}: take {way}, or any faster way you have|r",
        "    .zoneskip " + "/".join(CONTINENTS[continent]),
        f"    +I'm in {continent}",
        "",
    ]


def add_travel(body: str, faction: str) -> str:
    """The guide with a travel step before each step that may be on another continent than the player."""
    parts = re.split(r"(?m)^(?=step\b)", body)
    out = [parts[0]]
    here = None  # the continent the player must be on by now; None: can't tell
    before = ""
    for step in parts[1:]:
        zones = re.findall(r"(?m)^\s*\.goto ([^,\n]+),", step)
        places = {CONTINENT_OF.get(zone, zone) for zone in zones}
        there = places.pop() if len(places) == 1 else None
        if there in CONTINENTS and here != there and (here is None or here in CONTINENTS) and "#completewith" not in before + step:
            out.append("\n".join(travel_step(faction, there, step.split("\n", 1)[0].rstrip())))
        out.append(step)
        if zones:
            here = there
        before = step
    return "".join(out)


def to_world(body: str) -> str:
    """The guide with its places in yards of the world. The new zones stay as they are: their continents aren't known."""

    def place(m: re.Match) -> str:
        if m[2] not in MAPS:
            return m[0]
        continent, left, right, top, bottom = EDGES[m[2]]
        across = left + (right - left) * float(m[3]) / 100
        down = top + (bottom - top) * float(m[4]) / 100
        return f"{m[1]}{MAPS[m[2]]}/{continent},{across:.2f},{down:.2f}"

    return re.sub(r"(?m)^(\s*\.goto )([^,\n]+),([\d.]+),([\d.]+)", place, body)
