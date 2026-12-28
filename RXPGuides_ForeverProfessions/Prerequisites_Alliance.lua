-- Auto-generated from guides/alliance/prerequisites/*.txt by scripts/build_plugin.py
-- Do not edit directly; edit the .txt sources and re-run scripts/build_plugin.py.

if UnitFactionGroup("player") ~= "Alliance" then return end
if not RXPGuides or not RXPGuides.RegisterGuide then return end

-- Source: guides/alliance/prerequisites/09_The_Hall_of_Thanes_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 1-10
<< Alliance
#name 09 The Hall of Thanes prerequisites (A)
#displayname Before The Hall of Thanes (from level 9)

step
    .goto Dun Morogh,77.36,61.31
    >>|cRXP_WARN_The quests for The Hall of Thanes, and those before them, open between level 9 and 10. This guide picks them all up before you go in, so at level 10 one trip does the most|r
    +Start collecting the quests
step
    .goto Dun Morogh,77.36,61.31
    >>Kill |cRXP_ENEMY_Dark Iron Spy|r or |cRXP_ENEMY_Captain Beld|r until you get |cRXP_LOOT_Dark Iron Map|r, then use it to start the quest
    .mob Dark Iron Spy
    .mob Captain Beld
    .collect 274268,1,96391
    .use 274268
    .accept 96391 >>Accept Underground Map
step
    .goto Dun Morogh,64.87,58.47
    >>Talk to |cRXP_FRIENDLY_Earthseer Farsen|r
    .turnin 96391 >>Turn in Underground Map
    .accept 96393 >>Accept Old Ironforge Incursion
    .target Earthseer Farsen
step
    .goto Ironforge,33.01,48.23
    >>Talk to |cRXP_FRIENDLY_Afadra Dunwall|r
    .accept 96394 >>Accept The Restless Dead (level 10)
    .target Afadra Dunwall
step
    .goto Ironforge,32.18,44.50
    >>Talk to |cRXP_FRIENDLY_Thom Filch|r
    .accept 96403 >>Accept Important Heirlooms (level 10)
    .target Thom Filch
step
    .goto Ironforge,27.63,47.83
    >>|cRXP_WARN_You're at The Hall of Thanes. These quests should be in your log:|r
    *The Restless Dead
    *Important Heirlooms
    *Old Ironforge Incursion
    *You get these inside: An Ancient Grudge
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/10_The_Deadmines_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 1-10
<< Alliance
#name 10 The Deadmines prerequisites (A)
#displayname Before The Deadmines (from level 10)

step
    .goto Westfall,52.48,52.97
    >>|cRXP_WARN_The quests for The Deadmines, and those before them, open between level 10 and 20. This guide picks them all up before you go in, so at level 20 one trip does the most|r
    *Bring Rough Dynamite for A Dynamite Plan
    +Start collecting the quests
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .accept 92742 >>Accept Testing the Wells
    .accept 92744 >>Accept Murloc Gills
    .target Alba Fairmoon
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .accept 65 >>Accept The Defias Brotherhood (level 14)
    .target Gryan Stoutmantle
step
    .goto Redridge Mountains,21.39,45.35
    >>Talk to |cRXP_FRIENDLY_Wiley the Black|r
    .turnin 65 >>Turn in The Defias Brotherhood
    .accept 132 >>Accept The Defias Brotherhood (level 14)
    .target Wiley the Black
step
    .goto Westfall,56.62,18.69
    >>Open |cRXP_PICK_Jansen Stead Water Well|r. Loot |cRXP_LOOT_Jansen Stead Water Sample|r. You need |cRXP_LOOT_Well Water Sample Kit|r for this, which the quest gives you (Testing the Wells)
    .complete 92742,1
    .use 254545
step
    .goto Westfall,34.67,18.42
    >>Kill |cRXP_ENEMY_Murloc Netter|r, |cRXP_ENEMY_Murloc Minor Oracle|r or |cRXP_ENEMY_Murloc Warrior|r. Loot |cRXP_LOOT_Longshore Murloc Gill|r (Murloc Gills)
    .complete 92744,1
    .mob Murloc Netter
    .mob Murloc Minor Oracle
    .mob Murloc Warrior
step
    .goto Westfall,46.08,38.14
    >>Open |cRXP_PICK_Molsen Farm Water Well|r. Loot |cRXP_LOOT_Molsen Farm Water Sample|r. You need |cRXP_LOOT_Well Water Sample Kit|r for this, which the quest gives you (Testing the Wells)
    .complete 92742,2
    .use 254545
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .turnin 92742 >>Turn in Testing the Wells
    .turnin 92744 >>Turn in Murloc Gills
    .accept 92745 >>Accept The State of the Mines
    .target Alba Fairmoon
step
    .goto Westfall,30.26,47.55
    >>Kill |cRXP_ENEMY_Riverpaw Miner|r (The State of the Mines)
    .complete 92745,2
    .mob Riverpaw Miner
step
    .goto Westfall,45.32,20.46
    >>Kill |cRXP_ENEMY_Kobold Digger|r (The State of the Mines)
    .complete 92745,1
    .mob Kobold Digger
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .turnin 92745 >>Turn in The State of the Mines
    .accept 92747 >>Accept Moonbrook Espionage
    .target Alba Fairmoon
step
    .goto Westfall,43.42,68.19
    >>Open |cRXP_PICK_Suspicious Crate|r. Loot |cRXP_LOOT_Suspicious Industrial Supplies|r (Moonbrook Espionage)
    .complete 92747,1
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .turnin 92747 >>Turn in Moonbrook Espionage
    .accept 92748 >>Accept Explosive Consultation
    .target Alba Fairmoon
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .turnin 132 >>Turn in The Defias Brotherhood
    .accept 135 >>Accept The Defias Brotherhood (level 14)
    .target Gryan Stoutmantle
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r
    .turnin 92748 >>Turn in Explosive Consultation
    .accept 92749 >>Accept A Dynamite Plan
    .target Sprite Jumpsprocket
step
    .goto Stormwind City,61.88,30.56
    >>Bring |cRXP_LOOT_Rough Dynamite|r: from the auction house, a vendor or a profession (A Dynamite Plan)
    *The arrow points to your next stop
    .complete 92749,1
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r
    .turnin 92749 >>Turn in A Dynamite Plan
    .accept 92750 >>Accept Detonation at a Distance
    .target Sprite Jumpsprocket
step
    .goto Stormwind City,62.63,34.11
    >>Talk to |cRXP_FRIENDLY_Shoni the Shilent|r
    .accept 2040 >>Accept Underground Assault (level 15)
    .target Shoni the Shilent
step
    .goto Stormwind City,78.31,70.74
    >>Talk to |cRXP_FRIENDLY_Master Mathias Shaw|r
    .turnin 135 >>Turn in The Defias Brotherhood
    .accept 141 >>Accept The Defias Brotherhood (level 14)
    .target Master Mathias Shaw
step
    .goto Stormwind City,80.28,70.07
    >>Talk to |cRXP_FRIENDLY_Jasper Fel|r
    .turnin 92750 >>Turn in Detonation at a Distance
    .accept 92751 >>Accept Detonation at a Distance
    .target Jasper Fel
step
    .goto Stormwind City,70.31,40.82
    >>Talk to |cRXP_FRIENDLY_Wilder Thistlenettle|r
    .accept 167 >>Accept Oh Brother... (level 15)
    .accept 168 >>Accept Collecting Memories (level 14)
    .target Wilder Thistlenettle
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r
    .turnin 92751 >>Turn in Detonation at a Distance
    .accept 92752 >>Accept Explosive Consultation
    .target Sprite Jumpsprocket
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .accept 1650 >>Accept The Tome of Valor (level 20) << Dwarf Paladin/Human Paladin
    .target Duthorian Rall
    *Only if you have done The Tome of Valor (1649)
    .isQuestTurnedIn 1649
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .turnin 141 >>Turn in The Defias Brotherhood
    .accept 142 >>Accept The Defias Brotherhood (level 14)
    .target Gryan Stoutmantle
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .turnin 92752 >>Turn in Explosive Consultation
    .accept 92753 >>Accept Destruction in Deadmines
    .target Alba Fairmoon
step
    .goto Westfall,45.10,69.33
    >>Kill |cRXP_ENEMY_Defias Messenger|r. Loot |cRXP_LOOT_A Mysterious Message|r (The Defias Brotherhood)
    .complete 142,1
    .mob Defias Messenger
step
    .goto Westfall,51.98,49.15
    >>Explosives placed (Destruction in Deadmines)
    +Destruction in Deadmines: part 2 done
    .use 254553
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .turnin 142 >>Turn in The Defias Brotherhood
    .target Gryan Stoutmantle
step
    .goto Westfall,55.68,47.50
    >>Talk to |cRXP_FRIENDLY_The Defias Traitor|r
    .accept 155 >>Accept The Defias Brotherhood (level 14)
    .target The Defias Traitor
step
    .goto Westfall,42.55,71.53
    >>Escort The Defias Traitor to discover where VanCleef is hiding (The Defias Brotherhood)
    .complete 155,1
step << Dwarf Paladin/Human Paladin
    .goto Westfall,41.69,89.24
    >>Talk to |cRXP_FRIENDLY_Daphne Stilwell|r
    .turnin 1650 >>Turn in The Tome of Valor << Dwarf Paladin/Human Paladin
    .target Daphne Stilwell
    .isOnQuest 1650
step << Dwarf Paladin/Human Paladin
    .goto Westfall,41.69,89.24
    >>Talk to |cRXP_FRIENDLY_Daphne Stilwell|r
    .accept 1651 >>Accept The Tome of Valor (level 20) << Dwarf Paladin/Human Paladin
    .target Daphne Stilwell
    .isQuestTurnedIn 1650
step << Dwarf Paladin/Human Paladin
    .goto Westfall,42.15,88.44
    >>Protect Daphne Stilwell (The Tome of Valor)
    .complete 1651,1
    .isOnQuest 1651
step << Dwarf Paladin/Human Paladin
    .goto Westfall,41.69,89.24
    >>Talk to |cRXP_FRIENDLY_Daphne Stilwell|r
    .turnin 1651 >>Turn in The Tome of Valor << Dwarf Paladin/Human Paladin
    .target Daphne Stilwell
    .isOnQuest 1651
step << Dwarf Paladin/Human Paladin
    .goto Westfall,41.69,89.24
    >>Talk to |cRXP_FRIENDLY_Daphne Stilwell|r
    .accept 1652 >>Accept The Tome of Valor (level 20) << Dwarf Paladin/Human Paladin
    .target Daphne Stilwell
    .isQuestTurnedIn 1651
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .turnin 155 >>Turn in The Defias Brotherhood
    .accept 166 >>Accept The Defias Brotherhood (level 14)
    .target Gryan Stoutmantle
step
    .goto Westfall,56.67,47.35
    >>Talk to |cRXP_FRIENDLY_Scout Riell|r
    .accept 214 >>Accept Red Silk Bandanas (level 14)
    .target Scout Riell
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .turnin 1652 >>Turn in The Tome of Valor << Dwarf Paladin/Human Paladin
    .target Duthorian Rall
    .isOnQuest 1652
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .accept 1653 >>Accept The Test of Righteousness (level 20) << Dwarf Paladin/Human Paladin
    .target Duthorian Rall
    .isQuestTurnedIn 1652
step << Dwarf Paladin/Human Paladin
    .goto Dun Morogh,52.49,36.92
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .turnin 1653 >>Turn in The Test of Righteousness << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isOnQuest 1653
step << Dwarf Paladin/Human Paladin
    .goto Dun Morogh,52.49,36.92
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .accept 1654 >>Accept The Test of Righteousness (level 20) << Human Paladin/Dwarf Paladin
    .target Jordan Stilwell
    .isQuestTurnedIn 1653
step << Dwarf Paladin/Human Paladin
    .goto Loch Modan,35.95,44.91
    >>Get |cRXP_LOOT_Jordan's Refined Ore Shipment|r from |cRXP_FRIENDLY_Bailor Stonehand|r. You may have to buy it or do something for it (The Test of Righteousness)
    .complete 1654,2
    .target Bailor Stonehand
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Enter Shadowfang Keep with a group|r
    >>Open |cRXP_PICK_Jordan's Hammer|r. Loot |cRXP_LOOT_Jordan's Smithing Hammer|r (The Test of Righteousness)
    .complete 1654,3
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Darkshore,37.40,40.13
    >>Get |cRXP_LOOT_Purified Kor Gem|r from |cRXP_FRIENDLY_Thundris Windweaver|r. You may have to buy it or do something for it (The Test of Righteousness)
    .complete 1654,4
    .target Thundris Windweaver
    .isOnQuest 1654
step
    .goto Westfall,42.22,82.61
    >>Kill |cRXP_ENEMY_Foreman Thistlenettle|r (elite, bring help). Loot |cRXP_LOOT_Thistlenettle's Badge|r (Oh Brother...)
    >>Kill |cRXP_ENEMY_Skeletal Miner|r, |cRXP_ENEMY_Undead Dynamiter|r or |cRXP_ENEMY_Undead Excavator|r (elite, bring help). Loot |cRXP_LOOT_Miners' Union Card|r (Collecting Memories)
    *Oh Brother..., Collecting Memories: outside the instance, before you go in
    .complete 167,1
    .complete 168,1
    .mob Foreman Thistlenettle
    .mob Skeletal Miner
    .mob Undead Dynamiter
    .mob Undead Excavator
step
    .goto Westfall,42.19,76.83
    >>Kill |cRXP_ENEMY_Defias Digger|r, |cRXP_ENEMY_Defias Worker|r or |cRXP_ENEMY_Defias Watchman|r (elite, bring help). Loot |cRXP_LOOT_Red Silk Bandana|r (Red Silk Bandanas)
    *Red Silk Bandanas: outside the instance, before you go in. There is more of it inside
    .complete 214,1
    .mob Defias Digger
    .mob Defias Worker
    .mob Defias Watchman
step
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_You're at The Deadmines. These quests should be in your log:|r
    *Destruction in Deadmines
    *Underground Assault
    *The Defias Brotherhood
    *The Test of Righteousness (Human Paladin/Dwarf Paladin only)
    *Oh Brother...: done already, turn it in when you go to Wilder Thistlenettle in Stormwind City
    *Collecting Memories: done already, turn it in when you go to Wilder Thistlenettle in Stormwind City
    *Red Silk Bandanas: done already, turn it in when you go to Scout Riell in Westfall
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/13_Wailing_Caverns_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 11-20
<< Alliance
#name 13 Wailing Caverns prerequisites (A)
#displayname Before Wailing Caverns (from level 13)

step
    .goto The Barrens,63.09,37.61
    >>|cRXP_WARN_The quests for Wailing Caverns, and those before them, open between level 13 and 18. This guide picks them all up before you go in, so at level 18 one trip does the most|r
    +Start collecting the quests
step
    .goto The Barrens,63.09,37.61
    >>Talk to |cRXP_FRIENDLY_Crane Operator Bigglefuzz|r
    .accept 959 >>Accept Trouble at the Docks (level 14)
    .target Crane Operator Bigglefuzz
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .accept 865 >>Accept Raptor Horns
    .target Mebok Mizzyrix
step
    .goto The Barrens,60.25,32.21
    >>Kill |cRXP_ENEMY_Sunscale Scytheclaw|r or |cRXP_ENEMY_Ishamuhale|r. Loot |cRXP_LOOT_Intact Raptor Horn|r (Raptor Horns)
    .complete 865,1
    .mob Sunscale Scytheclaw
    .mob Ishamuhale
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .turnin 865 >>Turn in Raptor Horns
    .accept 1491 >>Accept Smart Drinks
    .target Mebok Mizzyrix
step
    .goto The Barrens,46.01,35.74
    >>Talk to |cRXP_FRIENDLY_Ebru|r
    .accept 1487 >>Accept Deviate Eradication (level 15)
    .target Ebru
step
    .goto The Barrens,45.99,35.66
    >>Talk to |cRXP_FRIENDLY_Nalpak|r
    .accept 1486 >>Accept Deviate Hides
    .target Nalpak
step
    .goto The Barrens,47.41,33.39
    >>Kill |cRXP_ENEMY_Deviate Creeper|r, |cRXP_ENEMY_Deviate Slayer|r or |cRXP_ENEMY_Deviate Lurker|r (elite, bring help). Loot |cRXP_LOOT_Deviate Hide|r (Deviate Hides)
    *Deviate Hides: outside the instance, before you go in. There is more of it inside
    .complete 1486,1
    .mob Deviate Creeper
    .mob Deviate Slayer
    .mob Deviate Lurker
step
    .goto The Barrens,48.25,32.24
    >>Kill |cRXP_ENEMY_Devouring Ectoplasm|r (elite, bring help). Loot |cRXP_LOOT_Wailing Essence|r (Smart Drinks)
    *Smart Drinks: outside the instance, before you go in. There is more of it inside
    .complete 1491,1
    .mob Devouring Ectoplasm
step
    .goto The Barrens,46.83,34.66
    >>Kill |cRXP_ENEMY_Mad Magglish|r (elite, bring help). Loot |cRXP_LOOT_99-Year-Old Port|r (Trouble at the Docks)
    *Trouble at the Docks: outside the instance, before you go in
    .complete 959,1
    .mob Mad Magglish
step
    .goto The Barrens,45.99,35.66
    >>Talk to |cRXP_FRIENDLY_Nalpak|r
    .turnin 1486 >>Turn in Deviate Hides
    .target Nalpak
step
    .goto The Barrens,46.00,36.50
    >>|cRXP_WARN_You're at Wailing Caverns. These quests should be in your log:|r
    *Deviate Eradication
    *Trouble at the Docks: done already, turn it in when you go to Crane Operator Bigglefuzz in The Barrens
    *Smart Drinks: done already, turn it in when you go to Mebok Mizzyrix in The Barrens
    *You get these inside: The Glowing Shard
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/15_Shadowfang_Keep_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 11-20
<< Alliance Rogue
#name 15 Shadowfang Keep prerequisites (A)
#displayname Before Shadowfang Keep (from level 15)

step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78261 >>Accept The Horn of Xelthos << Rogue
step << Rogue
    .goto Stonetalon Mountains,58.22,51.74
    >>Talk to |cRXP_FRIENDLY_Veenix|r or do what the quest asks there (The Horn of Xelthos)
    +The Horn of Xelthos: part 1 done
    .target Veenix
step << Rogue
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_You're at Shadowfang Keep. These quests should be in your log:|r
    *The Horn of Xelthos (Rogue only)
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/18_Blackfathom_Deeps_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 11-20
<< Alliance
#name 18 Blackfathom Deeps prerequisites (A)
#displayname Before Blackfathom Deeps (from level 18)

step
    .goto Ironforge,50.83,5.62
    >>|cRXP_WARN_The quests for Blackfathom Deeps, and those before them, open between level 18 and 20. This guide picks them all up before you go in, so at level 20 one trip does the most|r
    +Start collecting the quests
step << Warlock
    .goto The Barrens,49.31,57.21
    >>Talk to |cRXP_FRIENDLY_Doan Karhan|r
    .accept 1740 >>Accept The Orb of Soran'ruk (level 20) << Warlock
    .target Doan Karhan
step
    .goto Ironforge,50.83,5.62
    >>Talk to |cRXP_FRIENDLY_Gerrig Bonegrip|r
    .accept 971 >>Accept Knowledge in the Deeps
    .target Gerrig Bonegrip
step << Warlock
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Enter Shadowfang Keep with a group|r
    >>Kill |cRXP_ENEMY_Shadowfang Darksoul|r. Loot |cRXP_LOOT_Large Soran'ruk Fragment|r (The Orb of Soran'ruk)
    .complete 1740,2
    .mob Shadowfang Darksoul
step
    .goto Darnassus,55.24,23.99
    >>Talk to |cRXP_FRIENDLY_Argent Guard Manados|r
    .accept 1199 >>Accept Twilight Falls (level 20)
    .target Argent Guard Manados
step
    .goto Darnassus,55.36,25.03
    >>Talk to |cRXP_FRIENDLY_Dawnwatcher Shaedlass|r
    .accept 1198 >>Accept In Search of Thaelrid
    .target Dawnwatcher Shaedlass
step
    .goto Darkshore,38.33,43.04
    >>Talk to |cRXP_FRIENDLY_Gershala Nightwhisper|r
    .accept 1275 >>Accept Researching the Corruption
    .target Gershala Nightwhisper
step
    .goto Ashenvale,13.55,12.06
    >>Kill |cRXP_ENEMY_Fallenroot Satyr|r or |cRXP_ENEMY_Blackfathom Tide Priestess|r (elite, bring help). Loot |cRXP_LOOT_Corrupted Brain Stem|r (Researching the Corruption)
    *Researching the Corruption: outside the instance, before you go in. There is more of it inside
    .complete 1275,1
    .mob Fallenroot Satyr
    .mob Blackfathom Tide Priestess
step
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_You're at Blackfathom Deeps. These quests should be in your log:|r
    *Knowledge in the Deeps
    *In Search of Thaelrid
    *Twilight Falls
    *The Orb of Soran'ruk (Warlock only)
    *Researching the Corruption: done already, turn it in when you go to Gershala Nightwhisper in Darkshore
    *You get these inside: Blackfathom Villainy
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/20_Gnomeregan_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 11-20
<< Alliance
#name 20 Gnomeregan prerequisites (A)
#displayname Before Gnomeregan (from level 20)

step
    .goto Stormwind City,51.05,48.39
    >>|cRXP_WARN_The quests for Gnomeregan, and those before them, open between level 20 and 28. This guide picks them all up before you go in, so at level 28 one trip does the most|r
    +Start collecting the quests
step
    .goto Stormwind City,51.05,48.39
    >>Talk to |cRXP_FRIENDLY_Brother Sarno|r
    .accept 2923 >>Accept Tinkmaster Overspark
    .target Brother Sarno
step
    .goto Stormwind City,62.63,34.11
    >>Talk to |cRXP_FRIENDLY_Shoni the Shilent|r
    .accept 2928 >>Accept Gyrodrillmatic Excavationators
    .target Shoni the Shilent
step
    .goto Ironforge,67.92,46.10
    >>Talk to |cRXP_FRIENDLY_Klockmort Spannerspan|r
    .accept 2924 >>Accept Essential Artificials (level 24)
    .target Klockmort Spannerspan
step
    .goto Ironforge,69.83,48.10
    >>Talk to |cRXP_FRIENDLY_Master Mechanic Castpipe|r
    .accept 2930 >>Accept Data Rescue (level 25)
    .target Master Mechanic Castpipe
step
    .goto Ironforge,68.75,48.97
    >>Talk to |cRXP_FRIENDLY_High Tinker Mekkatorque|r
    .accept 2929 >>Accept The Grand Betrayal (level 25)
    .target High Tinker Mekkatorque
step
    .goto Ironforge,69.55,50.33
    >>Talk to |cRXP_FRIENDLY_Tinkmaster Overspark|r
    .turnin 2923 >>Turn in Tinkmaster Overspark
    .accept 2922 >>Accept Save Techbot's Brain!
    .target Tinkmaster Overspark
step
    .goto Ironforge,69.18,50.55
    >>Talk to |cRXP_FRIENDLY_Gnoarn|r
    .accept 2927 >>Accept The Day After
    .target Gnoarn
step
    .goto Dun Morogh,45.89,49.39
    >>Talk to |cRXP_FRIENDLY_Ozzie Togglevolt|r
    .turnin 2927 >>Turn in The Day After
    .accept 2926 >>Accept Gnogaine
    .target Ozzie Togglevolt
step
    .goto Dun Morogh,19.78,31.93
    >>Kill |cRXP_ENEMY_Techbot|r. Loot |cRXP_LOOT_Techbot's Memory Core|r (Save Techbot's Brain!)
    *Save Techbot's Brain!: outside the instance, before you go in
    .complete 2922,1
    .mob Techbot
step
    .goto Dun Morogh,20.90,36.02
    >>Use |cRXP_LOOT_Empty Leaden Collection Phial|r on |cRXP_ENEMY_Irradiated Invader|r (elite, bring help) to get |cRXP_LOOT_Full Leaden Collection Phial|r (Gnogaine)
    *Gnogaine: outside the instance, before you go in. There is more of it inside
    .complete 2926,1
    .use 9283
    .target Irradiated Invader
step
    .goto Dun Morogh,45.89,49.39
    >>Talk to |cRXP_FRIENDLY_Ozzie Togglevolt|r
    .turnin 2926 >>Turn in Gnogaine
    .accept 2962 >>Accept The Only Cure is More Green Glow
    .target Ozzie Togglevolt
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_You're at Gnomeregan. These quests should be in your log:|r
    *Essential Artificials
    *Gyrodrillmatic Excavationators
    *Data Rescue
    *The Only Cure is More Green Glow
    *The Grand Betrayal
    *Save Techbot's Brain!: done already, turn it in when you go to Tinkmaster Overspark in Ironforge
    *You get these inside: A Fine Mess, The Sparklematic 5200!, Grime-Encrusted Ring, Return of the Ring
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/20_Razorfen_Kraul_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 11-20
<< Alliance
#name 20 Razorfen Kraul prerequisites (A)
#displayname Before Razorfen Kraul (from level 20)

step
    .goto The Barrens,62.37,37.62
    >>|cRXP_WARN_The quests for Razorfen Kraul, and those before them, open between level 20 and 30. This guide picks them all up before you go in, so at level 30 one trip does the most|r
    +Start collecting the quests
step << Warrior
    .goto Redridge Mountains,21.49,44.72
    >>Talk to |cRXP_FRIENDLY_Yorus Barleybrew|r
    .accept 1699 >>Accept The Rethban Gauntlet << Warrior
    .target Yorus Barleybrew
step << Warrior
    .goto Redridge Mountains,14.05,24.71
    >>Enter the Rethban Caverns (The Rethban Gauntlet)
    .complete 1699,1
step << Warrior
    .goto Redridge Mountains,21.49,44.72
    >>Talk to |cRXP_FRIENDLY_Yorus Barleybrew|r
    .turnin 1699 >>Turn in The Rethban Gauntlet << Warrior
    .accept 1702 >>Accept The Shieldsmith << Warrior
    .target Yorus Barleybrew
step << Warrior
    .goto Stormwind City,64.62,37.23
    >>Talk to |cRXP_FRIENDLY_Furen Longbeard|r
    .turnin 1702 >>Turn in The Shieldsmith << Warrior
    .accept 1701 >>Accept Fire Hardened Mail << Warrior
    .target Furen Longbeard
step << Shaman
    .goto Ironforge,47.10,13.79
    >>Talk to |cRXP_FRIENDLY_Eldrun Stormbreaker|r
    .accept 94789 >>Accept Call of Air (level 30) << Shaman
    .target Eldrun Stormbreaker
step << Warrior
    .goto Wetlands,49.26,60.37
    >>Kill |cRXP_ENEMY_Leech Stalker|r or |cRXP_ENEMY_Cave Stalker|r. Loot |cRXP_LOOT_Scorched Spider Fang|r (Fire Hardened Mail)
    .complete 1701,1
    .mob Leech Stalker
    .mob Cave Stalker
step << Shaman
    .goto Arathi Highlands,59.84,27.57
    >>Talk to |cRXP_FRIENDLY_Veyric Thunderhame|r
    .turnin 94789 >>Turn in Call of Air << Shaman
    .accept 96264 >>Accept Elemental Aid (level 30) << Shaman
    .target Veyric Thunderhame
step << Warrior
    .goto Stonetalon Mountains,32.84,72.68
    >>Kill |cRXP_ENEMY_Fledgling Chimaera|r. Loot |cRXP_LOOT_Charred Horn|r (Fire Hardened Mail)
    >>Kill |cRXP_ENEMY_Chimaera Matriarch|r. Loot |cRXP_LOOT_Galvanized Horn|r (Fire Hardened Mail)
    .complete 1701,2
    .complete 1701,3
    .mob Fledgling Chimaera
    .mob Chimaera Matriarch
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .accept 1221 >>Accept Blueleaf Tubers
    .target Mebok Mizzyrix
step
    .goto The Barrens,62.33,37.62
    >>Open |cRXP_PICK_Snufflenose Owner's Manual|r. Loot |cRXP_LOOT_Snufflenose Owner's Manual|r (Blueleaf Tubers)
    >>Open |cRXP_PICK_Crate with Holes|r. Loot |cRXP_LOOT_Crate With Holes|r (Blueleaf Tubers)
    .complete 1221,3
    .complete 1221,2
step
    .goto Thousand Needles,31.30,28.10
    >>Open |cRXP_PICK_Henrig Lonebrow's Journal|r until you get |cRXP_LOOT_Henrig Lonebrow's Journal|r, then use it to start the quest
    .collect 5791,1,1100
    .use 5791
    .accept 1100 >>Accept Lonebrow's Journal (level 29)
step
    .goto Feralas,89.64,46.57
    >>Talk to |cRXP_FRIENDLY_Falfindel Waywarder|r
    .turnin 1100 >>Turn in Lonebrow's Journal
    .accept 1101 >>Accept The Crone of the Kraul (level 29)
    .target Falfindel Waywarder
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_You're at Razorfen Kraul. These quests should be in your log:|r
    *Blueleaf Tubers
    *The Crone of the Kraul
    *Fire Hardened Mail (Warrior only)
    *Elemental Aid (Shaman only)
    *You get these inside: Mortality Wanes, Willix the Importer
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/21_The_Stockade_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 21-30
<< Alliance
#name 21 The Stockade prerequisites (A)
#displayname Before The Stockade (from level 21)

step
    .goto Wetlands,49.67,18.23
    >>|cRXP_WARN_The quests for The Stockade, and those before them, open between level 21 and 22. This guide picks them all up before you go in, so at level 22 one trip does the most|r
    +Start collecting the quests
step
    .goto Wetlands,49.67,18.23
    >>Talk to |cRXP_FRIENDLY_Motley Garmason|r
    .accept 303 >>Accept The Dark Iron War (level 22)
    .target Motley Garmason
step
    .goto Wetlands,48.01,16.61
    >>Kill |cRXP_ENEMY_Dark Iron Dwarf|r (elite, bring help) (The Dark Iron War)
    >>Kill |cRXP_ENEMY_Dark Iron Saboteur|r (elite, bring help) (The Dark Iron War)
    >>Kill |cRXP_ENEMY_Dark Iron Tunneler|r (elite, bring help) (The Dark Iron War)
    >>Kill |cRXP_ENEMY_Dark Iron Demolitionist|r (elite, bring help) (The Dark Iron War)
    .complete 303,1
    .complete 303,3
    .complete 303,2
    .complete 303,4
    .mob Dark Iron Dwarf
    .mob Dark Iron Saboteur
    .mob Dark Iron Tunneler
    .mob Dark Iron Demolitionist
step
    .goto Wetlands,49.67,18.23
    >>Talk to |cRXP_FRIENDLY_Motley Garmason|r
    .turnin 303 >>Turn in The Dark Iron War
    .accept 378 >>Accept The Fury Runs Deep (level 22)
    .target Motley Garmason
step
    .goto Redridge Mountains,21.17,46.58
    >>Talk to |cRXP_FRIENDLY_Guard Berton|r
    .accept 386 >>Accept What Comes Around... (level 22)
    .target Guard Berton
step
    .goto Duskwood,71.92,47.79
    >>Talk to |cRXP_FRIENDLY_Councilman Millstipe|r
    .accept 377 >>Accept Crime and Punishment (level 22)
    .target Councilman Millstipe
step
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_Enter The Deadmines with a group|r
    >>Kill |cRXP_ENEMY_Edwin VanCleef|r (elite, bring help) until you get |cRXP_LOOT_An Unsent Letter|r, then use it to start the quest
    .mob Edwin VanCleef
    .collect 2874,1,373
    .use 2874
    .accept 373 >>Accept The Unsent Letter
step
    .goto Stormwind City,76.42,63.67
    >>Talk to |cRXP_FRIENDLY_Nikova Raskol|r
    .accept 388 >>Accept The Color of Blood (level 22)
    .target Nikova Raskol
step
    .goto Stormwind City,57.74,47.86
    >>Talk to |cRXP_FRIENDLY_Baros Alexston|r
    .turnin 373 >>Turn in The Unsent Letter
    .accept 389 >>Accept Bazil Thredd
    .target Baros Alexston
step
    .goto Stormwind City,51.49,69.38
    >>Talk to |cRXP_FRIENDLY_Warden Thelwater|r
    .turnin 389 >>Turn in Bazil Thredd
    .accept 387 >>Accept Quell the Uprising (level 22)
    .accept 391 >>Accept The Stockade Riots
    .target Warden Thelwater
step
    .goto Stormwind City,52.41,70.01
    >>|cRXP_WARN_You're at The Stockade. These quests should be in your log:|r
    *What Comes Around...
    *Crime and Punishment
    *Quell the Uprising
    *The Color of Blood
    *The Fury Runs Deep
    *The Stockade Riots
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/24_Excavation_Site_Wetlands_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 21-30
<< Alliance
#name 24 Excavation Site: Wetlands prerequisites (A)
#displayname Before Excavation Site: Wetlands (from level 24)

step
    .goto Redridge Mountains,25.79,46.44
    >>Talk to |cRXP_FRIENDLY_Dorin Songblade|r
    .accept 95772 >>Accept Songblade Search
    .target Dorin Songblade
step
    .goto Wetlands,8.55,55.74
    >>Talk to |cRXP_FRIENDLY_James Halloran|r
    .accept 484 >>Accept Young Crocolisk Skins
    .target James Halloran
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r
    .accept 276 >>Accept Tramping Paws
    .target Rethiel the Greenwarden
step
    .goto Wetlands,62.55,69.85
    >>Kill |cRXP_ENEMY_Mosshide Gnoll|r (Tramping Paws)
    .complete 276,1
    .mob Mosshide Gnoll
step
    .goto Wetlands,63.79,63.21
    >>Kill |cRXP_ENEMY_Mosshide Mongrel|r (Tramping Paws)
    .complete 276,2
    .mob Mosshide Mongrel
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r
    .turnin 276 >>Turn in Tramping Paws
    .accept 277 >>Accept Fire Taboo
    .target Rethiel the Greenwarden
step
    .goto Wetlands,43.06,32.88
    >>Kill |cRXP_ENEMY_Mosshide Fenrunner|r, |cRXP_ENEMY_Mosshide Trapper|r or |cRXP_ENEMY_Mosshide Brute|r. Loot |cRXP_LOOT_Crude Flint|r (Fire Taboo)
    .complete 277,1
    .mob Mosshide Fenrunner
    .mob Mosshide Trapper
    .mob Mosshide Brute
step
    .goto Wetlands,52.20,36.23
    >>Kill |cRXP_ENEMY_Young Wetlands Crocolisk|r. Loot |cRXP_LOOT_Young Crocolisk Skin|r (Young Crocolisk Skins)
    .complete 484,1
    .mob Young Wetlands Crocolisk
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r
    .turnin 277 >>Turn in Fire Taboo
    .accept 275 >>Accept Blisters on the Land
    .target Rethiel the Greenwarden
step
    .goto Wetlands,37.41,33.39
    >>Kill |cRXP_ENEMY_Fen Creeper|r (Blisters on the Land)
    .complete 275,1
    .mob Fen Creeper
step
    .goto Wetlands,8.55,55.74
    >>Talk to |cRXP_FRIENDLY_James Halloran|r
    .turnin 484 >>Turn in Young Crocolisk Skins
    .accept 98815 >>Accept Highland Hides
    .target James Halloran
step
    .goto Wetlands,11.88,58.82
    >>Talk to |cRXP_FRIENDLY_Caitlin Grassman|r
    .accept 95647 >>Accept Lost in the Thicket Things
    .target Caitlin Grassman
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r
    .turnin 275 >>Turn in Blisters on the Land
    .accept 95646 >>Accept Horrors in the Highland
    .target Rethiel the Greenwarden
step
    .goto Wetlands,49.20,60.54
    >>Kill |cRXP_ENEMY_Highland Horror|r (elite, bring help). Loot |cRXP_LOOT_Horrible Rootcore|r (Horrors in the Highland)
    *Horrors in the Highland: outside the instance, before you go in. There is more of it inside
    .complete 95646,1
    .mob Highland Horror
step
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_You're at Excavation Site: Wetlands. These quests should be in your log:|r
    *Highland Hides
    *Lost in the Thicket Things
    *Songblade Search
    *Horrors in the Highland: done already, turn it in when you go to Rethiel the Greenwarden in Wetlands
    *You get these inside: Fallen in the Fen, Heartwoven, Lost Relic Carry
    *These open after a visit: Prehistoric Prism
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/25_City_of_Dalaran_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 21-30
<< Alliance
#name 25 City of Dalaran prerequisites (A)
#displayname Before City of Dalaran (from level 25)

step
    .goto Stormwind City,48.71,87.62
    >>|cRXP_WARN_The quests for City of Dalaran, and those before them, open between level 25 and 52. This guide picks them all up before you go in, so at level 52 one trip does the most|r
    +Start collecting the quests
step
    .goto Stormwind City,48.71,87.62
    >>Talk to |cRXP_FRIENDLY_High Sorcerer Andromath|r
    .accept 92489 >>Accept Power Overwhelming
    .target High Sorcerer Andromath
step
    .goto Stormwind City,31.50,62.61
    >>Talk to |cRXP_FRIENDLY_Shylamiir|r
    .accept 92456 >>Accept A Green Sample
    .target Shylamiir
step
    .goto Hillsbrad Foothills,48.33,60.03
    >>Talk to |cRXP_FRIENDLY_Emissary Jacques|r
    .accept 92432 >>Accept An Alarming Request (level 30)
    .target Emissary Jacques
step
    .goto Alterac Mountains,14.15,60.05
    >>Talk to |cRXP_FRIENDLY_Archmage Celindra|r
    .accept 96603 >>Accept Unstable Magic (level 48)
    .target Archmage Celindra
step
    .goto Silverpine Forest,68.62,45.13
    >>Talk to |cRXP_FRIENDLY_Image of Archmage Modera|r
    .turnin 92432 >>Turn in An Alarming Request
    .accept 92457 >>Accept Starving Arcane
    .accept 92458 >>Accept Heart of Disruption
    .target Image of Archmage Modera
step
    .goto Alterac Mountains,8.46,59.21
    >>|cRXP_WARN_You're at City of Dalaran. These quests should be in your log:|r
    *A Green Sample
    *Starving Arcane
    *Heart of Disruption
    *Power Overwhelming
    *Unstable Magic
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/27_Scarlet_Monastery_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 21-30
<< Alliance
#name 27 Scarlet Monastery prerequisites (A)
#displayname Before Scarlet Monastery (from level 27)

step
    .goto Desolace,66.52,7.91
    >>|cRXP_WARN_The quests for Scarlet Monastery, and those before them, open between level 27 and 34. This guide picks them all up before you go in, so at level 34 one trip does the most|r
    +Start collecting the quests
step
    .goto Desolace,66.52,7.91
    >>Talk to |cRXP_FRIENDLY_Brother Anton|r
    .accept 261 >>Accept Down the Scarlet Path (level 34)
    .target Brother Anton
step
    .goto Desolace,63.86,88.83
    >>Kill |cRXP_ENEMY_Undead Ravager|r (Down the Scarlet Path)
    .complete 261,1
    .mob Undead Ravager
step
    .goto Desolace,66.52,7.91
    >>Talk to |cRXP_FRIENDLY_Brother Anton|r
    .turnin 261 >>Turn in Down the Scarlet Path
    .accept 1052 >>Accept Down the Scarlet Path (level 34)
    .target Brother Anton
step
    .goto Ironforge,74.97,12.48
    >>Talk to |cRXP_FRIENDLY_Librarian Mae Paledust|r
    .accept 1050 >>Accept Mythology of the Titans (level 28)
    .target Librarian Mae Paledust
step << Mage
    .goto Ironforge,27.25,8.30
    >>Talk to |cRXP_FRIENDLY_Bink|r
    .accept 1947 >>Accept Journey to the Marsh (level 30) << Mage
    .target Bink
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78261 >>Accept The Horn of Xelthos << Rogue
step << Rogue
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Enter Shadowfang Keep with a group|r
    >>Open |cRXP_PICK_Ornamented Chest|r. Loot |cRXP_LOOT_Horn of Xelthos|r (The Horn of Xelthos)
    +The Horn of Xelthos: part 2 done
step << Rogue
    .goto Stonetalon Mountains,58.22,51.74
    >>Talk to |cRXP_FRIENDLY_Veenix|r or do what the quest asks there (The Horn of Xelthos)
    .complete 78261,1
    .complete 78261,2
    .target Veenix
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin 1947 >>Turn in Journey to the Marsh << Mage
    .accept 1949 >>Accept Hidden Secrets (level 30) << Mage
    .target Tabetha
step << Mage
    .goto Thousand Needles,78.29,75.70
    >>Talk to |cRXP_FRIENDLY_Magus Tirth|r
    .turnin 1949 >>Turn in Hidden Secrets << Mage
    .accept 1950 >>Accept Get the Scoop (level 30) << Mage
    .target Magus Tirth
step << Mage
    .goto Thousand Needles,79.61,75.63
    >>Talk to |cRXP_FRIENDLY_"Plucky" Johnson|r or do what the quest asks there (Get the Scoop)
    .complete 1950,1
    .target "Plucky" Johnson
step << Mage
    .goto Thousand Needles,78.29,75.70
    >>Talk to |cRXP_FRIENDLY_Magus Tirth|r
    .turnin 1950 >>Turn in Get the Scoop << Mage
    .accept 1951 >>Accept Rituals of Power (level 30) << Mage
    .target Magus Tirth
step
    .goto Hillsbrad Foothills,51.47,58.35
    >>Talk to |cRXP_FRIENDLY_Raleigh the Devout|r
    .turnin 1052 >>Turn in Down the Scarlet Path
    .accept 1053 >>Accept In the Name of the Light (level 34)
    .target Raleigh the Devout
step
    .goto Alterac Mountains,9.51,62.25
    >>Talk to |cRXP_FRIENDLY_Magus Olvek|r
    .accept 96800 >>Accept Past Due (level 30)
    .target Magus Olvek
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .turnin 78261 >>Turn in The Horn of Xelthos << Rogue
    .accept 78307 >>Accept The Horn of Xelthos << Rogue
    .turnin 78307 >>Turn in The Horn of Xelthos << Rogue
    .accept 78676 >>Accept The Eye of Bhossca << Rogue
step
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_You're at Scarlet Monastery. These quests should be in your log:|r
    *Mythology of the Titans
    *Past Due
    *In the Name of the Light
    *The Eye of Bhossca (Rogue only)
    *Rituals of Power (Mage only)
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/28_Razorfen_Downs_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 21-30
<< Alliance
#name 28 Razorfen Downs prerequisites (A)
#displayname Before Razorfen Downs (from level 28)

step
    .goto Stormwind City,50.31,45.47
    >>|cRXP_WARN_The quests for Razorfen Downs, and those before them, open between level 28 and 39. This guide picks them all up before you go in, so at level 39 one trip does the most|r
    +Start collecting the quests
step
    .goto Stormwind City,50.31,45.47
    >>Talk to |cRXP_FRIENDLY_Archbishop Benedictus|r
    .accept 3636 >>Accept Bring the Light (level 39)
    .target Archbishop Benedictus
step
    .goto Alterac Mountains,15.30,73.93
    >>Talk to |cRXP_FRIENDLY_Archmage Lan'dalock|r
    .accept 96773 >>Accept The Coldbringer's Eye (level 34)
    .target Archmage Lan'dalock
step
    .goto The Barrens,49.01,94.94
    >>Talk to |cRXP_FRIENDLY_Myriam Moonsinger|r
    .accept 6626 >>Accept A Host of Evil
    .target Myriam Moonsinger
step
    .goto The Barrens,47.05,91.74
    >>Kill |cRXP_ENEMY_Razorfen Thornweaver|r (elite, bring help) (A Host of Evil)
    *A Host of Evil: outside the instance, before you go in
    .complete 6626,2
    .mob Razorfen Thornweaver
step
    .goto The Barrens,47.30,89.89
    >>Kill |cRXP_ENEMY_Razorfen Battleguard|r (elite, bring help) (A Host of Evil)
    >>Kill |cRXP_ENEMY_Death's Head Cultist|r (A Host of Evil)
    *A Host of Evil: outside the instance, before you go in
    .complete 6626,1
    .complete 6626,3
    .mob Razorfen Battleguard
    .mob Death's Head Cultist
step
    .goto The Barrens,49.01,94.94
    >>Talk to |cRXP_FRIENDLY_Myriam Moonsinger|r
    .turnin 6626 >>Turn in A Host of Evil
    .target Myriam Moonsinger
step
    .goto The Barrens,49.00,93.90
    >>|cRXP_WARN_You're at Razorfen Downs. These quests should be in your log:|r
    *The Coldbringer's Eye
    *Bring the Light
    *You get these inside: Scourge of the Downs, Extinguishing the Idol
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/30_Uldaman_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 21-30
<< Alliance
#name 30 Uldaman prerequisites (A)
#displayname Before Uldaman (from level 30)

step
    .goto Badlands,53.03,33.94
    >>|cRXP_WARN_The quests for Uldaman, and those before them, open between level 30 and 40. This guide picks them all up before you go in, so at level 40 one trip does the most|r
    *Bring Silver Bar for Lore for a Price
    +Start collecting the quests
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .accept 1954 >>Accept The Infernal Orb (level 35) << Mage
    .target Tabetha
step << Mage
    .goto Desolace,80.47,77.84
    >>Kill |cRXP_ENEMY_Burning Blade Summoner|r. Loot |cRXP_LOOT_Infernal Orb|r (The Infernal Orb)
    .complete 1954,1
    .mob Burning Blade Summoner
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin 1954 >>Turn in The Infernal Orb << Mage
    .accept 1955 >>Accept The Exorcism (level 35) << Mage
    .target Tabetha
step << Mage
    .goto Dustwallow Marsh,45.79,56.97
    >>Kill |cRXP_ENEMY_Demon of the Orb|r (elite, bring help) (The Exorcism)
    >>Kill the Demon of the Orb (The Exorcism)
    .complete 1955,1
    .complete 1955,2
    .mob Demon of the Orb
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin 1955 >>Turn in The Exorcism << Mage
    .accept 1956 >>Accept Power in Uldaman (level 35) << Mage
    .target Tabetha
step
    .goto Badlands,53.03,33.94
    >>Click |cRXP_PICK_Crumpled Map|r
    .accept 720 >>Accept A Sign of Hope (level 35)
step
    .goto Badlands,53.42,43.39
    >>Talk to |cRXP_FRIENDLY_Prospector Ryedol|r
    .turnin 720 >>Turn in A Sign of Hope
    .accept 721 >>Accept A Sign of Hope (level 35)
    .target Prospector Ryedol
step
    .goto Badlands,47.40,10.80
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help) until you get |cRXP_LOOT_Shattered Necklace|r, then use it to start the quest
    .mob Shadowforge Digger
    .mob Shadowforge Surveyor
    .mob Shadowforge Ruffian
    .collect 7666,1,2198
    .use 7666
    .accept 2198 >>Accept The Shattered Necklace (level 37)
step
    .goto Badlands,37.90,10.59
    >>Talk to |cRXP_FRIENDLY_Hammertoe Grez|r
    .turnin 721 >>Turn in A Sign of Hope
    .accept 722 >>Accept Amulet of Secrets (level 35)
    .target Hammertoe Grez
step
    .goto Badlands,38.99,19.73
    >>Kill |cRXP_ENEMY_Magregan Deepshadow|r (elite, bring help). Loot |cRXP_LOOT_Hammertoe's Amulet|r (Amulet of Secrets)
    *Amulet of Secrets: outside the instance, before you go in
    .complete 722,1
    .mob Magregan Deepshadow
step
    .goto Badlands,37.90,10.59
    >>Talk to |cRXP_FRIENDLY_Hammertoe Grez|r
    .turnin 722 >>Turn in Amulet of Secrets
    .accept 723 >>Accept Prospect of Faith (level 35)
    .target Hammertoe Grez
step
    .goto Badlands,53.42,43.39
    >>Talk to |cRXP_FRIENDLY_Prospector Ryedol|r
    .turnin 723 >>Turn in Prospect of Faith
    .accept 724 >>Accept Prospect of Faith (level 35)
    .target Prospector Ryedol
step
    .goto Loch Modan,65.93,65.62
    >>Talk to |cRXP_FRIENDLY_Prospector Ironband|r
    .accept 738 >>Accept Find Agmond
    .target Prospector Ironband
step
    .goto Loch Modan,37.07,49.38
    >>Talk to |cRXP_FRIENDLY_Ghak Healtouch|r
    .accept 2500 >>Accept Badlands Reagent Run (level 36)
    .target Ghak Healtouch
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r
    .turnin 724 >>Turn in Prospect of Faith
    .accept 725 >>Accept Passing Word of a Threat (level 35)
    .target Historian Karnik
step
    .goto Ironforge,77.34,9.71
    >>Talk to |cRXP_FRIENDLY_Advisor Belgrum|r
    .turnin 725 >>Turn in Passing Word of a Threat
    .accept 726 >>Accept Passing Word of a Threat (level 35)
    .target Advisor Belgrum
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r
    .turnin 726 >>Turn in Passing Word of a Threat
    .accept 762 >>Accept An Ambassador of Evil (level 35)
    .target Historian Karnik
step
    .goto Ironforge,74.64,11.74
    >>Talk to |cRXP_FRIENDLY_Prospector Stormpike|r
    .accept 2398 >>Accept The Lost Dwarves (level 35)
    .target Prospector Stormpike
step
    .goto Ironforge,74.19,9.39
    >>Talk to |cRXP_FRIENDLY_Krom Stoutarm|r
    .accept 1360 >>Accept Reclaimed Treasures (level 33)
    .target Krom Stoutarm
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin 2198 >>Turn in The Shattered Necklace
    .accept 2199 >>Accept Lore for a Price (level 37)
    .target Talvash del Kissel
step
    .goto Ironforge,36.38,3.61
    >>Bring |cRXP_LOOT_Silver Bar|r: from the auction house, a vendor or a profession (Lore for a Price)
    *The arrow points to your next stop
    .complete 2199,1
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin 2199 >>Turn in Lore for a Price
    .accept 2200 >>Accept Back to Uldaman (level 37)
    .target Talvash del Kissel
step
    .goto Badlands,56.66,60.97
    >>Kill |cRXP_ENEMY_Feral Crag Coyote|r. Loot |cRXP_LOOT_Crag Coyote Fang|r (Badlands Reagent Run)
    .complete 2500,2
    .mob Feral Crag Coyote
step
    .goto Badlands,50.28,59.96
    >>Kill |cRXP_ENEMY_Buzzard|r. Loot |cRXP_LOOT_Buzzard Gizzard|r (Badlands Reagent Run)
    .complete 2500,1
    .mob Buzzard
step
    .goto Badlands,50.89,62.40
    >>Click |cRXP_PICK_Battered Dwarven Skeleton|r
    .turnin 738 >>Turn in Find Agmond
    .accept 739 >>Accept Murdaloc
step
    .goto Badlands,49.63,66.31
    >>Kill |cRXP_ENEMY_Murdaloc|r (Murdaloc)
    >>Kill |cRXP_ENEMY_Stonevault Bonesnapper|r (Murdaloc)
    .complete 739,1
    .complete 739,2
    .mob Murdaloc
    .mob Stonevault Bonesnapper
step
    .goto Badlands,51.22,76.78
    >>Talk to |cRXP_FRIENDLY_Theldurin the Lost|r
    .accept 709 >>Accept Solution to Doom
    .target Theldurin the Lost
step
    .goto Badlands,42.92,82.01
    >>Kill |cRXP_ENEMY_Rock Elemental|r. Loot |cRXP_LOOT_Rock Elemental Shard|r (Badlands Reagent Run)
    .complete 2500,3
    .mob Rock Elemental
step
    .goto Badlands,42.39,52.93
    >>Talk to |cRXP_FRIENDLY_Rigglefuzz|r
    .accept 2418 >>Accept Power Stones
    .target Rigglefuzz
step
    .goto Badlands,42.10,28.88
    >>Kill |cRXP_ENEMY_Ambassador Infernus|r (elite, bring help). Loot |cRXP_LOOT_Ambassador Infernus' Bracer|r (An Ambassador of Evil)
    .complete 762,1
    .mob Ambassador Infernus
step
    .goto Loch Modan,65.93,65.62
    >>Talk to |cRXP_FRIENDLY_Prospector Ironband|r
    .turnin 739 >>Turn in Murdaloc
    .accept 704 >>Accept Agmond's Fate
    .target Prospector Ironband
step
    .goto Loch Modan,37.07,49.38
    >>Talk to |cRXP_FRIENDLY_Ghak Healtouch|r
    .turnin 2500 >>Turn in Badlands Reagent Run
    .accept 17 >>Accept Uldaman Reagent Run (level 38)
    .target Ghak Healtouch
step
    .goto Ironforge,77.34,9.71
    >>Talk to |cRXP_FRIENDLY_Advisor Belgrum|r
    .turnin 762 >>Turn in An Ambassador of Evil
    .accept 1139 >>Accept The Lost Tablets of Will (level 35)
    .target Advisor Belgrum
step
    .goto Badlands,37.57,15.26
    >>Open |cRXP_PICK_Magenta Cap Clusters|r. Loot |cRXP_LOOT_Magenta Fungus Cap|r (Uldaman Reagent Run)
    >>Open |cRXP_PICK_Carved Stone Urn|r. Loot |cRXP_LOOT_Carved Stone Urn|r (Agmond's Fate)
    *Agmond's Fate: outside the instance, before you go in
    *Uldaman Reagent Run: outside the instance, before you go in. There is more of it inside
    .complete 17,1
    .complete 704,1
step
    .goto Badlands,35.56,23.51
    >>Open |cRXP_PICK_Krom Stoutarm's Chest|r. Loot |cRXP_LOOT_Krom Stoutarm's Treasure|r (Reclaimed Treasures)
    *Reclaimed Treasures: outside the instance, before you go in
    .complete 1360,1
step
    .goto Badlands,39.34,18.82
    >>Open |cRXP_PICK_Ancient Chest|r. Loot |cRXP_LOOT_Tablet of Ryun'eh|r (Solution to Doom)
    *Solution to Doom: outside the instance, before you go in
    .complete 709,1
step
    .goto Badlands,47.40,10.80
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help). Loot |cRXP_LOOT_Dentrium Power Stone|r (Power Stones)
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help). Loot |cRXP_LOOT_An'Alleum Power Stone|r (Power Stones)
    *Power Stones: outside the instance, before you go in. There is more of it inside
    .complete 2418,1
    .complete 2418,2
    .mob Shadowforge Digger
    .mob Shadowforge Surveyor
    .mob Shadowforge Ruffian
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_You're at Uldaman. These quests should be in your log:|r
    *The Lost Dwarves
    *Back to Uldaman
    *The Lost Tablets of Will
    *Power in Uldaman (Mage only)
    *Uldaman Reagent Run: done already, turn it in when you go to Ghak Healtouch in Loch Modan
    *Agmond's Fate: done already, turn it in when you go to Prospector Ironband in Loch Modan
    *Solution to Doom: done already, turn it in when you go to Theldurin the Lost in Badlands
    *Reclaimed Treasures: done already, turn it in when you go to Krom Stoutarm in Ironforge
    *Power Stones: done already, turn it in when you go to Rigglefuzz in Badlands
    *You get these inside: The Hidden Chamber, Find the Gems, Restoring the Necklace, The Platinum Discs
    *These open after a visit: Restoring the Necklace (next part)
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/32_The_Drowned_City_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 31-40
<< Alliance
#name 32 The Drowned City prerequisites (A)
#displayname Before The Drowned City (from level 32)

step
    .goto Stranglethorn Vale,26.95,77.21
    >>|cRXP_WARN_The quests for The Drowned City, and those before them, open between level 32 and 34. This guide picks them all up before you go in, so at level 34 one trip does the most|r
    *Bring Jungle Remedy for Bad Medicine
    +Start collecting the quests
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .accept 95789 >>Accept Shady Saltseers (level 34)
    .accept 95791 >>Accept The Saltseer Captain (level 34)
    .target Krazek
step
    .goto Stranglethorn Vale,38.02,3.33
    >>Talk to |cRXP_FRIENDLY_Sergeant Yohwa|r
    .accept 203 >>Accept The Second Rebellion
    .accept 204 >>Accept Bad Medicine
    .target Sergeant Yohwa
step
    .goto Stranglethorn Vale,44.10,9.54
    >>Bring |cRXP_LOOT_Jungle Remedy|r: from the auction house, a vendor or a profession (Bad Medicine)
    *The arrow points to your next stop
    .complete 204,1
step
    .goto Stranglethorn Vale,44.10,9.54
    >>Open |cRXP_PICK_Kurzen Supplies|r. Loot |cRXP_LOOT_Venom Fern Extract|r (Bad Medicine)
    >>Kill |cRXP_ENEMY_Kurzen Jungle Fighter|r (The Second Rebellion)
    .complete 204,2
    .complete 203,1
    .mob Kurzen Jungle Fighter
step
    .goto Stranglethorn Vale,38.02,3.33
    >>Talk to |cRXP_FRIENDLY_Sergeant Yohwa|r
    .turnin 203 >>Turn in The Second Rebellion
    .turnin 204 >>Turn in Bad Medicine
    .target Sergeant Yohwa
step
    .goto Stranglethorn Vale,37.83,3.56
    >>Talk to |cRXP_FRIENDLY_Brother Nimetz|r
    .accept 207 >>Accept Kurzen's Mystery
    .target Brother Nimetz
step
    .goto Stranglethorn Vale,29.48,19.14
    >>Open |cRXP_PICK_Moon Over the Vale|r. Loot |cRXP_LOOT_The First Troll Legend|r (Kurzen's Mystery)
    .complete 207,1
step
    .goto Stranglethorn Vale,24.82,23.03
    >>Open |cRXP_PICK_Gri'lek the Wanderer|r. Loot |cRXP_LOOT_The Second Troll Legend|r (Kurzen's Mystery)
    .complete 207,2
step
    .goto Stranglethorn Vale,22.95,12.02
    >>Open |cRXP_PICK_Fall of Gurubashi|r. Loot |cRXP_LOOT_The Third Troll Legend|r (Kurzen's Mystery)
    .complete 207,3
step
    .goto Stranglethorn Vale,24.70,8.93
    >>Open |cRXP_PICK_The Emperor's Tomb|r. Loot |cRXP_LOOT_The Fourth Troll Legend|r (Kurzen's Mystery)
    .complete 207,4
step
    .goto Stranglethorn Vale,37.83,3.56
    >>Talk to |cRXP_FRIENDLY_Brother Nimetz|r
    .turnin 207 >>Turn in Kurzen's Mystery
    .accept 205 >>Accept Troll Witchery
    .target Brother Nimetz
step
    .goto Stranglethorn Vale,46.48,39.09
    >>Kill |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Skullsplitter Fetish|r (Troll Witchery)
    .complete 205,1
    .mob Skullsplitter Mystic
step
    .goto Stranglethorn Vale,37.83,3.56
    >>Talk to |cRXP_FRIENDLY_Brother Nimetz|r
    .turnin 205 >>Turn in Troll Witchery
    .accept 95786 >>Accept An Acquaintance in Southshore
    .target Brother Nimetz
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r
    .turnin 95786 >>Turn in An Acquaintance in Southshore
    .accept 95787 >>Accept Take Two With Water
    .accept 95788 >>Accept Magics of the Drowned City
    .target Loremaster Dibbs
step
    .goto Alterac Mountains,15.37,74.09
    >>Talk to |cRXP_FRIENDLY_Archmage Timear|r
    .accept 97130 >>Accept Ancient Gurubashi Secrets (level 34)
    .target Archmage Timear
step
    .goto Stranglethorn Vale,21.24,27.81
    >>|cRXP_WARN_You're at The Drowned City. These quests should be in your log:|r
    *Take Two With Water
    *Magics of the Drowned City
    *Shady Saltseers
    *The Saltseer Captain
    *Ancient Gurubashi Secrets
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/37_Kroldok_Stronghold_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 31-40
<< Alliance
#name 37 Krol'dok Stronghold prerequisites (A)
#displayname Before Krol'dok Stronghold (from level 37)

step
    .goto Alterac Mountains,17.80,65.95
    >>|cRXP_WARN_The quests for Krol'dok Stronghold, and those before them, open between level 37 and 40. This guide picks them all up before you go in, so at level 40 one trip does the most|r
    +Start collecting the quests
step
    .goto Alterac Mountains,17.80,65.95
    >>Talk to |cRXP_FRIENDLY_Ranath Nightstride|r
    .accept 96771 >>Accept Vengeance of the Highborne
    .target Ranath Nightstride
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r
    .accept 94879 >>Accept Scraps of Knowledge
    .accept 94881 >>Accept Curious Trinkets
    .target Ashe Amberhall
step
    .goto 2548,46.12,49.44
    >>Kill |cRXP_ENEMY_Twilight Neophyte|r or |cRXP_ENEMY_Twilight Shadowmancer|r. Loot |cRXP_LOOT_Twilight Charm|r (Curious Trinkets)
    >>Open |cRXP_PICK_Twilight Page|r. Loot |cRXP_LOOT_Twilight Page|r (Scraps of Knowledge)
    .complete 94881,1
    .complete 94879,1
    .mob Twilight Neophyte
    .mob Twilight Shadowmancer
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r
    .turnin 94879 >>Turn in Scraps of Knowledge
    .turnin 94881 >>Turn in Curious Trinkets
    .accept 94907 >>Accept A Small Favor
    .target Ashe Amberhall
step
    .goto 2548,66.67,81.01
    >>Talk to |cRXP_FRIENDLY_Demar Brant|r
    .accept 94886 >>Accept The Western Front (level 38)
    .target Demar Brant
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .turnin 94886 >>Turn in The Western Front
    .accept 94888 >>Accept No Soldier Left Behind (level 38)
    .accept 94889 >>Accept Carving a Path (level 38)
    .target Sergeant Riftan
step
    .goto 2548,28.58,44.24
    >>Kill |cRXP_ENEMY_Twilight Champion|r (Carving a Path)
    >>Kill |cRXP_ENEMY_Twilight Corrupter|r (Carving a Path)
    >>Go to |cRXP_PICK_Twilight Enforcer|r and do what the quest asks (No Soldier Left Behind)
    >>Kill |cRXP_ENEMY_Twilight Fanatic|r (Carving a Path)
    .complete 94889,3
    .complete 94889,2
    .complete 94888,1
    .complete 94889,1
    .mob Twilight Champion
    .mob Twilight Corrupter
    .mob Twilight Fanatic
    .target Twilight Enforcer
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .turnin 94888 >>Turn in No Soldier Left Behind
    .turnin 94889 >>Turn in Carving a Path
    .accept 94890 >>Accept Bring Me His Head (level 38)
    .target Sergeant Riftan
step
    .goto 2548,26.61,47.77
    >>Go to |cRXP_PICK_Twilight Thrall|r and do what the quest asks (A Small Favor)
    .complete 94907,1
    .use 268646
    .target Twilight Thrall
step
    .goto 2548,25.95,44.24
    >>Kill |cRXP_ENEMY_Overlord Kilgar|r (elite, bring help). Loot |cRXP_LOOT_Kilgar's Head|r (Bring Me His Head)
    .complete 94890,1
    .mob Overlord Kilgar
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .turnin 94890 >>Turn in Bring Me His Head
    .accept 94983 >>Accept Twilight Mementos (level 38)
    .target Sergeant Riftan
step
    .goto 2548,66.67,81.01
    >>Talk to |cRXP_FRIENDLY_Demar Brant|r
    .accept 94982 >>Accept Eye of Mugg (level 40)
    .target Demar Brant
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r
    .turnin 94907 >>Turn in A Small Favor
    .accept 94984 >>Accept Tome of Twilight (level 39)
    .target Ashe Amberhall
step
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_You're at Krol'dok Stronghold. These quests should be in your log:|r
    *Twilight Mementos
    *Tome of Twilight
    *Eye of Mugg
    *Vengeance of the Highborne
    *You get these inside: Krol'dok Moulding
    *These open after a visit: Key Ingredients, Lingering Essence, Curios of Curiosity
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/39_Maraudon_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 31-40
<< Alliance
#name 39 Maraudon prerequisites (A)
#displayname Before Maraudon (from level 39)

step
    .goto 2652,43.68,34.74
    >>|cRXP_WARN_The quests for Maraudon, and those before them, open between level 39 and 45. This guide picks them all up before you go in, so at level 45 one trip does the most|r
    +Start collecting the quests
step
    .goto 2652,43.68,34.74
    >>Click |cRXP_PICK_Shen'dralar Pylon|r
    .accept 92914 >>Accept Strange Pylons
step
    .goto 2652,43.68,34.74
    >>Go to |cRXP_PICK_Shen'dralar Pylon|r and do what the quest asks (Strange Pylons)
    +Strange Pylons: part 1 done
step
    .goto 2652,73.62,23.07
    >>Go to |cRXP_PICK_Shen'dralar Pylon|r and do what the quest asks (Strange Pylons)
    +Strange Pylons: part 2 done
step
    .goto 2652,47.38,77.31
    >>Temple pylon found (Strange Pylons)
    .complete 92914,1
    .complete 92914,2
    .complete 92914,3
step
    .goto 2652,35.17,46.61
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r
    .turnin 92914 >>Turn in Strange Pylons
    .accept 96010 >>Accept Fragments of the Pylons
    .target Mordent Evenshade
step
    .goto Dustwallow Marsh,66.42,49.26
    >>Talk to |cRXP_FRIENDLY_Archmage Tervosh|r
    .accept 7070 >>Accept Shadowshard Fragments
    .target Archmage Tervosh
step
    .goto Desolace,68.07,79.04
    >>Open |cRXP_PICK_Pylon Shard|r. Loot |cRXP_LOOT_Pylon Fragment|r (Fragments of the Pylons)
    .complete 96010,1
step
    .goto Desolace,50.42,86.65
    >>Talk to |cRXP_FRIENDLY_Centaur Pariah|r
    .accept 7067 >>Accept The Pariah's Instructions
    .target Centaur Pariah
step
    .goto Desolace,36.38,85.69
    >>Open |cRXP_PICK_Pylon Shard|r. Loot |cRXP_LOOT_Pylon Shard|r (Fragments of the Pylons)
    .complete 96010,2
step << Paladin
    .goto Felwood,44.66,51.95
    >>Talk to |cRXP_FRIENDLY_Gregory|r
    .accept 81790 >>Accept Materials of Significance (level 45) << Paladin
    .target Gregory
step << Paladin
    .goto Felwood,43.69,39.06
    >>Kill |cRXP_ENEMY_Infernal Sentry|r or |cRXP_ENEMY_Infernal Bodyguard|r (elite, bring help). Loot |cRXP_LOOT_Fiery Infernal Core|r (Materials of Significance)
    .complete 81790,1
    .mob Infernal Sentry
    .mob Infernal Bodyguard
step
    .goto 2652,35.17,46.61
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r
    .turnin 96010 >>Turn in Fragments of the Pylons
    .accept 96018 >>Accept Powering the Pylons
    .target Mordent Evenshade
step
    .goto 2652,46.03,78.06
    >>Open |cRXP_PICK_Mana Sieve|r. Loot |cRXP_LOOT_Mana Sieve|r (Powering the Pylons)
    +Powering the Pylons: part 1 done
step
    .goto 2652,73.62,23.07
    >>Go to |cRXP_PICK_Shen'dralar Pylon|r and do what the quest asks (Powering the Pylons)
    +Powering the Pylons: part 3 done
    .use 271882
step
    .goto 2652,43.68,34.74
    >>Go to |cRXP_PICK_Shen'dralar Pylon|r and do what the quest asks (Powering the Pylons)
    .complete 96018,1
    .complete 96018,2
    .complete 96018,3
    .use 271882
step
    .goto 2652,35.17,46.61
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r
    .turnin 96018 >>Turn in Powering the Pylons
    .accept 93016 >>Accept A Brief History Lesson
    .target Mordent Evenshade
step
    .goto 2652,35.17,46.61
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r again (A Brief History Lesson)
    .complete 93016,1
    .target Mordent Evenshade
step
    .goto 2652,35.17,46.61
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r
    .turnin 93016 >>Turn in A Brief History Lesson
    .accept 93394 >>Accept Meeting the Magister
    .target Mordent Evenshade
step
    .goto 2652,47.37,76.46
    >>Talk to |cRXP_FRIENDLY_Magister Kirandis|r
    .turnin 93394 >>Turn in Meeting the Magister
    .target Magister Kirandis
step
    .goto 2652,53.32,76.02
    >>Talk to |cRXP_FRIENDLY_Mithera|r
    .accept 93341 >>Accept Forlorn Gardens
    .target Mithera
step
    .goto 2652,70.30,79.71
    >>Pedestal examined (Forlorn Gardens)
    .complete 93341,1
step
    .goto 2652,53.32,76.02
    >>Talk to |cRXP_FRIENDLY_Mithera|r
    .turnin 93341 >>Turn in Forlorn Gardens
    .accept 93594 >>Accept Word of the Woods
    .target Mithera
step
    .goto 2652,69.66,71.78
    >>Talk to |cRXP_FRIENDLY_Woodwyrd|r
    .turnin 93594 >>Turn in Word of the Woods
    .accept 93404 >>Accept Rot and Regret
    .target Woodwyrd
step
    .goto 2652,69.66,71.78
    >>Talk to |cRXP_FRIENDLY_Woodwyrd|r again (Rot and Regret)
    +Rot and Regret: part 2 done
    .target Woodwyrd
step << Paladin
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Depths with a group|r
    >>Get |cRXP_LOOT_Triple-Brewed Molten Lager|r from |cRXP_FRIENDLY_Plugger Spazzring|r. You may have to buy it or do something for it (Materials of Significance)
    .complete 81790,3
    .target Plugger Spazzring
step
    .goto Desolace,68.50,8.88
    >>Talk to |cRXP_FRIENDLY_Talendria|r
    .accept 7041 >>Accept Vyletongue Corruption (level 41)
    .target Talendria
step
    .goto Desolace,63.83,10.67
    >>Talk to |cRXP_FRIENDLY_Keeper Marandis|r
    .accept 7065 >>Accept Corruption of Earth and Seed (level 45)
    .target Keeper Marandis
step
    .goto Desolace,62.20,39.63
    >>Talk to |cRXP_FRIENDLY_Willow|r
    .accept 7028 >>Accept Twisted Evils (level 41)
    .target Willow
step
    .goto Desolace,31.90,63.80
    >>Talk to |cRXP_FRIENDLY_Cavindra|r
    .accept 7044 >>Accept Legends of Maraudon (level 41)
    .target Cavindra
step
    .goto Desolace,33.22,65.67
    >>Open |cRXP_PICK_Maraudon Orange Crystal Pool|r. Loot |cRXP_LOOT_Filled Cerulean Vial|r. You need |cRXP_LOOT_Coated Cerulean Vial|r for this, which the quest gives you (Vyletongue Corruption)
    +Vyletongue Corruption: part 2 done
    *Vyletongue Corruption: outside the instance, before you go in
    .use 17693
step
    .goto Desolace,28.13,55.59
    >>Kill |cRXP_ENEMY_Shadowshard Smasher|r or |cRXP_ENEMY_Shadowshard Rumbler|r (elite, bring help). Loot |cRXP_LOOT_Shadowshard Fragment|r (Shadowshard Fragments)
    *Shadowshard Fragments: outside the instance, before you go in
    .complete 7070,1
    .mob Shadowshard Smasher
    .mob Shadowshard Rumbler
step
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_You're at Maraudon. These quests should be in your log:|r
    *Twisted Evils
    *Vyletongue Corruption
    *The Pariah's Instructions
    *Legends of Maraudon
    *Rot and Regret
    *Corruption of Earth and Seed
    *Materials of Significance (Paladin only)
    *Shadowshard Fragments: done already, turn it in when you go to Archmage Tervosh in Dustwallow Marsh
    *You get these inside: The Scepter of Celebras, Seed of Life
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/39_ZulFarrak_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 31-40
<< Alliance
#name 39 Zul'Farrak prerequisites (A)
#displayname Before Zul'Farrak (from level 39)

step
    .goto The Hinterlands,9.75,44.47
    >>|cRXP_WARN_The quests for Zul'Farrak, and those before them, open between level 39 and 45. This guide picks them all up before you go in, so at level 45 one trip does the most|r
    +Start collecting the quests
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .accept 2988 >>Accept Witherbark Cages (level 40)
    .target Gryphon Master Talonaxe
step
    .goto The Hinterlands,23.13,58.82
    >>Go to |cRXP_PICK_Second Witherbark Cage|r and do what the quest asks (Witherbark Cages)
    >>Go to |cRXP_PICK_First Witherbark Cage|r and do what the quest asks (Witherbark Cages)
    .complete 2988,2
    .complete 2988,1
step
    .goto The Hinterlands,31.99,57.31
    >>Go to |cRXP_PICK_Third Witherbark Cage|r and do what the quest asks (Witherbark Cages)
    .complete 2988,3
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .turnin 2988 >>Turn in Witherbark Cages
    .accept 2989 >>Accept The Altar of Zul (level 40)
    .target Gryphon Master Talonaxe
step
    .goto The Hinterlands,48.98,68.66
    >>Search the Altar of Zul (The Altar of Zul)
    .complete 2989,1
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .turnin 2989 >>Turn in The Altar of Zul
    .accept 2990 >>Accept Thadius Grimshade (level 40)
    .target Gryphon Master Talonaxe
step << Rogue
    .goto Alterac Mountains,84.45,80.32
    >>Talk to |cRXP_FRIENDLY_Fahrad|r
    .accept 80526 >>Accept Fool Me Twice (level 45) << Rogue
    .turnin 80526 >>Turn in Fool Me Twice << Rogue
    .accept 80411 >>Accept The Talisman of Kazdor (level 45) << Rogue
    .target Fahrad
step
    .goto Alterac Mountains,15.30,73.93
    >>Talk to |cRXP_FRIENDLY_Archmage Lan'dalock|r
    .accept 96770 >>Accept The Witch Doctor's Head
    .target Archmage Lan'dalock
step
    .goto Ironforge,27.25,8.30
    >>Talk to |cRXP_FRIENDLY_Bink|r
    .accept 2861 >>Accept Tabetha's Task (level 40)
    .target Bink
step << Mage
    .goto Stormwind City,48.94,86.54
    >>Talk to |cRXP_FRIENDLY_Garion Wendell|r
    .accept 82084 >>Accept A Lesson in Literacy (level 42) << Mage
    .target Garion Wendell
step
    .goto Blasted Lands,66.90,19.47
    >>Talk to |cRXP_FRIENDLY_Thadius Grimshade|r
    .turnin 2990 >>Turn in Thadius Grimshade
    .accept 2991 >>Accept Nekrum's Medallion (level 40)
    .target Thadius Grimshade
step << Mage
    .goto The Hinterlands,53.60,49.20
    >>Kill |cRXP_ENEMY_Savage Owlbeast|r or |cRXP_ENEMY_Primitive Owlbeast|r. Loot |cRXP_LOOT_Pristine Owlbeast Quill|r (A Lesson in Literacy)
    .complete 82084,1
    .mob Savage Owlbeast
    .mob Primitive Owlbeast
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .accept 3520 >>Accept Screecher Spirits (level 40)
    .target Yeh'kinya
step << Mage
    .goto Feralas,75.90,61.59
    >>Kill |cRXP_ENEMY_Zukk'ash Worker|r, |cRXP_ENEMY_Zukk'ash Tunneler|r or |cRXP_ENEMY_Zukk'ash Wasp|r. Loot |cRXP_LOOT_Zukk'ash Resin|r (A Lesson in Literacy)
    .complete 82084,2
    .mob Zukk'ash Worker
    .mob Zukk'ash Tunneler
    .mob Zukk'ash Wasp
step
    .goto Feralas,58.19,57.76
    >>Go to |cRXP_PICK_Screecher Spirit|r and do what the quest asks (Screecher Spirits)
    .complete 3520,1
    .use 10699
    .target Screecher Spirit
step
    .goto Dustwallow Marsh,46.06,57.09
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin 2861 >>Turn in Tabetha's Task
    .accept 2846 >>Accept Tiara of the Deep (level 40)
    .target Tabetha
step
    .goto Thousand Needles,78.14,77.12
    >>Talk to |cRXP_FRIENDLY_Wizzle Brassbolts|r
    .accept 2770 >>Accept Gahz'rilla (level 40)
    .target Wizzle Brassbolts
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3520 >>Turn in Screecher Spirits
    .accept 3527 >>Accept The Prophecy of Mosh'aru (level 40)
    .target Yeh'kinya
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .accept 2768 >>Accept Divino-matic Rod (level 40)
    .target Chief Engineer Bilgewhizzle
step
    .goto Tanaris,51.41,28.75
    >>Talk to |cRXP_FRIENDLY_Trenton Lighthammer|r
    .accept 3042 >>Accept Troll Temper (level 40)
    .target Trenton Lighthammer
step
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r
    .accept 2865 >>Accept Scarab Shells (level 40)
    .target Tran'rek
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_You're at Zul'Farrak. These quests should be in your log:|r
    *Scarab Shells
    *Troll Temper
    *Tiara of the Deep
    *The Witch Doctor's Head
    *Divino-matic Rod
    *Nekrum's Medallion
    *The Prophecy of Mosh'aru
    *Gahz'rilla
    *A Lesson in Literacy (Mage only)
    *The Talisman of Kazdor (Rogue only)
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/42_The_Temple_of_AtalHakkar_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 41-50
<< Alliance
#name 42 The Temple of Atal'Hakkar prerequisites (A)
#displayname Before The Temple of Atal'Hakkar (from level 42)

step
    .goto Stormwind City,69.45,40.40
    >>|cRXP_WARN_The quests for The Temple of Atal'Hakkar, and those before them, open between level 42 and 50. This guide picks them all up before you go in, so at level 50 one trip does the most|r
    +Start collecting the quests
step
    .goto Stormwind City,69.45,40.40
    >>Talk to |cRXP_FRIENDLY_Brohann Caskbelly|r
    .accept 1448 >>Accept In Search of The Temple
    .target Brohann Caskbelly
step
    .goto Swamp of Sorrows,66.60,48.10
    >>Search for the Temple of Atal'Hakkar (In Search of The Temple)
    .complete 1448,1
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .accept 8423 >>Accept Warrior Kinship (level 50) << Warrior
    .target Fallen Hero of the Horde
step
    .goto Stormwind City,69.45,40.40
    >>Talk to |cRXP_FRIENDLY_Brohann Caskbelly|r
    .turnin 1448 >>Turn in In Search of The Temple
    .accept 1449 >>Accept To The Hinterlands
    .target Brohann Caskbelly
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r
    .accept 8414 >>Accept Dispelling Evil (level 50) << Dwarf Paladin/Human Paladin
    .target Commander Ashlam Valorfist
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,44.60,68.54
    >>Kill |cRXP_ENEMY_Searing Ghoul|r, |cRXP_ENEMY_Skeletal Acolyte|r or |cRXP_ENEMY_Skeletal Executioner|r. Loot |cRXP_LOOT_Minion's Scourgestone|r (Dispelling Evil)
    .complete 8414,1
    .mob Searing Ghoul
    .mob Skeletal Acolyte
    .mob Skeletal Executioner
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,52.05,83.27
    >>Talk to |cRXP_FRIENDLY_High Priest Thel'danis|r
    .turnin 8414 >>Turn in Dispelling Evil << Dwarf Paladin/Human Paladin
    .accept 8416 >>Accept Inert Scourgestones (level 50) << Dwarf Paladin/Human Paladin
    .target High Priest Thel'danis
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r
    .turnin 8416 >>Turn in Inert Scourgestones << Dwarf Paladin/Human Paladin
    .accept 8418 >>Accept Forging the Mightstone (level 50) << Human Paladin/Dwarf Paladin
    .target Commander Ashlam Valorfist
step << Rogue
    .goto Alterac Mountains,86.02,78.88
    >>Talk to |cRXP_FRIENDLY_Lord Jorach Ravenholdt|r
    .accept 8234 >>Accept Sealed Azure Bag (level 50) << Rogue
    .target Lord Jorach Ravenholdt
step
    .goto The Hinterlands,11.81,46.76
    >>Talk to |cRXP_FRIENDLY_Falstad Wildhammer|r
    .turnin 1449 >>Turn in To The Hinterlands
    .accept 1450 >>Accept Gryphon Master Talonaxe
    .target Falstad Wildhammer
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .turnin 1450 >>Turn in Gryphon Master Talonaxe
    .accept 1451 >>Accept Rhapsody Shindigger
    .target Gryphon Master Talonaxe
step
    .goto The Hinterlands,26.94,48.59
    >>Talk to |cRXP_FRIENDLY_Rhapsody Shindigger|r
    .turnin 1451 >>Turn in Rhapsody Shindigger
    .accept 1452 >>Accept Rhapsody's Kalimdor Kocktail
    .target Rhapsody Shindigger
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .accept 3520 >>Accept Screecher Spirits
    .target Yeh'kinya
step
    .goto Un'Goro Crater,42.94,9.64
    >>Talk to |cRXP_FRIENDLY_Muigin|r
    .accept 4141 >>Accept Muigin and Larion (level 47)
    .target Muigin
step
    .goto Un'Goro Crater,65.54,27.82
    >>Kill |cRXP_ENEMY_Bloodpetal Lasher|r or |cRXP_ENEMY_Bloodpetal Thresher|r. Loot |cRXP_LOOT_Bloodpetal|r (Muigin and Larion)
    .complete 4141,1
    .mob Bloodpetal Lasher
    .mob Bloodpetal Thresher
step
    .goto Un'Goro Crater,42.94,9.64
    >>Talk to |cRXP_FRIENDLY_Muigin|r
    .turnin 4141 >>Turn in Muigin and Larion
    .accept 4142 >>Accept A Visit to Gregan (level 47)
    .target Muigin
step
    .goto Feralas,31.83,45.61
    >>Talk to |cRXP_FRIENDLY_Angelas Moonbreeze|r
    .accept 3445 >>Accept The Sunken Temple (level 46)
    .target Angelas Moonbreeze
step
    .goto Feralas,43.97,36.36
    >>Go to |cRXP_PICK_Screecher Spirit|r and do what the quest asks (Screecher Spirits)
    .complete 3520,1
    .use 10699
    .target Screecher Spirit
step
    .goto Feralas,45.12,25.57
    >>Talk to |cRXP_FRIENDLY_Gregan Brewspewer|r
    .turnin 4142 >>Turn in A Visit to Gregan
    .accept 4143 >>Accept Haze of Evil (level 47)
    .target Gregan Brewspewer
step
    .goto Feralas,49.49,31.33
    >>Kill |cRXP_ENEMY_Ironfur Patriarch|r. Loot |cRXP_LOOT_Ironfur Liver|r (Rhapsody's Kalimdor Kocktail)
    >>Kill |cRXP_ENEMY_Groddoc Thunderer|r. Loot |cRXP_LOOT_Groddoc Liver|r (Rhapsody's Kalimdor Kocktail)
    .complete 1452,2
    .complete 1452,3
    .mob Ironfur Patriarch
    .mob Groddoc Thunderer
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3520 >>Turn in Screecher Spirits
    .accept 3527 >>Accept The Prophecy of Mosh'aru
    .target Yeh'kinya
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin 3445 >>Turn in The Sunken Temple
    .accept 3444 >>Accept The Stone Circle (level 46)
    .target Marvon Rivetseeker
step
    .goto Tanaris,44.38,40.05
    >>Kill |cRXP_ENEMY_Fire Roc|r. Loot |cRXP_LOOT_Roc Gizzard|r (Rhapsody's Kalimdor Kocktail)
    .complete 1452,1
    .mob Fire Roc
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .accept 9052 >>Accept Bloodpetal Poison (level 50) << Druid
    .target Torwa Pathfinder
step << Druid
    .goto Un'Goro Crater,48.33,81.52
    >>Kill |cRXP_ENEMY_Gorishi Wasp|r or |cRXP_ENEMY_Gorishi Stinger|r. Loot |cRXP_LOOT_Gorishi Sting|r (Bloodpetal Poison)
    .complete 9052,1
    .mob Gorishi Wasp
    .mob Gorishi Stinger
step << Druid
    .goto Un'Goro Crater,44.59,73.76
    >>Open |cRXP_PICK_Bloodpetal Sprout|r. Loot |cRXP_LOOT_Bloodcap|r (Bloodpetal Poison)
    .complete 9052,2
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 9052 >>Turn in Bloodpetal Poison << Druid
    .accept 9051 >>Accept Toxic Test (level 50) << Druid
    .target Torwa Pathfinder
step << Druid
    .goto Un'Goro Crater,57.29,61.75
    >>Go to |cRXP_PICK_Ironhide Devilsaur|r and do what the quest asks (Toxic Test)
    .complete 9051,1
    .use 22432
    .target Ironhide Devilsaur
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 9051 >>Turn in Toxic Test << Druid
    .accept 9053 >>Accept A Better Ingredient (level 50) << Druid
    .target Torwa Pathfinder
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Enter Zul'Farrak with a group|r
    >>Kill |cRXP_ENEMY_Theka the Martyr|r or |cRXP_ENEMY_Theka the Martyr Shapeshift|r. Loot |cRXP_LOOT_First Mosh'aru Tablet|r (The Prophecy of Mosh'aru)
    >>Kill |cRXP_ENEMY_Hydromancer Velratha|r. Loot |cRXP_LOOT_Second Mosh'aru Tablet|r (The Prophecy of Mosh'aru)
    .complete 3527,1
    .complete 3527,2
    .mob Theka the Martyr
    .mob Theka the Martyr Shapeshift
    .mob Hydromancer Velratha
step
    .goto The Barrens,62.50,38.54
    >>Open |cRXP_PICK_Marvon's Chest|r. Loot |cRXP_LOOT_Stone Circle|r (The Stone Circle)
    .complete 3444,1
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3527 >>Turn in The Prophecy of Mosh'aru
    .accept 4787 >>Accept The Ancient Egg
    .target Yeh'kinya
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin 3444 >>Turn in The Stone Circle
    .accept 3446 >>Accept Into the Depths (level 46)
    .accept 3447 >>Accept Secret of the Circle (level 46)
    .target Marvon Rivetseeker
step
    .goto The Hinterlands,26.94,48.59
    >>Talk to |cRXP_FRIENDLY_Rhapsody Shindigger|r
    .turnin 1452 >>Turn in Rhapsody's Kalimdor Kocktail
    .accept 1469 >>Accept Rhapsody's Tale
    .target Rhapsody Shindigger
step
    .goto The Hinterlands,33.75,75.21
    >>Talk to |cRXP_FRIENDLY_Atal'ai Exile|r
    .accept 1446 >>Accept Jammal'an the Prophet
    .target Atal'ai Exile
step
    .goto The Hinterlands,57.58,86.79
    >>Open |cRXP_PICK_Ancient Egg|r. Loot |cRXP_LOOT_Ancient Egg|r (The Ancient Egg)
    .complete 4787,1
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 4787 >>Turn in The Ancient Egg
    .accept 3528 >>Accept The God Hakkar
    .target Yeh'kinya
step << Hunter
    .goto Darnassus,42.21,7.27
    >>Talk to |cRXP_FRIENDLY_Dorion|r
    .accept 8151 >>Accept The Hunter's Charm (level 50) << Hunter
    .target Dorion
step << Mage
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .accept 8251 >>Accept Magic Dust (level 50) << Mage
    .target Archmage Xylem
step << Hunter/Priest
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .turnin 8151 >>Turn in The Hunter's Charm << Hunter
    .accept 8153 >>Accept Courser Antlers (level 50) << Hunter
    .accept 8255 >>Accept Of Coursers We Know (level 50) << Priest
    .target Ogtinc
step << Rogue
    .goto Azshara,47.37,29.62
    >>Kill |cRXP_ENEMY_Blackmaw Shaman|r or |cRXP_ENEMY_Timbermaw Shaman|r. Loot |cRXP_LOOT_Sealed Azure Bag|r (Sealed Azure Bag)
    .complete 8234,1
    .mob Blackmaw Shaman
    .mob Timbermaw Shaman
step << Mage
    .goto Azshara,58.02,28.18
    >>Kill |cRXP_ENEMY_Blood Elf Reclaimer|r or |cRXP_ENEMY_Blood Elf Surveyor|r. Loot |cRXP_LOOT_Glittering Dust|r (Magic Dust)
    .complete 8251,1
    .mob Blood Elf Reclaimer
    .mob Blood Elf Surveyor
step << Hunter
    .goto Azshara,48.04,82.53
    >>Kill |cRXP_ENEMY_Mosshoof Courser|r. Loot |cRXP_LOOT_Perfect Courser Antler|r (Courser Antlers)
    .complete 8153,1
    .mob Mosshoof Courser
step << Priest
    .goto Azshara,48.04,82.53
    >>Kill |cRXP_ENEMY_Mosshoof Courser|r. Loot |cRXP_LOOT_Healthy Courser Gland|r (Of Coursers We Know)
    .complete 8255,1
    .mob Mosshoof Courser
step << Hunter/Priest
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .turnin 8153 >>Turn in Courser Antlers << Hunter
    .turnin 8255 >>Turn in Of Coursers We Know << Priest
    .accept 8231 >>Accept Wavethrashing (level 50) << Hunter
    .accept 8256 >>Accept The Ichor of Undeath (level 50) << Priest
    .target Ogtinc
step << Mage/Rogue
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .turnin 8234 >>Turn in Sealed Azure Bag << Rogue
    .turnin 8251 >>Turn in Magic Dust << Mage
    .accept 8235 >>Accept Encoded Fragments (level 50) << Rogue
    .accept 8252 >>Accept The Siren's Coral (level 50) << Mage
    .target Archmage Xylem
step << Priest
    .goto Azshara,16.57,69.40
    >>Kill |cRXP_ENEMY_Highborne Apparition|r or |cRXP_ENEMY_Highborne Lichling|r. Loot |cRXP_LOOT_Ichor of Undeath|r (The Ichor of Undeath)
    .complete 8256,1
    .mob Highborne Apparition
    .mob Highborne Lichling
step << Hunter
    .goto Azshara,85.54,11.69
    >>Kill |cRXP_ENEMY_Young Wavethrasher|r. Loot |cRXP_LOOT_Wavethrasher Scales|r (Wavethrashing)
    .complete 8231,1
    .mob Young Wavethrasher
step << Rogue
    .goto Azshara,69.16,27.22
    >>Kill |cRXP_ENEMY_Forest Ooze|r. Loot |cRXP_LOOT_Encoded Fragment|r (Encoded Fragments)
    .complete 8235,1
    .mob Forest Ooze
step << Hunter/Priest
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .turnin 8231 >>Turn in Wavethrashing << Hunter
    .turnin 8256 >>Turn in The Ichor of Undeath << Priest
    .accept 8232 >>Accept The Green Drake (level 50) << Hunter
    .accept 8257 >>Accept Blood of Morphaz (level 50) << Priest
    .target Ogtinc
step << Mage
    .goto Azshara,38.12,53.04
    >>Kill |cRXP_ENEMY_Spitelash Siren|r. Loot |cRXP_LOOT_Enchanted Coral|r (The Siren's Coral)
    .complete 8252,1
    .mob Spitelash Siren
step << Mage/Rogue
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .turnin 8235 >>Turn in Encoded Fragments << Rogue
    .turnin 8252 >>Turn in The Siren's Coral << Mage
    .accept 8236 >>Accept The Azure Key (level 50) << Rogue
    .accept 8253 >>Accept Destroy Morphaz (level 50) << Mage
    .target Archmage Xylem
step << Warlock
    .goto Stormwind City,39.24,84.96
    >>Talk to |cRXP_FRIENDLY_Demisette Cloyce|r
    .accept 8419 >>Accept An Imp's Request (level 50) << Warlock
    .target Demisette Cloyce
step
    .goto Stormwind City,69.45,40.40
    >>Talk to |cRXP_FRIENDLY_Brohann Caskbelly|r
    .turnin 1469 >>Turn in Rhapsody's Tale
    .accept 1475 >>Accept Into The Temple of Atal'Hakkar
    .target Brohann Caskbelly
step << Warlock
    .goto Felwood,36.90,66.85
    >>Kill |cRXP_ENEMY_Jadefire Felsworn|r, |cRXP_ENEMY_Jadefire Shadowstalker|r or |cRXP_ENEMY_Jadefire Rogue|r. Loot |cRXP_LOOT_Felcloth|r (An Imp's Request)
    .complete 8419,1
    .mob Jadefire Felsworn
    .mob Jadefire Shadowstalker
    .mob Jadefire Rogue
step << Warlock
    .goto Felwood,41.36,45.02
    >>Talk to |cRXP_FRIENDLY_Impsy|r
    .turnin 8419 >>Turn in An Imp's Request << Warlock
    .accept 8421 >>Accept The Wrong Stuff (level 50) << Warlock
    .target Impsy
step << Warlock
    .goto Felwood,41.74,48.88
    >>Kill |cRXP_ENEMY_Tainted Ooze|r. Loot |cRXP_LOOT_Bloodvenom Essence|r (The Wrong Stuff)
    .complete 8421,2
    .mob Tainted Ooze
step << Warlock
    .goto Felwood,47.84,26.45
    >>Kill |cRXP_ENEMY_Irontree Stomper|r or |cRXP_ENEMY_Irontree Wanderer|r. Loot |cRXP_LOOT_Rotting Wood|r (The Wrong Stuff)
    .complete 8421,1
    .mob Irontree Stomper
    .mob Irontree Wanderer
step << Warlock
    .goto Felwood,41.36,45.02
    >>Talk to |cRXP_FRIENDLY_Impsy|r
    .turnin 8421 >>Turn in The Wrong Stuff << Warlock
    .accept 8422 >>Accept Trolls of a Feather (level 50) << Warlock
    .target Impsy
step << Warrior
    .goto Blasted Lands,51.40,38.60
    >>Kill |cRXP_ENEMY_Helboar|r (Warrior Kinship)
    .complete 8423,1
    .mob Helboar
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin 8423 >>Turn in Warrior Kinship << Warrior
    .accept 8424 >>Accept War on the Shadowsworn (level 50) << Warrior
    .target Fallen Hero of the Horde
step << Warrior
    .goto Blasted Lands,66.72,31.69
    >>Kill |cRXP_ENEMY_Shadowsworn Adept|r (War on the Shadowsworn)
    >>Kill |cRXP_ENEMY_Shadowsworn Thug|r (War on the Shadowsworn)
    >>Kill |cRXP_ENEMY_Shadowsworn Cultist|r (War on the Shadowsworn)
    .complete 8424,1
    .complete 8424,3
    .complete 8424,2
    .mob Shadowsworn Adept
    .mob Shadowsworn Thug
    .mob Shadowsworn Cultist
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin 8424 >>Turn in War on the Shadowsworn << Warrior
    .accept 8425 >>Accept Voodoo Feathers (level 50) << Warrior
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,74.77,46.71
    >>Open |cRXP_PICK_Atal'ai Tablet|r. Loot |cRXP_LOOT_Atal'ai Tablet|r (Into The Temple of Atal'Hakkar)
    *Into The Temple of Atal'Hakkar: outside the instance, before you go in. There is more of it inside
    .complete 1475,1
step
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_You're at The Temple of Atal'Hakkar. These quests should be in your log:|r
    *Into the Depths
    *Secret of the Circle
    *Haze of Evil
    *Jammal'an the Prophet
    *The God Hakkar
    *The Green Drake (Hunter only)
    *The Azure Key (Rogue only)
    *Destroy Morphaz (Mage only)
    *Blood of Morphaz (Priest only)
    *Forging the Mightstone (Human Paladin/Dwarf Paladin only)
    *Trolls of a Feather (Warlock only)
    *Voodoo Feathers (Warrior only)
    *A Better Ingredient (Druid only)
    *Into The Temple of Atal'Hakkar: done already, turn it in when you go to Brohann Caskbelly in Stormwind City
    *You get these inside: The Essence of Eranikus
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/46_Alcaz_Prison_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 41-50
<< Alliance
#name 46 Alcaz Prison prerequisites (A)
#displayname Before Alcaz Prison (from level 46)

step
    .goto Stormwind City,78.31,70.74
    >>|cRXP_WARN_The quests for Alcaz Prison, and those before them, open between level 46 and 48. This guide picks them all up before you go in, so at level 48 one trip does the most|r
    +Start collecting the quests
step
    .goto Stormwind City,78.31,70.74
    >>Talk to |cRXP_FRIENDLY_Master Mathias Shaw|r
    .accept 95194 >>Accept Our Man in Theramore (level 48)
    .target Master Mathias Shaw
step
    .goto Alterac Mountains,15.30,73.93
    >>Talk to |cRXP_FRIENDLY_Archmage Lan'dalock|r
    .accept 96772 >>Accept The Dragon's Journal
    .target Archmage Lan'dalock
step
    .goto Dustwallow Marsh,66.21,45.08
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r or do what the quest asks there (Our Man in Theramore)
    .complete 95194,1
    .target Sully McCleary
step
    .goto Dustwallow Marsh,66.21,45.08
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .turnin 95194 >>Turn in Our Man in Theramore
    .accept 95196 >>Accept Watch Yer Back (level 48)
    .target Sully McCleary
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r again (Watch Yer Back)
    .complete 95196,1
    .target Sully McCleary
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .turnin 95196 >>Turn in Watch Yer Back
    .accept 95198 >>Accept The Return of the King? (level 48)
    .target Sully McCleary
step
    .goto Dustwallow Marsh,66.34,49.44
    >>Go to |cRXP_PICK_Theramore Guard|r and do what the quest asks (The Return of the King?)
    .complete 95198,1
    .use 269000
    .target Theramore Guard
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .turnin 95198 >>Turn in The Return of the King?
    .accept 95262 >>Accept The Secret Prison (level 48)
    .accept 96381 >>Accept A Bit of Wet Work (level 48)
    .target Sully McCleary
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_You're at Alcaz Prison. These quests should be in your log:|r
    *The Secret Prison
    *A Bit of Wet Work
    *The Dragon's Journal
    *You get these inside: Somber News, The Man in the Iron Chains, More Valuable Than Gold
    *These open after a visit: State Secrets
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/47_Blackmaw_Hold_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 41-50
<< Alliance
#name 47 Blackmaw Hold prerequisites (A)
#displayname Before Blackmaw Hold (from level 47)

step
    .goto Alterac Mountains,15.37,74.09
    >>|cRXP_WARN_The quests for Blackmaw Hold, and those before them, open between level 47 and 55. This guide picks them all up before you go in, so at level 55 one trip does the most|r
    +Start collecting the quests
step
    .goto Alterac Mountains,15.37,74.09
    >>Talk to |cRXP_FRIENDLY_Archmage Timear|r
    .accept 97173 >>Accept Blackmaw Magic (level 52)
    .target Archmage Timear
step
    .goto Azshara,11.81,78.36
    >>Talk to |cRXP_FRIENDLY_Commander Truesong|r
    .accept 92345 >>Accept Beneath Nordrassil
    .target Commander Truesong
step
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 92069 >>Accept Claws That Rend, Tusks that Gore
    .target Ogtinc
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r
    .accept 86746 >>Accept The Legashi Threat
    .accept 97327 >>Accept Blackmaw Pouches (level 55)
    .target Ekkal
step
    .goto Azshara,57.79,21.17
    >>Kill |cRXP_ENEMY_Legashi Rogue|r (The Legashi Threat)
    >>Kill |cRXP_ENEMY_Legashi Hellcaller|r (The Legashi Threat)
    >>Kill |cRXP_ENEMY_Legashi Satyr|r (The Legashi Threat)
    .complete 86746,2
    .complete 86746,3
    .complete 86746,1
    .mob Legashi Rogue
    .mob Legashi Hellcaller
    .mob Legashi Satyr
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r
    .turnin 86746 >>Turn in The Legashi Threat
    .accept 86752 >>Accept Report to Rageroar
    .target Ekkal
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r
    .turnin 86752 >>Turn in Report to Rageroar
    .accept 86791 >>Accept Missing Blackmaw Scouts
    .target Gatekeeper Rageroar
step
    .goto Azshara,63.01,21.43
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .turnin 86791 >>Turn in Missing Blackmaw Scouts
    .accept 86777 >>Accept Master Feardred
    .accept 86792 >>Accept Thinning Their Forces
    .target Korsa
step
    .goto Azshara,64.22,17.72
    >>Kill |cRXP_ENEMY_Legashi Hellraiser|r (Thinning Their Forces)
    >>Kill |cRXP_ENEMY_Legashi Soulstealer|r (Thinning Their Forces)
    >>Kill |cRXP_ENEMY_Legashi Blackguard|r (Thinning Their Forces)
    .complete 86792,1
    .complete 86792,2
    .complete 86792,3
    .mob Legashi Hellraiser
    .mob Legashi Soulstealer
    .mob Legashi Blackguard
step
    .goto Azshara,61.72,25.42
    >>Kill |cRXP_ENEMY_Master Feardred|r. Loot |cRXP_LOOT_Feardred's Amulet|r (Master Feardred)
    .complete 86777,1
    .mob Master Feardred
step
    .goto Azshara,63.01,21.43
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .turnin 86792 >>Turn in Thinning Their Forces
    .turnin 86777 >>Turn in Master Feardred
    .accept 86797 >>Accept Return to Rageroar
    .target Korsa
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r
    .turnin 86797 >>Turn in Return to Rageroar
    .accept 86798 >>Accept Timbermaw Reinforcements
    .target Gatekeeper Rageroar
step
    .goto Felwood,65.18,2.68
    >>Talk to |cRXP_FRIENDLY_Gorn One Eye|r
    .turnin 86798 >>Turn in Timbermaw Reinforcements
    .accept 87346 >>Accept Chieftain Bloodmaw
    .target Gorn One Eye
step
    .goto Felwood,62.75,7.74
    >>Kill |cRXP_ENEMY_Chieftain Bloodmaw|r. Loot |cRXP_LOOT_Bloodmaw's Basher|r (Chieftain Bloodmaw)
    .complete 87346,1
    .mob Chieftain Bloodmaw
step
    .goto Felwood,65.18,2.68
    >>Talk to |cRXP_FRIENDLY_Gorn One Eye|r
    .turnin 87346 >>Turn in Chieftain Bloodmaw
    .accept 86814 >>Accept Blackmaw Counter-Offensive
    .target Gorn One Eye
step
    .goto Darnassus,35.37,8.40
    >>Talk to |cRXP_FRIENDLY_Mathrengyl Bearwalker|r
    .turnin 92345 >>Turn in Beneath Nordrassil
    .accept 92344 >>Accept Get to the Roots of It
    .target Mathrengyl Bearwalker
step
    .goto Azshara,66.75,18.80
    >>Go to |cRXP_PICK_Prince Halanox|r and do what the quest asks (Blackmaw Counter-Offensive)
    .complete 86814,1
    .use 235518
    .target Prince Halanox
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r
    .turnin 86814 >>Turn in Blackmaw Counter-Offensive
    .accept 92065 >>Accept Blackmaw Reclamation
    .target Gatekeeper Rageroar
step
    .goto Azshara,41.31,20.10
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Nok|r
    .accept 92066 >>Accept The Twin Bears
    .target Lorekeeper Nok
step
    .goto Azshara,35.80,26.40
    >>Kill |cRXP_ENEMY_Legashi Slayer|r or |cRXP_ENEMY_Legashi Satyr|r until you get |cRXP_LOOT_Feathered Charm Necklace|r, then use it to start the quest
    .mob Legashi Slayer
    .mob Legashi Satyr
    .collect 249698,1,92070
    .use 249698
    .accept 92070 >>Accept A Lost Memento
step
    .goto Azshara,35.80,26.50
    >>Kill |cRXP_ENEMY_Legashi Slayer|r, |cRXP_ENEMY_Blackmaw Headhunter|r or |cRXP_ENEMY_Legashi Satyr|r (elite, bring help). Loot |cRXP_LOOT_Blackmaw Pouch|r (Blackmaw Pouches)
    *Blackmaw Pouches: outside the instance, before you go in. There is more of it inside
    .complete 97327,1
    .mob Legashi Slayer
    .mob Blackmaw Headhunter
    .mob Legashi Satyr
step
    .goto Azshara,38.58,33.22
    >>|cRXP_WARN_You're at Blackmaw Hold. These quests should be in your log:|r
    *The Twin Bears
    *Get to the Roots of It
    *Claws That Rend, Tusks that Gore
    *Blackmaw Magic
    *Blackmaw Reclamation
    *A Lost Memento: done already, turn it in when you go to Unele in Azshara
    *Blackmaw Pouches: done already, turn it in when you go to Ekkal in Azshara
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/48_Blackrock_Depths_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 41-50
<< Alliance
#name 48 Blackrock Depths prerequisites (A)
#displayname Before Blackrock Depths (from level 48)

step
    .goto Ironforge,38.37,55.31
    >>|cRXP_WARN_The quests for Blackrock Depths, and those before them, open between level 48 and 52. This guide picks them all up before you go in, so at level 52 one trip does the most|r
    *Bring Gromsblood for The Love Potion
    +Start collecting the quests
step
    .goto Ironforge,38.37,55.31
    >>Talk to |cRXP_FRIENDLY_Royal Historian Archesonus|r
    .accept 3702 >>Accept The Smoldering Ruins of Thaurissan (level 50)
    .target Royal Historian Archesonus
step
    .goto Ironforge,38.37,55.31
    >>Talk to |cRXP_FRIENDLY_Royal Historian Archesonus|r again (The Smoldering Ruins of Thaurissan)
    .complete 3702,1
    .target Royal Historian Archesonus
step
    .goto Ironforge,38.37,55.31
    >>Talk to |cRXP_FRIENDLY_Royal Historian Archesonus|r
    .turnin 3702 >>Turn in The Smoldering Ruins of Thaurissan
    .accept 3701 >>Accept The Smoldering Ruins of Thaurissan (level 50)
    .target Royal Historian Archesonus
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3441 >>Accept Divine Retribution
    .target Velarok Windblade
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r again (Divine Retribution)
    .complete 3441,1
    .target Velarok Windblade
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin 3441 >>Turn in Divine Retribution
    .accept 3442 >>Accept The Flawless Flame
    .target Velarok Windblade
step
    .goto Searing Gorge,52.24,50.37
    >>Kill |cRXP_ENEMY_Magma Elemental|r or |cRXP_ENEMY_Blazing Elemental|r. Loot |cRXP_LOOT_Heart of Flame|r (The Flawless Flame)
    >>Kill |cRXP_ENEMY_Heavy War Golem|r or |cRXP_ENEMY_Magma Elemental|r. Loot |cRXP_LOOT_Golem Oil|r (The Flawless Flame)
    .complete 3442,1
    .complete 3442,2
    .mob Magma Elemental
    .mob Blazing Elemental
    .mob Heavy War Golem
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin 3442 >>Turn in The Flawless Flame
    .accept 3443 >>Accept Forging the Shaft
    .target Velarok Windblade
step
    .goto Searing Gorge,40.01,48.33
    >>Kill |cRXP_ENEMY_Slave Worker|r, |cRXP_ENEMY_Dark Iron Slaver|r or |cRXP_ENEMY_Dark Iron Taskmaster|r. Loot |cRXP_LOOT_Thorium Plated Dagger|r (Forging the Shaft)
    .complete 3443,1
    .mob Slave Worker
    .mob Dark Iron Slaver
    .mob Dark Iron Taskmaster
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin 3443 >>Turn in Forging the Shaft
    .accept 3452 >>Accept The Flame's Casing
    .target Velarok Windblade
step
    .goto Searing Gorge,26.08,26.13
    >>Kill |cRXP_ENEMY_Twilight Fire Guard|r, |cRXP_ENEMY_Twilight Geomancer|r or |cRXP_ENEMY_Twilight Dark Shaman|r (elite, bring help). Loot |cRXP_LOOT_Symbol of Ragnaros|r (The Flame's Casing)
    .complete 3452,1
    .mob Twilight Fire Guard
    .mob Twilight Geomancer
    .mob Twilight Dark Shaman
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin 3452 >>Turn in The Flame's Casing
    .accept 3453 >>Accept The Torch of Retribution
    .target Velarok Windblade
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r again (The Torch of Retribution)
    .complete 3453,1
    .target Velarok Windblade
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin 3453 >>Turn in The Torch of Retribution
    .accept 3454 >>Accept The Torch of Retribution
    .target Velarok Windblade
step
    .goto Searing Gorge,39.06,39.07
    >>Click |cRXP_PICK_Torch of Retribution|r
    .turnin 3454 >>Turn in The Torch of Retribution
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3462 >>Accept Squire Maltrake
    .target Velarok Windblade
step
    .goto Searing Gorge,39.17,39.00
    >>Talk to |cRXP_FRIENDLY_Squire Maltrake|r
    .turnin 3462 >>Turn in Squire Maltrake
    .accept 3463 >>Accept Set Them Ablaze!
    .target Squire Maltrake
step
    .goto Searing Gorge,33.30,54.48
    >>Go to |cRXP_PICK_Sentry Brazier|r and do what the quest asks (Set Them Ablaze!)
    .complete 3463,4
    .use 10515
step
    .goto Searing Gorge,35.67,60.68
    >>Go to |cRXP_PICK_Sentry Brazier|r and do what the quest asks (Set Them Ablaze!)
    .complete 3463,1
    .use 10515
step
    .goto Searing Gorge,44.03,60.91
    >>Go to |cRXP_PICK_Sentry Brazier|r and do what the quest asks (Set Them Ablaze!)
    .complete 3463,2
    .use 10515
step
    .goto Searing Gorge,50.07,54.74
    >>Go to |cRXP_PICK_Sentry Brazier|r and do what the quest asks (Set Them Ablaze!)
    .complete 3463,3
    .use 10515
step
    .goto Searing Gorge,39.17,39.00
    >>Talk to |cRXP_FRIENDLY_Squire Maltrake|r
    .turnin 3463 >>Turn in Set Them Ablaze!
    .target Squire Maltrake
step
    .goto Searing Gorge,38.85,38.99
    >>Click |cRXP_PICK_Hoard of the Black Dragonflight|r
    .accept 3481 >>Accept Trinkets...
    .turnin 3481 >>Turn in Trinkets...
step
    .goto Burning Steppes,66.06,21.95
    >>Talk to |cRXP_FRIENDLY_Yuka Screwspigot|r
    .accept 4136 >>Accept Ribbly Screwspigot
    .target Yuka Screwspigot
step
    .goto Burning Steppes,85.82,68.95
    >>Talk to |cRXP_FRIENDLY_Helendis Riverhorn|r
    .accept 4182 >>Accept Dragonkin Menace
    .target Helendis Riverhorn
step
    .goto Burning Steppes,88.93,37.64
    >>Kill |cRXP_ENEMY_Black Wyrmkin|r (elite, bring help) (Dragonkin Menace)
    .complete 4182,3
    .mob Black Wyrmkin
step
    .goto Burning Steppes,84.90,28.47
    >>Kill |cRXP_ENEMY_Black Drake|r (elite, bring help) (Dragonkin Menace)
    >>Kill |cRXP_ENEMY_Black Dragonspawn|r (elite, bring help) (Dragonkin Menace)
    .complete 4182,4
    .complete 4182,2
    .mob Black Drake
    .mob Black Dragonspawn
step
    .goto Burning Steppes,95.09,31.56
    >>Talk to |cRXP_FRIENDLY_Cyrus Therepentous|r
    .accept 4022 >>Accept A Taste of Flame (level 52)
    .target Cyrus Therepentous
step
    .goto Burning Steppes,95.09,31.56
    >>Go to |cRXP_PICK_Cyrus Therepentous|r and do what the quest asks (A Taste of Flame)
    >>Kill |cRXP_ENEMY_Frenzied Black Drake|r (elite, bring help). Loot |cRXP_LOOT_Black Dragonflight Molt|r (A Taste of Flame)
    .complete 4022,1
    .complete 4022,2
    .mob Frenzied Black Drake
    .target Cyrus Therepentous
step
    .goto Burning Steppes,95.09,31.56
    >>Talk to |cRXP_FRIENDLY_Cyrus Therepentous|r
    .turnin 4022 >>Turn in A Taste of Flame
    .accept 4024 >>Accept A Taste of Flame (level 52)
    .target Cyrus Therepentous
step
    .goto Burning Steppes,91.86,38.48
    >>Kill |cRXP_ENEMY_Black Broodling|r (Dragonkin Menace)
    .complete 4182,1
    .mob Black Broodling
step
    .goto Burning Steppes,85.82,68.95
    >>Talk to |cRXP_FRIENDLY_Helendis Riverhorn|r
    .turnin 4182 >>Turn in Dragonkin Menace
    .accept 4183 >>Accept The True Masters
    .target Helendis Riverhorn
step
    .goto Burning Steppes,85.41,70.06
    >>Talk to |cRXP_FRIENDLY_Jalinda Sprig|r
    .accept 4262 >>Accept Overmaster Pyron
    .target Jalinda Sprig
step
    .goto Redridge Mountains,24.90,44.45
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r
    .turnin 4183 >>Turn in The True Masters
    .accept 4184 >>Accept The True Masters
    .target Magistrate Solomon
step
    .goto Burning Steppes,28.96,28.93
    >>Talk to |cRXP_FRIENDLY_Franclorn Forgewright|r
    .accept 3801 >>Accept Dark Iron Legacy
    .turnin 3801 >>Turn in Dark Iron Legacy
    .accept 3802 >>Accept Dark Iron Legacy
    .target Franclorn Forgewright
step
    .goto Searing Gorge,34.80,85.30
    >>Kill |cRXP_ENEMY_Overmaster Pyron|r (elite, bring help) (Overmaster Pyron)
    .complete 4262,1
    .mob Overmaster Pyron
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r
    .turnin 4184 >>Turn in The True Masters
    .accept 4185 >>Accept The True Masters
    .target Highlord Bolvar Fordragon
step
    .goto Stormwind City,80.10,38.17
    >>Talk to |cRXP_FRIENDLY_Lady Katrana Prestor|r or do what the quest asks there (The True Masters)
    .complete 4185,1
    .target Lady Katrana Prestor
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r
    .turnin 4185 >>Turn in The True Masters
    .accept 4186 >>Accept The True Masters
    .target Highlord Bolvar Fordragon
step
    .goto Redridge Mountains,24.90,44.45
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r
    .turnin 4186 >>Turn in The True Masters
    .accept 4223 >>Accept The True Masters
    .target Magistrate Solomon
step
    .goto Burning Steppes,85.41,70.06
    >>Talk to |cRXP_FRIENDLY_Jalinda Sprig|r
    .turnin 4262 >>Turn in Overmaster Pyron
    .accept 4263 >>Accept Incendius!
    .target Jalinda Sprig
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin 4223 >>Turn in The True Masters
    .accept 4224 >>Accept The True Masters
    .target Marshal Maxwell
step
    .goto Burning Steppes,84.56,68.68
    >>Talk to |cRXP_FRIENDLY_Oralius|r
    .accept 4286 >>Accept The Good Stuff (level 50)
    .target Oralius
step
    .goto Burning Steppes,65.15,23.91
    >>Talk to |cRXP_FRIENDLY_Maxwort Uberglint|r
    .accept 4123 >>Accept The Heart of the Mountain (level 50)
    .target Maxwort Uberglint
step
    .goto Burning Steppes,65.01,23.76
    >>Talk to |cRXP_FRIENDLY_Ragged John|r or do what the quest asks there (The True Masters)
    .complete 4224,1
    .target Ragged John
step
    .goto Burning Steppes,69.88,38.12
    >>Go to |cRXP_PICK_Thaurissan Relic|r and do what the quest asks (The Smoldering Ruins of Thaurissan)
    .complete 3701,1
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin 4224 >>Turn in The True Masters
    .accept 4241 >>Accept Marshal Windsor
    .target Marshal Maxwell
step
    .goto Ironforge,38.37,55.31
    >>Talk to |cRXP_FRIENDLY_Royal Historian Archesonus|r
    .turnin 3701 >>Turn in The Smoldering Ruins of Thaurissan
    .target Royal Historian Archesonus
step
    .goto Ironforge,39.09,56.20
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .accept 4341 >>Accept Kharan Mighthammer (level 50)
    .target King Magni Bronzebeard
step
    .goto Dun Morogh,46.83,52.36
    >>Talk to |cRXP_FRIENDLY_Ragnar Thunderbrew|r
    .accept 4126 >>Accept Hurley Blackbreath (level 50)
    .target Ragnar Thunderbrew
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_You're at Blackrock Depths. These quests should be in your log:|r
    *Dark Iron Legacy
    *Ribbly Screwspigot
    *Marshal Windsor
    *The Heart of the Mountain
    *Hurley Blackbreath
    *Incendius!
    *The Good Stuff
    *A Taste of Flame
    *Kharan Mighthammer
    *You get these inside: The Love Potion, Abandoned Hope, Ever After, Kharan's Tale, The Bearer of Bad News
    *These open after a visit: A Crumpled Up Note, A Shred of Hope, Jail Break!, The Fate of the Kingdom, The Princess's Surprise
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/50_Blackrock_Spire_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 41-50
<< Alliance
#name 50 Blackrock Spire prerequisites (A)
#displayname Before Blackrock Spire (from level 50)

step
    .goto Tanaris,66.99,22.36
    >>|cRXP_WARN_The quests for Blackrock Spire, and those before them, open between level 50 and 60. This guide picks them all up before you go in, so at level 60 one trip does the most|r
    +Start collecting the quests
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .accept 3520 >>Accept Screecher Spirits
    .target Yeh'kinya
step
    .goto Feralas,58.19,57.76
    >>Go to |cRXP_PICK_Screecher Spirit|r and do what the quest asks (Screecher Spirits)
    .complete 3520,1
    .use 10699
    .target Screecher Spirit
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3520 >>Turn in Screecher Spirits
    .accept 3527 >>Accept The Prophecy of Mosh'aru
    .target Yeh'kinya
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Enter Zul'Farrak with a group|r
    >>Kill |cRXP_ENEMY_Hydromancer Velratha|r. Loot |cRXP_LOOT_Second Mosh'aru Tablet|r (The Prophecy of Mosh'aru)
    >>Kill |cRXP_ENEMY_Theka the Martyr|r or |cRXP_ENEMY_Theka the Martyr Shapeshift|r. Loot |cRXP_LOOT_First Mosh'aru Tablet|r (The Prophecy of Mosh'aru)
    .complete 3527,2
    .complete 3527,1
    .mob Hydromancer Velratha
    .mob Theka the Martyr
    .mob Theka the Martyr Shapeshift
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3527 >>Turn in The Prophecy of Mosh'aru
    .accept 4787 >>Accept The Ancient Egg
    .target Yeh'kinya
step
    .goto The Hinterlands,57.58,86.79
    >>Open |cRXP_PICK_Ancient Egg|r. Loot |cRXP_LOOT_Ancient Egg|r (The Ancient Egg)
    .complete 4787,1
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 4787 >>Turn in The Ancient Egg
    .accept 3528 >>Accept The God Hakkar
    .target Yeh'kinya
step
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Enter The Temple of Atal'Hakkar with a group|r
    >>Get |cRXP_LOOT_Filled Egg of Hakkar|r. Check the quest log for where. You need |cRXP_LOOT_Egg of Hakkar|r for this, which the quest gives you (The God Hakkar)
    .complete 3528,1
    .use 10465
step
    .goto Burning Steppes,85.82,68.95
    >>Talk to |cRXP_FRIENDLY_Helendis Riverhorn|r
    .accept 4182 >>Accept Dragonkin Menace
    .accept 4701 >>Accept Put Her Down (level 55)
    .target Helendis Riverhorn
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .accept 4726 >>Accept Broodling Essence
    .target Tinkee Steamboil
step
    .goto Burning Steppes,65.89,21.92
    >>Talk to |cRXP_FRIENDLY_Kibler|r
    .accept 4862 >>Accept En-Ay-Es-Tee-Why (level 55)
    .accept 4729 >>Accept Kibler's Exotic Pets (level 55)
    .target Kibler
step
    .goto Burning Steppes,85.41,27.20
    >>Kill |cRXP_ENEMY_Black Dragonspawn|r (elite, bring help) (Dragonkin Menace)
    >>Kill |cRXP_ENEMY_Black Drake|r (elite, bring help) (Dragonkin Menace)
    .complete 4182,2
    .complete 4182,4
    .mob Black Dragonspawn
    .mob Black Drake
step
    .goto Burning Steppes,88.93,37.64
    >>Kill |cRXP_ENEMY_Black Wyrmkin|r (elite, bring help) (Dragonkin Menace)
    >>Kill |cRXP_ENEMY_Black Broodling|r (Dragonkin Menace)
    >>Open |cRXP_PICK_Broodling Essence|r. Loot |cRXP_LOOT_Broodling Essence|r. You need |cRXP_LOOT_Draco-Incarcinatrix 900|r for this, which the quest gives you (Broodling Essence)
    .complete 4182,3
    .complete 4182,1
    .complete 4726,1
    .use 12284
    .mob Black Wyrmkin
    .mob Black Broodling
step
    .goto Burning Steppes,85.82,68.95
    >>Talk to |cRXP_FRIENDLY_Helendis Riverhorn|r
    .turnin 4182 >>Turn in Dragonkin Menace
    .accept 4183 >>Accept The True Masters
    .target Helendis Riverhorn
step
    .goto Redridge Mountains,24.90,44.45
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r
    .turnin 4183 >>Turn in The True Masters
    .accept 4184 >>Accept The True Masters
    .target Magistrate Solomon
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r
    .turnin 4184 >>Turn in The True Masters
    .accept 4185 >>Accept The True Masters
    .target Highlord Bolvar Fordragon
step
    .goto Stormwind City,80.10,38.17
    >>Talk to |cRXP_FRIENDLY_Lady Katrana Prestor|r or do what the quest asks there (The True Masters)
    .complete 4185,1
    .target Lady Katrana Prestor
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r
    .turnin 4185 >>Turn in The True Masters
    .accept 4186 >>Accept The True Masters
    .target Highlord Bolvar Fordragon
step
    .goto Stormwind City,76.94,47.83
    >>Talk to |cRXP_FRIENDLY_Count Remington Ridgewell|r
    .accept 4766 >>Accept Mayara Brightwing (level 57)
    .target Count Remington Ridgewell
step
    .goto Redridge Mountains,24.90,44.45
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r
    .turnin 4186 >>Turn in The True Masters
    .accept 4223 >>Accept The True Masters
    .target Magistrate Solomon
step
    .goto Burning Steppes,84.84,69.12
    >>Talk to |cRXP_FRIENDLY_Mayara Brightwing|r
    .turnin 4766 >>Turn in Mayara Brightwing
    .accept 4764 >>Accept Doomrigger's Clasp (level 57)
    .target Mayara Brightwing
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin 4223 >>Turn in The True Masters
    .accept 4224 >>Accept The True Masters
    .target Marshal Maxwell
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4726 >>Turn in Broodling Essence
    .accept 4808 >>Accept Felnok Steelspring
    .target Tinkee Steamboil
step
    .goto Burning Steppes,65.01,23.76
    >>Talk to |cRXP_FRIENDLY_Ragged John|r
    .accept 4866 >>Accept Mother's Milk (level 55)
    .target Ragged John
step
    .goto Burning Steppes,65.01,23.76
    >>Talk to |cRXP_FRIENDLY_Ragged John|r or do what the quest asks there (The True Masters)
    .complete 4224,1
    .target Ragged John
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin 4224 >>Turn in The True Masters
    .accept 4241 >>Accept Marshal Windsor
    .target Marshal Maxwell
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Depths with a group|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .turnin 4241 >>Turn in Marshal Windsor
    .accept 4242 >>Accept Abandoned Hope
    .target Marshal Windsor
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin 4242 >>Turn in Abandoned Hope
    .target Marshal Maxwell
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Depths with a group|r
    >>Kill |cRXP_ENEMY_Anvilrage Overseer|r, |cRXP_ENEMY_Anvilrage Warden|r or |cRXP_ENEMY_Anvilrage Guardsman|r (elite, bring help) until you get |cRXP_LOOT_A Crumpled Up Note|r, then use it to start the quest
    .mob Anvilrage Overseer
    .mob Anvilrage Warden
    .mob Anvilrage Guardsman
    .collect 11446,1,4264
    .use 11446
    .accept 4264 >>Accept A Crumpled Up Note
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .turnin 4264 >>Turn in A Crumpled Up Note
    .accept 4282 >>Accept A Shred of Hope
    .target Marshal Windsor
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_General Angerforge|r. Loot |cRXP_LOOT_Marshal Windsor's Lost Information|r (A Shred of Hope)
    >>Kill |cRXP_ENEMY_Golem Lord Argelmach|r. Loot |cRXP_LOOT_Marshal Windsor's Lost Information|r (A Shred of Hope)
    .complete 4282,1
    .complete 4282,2
    .mob General Angerforge
    .mob Golem Lord Argelmach
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .turnin 4282 >>Turn in A Shred of Hope
    .accept 4322 >>Accept Jail Break!
    .target Marshal Windsor
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Jail Break! (Jail Break!)
    .complete 4322,1
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin 4322 >>Turn in Jail Break!
    .accept 6402 >>Accept Stormwind Rendezvous
    .target Marshal Maxwell
step
    .goto Stormwind City,73.61,91.05
    >>Talk to |cRXP_FRIENDLY_Reginald Windsor|r
    .turnin 6402 >>Turn in Stormwind Rendezvous
    .accept 6403 >>Accept The Great Masquerade
    .target Reginald Windsor
step
    .goto Stormwind City,79.69,38.82
    >>Reginald's March (The Great Masquerade)
    .complete 6403,1
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r
    .turnin 6403 >>Turn in The Great Masquerade
    .accept 6501 >>Accept The Dragon's Eye
    .target Highlord Bolvar Fordragon
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r
    .turnin 4808 >>Turn in Felnok Steelspring
    .accept 4809 >>Accept Chillwind Horns
    .target Felnok Steelspring
step
    .goto Winterspring,66.52,51.22
    >>Kill |cRXP_ENEMY_Chillwind Chimaera|r. Loot |cRXP_LOOT_Uncracked Chillwind Horn|r (Chillwind Horns)
    .complete 4809,1
    .mob Chillwind Chimaera
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r
    .turnin 4809 >>Turn in Chillwind Horns
    .accept 4810 >>Accept Return to Tinkee
    .target Felnok Steelspring
step
    .goto Winterspring,54.55,51.20
    >>Talk to |cRXP_FRIENDLY_Haleh|r
    .turnin 6501 >>Turn in The Dragon's Eye
    .accept 6502 >>Accept Drakefire Amulet
    .target Haleh
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3528 >>Turn in The God Hakkar
    .target Yeh'kinya
step
    .goto Tanaris,66.89,24.03
    >>Talk to |cRXP_FRIENDLY_Prospector Ironboot|r
    .accept 5065 >>Accept The Lost Tablets of Mosh'aru
    .target Prospector Ironboot
step
    .goto Eastern Plaguelands,63.76,10.22
    >>Open |cRXP_PICK_Fourth Mosh'aru Tablet|r. Loot |cRXP_LOOT_Fourth Mosh'aru Tablet|r (The Lost Tablets of Mosh'aru)
    >>Open |cRXP_PICK_Third Mosh'aru Tablet|r. Loot |cRXP_LOOT_Third Mosh'aru Tablet|r (The Lost Tablets of Mosh'aru)
    .complete 5065,2
    .complete 5065,1
step
    .goto Tanaris,66.89,24.03
    >>Talk to |cRXP_FRIENDLY_Prospector Ironboot|r
    .turnin 5065 >>Turn in The Lost Tablets of Mosh'aru
    .accept 4788 >>Accept The Final Tablets
    .target Prospector Ironboot
step << Druid/Hunter/Mage/Paladin/Priest/Rogue/Shaman/Warlock/Warrior
    .goto 2482,68.50,47.75
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .accept 98969 >>Accept The Eyes of the Spire (level 60) << Warrior/Shaman/Warlock
    .accept 98970 >>Accept The Eyes of the Spire (level 60) << Hunter/Mage/Druid
    .accept 98974 >>Accept The Eyes of the Spire (level 60) << Paladin/Rogue/Priest
    .target Loren Ravenlock
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4810 >>Turn in Return to Tinkee
    .accept 4734 >>Accept Egg Freezing (level 57)
    .target Tinkee Steamboil
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_You're at Blackrock Spire. These quests should be in your log:|r
    *The Final Tablets
    *Put Her Down
    *Kibler's Exotic Pets
    *En-Ay-Es-Tee-Why
    *Egg Freezing
    *Doomrigger's Clasp
    *Mother's Milk
    *Drakefire Amulet
    *The Eyes of the Spire (Warrior/Shaman/Warlock only)
    *The Eyes of the Spire (Hunter/Mage/Druid only)
    *The Eyes of the Spire (Paladin/Rogue/Priest only)
    *You get these inside: Bijou's Belongings, Message to Maxwell, Seal of Ascension, Urok Doomhowl, Pip Quickwit, At Your Service!, General Drakkisath's Command, The Matron Protectorate
    *These open after a visit: Egg Collection, Delivery to Ridgewell, Maxwell's Mission, General Drakkisath's Demise, Breastplate of the Chromatic Flight, Legplates of the Chromatic Defier
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/52_Scholomance_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 51-60
<< Alliance
#name 52 Scholomance prerequisites (A)
#displayname Before Scholomance (from level 52)

step
    .goto Burning Steppes,65.24,24.00
    >>|cRXP_WARN_The quests for Scholomance, and those before them, open between level 52 and 60. This guide picks them all up before you go in, so at level 60 one trip does the most|r
    +Start collecting the quests
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .accept 4726 >>Accept Broodling Essence
    .target Tinkee Steamboil
step
    .goto Burning Steppes,59.19,32.29
    >>Open |cRXP_PICK_Broodling Essence|r. Loot |cRXP_LOOT_Broodling Essence|r. You need |cRXP_LOOT_Draco-Incarcinatrix 900|r for this, which the quest gives you (Broodling Essence)
    .complete 4726,1
    .use 12284
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4726 >>Turn in Broodling Essence
    .accept 4808 >>Accept Felnok Steelspring
    .target Tinkee Steamboil
step
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r
    .accept 5092 >>Accept Clear the Way
    .target Commander Ashlam Valorfist
step
    .goto Western Plaguelands,38.47,55.65
    >>Kill |cRXP_ENEMY_Slavering Ghoul|r (Clear the Way)
    >>Kill |cRXP_ENEMY_Skeletal Flayer|r (Clear the Way)
    .complete 5092,2
    .complete 5092,1
    .mob Slavering Ghoul
    .mob Skeletal Flayer
step
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r
    .turnin 5092 >>Turn in Clear the Way
    .accept 5097 >>Accept All Along the Watchtowers
    .target Commander Ashlam Valorfist
step
    .goto Western Plaguelands,40.05,71.60
    >>Go to |cRXP_PICK_Andorhal Tower One|r and do what the quest asks (All Along the Watchtowers)
    .complete 5097,1
    .use 12815
    .target Andorhal Tower One
step
    .goto Western Plaguelands,42.33,66.24
    >>Go to |cRXP_PICK_Andorhal Tower Two|r and do what the quest asks (All Along the Watchtowers)
    .complete 5097,2
    .use 12815
    .target Andorhal Tower Two
step
    .goto Western Plaguelands,44.30,63.25
    >>Go to |cRXP_PICK_Andorhal Tower Three|r and do what the quest asks (All Along the Watchtowers)
    .complete 5097,3
    .use 12815
    .target Andorhal Tower Three
step
    .goto Western Plaguelands,46.62,71.05
    >>Go to |cRXP_PICK_Andorhal Tower Four|r and do what the quest asks (All Along the Watchtowers)
    .complete 5097,4
    .use 12815
    .target Andorhal Tower Four
step
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r
    .turnin 5097 >>Turn in All Along the Watchtowers
    .accept 5533 >>Accept Scholomance (level 55)
    .target Commander Ashlam Valorfist
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r
    .turnin 5533 >>Turn in Scholomance
    .accept 5537 >>Accept Skeletal Fragments (level 55)
    .target Alchemist Arbington
step
    .goto Western Plaguelands,44.60,68.54
    >>Kill |cRXP_ENEMY_Skeletal Acolyte|r, |cRXP_ENEMY_Skeletal Executioner|r or |cRXP_ENEMY_Skeletal Warlord|r (elite, bring help). Loot |cRXP_LOOT_Skeletal Fragments|r (Skeletal Fragments)
    .complete 5537,1
    .mob Skeletal Acolyte
    .mob Skeletal Executioner
    .mob Skeletal Warlord
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r
    .turnin 5537 >>Turn in Skeletal Fragments
    .accept 5538 >>Accept Mold Rhymes With... (level 55)
    .target Alchemist Arbington
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r
    .turnin 4808 >>Turn in Felnok Steelspring
    .accept 4809 >>Accept Chillwind Horns
    .target Felnok Steelspring
step
    .goto Winterspring,66.52,51.22
    >>Kill |cRXP_ENEMY_Chillwind Chimaera|r. Loot |cRXP_LOOT_Uncracked Chillwind Horn|r (Chillwind Horns)
    .complete 4809,1
    .mob Chillwind Chimaera
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r
    .turnin 4809 >>Turn in Chillwind Horns
    .accept 4810 >>Accept Return to Tinkee
    .target Felnok Steelspring
step
    .goto Tanaris,51.46,28.81
    >>Talk to |cRXP_FRIENDLY_Krinkle Goodsteel|r
    .turnin 5538 >>Turn in Mold Rhymes With...
    .accept 5801 >>Accept Fire Plume Forged (level 55)
    .target Krinkle Goodsteel
step
    .goto Un'Goro Crater,48.86,47.01
    >>Open |cRXP_PICK_Fire Plume Ridge Lava Lake|r. Loot |cRXP_LOOT_Unfinished Skeleton Key|r. You need |cRXP_LOOT_Skeleton Key Mold|r for this, which the quest gives you (Fire Plume Forged)
    .complete 5801,1
    .use 14644
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .accept 7638 >>Accept Lord Grayson Shadowbreaker (level 60) << Dwarf Paladin/Human Paladin
    .target Duthorian Rall
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r
    .turnin 7638 >>Turn in Lord Grayson Shadowbreaker << Dwarf Paladin/Human Paladin
    .accept 7637 >>Accept Emphasis on Sacrifice (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4810 >>Turn in Return to Tinkee
    .accept 4734 >>Accept Egg Freezing (level 57)
    .target Tinkee Steamboil
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Spire with a group|r
    >>Go to |cRXP_PICK_Rookery Egg|r and do what the quest asks (Egg Freezing)
    .complete 4734,1
    .use 12286
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4734 >>Turn in Egg Freezing
    .accept 4735 >>Accept Egg Collection (level 57)
    .target Tinkee Steamboil
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Spire with a group|r
    >>Go to |cRXP_PICK_Rookery Egg|r and do what the quest asks (Egg Collection)
    .complete 4735,1
    .use 12287
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .accept 7623 >>Accept Lord Banehollow (level 60) << Warlock
    .target Gorzeeki Wildeyes
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4735 >>Turn in Egg Collection
    .accept 5522 >>Accept Leonid Barthalomew (level 57)
    .target Tinkee Steamboil
step << Shaman
    .goto Ironforge,47.10,13.79
    >>Talk to |cRXP_FRIENDLY_Eldrun Stormbreaker|r
    .accept 97168 >>Accept Material Assistance (level 58) << Shaman
    .target Eldrun Stormbreaker
step << Shaman
    .goto Ironforge,24.73,8.16
    >>Bring |cRXP_LOOT_Azerothian Diamond|r: from the auction house, a vendor or a profession (Material Assistance)
    *The arrow points to your next stop
    .complete 97168,1
step << Dwarf Paladin/Human Paladin
    .goto Ironforge,24.73,8.16
    >>Talk to |cRXP_FRIENDLY_High Priest Rohan|r
    .turnin 7637 >>Turn in Emphasis on Sacrifice << Dwarf Paladin/Human Paladin
    .accept 7639 >>Accept To Show Due Judgment (level 60) << Dwarf Paladin/Human Paladin
    .target High Priest Rohan
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r
    .turnin 7639 >>Turn in To Show Due Judgment << Dwarf Paladin/Human Paladin
    .accept 7640 >>Accept Exorcising Terrordale (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Warlock
    .goto Felwood,35.93,44.42
    >>Talk to |cRXP_FRIENDLY_Lord Banehollow|r
    .turnin 7623 >>Turn in Lord Banehollow << Warlock
    .accept 7624 >>Accept Ulathek the Traitor (level 60) << Warlock
    .target Lord Banehollow
step << Warlock
    .goto Felwood,40.76,48.42
    >>Kill |cRXP_ENEMY_Ulathek|r. Loot |cRXP_LOOT_The Traitor's Heart|r (Ulathek the Traitor)
    .complete 7624,1
    .mob Ulathek
step << Warlock
    .goto Felwood,35.93,44.42
    >>Talk to |cRXP_FRIENDLY_Lord Banehollow|r
    .turnin 7624 >>Turn in Ulathek the Traitor << Warlock
    .accept 7625 >>Accept Xorothian Stardust (level 60) << Warlock
    .target Lord Banehollow
step << Warlock
    .goto Felwood,36.18,44.46
    >>Get |cRXP_LOOT_Xorothian Stardust|r from |cRXP_FRIENDLY_Ur'dan|r. You may have to buy it or do something for it (Xorothian Stardust)
    .complete 7625,1
    .target Ur'dan
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    .turnin 5522 >>Turn in Leonid Barthalomew
    .accept 5531 >>Accept Betina Bigglezink (level 57)
    .target Leonid Barthalomew the Revered
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r
    .turnin 5531 >>Turn in Betina Bigglezink
    .accept 5529 >>Accept Plagued Hatchlings (level 55)
    .accept 4771 >>Accept Dawn's Gambit (level 57)
    .target Betina Bigglezink
step << Dwarf Paladin/Human Paladin
    .goto Eastern Plaguelands,11.23,21.10
    >>Kill |cRXP_ENEMY_Terrordale Spirit|r. You need |cRXP_LOOT_Exorcism Censer|r for this, which the quest gives you (Exorcising Terrordale)
    .complete 7640,1
    .use 18752
    .mob Terrordale Spirit
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r
    .turnin 7640 >>Turn in Exorcising Terrordale << Dwarf Paladin/Human Paladin
    .accept 7641 >>Accept The Work of Grimand Elmore (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r
    .turnin 7641 >>Turn in The Work of Grimand Elmore << Dwarf Paladin/Human Paladin
    .accept 7642 >>Accept Collection of Goods (level 60) << Dwarf Paladin/Human Paladin
    .target Grimand Elmore
step << Dwarf Paladin/Human Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>Bring |cRXP_LOOT_Arcanite Bar|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring |cRXP_LOOT_Runecloth|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring |cRXP_LOOT_Arthas' Tears|r: from the auction house, a vendor or a profession (Collection of Goods)
    *The arrow points to your next stop
    .complete 7642,4
    .complete 7642,3
    .complete 7642,2
step << Dwarf Paladin/Human Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Enter Stratholme with a group|r
    >>Open |cRXP_PICK_Supply Crate|r or |cRXP_PICK_Stratholme Supply Crate|r. Loot |cRXP_LOOT_Stratholme Holy Water|r (Collection of Goods)
    .complete 7642,1
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin 7625 >>Turn in Xorothian Stardust << Warlock
    .accept 7629 >>Accept Imp Delivery (level 60) << Warlock
    .target Gorzeeki Wildeyes
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r
    .turnin 7642 >>Turn in Collection of Goods << Dwarf Paladin/Human Paladin
    .accept 7648 >>Accept Grimand's Finest Work (level 60) << Dwarf Paladin/Human Paladin
    .target Grimand Elmore
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r
    .turnin 7648 >>Turn in Grimand's Finest Work << Dwarf Paladin/Human Paladin
    .accept 7643 >>Accept Ancient Equine Spirit (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Hillsbrad Foothills,52.19,55.48
    >>Get |cRXP_LOOT_Manna-Enriched Horse Feed|r from |cRXP_FRIENDLY_Merideth Carlson|r. In return, bring |cRXP_LOOT_Enriched Manna Biscuit|r: from the auction house, a vendor or a profession (Ancient Equine Spirit)
    .complete 7643,1
    .target Merideth Carlson
step << Dwarf Paladin/Human Paladin
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Enter Dire Maul with a group|r
    >>Talk to |cRXP_FRIENDLY_Ancient Equine Spirit|r
    .turnin 7643 >>Turn in Ancient Equine Spirit << Dwarf Paladin/Human Paladin
    .accept 7644 >>Accept Blessed Arcanite Barding (level 60) << Dwarf Paladin/Human Paladin
    .target Ancient Equine Spirit
step << Paladin/Priest/Rogue
    .goto 2482,68.50,47.75
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .accept 99039 >>Accept The Path of Frost (level 60) << Paladin/Rogue/Priest
    .target Loren Ravenlock
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r
    .turnin 7644 >>Turn in Blessed Arcanite Barding << Dwarf Paladin/Human Paladin
    .accept 7646 >>Accept The Divination Scryer (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,42.66,83.77
    >>Bring |cRXP_LOOT_Azerothian Diamond|r: from the auction house, a vendor or a profession (The Divination Scryer)
    *The arrow points to your next stop
    .complete 7646,1
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r
    .turnin 5801 >>Turn in Fire Plume Forged
    .accept 5803 >>Accept Araj's Scarab (level 55)
    .target Alchemist Arbington
step
    .goto Western Plaguelands,45.27,69.21
    >>Open |cRXP_PICK_Araj's Phylactery|r. Loot |cRXP_LOOT_Araj's Scarab|r (Araj's Scarab)
    .complete 5803,1
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,44.60,68.54
    >>Kill |cRXP_ENEMY_Fallen Hero|r, |cRXP_ENEMY_Skeletal Warlord|r or |cRXP_ENEMY_Flesh Golem|r (elite, bring help). Loot |cRXP_LOOT_Pristine Black Diamond|r (The Divination Scryer)
    .complete 7646,2
    .mob Fallen Hero
    .mob Skeletal Warlord
    .mob Flesh Golem
step << Shaman
    .goto Western Plaguelands,44.60,68.54
    >>Kill |cRXP_ENEMY_Fallen Hero|r, |cRXP_ENEMY_Skeletal Warlord|r or |cRXP_ENEMY_Flesh Golem|r (elite, bring help). Loot |cRXP_LOOT_Pristine Black Diamond|r (Material Assistance)
    .complete 97168,2
    .mob Fallen Hero
    .mob Skeletal Warlord
    .mob Flesh Golem
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r
    .turnin 5803 >>Turn in Araj's Scarab
    .accept 5505 >>Accept The Key to Scholomance (level 55)
    .turnin 5505 >>Turn in The Key to Scholomance
    .target Alchemist Arbington
step
    .goto Western Plaguelands,43.45,83.73
    >>Talk to |cRXP_FRIENDLY_Weldon Barov|r
    .accept 5343 >>Accept Barov Family Fortune
    .target Weldon Barov
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r
    .turnin 7646 >>Turn in The Divination Scryer << Dwarf Paladin/Human Paladin
    .accept 7647 >>Accept Judgment and Redemption (level 60) << Human Paladin/Dwarf Paladin
    .target Lord Grayson Shadowbreaker
step << Shaman
    .goto Ironforge,47.10,13.79
    >>Talk to |cRXP_FRIENDLY_Eldrun Stormbreaker|r
    .turnin 97168 >>Turn in Material Assistance << Shaman
    .accept 97169 >>Accept The Darkreaver Menace (level 58) << Shaman
    .target Eldrun Stormbreaker
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5382 >>Accept Doctor Theolen Krastinov, the Butcher (level 55)
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_You're at Scholomance. These quests should be in your log:|r
    *Plagued Hatchlings
    *Dawn's Gambit
    *Barov Family Fortune
    *Doctor Theolen Krastinov, the Butcher
    *The Darkreaver Menace (Shaman only)
    *Imp Delivery (Warlock only)
    *Judgment and Redemption (Human Paladin/Dwarf Paladin only)
    *The Path of Frost (Paladin/Rogue/Priest only)
    *These open after a visit: Kirtonos the Herald, The Lich, Ras Frostwhisper, Krastinov's Bag of Horrors
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/52_Stratholme_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 51-60
<< Alliance
#name 52 Stratholme prerequisites (A)
#displayname Before Stratholme (from level 52)

step
    .goto Stranglethorn Vale,28.52,75.86
    >>|cRXP_WARN_The quests for Stratholme, and those before them, open between level 52 and 60. This guide picks them all up before you go in, so at level 60 one trip does the most|r
    +Start collecting the quests
step << Druid/Hunter/Mage/Paladin/Priest/Rogue/Shaman/Warlock/Warrior
    .goto 2482,68.50,47.75
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .accept 98979 >>Accept The Weight of the World (level 60) << Paladin/Rogue/Priest
    .accept 98981 >>Accept The Weight of the World (level 60) << Warrior/Shaman/Warlock
    .accept 99004 >>Accept The Weight of the World (level 60) << Hunter/Mage/Druid
    .target Loren Ravenlock
step
    .goto Stranglethorn Vale,28.52,75.86
    >>Talk to |cRXP_FRIENDLY_Pix Xizzix|r
    .accept 83934 >>Accept Show Me the Money! (level 55)
    .target Pix Xizzix
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .accept 7638 >>Accept Lord Grayson Shadowbreaker (level 60) << Dwarf Paladin/Human Paladin
    .target Duthorian Rall
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r
    .turnin 7638 >>Turn in Lord Grayson Shadowbreaker << Dwarf Paladin/Human Paladin
    .accept 7637 >>Accept Emphasis on Sacrifice (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Ironforge,24.73,8.16
    >>Talk to |cRXP_FRIENDLY_High Priest Rohan|r
    .turnin 7637 >>Turn in Emphasis on Sacrifice << Dwarf Paladin/Human Paladin
    .accept 7639 >>Accept To Show Due Judgment (level 60) << Dwarf Paladin/Human Paladin
    .target High Priest Rohan
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r
    .turnin 7639 >>Turn in To Show Due Judgment << Dwarf Paladin/Human Paladin
    .accept 7640 >>Accept Exorcising Terrordale (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5382 >>Accept Doctor Theolen Krastinov, the Butcher (level 55)
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Go to |cRXP_PICK_Remains of Lucien Sarkhoff|r and do what the quest asks (Doctor Theolen Krastinov, the Butcher)
    >>Kill |cRXP_ENEMY_Doctor Theolen Krastinov|r (Doctor Theolen Krastinov, the Butcher)
    >>Go to |cRXP_PICK_Remains of Eva Sarkhoff|r and do what the quest asks (Doctor Theolen Krastinov, the Butcher)
    .complete 5382,1
    .complete 5382,2
    .complete 5382,3
    .mob Doctor Theolen Krastinov
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin 5382 >>Turn in Doctor Theolen Krastinov, the Butcher
    .accept 5515 >>Accept Krastinov's Bag of Horrors (level 55)
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Kill |cRXP_ENEMY_Jandice Barov|r. Loot |cRXP_LOOT_Krastinov's Bag of Horrors|r (Krastinov's Bag of Horrors)
    .complete 5515,1
    .mob Jandice Barov
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin 5515 >>Turn in Krastinov's Bag of Horrors
    .accept 5384 >>Accept Kirtonos the Herald (level 55)
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Kill |cRXP_ENEMY_Kirtonos the Herald|r (Kirtonos the Herald)
    .complete 5384,1
    .mob Kirtonos the Herald
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin 5384 >>Turn in Kirtonos the Herald
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r
    .accept 5461 >>Accept The Human, Ras Frostwhisper (level 57)
    .target Magistrate Marduke
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5544 >>Accept Carrion Grubbage
    .accept 5542 >>Accept Demon Dogs
    .accept 5543 >>Accept Blood Tinged Skies
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,27.40,32.90
    >>Kill |cRXP_ENEMY_Frenzied Plaguehound|r (Demon Dogs)
    .complete 5542,3
    .mob Frenzied Plaguehound
step
    .goto Eastern Plaguelands,50.97,45.73
    >>Kill |cRXP_ENEMY_Carrion Grub|r. Loot |cRXP_LOOT_Slab of Carrion Worm Meat|r (Carrion Grubbage)
    .complete 5544,1
    .mob Carrion Grub
step
    .goto Eastern Plaguelands,59.53,53.87
    >>Kill |cRXP_ENEMY_Plaguehound|r (Demon Dogs)
    .complete 5542,2
    .mob Plaguehound
step
    .goto Eastern Plaguelands,69.93,53.72
    >>Talk to |cRXP_FRIENDLY_Caretaker Alen|r
    .accept 5281 >>Accept The Restless Souls (level 55)
    .target Caretaker Alen
step << Paladin
    .goto Eastern Plaguelands,53.44,58.53
    >>Talk to |cRXP_FRIENDLY_Orthas|r
    .accept 84318 >>Accept Oi! (level 54) << Paladin
    .target Orthas
step << Paladin
    .goto Eastern Plaguelands,53.47,58.58
    >>Open |cRXP_PICK_Orthas's Hammer|r. Loot |cRXP_LOOT_Ornate Warhammer|r (Oi!)
    .complete 84318,1
step << Paladin
    .goto Eastern Plaguelands,53.44,58.53
    >>Talk to |cRXP_FRIENDLY_Orthas|r
    .turnin 84318 >>Turn in Oi! << Paladin
    .accept 84319 >>Accept Oh No Ye Don't! (level 54) << Paladin
    .target Orthas
step
    .goto Eastern Plaguelands,47.07,65.34
    >>Kill |cRXP_ENEMY_Plaguebat|r (Blood Tinged Skies)
    .complete 5543,1
    .mob Plaguebat
step
    .goto Eastern Plaguelands,38.04,59.29
    >>Kill |cRXP_ENEMY_Plaguehound Runt|r (Demon Dogs)
    .complete 5542,1
    .mob Plaguehound Runt
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5543 >>Turn in Blood Tinged Skies
    .turnin 5542 >>Turn in Demon Dogs
    .turnin 5544 >>Turn in Carrion Grubbage
    .accept 5742 >>Accept Redemption
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r again (Redemption)
    .complete 5742,1
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5742 >>Turn in Redemption
    .accept 5781 >>Accept Of Forgotten Memories
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,23.85,74.22
    >>Kill |cRXP_ENEMY_Mercutio Filthgorger|r. Loot |cRXP_LOOT_Taelan's Hammer|r (Of Forgotten Memories)
    .complete 5781,1
    .mob Mercutio Filthgorger
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5781 >>Turn in Of Forgotten Memories
    .accept 5845 >>Accept Of Lost Honor
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,11.36,26.60
    >>Talk to |cRXP_FRIENDLY_Egan|r
    .turnin 5281 >>Turn in The Restless Souls
    .accept 5282 >>Accept The Restless Souls (level 55)
    .target Egan
step << Dwarf Paladin/Human Paladin
    .goto Eastern Plaguelands,11.23,21.10
    >>Kill |cRXP_ENEMY_Terrordale Spirit|r. You need |cRXP_LOOT_Exorcism Censer|r for this, which the quest gives you (Exorcising Terrordale)
    .complete 7640,1
    .use 18752
    .mob Terrordale Spirit
step << Paladin
    .goto Eastern Plaguelands,27.47,23.15
    >>Kill |cRXP_ENEMY_Stitched Horror|r. Loot |cRXP_LOOT_Partially-Digested Plate Armor|r (Oh No Ye Don't!)
    .complete 84319,1
    .mob Stitched Horror
step
    .goto Eastern Plaguelands,62.53,26.81
    >>Open |cRXP_PICK_Symbol of Lost Honor|r. Loot |cRXP_LOOT_Symbol of Lost Honor|r (Of Lost Honor)
    .complete 5845,1
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5845 >>Turn in Of Lost Honor
    .accept 5846 >>Accept Of Love and Family
    .target Tirion Fordring
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r
    .turnin 7640 >>Turn in Exorcising Terrordale << Dwarf Paladin/Human Paladin
    .accept 7641 >>Accept The Work of Grimand Elmore (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r
    .turnin 7641 >>Turn in The Work of Grimand Elmore << Dwarf Paladin/Human Paladin
    .accept 7642 >>Accept Collection of Goods (level 60) << Human Paladin/Dwarf Paladin
    .target Grimand Elmore
step << Dwarf Paladin/Human Paladin
    .goto Arathi Highlands,29.30,64.90
    >>Bring |cRXP_LOOT_Arcanite Bar|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring |cRXP_LOOT_Runecloth|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring |cRXP_LOOT_Arthas' Tears|r: from the auction house, a vendor or a profession (Collection of Goods)
    *The arrow points to your next stop
    .complete 7642,4
    .complete 7642,3
    .complete 7642,2
step
    .goto Arathi Highlands,29.30,64.90
    >>Open |cRXP_PICK_Keepsake of Remembrance|r. Loot |cRXP_LOOT_Keepsake of Remembrance|r (The Human, Ras Frostwhisper)
    .complete 5461,1
step
    .goto Western Plaguelands,65.77,75.37
    >>Talk to |cRXP_FRIENDLY_Artist Renfray|r
    .turnin 5846 >>Turn in Of Love and Family
    .accept 5848 >>Accept Of Love and Family
    .target Artist Renfray
step
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r
    .turnin 5461 >>Turn in The Human, Ras Frostwhisper
    .accept 5462 >>Accept The Dying, Ras Frostwhisper (level 57)
    .target Magistrate Marduke
step << Paladin
    .goto Eastern Plaguelands,53.44,58.53
    >>Talk to |cRXP_FRIENDLY_Orthas|r
    .turnin 84319 >>Turn in Oh No Ye Don't! << Paladin
    .accept 84330 >>Accept A Wee Bit O' Necromancy (level 54) << Paladin
    .target Orthas
step
    .goto Eastern Plaguelands,71.63,50.09
    >>Talk to |cRXP_FRIENDLY_Duke Nicholas Zverenhoff|r
    .accept 5251 >>Accept The Archivist (level 55)
    .target Duke Nicholas Zverenhoff
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r
    .accept 5212 >>Accept The Flesh Does Not Lie (level 55)
    .target Betina Bigglezink
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    .turnin 5462 >>Turn in The Dying, Ras Frostwhisper
    .accept 5243 >>Accept Houses of the Holy (level 55)
    .accept 5463 >>Accept Menethil's Gift (level 57)
    .target Leonid Barthalomew the Revered
step
    .goto Eastern Plaguelands,70.88,48.43
    >>Talk to |cRXP_FRIENDLY_Smokey LaRue|r
    .accept 5214 >>Accept The Great Ezra Grimm (level 55)
    .target Smokey LaRue
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_You're at Stratholme. These quests should be in your log:|r
    *The Flesh Does Not Lie
    *The Great Ezra Grimm
    *Houses of the Holy
    *The Archivist
    *The Restless Souls
    *Menethil's Gift
    *Of Love and Family
    *Show Me the Money!
    *A Wee Bit O' Necromancy (Paladin only)
    *Collection of Goods (Human Paladin/Dwarf Paladin only)
    *The Weight of the World (Paladin/Rogue/Priest only)
    *The Weight of the World (Warrior/Shaman/Warlock only)
    *The Weight of the World (Hunter/Mage/Druid only)
    *You get these inside: The Medallion of Faith, Aurius' Reckoning
    *These open after a visit: The Active Agent, The Truth Comes Crashing Down, Above and Beyond
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/54_Dire_Maul_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 51-60
<< Alliance
#name 54 Dire Maul prerequisites (A)
#displayname Before Dire Maul (from level 54)

step
    .goto Moonglade,51.69,45.10
    >>|cRXP_WARN_The quests for Dire Maul, and those before them, open between level 54 and 60. This guide picks them all up before you go in, so at level 60 one trip does the most|r
    *Bring Bolt of Runecloth for The Gordok Ogre Suit
    *Bring Rugged Leather for The Gordok Ogre Suit
    *Bring Rune Thread for The Gordok Ogre Suit
    +Start collecting the quests
step << Warlock
    .goto Burning Steppes,12.69,31.64
    >>Talk to |cRXP_FRIENDLY_Mor'zul Bloodbringer|r
    .accept 7563 >>Accept Rage of Blood (level 60) << Warlock
    .target Mor'zul Bloodbringer
step << Warlock
    .goto Winterspring,64.77,20.84
    >>Kill |cRXP_ENEMY_Moontouched Owlbeast|r, |cRXP_ENEMY_Berserk Owlbeast|r or |cRXP_ENEMY_Crazed Owlbeast|r. Loot |cRXP_LOOT_Raging Beast's Blood|r (Rage of Blood)
    .complete 7563,1
    .mob Moontouched Owlbeast
    .mob Berserk Owlbeast
    .mob Crazed Owlbeast
step
    .goto Moonglade,51.69,45.10
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r
    .accept 5527 >>Accept A Reliquary of Purity (level 56)
    .target Rabine Saturna
step
    .goto Feralas,31.65,43.45
    >>Talk to |cRXP_FRIENDLY_Scholar Runethorn|r
    .accept 7482 >>Accept Elven Legends
    .target Scholar Runethorn
step
    .goto Feralas,30.38,46.17
    >>Talk to |cRXP_FRIENDLY_Latronicus Moonspear|r
    .accept 7488 >>Accept Lethtendris's Web
    .target Latronicus Moonspear
step
    .goto Silithus,63.23,55.35
    >>Open |cRXP_PICK_Dusty Reliquary|r. Loot |cRXP_LOOT_Reliquary of Purity|r (A Reliquary of Purity)
    .complete 5527,1
step << Warlock
    .goto Burning Steppes,12.69,31.64
    >>Talk to |cRXP_FRIENDLY_Mor'zul Bloodbringer|r
    .turnin 7563 >>Turn in Rage of Blood << Warlock
    .accept 7564 >>Accept Wildeyes (level 60) << Warlock
    .target Mor'zul Bloodbringer
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin 7564 >>Turn in Wildeyes << Warlock
    .accept 7623 >>Accept Lord Banehollow (level 60) << Warlock
    .target Gorzeeki Wildeyes
step << Warlock
    .goto Burning Steppes,12.69,31.64
    >>Talk to |cRXP_FRIENDLY_Mor'zul Bloodbringer|r
    .accept 7628 >>Accept Doomsday Candle (level 60) << Warlock
    .accept 7626 >>Accept Bell of Dethmoora (level 60) << Warlock
    .accept 7627 >>Accept Wheel of the Black March (level 60) << Warlock
    .target Mor'zul Bloodbringer
step << Warlock
    .goto Burning Steppes,31.69,66.49
    >>Bring |cRXP_LOOT_Dark Iron Ore|r: from the auction house, a vendor or a profession (Wheel of the Black March)
    >>Bring |cRXP_LOOT_Large Brilliant Shard|r: from the auction house, a vendor or a profession (Wheel of the Black March)
    *The arrow points to your next stop
    .complete 7627,2
    .complete 7627,1
step << Warlock
    .goto Burning Steppes,31.69,66.49
    >>Bring |cRXP_LOOT_Elixir of Shadow Power|r: from the auction house, a vendor or a profession (Bell of Dethmoora)
    *The arrow points to your next stop
    .complete 7626,1
step << Warlock
    .goto Burning Steppes,31.69,66.49
    >>Kill |cRXP_ENEMY_Flamescale Wyrmkin|r or |cRXP_ENEMY_Flamescale Dragonspawn|r (elite, bring help). Loot |cRXP_LOOT_Black Dragonscale|r (Doomsday Candle)
    .complete 7628,1
    .mob Flamescale Wyrmkin
    .mob Flamescale Dragonspawn
step << Warlock
    .goto Blasted Lands,34.13,50.14
    >>Talk to |cRXP_FRIENDLY_Daio the Decrepit|r
    .accept 7581 >>Accept The Prison's Bindings (level 60) << Warlock
    .target Daio the Decrepit
step
    .goto Moonglade,51.69,45.10
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r
    .turnin 5527 >>Turn in A Reliquary of Purity
    .accept 5526 >>Accept Shards of the Felvine (level 56)
    .target Rabine Saturna
step << Warlock
    .goto Felwood,35.93,44.42
    >>Talk to |cRXP_FRIENDLY_Lord Banehollow|r
    .turnin 7623 >>Turn in Lord Banehollow << Warlock
    .accept 7624 >>Accept Ulathek the Traitor (level 60) << Warlock
    .target Lord Banehollow
step << Warlock
    .goto Felwood,40.76,48.42
    >>Kill |cRXP_ENEMY_Ulathek|r. Loot |cRXP_LOOT_The Traitor's Heart|r (Ulathek the Traitor)
    .complete 7624,1
    .mob Ulathek
step << Warlock
    .goto Felwood,35.93,44.42
    >>Talk to |cRXP_FRIENDLY_Lord Banehollow|r
    .turnin 7624 >>Turn in Ulathek the Traitor << Warlock
    .accept 7625 >>Accept Xorothian Stardust (level 60) << Warlock
    .target Lord Banehollow
step << Warlock
    .goto Felwood,36.18,44.46
    >>Get |cRXP_LOOT_Xorothian Stardust|r from |cRXP_FRIENDLY_Ur'dan|r. You may have to buy it or do something for it (Xorothian Stardust)
    .complete 7625,1
    .target Ur'dan
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin 7625 >>Turn in Xorothian Stardust << Warlock
    .turnin 7626 >>Turn in Bell of Dethmoora << Warlock
    .turnin 7627 >>Turn in Wheel of the Black March << Warlock
    .turnin 7628 >>Turn in Doomsday Candle << Warlock
    .accept 7629 >>Accept Imp Delivery (level 60) << Warlock
    .accept 7630 >>Accept Arcanite (level 60) << Warlock
    .target Gorzeeki Wildeyes
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Bring |cRXP_LOOT_Arcanite Bar|r: from the auction house, a vendor or a profession (Arcanite)
    *The arrow points to your next stop
    .complete 7630,1
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin 7630 >>Turn in Arcanite << Warlock
    .target Gorzeeki Wildeyes
step << Warlock
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Go to |cRXP_PICK_J'eevee|r and do what the quest asks (Imp Delivery)
    .complete 7629,1
    .use 18688
    .target J'eevee
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin 7629 >>Turn in Imp Delivery << Warlock
    .target Gorzeeki Wildeyes
step << Warlock
    .goto Burning Steppes,12.69,31.64
    >>Talk to |cRXP_FRIENDLY_Mor'zul Bloodbringer|r
    .accept 7631 >>Accept Dreadsteed of Xoroth (level 60) << Warlock
    .target Mor'zul Bloodbringer
step
    .goto Feralas,76.91,37.35
    >>Talk to |cRXP_FRIENDLY_Azj'Tordin|r
    .accept 7441 >>Accept Pusillin and the Elder Azj'Tordin
    .target Azj'Tordin
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_You're at Dire Maul. These quests should be in your log:|r
    *Lethtendris's Web
    *Pusillin and the Elder Azj'Tordin
    *Shards of the Felvine
    *Elven Legends
    *The Prison's Bindings (Warlock only)
    *Dreadsteed of Xoroth (Warlock only)
    *You get these inside: The Gordok Ogre Suit, Free Knot!, The Gordok Taste Test, The Madness Within, Garona: A Study on Stealth and Treachery (Rogue only), Codex of Defense (Warrior only), The Arcanist's Cookbook (Mage only), The Light and How To Swing It (Paladin only), Harnessing Shadows (Warlock only), The Greatest Race of Hunters (Hunter only), Holy Bologna: What the Light Won't Tell You (Priest only), Frost Shock and You (Shaman only), The Emerald Dream... (Druid only), Unfinished Gordok Business, The Treasure of the Shen'dralar, Arcane Refreshment (Mage only), Nostro's Compendium (Warrior/Paladin only), The Forging of Quel'Serrar (Warrior/Paladin only)
    +Ready to go in
]])

-- Source: guides/alliance/prerequisites/55_The_Shapers_Terrace_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 51-60
<< Alliance
#name 55 The Shaper's Terrace prerequisites (A)
#displayname Before The Shaper's Terrace (from level 55)

step
    .goto Ironforge,71.50,15.74
    >>Talk to |cRXP_FRIENDLY_Curator Thorius|r
    .accept 95924 >>Accept Panic at the Digsite
    .accept 95925 >>Accept Mapping the Way Forward
    .target Curator Thorius
step
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_You're at The Shaper's Terrace. These quests should be in your log:|r
    *Panic at the Digsite
    *Mapping the Way Forward
    +Ready to go in
]])
