#!/usr/bin/env python3
"""Generate the zone leveling and dungeon quest guides (guides/<faction>/zones and guides/<faction>/dungeons).

    python3 scripts/generate_quest_guides.py --questiedb /path/to/QuestieDB

Quest facts (IDs, names, places, prerequisites) come from a QuestieDB checkout, read by questiedb.py. The route is
computed here: every pickup, objective and turn-in is a stop, stops keep their order rules (prerequisites first, lower
levels first), and the order is then improved until no move of up to four stops makes the trip shorter. A zone's quests
are split into guides of about five levels.
The same data always gives the same guides.
"""

from __future__ import annotations

import argparse
import collections
import concurrent.futures
import math
import pathlib
import random
import re
import sys
from typing import NamedTuple, Sequence

sys.dont_write_bytecode = True

import questiedb  # noqa: E402
from dungeon_items import DO, ERRANDS, FROM, HOW, KEYS, MEET, OPENS, USED, WAY_OUT
from kill_order import IN_THEIR_TURN, RANK, rank  # noqa: E402
import quest_givers  # noqa: E402
import quest_places  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent
GUIDES_DIR = ROOT / "guides"
VERSION = 1

# area: (name shown, map in .goto, continent, left, right, top, bottom), the edges in yards of world space.
KALIMDOR, EASTERN = 1, 0
ZONES = {
    14: ("Durotar", "Durotar", 1, -1962, -7250, 1808, -1717),
    215: ("Mulgore", "Mulgore", 1, 2479, -3675, 267, -3835),
    17: ("The Barrens", "The Barrens", 1, 2623, -7510, 1612, -5144),
    36: ("Alterac Mountains", "Alterac Mountains", 0, 783, -2017, 1500, -367),
    45: ("Arathi Highlands", "Arathi Highlands", 0, -867, -4467, -133, -2533),
    3: ("Badlands", "Badlands", 0, -2079, -4567, -5890, -7548),
    4: ("Blasted Lands", "Blasted Lands", 0, -1242, -4592, -10567, -12800),
    85: ("Tirisfal Glades", "Tirisfal Glades", 0, 3033, -1485, 3837, 825),
    130: ("Silverpine Forest", "Silverpine Forest", 0, 3450, -750, 1667, -1133),
    28: ("Western Plaguelands", "Western Plaguelands", 0, 417, -3883, 3367, 500),
    139: ("Eastern Plaguelands", "Eastern Plaguelands", 0, -2256, -6558, 3692, 825),
    267: ("Hillsbrad Foothills", "Hillsbrad Foothills", 0, 1067, -2133, 400, -1733),
    47: ("The Hinterlands", "The Hinterlands", 0, -1575, -5425, 1467, -1100),
    1: ("Dun Morogh", "Dun Morogh", 0, 1802, -3123, -3877, -7160),
    51: ("Searing Gorge", "Searing Gorge", 0, -323, -2554, -6100, -7587),
    46: ("Burning Steppes", "Burning Steppes", 0, -267, -3196, -7031, -8983),
    12: ("Elwynn Forest", "Elwynn Forest", 0, 1535, -1935, -7940, -10254),
    41: ("Deadwind Pass", "Deadwind Pass", 0, -833, -3333, -9867, -11533),
    10: ("Duskwood", "Duskwood", 0, 833, -1867, -9717, -11517),
    38: ("Loch Modan", "Loch Modan", 0, -1994, -4752, -4488, -6327),
    44: ("Redridge Mountains", "Redridge Mountains", 0, -1681, -3852, -8575, -10023),
    33: ("Stranglethorn Vale", "Stranglethorn Vale", 0, 2221, -4160, -11169, -15423),
    8: ("Swamp of Sorrows", "Swamp of Sorrows", 0, -2223, -4517, -9621, -11150),
    40: ("Westfall", "Westfall", 0, 3017, -483, -9400, -11733),
    11: ("Wetlands", "Wetlands", 0, -390, -4525, -2148, -4904),
    141: ("Teldrassil", "Teldrassil", 1, 3815, -1277, 11831, 8438),
    148: ("Darkshore", "Darkshore", 1, 2942, -3608, 8333, 3967),
    331: ("Ashenvale", "Ashenvale", 1, 1700, -4067, 4673, 829),
    400: ("Thousand Needles", "Thousand Needles", 1, -433, -4833, -3967, -6900),
    406: ("Stonetalon Mountains", "Stonetalon Mountains", 1, 3246, -1637, 2917, -340),
    405: ("Desolace", "Desolace", 1, 4233, -262, 452, -2546),
    357: ("Feralas", "Feralas", 1, 5442, -1508, -2367, -7000),
    15: ("Dustwallow Marsh", "Dustwallow Marsh", 1, -975, -6225, -2033, -5533),
    440: ("Tanaris", "Tanaris", 1, -219, -7119, -5875, -10475),
    16: ("Azshara", "Azshara", 1, -3277, -8348, 5342, 1960),
    361: ("Felwood", "Felwood", 1, 1642, -4108, 7133, 3300),
    490: ("Un'Goro Crater", "Un'Goro Crater", 1, 533, -3167, -5967, -8433),
    493: ("Moonglade", "Moonglade", 1, -1381, -3690, 8492, 6952),
    1377: ("Silithus", "Silithus", 1, 2538, -946, -5958, -8281),
    618: ("Winterspring", "Winterspring", 1, -317, -7417, 8533, 3800),
    1519: ("Stormwind City", "Stormwind City", 0, 1723, -15, -7996, -9154),
    1637: ("Orgrimmar", "Orgrimmar", 1, -3681, -5083, 2274, 1338),
    1537: ("Ironforge", "Ironforge", 0, -714, -1504, -4569, -5097),
    1638: ("Thunder Bluff", "Thunder Bluff", 1, 517, -527, -850, -1546),
    1657: ("Darnassus", "Darnassus", 1, 2938, 1880, 10238, 9533),
    1497: ("Undercity", "Undercity", 0, 873, -86, 1878, 1238),
    # New in WoW: Forever. Their world position isn't in the data, so each is a "continent" of its own, 4000 yards wide.
    16593: ("Zephras Isle", "2521", 10, 4000, 0, 2667, 0),
    16591: ("Riverglades", "2548", 11, 4000, 0, 2667, 0),
    16606: ("Darkspear Islands", "2524", 12, 4000, 0, 2667, 0),
    16651: ("Shen'dralas", "2652", 13, 4000, 0, 2667, 0),
    # In Kalimdor, between Felwood and Winterspring. About where it is: enough to tell near from far.
    616: ("Mount Hyjal", "2482", 1, -929, -5175, 6196, 3365),
}
CAPITALS = {"Alliance": {1519, 1537, 1657}, "Horde": {1637, 1638, 1497}}
CITIES = {1519, 1637, 1537, 1638, 1657, 1497}
# A capital beside a starting zone counts as part of it: 12 Elwynn Forest and 1519 Stormwind City, and so on.
NEIGHBOURS = {12: 1519, 1: 1537, 141: 1657, 14: 1637, 215: 1638, 85: 1497}
NEIGHBOURS |= {city: zone for zone, city in NEIGHBOURS.items()}
LEADS_TO = {("Alliance", 16593): 12, ("Horde", 16593): 215}  # where to go on from Zephras Isle, a continent of its own
BLACKROCK_MOUNTAIN, BLACKROCK_DOOR = 10074, (51, 34.80, 85.30)  # the inside of the mountain has no map of its own
TRADE_GOODS, QUEST_ITEM = 7, 12  # item classes
CRAFTED = 64  # item flag
SOURCES = ("npcDrops", "objectDrops", "vendors")
RANDOM = 15  # an object with this many kinds of loot is a chest found anywhere
FRIENDLY_TO_ALL, YELLOW = 35, {7, 189}  # NPC factions: helpers and quest props; wild animals
OFF_CONTINENT = 9000  # yards a trip to another continent counts as
PLENTY = 10  # spots before a dungeon's portal that are enough to do an objective there
AT_THE_DOOR = 200  # yards: what a player ready to go in still walks past
BY_THE_DOOR = 1000  # yards: caves and camps that belong to a dungeon
BORDER = 200  # extra yards for every change of zone: walls and lakes make it longer than the straight line
SAME_CAMP = 250  # yards between two spots with the same mobs that count as one
PORTAL_LAST = 1.05  # how much longer a route may get to clear the caves before a portal only once
SAME_STEP = 90  # yards within which objectives are done in one step
ESCORT_AREA = 300  # yards around the start of an escort
ESCORT_AWAY = 120  # yards from which an escort leads away from there
PUT_OFF = 6  # levels a trip out of the zone may wait
INSIDE = 400  # yards from a dungeon's door to its inside
BRACKET = 5  # levels in one part of a zone's quests: 1-5, 6-10 and so on, the same for all zones
FEW = 5  # quests: a part with less joins the one beside it
APART = 10  # levels: a part with three quests or more stays alone rather than join one so far off
WIDEST = 7  # levels two parts may span together, to join one that holds a single level
BEARABLE = 2  # levels a mob may be above the player
HARD = 4  # levels a mob is above what its quest asks for, from which a step says so
STRAY = 0.15  # the share of a part's quests, two at most, that its name may leave out: they wait behind a level check
STOP = 35  # yards each separate stop costs, so stops close together are done together

# area: (name, tag, first other area IDs that mean the same dungeon)
DUNGEONS = {
    2437: ("Ragefire Chasm", ()), 718: ("Wailing Caverns", ()), 1581: ("The Deadmines", ()),
    16919: ("The Hall of Thanes", ()), 16611: ("Ruins of Lordaeron", ()), 209: ("Shadowfang Keep", (236,)),
    717: ("The Stockade", ()), 719: ("Blackfathom Deeps", (2797,)), 721: ("Gnomeregan", (133,)),
    491: ("Razorfen Kraul", (1717,)), 16732: ("Excavation Site: Wetlands", ()), 16544: ("City of Dalaran", ()),
    796: ("Scarlet Monastery", ()), 722: ("Razorfen Downs", (1316,)), 16550: ("The Drowned City", ()),
    1337: ("Uldaman", (1517,)), 16842: ("Krol'dok Stronghold", (17780,)), 1176: ("Zul'Farrak", (978,)),
    2100: ("Maraudon", ()), 1477: ("The Temple of Atal'Hakkar", (1417,)), 16620: ("Alcaz Prison", ()),
    1584: ("Blackrock Depths", (1585,)), 1583: ("Blackrock Spire", ()), 2557: ("Dire Maul", (2577,)),
    2057: ("Scholomance", ()), 2017: ("Stratholme", (2279,)), 16554: ("Blackmaw Hold", (1216,)),
    16667: ("The Shaper's Terrace", (16985,)),
}
# Quests that open a dungeon or part of one, kept even though the quest log files them elsewhere.
KEY_QUESTS = {2057: (5505, 5511), 1583: (4743,), 1584: (3802,), 2100: (7046,), 721: (2843,)}
# The level 60 class set chain (An Earnest Proposition onwards), in Classic and Forever numbering. RXPGuides has its own guides for it.
SET_CHAIN = {*range(8905, 9033), *range(84147, 84211), *range(97411, 97415), *range(97447, 97451)}
# Rewards for ten and more library books, which have a guide of their own, and Undercity's slime tests, which need a trip
# to Felwood and Un'Goro Crater that the data leaves out.
ELSEWHERE = {78150, 79536, 82208, 84394, 4293, 4294}
# Quests that other quest lists put after another one: done in that order where both are in a guide.
BETTER_AFTER = {5041: 871, 7816: 7815, 3903: 33}
SKILL_TO_REACH = re.compile(r" Skill to \d+$")  # of a profession
CLASSES = {"Druid", "Hunter", "Mage", "Paladin", "Priest", "Rogue", "Shaman", "Warlock", "Warrior"}
USABLE = 64  # the flag of items with a use
READABLE = re.compile(r"\b(Notes?|Parchment|Letter|Journal|List|Instructions)\b")
# Given with a quest but not needed for its objectives, and objectives that need nothing.
NO_BUTTON = {1045, 1654}  # quests that give such an item, checked: nothing to do with it
NO_TOOLS = {"Dartol's Rod of Transformation", "Crate With Holes", "Golden Flame", "Snufflenose Owner's Manual"}
# What a new quest asks for that the data lists no objectives for.
UNLISTED = re.compile(r"\b(kill|slay|destroy|collect)\b", re.I)
FIRST_NEW_QUEST = 26000
# Helper units the game never shows by name.
HIDDEN = re.compile(r"DNT|\bCredit\b|Bunny|Invisible|\[PH\]|TEST|UNUSED|Trigger\b")
# NPCs the data marks for one faction although they stand on neutral ground and serve both: Loren Ravenlock, Mount Hyjal.
BOTH_FACTIONS = {268044}
# Objectives that take a step inside a dungeon the data doesn't know: quest -> (dungeon, where, what to do).
# Small quests done during a bigger one, for something it asks for, and the dungeon of that part.
PARTS = {1442: 719, 95042: 719, 1655: 1581}
# Done inside a dungeon, which only the quest's text says.
FILED_ELSEWHERE = {5526: 2557, 79946: 796, 79963: 796, **PARTS}
# Quests with a part in one more dungeon than the one they are filed under: in the guide of each.
ALSO_FOR = {209: (1654, 1740, 95036), 719: (1654, 95036)}
# Only for who did what comes before it, which takes another dungeon.
IF_OPEN = {722: (93604,)}
# What a dungeon's quests lead to: only talking and handing over, for the reward or the end of the story.
AFTERWARDS = {
    209: (1806, 78307, 95140), 491: (1782, 1848, 6522, 79442, 96016), 719: (1806, 95140), 721: (2948, 2950), 796: (1394, 78699, 79970),
    1337: (2439, 2440), 1581: (1806, 95140), 16550: (95798, 95799, 96078),
}
# Who gives and takes a quest, where the data has the quest but not them: from the ForeverDungeonJournal addon.
# Quest -> field -> (kind: 1 an NPC, 2 an object; ID, own numbers below 0; name; dungeon).
GIVEN_BY = {
    95250: {"startedBy": (1, 265701, "Captain Truman", 16611), "finishedBy": (1, 265701, "Captain Truman", 16611)},
    95790: {"startedBy": (2, -95790, "Partially Digested Journal", 16667)},
    79946: {"finishedBy": (1, 217996, "Aeonas", 796)},
    97185: {"finishedBy": (1, 14568, "Darkreaver's Fallen Charger", 2057)},
    97182: {"finishedBy": (1, 14566, "Ancient Equine Spirit", 2557)},
    97183: {"startedBy": (1, 14566, "Ancient Equine Spirit", 2557)},
}
# A prerequisite the data lacks, from the same list: quest -> the quest before it.
COMES_AFTER = {97183: 97182}
# An item that a quest on the side hands out, which the data doesn't say: that quest -> the item, the quest that needs it.
HANDS_OUT = {97186: (18775, 97182)}
# Who starts the quest shows up once these have been done.
SHOWS_UP_AFTER = {7066: (7064, 7065)}
INSIDE_FIRST = {
    4866: (1583, "Mother Smolderweb", "Let Mother Smolderweb poison you, then go straight to Ragged John while the poison lasts"),
    5125: (2017, "Baron Rivendare", "Kill |cRXP_ENEMY_Baron Rivendare|r: Aurius helps you, and gives you his reward after the battle"),
    79963: (796, "Aeonas", "Heal |cRXP_FRIENDLY_Aeonas|r to full health. He is in the chamber at the back of the Cathedral"),
}
# How many of something a quest asks for, where its text says it in other words than the name: quest -> name -> amount.
AMOUNTS = {
    569: {"Mosh'Ogg Brute": 10, "Mosh'Ogg Witch Doctor": 5},
    654: {"Acceptable Basilisk Sample": 8, "Acceptable Hyena Sample": 8, "Acceptable Scorpid Sample": 8},
    1168: {"Firemane Scalebane": 5},
    1275: {"Corrupted Brain Stem": 8},
    1824: {"Twitching Antenna": 5},
    3124: {"Hippogryph Muisek": 10},
    3125: {"Faerie Dragon Muisek": 8},
    3126: {"Treant Muisek": 3},
    3127: {"Mountain Giant Muisek": 7},
    3520: {"Screecher Spirit": 3},
    3823: {"Firegut Brute": 7},
    4284: {f"{colour} Power Crystal": 7 for colour in ("Red", "Blue", "Yellow", "Green")},
    4735: {"Rookery Egg": 8},
    5155: {"Jaedenar Guardian": 4},
    5561: {"Aged Kodo": 5},
    5581: {"Demon Portal Guardian": 6},
    6381: {"Gaea Dirt Mound": 10},
    7029: {"Noxxious Scion": 8},
    7041: {"Noxxious Scion": 8},
    86574: {"Stonetalon Supply Bundle": 6},
    86757: {"Jagged Orcish Sword": 6, "Curved Orcish Dagger": 4},
    92461: {"Juvenile Vuldren": 8},
    92859: {"Chillwind Chimaera Fur": 5},
    93160: {"Zephyrseed": 8},
    93429: {"Lost One Hunter": 10},
    93584: {"Blackthorne Cultist": 10},
    93949: {"Skyhopper": 8},
    94487: {"Bloody Heirloom": 10},
    94489: {"Naaleos Leafwhisper": 7},
    94829: {"Loose Soil": 5},
    94843: {"Loamy Soil": 5},
    94888: {"Twilight Enforcer": 5},
    94983: {"Twilight Bangle": 8},
    95426: {"Rog'mar Supply Crate": 8},
    95789: {"Voodoo-Infused Artifact": 10},
    96060: {"Blind Screecher": 8},
    96296: {"Corrupted Growth": 6},
    96303: {"Nightsaber Guardian": 5},
    96332: {"Strashaz Soldier": 15}, 96381: {"Strashaz Soldier": 15},
    98321: {"Flintfire's Shipment": 8},
    98389: {"Webbed Forsaken": 6},
    99108: {"Novice Warrior": 3},
    99134: {"Deathguard Linnea": 5},
}
# What a quest needs, by its text, that isn't among its objectives: nothing in the quest log counts it.
BESIDES = {
    1016: ["5 Intact Elemental Bracers"], 6022: ["7 Living Rot"],  # GATHERED
    2948: ["30 silver"], 2950: ["30 silver"], 2951: ["3 silver"], 5514: ["15 gold"], 5538: ["15 gold"],
    7637: ["150 gold"], 7642: ["150 gold"], 97179: ["150 gold"],
    5801: ["2 Thorium Bar"], 5802: ["2 Thorium Bar"], 8554: ["10 Barbecued Buzzard Wing", "5 Junglevine Wine"],
}
GATHERED = {1016, 6022}  # those that only drop while you have the quest: nothing to bring along
NUMBERS = {"a": 1, "an": 1} | {
    word: n for n, word in enumerate(
        "one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty".split(), 1
    )
}
PLURALS = (("y", "ies"), ("f", "ves"), ("fe", "ves"), ("man", "men"), ("us", "i"), ("tooth", "teeth"), ("mage", "magi"), ("s", ""))

# Items that start a quest of no use to the dungeon, but drop from what its guide has the player kill: item -> quest.
OPTIONAL_DROPS = {1357: 136}
CANT_WAIT = {4866}  # what follows is outside, and against the clock
# Objectives that begin the moment the quest is accepted, told by their text or listed here: Pyrewood Ambush, Tooga's
# Quest, Protect Kanati Greycloud, In Dreams.
ESCORT = re.compile(
    r"escort|protect|defend|escape|rescue|break|march$|must reach|help .*\b(find|reach|get|to)\b|lead .* safely|^(take|free|save) ", re.I
)
ESCORTS = {452, 1273, 1560, 1699, 4121, 4901, 4966, 5944, 93585, 94927, 95753, 98252}  # they, or a clock, start on accepting
# A quest whose listed objective is a person, or nothing at all, while its text asks for a fight or an escort.
FIGHT = re.compile(r"\b(kill|slay|defeat|subdue|destroy|escort)\b", re.I)
# Quests that want an item used on animals that live on: roundups, cures and tests.
USE_ON = {2926, 2944, 4729, 2118, 4506, 5561, 6124, 6129, 6661, 9051}
GIVEN = {8523}  # items the quest hands over although the data doesn't say so: the Field Testing Kit
NEUTRAL_LEADERS = {"Ayessa Dawnsinger", "Elaadrin Evengale"}  # both sides talk to them on Zephras Isle
NOT_FOR_US = re.compile(r"<NYI>|<TXT>|\[PH\]|DEPRECATED|UNUSED|^Field of Honor: Week |^The Battle for Darkspear Islands")  # unfinished and weekly quests
RAIDS = {1977, 2159, 2677, 2717, 3428, 3429, 3456, 16597, 16871, 16074, 16236, 3457, 3606}
BATTLEGROUNDS = {2597, 3277, 3358, 16606}
# The Horde's way to Onyxia: in the guide of Blackrock Spire, where it starts and ends, not in a zone's.
ATTUNEMENT = {*range(6566, 6571), *range(6582, 6586), 6601, 6602}
RACE_TAGS = {
    "Alliance": {1: "Human", 4: "Dwarf", 8: "NightElf", 64: "Gnome", 1 << 32: "Skyborne"},
    "Horde": {2: "Orc", 16: "Undead", 32: "Tauren", 128: "Troll", 1 << 33: "Skyborne"},
}
CLASS_TAGS = {
    1: "Warrior", 2: "Paladin", 4: "Hunter", 8: "Rogue", 16: "Priest", 64: "Shaman", 128: "Mage", 256: "Warlock",
    1024: "Druid",
}
CLASS_SORTS = {-81, -141, -261, -162, -262, -82, -161, -61, -263}
DAILY_WEEKLY_MONTHLY = 4096 | 32768 | 65536
MAX_LEVEL = 60


def ids(table) -> list[int]:
    return [v for v in table.values() if isinstance(v, int)] if isinstance(table, dict) else []


