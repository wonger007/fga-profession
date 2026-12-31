"""Keys, summoning items and the like that a dungeon asks for but no quest objective tells about.

What comes from outside is a step before going in. What is found inside is never asked for at the door: it shows beside
the steps for the bosses, from where it is found to the first boss or door that needs it. Item numbers and who drops
them come from QuestieDB. What they open comes from the ForeverDungeonJournal addon, classicwowforever.com (CC BY 4.0) and
general knowledge of the game.
"""

from __future__ import annotations

from dataclasses import dataclass

from kill_order import RANK


def loot(name: str) -> str:
    return f"|cRXP_LOOT_{name}|r"


def enemy(name: str) -> str:
    return f"|cRXP_ENEMY_{name}|r"


def thing(name: str) -> str:
    return f"|cRXP_PICK_{name}|r"


@dataclass(frozen=True)
class Key:
    """Something needed for the stops in `opens`, or for everything from the stop `beyond` on."""

    text: tuple[str, ...]
    item: int = 0
    count: int = 1
    at: str = ""  # the stop where it is found; without one it shows from the entrance on
    opens: tuple[str, ...] = ()
    beyond: str = ""
    outside: bool = False  # not found in this dungeon: asked for before going in
    whole: bool = False  # for all but the first stops, and so also for what isn't in one place

    def serves(self, dungeon: str, place: float) -> bool:
        known = RANK[dungeon]
        return place in {known[name] for name in self.opens} or bool(self.beyond) and known[self.beyond] <= place and (place < float("inf") or self.whole)


