"""In which order a group comes past the bosses, people and things in each dungeon.

The order follows the numbers on the maps of Atlas (its WoW: Forever data), with what is found at a boss put beside it.
Atlas has no map of Blackmaw Hold and The Shaper's Terrace: theirs is the order of the ForeverDungeonJournal addon.
An entry with "/" is one stop with several names. What isn't listed, such as what many enemies drop, is done along the way.
"""

from __future__ import annotations

ORDER = {
    "Ragefire Chasm": ("Oggleflint", "Taragaman the Hungerer", "Jergosh the Invoker", "Bazzalan"),
    "The Hall of Thanes": ("Ghostly Attendant", "Faldrim Anvilmar", "Magmatus", "Durgen Dirgehammer"),
    "Wailing Caverns": (
        "Lord Cobrahn/Cobrahn Snake Form", "Lady Anacondra/Gem of Anacondra", "Kresh", "Lord Pythas", "Skum", "Lord Serpentis",
        "Verdan the Everliving", "Mutanus the Devourer",
    ),
    "Ruins of Lordaeron": ("The Baron", "Witherfang", "The Abandoned", "Bjork", "Rath'mael", "Viktor the Vile"),
    "Shadowfang Keep": (
        "Rethilgore", "Deathstalker Vincent/Deathstalker Adamant", "Jordan's Hammer", "Razorclaw the Butcher", "Baron Silverlaine", "Commander Springvale",
        "Odo the Blindwatcher", "Fenrus the Devourer", "The Book of Ur", "Wolf Master Nandos", "Archmage Arugal/Arugal", "Enchanted Silver Ingot",
    ),
    "The Stockade": ("Targorr the Dread", "Kam Deepfury", "Hamhock", "Bazil Thredd", "Dextren Ward"),
    "Blackfathom Deeps": (
        "Ghamoo-ra", "Pitted Iron Chest", "Lady Sarevess", "Argent Guard Thaelrid", "Gelihast", "Lorgus Jett", "Fathom Stone", "Baron Aquanis",
        "Old Serra'kis", "Twilight Lord Kelris", "Aku'mai",
    ),
    "Gnomeregan": (
        "Grubbis", "The Sparklematic 5200", "Kernobee/Kernobee Rescue", "Viscous Fallout", "Electrocutioner 6000", "Crowd Pummeler 9-60",
        "Matrix Punchograph 3005-D", "Dark Iron Ambassador", "Mekgineer Thermaplugg", "Thermaplugg's Safe",
    ),
    "Razorfen Kraul": (
        "Roogug", "Aggem Thorncurse", "Death Speaker Jargba", "Overlord Ramtusk", "Agathelos the Raging", "Charlga Razorflank",
        "Heralath Fallowbrook", "Willix the Importer/Help Willix the Importer escape from Razorfen Kraul",
    ),
    "The Deadmines": (
        "Rhahk'Zor", "Goblin Woodcarver", "Sneed's Shredder/Sneed", "Gilnid/Explosives placed", "Mr. Smite", "Captain Greenskin", "Edwin VanCleef",
    ),
    "Excavation Site: Wetlands": ("Saltspine", "Shadetooth", "Relic Guardian", "Highland Horror"),
    "City of Dalaran": (
        "Atrexis the Grave Knight", "Arcane Anomaly", "Arcanic Enigma", "Unstable Sentinel", "Mana Devourer", "Fel Ancient", "Shade of the Archmage",
    ),
    "Scarlet Monastery": (  # Graveyard, Library, Armory, Cathedral
        "Vorrel Sengutz", "Interrogator Vishas", "Bloodmage Thalnos",
        "Houndmaster Loksey",
        "Beginnings of the Undead Threat/Compendium of the Fallen/Rituals of Power/Mythology of the Titans/The Lost Magic of the Runemasters",
        "Arcanist Doan", "Herod", "High Inquisitor Fairbanks", "Scarlet Commander Mograine", "High Inquisitor Whitemane",
    ),
    "Razorfen Downs": (
        "Tuten'kash", "Belnistrasz/Belnistrasz's Brazier", "Mordresh Fire Eye", "Glutton", "Amnennar the Coldbringer", "Plaguemaw the Rotting",
    ),
    "The Drowned City": ("Zul'Alai", "Var'Taka", "Captain Dreadrise", "Deathless Marrow", "Min'loth the Serpent"),
    "Uldaman": (
        "Baelog", "Conspicuous Urn", "Remains of a Paladin", "Revelosh", "Ironaya/Explore the Hidden Chamber", "Obsidian Sentinel", "Ancient Stone Keeper", "Galgann Firehammer",
        "Tablet of Will/Shadowforge Cache", "Grimlok", "Archaedas", "The Discs of Norgannon/Lore Keeper of Norgannon",
    ),
    "Krol'dok Stronghold": ("Slavecrusher Grox", "Twilight Commander Zarmok", "War Handler Ashka", "Nar'gurk", "Overlord Mugg"),
    "Zul'Farrak": (
        "Antu'sul", "Theka the Martyr/Theka the Martyr Shapeshift/Tablet of Theka", "Witch Doctor Zum'rah", "Shallow Grave", "Nekrum Gutchewer",
        "Shadowpriest Sezz'ziz", "Sergeant Bly", "Hydromancer Velratha", "Gahz'rilla", "Chief Ukorz Sandscalp",
    ),
    "Maraudon": (
        "Noxxion/Noxxion's Spawn", "Razorlash", "Lord Vyletongue", "Celebras the Cursed", "Celebras the Redeemed/Incantation of Celebras",
        "Landslide", "Tinkerer Gizlock", "Rotgrip", "Princess Theradras", "Zaetar's Spirit",
    ),
    "The Temple of Atal'Hakkar": (
        "Altar of Hakkar", "Atal'alarion", "Idol of Hakkar", "Gasher/Zul'Lor/Hukku/Mijan/Zolo/Loro", "Filled Egg of Hakkar/Avatar of Hakkar",
        "Jammal'an the Prophet", "Morphaz", "Shade of Eranikus", "Essence Font",
    ),
    "Blackmaw Hold": (
        "Impaan the Imprisoner", "Bonesnout the Unbroken", "Withermaw", "Elder Shaman Bloodmane", "Blackmaw Behemoth", "Unbound Spirit",
        "Varrox Bleakhoof",
    ),
    "Alcaz Prison": ("Overseer Wrex", "The Questioner", "Tidemistress Ca'zass", "Katerina the Cleaner", "Blazeroar"),
    "Blackrock Depths": (
        "Lord Roccor", "Kharan Mighthammer", "Commander Gor'shak", "Marshal Windsor", "High Interrogator Gerstahn", "Pyromancer Loregrain",
        "Monument of Franclorn Forgewright", "Warder Stilgiss", "Heart of the Mountain", "Fineous Darkvire", "Lord Incendius", "Bael'Gar",
        "General Angerforge", "Golem Lord Argelmach", "Hurley Blackbreath/Blackbreath Crony", "Mistress Nagmara", "Ribbly Screwspigot",
        "Plugger Spazzring", "Ambassador Flamelash", "Magmus", "Emperor Dagran Thaurissan", "Princess Moira Bronzebeard",
    ),
    "Blackrock Spire": (  # the lower part, then the upper one
        "Scarshield Infiltrator", "Warosh", "Highlord Omokk", "Shadow Hunter Vosh'gajin", "Fifth Mosh'aru Tablet", "Bijou", "War Master Voone", "Sixth Mosh'aru Tablet",
        "Bijou's Belongings", "Mother Smolderweb", "Urok Doomhowl", "Quartermaster Zigris", "Halycon", "Overlord Wyrmthalak",
        "Pyroguard Emberseer", "Solakar Flamewreath", "Darkstone Tablet", "Doomrigger's Coffer", "Goraluk Anvilcrack", "Gyth",
        "Warchief Rend Blackhand", "Awbee", "Pip Quickwit", "The Beast", "General Drakkisath",
    ),
    "Stratholme": (  # the main gate, then the service entrance
        "Ezra Grimm", "Hearthsinger Forresten", "The Unforgiven", "Timmy the Cruel", "Malor's Strongbox", "Cannon Master Willey", "Archivist Galford",
        "Scarlet Archive", "Grand Crusader Dathrohan/Balnazzar", "Magistrate Barthilas", "Aurius", "Baroness Anastari", "Nerub'enkan",
        "Maleki the Pallid", "Ramstein the Gorger", "Baron Rivendare", "Menethil's Gift",
    ),
    "Scholomance": (
        "The Deed to Southshore", "Kirtonos the Herald", "Jandice Barov", "The Deed to Tarren Mill", "Rattlegore",
        "Death Knight Darkreaver", "Charger's Redeemed Soul/Darkreaver's Fallen Charger",
        "Marduk Blackpool", "Place Dawn's Gambit", "Vectus", "Ras Frostwhisper", "The Deed to Brill", "Instructor Malicia", "Doctor Theolen Krastinov",
        "Remains of Eva Sarkhoff/Remains of Lucien Sarkhoff", "Lorekeeper Polkelt", "The Ravenian", "Lord Alexei Barov", "The Deed to Caer Darrow",
        "Lady Illucia Barov", "Darkmaster Gandling",
    ),
    "Dire Maul": (  # east, west with the library, north
        "Pusillin", "Zevrim Thornhoof", "Hydrospawn", "Lethtendris", "Alzzin the Wildshaper",
        "Shen'dralar Ancient", "Tendris Warpwood", "Ancient Equine Spirit", "Illyanna Ravenoak", "Magister Kalendris", "Immol'thar",
        "Xorothian Dreadsteed", "Dreadsteed Spirit",
        "Prince Tortheldrin", "The Prince's Chest", "Lorekeeper Lydros", "Lorekeeper Javon", "Lorekeeper Kildrath", "Lorekeeper Mykos", "Treasure of the Shen'dralar",
        "Guard Mol'dar", "Guard Fengus", "Knot Thimblejack", "Guard Slip'kik", "Captain Kromcrush", "King Gordok", "Gordok Tribute", "Stomper Kreeg",
    ),
    "The Shaper's Terrace": ("Titanosaur", "Venomridge", "Thunderhoof", "Direhorn Matriarch", "Nanaya"),
}
# People who only talk to a group that has got as far as them: never put forward for what they send it back to.
IN_THEIR_TURN = {"Captain Kromcrush", "Stomper Kreeg"}
RANK = {dungeon: {name: n for n, stop in enumerate(stops) for name in stop.split("/")} for dungeon, stops in ORDER.items()}


def rank(dungeon: str, names: list[str], item: str = "") -> int | None:
    """Which stop in the dungeon this is, the first one of several, or None for what isn't in one place."""
    known = RANK.get(dungeon, {})
    if item in known:
        return known[item]
    return min(known[name] for name in names) if names and all(name in known for name in names) else None