class World:
    """One faction's view of the data."""

    def __init__(self, data: dict, faction: str):
        self._inns = None
        self.faction = faction
        self.quests = data[faction]["quest"]
        self.npcs = data[faction]["npc"]
        self.objects = data[faction]["object"]
        self.items = data[faction]["item"]
        self.parent = data["parent"]
        self.seen = data["seen"]
        self.first = data["first"]
        self.entrances = data["dungeons"]
        self.alias = {area: main for main, (_, other) in DUNGEONS.items() for area in other}
        for area, row in data["dungeons"].items():
            if area in DUNGEONS:
                for other in ids(row.get(2)):
                    self.alias.setdefault(other, area)
        self.mask = questiedb.RACES["ALL_" + faction.upper()]
        self.required = {  # quests that others can't do without
            abs(p) for q in self.seen & self.quests.keys() for key in ("preQuestSingle", "preQuestGroup")
            for p in ids(self.quests[q].get(key))
        }
        self.mob_level: dict[str, int] = {}  # the lowest level of whoever has a name
        self.parts = {q: self.quests[q]["parentQuest"] for q in PARTS if q in self.quests}
        self.usable = {q for q in self.quests if self._usable(q)}
        self._places: dict = {}
        held = collections.Counter(i for item in self.items.values() for i in ids(item.get("objectDrops")))
        self.random_loot = {  # treasure chests with a bit of everything, and what only miners open
            i for i, n in held.items() if n >= RANDOM or re.search(r"(Vein|Deposit)$", self.objects.get(i, {}).get("name") or "")
        }
        self.usable -= {q for q in self.usable if self._behind_enemy_lines(q)}
        self.usable -= {  # started by something that only drops in a raid
            q for q in self.usable
            if not any(ids(self.quests[q]["startedBy"].get(k)) for k in (1, 2)) and not self.givers(q, "startedBy")
        }
        self.dungeon_of = {q: self._dungeon_of(q) for q in self.usable}
        self._prune_dungeons()
        self.dungeon_chain = self._dungeon_chain()

    # --- quests -----------------------------------------------------------------------------------------------------

    def _usable(self, q: int) -> bool:
        """A quest every character of the faction (or some of its races or classes) can do once while leveling."""
        x = self.quests[q]
        if q in SET_CHAIN or q in ELSEWHERE or q not in self.seen or not x.get("name") or not x.get("startedBy") or not x.get("finishedBy"):
            return False
        races = x.get("requiredRaces") or 0
        if races and not races & self.mask:
            return False
        if not self._serves_us(x["startedBy"]) or not self._serves_us(x["finishedBy"]):
            return False
        if (x.get("specialFlags") or 0) & 1 and q not in self.required and q not in self.parts or (x.get("questFlags") or 0) & DAILY_WEEKLY_MONTHLY:
            return False
        if x.get("requiredSkill") or x.get("requiredSpell") or x.get("requiredSpecialization") or x.get("requiredRanks"):
            return False
        reputation = x.get("requiredMinRep") or {}
        if (reputation.get(2) or 0) > 0:  # everyone starts at 0 or better with their own side
            return False
        sort = x.get("zoneOrSort") or 0
        if sort < 0 and sort not in CLASS_SORTS:
            return False
        area = self.area(sort) if sort > 0 else 0
        wanted = [self.items.get(row.get(1), {}).get("name") or "" for row in ((x.get("objectives") or {}).get(3) or {}).values()]
        if NOT_FOR_US.search(x["name"]) or (x.get("objectives") or {}).get(4):  # 4: a reputation to reach
            return False
        if SKILL_TO_REACH.search((x.get("triggerEnd") or {}).get(1) or ""):
            return False
        if x["name"].startswith("A Donation of ") or any("Mark of Honor" in name for name in wanted):
            return False  # cloth donations and battleground marks
        return not (area in RAIDS or area in BATTLEGROUNDS or area == 16941) and (x.get("questLevel") or 0) > -1

    def _behind_enemy_lines(self, q: int) -> bool:
        """Whether something has to be done in a capital of the other faction."""
        theirs = CAPITALS["Horde" if self.faction == "Alliance" else "Alliance"]
        areas = [{p[1] for p in goal["points"]} for goal in self.goals(q)]
        return any(a and a <= theirs for a in areas)

    def _serves_us(self, ends: dict) -> bool:
        """False when every NPC that gives (or takes) the quest belongs to the other faction."""
        npcs = ids(ends.get(1))
        theirs = CAPITALS["Horde" if self.faction == "Alliance" else "Alliance"]
        homes = [set((self.npcs.get(i, {}).get("spawns") or {}).keys()) for i in npcs]
        if npcs and all(home and home <= theirs for home in homes):
            return False
        sides = [self.npcs.get(i, {}).get("friendlyToFaction") or "AH" for i in npcs if i not in BOTH_FACTIONS]
        return len(sides) < len(npcs) or not sides or any(self.faction[0] in side for side in sides)

    def area(self, area: int) -> int:
        """The dungeon or outdoor zone an area belongs to."""
        for _ in range(4):
            if area in DUNGEONS or area in ZONES:
                return area
            if area in self.alias:
                return self.alias[area]
            up = self.parent.get(area)
            if not up or up == area:
                return area
            area = up
        return area

    def tags(self, q: int) -> tuple[str, ...]:
        """Race and class limits as RXPGuides tags, empty when the whole faction can take the quest."""
        x = self.quests[q]
        races = x.get("requiredRaces") or 0
        names = RACE_TAGS[self.faction]
        race = [] if not races or races & self.mask == self.mask else [n for bit, n in names.items() if races & bit]
        classes = x.get("requiredClasses") or 0
        klass = [] if not classes or classes & 1503 == 1503 else [n for bit, n in CLASS_TAGS.items() if classes & bit]
        if race and klass:
            return tuple(f"{r} {c}" for r in race for c in klass)
        return tuple(race or klass)

    def level(self, q: int) -> int:
        x = self.quests[q]
        quest_level = x.get("questLevel") or 0
        return min(MAX_LEVEL, max(1, x.get("requiredLevel") or 1, quest_level - 3))

    def foes(self, goal: dict, names: Sequence[str] = ()) -> int:
        """The level of the easiest mob an objective outside dungeons can be done with, or of the named ones among them;
        0 if it takes none, or unknown."""
        if goal["verb"] not in ("kill", "loot") or (goal["points"] and all(p[1] not in ZONES for p in goal["points"])):
            return 0
        return min((self.mob_level[n] for n in names or map(clean, goal["names"]) if self.mob_level.get(n)), default=0)

    def prereqs(self, q: int) -> list[list[int]]:
        """Each inner list is a set of alternatives: one of them must be turned in."""
        x = self.quests[q]
        out = []
        single = [abs(p) for p in ids(x.get("preQuestSingle"))]
        single = [p for p in single if p in self.quests]
        single = [p for p in single if self._same_people(p, q)]
        if single:
            out.append(single)
        for p in ids(x.get("preQuestGroup")):
            alternatives = [abs(p)] + [e for e in ids(self.quests.get(abs(p), {}).get("exclusiveTo")) if e in self.usable]
            alternatives = [a for a in alternatives if a in self.quests and self._same_people(a, q)]
            if alternatives:
                out.append(alternatives)
        return out

    def _same_people(self, p: int, q: int) -> bool:
        ends = self.quests[p].get("startedBy"), self.quests[p].get("finishedBy")
        if any(end and not self._serves_us(end) for end in ends):
            return False
        a, b = self.quests[p].get("requiredRaces") or 0, self.quests[q].get("requiredRaces") or 0
        if a and not a & self.mask or (a and b and not a & b & self.mask):
            return False
        a, b = self.quests[p].get("requiredClasses") or 0, self.quests[q].get("requiredClasses") or 0
        return not (a and b and not a & b)

    def exclusive(self, q: int) -> set[int]:
        out = {e for e in ids(self.quests[q].get("exclusiveTo")) if e in self.usable}
        return {e for e in out if self._same_people(e, q)}

    def closed_by(self, q: int) -> set[int]:
        """Quests after which this one can't be taken any more, while it doesn't close them: it leads up to them, so
        both can be done in that order."""
        if class_quest(self, q):
            return set()  # some of those choose between two ways
        return {o for o in self.exclusive(q) if q not in self.exclusive(o)}

    # --- places -----------------------------------------------------------------------------------------------------

    def spawns(self, kind: str, eid: int) -> list[tuple[int, float, float]]:
        """(area, x, y) of an NPC or object. Inside a dungeon x and y are None."""
        key = (kind, eid)
        if key not in self._places:
            row = (self.npcs if kind == "npc" else self.objects).get(eid) or {}
            out = []
            for area, points in (row.get("spawns") or {}).items():
                home = self.area(area) if isinstance(area, int) else 0
                for point in points.values() if isinstance(points, dict) else ():
                    x, y = point.get(1), point.get(2)
                    if home in DUNGEONS:
                        out.append((home, None, None))
                    elif area == BLACKROCK_MOUNTAIN:
                        out.append(BLACKROCK_DOOR)
                    elif area in ZONES and x is not None and y is not None and 0 <= x <= 100 and 0 <= y <= 100:
                        out.append((area, float(x), float(y)))
            self._places[key] = out
        return self._places[key]

    def _dungeon_of(self, q: int) -> int:
        """The dungeon a quest needs a visit to, or 0."""
        x = self.quests[q]
        sort = x.get("zoneOrSort") or 0
        area = self.area(sort) if sort > 0 else 0
        if area in DUNGEONS:
            return area
        for dungeon, keys in KEY_QUESTS.items():
            if q in keys:
                return dungeon
        if q in FILED_ELSEWHERE:
            return FILED_ELSEWHERE[q]
        for goal in self.goals(q):
            areas = {a for _, a, _, _ in goal["points"]}
            if areas and not areas & ZONES.keys():
                return min(areas & DUNGEONS.keys(), default=0)
        for field in ("startedBy", "finishedBy"):  # one that drops inside, or someone in there wants to see the player
            if self._all_inside(q, field):
                return min({row[2] for row in self.givers(q, field)} & DUNGEONS.keys(), default=0)
        return 0

    def _prune_dungeons(self) -> None:
        """Take out quests the log files under a dungeon although neither they nor the quests around them go there."""
        for dungeon in DUNGEONS:
            quests = {q for q, d in self.dungeon_of.items() if d == dungeon}
            links = collections.defaultdict(set)
            for q in quests:
                near = {p for alternatives in self.prereqs(q) for p in alternatives}
                near |= {self.quests[q].get("breadcrumbForQuestId"), self.quests[q].get("parentQuest")}
                near.add(self.quests[q].get("nextQuestInChain"))
                for p in near & quests:
                    links[p].add(q)
                    links[q].add(p)
            reached, todo = set(), [q for q in quests if self._visits(q, dungeon)]
            while todo:
                q = todo.pop()
                if q not in reached:
                    reached.add(q)
                    todo.extend(links[q])
            for q in quests - reached:
                self.dungeon_of[q] = 0

    def _visits(self, q: int, dungeon: int) -> bool:
        """Whether part of the quest is in the dungeon, at its door, or not known."""
        if q in KEY_QUESTS.get(dungeon, ()):
            return True
        givers = self.givers(q, "startedBy") + self.givers(q, "finishedBy")
        goals = self.goals(q)
        areas = {g[2] for g in givers if g[3] is None} | {p[1] for goal in goals for p in goal["points"] if p[2] is None}
        if dungeon in areas or any(not goal["points"] and goal["verb"] in ("get", "kill", "use") for goal in goals):
            return True
        task = " ".join(str(line) for line in (self.quests[q].get("objectivesText") or {}).values())
        if not any(goal["points"] for goal in goals) and DUNGEONS[dungeon][0].removeprefix("The ") in task:
            return True
        door = self.entrances.get(dungeon)
        spots = [spot for spot in ((door or {}).get(4) or {}).values() if spot.get(1) in ZONES]
        at_door = any(
            distance(world_xy(*(spot[k] for k in (1, 2, 3))), world_xy(*p[1:])) < BY_THE_DOOR
            for spot in spots for goal in goals for p in goal["points"] if p[2] is not None
        )
        return at_door and not self._needs_another(q, dungeon)

    def _needs_another(self, q: int, dungeon: int) -> bool:
        """Whether a quest that must be done before this one is done inside a different dungeon."""
        todo, done = [q], set()
        while todo:
            p = todo.pop()
            if p in done:
                continue
            done.add(p)
            if self.dungeon_of.get(p) not in (None, 0, dungeon) and self.inside(p):
                return True
            for alternatives in self.prereqs(p):
                todo.extend(alternatives)
        return False

    def inside(self, q: int) -> bool:
        """Whether part of the quest is done inside a dungeon, its start and its end included."""
        return self._all_inside(q, "startedBy") or self._all_inside(q, "finishedBy") or any(
            self.indoors(g) for g in self.goals(q)
        )

    @staticmethod
    def indoors(goal: dict) -> bool:
        """Whether it is done inside a dungeon: a stray mob elsewhere, one for ten inside, isn't where to go for it."""
        outside = sum(p[2] is not None for p in goal["points"])
        return bool(goal["points"]) and outside * 10 <= len(goal["points"]) - outside

    def _all_inside(self, q: int, field: str) -> bool:
        rows = self.givers(q, field)
        outdoor = [row for row in rows if row[3] is not None]
        if rows and rows[0][0].startswith("drop") and len(outdoor) < min(PLENTY, len(rows)):
            return True  # a stray one by the door: the item is meant to drop inside
        return bool(rows) and not outdoor

    def _dungeon_chain(self) -> dict[int, set[int]]:
        """quest -> the dungeons whose quests it leads to."""
        chain: dict[int, set[int]] = collections.defaultdict(set)
        for q, dungeon in self.dungeon_of.items():
            if not dungeon:
                continue
            todo, done = [q], set()
            while todo:
                p = todo.pop()
                if p in done:
                    continue
                done.add(p)
                if p != q:
                    chain[p].add(dungeon)
                for alternatives in self.prereqs(p):
                    todo.extend(alternatives)
        return chain

    def goals(self, q: int) -> list[dict]:
        """The quest's objectives in quest log order: {'points': [(entity, area, x, y)], 'verb', 'names', 'index'}."""
        x = self.quests[q]
        rows = []
        objectives = x.get("objectives") or {}

        def add(kind, sources, verb, item=None):
            points = [(name, *place) for name, places in sources for place in places]
            names = list(dict.fromkeys(name for name, _ in sources))
            rows.append({"kind": kind, "points": points, "verb": verb, "names": names, "item": item, "sources": sources})

        npc = lambda i: (self.npcs.get(i, {}).get("name"), self.spawns("npc", i))  # noqa: E731
        obj = lambda i: (self.objects.get(i, {}).get("name"), self.spawns("object", i))  # noqa: E731
        named = lambda pairs: [p for p in pairs if p[0]]  # noqa: E731

        for row in (objectives.get(1) or {}).values():
            entity = self.npcs.get(row.get(1), {})
            # A new NPC the data has no side for: with an item to use on it, it may well be friendly.
            unsure = x.get("sourceItemId") and not entity.get("friendlyToFaction") and entity.get("factionID") is None
            verb = self._approach(row.get(1))
            tame = q in USE_ON or x["name"] == "Taming the Beast"
            add("creature", named([npc(row.get(1))]), "use" if row.get(2) or tame or (unsure and verb == "kill") else verb)
        for row in (objectives.get(2) or {}).values():
            add("object", named([obj(row.get(1))]), "use")
        for row in (objectives.get(3) or {}).values():
            item = self.items.get(row.get(1), {})
            if not any(item.get(k) for k in SOURCES) and not self._crafted(item):  # it is in something else
                for box in ids(item.get("itemDrops")):
                    item = {k: v for k, v in self.items.get(box, {}).items() if k in SOURCES} | item
            made = item.get("class") == TRADE_GOODS or (item.get("class") == 0 and self._crafted(item))
            holders = ids(item.get("objectDrops"))
            if made or item.get("npcDrops") or item.get("vendors"):
                holders = [i for i in holders if i not in self.random_loot]
            parts = [p for p in ids(item.get("questRewards")) if self.parts.get(p) == q]
            if parts:
                add("item", named([npc(i) for p in parts for i in ids((self.quests[p].get("finishedBy") or {}).get(1))]), "ask", item.get("name"))
                rows[-1]["earned"] = parts
                continue
            sides = ("AH", self.faction[0], None) if item.get("class") == QUEST_ITEM else ("AH", self.faction[0])
            shops = [i for i in ids(item.get("vendors")) if self.npcs.get(i, {}).get("friendlyToFaction") in sides]
            friends = [i for i in ids(item.get("npcDrops")) if self._approach(i) == "talk" and i not in shops]
            sources = {
                "open": named([obj(i) for i in holders]),
                "loot": named([npc(i) for i in ids(item.get("npcDrops")) if i not in friends + shops]),
                "buy": named([npc(i) for i in shops]),
                "ask": named([npc(i) for i in friends or self._rewarders(q, item)]),
            }
            verb, far = self._nearest_source(q, sources)
            before = {p for alternatives in self.prereqs(q) for p in alternatives}
            given = {self.quests[p].get("sourceItemId") for p in before}
            rewarded = bool(before & set(ids(self.items.get(row.get(1), {}).get("questRewards"))))
            handed = self.items.get(x.get("sourceItemId"), {}).get("name")  # may be a copy of the item with its own number
            starter = ids((x.get("startedBy") or {}).get(3))
            if x.get("sourceItemId") in ids(item.get("itemDrops")):
                add("item", [], "unpack", item.get("name"))
            elif row.get(1) in GIVEN | {x.get("sourceItemId"), *starter} or (row.get(1) in given and not verb) or (
                rewarded and verb != "loot"
            ) or (handed and handed == item.get("name")):
                add("item", [], "have", item.get("name"))
            elif (made and (not verb or far or (verb == "loot" and item["class"] == 0))) or (not verb and self._crafted(item)):
                add("item", [], "bring", item.get("name"))
            elif verb == "ask" and not friends:
                add("item", sources[verb], verb, item.get("name"))
                rows[-1]["earned"] = [p for p in ids(item.get("questRewards")) if p != q and p in self.quests]
            elif verb == "buy" and item.get("class") == QUEST_ITEM:
                add("item", sources[verb], "ask", item.get("name"))
            else:
                add("item", sources.get(verb, []), verb or "get", item.get("name"))
        for row in (objectives.get(5) or {}).values():
            mobs = ids(row.get(1))
            ours = any(self.npcs.get(i, {}).get("friendlyToFaction") == self.faction[0] for i in mobs)
            peaceful = mobs and all(self._approach(i) == "talk" or (ours and self._approach(i) == "use") for i in mobs)
            add("kill", named([npc(i) for i in mobs]), "use" if peaceful or q in USE_ON else "kill")
        for row in (objectives.get(6) or {}).values():
            add("spell", [], "cast")
        trigger = x.get("triggerEnd") or {}
        following = self.quests.get(x.get("nextQuestInChain"), {})
        asked = {row.get(2) for kind in (1, 2) for row in ((following.get("objectives") or {}).get(kind) or {}).values()}
        if trigger and (trigger == following.get("triggerEnd") or trigger.get(1) in asked):
            trigger = {}  # that is what the next quest asks, this one only leads to it
        if trigger.get(2):
            places = []
            for area, points in trigger[2].items():
                home = self.area(area)
                for point in points.values():
                    if home in DUNGEONS:
                        places.append((home, None, None))
                    elif area in ZONES:
                        places.append((area, float(point.get(1)), float(point.get(2))))
            home = self.area(x.get("zoneOrSort") or 0)
            twin = next((row for row in rows if row["kind"] == "creature" and all(HIDDEN.search(n) for n in row["names"])
                         and row["points"] and {p[1] for p in row["points"]} == {home} <= DUNGEONS.keys()), None)
            if twin:  # the same objective twice: inside as a helper nobody sees, and with its name at a spot that may be anywhere
                rows.remove(twin)
                places = [tuple(place) for _, *place in twin["points"]]
            add("event", [(trigger.get(1) or "Go to the marked place", places)], "event")

        if not rows and q >= FIRST_NEW_QUEST and UNLISTED.search(self.text(q)):
            add("log", [], "log")
        kinds = {r["kind"] for r in rows}
        for hint, kind in (("killCredit", "kill"), ("object", "object"), ("item", "item"), ("event", "event"), ("spell", "spell")):
            if q in self.first.get(hint, ()):
                rows.sort(key=lambda r, k=kind: r["kind"] != k)
        extra = [
            pair
            for row in (x.get("extraObjectives") or {}).values()
            for pair in self._extra(row)
        ]
        sort = x.get("zoneOrSort") or 0
        home = self.area(sort) if sort > 0 else 0
        placed = [row for row in rows if row["points"]]
        areas = {p[1] for row in placed for p in row["points"]}
        if sort > 0 and home not in DUNGEONS and len(areas) == 1 and areas <= DUNGEONS.keys():
            home = min(areas)  # filed elsewhere, but all that is known of it is in one dungeon
        elif q in FILED_ELSEWHERE:
            home = FILED_ELSEWHERE[q]
        elif sort <= 0:  # a class quest: where its other parts are done
            ends = {g[2] for g in self.givers(q, "finishedBy")}
            home = next((a for a in (areas, ends) if len(a) == 1 and a <= DUNGEONS.keys()), {0}).copy().pop()
        if home in DUNGEONS and not extra and all(all(p[2] is None for p in row["points"]) for row in placed):
            for row in rows:  # a dungeon's quest with an unknown place: inside, the quest log says where
                if not row["points"] and row["verb"] not in ("bring", "have", "cast", "unpack"):
                    row["points"] = [(name, home, None, None) for name in row["names"] or [""]]
        for index, row in enumerate(rows, 1):
            row["index"] = index
            row["mixed"] = len(kinds) > 1
            if not row["points"] and extra:
                row["points"] = [(name, *place) for name, places in extra for place in places]
                row["names"] = [name for name, _ in extra]
                if row["verb"] in ("have", "get", "cast"):
                    row["verb"] = "extra"
        if q in INSIDE_FIRST:
            area, name, text = INSIDE_FIRST[q]
            rows.insert(0, {
                "kind": "note", "points": [(name, area, None, None)], "verb": "note", "names": [name], "item": None,
                "sources": [], "text": text, "index": 0, "mixed": False,
            })
        return rows

    def text(self, q: int) -> str:
        return " ".join(t for t in (self.quests[q].get("objectivesText") or {}).values() if isinstance(t, str))

    def amount(self, q: int, goal: dict) -> int | None:
        """How many of its item or enemies an objective asks for, by the quest's text. None if that doesn't say."""
        names = lambda g: [clean(g["item"])] if g["item"] else [clean(n) for n in g["names"]]  # noqa: E731
        text = clean(self.text(q))
        for name in names(goal):
            if name in AMOUNTS.get(q, {}):
                return AMOUNTS[q][name]
        found = {number_before(text, name) for name in names(goal)} - {None}
        if not found:  # "7 Tidehunters, 7 Warriors" for Murloc Tidehunter and Murloc Warrior
            others = [name for g in self.goals(q) if g["index"] != goal["index"] for name in names(g)]
            for name in names(goal):
                words = name.split()
                ends = [" ".join(words[k:]) for k in range(1, len(words)) if not re.search(r"\d", " ".join(words[:k]))]
                ends = [end for end in ends if not any(other.endswith(end) for other in others)]
                found |= {next((n for n in (number_before(text, end) for end in ends) if n and n > 1), None)} - {None}
        return found.pop() if len(found) == 1 else None

    def tool(self, q: int, goal: dict) -> str:
        """The name of the item the quest gives to use for this objective, as opposed to something to read or deliver."""
        item = self.items.get(self.quests[q].get("sourceItemId"), {})
        name = clean(item.get("name") or "")
        if not name or name in NO_TOOLS or (READABLE.search(name) and q != 2937) or goal["item"] in NO_TOOLS:
            return ""
        used = re.search(rf"\b(use|using)\b[^.]*{re.escape(name)}", clean(self.text(q)), re.I)
        if not used and not (item.get("flags") or 0) & USABLE:
            return ""
        words = lambda text: set(re.findall(r"[\w']{4,}", text.lower())) - {"empty", "filled", "full", "from", "with"}
        same = [
            g["item"] for g in self.goals(q)
            if g["verb"] != "have" and g["item"] and g["item"] not in NO_TOOLS and words(g["item"]) & words(name)
        ]
        return name if not same or goal["item"] in same else ""  # an empty vial is for the filled vial

    def _rewarders(self, q: int, item: dict) -> list[int]:
        """Who hands the item out for another quest, when nothing else is known to give it."""
        if self._crafted(item) or any(item.get(k) for k in ("npcDrops", "objectDrops", "vendors")):
            return []
        return [
            i for p in ids(item.get("questRewards")) if p != q and p in self.quests
            for i in ids((self.quests[p].get("finishedBy") or {}).get(1)) if self._approach(i) == "talk"
        ]

    def traded_for(self, q: int, name: str) -> list[tuple[str, int | None]]:
        """What to bring, and how many, to whoever hands an item of this quest out, when a small quest on the side says so."""
        for row in ((self.quests[q].get("objectives") or {}).get(3) or {}).values():
            item = self.items.get(row.get(1), {})
            for p in ids(item.get("questRewards")) if item.get("name") == name else ():
                if self.quests.get(p, {}).get("parentQuest") == q:
                    goals = self.goals(p)
                    if goals and all(g["verb"] in ("bring", "buy") for g in goals):
                        return [(g["item"], self.amount(p, g)) for g in goals]
        return []

    @staticmethod
    def _crafted(item: dict) -> bool:
        """Potions, food and gear without a known source: made by a profession, unless a quest hands them out."""
        made = (item.get("requiredLevel") or 0) > 1 or item.get("flags") == CRAFTED
        return item.get("class") in (0, 2, 4) and made

    def _approach(self, i: int) -> str:
        """What an objective wants from an NPC: 'talk', 'kill', or 'use' when the data can't tell."""
        row = self.npcs.get(i, {})
        side = row.get("friendlyToFaction") or ""
        if row.get("name") in NEUTRAL_LEADERS:
            return "talk"
        if side and self.faction[0] not in side:
            return "kill"
        if not side and row.get("factionID"):
            return "kill"  # known to be nobody's friend, even if some players get quests there
        if row.get("questStarts") or row.get("questEnds"):
            return "talk"
        if not side:
            return "kill"
        if side == "AH" and row.get("rank") and row.get("factionID") != FRIENDLY_TO_ALL:
            return "kill"  # a boss that talks first
        if side == "AH" and not (row.get("npcFlags") or 0) & 3 and row.get("factionID") not in (None, FRIENDLY_TO_ALL):
            return "kill"
        return "talk" if side != "AH" and (row.get("npcFlags") or 0) & 3 else "use"

    def _around(self, q: int) -> list[int]:
        """The areas a quest belongs to: where its log entry files it, then where it starts and ends."""
        x = self.quests[q]
        sort = x.get("zoneOrSort") or 0
        out = [self.area(sort)] if sort > 0 else []
        for field in ("startedBy", "finishedBy"):
            for i in ids((x.get(field) or {}).get(1)):
                out += [place[0] for place in self.spawns("npc", i)[:3]]
            for i in ids((x.get(field) or {}).get(2)):
                out += [place[0] for place in self.spawns("object", i)[:3]]
        return list(dict.fromkeys(out))

    def _nearest_source(self, q: int, sources: dict[str, list]) -> tuple[str, bool]:
        """The kind of source closest to the quest, and whether even that is outside its zones."""
        around = self._around(q)
        continents = {ZONES[a][2] for a in around if a in ZONES}
        best = (3, "")
        for verb, rows in sources.items():
            areas = {place[0] for _, places in rows for place in places}
            if areas:
                same = any(a in ZONES and ZONES[a][2] in continents for a in areas)
                score = 0 if areas & set(around) else 1 if same or areas & DUNGEONS.keys() else 2
                if score < best[0]:
                    best = (score, verb)
        return best[1], best[0] > 0

    def innkeepers(self) -> list[tuple]:
        if self._inns is None:
            self._inns = [
                world_xy(area, x, y) for n, row in self.npcs.items() if clean(row.get("name") or "").startswith("Innkeeper ")
                for area, x, y in self.spawns("npc", n) if area in ZONES and x is not None
            ]
        return self._inns

    def near(self, q: int, points: list[tuple]) -> list[tuple]:
        """The spawn points (name, area, x, y) that make sense for the quest: its own zones, else its continent."""
        around = self._around(q)
        for area in around:
            here = [p for p in points if p[1] == area]
            if here:
                return here
        continents = {ZONES[a][2] for a in around if a in ZONES}
        return [p for p in points if ZONES[p[1]][2] in continents] or points

    def _extra(self, row) -> list:
        out = []
        for ref in (row.get(5) or {}).values():
            kind = {"monster": "npc", "object": "object"}.get(ref.get(1))
            if kind:
                table = self.npcs if kind == "npc" else self.objects
                name = table.get(ref.get(2), {}).get("name")
                if name:
                    out.append((name, self.spawns(kind, ref.get(2))))
        spawnlist = row.get(1)
        if isinstance(spawnlist, dict):
            places = [
                (a, float(p.get(1)), float(p.get(2)))
                for a, pts in spawnlist.items() if a in ZONES for p in pts.values() if p.get(1) is not None
            ]
            if places:
                out.append(("the marked place", places))
        return out

    def givers(self, q: int, field: str) -> list[tuple]:
        """(kind, name, area, x, y, item) for everything that starts (or ends) a quest."""
        table = self.quests[q].get(field) or {}
        out = []
        for eid in ids(table.get(1)):
            for place in self.spawns("npc", eid):
                out.append(("npc", self.npcs[eid].get("name"), *place, None))
        for eid in ids(table.get(2)):
            for place in self.spawns("object", eid):
                out.append(("object", self.objects[eid].get("name"), *place, None))
        if not out and field == "startedBy":
            for item in ids(table.get(3)):
                row = self.items.get(item, {})
                for kind, key in (("npc", "npcDrops"), ("object", "objectDrops")):
                    for eid in ids(row.get(key)):
                        boss = kind == "npc" and self.npcs.get(eid, {}).get("rank")
                        if boss and row.get("objectDrops"):
                            continue
                        name = (self.npcs if kind == "npc" else self.objects).get(eid, {}).get("name")
                        for place in self.spawns(kind, eid):
                            friend = kind == "npc" and not boss and self._approach(eid) == "talk"
                            out.append(("drop-friend" if friend else "drop-" + kind, name, *place, item))
            home = self.area(self.quests[q].get("zoneOrSort") or 0)
            for item in ids(table.get(3))[:1] if not out else ():
                name = self.items.get(item, {}).get("name")
                before = [p for alternatives in self.prereqs(q) for p in alternatives]
                row = self.items.get(item, {})
                for p in before[:1] if not row.get("npcDrops") and not row.get("objectDrops") else ():  # the reward of the quest before
                    out += [("drop-reward", name, *g[2:5], item) for g in self.givers(p, "finishedBy")[:1]]
                if not before and home in DUNGEONS:
                    out.append(("drop-somewhere", name, home, None, None, item))
        return [g for g in out if g[1]]