ONE = "One in the group is enough"
BAELOGS_CHEST = "Baelog's Chest"
DAWNS_GAMBIT = "Dawn's Gambit"
DOANS_STRONGBOX = "Doan's Strongbox"
FENGUSS_CHEST = "Fengus's Chest"
GAHZRILLA = "Gahz'rilla"
GNIKIV_MEDALLION = "Gni'kiv Medallion"
GONG_OF_ZULFARRAK = "Gong of Zul'Farrak"
GUARD_MOLDAR = "Guard Mol'dar"
IMMOLTHAR = "Immol'thar"
JEEVEES_JAR = "J'eevee's Jar"
MALLET_OF_ZULFARRAK = "Mallet of Zul'Farrak"
OMOKKS_HEAD = "Omokk's Head"
UROKS_TRIBUTE_PILE = "Urok's Tribute Pile"
KEYS = {
    "Shadowfang Keep": (
        Key((f"After {enemy('Rethilgore')}, free the prisoner in the cell beside him: he opens the door to the courtyard",),
            beyond="Jordan's Hammer", whole=True),
    ),
    "The Deadmines": (
        Key((f"Open {thing('Defias Gunpowder')}. Loot {loot('Defias Gunpowder')} and use it on the {thing('Defias Cannon')}: it blows open the door to the ship",),
            5397, at="Gilnid", beyond="Mr. Smite"),
    ),
    "Gnomeregan": (
        Key((f"Use the {thing('Matrix Punchograph 3005-B')} in the Dormitory with the {loot('Yellow Punch Card')}: you get a {loot('Blue Punch Card')} (Data Rescue)",),
            9282, at="Grubbis", opens=("Matrix Punchograph 3005-D",)),
        Key((f"Use the {thing('Matrix Punchograph 3005-C')} on the platform of {enemy('Electrocutioner 6000')} with the {loot('Blue Punch Card')}: you get a {loot('Red Punch Card')} for the last one (Data Rescue)",),
            9281, at="Electrocutioner 6000", opens=("Matrix Punchograph 3005-D",)),
        Key((f"{enemy('Electrocutioner 6000')} drops the {loot('Workshop Key')}. It opens the back door, a shortcut on later runs",),
            6893, at="Electrocutioner 6000"),
    ),
    "Scarlet Monastery": (
        Key((f"Kill {enemy('Arcanist Doan')} in the Library, then open {thing(DOANS_STRONGBOX)} behind him. Loot {loot('The Scarlet Key')}: it opens the doors of the Armory and the Cathedral. {ONE}",),
            7146, at="Arcanist Doan", beyond="Herod"),
    ),
    "Uldaman": (
        Key((f"Open {thing(BAELOGS_CHEST)}. Loot {loot(GNIKIV_MEDALLION)}",
             f"Kill {enemy('Revelosh')}. Loot {loot('The Shaft of Tsol')}",
             f"Combine the two to the {loot('Staff of Prehistoria')} and use it in the Map Chamber: it opens the door to {enemy('Ironaya')}. {ONE}"),
            7733, at="Baelog", opens=("Ironaya",)),
    ),
    "Alcaz Prison": (
        Key((f"Kill {enemy('Overseer Wrex')}: his keyring opens the gate to the next level",), beyond="The Questioner"),
    ),
    "Blackrock Depths": (
        Key((f"Kill {enemy('High Interrogator Gerstahn')} first. Loot the {loot('Prison Cell Key')}: it opens the cells of Kharan Mighthammer, Commander Gor'shak and Marshal Windsor. {ONE}",),
            11140, opens=("Kharan Mighthammer", "Commander Gor'shak", "Marshal Windsor")),
        Key((f"Collect 12 {loot('Relic Coffer Keys')} in the whole group, from the Dark Iron dwarves in here. Open all the {thing('Relic Coffers')} in the Black Vault with them, then kill {enemy('Watchman Doomgrip')}, who shows up: the Heart of the Mountain is in the safe he guards",),
            11078, 12, opens=("Heart of the Mountain",)),
        Key((f"To leave the Grim Guzzler by the back door, buy {loot('Dark Iron Ale Mugs')} at the bar and give them to Private Rocknot until {enemy('Phalanx')} breaks it open, or do Mistress Nagmara's quest for a love potion and she opens it",),
            at="Ribbly Screwspigot", beyond="Ambassador Flamelash"),
        Key((f"In the Lyceum, kill the two {enemy('Shadowforge Flame Keepers')}, loot a {loot('Shadowforge Torch')} from each and light both braziers: that opens the way to {enemy('Magmus')} and the Emperor",),
            11885, at="Ambassador Flamelash", beyond="Magmus"),
        Key((f"The gates to the inner city open with the {loot('Shadowforge Key')} (Dark Iron Legacy), or with a high Lockpicking skill. {ONE}",),
            11000, at="Bael'Gar", beyond="General Angerforge"),
    ),
    "Blackrock Spire": (
        Key((f"Take a {loot('Roughshod Pike')} from the wall near the entrance, where two orcs sleep, before you get to the ogres: you need it to summon {enemy('Urok Doomhowl')}",),
            12533, opens=("Urok Doomhowl",)),
        Key((f"Kill {enemy('Highlord Omokk')}. Loot {loot(OMOKKS_HEAD)}: you need it to summon {enemy('Urok Doomhowl')}",),
            12534, at="Highlord Omokk", opens=("Urok Doomhowl",)),
        Key((f"The door to the upper part opens with a {loot('Seal of Ascension')}, from the quests of the same name. {ONE}",),
            12344, at="Overlord Wyrmthalak", beyond="Pyroguard Emberseer"),
    ),
    "Dire Maul": (
        Key((f"Chase {enemy('Pusillin')} through the east wing and kill him. Loot the {loot('Crescent Key')}: it opens the west and north wings. {ONE}",),
            18249, at="Pusillin", beyond="Shen'dralar Ancient"),
        Key((f"The ogres of the north wing drop the {loot('Gordok Courtyard Key')}, and it can be in {thing(FENGUSS_CHEST)}: it opens the door to the courtyard",),
            18266, at="Guard Mol'dar", beyond="Knot Thimblejack"),
        Key((f"{enemy(GUARD_MOLDAR)} drops the {loot('Gordok Inner Door Key')}. If you leave the guards alive for the tribute, a Rogue can pick the lock",),
            18268, at="Guard Mol'dar", beyond="Captain Kromcrush"),
    ),
    "Scholomance": (
        Key((f"The gate of Scholomance is locked. Somebody in the group needs the {loot('Skeleton Key')} (The Key to Scholomance), or Lockpicking 280",),
            13704, beyond="The Deed to Southshore", outside=True, whole=True),
        Key((f"Kill {enemy('Rattlegore')}. Loot the {loot('Viewing Room Key')}: it opens the room for {loot(DAWNS_GAMBIT)}. {ONE}",),
            13873, at="Rattlegore", opens=("Marduk Blackpool", "Place Dawn's Gambit", "Vectus")),
    ),
    "Stratholme": (
        Key((f"The Scarlet Bastion in Stratholme is locked. Somebody in the group needs {loot('The Scarlet Key')}, from {thing(DOANS_STRONGBOX)} in the Library of the Scarlet Monastery, or a high Lockpicking skill",),
            7146, opens=("Malor's Strongbox", "Cannon Master Willey", "Archivist Galford", "Scarlet Archive", "Grand Crusader Dathrohan"), outside=True),
        Key((f"{enemy('Magistrate Barthilas')} drops the {loot('Key to the City')}. It opens the Service Entrance, a shortcut on later runs",),
            12382, at="Magistrate Barthilas"),
    ),
}

STATUES = "Click the statues around the circle in this order: south, north, southwest, southeast, northwest, northeast. Atal'alarion shows up, and so does the Idol of Hakkar"
GATE = "The gate to Ramstein and the Baron opens once Baroness Anastari, Nerub'enkan, Maleki the Pallid and the acolytes in their ziggurats are dead"

# How to get at a boss: dungeon -> stop -> (what to do, the item to use for it).
HOW = {
    "Wailing Caverns": {
        "Mutanus the Devourer": ("Once Lord Cobrahn, Lady Anacondra, Lord Pythas and Lord Serpentis are dead, talk to the Disciple of Naralex by the entrance and protect him: Mutanus comes at the end", 0),
    },
    "Blackfathom Deeps": {"Baron Aquanis": (f"Click the {thing('Fathom Stone')} under water: he shows up when you do", 0)},
    "Razorfen Downs": {"Tuten'kash": (f"Ring the {thing('gong')} until he comes", 0)},
    "Zul'Farrak": {
        "Gahz'rilla": (f"Use the {loot(MALLET_OF_ZULFARRAK)} at the {thing(GONG_OF_ZULFARRAK)} by the pool to summon {enemy(GAHZRILLA)}. {ONE}", 9240),
    },
    "The Temple of Atal'Hakkar": {
        "Atal'alarion": (STATUES, 0),
        "Idol of Hakkar": (STATUES, 0),
        "Jammal'an the Prophet": ("The way to him opens once the six trolls on the balconies are dead: Gasher, Zul'Lor, Hukku, Mijan, Zolo and Loro", 0),
    },
    "Blackrock Spire": {
        "Urok Doomhowl": (f"Put {loot(OMOKKS_HEAD)} on the {loot('Roughshod Pike')} at {thing(UROKS_TRIBUTE_PILE)}, past the spiders. He comes after waves of ogres", 0),
    },
    "Scholomance": {
        "Kirtonos the Herald": (f"Put the {loot('Blood of Innocents')}, which the quest gives you, in the {thing('brazier')} on the porch to summon him", 13523),
        "Darkmaster Gandling": ("He comes once the six bosses in the rooms around his are dead: Instructor Malicia, Doctor Theolen Krastinov, Lorekeeper Polkelt, The Ravenian, Lord Alexei Barov and Lady Illucia Barov", 0),
    },
    "Stratholme": {
        "Ramstein the Gorger": (GATE, 0),
        "Baron Rivendare": (GATE, 0),
        "Menethil's Gift": (GATE, 0),
    },
    "Dire Maul": {
        "Immol'thar": ("Kill the guardians of all five pylons first: that takes down the force field around him", 0),
        "Xorothian Dreadsteed": (f"Do the ritual where {enemy(IMMOLTHAR)} was, once he is dead, with the {loot(JEEVEES_JAR)}, the {loot('Black Lodestone')} and the {loot('Xorothian Glyphs')}. Bring Soul Shards", 0),
        "Captain Kromcrush": ("Leave him alive. He talks to you once you wear the Gordok Ogre Suit from Knot Thimblejack", 0),
        "Gordok Tribute": ("The chest appears once King Gordok is dead", 0),
        "Stomper Kreeg": ("Leave him alive. He talks to you once King Gordok is dead and you have become the new king", 0),
    },
    "The Shaper's Terrace": {
        "Nanaya": ("The last boss. First summon and kill Cinder, Vitrix, Snowtalon and Bolt: each takes 15 Power Crystals of one color, found in here and in Un'Goro Crater", 0),
    },
    "Maraudon": {"Celebras the Redeemed": (f"Kill {enemy('Celebras the Cursed')} first: he turns into Celebras the Redeemed", 0)},
}