# --- places on the ground -------------------------------------------------------------------------------------------


def world_xy(area: int, x: float, y: float) -> tuple[int, float, float]:
    _, _, continent, left, right, top, bottom = ZONES[area]
    return continent, left + (right - left) * x / 100, top + (bottom - top) * y / 100


def distance(a, b) -> float:
    if a[0] != b[0]:
        return OFF_CONTINENT
    d = math.hypot(a[1] - b[1], a[2] - b[2])
    return d if d < 2500 else 2500 + (d - 2500) * 0.4  # far trips are mostly flown


def clusters(points: list[tuple], limit: int = 5) -> list[tuple]:
    """The densest spots among spawn points: (area, x, y, names there), best first."""
    if not points:
        return []
    by_area = collections.defaultdict(list)
    for name, area, x, y in points:
        by_area[area].append((name, *world_xy(area, x, y)[1:], x, y))
    found = []
    for area, rows in by_area.items():
        left = rows if len(rows) <= 400 else rows[:: len(rows) // 400 + 1]
        while left and len(found) < 40:
            cells = collections.Counter((int(r[1] // 110), int(r[2] // 110)) for r in left)
            best = max(
                left,
                key=lambda r: sum(
                    cells[(int(r[1] // 110) + i, int(r[2] // 110) + j)] for i in (-1, 0, 1) for j in (-1, 0, 1)
                ),
            )
            near = [r for r in left if math.hypot(r[1] - best[1], r[2] - best[2]) <= 160]
            cx, cy = sum(r[1] for r in near) / len(near), sum(r[2] for r in near) / len(near)
            spot = min(near, key=lambda r: math.hypot(r[1] - cx, r[2] - cy))
            names = [n for n, _ in collections.Counter(r[0] for r in near).most_common(4)]
            found.append((len(near), area, spot[3], spot[4], names))
            left = [r for r in left if r not in near]
    found.sort(key=lambda f: (-f[0], f[1], f[2], f[3]))
    top = found[0][0]
    return [(a, x, y, names) for n, a, x, y, names in found if n >= max(1, top * 0.4)][:limit]


# --- stops and routes -----------------------------------------------------------------------------------------------


class Node:
    """One thing to do: accept ('A'), an objective ('D'), turn in ('T'), turn in if you have it ('O'), level check ('L')."""

    # place: (continent, yards, yards, zone)
    __slots__ = ("kind", "quest", "goal", "places", "at", "place", "exit", "level", "stage", "dungeon")

    def __init__(self, kind, quest=0, goal=None, places=(), level=0, dungeon=0):
        self.kind, self.quest, self.goal, self.level, self.dungeon = kind, quest, goal, level, dungeon
        self.places = list(places)  # (area, x, y, info)
        self.stage = 0
        self.exit = None  # the place an escort that starts here ends
        self.choose(0)

    def choose(self, i: int) -> None:
        self.at = self.places[i] if self.places else None
        self.place = self.ground()

    def ground(self) -> tuple[int, float, float, int] | None:
        """Where the stop is in the world. Inside a dungeon is a walk away from its door, so nothing outside is done
        between two stops inside."""
        if not self.at:
            return None
        continent, x, y = world_xy(*self.at[:3])
        return continent, x + (INSIDE if self.dungeon or (self.kind in "ATO" and len(self.at[3]) > 3) else 0), y, self.at[0]


def leg(a: Node | None, b: Node | None) -> float:
    if a is None or b is None or a.place is None or b.place is None:
        return 0.0
    here = a.exit or a.place
    if here == b.place:
        return 0.0
    return distance(here, b.place) + STOP + (BORDER if here[3] != b.place[3] else 0)


def improve(order: list[int], nodes: list[Node], after: list[set[int]], start: Node | None = None, fixed=frozenset()) -> list[int]:
    """Move runs of one to four stops while that shortens the trip and breaks no order rule. Runs with a `fixed` stop
    stay where they are."""
    n = len(order)
    spots: dict = {}  # nodes that share a place share a row of distances; the last row is "nowhere"
    where_is = [spots.setdefault((node.place, node.exit), len(spots)) for node in nodes]
    holders = {k: node for node, k in zip(nodes, where_is)}
    table = [[leg(holders[a], holders[b]) for b in range(len(spots))] + [0.0] for a in range(len(spots))]
    table.append([leg(start, holders[b]) for b in range(len(spots))] + [0.0])
    row = [table[k] for k in where_is] + [table[-1]]  # row[-1] is the row of "nowhere", as is where_is[-1]
    where_is.append(len(spots))

    improved, rounds = True, 0
    while improved and rounds < 100:
        improved = False
        rounds += 1
        for size in (1, 2, 3, 4):
            i = 0
            while i + size <= n:
                first, last = order[i], order[i + size - 1]
                before = order[i - 1] if i else -1
                behind = order[i + size] if i + size < n else -1
                to_first, from_last = where_is[first], row[last]
                gain = row[before][to_first] + from_last[where_is[behind]] - row[before][where_is[behind]]
                if gain <= 1 or (fixed and not fixed.isdisjoint(order[i : i + size])):
                    i += 1
                    continue
                run = order[i : i + size]
                best, where = gain - 1.0, None  # the cheapest place to put the run instead
                blocked = after[first] if size == 1 else set().union(*(after[r] for r in run))
                j = i + size
                while j < n and order[j] not in blocked:  # later
                    here = row[order[j]]
                    nxt = where_is[order[j + 1]] if j + 1 < n else where_is[-1]
                    cost = here[to_first] + from_last[nxt] - here[nxt]
                    if cost < best:
                        best, where = cost, j + 1
                    j += 1
                j = i - 1
                while j >= 0 and after[order[j]].isdisjoint(run):  # earlier
                    prv = row[order[j - 1]] if j else row[-1]
                    here = where_is[order[j]]
                    cost = prv[to_first] + from_last[here] - prv[here]
                    if cost < best:
                        best, where = cost, j
                    j -= 1
                if where is not None:
                    rest = order[:i] + order[i + size :]
                    at = where - size if where > i else where
                    order = rest[:at] + run + rest[at:]
                    improved = True
                i += 1
    return order


def length(order: list[int], nodes: list[Node], start: Node | None = None) -> float:
    total, last = 0.0, start
    for i in order:
        if nodes[i].place is None:
            continue
        total += leg(last, nodes[i])
        last = nodes[i]
    return total


def closure(keep: list[int], after: list[set[int]]) -> list[set[int]]:
    """The order rules between the kept stops, including those that ran through stops left out."""
    position = {i: k for k, i in enumerate(keep)}
    out = []
    for i in keep:
        found, todo, seen = set(), list(after[i]), set()
        while todo:
            j = todo.pop()
            if j in position:
                found.add(position[j])
            elif j not in seen:
                seen.add(j)
                todo.extend(after[j])
        out.append(found)
    return out


def solve(nodes: list[Node], after: list[set[int]], narrow=frozenset(), escorts=(), start: Node | None = None) -> list[int]:
    """A short order for the nodes; `after[i]` holds the nodes that must come later than i.

    Each of the `escorts` (accept, objective) is one stop with a way in and a way out. Stops for a few races or classes
    (`narrow`) are fitted into the route of everybody else. Stops without a place, such as an item to bring, are left
    out of the search and then done as soon as they can be."""
    after = [set(rest) for rest in after]
    tail = {}
    for a, d in escorts:
        if nodes[a].places and nodes[d].places and a not in tail and not any(
            d in rest and i != a and not _reaches(after, i, a) and _reaches(after, a, i) for i, rest in enumerate(after)
        ):
            tail[a] = d
            nodes[a].exit = nodes[d].place
            after[a] = (after[a] | after[d]) - {d}
            for i, rest in enumerate(after):
                if d in rest and i != a:
                    rest.discard(d)
                    rest.add(a)
            after[d] = set()
    gone = set(tail.values())
    placed = [i for i, node in enumerate(nodes) if node.places and i not in gone]
    common = [i for i in placed if i not in narrow]
    if not common or len(common) == len(placed):
        order = [placed[k] for k in route([nodes[i] for i in placed], closure(placed, after), start)] if placed else []
    else:
        order = [common[k] for k in route([nodes[i] for i in common], closure(common, after), start)]
        order = fit_in(order, placed, nodes, after, start)

    before: dict[int, set[int]] = collections.defaultdict(set)
    for i, rest in enumerate(after):
        for j in rest:
            before[j].add(i)
    waiting = [i for i in range(len(nodes)) if i not in gone and i not in set(placed)]
    while waiting:
        ready = [i for i in waiting if before[i].isdisjoint(waiting)]
        if not ready:
            raise ValueError("prerequisites form a circle")
        for i in ready:
            at = max((k + 1 for k, j in enumerate(order) if j in before[i]), default=0)
            # finish what else there is to do at that spot first
            while 0 < at < len(order) and order[at] not in after[i] and nodes[order[at]].place == nodes[order[at - 1]].place:
                at += 1
            order.insert(at, i)
            waiting.remove(i)
    position = {i: k for k, i in enumerate(order)}
    if any(position[i] > position[j] for i in position for j in after[i]):
        raise AssertionError("a stop comes before one it depends on")
    return [j for i in order for j in ((i, tail[i]) if i in tail else (i,))]


def _reaches(after: list[set[int]], a: int, b: int) -> bool:
    todo, seen = [a], set()
    while todo:
        for j in after[todo.pop()] - seen:
            if j == b:
                return True
            seen.add(j)
            todo.append(j)
    return False


def fit_in(order: list[int], placed: list[int], nodes: list[Node], after: list[set[int]], start: Node | None) -> list[int]:
    """Put the other placed stops into a route that is already good, each where it costs least."""
    rules = closure(placed, after)
    index = {i: k for k, i in enumerate(placed)}
    full = closure(list(range(len(placed))), rules)
    for k in range(len(placed)):  # everything that comes later, not just the next stop
        todo = list(full[k])
        while todo:
            for j in rules[todo.pop()] - full[k]:
                full[k].add(j)
                todo.append(j)
    order = [index[i] for i in order]
    fixed = frozenset(order)
    some = [nodes[i] for i in placed]
    left = sorted((k for k in range(len(placed)) if k not in fixed), key=lambda k: (-len(full[k]), k))
    for k in left:  # those with the most behind them first: a stop never comes before one it depends on
        low = max((at + 1 for at, j in enumerate(order) if k in full[j]), default=0)
        high = min((at for at, j in enumerate(order) if j in full[k]), default=len(order))
        costs = []
        for at in range(low, high + 1):
            prv = some[order[at - 1]] if at else start
            nxt = some[order[at]] if at < len(order) else None
            cost = leg(prv, some[k]) + leg(some[k], nxt) - leg(prv, nxt)
            apart = at and nxt and prv.place[0] == nxt.place[0] and distance(prv.place, nxt.place) <= SAME_STEP
            if apart and some[k].place not in (prv.place, nxt.place):
                cost += 300  # those two are one step for everybody else
            follows = at and prv.place == some[k].place and k in rules[order[at - 1]]
            costs.append((round(cost), not follows, -at))
        # At the same cost, right after what it follows at that spot, or else later: after what everybody does there, and
        # after everybody has gone in.
        order.insert(-min(costs)[2], k)
    for _ in range(4):
        order = improve(order, some, rules, start, fixed)
        if not relocate(order, some, fixed):
            break
    return [placed[k] for k in order]


def route(nodes: list[Node], after: list[set[int]], start: Node | None = None, tries: int = 12) -> list[int]:
    """`solve` for stops that all have a place and count for everybody."""
    n = len(nodes)
    need = [0] * n
    for later in after:
        for j in later:
            need[j] += 1
    rng = random.Random(7)

    def greedy(noise: float) -> list[int]:
        left = need[:]
        ready = sorted(i for i in range(n) if not left[i])
        order, here = [], start
        while ready:
            def cost(i):
                node = nodes[i]
                base = leg(here, node)
                base *= 1 + noise * rng.random()
                return base + (120 if node.kind == "D" else 0)

            pick = min(ready, key=lambda i: (cost(i), i))
            ready.remove(pick)
            order.append(pick)
            here = nodes[pick]
            for j in sorted(after[pick]):
                left[j] -= 1
                if not left[j]:
                    ready.append(j)
        if len(order) != n:
            raise ValueError("prerequisites form a circle")
        return order

    best, best_length = None, math.inf
    for attempt in range(tries):
        order = greedy(0.0 if attempt == 0 else 0.6)
        order = improve(order, nodes, after, start)
        for _ in range(4):
            if not relocate(order, nodes):
                break
            order = improve(order, nodes, after, start)
        total = length(order, nodes, start)
        if total < best_length - 1:
            best, best_length = (order, [node.at for node in nodes]), total
    order, places = best
    for node, at in zip(nodes, places):
        node.at = at
        node.place = node.ground()
    return order


def relocate(order: list[int], nodes: list[Node], fixed=frozenset()) -> bool:
    """Use whichever spawn area or quest giver lies best between the stops around it."""
    changed = False
    located = [i for i in order if nodes[i].place is not None]
    for k, i in enumerate(located):
        node = nodes[i]
        if len(node.places) < 2 or i in fixed:
            continue
        before = nodes[located[k - 1]] if k else None
        behind = nodes[located[k + 1]] if k + 1 < len(located) else None
        now = node.at
        costs = []
        for c in range(len(node.places)):
            node.choose(c)
            costs.append((leg(before, node) + leg(node, behind) + 60 * c * (node.kind == "D"), c))
        best = min(costs)[1]
        node.choose(best)
        changed |= node.at != now
    return changed


# --- guides ---------------------------------------------------------------------------------------------------------


class Guide:
    def __init__(self, world: World, quests: set[int], home: int, dungeon: int = 0, to_the_door: bool = False):
        self.w, self.home, self.dungeon = world, home, dungeon
        self.to_the_door = to_the_door  # only what can be done before the first visit
        self.ready: set[int] = set()  # the dungeon's quests in the log at the door
        self.undone: dict[int, list[dict]] = {}  # kept quests -> what is left to do in other zones
        self.before_door: set[int] = set()  # the stops before the first time inside
        self.finished: set[int] = set()  # its quests that are done before the door
        self.first_visit: set[int] = set()  # its quests that open inside on the first visit
        self.partial: set[int] = set()  # quests with objectives left for later
        self.outside: dict[int, list[list[int]]] = {}  # quest -> prerequisites done in other guides
        self.carry: set[int] = set()  # accepted here, turned in when the player gets to where it ends
        self.brought: set[int] = set()  # accepted elsewhere, on the way here
        self.lead_ins: dict[int, set[int]] = {}  # quest from elsewhere -> the ones it opens here
        self.low, self.high = 0, MAX_LEVEL  # the levels of a part of a zone
        self.earlier: dict[int, str] = {}  # quest -> the levels of the zone's earlier part that has it
        self.audience: dict[int, tuple[str, ...]] = {}  # race and class tags, where narrower than the quest's own
        self.near = {home}  # the zone, with the capital beside it
        self.arriving: set[int] = set()
        self.quests = self._select(set(quests))
        self.nodes: list[Node] = []
        self.after: list[set[int]] = []
        self.before_portal: dict[int, bool] = {}  # objectives outside the instance -> whether there is more inside

    # which quests

    def _select(self, quests: set[int]) -> set[int]:
        w = self.w
        children = collections.Counter(p for q in quests for alt in w.prereqs(q) for p in alt)
        for q in sorted(quests):  # of quests that rule each other out, keep the one that leads further
            if q not in quests:
                continue
            for other in sorted(w.exclusive(q) - w.closed_by(q)):
                if other in quests and other != q and not self._differ(q, other):
                    if (-children[q], q) <= (-children[other], other):
                        quests.discard(other)
                    else:
                        quests.discard(q)
                        break
        while True:
            gone = {q for q in quests if not self._stops_known(q)}
            if not gone:
                break
            quests -= gone
        for q in sorted(quests):
            for alternatives in w.prereqs(q):
                if not any(p in quests for p in alternatives):
                    self.outside.setdefault(q, []).append(alternatives)
        while True:  # a quest that follows one with outside prerequisites, or is a part of it, depends on them as well
            grown = False
            for q in sorted(quests):
                if q in w.parts and w.quests[q].get("parentQuest") in self.outside and q not in self.outside:
                    self.outside[q] = []
                    grown = True
                for alternatives in w.prereqs(q):
                    inside = [p for p in alternatives if p in quests]
                    if inside and all(p in self.outside for p in inside) and q not in self.outside:
                        self.outside[q] = [inside]
                        grown = True
            if not grown:
                break
        return quests

    def _differ(self, a: int, b: int) -> bool:
        x, y = set(self.w.tags(a)), set(self.w.tags(b))
        return bool(x and y and not x & y)

    def _stops_known(self, q: int) -> bool:
        return bool(self._ends(q, "startedBy") and (self._ends(q, "finishedBy") or q in self.carry))

    def _ends(self, q: int, field: str) -> list[tuple]:
        """Places to accept or turn in, the guide's own zone first."""
        rows = self.w.givers(q, field)
        out = []
        drops = [r for r in rows if r[0].startswith("drop")]
        if drops:
            outdoor = [(r[1], r[2], r[3], r[4]) for r in drops if r[3] is not None]
            within = [r for r in drops if r[3] is None and r[2] in DUNGEONS]
            if within and len(outdoor) < PLENTY:  # a stray one by the door: it is meant to drop inside
                outdoor = []
                within = [r for r in within if r[2] == self.dungeon] or within
                drops = [r for r in within if r[2] == within[0][2]]
            own = [p for p in outdoor if p[1] in self.near]
            for area, x, y, names in clusters(own or self.w.near(q, outdoor)):
                info = next(r for r in drops if r[1] == names[0])
                out.append((area, x, y, (info[0], names, info[5])))
            if not out:
                names = list(dict.fromkeys(r[1] for r in drops if r[0] == drops[0][0] and r[2] == drops[0][2]))
                out = [self._entrance(drops[0][2], (drops[0][0], names[:4], drops[0][5]))]
        else:
            for kind, name, area, x, y, _ in rows:
                if x is None:
                    out.append(self._entrance(area, (kind, [name], None)))
                else:
                    out.append((area, x, y, (kind, [name], None)))
        out = [o for o in out if o]
        own = [o for o in out if o[0] in self.near]
        return (own or out)[:12]

    def _by_the_door(self, spots: list[tuple]) -> bool:
        door = self._entrance(self.dungeon, ())
        return bool(door and spots) and all(distance(world_xy(*door[:3]), world_xy(*p[1:])) < BY_THE_DOOR for p in spots)

    def _stays_inside(self, q: int) -> bool:
        """Whether a quest given and taken inside the dungeon also has its objectives there. The data puts some of them
        on the map outside, right by the entrance."""
        if not self.dungeon or any(g[3] is not None for f in ("startedBy", "finishedBy") for g in self.w.givers(q, f)):
            return False
        spots = [p for goal in self.w.goals(q) for p in goal["points"] if p[2] is not None]
        return not spots or self._by_the_door(spots)

    def _entrance(self, area: int, info):
        row = self.w.entrances.get(area)
        for spot in (row.get(4) or {}).values() if row else ():
            if spot.get(1) in ZONES:
                return (spot[1], float(spot[2]), float(spot[3]), (*info, area))
        return None

    # stops and their order

    def build(self) -> list[int]:
        w = self.w
        index: dict[tuple, list[int]] = collections.defaultdict(list)

        def new(node: Node) -> int:
            self.nodes.append(node)
            self.after.append(set())
            return len(self.nodes) - 1

        opens = {p for q in self.quests for alternatives in w.prereqs(q) for p in alternatives}
        for q in sorted(self.quests):
            level = w.level(q)
            stays_in = self._stays_inside(q)
            if q not in self.brought:
                index["A", q].append(new(Node("A", q, places=self._ends(q, "startedBy"), level=level)))
            done_elsewhere = False
            if not self.dungeon and w.inside(q):
                index["skip", q].append(1)  # all of it is for the dungeon's guide
            goals = w.goals(q) if not index["skip", q] else []
            if any(goal["verb"] not in ("have", "note") for goal in goals):
                goals = [goal for goal in goals if goal["verb"] != "have"]  # nothing to do for those
            in_here = bool(self.dungeon) and w.dungeon_of[q] == self.dungeon and any(goal["points"] for goal in goals) and all(
                any(p[1] == self.dungeon and p[2] is None for p in goal["points"]) for goal in goals if goal["points"]
            )
            for goal in goals:
                if goal.get("earned") and all(p in self.quests for p in goal["earned"]):
                    index["D", q].append(new(Node("D", q, goal | {"verb": "earn"}, (), level)))
                    continue
                outdoor = [p for p in goal["points"] if p[2] is not None]
                inside = [p[1] for p in goal["points"] if p[2] is None]
                if in_here and not goal["points"] and goal["verb"] in ("get", "kill", "use"):
                    inside = [self.dungeon]  # not known where, but all the rest of it is in here
                # Done both inside and in the caves before the portal: on the way in where there is plenty of it, or where
                # doing it first opens a next quest. Inside otherwise.
                both = self.dungeon in inside and w.dungeon_of[q] == self.dungeon
                starts_out = any(g[3] is not None for g in w.givers(q, "startedBy"))
                before = [p for p in outdoor if self._by_the_door([p])] if both and starts_out else []
                if not stays_in and len(before) >= PLENTY:
                    outdoor = before
                elif stays_in or (both and not (q in opens and self._by_the_door(outdoor))):
                    outdoor, inside = [], inside or [self.dungeon]
                if (q in self.carry or q in self.brought) and not any(p[1] in self.near for p in outdoor):
                    done_elsewhere = True
                    if q in self.carry and goal["verb"] not in ("have", "note", "earn", "unpack"):
                        self.undone.setdefault(q, []).append(goal)
                    continue
                if outdoor:
                    # vendors of the zone and of its capital apart: many in one don't rule out the only one in the other
                    groups = [{area} for area in sorted(self.near)] if goal["verb"] == "buy" else [self.near]
                    own = [spot for areas in groups for spot in clusters([p for p in outdoor if p[1] in areas])]
                    places = own or clusters(w.near(q, outdoor))
                    index["D", q].append(new(Node("D", q, goal, places, level)))
                    if self.dungeon and w.dungeon_of[q] == self.dungeon and goal["verb"] in ("kill", "loot", "open") and self._by_the_door([("", *p[:3]) for p in places]):
                        self.before_portal[index["D", q][-1]] = both
                elif inside:
                    if not self.dungeon:
                        index["skip", q].append(1)
                        continue
                    area = self.dungeon if self.dungeon in inside else inside[0]
                    spot = self._entrance(area, ("dungeon", goal["names"], None))
                    index["D", q].append(new(Node("D", q, goal, [spot] if spot else [], level, dungeon=area)))
                else:
                    index["D", q].append(new(Node("D", q, goal, (), level)))
            if q in self.carry or (index["skip", q] and not self.dungeon):
                continue
            index["T", q].append(new(Node("O" if done_elsewhere else "T", q, places=self._ends(q, "finishedBy"), level=level)))
        for q in sorted(self.arriving):
            places = self._ends(q, "finishedBy")
            if places:
                level = min((w.level(n) for n in self.lead_ins.get(q, ())), default=w.level(q))
                index["O", q].append(new(Node("O", q, places=places, level=level)))

        def rule(first: list[int], then: list[int]) -> None:
            for a in first:
                for b in then:
                    if a != b:
                        self.after[a].add(b)

        for q in sorted(self.arriving):
            for alternatives in w.prereqs(q):
                for p in alternatives:
                    rule(index["O", p], index["O", q])  # who brings it has turned in the ones before it
        for q in sorted(self.quests):
            for o in sorted(w.closed_by(q) & self.quests):
                rule(index["T", q] or index["A", q], index["A", o])
            rule(index["A", q], index["D", q] + index["T", q])
            rule(index["D", q], index["T", q])
            for d in index["D", q]:
                if self.nodes[d].goal["verb"] == "note":
                    rule([d], index["D", q])
                elif self.nodes[d].goal["verb"] == "earn":
                    for p in self.nodes[d].goal["earned"]:
                        rule(index["T", p], [d])
            for alternatives in w.prereqs(q):
                for p in alternatives:
                    if p in self.quests:
                        rule(index["T", p] or index["A", p], index["A", q])
                    elif p in self.arriving:
                        rule(index["O", p], index["A", q])
            for p in SHOWS_UP_AFTER.get(q, ()):
                rule(index["D", p], index["A", q])
            parent = w.quests[q].get("parentQuest")
            if parent in self.quests:
                rule(index["A", parent], index["A", q])
                rule(index["T", q] or index["A", q], index["T", parent])
            for crumb in ids(w.quests[q].get("breadcrumbs")) + ([BETTER_AFTER[q]] if q in BETTER_AFTER else []):
                if crumb in self.quests:
                    rule(index["T", crumb], index["A", q])
                elif crumb in self.arriving:
                    rule(index["O", crumb], index["A", q])
        self._share_camps()
        self._break_circles()
        if not self.dungeon:
            self._kill_once()
        if self.to_the_door:
            kept = self._stop_at_the_door()
            index = collections.defaultdict(list, {key: [kept[i] for i in found if i in kept] for key, found in index.items()})
        elif self.dungeon:
            self._one_run()
            self._break_circles()
            self._chains_first()
        else:
            self._stages()
        narrow = {i for i, n in enumerate(self.nodes) if n.quest and 0 < len(self.tags(n.quest)) < 5}
        escorts = [
            (index["A", q][0], d) for q in sorted(self.quests) if index["A", q] for d in index["D", q]
            if self.is_escort(self.nodes[d])
        ]
        for k, (a, d) in enumerate(escorts):  # it starts when you talk to the one who gave the quest once more
            for t in index["D", self.nodes[a].quest]:
                here = self.nodes[t].goal["verb"] == "talk" and self.nodes[t].place and self.nodes[a].place
                if here and distance(self.nodes[t].place, self.nodes[a].place) < 5:
                    self.after[t].add(d)
                    escorts[k] = (t, d)
                elif self.nodes[t].goal["verb"] in ("open", "loot", "get") and self.nodes[t].place and self.nodes[a].place and (
                    distance(self.nodes[t].place, self.nodes[a].place) < SAME_STEP and d not in self.after[t]
                ):
                    self.after[t].add(d)  # what is needed on the way lies beside the one to escort
                    escorts[k] = (t, d)
        self._clear_the_area(escorts)
        start = self._start()
        order = solve(self.nodes, self.after, narrow, escorts, start)
        for _ in range(5):  # what the route shows: another camp of the same mobs picked, or a quest left half done
            if not self._clear_the_area(escorts, order) | self._finish_first(order):
                break
            order = solve(self.nodes, self.after, narrow, escorts, start)
        return self._portal_last(order, lambda: solve(self.nodes, self.after, narrow, escorts, start))

    def _kill_once(self) -> None:
        """Whoever drops an item that starts a quest may be wanted by another quest: that one is accepted first."""
        for a, node in enumerate(self.nodes):
            dropped = {place[3][1] if isinstance(place[3][1], str) else tuple(place[3][1]) for place in node.places if place[3][0] == "drop-npc"}
            if node.kind != "A" or len(node.places) != 1 or len(dropped) != 1:
                continue
            name = dropped.pop()
            name = name if isinstance(name, str) else name[0] if len(name) == 1 else None
            wanted = {n.quest for n in self.nodes if n.kind == "D" and n.goal["verb"] in ("kill", "loot") and set(n.goal["names"]) == {name}}
            for b, other in enumerate(self.nodes):
                if other.kind == "A" and other.quest in wanted - {node.quest} and other.level <= node.level and not _reaches(self.after, a, b):
                    self.after[b].add(a)

    def _finish_first(self, order: list[int]) -> bool:
        """What is left to do in the zone for a quest already accepted is done before a level check, not after it."""
        at = {i: k for k, i in enumerate(order)}
        before = self._before()
        accepted = {self.nodes[i].quest: at[i] for i in order if self.nodes[i].kind == "A"}
        added = False
        for c in [i for i in order if self.nodes[i].kind == "L" and not self.nodes[i].places]:
            for i in order[at[c] + 1:]:
                node = self.nodes[i]
                there = next((self.nodes[p].at[0] for p in reversed(order[:at[c]]) if self.nodes[p].at), None)
                near = node.at and (node.at[0] in self.near or (node.kind == "T" and node.at[0] == there))
                if node.kind not in "DT" or not near or accepted.get(node.quest, at[c]) >= at[c]:
                    continue
                if all(at[p] < at[c] for p in before[i]) and not _reaches(self.after, c, i):
                    self.after[i].add(c)
                    added = True
        return added

    def _before(self) -> dict[int, set[int]]:
        before = collections.defaultdict(set)
        for i, rest in enumerate(self.after):
            for j in rest:
                before[j].add(i)
        return before

    def starts_at(self) -> int:
        """The level the guide's name gives."""
        if self.dungeon:
            return min((opens_at(self.w, q) for q in self.quests if self.w.dungeon_of.get(q) == self.dungeon), default=1)
        return self.low or 1

    def _stop_at_the_door(self) -> dict[int, int]:
        """Keep picking up the dungeon's quests, their objectives elsewhere, and all that takes, and end at the door.
        Returns the new number of every stop that is kept."""
        late = {i for i, node in enumerate(self.nodes) if self._inside(node)}
        order = self._topological()
        for i in order:
            if i in late:
                late |= self.after[i]
        keys = KEY_QUESTS.get(self.dungeon, ())
        visit = self._visits(order)
        self.first_visit = {n.quest for i, n in enumerate(self.nodes) if n.kind == "A" and visit[i] == 1}
        door = self._entrance(self.dungeon, ())
        wanted = set()
        for i, node in enumerate(self.nodes):
            if i in late:
                continue
            if self.w.dungeon_of.get(node.quest) == self.dungeon and (
                node.kind == "A" or node.kind == "D" and (node.places or node.goal["verb"] == "bring")
            ):
                wanted.add(i)
            if node.kind == "T" and node.quest in keys:
                wanted.add(i)  # the key opens the door
        open_ends = {
            n.quest for i, n in enumerate(self.nodes)
            if n.kind == "D" and i not in wanted and n.goal["verb"] not in ("have", "earn") or n.kind == "T" and i in late
        }
        own = {self.nodes[i].quest for i in wanted if self.nodes[i].kind == "A"}
        self.finished = {q for q in own if self.w.dungeon_of.get(q) == self.dungeon} - open_ends  # nothing left to do inside
        for i, node in enumerate(self.nodes):
            if node.kind == "T" and node.quest in self.finished and node.at[0] == door[0] and distance(world_xy(*door[:3]), node.place) < AT_THE_DOOR:
                wanted.add(i)
        for i in reversed(order):
            if self.after[i] & wanted:
                wanted.add(i)
        turned_in = {self.nodes[i].quest for i in wanted if self.nodes[i].kind in "TO"}
        self.ready = {
            self.nodes[i].quest for i in wanted
            if self.nodes[i].kind == "A" and self.w.dungeon_of.get(self.nodes[i].quest) == self.dungeon
        } - turned_in - self.finished
        self.finished -= turned_in
        self.partial = {node.quest for i, node in enumerate(self.nodes) if node.kind == "D" and i not in wanted}
        kept = {i: k for k, i in enumerate(sorted(wanted))}
        end = len(kept)
        self.after = [{kept[j] for j in self.after[i] if j in kept} | {end} for i in kept] + [set()]
        self.nodes = [self.nodes[i] for i in kept] + [Node("L", places=[door])]
        self.before_portal = {kept[i]: both for i, both in self.before_portal.items() if i in kept}
        self.before_door = set(range(end))
        return kept

    def _visits(self, order: list[int]) -> list[int]:
        """For each stop twice the runs that must be over before it can be done, plus one when it is inside. A stop
        without a place, such as an item to bring, is wherever the player is."""
        within = [self._inside(node) for node in self.nodes]
        state = [int(inside) for inside in within]
        for i in order:
            for j in self.after[i]:
                fits = self.nodes[j].place is None or state[i] % 2 == within[j]
                state[j] = max(state[j], state[i] if fits else state[i] + 1)
        return state

    def _portal_last(self, order: list[int], again) -> list[int]:
        """The caves before the portal come after all else that is done before going in, so nobody clears them twice,
        unless that makes the route clearly longer."""
        caves = sorted(self.before_portal)
        others = self.before_door - self.before_portal.keys()
        if not caves:
            return order
        after_caves = {j for j in others for i in caves if _reaches(self.after, i, j)}
        ends = [i for i in caves if not any(_reaches(self.after, i, j) for j in others)]  # those that lead nowhere
        rules = [set(rest) for rest in self.after]
        best = (self._cave_visits(order), length(order, self.nodes)), order, rules
        limit = best[0][1] * PORTAL_LAST
        for group, rest in [(caves, others - after_caves), (ends, others), *(([i], others - after_caves) for i in caves)]:
            self.after = [set(later) for later in best[2]] if len(group) == 1 else [set(later) for later in rules]
            for i in group:
                for j in rest:
                    if self.nodes[j].place and not _reaches(self.after, i, j):
                        self.after[j].add(i)
            late = again()
            score = self._cave_visits(late), length(late, self.nodes)
            if score[1] <= limit and score < best[0]:
                best = score, late, self.after
        self.after = best[2]
        return best[1]

    def _cave_visits(self, order: list[int]) -> int:
        """How often a route goes back into the caves before the portal, ahead of the first time inside."""
        near = [i in self.before_portal for i in order if self.nodes[i].place and (i in self.before_door or i in self.before_portal)]
        return sum(now and not before for before, now in zip([False, *near], near))

    @staticmethod
    def is_escort(node: Node) -> bool:
        """Whether an objective begins the moment its quest is accepted."""
        return node.quest in ESCORTS or (node.goal["verb"] == "event" and bool(ESCORT.search((node.goal["names"] or [""])[0])))

    def _inside(self, node: Node) -> bool:
        if node.kind == "D":
            return node.dungeon == self.dungeon
        return bool(node.places) and all(len(p[3]) > 3 and p[3][3] == self.dungeon for p in node.places)

    def _clear_the_area(self, escorts: list[tuple[int, int]], order: list[int] | None = None) -> bool:
        """An escort that leads away starts once the rest around its start is picked up and done, so nobody walks back.
        With an order, also what can be turned in there by then. Returns whether that added a rule."""
        at = {i: k for k, i in enumerate(order or ())}
        before = self._before() if order else {}
        added = False
        for a, d in escorts:
            start, end = self.nodes[a], self.nodes[d]
            if not start.place or not end.place or distance(start.place, end.place) < ESCORT_AWAY:
                continue
            for i, node in enumerate(self.nodes):
                if i in (a, d) or node.kind not in "ADT" or not node.place or node.stage != start.stage or node.quest == start.quest:
                    continue
                if node.kind == "T" and not (order and at[i] > at[a] and all(at[p] < at[a] for p in before[i])):
                    continue
                off, back = distance(start.place, node.place), distance(end.place, node.place)
                here = off < min(ESCORT_AREA, back - 100) or off < min(100, back)
                if here and a not in self.after[i] and not _reaches(self.after, a, i) and not _reaches(self.after, d, i):
                    self.after[i].add(a)
                    added = True
        return added

    def tags(self, q: int) -> tuple[str, ...]:
        return self.audience.get(q) or self.w.tags(q)

    def _start(self) -> Node | None:
        """Where new characters stand: at the lowest quest of a starting zone."""
        first = min(
            (n for n in self.nodes if n.kind == "A" and n.places and not self.tags(n.quest)),
            key=lambda n: (self.w.quests[n.quest].get("questLevel") or 1, n.level, n.quest), default=None,
        )
        if self.dungeon or not first or (self.w.quests[first.quest].get("questLevel") or 1) > 2:
            return None
        return Node("L", places=[first.at])

    def _share_camps(self) -> None:
        """Give objectives that want the same mobs in about the same spot one spot, so the route does them together."""
        camps: list[tuple] = []  # (at, mobs)
        for node in self.nodes:
            if node.kind != "D" or node.dungeon or node.goal["verb"] not in ("kill", "loot"):
                continue
            for k, (area, x, y, names) in enumerate(node.places):
                here = world_xy(area, x, y)
                for (a, cx, cy), mobs in camps:
                    if a == area and mobs & set(names) and distance(here, world_xy(a, cx, cy)) <= SAME_CAMP:
                        node.places[k] = (a, cx, cy, names)
                        break
                else:
                    camps.append(((area, x, y), set(names)))
            node.choose(0)

    def _break_circles(self) -> None:
        """Contradicting prerequisites in the data would leave no valid order: drop the rule that closes a circle."""
        state = [0] * len(self.nodes)
        for start in range(len(self.nodes)):
            if state[start]:
                continue
            stack = [(start, iter(sorted(self.after[start])))]
            state[start] = 1
            while stack:
                node, rest = stack[-1]
                for nxt in rest:
                    if state[nxt] == 1:
                        self.after[node].discard(nxt)
                    elif not state[nxt]:
                        state[nxt] = 1
                        stack.append((nxt, iter(sorted(self.after[nxt]))))
                        break
                else:
                    state[node] = 2
                    stack.pop()

    def _topological(self) -> list[int]:
        need = collections.Counter(j for later in self.after for j in later)
        ready = [i for i in range(len(self.nodes)) if not need[i]]
        order = []
        while ready:
            i = ready.pop()
            order.append(i)
            for j in self.after[i]:
                need[j] -= 1
                if not need[j]:
                    ready.append(j)
        return order

    def _one_run(self) -> None:
        """Do everything a run needs before entering, and everything inside before leaving again, so there are only as
        many runs as the quests force."""
        within = [self._inside(node) for node in self.nodes]
        self.run_rules: set[tuple[int, int]] = set()  # what only keeps two runs apart: no reason inside one of them
        order = self._topological()
        state = self._visits(order)
        run = [value // 2 for value in state]
        last = max((run[i] for i, inside in enumerate(within) if inside), default=-1)
        self.before_portal = {i: both for i, both in self.before_portal.items() if run[i] <= last}
        first = [math.inf] * len(self.nodes)  # the first run this stop has to be done for
        for i in reversed(order):
            node = self.nodes[i]
            if node.kind == "T" and node.quest in KEY_QUESTS.get(self.dungeon, ()):
                first[i] = run[i]  # the key opens the door
            if i in self.before_portal:
                first[i] = run[i]  # on the way in, so what is missing can still be found inside
            for j in self.after[i]:
                first[i] = min(first[i], run[j] if within[j] else first[j])
        for i, node in enumerate(self.nodes):
            if node.kind == "D" and node.goal["verb"] == "note" and node.quest in CANT_WAIT:  # what follows can't wait
                self._straight_after(i, within, run, first)
        for i in range(len(self.nodes)):
            if within[i]:
                later = {j for j in range(len(self.nodes)) if run[j] > run[i]} - self.after[i]
                self.run_rules |= {(i, j) for j in later}
                self.after[i] |= later
            elif self.nodes[i].place is not None or not state[i] % 2:
                self.after[i].update(j for j in range(len(self.nodes)) if within[j] and run[j] >= first[i])
        self.before_door = {i for i in range(len(self.nodes)) if not within[i] and first[i] <= 0}

    def _chains_first(self) -> None:
        """Before the first time inside: all prerequisites and pick-ups, and only then what the dungeon's own quests ask for
        outside. An objective that one of those waits for counts as a prerequisite, and one at the same spot is done with it.
        Another dungeon that a quest has a part in comes after this one."""
        mine = {q for q in self.quests if self.w.dungeon_of.get(q) == self.dungeon} | {*ALSO_FOR.get(self.dungeon, ())}
        inside = [i for i, node in enumerate(self.nodes) if self._inside(node)]
        after_inside = {j for j in range(len(self.nodes)) if any(_reaches(self.after, i, j) for i in inside)}
        for i, node in enumerate(self.nodes):
            other = node.dungeon or (self.w.dungeon_of.get(node.quest) if node.quest in self.w.parts else 0)
            if other and other != self.dungeon:
                if not any(_reaches(self.after, i, j) for j in inside):
                    for j in inside:
                        self.after[j].add(i)
                    after_inside.add(i)
        after_inside |= {j for j in range(len(self.nodes)) if any(_reaches(self.after, i, j) for i in after_inside)}
        own = {i for i, n in enumerate(self.nodes) if n.kind == "D" and n.quest in mine and i not in after_inside and i not in inside and not n.dungeon}
        chains = {i for i in self.before_door - own if self.nodes[i].kind == "A" or self.nodes[i].quest not in mine}
        chains |= {j for j in range(len(self.nodes)) if j not in own and j not in after_inside and j not in inside
                   and any(_reaches(self.after, j, i) for i in own)}  # the pick-ups of what is done outside
        chains |= {i for i in own if any(_reaches(self.after, i, j) for j in chains)}
        camps = [self.nodes[j].place for j in chains if self.nodes[j].kind == "D" and self.nodes[j].place]
        caves = any(j in self.before_portal for j in chains)  # one trip into the caves is enough
        for i in sorted(own - chains):
            self.after[i].update(inside)
            self.before_door.add(i)
            at = self.nodes[i].place
            if caves and i in self.before_portal:
                continue
            if not at or all(distance(at, camp) > SAME_STEP for camp in camps):
                for j in chains:
                    self.after[j].add(i)

    def _straight_after(self, note: int, within: list[bool], run: list[int], first: list[float]) -> None:
        """Make a stop the last one inside, and the same quest's next stop the first one outside."""
        def reach(i: int) -> set[int]:
            found, todo = set(), [i]
            while todo:
                for j in self.after[todo.pop()] - found:
                    found.add(j)
                    todo.append(j)
            return found

        others = range(len(self.nodes))
        mine = [j for j in self.after[note] if self.nodes[j].quest == self.nodes[note].quest]
        later = reach(note)
        for j in others:
            if within[j] and run[j] == run[note] and j != note and j not in later:
                self.after[j].add(note)
        for i in mine:
            first[i] = min(first[i], run[i])
            for j in others:
                if not within[j] and run[j] > run[note] and j not in mine and i not in reach(j):
                    self.after[i].add(j)

    def _stages(self) -> None:
        """Split the guide into level bands. A band starts once the band before is finished, except that a trip out of
        the zone, and what hangs on it, may be put off to the next band if that goes there too, only a few levels later."""
        order = self._topological()
        level = [n.level for n in self.nodes]
        if self.low == 1:  # nobody walks from where they start to the capital and back: its quests come last
            city = [home_zone(self.w, n.quest) in CITIES for n in self.nodes]
            last = max((n.level for n, there in zip(self.nodes, city) if n.kind == "A" and not there), default=1)
            level = [max(value, last) if there else value for value, there in zip(level, city)]
        trips = [{n.at[0]} - self.near if n.at else set() for n in self.nodes]  # the other zones a stop, or one before it, is in
        there = collections.defaultdict(set)  # stage -> the other zones it goes to anyway
        for i in order:
            for j in self.after[i]:
                level[j] = max(level[j], level[i])
                trips[j] = trips[j] | trips[i]
        counted = sorted(level[i] for i, n in enumerate(self.nodes) if n.kind == "A")
        if not counted:
            return
        lowest = max(counted[0], self.low)  # the player has the level the guide starts with
        asked = collections.defaultdict(int)  # level of a stop -> the most a quest accepted there asks for
        for i, n in enumerate(self.nodes):
            if n.kind == "A":
                asked[level[i]] = max(asked[level[i]], self.w.quests[n.quest].get("requiredLevel") or 1)
        bounds, start, size = [], lowest, 0
        for value in sorted(set(counted)):
            width = 3 if start < 20 else 4 if start < 50 else 5
            here = counted.count(value)
            worth_it = value >= start + width and size >= 5 and len([c for c in counted if c >= value]) >= 4
            if worth_it or asked[value] > start:  # a player of the level asked for last couldn't accept it
                bounds.append(value)
                start, size = value, 0
            size += here
        self.bounds = bounds
        stage = [sum(1 for b in bounds if value >= b) for value in level]
        for i in order:
            for j in self.after[i]:
                stage[j] = max(stage[j], stage[i])
        for i, node in enumerate(self.nodes):
            node.stage = stage[i]
            some = node.kind == "O" or self.tags(node.quest) or node.quest in self.outside  # not everybody makes this trip
            if node.at and node.at[0] not in self.near and not some:
                there[stage[i]].add(node.at[0])
        checks = []
        for k, bound in enumerate(bounds, 1):
            self.nodes.append(Node("L", level=bound))
            self.nodes[-1].stage = k
            self.after.append(set())
            checks.append(len(self.nodes) - 1)
        for k, check in enumerate(checks, 1):
            if k > 1:
                self.after[checks[k - 2]].add(check)
            for i in range(len(self.nodes) - len(checks)):
                if stage[i] >= k:
                    if stage[i] == k:
                        self.after[check].add(i)
                elif stage[i] == k - 1:
                    starts = [lowest, *bounds]
                    late = starts[k] - starts[k - 1] > PUT_OFF or starts[k] > self.high
                    if not trips[i] or not trips[i] <= there[k] or late:
                        self.after[i].add(check)
                    elif k < len(checks):
                        self.after[i].add(checks[k])


# --- text -----------------------------------------------------------------------------------------------------------


def gray_level(level: int) -> int:
    """The highest level at which quests and enemies are gray to a player of this level."""
    return 0 if level <= 5 else level - 5 - level // 10 if level < 40 else level - 1 - level // 5


def last_green(quest_level: int) -> int | None:
    """The last level at which a quest isn't gray yet. None: it never is, or its level isn't known."""
    last = max((n for n in range(1, MAX_LEVEL + 1) if gray_level(n) < quest_level), default=MAX_LEVEL)
    return last if quest_level > 0 and last < MAX_LEVEL else None


def clean(text: str) -> str:
    return re.sub(r"\s+", " ", text.replace("(DND)", "").replace("|", "").replace("]]", "] ]").replace(">>", ">").replace("<<", "<")).strip()


def number_before(text: str, name: str) -> int | None:
    """The number a quest's text puts before a name: 7 in "collect 7 Longshore Murloc Gills". None without one, or with several."""
    words = [
        "(?:" + "|".join([re.escape(word)] + [re.escape(word[: -len(end)]) + ends for end, ends in PLURALS if word.lower().endswith(end)]) + ")(?:e?s)?"
        for word in name.split()
    ]
    found = re.finditer(
        rf"(?<![\w-])(\d+|{'|'.join(sorted(NUMBERS, key=len, reverse=True))})\s+(?:(?:[a-z]+\s+){{0,3}}?of\s+(?:the\s+)?|(?:more|intact|fresh)\s+)?"
        + r"[\s-]+".join(words) + r"(?!\w)", text, re.I,
    )
    # "20 Plaguehound Runts" is not about Plaguehounds
    amounts = {int(NUMBERS.get(m[1].lower(), 0) or m[1]) for m in found if not re.match(r"[\s-][A-Z]", text[m.end():])}
    if len(amounts) > 1:
        amounts.discard(1)  # "8 Goretusk livers to make a Goretusk Liver Pie"
    return amounts.pop() if len(amounts) == 1 else None


def coords(at) -> str:
    return f"{ZONES[at[0]][1]},{at[1]:.2f},{at[2]:.2f}"


def some(amount: int | None) -> str:
    """An amount to put before a name. One isn't worth a word."""
    return f"{amount} " if amount and amount > 1 else ""


def listing(names: list[str], limit: int = 3) -> list[str]:
    return [clean(n) for n in dict.fromkeys(names) if not HIDDEN.search(n)][:limit]


def coloured(names: list[str], colour: str, joiner: str = " or ") -> str:
    parts = [f"|cRXP_{colour}_{n}|r" for n in names]
    return parts[0] if len(parts) == 1 else ", ".join(parts[:-1]) + joiner + parts[-1]


class Writer:
    def __init__(self, guide: Guide, order: list[int]):
        self.warned: set[int] = set()  # the items said to be optional
        self.g, self.w = guide, guide.w
        self.steps: list[list[str]] = []
        self.nodes = [guide.nodes[i] for i in order]
        self.rank: dict[Node, tuple] = {}  # the stops inside a dungeon -> their place in the order of the kills
        self.due: dict[Node, float] = {}  # the same, or that of what they have to be done before
        self.early: dict[Node, int] = {}  # the same, but something else inside waits for it, so it has a step of its own too
        self.along: dict[Node, int] = {}  # what is done on the way past the bosses -> the visit it belongs to
        self.kill_order(order)
        self.before_portal = {guide.nodes[i]: both for i, both in guide.before_portal.items()}
        self.inside = 0  # the dungeon the last step was in
        self.within: dict[str, int] = {}  # the same for those with a tag
        self.above = 0  # the level of the quests above the guide's own
        self.asked = guide.starts_at()  # the level the player has at least
        # In a zone's guide: quests left out once gray -> the last level they are for, and with them all the player may not have
        self.until = {q: last for q in guide.quests if (last := self.last_level(q))} if not guide.dungeon else {}
        self.unsure = set(self.until)
        while more := {q for q in guide.quests - self.unsure if self.after_unsure(q) or self.w.quests[q].get("parentQuest") in self.unsure}:
            self.unsure |= more

    def last_level(self, q: int) -> int | None:
        """The last level to do a quest at. None: always, as it is only talking, or is never gray."""
        only_talk = all(goal["verb"] in ("talk", "have") for goal in self.w.goals(q))
        looted = any(row[0] in ("drop-npc", "drop-object", "drop-somewhere") for row in self.w.givers(q, "startedBy"))
        if only_talk and not looted and not self.fights(q):
            return None
        return last_green(self.w.quests[q].get("questLevel") or 0)

    def fights(self, q: int) -> bool:
        """Whether there is a fight or an escort in a quest, also where its objectives don't show it."""
        return q in ESCORTS or bool(FIGHT.search(self.w.text(q)))

    def after_unsure(self, q: int) -> list[list[int]]:
        """What must be done before a quest, but may have been left out because it was gray."""
        out = []
        for alternatives in self.w.prereqs(q):
            here = [p for p in alternatives if p in self.g.quests]
            if here and all(p in self.unsure for p in here):
                out.append(alternatives)
        return out

    def name(self, q: int) -> str:
        return clean(self.w.quests[q]["name"])

    def tags(self, q: int) -> tuple[str, ...]:
        return self.g.tags(q)

    def suffix(self, q: int) -> str:
        tags = self.tags(q)
        return " << " + "/".join(tags) if tags else ""

    def step(self, quests: list[int], lines: list[str]) -> None:
        tags = [self.tags(q) for q in quests]
        head = "step"
        if tags and all(tags):
            union = sorted({t for ts in tags for t in ts})
            if not CLASSES <= set(union):
                head += " << " + "/".join(union)
        self.steps.append([head, *lines])

    def conditions(self, q: int) -> list[str]:
        """Skip the step when the quests it needs, done in another guide, aren't turned in."""
        out = []
        for alternatives in self.g.outside.get(q, ()):
            whole = next((a for a in self.w.prereqs(q) if set(alternatives) <= set(a)), alternatives)
            out.append(".isQuestTurnedIn " + ",".join(str(p) for p in whole))
        out += [".isQuestTurnedIn " + ",".join(str(p) for p in alternatives) for alternatives in self.after_unsure(q)]
        parent = self.w.quests[q].get("parentQuest")
        if parent in self.unsure or (q in self.w.parts and parent in self.g.outside):
            out.append(f".isOnQuest {self.w.quests[q]['parentQuest']}")
        return list(dict.fromkeys(out))

    def needs(self, q: int) -> str:
        names = []
        for alternatives in self.g.outside.get(q, ()):
            p = alternatives[0]
            if p in self.g.quests:
                continue
            places = self.w.givers(p, "startedBy") if p in self.w.quests else []
            zone = ZONES.get(places[0][2], ("",))[0] if places else ""
            if places and places[0][2] in self.g.near and not self.g.dungeon and p not in self.g.earlier:
                done = self.w.dungeon_of.get(p) or home_zone(self.w, p)
                names.append(f"{self.name(p)} ({p}{', done in ' + self.place_name(done) if done not in self.g.near else ''})")
                continue
            where = f", in the {self.g.earlier[p]} guide" if p in self.g.earlier else f", starts in {zone}" if zone else ""
            names.append(f"{self.name(p)} ({p}{where})")
        return "; ".join(names)

    def left_over(self, q: int, goal: dict) -> str:
        """An objective in a zone that this guide doesn't go to."""
        places = clusters(self.w.near(q, [p for p in goal["points"] if p[2] is not None]))
        names = ", ".join((places[0][3] if places else goal["names"])[:3])
        what = f"{clean(goal['item'])} from {names}" if goal["item"] and names else clean(goal["item"] or names)
        if goal["verb"] in ("kill", "loot", "open", "get", "ask", "bring", "buy"):
            what = some(self.w.amount(q, goal)) + what
        what = {"kill": "kill ", "talk": "talk to "}.get(goal["verb"], "") + what
        if goal["verb"] == "bring" or not places:
            return what
        area, x, y, _ = places[0]
        return f"{what} in {self.place_name(area)} ({x:.0f}, {y:.0f})"

    def dungeon_note(self, quests: list[int]) -> list[str]:
        out = []
        if self.g.dungeon:
            return out
        for q in quests:
            here = self.w.dungeon_of.get(q)
            if here and self.w.inside(q):
                out.append(f"*{self.name(q)}: done inside {DUNGEONS[here][0]}. Pick it up now, finish it with a group")
                continue
            if here and here not in self.w.dungeon_chain.get(q, ()):
                out.append(f"*{self.name(q)}: a quest of {DUNGEONS[here][0]}, done there or close by")
                continue
            leads = sorted({DUNGEONS[a][0] for a in {*self.w.dungeon_chain.get(q, ()), here} if a})
            if leads:
                out.append(f"*{self.name(q)}: needed for quests in {', '.join(leads)}")
        return out

    def along_the_way(self, group: list[Node], again: bool = True) -> None:
        """A step that stays beside those for the bosses, and comes back after them for what is still missing."""
        name = DUNGEONS[group[0].dungeon][0]
        self.objectives(group, f"Along the way in {name}")
        self.steps[-1].insert(1, "")  # the label comes when the visit is over
        if again:
            self.objectives(group, f"Before you leave {name}: get what is still missing")
        self.beside.append((self.steps[-2], self.steps.pop()) if again else (self.steps[-1], None))

    def show_early(self, i: int) -> None:
        """Before the first boss of a visit: what is found along the way, although its own step comes later."""
        if i >= len(self.nodes) or self.nodes[i] in self.along:
            return
        j = i
        while j < len(self.nodes) and self.area_of(self.nodes[j]) == self.area_of(self.nodes[i]):
            j += 1
        left = [n for n in self.nodes[i:j] if n in self.early]
        while left:
            group = [left[0]]
            for n in left[1:]:
                if self.together(group, n):
                    group.append(n)
            left = [n for n in left if n not in group]
            self.along_the_way(group, again=False)

    def leave(self, start: int) -> None:
        """End the steps along the way with the last step of the visit that their players have."""
        waits = [self.steps.pop()] if self.beside and "+Done, going there now" in self.steps[-1] else []  # nothing between it and the way out
        for step, again in self.beside:
            goals = {line for line in step if line.startswith(".complete")}
            own = next((k for k, other in enumerate(self.steps) if k >= start and "#completewith" not in other[1] and other[1] and goals & set(other)), None)
            shown = [other for other in self.steps[start:own] if other[0] in ("step", step[0]) and other[1] and "#completewith" not in other[1]]
            last = shown[-1] if shown else None
            if last is None and again and any(self.overlap(step[0], other[0]) for other in self.steps[start:] if other[1] and "#completewith" not in other[1]):
                last = again  # what else there is here is for some of these players only
            if last is None:  # these players have nothing else here
                self.steps.remove(step)
            else:
                step[1] = self.label(last).replace("#label", "#completewith")
        self.steps += sorted((again for _, again in self.beside if again), key=lambda step: step[0] == "step")  # what everybody has last
        self.steps += waits
        self.beside = []

    @staticmethod
    def overlap(one: str, other: str) -> bool:
        """Whether the heads of two steps let some of the same players see both."""
        tags = [set(head.partition(" << ")[2].split("/")) - {""} for head in (one, other)]
        words = [[set(tag.split()) for tag in group] for group in tags]
        return not all(tags) or any(a <= b or b <= a for a in words[0] for b in words[1])

    def write(self) -> list[list[str]]:
        i = visit = 0
        self.beside: list[tuple[list[str], list[str]]] = []
        self.labels = 0
        self.keys, self.waiting, self.asked_for = [], [], set()
        banner = self.last_pick_up() if self.g.dungeon else math.inf
        while i < len(self.nodes):
            node, done, above = self.nodes[i], len(self.steps), self.above
            if self.beside and self.area_of(node) != self.area_of(self.nodes[i - 1]):
                self.leave(visit)
            if i > banner:
                self.all_picked_up(i)
                banner = math.inf
            if self.area_of(node) and (not i or self.area_of(self.nodes[i - 1]) != self.area_of(node)):
                self.plan_keys(i)
                if self.g.dungeon:
                    self.ready_to_enter(i)
                done = len(self.steps)
            if node in self.along:
                if not self.beside:
                    visit = done
                j = i + 1
                while j < len(self.nodes) and self.together(self.nodes[i:j], self.nodes[j]):
                    j += 1
                self.along_the_way(self.nodes[i:j])
                i = j
                self.show_early(i)
                continue
            if self.area_of(node) and (not i or self.area_of(self.nodes[i - 1]) != self.area_of(node)):
                visit = done
                self.show_early(i)
            self.show_keys(i)
            first, begin = len(self.steps), i
            if node.kind == "L":
                if node.places:
                    self.at_the_door(node)
                else:
                    self.level_check(node, i)
                i += 1
            elif node.kind == "D":
                j = i + 1
                while j < len(self.nodes) and self.together(self.nodes[i:j], self.nodes[j]):
                    j += 1
                self.objectives(self.nodes[i:j])
                i = j
            else:
                j = i + 1
                together = self.same_place if self.unsure else self.same_npc
                while j < len(self.nodes) and together(node, self.nodes[j]):
                    j += 1
                if self.unsure:
                    self.visit(self.nodes[i:j], self.nodes[j] if j < len(self.nodes) else None)
                else:
                    self.talk(self.nodes[i:j])
                i = j
            self.end_keys(self.nodes[begin:i], first)
            if above:
                for step in self.steps[done:]:
                    step.append(f".xp <{above},1")
        self.leave(visit)
        return self.steps

    def last_pick_up(self) -> float:
        """The last stop where a quest is accepted before the first visit to the guide's dungeon, if anything is left to
        do outside after it."""
        door = next((k for k, n in enumerate(self.nodes) if self.area_of(n) == self.g.dungeon), 0)
        if not door:
            return math.inf
        if not any(self.quests_for(door)[:2]):
            return math.inf
        last = max((k for k, n in enumerate(self.nodes[:door]) if n.kind == "A"), default=math.inf)
        return last if any(k > last and n.kind == "D" for k, n in enumerate(self.nodes[:door])) else math.inf

    def all_picked_up(self, i: int) -> None:
        """Between the last pick-up and what the quests ask for outside: a step that says all quests are in the log, those
        that are handed in before going inside too."""
        door = next(k for k, n in enumerate(self.nodes) if self.area_of(n) == self.g.dungeon)
        name = DUNGEONS[self.g.dungeon][0]
        inside = self.quests_for(door)[2]
        sure, maybe = self.by_certainty(self.in_the_log(i))
        left = dict.fromkeys(n.quest for n in self.nodes[i:door] if n.kind == "D")
        # no arrow if the next stop is for one class only: it would send everybody else there
        lines = [] if self.tags(self.nodes[i].quest) else [f".goto {coords(self.nodes[i].at or self.next_spot(i))}"]
        go_back = ". If one isn't ticked, go back and get it" if sure else ""
        lines.append(f">>|cRXP_WARN_You now have every quest for {name} that starts outside{go_back}|r")
        lines += [f".accept {q},1 >>{self.name(q)}{self.suffix(q)}" for q in sure]
        lines += self.also(maybe)
        for tag in sorted({self.suffix(q) for q in left}):  # each class sees only its own
            lines.append("*Next, outside the instance: " + ", ".join(dict.fromkeys(self.name(q) for q in left if self.suffix(q) == tag)) + tag)
        lines.append(f"+I have all the quests for {name}")
        self.step([*sure, *maybe, *inside], lines)

    def also(self, maybe: list[int]) -> list[str]:
        return list(dict.fromkeys(
            f"*Also {self.name(q)}{self.only(q)}, if {'you have done ' + self.needs(q) if self.needs(q) else 'you could take it'}" for q in maybe
        ))

    def quests_for(self, i: int) -> tuple[list[int], list[int], list[int]]:
        """What the visit that begins at a stop takes: who has them for sure, who may have them, and those got inside."""
        area = self.area_of(self.nodes[i])
        end = next((k for k in range(i, len(self.nodes)) if self.area_of(self.nodes[k]) != area), len(self.nodes))
        again = any(self.area_of(n) == area for n in self.nodes[:i])
        taken = self.in_the_log(i)
        here = {n.quest for n in self.nodes[i:end] if n.quest}
        needed = {q for q in taken if q in here or (not again and self.w.dungeon_of.get(q) == area == self.g.dungeon)}
        inside = sorted({n.quest for n in self.nodes[i:end] if n.kind == "A"}, key=self.by_level)
        return *self.by_certainty(needed), inside

    def in_the_log(self, i: int) -> set[int]:
        """The quests accepted and not yet handed in when a stop is reached."""
        return {n.quest for n in self.nodes[:i] if n.kind == "A"} - {n.quest for n in self.nodes[:i] if n.kind in "TO"}

    def by_level(self, q: int) -> tuple:
        return bool(self.tags(q)), self.w.level(q), q

    def by_certainty(self, quests: set[int]) -> tuple[list[int], list[int]]:
        """Those everybody has, and those only for who did something in another guide."""
        return tuple(sorted((q for q in quests if (q in self.g.outside) == other), key=self.by_level) for other in (False, True))

    def ready_to_enter(self, i: int) -> None:
        """Right before a visit to a dungeon: a step that waits until all its quests are in the log. RestedXP ticks each
        off by itself; the "1" keeps it from accepting one here."""
        name = DUNGEONS[self.area_of(self.nodes[i])][0]
        sure, maybe, inside = self.quests_for(i)
        lines = [f".goto {coords(self.nodes[i].at or self.next_spot(i))}"]
        if sure:
            lines.append(f">>|cRXP_WARN_Before you enter {name}: you need all of these quests in your log. If one isn't ticked, go back and get it|r")
        else:
            lines.append(f">>|cRXP_WARN_Before you enter {name}: get your group together|r")
        lines += [f".accept {q},1 >>{self.name(q)}{self.suffix(q)}" for q in sure]
        lines += self.also(maybe)
        if inside:
            lines.append("*You get these inside: " + ", ".join(dict.fromkeys(self.name(q) + self.only(q) for q in inside)))
        lines.append(f"+Ready to enter {name}")
        if self.above:
            lines.append(f".xp <{self.above},1")
        if not sure and not inside:
            lines.append(".isOnQuest " + ",".join(str(q) for q in maybe))
        self.step([*sure, *maybe, *inside], lines)

    def plan_keys(self, i: int) -> None:
        """At the start of a visit: which keys and summoning items it takes, from which stop to which."""
        area = self.area_of(self.nodes[i])
        name = DUNGEONS[area][0]
        self.keys: list[tuple] = []  # (the stop it shows from, the one it is for, the players, the key)
        self.told: set[str] = set()  # the hints for this visit that everybody has seen
        visit = []
        for n in self.nodes[i:]:
            if self.area_of(n) != area:
                break
            if n not in self.along:
                visit.append(n)
        for key in KEYS.get(name, ()):
            found = RANK[name].get(key.at, 0)
            passed = [n for n in visit if math.inf > self.due.get(n, math.inf) >= found]  # not who is seen earlier than their turn
            if not key.opens and not key.beyond:  # good to have, for the next time
                here = next((n for n in passed if not self.tags(n.quest)), None)
                if here:
                    self.keys.append((visit[self.step_start(visit, visit.index(here))], None, (), key))
                continue
            ends: dict[tuple, Node] = {}
            for n in visit:
                if key.serves(name, math.inf if self.rank[n][0] is None else self.rank[n][0]):
                    ends.setdefault(self.tags(n.quest), n)
            if () in ends:
                ends = {(): ends[()]}
            for tags, end in ends.items():
                start = min([visit.index(end), *(visit.index(n) for n in passed)]) if key.at else 0
                start = self.step_start(visit, start)
                if not key.outside:
                    self.keys.append((visit[start], end, tags, key))
                elif key not in self.asked_for:
                    self.asked_for.add(key)
                    self.steps.append([
                        "step" + (" << " + "/".join(sorted(tags)) if tags else ""), f".goto {coords(self.nodes[i].at or self.next_spot(i))}",
                        *(f">>{text}" for text in key.text), f".itemcount {key.item},<1", "+I have it, or somebody in my group can open it",
                    ])
        self.waiting: list[tuple[Node, list[str]]] = []  # steps for keys that need the label of the step they are for

    def step_start(self, visit: list[Node], k: int) -> int:
        """The first stop of the step that a stop may share, or of the quest that an escort begins with."""
        while k and (
            self.rank.get(visit[k - 1]) == self.rank.get(visit[k])
            or visit[k].kind == "D" and visit[k - 1].quest == visit[k].quest and self.g.is_escort(visit[k])
        ):
            k -= 1
        return k

    def show_keys(self, i: int) -> None:
        """Beside the steps for the bosses: a key from where it is found to the first stop that needs it."""
        node = self.nodes[i]
        for entry in [entry for entry in self.keys if entry[0] is node]:
            self.keys.remove(entry)
            _, end, tags, key = entry
            at = node.at or self.next_spot(i)
            step = [
                "step" + (" << " + "/".join(sorted(tags)) if tags else ""), "#completewith next", f".goto {coords(at)}",
                f">>|cRXP_WARN_On the way in {DUNGEONS[self.area_of(node)][0]}|r", *(f">>{text}" for text in key.text),
                *([f".itemcount {key.item},<{key.count}", f".collect {key.item},{key.count}"] if key.item else ["+Done"]),
            ]
            self.steps.append(step)
            if end:
                self.waiting.append((end, step))

    def end_keys(self, group: list[Node], start: int) -> None:
        for entry in [entry for entry in self.waiting if entry[0] in group]:
            self.waiting.remove(entry)
            last = self.steps[start:][-1]
            entry[1][1] = self.label(last).replace("#label", "#completewith")

    def label(self, step: list[str]) -> str:
        """The label of a step, which has one at most."""
        found = next((line for line in step if line.startswith("#label ")), None)
        if not found:
            self.labels += 1
            found = f"#label inside{self.labels}"
            step.insert(1, found)
        return found

    @staticmethod
    def area_of(node: Node) -> int:
        """The dungeon a stop is in, or 0."""
        if node.kind == "D":
            return node.dungeon
        return node.at[3][3] if node.at and len(node.at[3]) > 3 else 0

    def kill_order(self, order: list[int]) -> None:
        """Put the stops of each visit to a dungeon in the order a group comes past them. What isn't in one place is
        done along the way, if nothing else inside has to be done before or after it."""
        i, visits = 0, 0
        while i < len(order):
            area, j = self.area_of(self.nodes[i]), i + 1
            while j < len(order) and self.area_of(self.nodes[j]) == area:
                j += 1
            if area:
                visits += 1
                visit = order[i:j]
                apart = getattr(self.g, "run_rules", set())
                after = {n: {k for k in self.g.after[n] & set(visit) if (n, k) not in apart} for n in visit}
                last = {n for n in visit if self.g.nodes[n].kind == "D" and self.g.nodes[n].quest in CANT_WAIT}  # comes last anyway
                waits = {n: after[n] - last for n in visit}
                own, best = {}, {}
                for n in visit:
                    node = self.g.nodes[n]
                    names = node.goal["names"] if node.kind == "D" else node.at[3][1]
                    item = node.goal["item"] if node.kind == "D" else ""
                    own[n] = rank(DUNGEONS[area][0], listing(names), clean(item or ""))
                    if node.kind == "D" and own[n] is None and self.g.is_escort(node):  # it starts on accepting the quest
                        own[n] = next((own[k] for k in visit if self.g.nodes[k].kind == "A" and self.g.nodes[k].quest == node.quest), None)
                for n in reversed(visit):  # what something else waits for comes right before it
                    best[n] = min((best[k] for k in waits[n] if k in best), default=math.inf)
                    if own[n] is not None:  # a kill waits for its turn, and so does what comes after it: Urok needs the head of Omokk
                        best[n] = own[n] if self.g.nodes[n].kind == "D" or IN_THEIR_TURN & set(self.g.nodes[n].at[3][1]) else min(best[n], own[n])
                    if self.g.nodes[n].kind == "D" and own[n] is None and not any(n in after[k] for k in visit):
                        (self.early if waits[n] else self.along)[self.g.nodes[n]] = visits
                left, done = list(visit), []
                while left:
                    ready = [n for n in left if not any(n in after[k] for k in left)]
                    here = own[done[-1]] if done else None  # nobody kills a boss twice, or walks back to one
                    n = min(ready, key=lambda n: (self.g.nodes[n] not in self.along, here is None or own[n] != here, best[n], math.inf if own[n] is None else own[n], visit.index(n)))
                    left.remove(n)
                    done.append(n)
                self.due.update({self.g.nodes[n]: best[n] for n in visit})
                self.rank.update({self.g.nodes[n]: (own[n], best[n] if own[n] is None else 0) for n in visit})
                self.nodes[i:j] = [self.g.nodes[n] for n in done]
                if all(own[n] is None for n in visit):  # no boss to do it beside
                    for n in visit:
                        self.along.pop(self.g.nodes[n], None)
                        self.early.pop(self.g.nodes[n], None)
            i = j

    def how(self, area: int, names: list[str]) -> list[str]:
        """What to do to get at a boss, and the button for the item it takes."""
        for text, item in [way for name, way in HOW.get(DUNGEONS[area][0], {}).items() if name in names]:
            return [f">>{text}", *([f".use {item}"] if item else [])]
        return []

    def together(self, group: list[Node], node: Node) -> bool:
        first = group[0]
        if self.rank.get(first) != self.rank.get(node) or any(kind.get(first) != kind.get(node) for kind in (self.along, self.early)):
            return False
        if node.kind != "D" or node.dungeon != first.dungeon or len(group) >= (12 if first.dungeon else 5):
            return False
        if (first.quest in self.g.outside) != (node.quest in self.g.outside):
            return False
        if first.quest != node.quest and any(
            n.quest in self.unsure and (n.goal["mixed"] or n.goal["verb"] in ("log", "note")) for n in (*group, node)
        ):
            return False  # it has a box to tick, which nobody without that quest should have to
        if first.quest in self.g.outside and first.quest != node.quest:
            return False
        if self.tags(first.quest) != self.tags(node.quest):
            return False
        if first.place is None or node.place is None:
            return first.place is node.place and first.quest == node.quest
        return first.place[0] == node.place[0] and distance(first.place, node.place) <= SAME_STEP

    def same_npc(self, a: Node, b: Node) -> bool:
        if b.kind not in "ATO" or a.at is None or b.at is None:
            return False
        if a.at[:3] != b.at[:3] or a.at[3][1] != b.at[3][1]:
            return False
        if a.at[3][0].startswith("drop") or b.at[3][0].startswith("drop"):
            return False
        if "O" in (a.kind, b.kind):
            if self.tags(a.quest) != self.tags(b.quest):
                return False  # a step with "if you have it" for all would show to those who can do neither
            return a.kind == b.kind or (a if b.kind == "O" else b).quest not in self.g.outside
        if any(x.kind == "T" and x.quest in self.unsure and not self.tags(x.quest) and self.tags(y.quest) for x, y in ((a, b), (b, a))):
            return False  # nor one that not everybody has with one for some
        return a.quest not in self.g.outside and b.quest not in self.g.outside

    def next_spot(self, i: int):
        for node in [*self.nodes[i + 1 :], *reversed(self.nodes[:i])]:
            if node.at:
                return node.at
        return None

    def at_the_door(self, node: Node) -> None:
        """What to have in the log now, and what comes later."""
        g, name = self.g, DUNGEONS[self.g.dungeon][0]
        inside, later = [], []
        for q in sorted(g.quests - g.ready - g.finished, key=lambda q: (self.w.level(q), q)):
            if self.w.dungeon_of.get(q) == g.dungeon and not any(n.quest == q and n.kind in "TO" for n in self.nodes):
                (inside if q in g.first_visit else later).append(q)
        lines = [f".goto {coords(node.at)}", f">>|cRXP_WARN_You're at {name}. These quests should be in your log:|r"]
        ready = sorted(g.ready, key=lambda q: (bool(self.tags(q)), self.w.level(q), q))
        lines += dict.fromkeys(f"*{self.name(q)}{self.only(q)}" for q in ready)
        for q in sorted(g.finished):
            lines.append(f"*{self.name(q)}{self.only(q)}: done already, turn it in when you go to {self.destination(q)}")
        if inside:
            lines.append("*You get these inside: " + ", ".join(dict.fromkeys(self.name(q) + self.only(q) for q in inside)))
        if later:
            known = {self.name(q) + self.only(q) for q in [*g.ready, *inside]}
            names = dict.fromkeys(self.name(q) + self.only(q) for q in later)
            lines.append("*These open after a visit: " + ", ".join(n + " (next part)" * (n in known) for n in names))
        self.step([*g.ready, *g.finished], [*lines, "+Ready to go in"])

    def from_level(self, q: int) -> str:
        """The level a quest asks for, where that is more than the guide has asked for up to here."""
        need = self.w.quests[q].get("requiredLevel") or 1
        return f" (level {need})" if need > self.asked else ""

    def only(self, q: int) -> str:
        return f" ({'/'.join(self.tags(q))} only)" if self.tags(q) else ""

    def level_check(self, node: Node, i: int) -> None:
        self.asked = node.level
        at = self.next_spot(i)
        if at and node.level > self.g.high:  # a few quests above the guide's levels: they don't hold up who goes on
            self.above = node.level
            self.steps.append([
                "step", f".goto {coords(at)}",
                f">>|cRXP_WARN_The rest of this guide is for level {node.level} and up. It's skipped if you're lower: come back for it then|r",
                "+Go on",
            ])
        elif at:
            tags = [self.tags(n.quest) for n in self.nodes[i + 1:] if n.quest]
            head = " << " + "/".join(sorted({t for ts in tags for t in ts})) if tags and all(tags) else ""
            self.steps.append([
                "step" + head,
                f".goto {coords(at)}",
                f">>|cRXP_WARN_The next quests are for level {node.level} and up. If you're lower, do another zone of your level first|r",
                f".xp {node.level}",
            ])

    def outside(self, quests: list[int]) -> None:
        """A step outside: who has it is in no dungeon any more. A step some players skip counts for nobody."""
        tags = [self.tags(q) for q in quests if q not in self.g.outside]
        if tags and not all(tags):
            self.inside, self.within = 0, {}
        for tag in {t for ts in tags for t in ts}:
            self.within.pop(tag, None)

    def dungeon_line(self, area: int, quests: list[int]) -> str:
        """Say when to go in, and that a step is still inside after that. A step some players skip counts for nobody."""
        each = [self.tags(q) for q in quests]
        tags = sorted({t for ts in each for t in ts}) if all(each) else []
        entering = area != self.inside and not (tags and all(area in (self.within.get(t), self.within.get(t.split()[-1])) for t in tags))
        if quests[0] not in self.g.outside:
            self.within |= dict.fromkeys(tags, area)
            if not tags or all(self.within.get(c) == area for c in CLASSES):
                self.inside = area
        name = DUNGEONS[area][0]
        return f">>|cRXP_WARN_{'Enter ' + name + ' with a group' if entering else 'Still inside ' + name}|r"

    def same_place(self, a: Node, b: Node) -> bool:
        """Whether two stops are with the same person or object, who starts no quest by what is looted there."""
        return b.kind in "ATO" and None not in (a.at, b.at) and a.at[:3] == b.at[:3] and a.at[3][1] == b.at[3][1] and not any(
            n.at[3][0].startswith("drop") for n in (a, b)
        )

    def visit(self, group: list[Node], then: Node | None) -> None:
        """All there is to do with one person. What can be left out for being gray, or for what was, has a step of its
        own. RestedXP accepts the quests of the next step too, so what turns gray first comes first: it is passed over
        before the player talks. An escort begins on accepting, so it comes last."""
        index = {id(n): i for i, n in enumerate(self.g.nodes)}
        left = list(group)

        def ready(n: Node, among: list[Node]) -> bool:
            return not any(index[id(n)] in self.g.after[index[id(m)]] for m in among if m is not n)

        def key(n: Node) -> tuple:
            if n.kind != "A" or n.quest not in self.unsure:
                return ()
            return (self.until.get(n.quest), *self.conditions(n.quest))

        def turn(n: Node) -> int:
            escort = n.kind == "A" and then is not None and (then.kind, then.quest) == ("D", n.quest) and self.g.is_escort(then)
            return MAX_LEVEL + 1 if escort else (self.until.get(n.quest) if n.kind == "A" else None) or MAX_LEVEL

        while left:
            first = min((n for n in left if ready(n, left)), key=turn)
            now, grown = [first], True
            while grown:  # what this step opens joins it where it can
                grown = False
                for n in left:
                    others = [m for m in left if m not in now]
                    if n not in now and key(n) == key(first) and turn(n) == turn(first) and ready(n, others) and self.same_npc(first, n):
                        now.append(n)
                        grown = True
            self.talk([n for n in left if n in now])
            left = [n for n in left if n not in now]

    def stands(self, name: str, at: tuple) -> str:
        """The town, and the building in it, a quest giver stands in."""
        area, x, y = at[:3]
        return quest_givers.stands(name, ZONES[area][0], x, y, lambda px, py: world_xy(area, px, py), self.w.innkeepers())

    def talk(self, group: list[Node]) -> None:
        node = group[0]
        kind, names, item = node.at[3][:3]
        inside = node.at[3][3] if len(node.at[3]) > 3 else 0
        quests = [n.quest for n in group]
        lines = [f".goto {coords(node.at)}"]
        shown = listing(names)
        if inside:
            lines.append(self.dungeon_line(inside, quests))
        else:
            self.outside(quests)
        if inside and kind in ("npc", "object"):
            hint = self.how(inside, shown)
            lines += [line for line in hint if line not in self.told]
            if not self.tags(group[0].quest):
                self.told.update(hint)
        lines += [f">>{MEET[name]}" for name in shown if name in MEET]
        if kind == "npc":
            where = "" if inside or len(shown) != 1 else self.stands(shown[0], node.at)
            lines.append(f">>Talk to {coloured(shown, 'FRIENDLY')}{where and ' ' + where}")
        elif kind == "object":
            lines.append(f">>Click {coloured(shown, 'PICK')}")
        elif kind in ("drop-reward", "drop-somewhere"):
            loot = coloured(shown, "LOOT")
            if kind == "drop-reward":
                lines.append(f">>Use {loot} from the quest before to start the next one")
            else:
                lines.append(f">>Look out for {loot} in here and use it to start the quest. Where it drops isn't known yet")
                lines.append(f".collect {item},1,{node.quest}")
            lines.append(f".use {item}")
        else:
            loot = clean(self.w.items.get(item, {}).get("name") or "the quest item")
            verb, colour = {"drop-npc": ("Kill", "ENEMY"), "drop-friend": ("Talk to", "FRIENDLY")}.get(kind, ("Open", "PICK"))
            elite = self.elite(names) if kind == "drop-npc" else ""
            lines += self.how(inside, shown) if inside else []
            lines.append(f">>{verb} {coloured(shown, colour)}{elite} until you get |cRXP_LOOT_{loot}|r, then use it to start the quest")
            if kind == "drop-npc":
                lines += [f".mob {n}" for n in shown]
            elif kind == "drop-friend":
                lines += [f".target {n}" for n in shown]
            lines.append(f".collect {item},1,{node.quest}")
            lines.append(f".use {item}")
        taken = {n.quest for n in group if n.kind == "A"}  # turn in first, except what is only accepted here
        for n in sorted(group, key=lambda n: n.kind == "A" or n.quest in taken):
            name, tag = self.name(n.quest), self.suffix(n.quest)
            if n.kind == "T" and n.quest in self.unsure:  # nothing to do without it, or when its objectives were left undone
                escort = n.quest in ESCORTS or re.search(r"\bescort\b", self.w.text(n.quest), re.I)  # it may have no objective in the data
                undone = n.quest in self.until and (escort or any(goal["verb"] != "have" for goal in self.w.goals(n.quest)))
                lines.append(f".turnin -{n.quest}{',1' if undone else ''} >>Turn in {name}{tag}")
            elif n.kind == "T":
                lines.append(f".turnin {n.quest} >>Turn in {name}{tag}")
            elif n.kind == "O":
                lines.append(f".turnin -{n.quest},1 >>Turn in {name} if you have it{tag}")
            else:
                lines.append(f".accept {n.quest} >>Accept {name}{self.from_level(n.quest)}{tag}")
            if n.kind != "A" and (more := OPENS.get(n.quest) or WAY_OUT.get(n.quest)):
                lines.insert(next(k for k, line in enumerate(lines) if line.startswith((".turnin", ".accept"))), f"*{more}")
        if kind == "npc":
            lines += [f".target {n}" for n in shown]
        accepted = [n.quest for n in group if n.kind == "A"]
        for q in accepted:
            if q in self.g.carry and not any(n.kind == "D" and n.quest == q for n in self.nodes):
                lines.append(f"*{self.name(q)}: keep it, you turn it in when you go to {self.destination(q)}")
            lines += [f"*{self.name(q)}: also to do elsewhere: {self.left_over(q, goal)}" for goal in self.g.undone.get(q, ())]
        lines += [f"*{self.name(q)}: you also need {' and '.join(BESIDES[q])}" for q in accepted if q in BESIDES]
        lines += self.dungeon_note(accepted)
        if node.quest in self.g.outside and node.kind != "O":
            if node.kind == "A":
                needs = self.needs(node.quest)
                if needs:
                    lines.append(f"*Only if you have done {needs}")
                lines += self.conditions(node.quest)
            else:
                lines.append(f".isOnQuest {node.quest}")
        elif node.kind == "A" and node.quest in self.unsure:
            lines += self.conditions(node.quest)
        if node.kind == "A" and node.quest in self.until:
            lines.append(f".maxlevel {self.until[node.quest]}")
        if all(n.kind == "O" for n in group):
            lines.append(".isOnQuest " + ",".join(str(q) for q in quests))
        self.step(quests, lines)

    def destination(self, q: int) -> str:
        rows = self.w.givers(q, "finishedBy")
        return f"{clean(rows[0][1])} in {self.place_name(rows[0][2])}" if rows else "its turn-in"

    @staticmethod
    def place_name(area: int) -> str:
        return ZONES[area][0] if area in ZONES else DUNGEONS[area][0] if area in DUNGEONS else "another zone"

    def objectives(self, group: list[Node], note: str = "") -> None:
        """All in one step while none of it is gray. For the levels after that, a step with what isn't gray yet."""
        before = 0
        for last in sorted({self.until.get(n.quest) or MAX_LEVEL for n in group}):
            self.objectives_once(
                [n for n in group if (self.until.get(n.quest) or MAX_LEVEL) >= last], note,
                ([f".xp <{before + 1},1"] if before else []) + ([f".maxlevel {last}"] if last < MAX_LEVEL else []),
            )
            before = last

    def objectives_once(self, group: list[Node], note: str, levels: list[str]) -> None:
        first = group[0]
        lines = []
        at = first.at or self.next_spot(self.nodes.index(first))
        if at:
            lines.append(f".goto {coords(at)}")
        if note:
            lines.append(f">>|cRXP_WARN_{note}|r")
        elif first.dungeon:
            lines.append(self.dungeon_line(first.dungeon, [n.quest for n in group]))
        elif first.at:
            self.outside([n.quest for n in group])
        mobs, targets, done, use = [], [], [], []
        told: dict[str, list[str]] = {}  # what to do -> the quests it is for
        where: dict[str, str] = {}  # what to do -> the cave, building or landmark it is at
        extra = []
        for n in group:
            goal, q = n.goal, n.quest
            names = listing(n.at[3] if n.at and not n.dungeon else goal["names"])
            if n.dungeon:
                names = listing(goal["names"])
            item = clean(goal["item"] or "") if goal["item"] else ""
            title = self.name(q)
            elite = self.elite(names) if goal["verb"] in ("kill", "loot") and not n.dungeon else ""
            verb = goal["verb"]
            many = some(self.w.amount(q, goal))
            tool = self.w.tool(q, goal) if verb in ("kill", "loot", "open", "get") else ""
            need = f". You need |cRXP_LOOT_{tool}|r for this, which the quest gives you" if tool else ""
            if verb == "kill" and names:
                text = f"Kill {many}{coloured(names, 'ENEMY')}{elite}{need}"
                mobs += names
            elif verb == "loot" and names and q in USE_ON and tool:
                text = f"Use |cRXP_LOOT_{tool}|r on {coloured(names, 'ENEMY')}{elite} to get {many}|cRXP_LOOT_{item}|r"
                targets += names
            elif verb == "loot" and names:
                text = f"Kill {coloured(names, 'ENEMY')}{elite}. Loot {many}|cRXP_LOOT_{item}|r{need}"
                mobs += names
            elif verb == "talk" and names:
                again = {g[1] for g in self.w.givers(q, "startedBy")} & set(names)
                text = f"Talk to {coloured(names, 'FRIENDLY')}{' again' if again else ' or do what the quest asks there'}"
                targets += names
            elif verb == "open" and names:
                text = f"Open {coloured(names, 'PICK')}. Loot {many}|cRXP_LOOT_{item}|r{need}"
            elif verb == "ask" and names:
                price = [f"{some(n)}{coloured([clean(what)], 'LOOT')}" for what, n in self.w.traded_for(q, goal["item"])]
                how = f"In return, bring {' and '.join(price)}: from the auction house, a vendor or a profession" if price else (
                    "You may have to buy it or do something for it"
                )
                text = f"Get {many}|cRXP_LOOT_{item}|r from {coloured(names, 'FRIENDLY')}. {how}"
                targets += names
            elif verb == "bring":
                text = f"Bring {many}|cRXP_LOOT_{item}|r: from the auction house, a vendor or a profession"
            elif verb == "buy" and names:
                text = f"Buy {many}|cRXP_LOOT_{item}|r from {coloured(names, 'FRIENDLY')}"
                targets += names
            elif verb in ("use", "extra") and names:
                text = f"Go to {coloured(names, 'PICK')} and do what the quest asks{f', {many}times' if many else ''}"
                if goal["kind"] in ("creature", "kill"):
                    targets += names
            elif verb == "event":
                text = DO.get(q) or (clean(goal["names"][0]) if goal["names"] else "Go to the marked place")
            elif verb == "note":
                text = goal["text"]
            elif verb == "earn":
                text = f"You got |cRXP_LOOT_{item}|r for turning in {' or '.join(dict.fromkeys(self.name(p) for p in goal['earned']))}"
            elif verb == "unpack":
                text = f"Open |cRXP_LOOT_{clean(self.w.items[self.w.quests[q]['sourceItemId']]['name'])}|r, which the quest gives you: |cRXP_LOOT_{item}|r is in it"
            elif verb == "have":
                text = f"You already carry |cRXP_LOOT_{item}|r"
            elif item in FROM:
                text = FROM[item]
                use += [USED[item]] if item in USED else []
            elif item:
                text = f"Get {many}|cRXP_LOOT_{item}|r. Check the quest log for where{need}"
            else:
                text = "Do what the quest log asks here" if n.at else "Do what the quest log asks"
                if verb == "log":  # all there is to say what, and how many
                    text += f": {clean(self.w.text(q)).rstrip('.')}"
            if title not in told.setdefault(text, []):
                told[text].append(title)
            spot = quest_places.place(q, goal["index"]) if n.at and not n.dungeon else ""
            if spot and quest_places.name(spot) not in text.lower():
                where.setdefault(text, spot)
            source = self.w.quests[q].get("sourceItemId")
            if source and verb in ("use", "extra", "event", "cast", "talk", "unpack") or tool:
                use.append(source)
            if verb == "note":
                extra.append("+Done, going there now" if q in CANT_WAIT else "+Done")
            elif verb == "log":
                extra.append(f"+{title}: done")
            elif goal["mixed"] and q in self.g.partial:
                extra.append(f"+{title}: part {goal['index']} done")
            elif not goal["mixed"]:
                done.append((q, goal["index"]))
            elif self.last_part_of(q) is n:  # log order isn't certain across kinds of objective: tick them off together
                bosses = [m for m in self.nodes if m.kind == "D" and m.quest == q and m not in group] if n in self.along else []
                if bosses and not note.startswith("Before you leave"):
                    extra.append(f"*{title} has more parts after this")
                    continue
                if bosses:
                    extra.append(f"*{title} also needs {', '.join(dict.fromkeys(name for m in bosses for name in listing(m.goal['names'])))}")
                done += [(q, g["index"]) for g in self.w.goals(q)]
            elif self.last_part_of(q) not in group:
                # a box where nothing else in the step waits for it: RestedXP skips the step for who lacks the other quests
                box = len(group) == 1 or (first.dungeon and not note and self.last_part_of(q) in self.along)
                extra.append(f"+{title}: part {goal['index']} done" if box else f"*{title} has more parts after this")
        each = lambda text, titles: ", for each" if len(titles) > 1 and re.search(r"\b\d+ \|cRXP_LOOT", text) else ""  # noqa: E731
        at_place = lambda text: f"{where[text][0].upper()}{where[text][1:]}: " if text in where else ""  # noqa: E731
        texts = [f"{at_place(text)}{text} ({', '.join(titles)}{each(text, titles)})" for text, titles in told.items()]
        if first.dungeon:  # all that one enemy drops in one line
            loot: dict[str, list[str]] = {}
            for text in texts:
                who, found, what = text.partition(". Loot ")
                loot.setdefault(who if found else text, []).extend([what] if found else [])
            texts = [who + (". Loot " + " and ".join(what) if what else "") for who, what in loot.items()]
        if first.dungeon and not note:
            known = [name for n in group for name in (*listing(n.goal["names"]), clean(n.goal["item"] or ""))]
            for line in dict.fromkeys(self.how(first.dungeon, known)):
                if line.startswith(".use "):
                    use.append(int(line[5:]))
                elif line not in self.told:
                    lines.append(line)
                    if any(more.startswith("+") for more in extra) and not self.tags(first.quest):  # a step without a box is skipped without its quest
                        self.told.add(line)
        lines += [f">>{text}" for text in texts]
        lines += self.optional_drops(mobs)
        here = [n for n in group if n in self.before_portal]
        for also_inside in (False, True):
            titles = dict.fromkeys(self.name(n.quest) for n in here if self.before_portal[n] == also_inside)
            if titles:
                more = ". There is more of it inside" if also_inside else ""
                extra.append(f"*{', '.join(titles)}: outside the instance, before you go in{more}")
        for n in group if not self.g.dungeon and not first.dungeon else ():
            who = listing(n.at[3] if n.at else n.goal["names"])
            foe = self.w.foes(n.goal, who)
            if who and foe - max(self.asked, self.w.level(n.quest)) >= HARD:
                extra.append(f"*{self.name(n.quest)}: {who[0] + ' is' if len(who) == 1 else 'the enemies are'} level {foe}{'' if len(who) == 1 else ' and up'}. Bring help, or come back at level {min(MAX_LEVEL, foe - BEARABLE)}")
        for q in dict.fromkeys(n.quest for n in group):
            if q in self.g.carry and self.last_part_of(q) in group:
                extra.append(f"*{self.name(q)}: keep it, you turn it in when you go to {self.destination(q)}")
        if at and not first.at:
            lines.append("*The arrow points to your next stop")
        lines += dict.fromkeys(extra)
        for q, i in dict.fromkeys(done):
            lines.append(f".complete {'-' if first.dungeon or q in self.unsure else ''}{q},{i}")  # -: RestedXP skips it without the quest
        if not done and not any(line.startswith("+") for line in lines):
            lines.append("+Done here")
        lines += [f".use {i}" for i in dict.fromkeys(use)]
        lines += [f".mob {m}" for m in dict.fromkeys(mobs)]
        lines += [f".target {t}" for t in dict.fromkeys(targets)]
        if first.quest in self.g.outside:
            lines.append(f".isOnQuest {first.quest}")
        elif all(n.quest in self.unsure for n in group):
            lines.append(".isOnQuest " + ",".join(str(q) for q in dict.fromkeys(n.quest for n in group)))
        self.step([n.quest for n in group], lines + levels)

    def optional_drops(self, mobs: list[str]) -> list[str]:
        """In a dungeon's guide: which quest that may start here is not needed."""
        lines = []
        for item, q in OPTIONAL_DROPS.items() if self.g.dungeon else ():
            row = self.w.items.get(item) or {}
            if q not in self.g.quests and set(mobs) & {clean(self.w.npcs[n]["name"]) for n in ids(row.get("npcDrops")) if n in self.w.npcs}:
                line = (f">>|cRXP_WARN_Optional|r: |cRXP_LOOT_{clean(row['name'])}|r may drop here. Its quest, "
                        f"{clean(self.w.quests[q]['name'])}, is not needed for {DUNGEONS[self.g.dungeon][0]}")
                if item not in self.warned:
                    self.warned.add(item)
                    lines.append(line)
        return lines

    def last_part_of(self, q: int) -> Node:
        """What is done along the way ends with the step before leaving, after the bosses of that visit."""
        def end(i: int) -> int:
            n = self.nodes[i]
            while n in self.along and i + 1 < len(self.nodes) and self.area_of(self.nodes[i + 1]) == self.area_of(n):
                i += 1
            return i
        parts = [i for i, n in enumerate(self.nodes) if n.kind == "D" and n.quest == q]
        return self.nodes[max(parts, key=lambda i: (end(i), i))]

    def elite(self, names: list[str]) -> str:
        return " (elite, bring help)" if any(self.w.elite.get(n) for n in names) else ""


# --- which guides ---------------------------------------------------------------------------------------------------


def home_zone(w: World, q: int) -> int:
    """The zone whose guide a quest belongs to: where its log entry files it, unless that is a city or a dungeon."""
    x = w.quests[q]
    sort = x.get("zoneOrSort") or 0
    area = w.area(sort) if sort > 0 else 0
    starts = [g[2] for g in w.givers(q, "startedBy") if g[2] in ZONES]
    ends = [g[2] for g in w.givers(q, "finishedBy") if g[2] in ZONES]
    goals = [a for goal in w.goals(q) if not w.indoors(goal) for a in {p[1] for p in goal["points"]} if a in ZONES]
    if area in ZONES and area not in CITIES:
        if goals and area not in goals and area not in starts and area not in ends:
            return collections.Counter(goals).most_common(1)[0][0]
        if not goals and starts and area not in starts:
            return starts[0]  # a trip to the zone: it is picked up where it starts
        return area
    outdoor = [a for a in goals if a not in CITIES]
    if outdoor:
        return collections.Counter(outdoor).most_common(1)[0][0]
    return starts[0] if starts else area


class Part(NamedTuple):
    """The quests of a zone for one range of levels."""
    quests: set[int]
    low: int
    high: int

    def levels(self, form: str = "") -> str:
        return f"{self.low:{form}}-{self.high:{form}}" if self.low < self.high else f"{self.low:{form}}"


def quest_levels(w: World, quests: set[int]) -> dict[int, int]:
    """The level each quest can be done at, counting those that must be done before it. A quest and the ones that are
    handed out during it get the same level, so they stay together."""
    level = {q: w.level(q) for q in quests}
    leads = collections.defaultdict(set)
    for q in quests:
        for o in w.closed_by(q):
            leads[o].add(q)
    grown = True
    while grown:
        grown = False
        for q in quests:
            parent = w.quests[q].get("parentQuest")
            first = {p for alternatives in w.prereqs(q) for p in alternatives} | set(ids(w.quests[q].get("breadcrumbs")))
            first |= {parent, BETTER_AFTER.get(q)} | leads[q]
            high = max([level[q], *(level[p] for p in first if p in level)])
            if high > level[q]:
                level[q] = high
                grown = True
            if parent in level and level[parent] < high:
                level[parent] = high
                grown = True
    return level


def split_levels(w: World, zone: int, quests: set[int]) -> list[Part]:
    """A zone's quests in parts of about five levels. The parts of all zones start at the same levels, so a player can
    go on with any zone's guide for their level."""
    quests = set(Guide(w, quests, zone).quests)  # of quests that rule each other out, only the one that is used
    level = quest_levels(w, quests)

    def bracket(q: int) -> int:
        return (level[q] - 1) // BRACKET

    def span(group: set[int]) -> tuple[int, int]:
        """The levels to name it after."""
        count = collections.Counter(bracket(q) for q in group)
        kept = sorted(count)
        for edge in (-1, 0):
            while len(kept) > 1 and count[kept[edge]] <= min(2, STRAY * len(group)):
                kept.pop(edge)
            rest = [level[q] for q in group if bracket(q) in kept and bracket(q) != kept[edge]]
            far = rest and min(abs(level[q] - other) for q in group if bracket(q) == kept[edge] for other in rest) > APART
            if far and count[kept[edge]] <= 2 < len(rest):
                kept.pop(edge)
        return min(level[q] for q in group if bracket(q) in kept), (kept[-1] + 1) * BRACKET

    groups = [{q for q in quests if bracket(q) == b} for b in sorted({bracket(q) for q in quests})]

    def width(i: int) -> int:
        """Levels the parts i and i + 1 have together."""
        both = [level[q] for q in groups[i] | groups[i + 1]]
        return max(both) - min(both)

    def join(i: int) -> None:
        groups[i:i + 2] = [groups[i] | groups[i + 1]]

    while len(groups) > 1:
        small = []
        for i, group in enumerate(groups):
            k = min((k for k in (i - 1, i) if 0 <= k < len(groups) - 1), key=width)
            if len(group) < 3 or (len(group) < FEW and width(k) <= APART):
                small.append((len(group), i, k))
        if not small:
            break
        join(min(small)[2])
    for i in reversed(range(len(groups))):
        if len(set(span(groups[i]))) == 1:
            beside = [k for k in (i, i - 1) if 0 <= k < len(groups) - 1]
            beside = [k for k in beside if (s := span(groups[k] | groups[k + 1]))[1] - s[0] < WIDEST]
            if beside:
                join(min(beside, key=width))
    parts = []
    for group in groups:
        low, high = span(group)
        # a quarter of the quests can be done at the level it starts with, mobs included; one level less is close enough
        for_all = [q for q in group if not w.tags(q)] or group  # what only some races can take doesn't count
        ready = sorted(max([level[q], *(w.foes(goal) - BEARABLE for goal in w.goals(q))]) for q in for_all)
        start = min(ready[(len(ready) + 3) // 4 - 1], high)
        parts.append(Part(group, start if low > 1 and start - low >= 2 else low, high))
    return parts


def zone_plan(w: World) -> dict[int, dict]:
    homes = collections.defaultdict(set)
    for q in w.usable:
        if q in ATTUNEMENT or ((w.quests[q].get("zoneOrSort") or 0) < 0 and not w.dungeon_chain.get(q)):
            continue  # class quests have their own places; only those that lead to a dungeon stay
        if w.quests[q].get("requiredClasses") and w.quests[q]["requiredClasses"] & 1503 != 1503:
            continue
        zone = home_zone(w, q)
        if zone in ZONES and not w._all_inside(q, "startedBy"):
            homes[zone].add(q)
    plans = {}
    for zone, quests in homes.items():
        levels = sorted(w.level(q) for q in quests)
        middle = levels[len(levels) // 2]
        quests = {q for q in quests if w.level(q) <= middle + 16 or middle >= 40}
        whole = set(quests)
        grown = True
        while grown:  # prerequisites filed elsewhere that are done entirely in this zone
            grown = False
            for q in sorted(whole):
                for alternatives in w.prereqs(q):
                    mine = set(w.tags(q))
                    if any(p in whole and (not w.tags(p) or mine and mine <= set(w.tags(p))) for p in alternatives):
                        continue
                    known = [
                        p for p in alternatives
                        if p in w.usable and not w.dungeon_of[p] and not w._all_inside(p, "startedBy") and in_zone(w, p, zone)
                    ]
                    for_all = [p for p in known if not w.tags(p) or mine and mine <= set(w.tags(p))]
                    for p in for_all[:1] or known:  # one that all can take, or else each class its own
                        if p not in whole:
                            whole.add(p)
                            grown = True
        if len(whole) >= 5:
            plans[zone] = {"quests": whole}
    for city in sorted(CITIES & plans.keys()):  # a capital has no guides of its own: its quests are in those of the zone beside it
        plans.setdefault(NEIGHBOURS[city], {"quests": set()})["quests"] |= plans.pop(city)["quests"]
    return plans


def class_quest(w: World, q: int) -> bool:
    return (w.quests[q].get("requiredClasses") or 1503) & 1503 != 1503 or (w.quests[q].get("zoneOrSort") or 0) < 0


def in_zone(w: World, q: int, zone: int) -> bool:
    areas = [{g[2] for g in w.givers(q, f)} for f in ("startedBy", "finishedBy")]
    areas += [{p[1] for p in goal["points"]} for goal in w.goals(q) if goal["points"]]
    return all(zone in a for a in areas)


def zone_guide(w: World, zone: int, quests: set[int], parts: Sequence[Part] = ()) -> tuple[Guide, list[int]]:
    """A route that stays in the zone: quests from elsewhere are brought along, and those that end elsewhere are kept
    until the player gets there, unless a later quest here needs them. With the parts the zone is split in, the quests
    are those of one of them."""
    here = next((k for k, part in enumerate(parts) if part.quests == quests), 0)
    parts = parts or [Part(quests, min((w.level(q) for q in quests), default=1), MAX_LEVEL)]
    whole = {q for part in parts for q in part.quests if not w._all_inside(q, "startedBy")}
    guide = Guide(w, quests & whole, zone)
    guide.low, guide.high = parts[here].low, parts[here].high
    guide.earlier = {q: part.levels() for part in parts[:here] for q in part.quests & whole}
    near = guide.near = {zone, NEIGHBOURS.get(zone, zone)}

    def wanted_by(group: set[int]) -> set[int]:
        out = {p for q in group for alternatives in w.prereqs(q) for p in alternatives}
        return out | {w.quests[q].get("parentQuest") for q in group}

    needed, needed_later = wanted_by(guide.quests), wanted_by(whole)

    def can_wait(q: int) -> bool:
        """Where only a later part needs it turned in: that part goes there for the next quest anyway."""
        goals = [{p[1] for p in goal["points"]} for goal in w.goals(q) if goal["points"]]
        begins = {g[2] for g in w.givers(q, "startedBy")} & near
        return all(areas & near for areas in goals) and bool(goals or begins)

    for q in sorted(guide.quests):
        starts, ends = ({g[2] for g in w.givers(q, field) if g[3] is not None} for field in ("startedBy", "finishedBy"))
        goals = [{p[1] for p in goal["points"]} for goal in w.goals(q) if goal["points"]]
        follows = any(p in whole for alternatives in w.prereqs(q) for p in alternatives)
        follows = follows or w.quests[q].get("parentQuest") in whole
        if not ends & near and q not in needed and (q not in needed_later or can_wait(q)):
            guide.carry.add(q)
        if not follows and not starts & near:
            guide.brought.add(q)
            if q in guide.carry and q not in needed_later and not any(areas & near for areas in goals):
                guide.quests.discard(q)  # nothing of it is here
    # what an earlier part left to turn in elsewhere, for the first part that needs it
    earlier = set(guide.earlier)
    for p in sorted(earlier & needed - wanted_by(earlier)):
        ends = {g[2] for g in w.givers(p, "finishedBy") if g[3] is not None}
        opened = {q for q in guide.quests if p in wanted_by({q})}
        if not ends & near and can_wait(p) and any(g[2] in ends for q in opened for g in w.givers(q, "startedBy")):
            guide.arriving.add(p)  # the next quest starts there; otherwise it isn't worth a trip
            guide.lead_ins[p] = opened
    guide.carry &= guide.quests
    guide.brought &= guide.quests
    for q in sorted(guide.brought):  # what follows a quest the player may not have, they may not get either
        guide.outside.setdefault(q, [])
    later = {q for q in guide.quests if w.inside(q)}  # turned in after the dungeon, so what follows has to wait
    grown = True
    while grown:
        grown = False
        for q in sorted(guide.quests - guide.outside.keys()):
            for alternatives in w.prereqs(q):
                inside = [p for p in alternatives if p in guide.quests]
                if inside and all(p in guide.outside or p in later for p in inside):
                    guide.outside[q] = [inside]
                    grown = True
                    break
    for q in guide.quests:
        lead_ins = [p for alternatives in w.prereqs(q) for p in alternatives] + ids(w.quests[q].get("breadcrumbs"))
        for p in lead_ins:
            if p in w.usable and p not in whole and near & {g[2] for g in w.givers(p, "finishedBy")}:
                if w._same_people(p, q) and not w.dungeon_of.get(p) and (not class_quest(w, p) or class_quest(w, q)):
                    guide.arriving.add(p)
                    guide.lead_ins.setdefault(p, set()).add(q)
    for p, opened in guide.lead_ins.items():
        if not w.tags(p) and all(w.tags(q) for q in opened):  # only of use to who can take the next one
            guide.audience[p] = tuple(sorted({t for q in opened for t in w.tags(q)}))
    # quests kept from other zones, where the route passes the one who takes them anyway, in the part for their level
    stops = [
        {
            g[:5] for q in part.quests & whole for field in ("startedBy", "finishedBy")[:1 if w.inside(q) else 2]
            for g in w.givers(q, field)[:1] if g[2] in near
        }
        for part in parts
    ]
    top = [max((w.level(q) for q in part.quests & whole), default=0) for part in parts]
    for q in w.usable - whole - guide.arriving:
        rows = w.givers(q, "finishedBy")
        if class_quest(w, q) or q in ATTUNEMENT:
            continue
        known = [k for k in range(len(parts)) if len(rows) == 1 and rows[0][:5] in stops[k]]
        passing = [k for k in known if w.level(q) <= top[k] + 5]
        if known and not passing and rows[0][2] in near and w.level(q) <= max(top) + 5:
            passing = [k for k in range(len(parts)) if w.level(q) <= top[k] + 5]  # only parts for lower levels pass there
        if passing and not {g[2] for g in w.givers(q, "startedBy")} & near:
            if here == next((k for k in passing if parts[k].high >= w.level(q)), passing[-1]):
                guide.arriving.add(q)
    return guide, guide.build()


def with_prerequisites(w: World, quests: set[int]) -> set[int]:
    """The quests and, through all steps back, every quest that must be done first."""
    quests = set(quests)
    todo = sorted(quests)
    while todo:
        q = todo.pop()
        for alternatives in w.prereqs(q):
            if any(p in quests for p in alternatives):
                continue
            known = [p for p in alternatives if p in w.usable]
            if not known:
                continue
            open_to_all = [p for p in known if not w.tags(p)] or [p for p in known if set(w.tags(p)) >= set(w.tags(q)) and w.tags(q)]
            for p in open_to_all[:1] or known:
                quests.add(p)
                todo.append(p)
    return quests


def dungeon_quests(w: World, dungeon: int) -> set[int]:
    """Every quest for a dungeon with its prerequisites, without optional lead-ins that would cost a trip of their own."""
    own = {q for q, d in w.dungeon_of.items() if d == dungeon}
    own |= {q for q in (*ALSO_FOR.get(dungeon, ()), *AFTERWARDS.get(dungeon, ())) if q in w.usable}
    while parts := {p for p, q in w.parts.items() if q in with_prerequisites(w, own) and p in w.usable} - own:
        own |= parts
    quests = with_prerequisites(w, own)
    needed = {p for q in quests for alternatives in w.prereqs(q) for p in alternatives}
    detours = set()
    for q in sorted(quests - needed):
        target = w.quests[q].get("breadcrumbForQuestId")
        if target not in quests or w.goals(q):
            continue
        ends = {g[1] for g in w.givers(q, "finishedBy")}
        there = {g[1] for a in w.prereqs(target) for p in a if p in quests for g in w.givers(p, "finishedBy")}
        starts = {g[2] for g in w.givers(q, "startedBy")}
        others = {g[2] for o in quests - {q} for f in ("startedBy", "finishedBy") for g in w.givers(o, f)}
        if ends & there or not starts & others:
            detours.add(q)
    return with_prerequisites(w, own - detours) | {q for q in IF_OPEN.get(dungeon, ()) if q in w.usable}


def narrower(own: tuple[str, ...], theirs: list[str]) -> tuple[str, ...]:
    """Who is in both groups of tags; no tags of its own means everybody."""
    if not own:
        return tuple(theirs)
    return tuple(sorted({
        max(a, b, key=len) for a in own for b in theirs if set(a.split()) <= set(b.split()) or set(b.split()) <= set(a.split())
    }))


def audiences(w: World, quests: set[int], dungeon: int) -> dict[int, tuple[str, ...]]:
    """Who needs each quest: a step towards a quest that only some can take is for them alone."""
    leads_to = collections.defaultdict(set)
    for q in quests:
        for alternatives in w.prereqs(q):
            for p in alternatives:
                if p in quests:
                    leads_to[p].add(q)
    out: dict[int, tuple[str, ...]] = {}

    def find(q: int, seen: frozenset) -> tuple[str, ...]:
        if q in out:
            return out[q]
        own = w.tags(q)
        after = [find(n, seen | {q}) for n in sorted(leads_to[q]) if n not in seen]
        if w.dungeon_of.get(q) == dungeon or not after or not all(after):
            out[q] = own
        else:
            out[q] = narrower(own, sorted({t for tags in after for t in tags})) or own
        return out[q]

    for q in sorted(quests):
        find(q, frozenset())
    while True:  # nor can anybody take what follows, or is a part of, a quest they can't take
        grown = False
        for q in sorted(quests):
            for before in [*w.prereqs(q), [w.quests[q].get("parentQuest")]]:
                if all(out.get(p) for p in before):
                    theirs = narrower(out[q], sorted({t for p in before for t in out[p]}))
                    if theirs and theirs != out[q]:
                        out[q], grown = theirs, True
        if not grown:
            return out


def dungeon_guide(w: World, dungeon: int, quests: set[int], to_the_door: bool = False) -> tuple[Guide, list[int]]:
    spot = w.entrances[dungeon][4][1][1]
    guide = Guide(w, quests, spot, dungeon, to_the_door)
    guide.audience = audiences(w, guide.quests, dungeon)
    return guide, guide.build()


def header(faction: str, name: str, group: str, subgroup: str, display: str, nxt: str | None = None) -> list[str]:
    lines = [
        "#forever", f"#version {VERSION}", f"#group {group}", f"#subgroup {subgroup}", f"<< {faction}",
        f"#name {name}", f"#displayname {display}",
    ]
    if nxt:
        lines.append(f"#next {nxt}")
    return lines


def opens_at(w: World, q: int) -> int:
    """The level a dungeon's quest makes sense from: it can be accepted and isn't red."""
    return max(w.quests[q].get("requiredLevel") or 1, (w.quests[q].get("questLevel") or 1) - 8)


def unlock_step(w: World, guide: Guide, order: list[int]) -> list[str] | None:
    """What level the dungeon's own quests need, so nobody runs it before all of them are open."""
    own = [q for q in guide.quests if w.dungeon_of.get(q) == guide.dungeon]
    levels = sorted(opens_at(w, q) for q in own)
    levels.append(max([levels[-1], *(w.quests[q].get("requiredLevel") or 1 for q in guide.quests if not guide.tags(q))]))
    spots = [guide.nodes[i] for i in order if guide.nodes[i].at and guide.nodes[i].quest]
    there = collections.defaultdict(set)  # quests for some classes each are for everybody together
    for n in spots:
        there[n.at[:3]] |= set(guide.tags(n.quest)) or CLASSES
    first = next((n.at for n in [n for n in spots if CLASSES <= there[n.at[:3]]] + spots), None)
    bring = [
        f"*Bring {some(w.amount(q, goal))}{clean(goal['item'])} for {clean(w.quests[q]['name'])}"
        for q in sorted(guide.quests) for goal in w.goals(q) if goal["verb"] == "bring" and not w.tags(q)
        and (not guide.to_the_door or q in guide.first_visit | {n.quest for n in guide.nodes})
    ]
    bring += [f"*Bring {what} for {clean(w.quests[q]['name'])}" for q in sorted(guide.quests & BESIDES.keys() - GATHERED) if not w.tags(q) for what in BESIDES[q]]
    if not first or (levels[0] == levels[-1] and not bring):
        return None
    if levels[0] == levels[-1]:
        text = f"The quests for {DUNGEONS[guide.dungeon][0]} open at level {levels[0]}"
    else:
        text = (
            f"The quests for {DUNGEONS[guide.dungeon][0]}, and those before them, open between level {levels[0]} and {levels[-1]}. This guide "
            f"picks them all up before you go in, so at level {levels[-1]} one trip does the most"
        )
    return ["step", f".goto {coords(first)}", f">>|cRXP_WARN_{text}|r", *dict.fromkeys(bring), "+Start collecting the quests"]


def first_spot(guide: Guide, order: list[int]):
    """The first stop in the zone or the capital beside it, one for every race and class if there is any."""
    spots = [n for n in (guide.nodes[i] for i in order) if n.at and n.at[0] in guide.near]
    return next((n.at for n in [n for n in spots if not guide.tags(n.quest)] + spots), None)


def lead_step(w: World, guide: Guide, order: list[int]) -> list[str] | None:
    """What to pick up before travelling here."""
    rows = []
    for q in sorted((guide.lead_ins.keys() | guide.brought) - guide.earlier.keys(), key=lambda q: (q not in guide.brought, w.level(q), q)):
        starts = w.givers(q, "startedBy")
        if starts and starts[0][2] in ZONES and not {g[2] for g in starts} & guide.near and not w.tags(q):
            kind = f"level {w.level(q)}, " if q in guide.brought else ""
            rows.append(f"*{clean(w.quests[q]['name'])}: {kind}from {clean(starts[0][1])} in {ZONES[starts[0][2]][0]}")
    first = first_spot(guide, order)
    if not rows or not first:
        return None
    return [
        "step", f".goto {coords(first)}",
        ">>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r",
        *rows[:15], "+On my way",
    ]


def subgroup(low: int, size: int = 10) -> str:
    start = min(MAX_LEVEL - size, (low - 1) // size * size)
    return f"Level {start + 1}-{start + size}" if size == 10 else f"Level {start + 1:02d}-{start + size:02d}"


def level_step(guide: Guide, order: list[int]) -> list[str] | None:
    """A later part of a zone starts with what level it is for."""
    first = first_spot(guide, order)
    return first and [
        "step", f".goto {coords(first)}",
        f">>|cRXP_WARN_The quests in this guide are for level {guide.low} and up. If you're lower, do another zone of your level first|r",
        f".xp {guide.low}",
    ]


def slug(text: str) -> str:
    return re.sub(r"[^A-Za-z0-9]+", "_", text.replace("'", "")).strip("_")


WORLDS: dict[str, World] = {}


def run_errands(steps: list[list[str]]) -> None:
    """Add the steps for what a quest needs inside a dungeon but doesn't give, where the guide comes past or before going in."""
    for errand in ERRANDS:
        inside = errand.dungeon
        taken = next((k for k, step in enumerate(steps) if any(line.startswith(f".accept {errand.quest} ") for line in step)), None)
        goal = next((k for k, step in enumerate(steps) if any(line.startswith(f".complete -{errand.quest},") for line in step)), None)
        if taken is None or goal is None:
            continue
        door = goal
        while door > taken + 1 and any(line.startswith(">>|cRXP_WARN_") and line.endswith((f"{inside}|r", f"{inside} with a group|r")) for line in steps[door - 1]):
            door -= 1
        if f"+Ready to enter {inside}" in steps[door - 1]:
            door -= 1
        at = door
        if errand.near:
            zone, x, y = errand.near
            spots = []
            for k, step in enumerate(steps[:door]):
                m = next((m for line in step if (m := re.match(r"\.goto ([^,]+),([\d.]+),([\d.]+)", line))), None)
                if step[0] in ("step", errand.head) and m and m[1] == zone and (k >= taken or not errand.accepted):
                    spots.append((math.hypot(float(m[2]) - x, float(m[3]) - y), k))
            at = min(spots)[1] + 1 if spots else door
        steps[at:at] = [[errand.head, *lines] for lines in errand.steps]


def make(job):
    faction, kind, area, quests, name, display, nxt, low, parts = job
    faction_tag = faction
    w = WORLDS[faction]
    if kind == "zone":
        guide, order = zone_guide(w, area, quests, parts)
        lines = header(faction, name, "FGA Zone Leveling", subgroup(low, BRACKET), display, nxt)
        first = [lead_step(w, guide, order)]
        if quests != parts[0].quests:
            first.insert(0, level_step(guide, order))
    else:
        guide, order = dungeon_guide(w, area, quests, kind == "prerequisite")
        if guide.to_the_door and not guide.ready | guide.finished:
            return None  # all of its quests start inside
        tags = [guide.tags(n.quest) for n in guide.nodes if n.quest]
        if all(tags):  # nothing in here for anybody else
            faction_tag = "/".join(f"{faction} {t}" for t in sorted({t for ts in tags for t in ts}))
        group = "FGA Dungeon Prerequisites" if guide.to_the_door else "FGA Dungeon Quests"
        lines = header(faction_tag, name, group, subgroup(low), display)
        first = [unlock_step(w, guide, order)]
    steps = Writer(guide, order).write()
    if kind == "dungeon":
        run_errands(steps)
    steps[:0] = filter(None, first)
    lines.append("")
    for step in steps:
        lines.append(step[0])
        lines += ["    " + line for line in step[1:]]
    stats = {
        "quests": len({n.quest for n in guide.nodes if n.quest}), "steps": len(steps), "yards": round(length(order, guide.nodes)),
        "conditional": len(guide.outside),
        "left out": ", ".join(
            f"{q} {w.quests[q]['name']} ({'other choice' if w.exclusive(q) & guide.quests else 'no known place'})"
            for q in sorted(quests - guide.quests)
        ) or 0,
    }
    return faction, kind, name, low, "\n".join(lines) + "\n", stats


def away(a: int, b: int) -> float:
    """Yards between the middles of two zones on the same continent."""
    return math.dist(world_xy(a, 50, 50)[1:], world_xy(b, 50, 50)[1:])


def gap(levels: float) -> float:
    """Starting a zone a bit late costs little; starting it too early costs more."""
    return levels * 2 if levels > 0 else -levels * 0.5


def in_the_city(w: World, part: Part) -> bool:
    """Whether most quests of a part are picked up in a capital."""
    starts = [{g[2] for g in w.givers(q, "startedBy")} for q in part.quests]
    return 2 * sum(bool(areas & CITIES) for areas in starts) > len(starts)


def plan_next(plans: dict[int, list[Part]], faction: str = "", city=frozenset()) -> dict[tuple[int, int], tuple[int, int]]:
    """The part to go on with, as (zone, number): the zone's own next one, unless a zone close by fits the level
    better. At the highest level there is none. The parts that are mostly in a capital, given by `city`, only follow on
    each other."""
    out = {}
    for zone, parts in plans.items():
        leave = LEADS_TO.get((faction, zone), zone)
        for k, part in enumerate(parts):
            if part.high >= MAX_LEVEL:
                continue
            options = []
            for z, others in plans.items():
                for i, other in enumerate(others):
                    if (z, i) in city and (z != zone or (zone, k) not in city):
                        continue
                    if other.low <= part.low or other.high < part.high or (z == zone and i <= k):
                        continue
                    far = 0 if z == zone else 1 + away(z, leave) / 1800 if ZONES[z][2] == ZONES[leave][2] else 9
                    skipped = 3 if z != zone and i else 0  # its quests follow on those of the part before
                    small = max(0, 10 - len(other.quests)) / 2.5 + (3 if len(other.quests) < FEW else 0)
                    options.append((small + gap(other.low - part.high - 1) + far + skipped, z, i))
            if options:
                out[zone, k] = min(options)[1:]
    return out


def load(path: pathlib.Path, cache: pathlib.Path | None) -> dict:
    data = questiedb.load(path, cache=cache)
    traces = (path / "src/corrections/Forever/traces/foreverQuestTraces.lua").read_text(encoding="utf-8")
    data["seen"] = {int(i) for i in re.findall(r"^        \[(\d+)\] = \{", traces, re.MULTILINE)}
    first = collections.defaultdict(set)
    for name in ("foreverQuestFixes.lua", "legacy/classicQuestFixes.lua"):
        text = (path / "src/corrections/Forever" / name).read_text(encoding="utf-8")
        for kind, quest in re.findall(r"QuestieCorrections\.(\w+)ObjectiveFirst\[(\d+)\]", text):
            first[kind].add(int(quest))
    data["first"] = dict(first)
    for faction in RACE_TAGS:
        add_givers(data[faction])
    return data


def add_givers(side: dict) -> None:
    """Fill in who gives and takes the quests of GIVEN_BY, that they are inside, and what COMES_AFTER what."""
    for q, before in COMES_AFTER.items():
        if q in side["quest"]:
            side["quest"][q]["preQuestSingle"] = {1: before}
    for q, (item, needed_for) in HANDS_OUT.items():
        if q in side["quest"] and item in side["item"]:
            side["quest"][q]["parentQuest"] = needed_for
            side["item"][item]["questRewards"] = dict(enumerate([*ids(side["item"][item].get("questRewards")), q], 1))
    for q, ends in GIVEN_BY.items():
        for field, (kind, eid, name, dungeon) in ends.items():
            if q in side["quest"]:
                side["quest"][q][field] = {kind: {1: eid}}
                row = side["npc" if kind == 1 else "object"].setdefault(eid, {})
                row.setdefault("name", name)
                row["spawns"] = row.get("spawns") or {dungeon: {1: {1: -1, 2: -1}}}


def missing_tools(w: World, text: str) -> list[str]:
    """Quests done in the guides that give an item to use, by its flag or the quest's text, without a button for it."""
    missing = []
    for q in sorted({int(m) for m in re.findall(r"\.complete -?(\d+)", text)} - NO_BUTTON):
        source = w.quests[q].get("sourceItemId") if q in w.quests else None
        item = w.items.get(source) or {}
        name = clean(item.get("name") or "")
        wanted = name and ((item.get("flags") or 0) & USABLE or re.search(rf"\b(use|using)\b[^.]*{re.escape(name)}", clean(w.text(q)), re.I))
        if wanted and not re.search(rf"\.use {source}\b", text):
            missing.append(f"{w.quests[q]['name']} ({q}) gives {name} to use, but no step has it")
    return missing


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--questiedb", type=pathlib.Path, required=True, help="a QuestieDB checkout")
    parser.add_argument("--cache", type=pathlib.Path, help="folder for parsed data, to make the next run faster")
    parser.add_argument("--only", help="only guides whose name contains this text (nothing is removed)")
    args = parser.parse_args()
    if args.cache:
        args.cache.mkdir(parents=True, exist_ok=True)

    data = load(args.questiedb, args.cache)
    jobs = []
    for faction in ("Horde", "Alliance"):
        w = WORLDS[faction] = World(data, faction)
        w.elite = {}
        for row in w.npcs.values():
            if row.get("name") and row.get("minLevel"):
                name = clean(row["name"])
                w.mob_level[name] = min(row["minLevel"], w.mob_level.get(name, row["minLevel"]))
        for row in w.npcs.values():
            if row.get("name"):
                w.elite[clean(row["name"])] = w.elite.get(clean(row["name"]), True) and row.get("rank") in (1, 2, 3)
        for q in quest_places.PLACES:
            if q in w.quests and (wrong := quest_places.unknown(q, clean(w.text(q)))):
                sys.exit(f"quest_places.py: the text of quest {q} no longer has {', '.join(wrong)}: {clean(w.text(q))}")
        letter = faction[0]
        plans = {zone: split_levels(w, zone, plan["quests"]) for zone, plan in zone_plan(w).items()}
        onward = plan_next(plans, faction, {(zone, k) for zone, parts in plans.items() for k, part in enumerate(parts) if in_the_city(w, part)})

        def title_of(zone: int, k: int) -> str:
            return f"{plans[zone][k].levels('02d')} {ZONES[zone][0]} ({letter})"

        for zone, parts in sorted(plans.items()):
            for k, part in enumerate(parts):
                nxt = title_of(*onward[zone, k]) if (zone, k) in onward else None
                display = f"{part.levels()} {ZONES[zone][0]}"
                jobs.append((faction, "zone", zone, part.quests, title_of(zone, k), display, nxt, part.low, parts))
        for dungeon, (title, _) in DUNGEONS.items():
            quests = dungeon_quests(w, dungeon)
            own = {q for q in quests if w.dungeon_of[q] == dungeon}
            if not own:
                continue
            low = min(opens_at(w, q) for q in own)
            name = f"{low:02d} {title} quests ({letter})"
            jobs.append((faction, "dungeon", dungeon, quests, name, f"{title} (from level {low})", None, low, ()))
    if args.only:
        jobs = [j for j in jobs if args.only.lower() in j[4].lower()]

    written = set()
    with concurrent.futures.ProcessPoolExecutor(max_workers=2) as pool:
        for faction, kind, name, low, text, stats in filter(None, pool.map(make, jobs)):
            folder = GUIDES_DIR / faction.lower() / f"{kind}s"
            folder.mkdir(parents=True, exist_ok=True)
            path = folder / f"{slug(name[:-4])}.txt"
            path.write_text(text, encoding="utf-8")
            written.add(path)
            print(f"{path.relative_to(ROOT)}: " + ", ".join(f"{k}: {v}" for k, v in stats.items()))
    if not args.only:
        for faction in ("horde", "alliance"):
            for kind in ("zones", "dungeons", "prerequisites"):
                for path in (GUIDES_DIR / faction / kind).glob("*.txt"):
                    if path not in written:
                        path.unlink()
                        print(f"removed {path.relative_to(ROOT)}, no longer generated")
        missing = [
            f"{faction}: {line}" for faction, w in WORLDS.items()
            for line in missing_tools(w, "\n".join(p.read_text(encoding="utf-8") for p in written if faction.lower() in p.parts))
        ]
        if missing:
            print("\n".join(f"ERROR: {line}" for line in missing), file=sys.stderr)
            return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