# How to find somebody or something.
MEET = {
    "Menethil's Gift": "It is the glowing rune on the floor of Baron Rivendare's room",
    "Franclorn Forgewright": "He is a ghost: you only see him while you are dead. Die close by and talk to him before you go back to your body",
}

# What the reward of a quest opens.
OPENS = {
    7046: "The Scepter of Celebras opens a portal near the entrance on later runs, straight to the inner part of Maraudon",
    3802: "The Shadowforge Key opens shortcuts in Blackrock Depths",
    4743: "The Seal of Ascension opens the door to the upper part of Blackrock Spire",
    5505: "The Skeleton Key opens the gate of Scholomance",
    5511: "The Skeleton Key opens the gate of Scholomance",
}

# How to get from the dungeon to who takes the quest (the quest's text; public guides for the hearthstone).
WAY_OUT = {
    92753: "She waits outside, by the exit at the back of The Deadmines, past Edwin VanCleef. Walk out there: don't use your hearthstone first",
}

# What to do where the data only names an objective (the quest's text; public guides for the boss beside it).
DO = {
    92753: f"Plant the {loot('Extra-Destructive Explosives')} by the forge in the Goblin Foundry, the room of {enemy('Gilnid')}. The quest gives you the explosives",
}


@dataclass(frozen=True)
class Errand:
    """Steps outside for something a quest needs inside and doesn't give."""

    dungeon: str
    quest: int
    near: tuple[str, float, float] | None  # done when the guide comes closest to here; else right before going in
    steps: tuple[tuple[str, ...], ...]
    head: str = "step"
    accepted: bool = False  # only once the quest is accepted


ERRANDS = (
    Errand("Gnomeregan", 2930, None, (
        (
            ".goto Dun Morogh,24.30,39.80",
            f">>Outside the instance, kill {enemy('Caverndeep Pillagers')}, {enemy('Caverndeep Invaders')}, {enemy('Irradiated Invaders')} and {enemy('Addled Lepers')} until one drops a {loot('White Punch Card')} (Data Rescue)",
            ".itemcount 9280,<1", ".collect 9279,1", ".isOnQuest 2930",
        ),
        (
            ".goto Dun Morogh,21.99,32.58",
            f">>Outside the instance, use the {thing('Matrix Punchograph 3005-A')} in the Train Depot with the card: you get a {loot('Yellow Punch Card')} (Data Rescue)",
            ".collect 9280,1", ".isOnQuest 2930",
        ),
    )),
    Errand("Dire Maul", 7631, ("Burning Steppes", 12.44, 31.63), (
        (
            ".goto Burning Steppes,12.44,31.63",
            f">>Buy {loot(JEEVEES_JAR)}, {loot('Black Lodestone')} and {loot('Xorothian Glyphs')} from |cRXP_FRIENDLY_Gorzeeki Wildeyes|r, unless another Warlock in the group has them. You need them for the ritual in Dire Maul (Dreadsteed of Xoroth)",
            ".collect 18663,1", ".collect 18670,1", ".collect 18629,1", ".target Gorzeeki Wildeyes", ".isOnQuest 7631",
        ),
    ), "step << Warlock", True),
    Errand("Zul'Farrak", 2770, ("The Hinterlands", 48.64, 68.24), (
        (
            ".goto The Hinterlands,48.64,68.24",
            f">>|cRXP_WARN_Needed inside Zul'Farrak, to summon Gahz'rilla. {ONE}, and it works on every later run|r",
            f">>Kill {enemy('Qiaga the Keeper')} (elite, bring help) at the top of the Altar of Zul. Loot the {loot('Sacred Mallet')} (Gahz'rilla)",
            ".itemcount 9240,<1", ".collect 9241,1", ".mob Qiaga the Keeper",
        ),
        (
            ".goto The Hinterlands,59.68,77.83",
            f">>Use the {loot('Sacred Mallet')} at the {thing('altar')} at the very top of Jintha'Alor. It becomes the {loot(MALLET_OF_ZULFARRAK)}. The way up is full of elites, bring help (Gahz'rilla)",
            ".itemcount 9240,<1", ".collect 9240,1", ".use 9241",
        ),
    )),
    Errand("Maraudon", 7067, None, (
        (
            ".goto Desolace,28.15,62.39",
            f">>Kill {enemy('The Nameless Prophet')} in the cave before the portals of Maraudon. Loot the {loot('Amulet of Spirits')} (The Pariah's Instructions)",
            ".itemcount 17758,<1", ".collect 17757,1", ".mob The Nameless Prophet", ".isOnQuest 7067",
        ),
        *(
            (
                f".goto Desolace,{spot}",
                f">>Use the {loot('Amulet of Spirits')} on {enemy('Spirit of ' + name)}, then kill {enemy(name)}. Loot the {loot(gem)} (The Pariah's Instructions)",
                ".itemcount 17758,<1", f".collect {item},1", ".use 17757", f".mob Spirit of {name}", f".mob {name}", ".isOnQuest 7067",
            )
            for name, gem, item, spot in (
                ("Kolk", "Gem of the First Khan", 17761, "29.66,60.48"), ("Gelk", "Gem of the Second Khan", 17762, "29.43,56.93"),
                ("Magra", "Gem of the Third Khan", 17763, "35.79,60.43"),
            )
        ),
    )),
)

# Where a quest item comes from that the data has no source for.
USED = {"Charger's Redeemed Soul": 18746, "Amulet of Union": 17757}  # the button for it
FROM = {
    "Filled Egg of Hakkar": (
            f"Use the {loot('Egg of Hakkar')} in the Sanctum of the Fallen God. Kill the {enemy('Hakkari Bloodkeepers')} and put out the four Eternal Flames with their {loot('Hakkari Blood')}. "
            f"Then kill the {enemy('Avatar of Hakkar')} and use his {loot('Essence of Hakkar')} on the egg"
    ),
    "Charger's Redeemed Soul": f"Use the {loot('Divination Scryer')} in Rattlegore's room in the basement. Beat the spirits that come, then kill {enemy('Death Knight Darkreaver')} and talk to his fallen charger",
    "Amulet of Union": f"Use the {loot('Amulet of Spirits')} on {enemy('Spirit of Maraudos')} and {enemy('Spirit of Veng')} in here and kill them too. Combine the five gems with it to get the {loot('Amulet of Union')}",
}
