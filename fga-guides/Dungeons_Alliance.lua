-- Auto-generated from guides/alliance/dungeons/*.txt by scripts/build_plugin.py
-- Do not edit directly; edit the .txt sources and re-run scripts/build_plugin.py.

if UnitFactionGroup("player") ~= "Alliance" then return end
if not RXPGuides or not RXPGuides.RegisterGuide then return end

-- Source: guides/alliance/dungeons/09_The_Hall_of_Thanes_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 1-10
<< Alliance
#name 09 The Hall of Thanes quests (A)
#displayname The Hall of Thanes (from level 9)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Dun Morogh,77.36,61.31
    >>Start in: |cRXP_PICK_Dun Morogh|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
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
    .turnin -96391 >>Turn in Underground Map
    .target Earthseer Farsen
step
    .goto Dun Morogh,64.87,58.47
    >>Talk to |cRXP_FRIENDLY_Earthseer Farsen|r
    .accept 96393 >>Accept Old Ironforge Incursion
    .target Earthseer Farsen
    .isQuestTurnedIn 96391
step
    .goto Ironforge,33.01,48.23
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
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
    >>|cRXP_WARN_Before you enter The Hall of Thanes: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 96393,1 >>Old Ironforge Incursion
    .accept 96394,1 >>The Restless Dead
    .accept 96403,1 >>Important Heirlooms
    *You get these inside: The Treaty of Understanding, An Ancient Grudge
    +Ready to enter The Hall of Thanes
step
    #completewith inside1
    .goto Ironforge,27.63,47.83
    >>|cRXP_WARN_Along the way in The Hall of Thanes|r
    >>Kill 15 |cRXP_ENEMY_Enraged Apparition|r (The Restless Dead)
    >>Kill 10 |cRXP_ENEMY_Tormented Soul|r (The Restless Dead)
    >>Open |cRXP_PICK_Dwarven Heirloom|r. Loot 8 |cRXP_LOOT_Dwarven Heirloom|r (Important Heirlooms)
    .complete -96394,1
    .complete -96394,2
    .complete -96403,1
    .mob Enraged Apparition
    .mob Tormented Soul
    .isOnQuest 96394,96403
step
    .goto Ironforge,27.63,47.83
    >>|cRXP_WARN_Enter The Hall of Thanes with a group|r
    >>Talk to |cRXP_FRIENDLY_Ghostly Attendant|r
    .accept 96395 >>Accept An Ancient Grudge (level 10)
    .target Ghostly Attendant
step
    .goto Ironforge,27.63,47.83
    >>|cRXP_WARN_Still inside The Hall of Thanes|r
    >>Kill |cRXP_ENEMY_Faldrim Anvilmar|r (An Ancient Grudge)
    .complete -96395,1
    .mob Faldrim Anvilmar
    .isOnQuest 96395
step
    .goto Ironforge,27.63,47.83
    >>|cRXP_WARN_Still inside The Hall of Thanes|r
    >>Talk to |cRXP_FRIENDLY_Ghostly Attendant|r
    .turnin -96395 >>Turn in An Ancient Grudge
    .target Ghostly Attendant
step
    .goto Ironforge,27.63,47.83
    >>|cRXP_WARN_Still inside The Hall of Thanes|r
    >>Kill |cRXP_ENEMY_Durgen Dirgehammer|r. Loot |cRXP_LOOT_Durgen Dirgehammer's Head|r (Old Ironforge Incursion)
    .complete -96393,1
    .mob Durgen Dirgehammer
    .isOnQuest 96393
step
    #label inside1
    .goto Ironforge,27.63,47.83
    >>|cRXP_WARN_Still inside The Hall of Thanes|r
    >>Open |cRXP_PICK_Treaty of Understanding|r until you get |cRXP_LOOT_Treaty of Understanding|r, then use it to start the quest
    .collect 281030,1,98423
    .use 281030
    .accept 98423 >>Accept The Treaty of Understanding
step
    .goto Ironforge,27.63,47.83
    >>|cRXP_WARN_Before you leave The Hall of Thanes: get what is still missing|r
    >>Kill 15 |cRXP_ENEMY_Enraged Apparition|r (The Restless Dead)
    >>Kill 10 |cRXP_ENEMY_Tormented Soul|r (The Restless Dead)
    >>Open |cRXP_PICK_Dwarven Heirloom|r. Loot 8 |cRXP_LOOT_Dwarven Heirloom|r (Important Heirlooms)
    .complete -96394,1
    .complete -96394,2
    .complete -96403,1
    .mob Enraged Apparition
    .mob Tormented Soul
    .isOnQuest 96394,96403
step
    .goto Ironforge,32.18,44.50
    >>Talk to |cRXP_FRIENDLY_Thom Filch|r
    .turnin -96403 >>Turn in Important Heirlooms
    .target Thom Filch
step
    .goto Ironforge,33.01,48.23
    >>Talk to |cRXP_FRIENDLY_Afadra Dunwall|r
    .turnin -96394 >>Turn in The Restless Dead
    .target Afadra Dunwall
step
    #label travel1
    .goto Ironforge,39.09,56.20
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .turnin -96393 >>Turn in Old Ironforge Incursion
    .turnin -98423 >>Turn in The Treaty of Understanding
    .target King Magni Bronzebeard
]])

-- Source: guides/alliance/dungeons/10_The_Deadmines_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 1-10
<< Alliance
#name 10 The Deadmines quests (A)
#displayname The Deadmines (from level 10)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Westfall,52.48,52.97
    >>Start in: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>|cRXP_WARN_The quests for The Deadmines, and those before them, open between level 10 and 20. This guide picks them all up before you go in, so at level 20 one trip does the most|r
    *Bring 10 Rough Dynamite for A Dynamite Plan
    +Start collecting the quests
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r in Sentinel Hill, in the inn
    .accept 92742 >>Accept Testing the Wells
    .accept 92744 >>Accept Murloc Gills
    .target Alba Fairmoon
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r in Sentinel Hill, at the stone tower, on the ground floor
    .accept 65 >>Accept The Defias Brotherhood (level 14)
    .target Gryan Stoutmantle
step
    .goto Redridge Mountains,21.39,45.35
    >>Next stop: |cRXP_PICK_Redridge Mountains|r
    >>Nearest flight point: |cRXP_PICK_Lakeshire, Redridge Mountains|r
    >>Talk to |cRXP_FRIENDLY_Wiley the Black|r in Lakeshire, upstairs in the inn
    .turnin -65 >>Turn in The Defias Brotherhood
    .target Wiley the Black
step
    .goto Redridge Mountains,21.39,45.35
    >>Talk to |cRXP_FRIENDLY_Wiley the Black|r in Lakeshire, upstairs in the inn
    .accept 132 >>Accept The Defias Brotherhood (level 14)
    .target Wiley the Black
    .isQuestTurnedIn 65
step
    .goto Westfall,56.62,18.69
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>Open |cRXP_PICK_Jansen Stead Water Well|r. Loot |cRXP_LOOT_Jansen Stead Water Sample|r. You need |cRXP_LOOT_Well Water Sample Kit|r for this, which the quest gives you (Testing the Wells)
    .complete -92742,1
    .use 254545
    .isOnQuest 92742
step
    .goto Westfall,34.67,18.42
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>Along the shoreline of Westfall: Kill |cRXP_ENEMY_Murloc Netter|r, |cRXP_ENEMY_Murloc Minor Oracle|r or |cRXP_ENEMY_Murloc Warrior|r. Loot 7 |cRXP_LOOT_Longshore Murloc Gill|r (Murloc Gills)
    >>|cRXP_WARN_Optional|r: |cRXP_LOOT_Captain Sander's Treasure Map|r may drop here. Its quest, Captain Sander's Hidden Treasure, is not needed for The Deadmines
    .complete -92744,1
    .mob Murloc Netter
    .mob Murloc Minor Oracle
    .mob Murloc Warrior
    .isOnQuest 92744
step
    .goto Westfall,46.08,38.14
    >>Open |cRXP_PICK_Molsen Farm Water Well|r. Loot |cRXP_LOOT_Molsen Farm Water Sample|r. You need |cRXP_LOOT_Well Water Sample Kit|r for this, which the quest gives you (Testing the Wells)
    .complete -92742,2
    .use 254545
    .isOnQuest 92742
step
    .goto Westfall,52.48,52.97
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r in Sentinel Hill, in the inn
    .turnin -92742 >>Turn in Testing the Wells
    .turnin -92744 >>Turn in Murloc Gills
    .target Alba Fairmoon
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r in Sentinel Hill, in the inn
    .accept 92745 >>Accept The State of the Mines
    .target Alba Fairmoon
    .isQuestTurnedIn 92742
    .isQuestTurnedIn 92744
step
    .goto Westfall,30.26,47.55
    >>In the Gold Coast Quarry: Kill 6 |cRXP_ENEMY_Riverpaw Miner|r (The State of the Mines)
    .complete -92745,2
    .mob Riverpaw Miner
    .isOnQuest 92745
step
    .goto Westfall,45.32,20.46
    >>In the Jangolode Mine: Kill 4 |cRXP_ENEMY_Kobold Digger|r (The State of the Mines)
    .complete -92745,1
    .mob Kobold Digger
    .isOnQuest 92745
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r in Sentinel Hill, in the inn
    .turnin -92745 >>Turn in The State of the Mines
    .target Alba Fairmoon
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r in Sentinel Hill, in the inn
    .accept 92747 >>Accept Moonbrook Espionage
    .target Alba Fairmoon
    .isQuestTurnedIn 92745
step
    .goto Westfall,43.42,68.19
    >>In Moonbrook: Open |cRXP_PICK_Suspicious Crate|r. Loot 8 |cRXP_LOOT_Suspicious Industrial Supplies|r (Moonbrook Espionage)
    .complete -92747,1
    .isOnQuest 92747
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r in Sentinel Hill, in the inn
    .turnin -92747 >>Turn in Moonbrook Espionage
    .target Alba Fairmoon
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r in Sentinel Hill, in the inn
    .accept 92748 >>Accept Explosive Consultation
    .target Alba Fairmoon
    .isQuestTurnedIn 92747
step
    .goto Westfall,56.33,47.52
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r in Sentinel Hill, at the stone tower, on the ground floor
    .turnin -132 >>Turn in The Defias Brotherhood
    .target Gryan Stoutmantle
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r in Sentinel Hill, at the stone tower, on the ground floor
    .accept 135 >>Accept The Defias Brotherhood (level 14)
    .target Gryan Stoutmantle
    .isQuestTurnedIn 132
step
    .goto Stormwind City,61.88,30.56
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r in the Dwarven District
    .turnin -92748 >>Turn in Explosive Consultation
    .target Sprite Jumpsprocket
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r in the Dwarven District
    .accept 92749 >>Accept A Dynamite Plan
    .target Sprite Jumpsprocket
    .isQuestTurnedIn 92748
step
    .goto Stormwind City,61.88,30.56
    >>Bring 10 |cRXP_LOOT_Rough Dynamite|r: from the auction house, a vendor or a profession (A Dynamite Plan)
    *The arrow points to your next stop
    .complete -92749,1
    .isOnQuest 92749
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r in the Dwarven District
    .turnin -92749 >>Turn in A Dynamite Plan
    .target Sprite Jumpsprocket
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r in the Dwarven District
    .accept 92750 >>Accept Detonation at a Distance
    .target Sprite Jumpsprocket
    .isQuestTurnedIn 92748
step
    .goto Stormwind City,62.63,34.11
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Shoni the Shilent|r
    .accept 2040 >>Accept Underground Assault (level 15)
    .target Shoni the Shilent
step
    .goto Stormwind City,80.28,70.07
    >>Talk to |cRXP_FRIENDLY_Jasper Fel|r
    .turnin -92750 >>Turn in Detonation at a Distance
    .target Jasper Fel
step
    .goto Stormwind City,80.28,70.07
    >>Talk to |cRXP_FRIENDLY_Jasper Fel|r
    .accept 92751 >>Accept Detonation at a Distance
    .target Jasper Fel
    .isQuestTurnedIn 92750
step
    .goto Stormwind City,78.31,70.74
    >>Talk to |cRXP_FRIENDLY_Master Mathias Shaw|r upstairs at the barracks
    .turnin -135 >>Turn in The Defias Brotherhood
    .target Master Mathias Shaw
step
    .goto Stormwind City,78.31,70.74
    >>Talk to |cRXP_FRIENDLY_Master Mathias Shaw|r upstairs at the barracks
    .accept 141 >>Accept The Defias Brotherhood (level 14)
    .target Master Mathias Shaw
    .isQuestTurnedIn 135
step
    .goto Stormwind City,70.31,40.82
    >>Talk to |cRXP_FRIENDLY_Wilder Thistlenettle|r
    .accept 168 >>Accept Collecting Memories (level 14)
    .accept 167 >>Accept Oh Brother... (level 15)
    .target Wilder Thistlenettle
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r in the Dwarven District
    .turnin -92751 >>Turn in Detonation at a Distance
    .target Sprite Jumpsprocket
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r in the Dwarven District
    .accept 92752 >>Accept Explosive Consultation
    .target Sprite Jumpsprocket
    .isQuestTurnedIn 92749
    .isQuestTurnedIn 92751
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .accept 1650 >>Accept The Tome of Valor (level 20) << Dwarf Paladin/Human Paladin
    .target Duthorian Rall
    *Only if you have done The Tome of Valor (1649)
    .isQuestTurnedIn 1649
step
    .goto Westfall,56.33,47.52
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r in Sentinel Hill, at the stone tower, on the ground floor
    .turnin -141 >>Turn in The Defias Brotherhood
    .target Gryan Stoutmantle
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r in Sentinel Hill, at the stone tower, on the ground floor
    .accept 142 >>Accept The Defias Brotherhood (level 14)
    .target Gryan Stoutmantle
    .isQuestTurnedIn 141
step
    .goto Westfall,52.48,52.97
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r in Sentinel Hill, in the inn
    .turnin -92752 >>Turn in Explosive Consultation
    .target Alba Fairmoon
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r in Sentinel Hill, in the inn
    .accept 92753 >>Accept Destruction in Deadmines
    .target Alba Fairmoon
    .isQuestTurnedIn 92752
step
    .goto Westfall,45.10,69.33
    >>Kill |cRXP_ENEMY_Defias Messenger|r. Loot |cRXP_LOOT_A Mysterious Message|r (The Defias Brotherhood)
    .complete -142,1
    .mob Defias Messenger
    .isOnQuest 142
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r in Sentinel Hill, at the stone tower, on the ground floor
    .turnin -142 >>Turn in The Defias Brotherhood
    .target Gryan Stoutmantle
step
    .goto Westfall,55.68,47.50
    >>Talk to |cRXP_FRIENDLY_The Defias Traitor|r in Sentinel Hill
    .accept 155 >>Accept The Defias Brotherhood (level 14)
    .target The Defias Traitor
    .isQuestTurnedIn 142
step
    .goto Westfall,42.55,71.53
    >>Escort The Defias Traitor to discover where VanCleef is hiding (The Defias Brotherhood)
    .complete -155,1
    .isOnQuest 155
step << Dwarf Paladin/Human Paladin
    .goto Westfall,41.69,89.24
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>Talk to |cRXP_FRIENDLY_Daphne Stilwell|r
    .turnin -1650 >>Turn in The Tome of Valor << Dwarf Paladin/Human Paladin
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
    .complete -1651,1
    .isOnQuest 1651
step << Dwarf Paladin/Human Paladin
    .goto Westfall,41.69,89.24
    >>Talk to |cRXP_FRIENDLY_Daphne Stilwell|r
    .turnin -1651 >>Turn in The Tome of Valor << Dwarf Paladin/Human Paladin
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
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r in Sentinel Hill, at the stone tower, on the ground floor
    .turnin -155 >>Turn in The Defias Brotherhood
    .target Gryan Stoutmantle
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r in Sentinel Hill, at the stone tower, on the ground floor
    .accept 166 >>Accept The Defias Brotherhood (level 14)
    .target Gryan Stoutmantle
    .isQuestTurnedIn 155
step
    .goto Westfall,56.67,47.35
    >>Talk to |cRXP_FRIENDLY_Scout Riell|r in Sentinel Hill, at the top of the tower
    .accept 214 >>Accept Red Silk Bandanas (level 14)
    .target Scout Riell
    .isQuestTurnedIn 155
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .turnin -1652 >>Turn in The Tome of Valor << Dwarf Paladin/Human Paladin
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
    >>Next stop: |cRXP_PICK_Dun Morogh|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .turnin -1653 >>Turn in The Test of Righteousness << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isOnQuest 1653
step << Dwarf Paladin/Human Paladin
    .goto Dun Morogh,52.49,36.92
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .accept 1654 >>Accept The Test of Righteousness (level 20) << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isQuestTurnedIn 1653
step << Dwarf Paladin/Human Paladin
    .goto Loch Modan,35.95,44.91
    >>Next stop: |cRXP_PICK_Loch Modan|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
    >>Talk to |cRXP_FRIENDLY_Bailor Stonehand|r in Thelsamar
    .accept 1655 >>Accept Bailor's Ore Shipment (level 20) << Dwarf Paladin/Human Paladin
    .target Bailor Stonehand
    .isOnQuest 1654
step
    >>|cRXP_WARN_You now have every quest for The Deadmines that starts outside. If one isn't ticked, go back and get it|r
    .accept 92753,1 >>Destruction in Deadmines
    .accept 214,1 >>Red Silk Bandanas
    .accept 168,1 >>Collecting Memories
    .accept 166,1 >>The Defias Brotherhood
    .accept 167,1 >>Oh Brother...
    .accept 2040,1 >>Underground Assault
    *Also The Test of Righteousness (Dwarf Paladin/Human Paladin only), if you could take it
    *Also Bailor's Ore Shipment (Dwarf Paladin/Human Paladin only), if you could take it
    *Next, outside the instance: Red Silk Bandanas, Oh Brother..., Collecting Memories
    *Next, outside the instance: Bailor's Ore Shipment, The Test of Righteousness << Dwarf Paladin/Human Paladin
    +I have all the quests for The Deadmines
step << Dwarf Paladin/Human Paladin
    .goto Loch Modan,71.60,21.61
    >>Open |cRXP_PICK_Bailor's Ore|r. Loot |cRXP_LOOT_Jordan's Ore Shipment|r (Bailor's Ore Shipment)
    .complete -1655,1
    .isOnQuest 1655
step << Dwarf Paladin/Human Paladin
    .goto Loch Modan,35.95,44.91
    >>Talk to |cRXP_FRIENDLY_Bailor Stonehand|r in Thelsamar
    .turnin -1655 >>Turn in Bailor's Ore Shipment << Dwarf Paladin/Human Paladin
    .target Bailor Stonehand
    .isOnQuest 1655
step << Dwarf Paladin/Human Paladin
    .goto Westfall,42.19,76.83
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>You got |cRXP_LOOT_Jordan's Refined Ore Shipment|r for turning in Bailor's Ore Shipment (The Test of Righteousness)
    *The arrow points to your next stop
    .complete -1654,2
    .isOnQuest 1654
step
    .goto Westfall,42.19,76.83
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>Kill |cRXP_ENEMY_Defias Digger|r, |cRXP_ENEMY_Defias Worker|r or |cRXP_ENEMY_Defias Watchman|r (elite, bring help). Loot 10 |cRXP_LOOT_Red Silk Bandana|r (Red Silk Bandanas)
    *Red Silk Bandanas: outside the instance, before you go in. There is more of it inside
    .complete -214,1
    .mob Defias Digger
    .mob Defias Worker
    .mob Defias Watchman
    .isOnQuest 214
step
    .goto Westfall,42.22,82.61
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>Kill |cRXP_ENEMY_Foreman Thistlenettle|r (elite, bring help). Loot |cRXP_LOOT_Thistlenettle's Badge|r (Oh Brother...)
    >>Kill |cRXP_ENEMY_Skeletal Miner|r, |cRXP_ENEMY_Undead Dynamiter|r or |cRXP_ENEMY_Undead Excavator|r (elite, bring help). Loot 4 |cRXP_LOOT_Miners' Union Card|r (Collecting Memories)
    *Oh Brother..., Collecting Memories: outside the instance, before you go in
    .complete -167,1
    .complete -168,1
    .mob Foreman Thistlenettle
    .mob Skeletal Miner
    .mob Undead Dynamiter
    .mob Undead Excavator
    .isOnQuest 167,168
step
    .goto Westfall,42.50,71.70
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>|cRXP_WARN_Before you enter The Deadmines: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 92753,1 >>Destruction in Deadmines
    .accept 214,1 >>Red Silk Bandanas
    .accept 168,1 >>Collecting Memories
    .accept 166,1 >>The Defias Brotherhood
    .accept 167,1 >>Oh Brother...
    .accept 2040,1 >>Underground Assault
    *Also The Test of Righteousness (Dwarf Paladin/Human Paladin only), if you could take it
    *You get these inside: The Unsent Letter
    +Ready to enter The Deadmines
step << Dwarf Paladin/Human Paladin
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_Enter The Deadmines with a group|r
    >>Kill |cRXP_ENEMY_Goblin Woodcarver|r. Loot |cRXP_LOOT_Whitestone Oak Lumber|r (The Test of Righteousness)
    .complete -1654,1
    .mob Goblin Woodcarver
    .isOnQuest 1654
step
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_Enter The Deadmines with a group|r
    >>Kill |cRXP_ENEMY_Sneed's Shredder|r. Loot |cRXP_LOOT_Gnoam Sprecklesprocket|r (Underground Assault)
    .complete -2040,1
    .mob Sneed's Shredder
    .isOnQuest 2040
step
    #completewith inside1
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_On the way in The Deadmines|r
    >>Open |cRXP_PICK_Defias Gunpowder|r. Loot |cRXP_LOOT_Defias Gunpowder|r and use it on the |cRXP_PICK_Defias Cannon|r: it blows open the door to the ship
    .itemcount 5397,<1
    .collect 5397,1
step
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_Still inside The Deadmines|r
    >>Plant the |cRXP_LOOT_Extra-Destructive Explosives|r by the forge in the Goblin Foundry, the room of |cRXP_ENEMY_Gilnid|r. The quest gives you the explosives (Destruction in Deadmines)
    .complete -92753,1
    .use 254553
    .isOnQuest 92753
step
    #label inside1
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_Still inside The Deadmines|r
    >>Kill |cRXP_ENEMY_Edwin VanCleef|r (elite, bring help) until you get |cRXP_LOOT_An Unsent Letter|r, then use it to start the quest
    .mob Edwin VanCleef
    .collect 2874,1,373
    .use 2874
    .accept 373 >>Accept The Unsent Letter (level 16)
step
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_Still inside The Deadmines|r
    >>Kill |cRXP_ENEMY_Edwin VanCleef|r. Loot |cRXP_LOOT_Head of VanCleef|r (The Defias Brotherhood)
    .complete -166,1
    .mob Edwin VanCleef
    .isOnQuest 166
step
    .goto Westfall,38.68,83.70
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    *She waits outside, by the exit at the back of The Deadmines, past Edwin VanCleef. Walk out there: don't use your hearthstone first
    .turnin -92753 >>Turn in Destruction in Deadmines
    .target Alba Fairmoon
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r in Sentinel Hill, at the stone tower, on the ground floor
    .turnin -166 >>Turn in The Defias Brotherhood
    .target Gryan Stoutmantle
step
    .goto Westfall,56.67,47.35
    >>Talk to |cRXP_FRIENDLY_Scout Riell|r in Sentinel Hill, at the top of the tower
    .turnin -214 >>Turn in Red Silk Bandanas
    .target Scout Riell
step
    .goto Stormwind City,57.74,47.86
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Baros Alexston|r
    .turnin -373 >>Turn in The Unsent Letter
    .target Baros Alexston
step
    .goto Stormwind City,62.63,34.11
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Shoni the Shilent|r
    .turnin -2040 >>Turn in Underground Assault
    .target Shoni the Shilent
step
    #label travel1
    .goto Stormwind City,70.31,40.82
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Wilder Thistlenettle|r
    .turnin -167 >>Turn in Oh Brother...
    .turnin -168 >>Turn in Collecting Memories
    .target Wilder Thistlenettle
step << Dwarf Paladin/Human Paladin
    #completewith travel2
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Dwarf Paladin/Human Paladin
    .goto Darkshore,37.40,40.13
    >>Next stop: |cRXP_PICK_Darkshore|r
    >>Nearest flight point: |cRXP_PICK_Auberdine, Darkshore|r
    >>Talk to |cRXP_FRIENDLY_Thundris Windweaver|r in Auberdine
    .accept 1442 >>Accept Seeking the Kor Gem (level 20) << Dwarf Paladin/Human Paladin
    .target Thundris Windweaver
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Darkshore,31.72,92.14
    >>Kill |cRXP_ENEMY_Blackfathom Oracle|r (elite, bring help). Loot |cRXP_LOOT_Corrupted Kor Gem|r (Seeking the Kor Gem)
    .complete -1442,1
    .mob Blackfathom Oracle
    .isOnQuest 1442
step << Dwarf Paladin/Human Paladin
    #label travel2
    .goto Darkshore,37.40,40.13
    >>Talk to |cRXP_FRIENDLY_Thundris Windweaver|r in Auberdine
    .turnin -1442 >>Turn in Seeking the Kor Gem << Dwarf Paladin/Human Paladin
    .target Thundris Windweaver
    .isOnQuest 1442
step << Dwarf Paladin/Human Paladin
    #completewith travel3
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Silverpine Forest,44.80,67.80
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>You got |cRXP_LOOT_Purified Kor Gem|r for turning in Seeking the Kor Gem (The Test of Righteousness)
    *The arrow points to your next stop
    .complete -1654,4
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Before you enter Shadowfang Keep: get your group together|r
    *Also The Test of Righteousness (Dwarf Paladin/Human Paladin only), if you could take it
    +Ready to enter Shadowfang Keep
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    #completewith inside2
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_On the way in Shadowfang Keep|r
    >>After |cRXP_ENEMY_Rethilgore|r, free the prisoner in the cell beside him: he opens the door to the courtyard
    +Done
step << Dwarf Paladin/Human Paladin
    #label inside2
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Enter Shadowfang Keep with a group|r
    >>Open |cRXP_PICK_Jordan's Hammer|r. Loot |cRXP_LOOT_Jordan's Smithing Hammer|r (The Test of Righteousness)
    .complete -1654,3
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Dun Morogh,52.49,36.92
    >>Next stop: |cRXP_PICK_Dun Morogh|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .turnin -1654 >>Turn in The Test of Righteousness << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Dun Morogh,52.49,36.92
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .accept 1806 >>Accept The Test of Righteousness (level 20) << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isQuestTurnedIn 1654
step << Dwarf Paladin/Human Paladin
    #label travel3
    .goto Dun Morogh,52.49,36.92
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .turnin -1806 >>Turn in The Test of Righteousness << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isOnQuest 1806
]])

-- Source: guides/alliance/dungeons/13_Wailing_Caverns_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 11-20
<< Alliance
#name 13 Wailing Caverns quests (A)
#displayname Wailing Caverns (from level 13)

step
    #completewith travel1
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto The Barrens,62.37,37.62
    >>Start in: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>|cRXP_WARN_The quests for Wailing Caverns, and those before them, open between level 13 and 18. This guide picks them all up before you go in, so at level 18 one trip does the most|r
    +Start collecting the quests
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r in Ratchet
    .accept 865 >>Accept Raptor Horns
    .target Mebok Mizzyrix
step
    .goto The Barrens,63.09,37.61
    >>Talk to |cRXP_FRIENDLY_Crane Operator Bigglefuzz|r in Ratchet
    .accept 959 >>Accept Trouble at the Docks (level 14)
    .target Crane Operator Bigglefuzz
step
    .goto The Barrens,60.25,32.21
    >>Kill |cRXP_ENEMY_Sunscale Scytheclaw|r or |cRXP_ENEMY_Ishamuhale|r. Loot 5 |cRXP_LOOT_Intact Raptor Horn|r (Raptor Horns)
    .complete -865,1
    .mob Sunscale Scytheclaw
    .mob Ishamuhale
    .isOnQuest 865
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r in Ratchet
    .turnin -865 >>Turn in Raptor Horns
    .target Mebok Mizzyrix
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r in Ratchet
    .accept 1491 >>Accept Smart Drinks
    .target Mebok Mizzyrix
    .isQuestTurnedIn 865
step
    .goto The Barrens,45.99,35.66
    >>Talk to |cRXP_FRIENDLY_Nalpak|r in the cave above the entrance
    .accept 1486 >>Accept Deviate Hides
    .target Nalpak
step
    .goto The Barrens,46.01,35.74
    >>Talk to |cRXP_FRIENDLY_Ebru|r in the cave above the entrance
    .accept 1487 >>Accept Deviate Eradication (level 15)
    .target Ebru
step
    .goto The Barrens,46.83,34.66
    >>|cRXP_WARN_You now have every quest for Wailing Caverns that starts outside. If one isn't ticked, go back and get it|r
    .accept 1486,1 >>Deviate Hides
    .accept 1491,1 >>Smart Drinks
    .accept 959,1 >>Trouble at the Docks
    .accept 1487,1 >>Deviate Eradication
    *Next, outside the instance: Trouble at the Docks, Deviate Hides, Smart Drinks
    +I have all the quests for Wailing Caverns
step
    .goto The Barrens,46.83,34.66
    >>Kill |cRXP_ENEMY_Mad Magglish|r (elite, bring help). Loot |cRXP_LOOT_99-Year-Old Port|r (Trouble at the Docks)
    *Trouble at the Docks: outside the instance, before you go in
    .complete -959,1
    .mob Mad Magglish
    .isOnQuest 959
step
    .goto The Barrens,47.41,33.39
    >>Kill |cRXP_ENEMY_Deviate Creeper|r, |cRXP_ENEMY_Deviate Slayer|r or |cRXP_ENEMY_Deviate Lurker|r (elite, bring help). Loot 20 |cRXP_LOOT_Deviate Hide|r (Deviate Hides)
    *Deviate Hides: outside the instance, before you go in. There is more of it inside
    .complete -1486,1
    .mob Deviate Creeper
    .mob Deviate Slayer
    .mob Deviate Lurker
    .isOnQuest 1486
step
    .goto The Barrens,48.25,32.24
    >>Kill |cRXP_ENEMY_Devouring Ectoplasm|r (elite, bring help). Loot 6 |cRXP_LOOT_Wailing Essence|r (Smart Drinks)
    *Smart Drinks: outside the instance, before you go in. There is more of it inside
    .complete -1491,1
    .mob Devouring Ectoplasm
    .isOnQuest 1491
step
    .goto The Barrens,46.00,36.50
    >>|cRXP_WARN_Before you enter Wailing Caverns: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 1486,1 >>Deviate Hides
    .accept 1491,1 >>Smart Drinks
    .accept 959,1 >>Trouble at the Docks
    .accept 1487,1 >>Deviate Eradication
    *You get these inside: The Glowing Shard
    +Ready to enter Wailing Caverns
step
    #completewith inside1
    .goto The Barrens,46.00,36.50
    >>|cRXP_WARN_Along the way in Wailing Caverns|r
    >>Kill 7 |cRXP_ENEMY_Deviate Ravager|r (Deviate Eradication)
    >>Kill 7 |cRXP_ENEMY_Deviate Viper|r (Deviate Eradication)
    >>Kill 7 |cRXP_ENEMY_Deviate Shambler|r (Deviate Eradication)
    >>Kill 7 |cRXP_ENEMY_Deviate Dreadfang|r (Deviate Eradication)
    .complete -1487,1
    .complete -1487,2
    .complete -1487,3
    .complete -1487,4
    .mob Deviate Ravager
    .mob Deviate Viper
    .mob Deviate Shambler
    .mob Deviate Dreadfang
    .isOnQuest 1487
step
    #label inside1
    .goto The Barrens,46.00,36.50
    >>|cRXP_WARN_Enter Wailing Caverns with a group|r
    >>Once Lord Cobrahn, Lady Anacondra, Lord Pythas and Lord Serpentis are dead, talk to the Disciple of Naralex by the entrance and protect him: Mutanus comes at the end
    >>Kill |cRXP_ENEMY_Mutanus the Devourer|r (elite, bring help) until you get |cRXP_LOOT_Glowing Shard|r, then use it to start the quest
    .mob Mutanus the Devourer
    .collect 10441,1,6981
    .use 10441
    .accept 6981 >>Accept The Glowing Shard (level 15)
step
    .goto The Barrens,46.00,36.50
    >>|cRXP_WARN_Before you leave Wailing Caverns: get what is still missing|r
    >>Kill 7 |cRXP_ENEMY_Deviate Ravager|r (Deviate Eradication)
    >>Kill 7 |cRXP_ENEMY_Deviate Viper|r (Deviate Eradication)
    >>Kill 7 |cRXP_ENEMY_Deviate Shambler|r (Deviate Eradication)
    >>Kill 7 |cRXP_ENEMY_Deviate Dreadfang|r (Deviate Eradication)
    .complete -1487,1
    .complete -1487,2
    .complete -1487,3
    .complete -1487,4
    .mob Deviate Ravager
    .mob Deviate Viper
    .mob Deviate Shambler
    .mob Deviate Dreadfang
    .isOnQuest 1487
step
    .goto The Barrens,45.99,35.66
    >>Talk to |cRXP_FRIENDLY_Nalpak|r in the cave above the entrance
    .turnin -1486 >>Turn in Deviate Hides
    .target Nalpak
step
    .goto The Barrens,46.01,35.74
    >>Talk to |cRXP_FRIENDLY_Ebru|r in the cave above the entrance
    .turnin -1487 >>Turn in Deviate Eradication
    .target Ebru
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r in Ratchet
    .turnin -1491 >>Turn in Smart Drinks
    .target Mebok Mizzyrix
step
    .goto The Barrens,63.09,37.61
    >>Talk to |cRXP_FRIENDLY_Crane Operator Bigglefuzz|r in Ratchet
    .turnin -959 >>Turn in Trouble at the Docks
    .target Crane Operator Bigglefuzz
step
    .goto The Barrens,62.98,37.22
    >>Talk to |cRXP_FRIENDLY_Sputtervalve|r or do what the quest asks there (The Glowing Shard)
    .complete -6981,1
    .use 10441
    .target Sputtervalve
    .isOnQuest 6981
step
    #label travel1
    .goto The Barrens,48.18,32.78
    >>Talk to |cRXP_FRIENDLY_Falla Sagewind|r on top of the mountain
    .turnin -6981 >>Turn in The Glowing Shard
    .target Falla Sagewind
]])

-- Source: guides/alliance/dungeons/15_Ruins_of_Lordaeron_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 11-20
<< Alliance
#name 15 Ruins of Lordaeron quests (A)
#displayname Ruins of Lordaeron (from level 15)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,72.41,11.37
    >>Start in: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>|cRXP_WARN_Before you enter Ruins of Lordaeron: get your group together|r
    *You get these inside: Abominable Creatures, Remember That I Love You, Crest of Lordaeron, Bloodied Insignia
    +Ready to enter Ruins of Lordaeron
step
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_Enter Ruins of Lordaeron with a group|r
    >>Talk to |cRXP_FRIENDLY_Captain Truman|r
    .accept 95250 >>Accept Abominable Creatures
    .target Captain Truman
step
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_Still inside Ruins of Lordaeron|r
    >>Kill |cRXP_ENEMY_The Baron|r. Loot |cRXP_LOOT_Head of the Baron|r (Abominable Creatures)
    .complete -95250,1
    .mob The Baron
    .isOnQuest 95250
step
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_Still inside Ruins of Lordaeron|r
    >>Look out for |cRXP_LOOT_Blood-Stained Parchment|r in here and use it to start the quest. Where it drops isn't known yet
    .collect 251270,1,92415
    .use 251270
    .accept 92415 >>Accept Remember That I Love You
step
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_Still inside Ruins of Lordaeron|r
    >>Open |cRXP_PICK_Crest of Lordaeron|r until you get |cRXP_LOOT_Crest of Lordaeron|r, then use it to start the quest
    .collect 268579,1,95189
    .use 268579
    .accept 95189 >>Accept Crest of Lordaeron
step
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_Still inside Ruins of Lordaeron|r
    >>Kill |cRXP_ENEMY_Skeleton|r, |cRXP_ENEMY_Ragged Ghoul|r or |cRXP_ENEMY_Mangled Cadaver|r (elite, bring help) until you get |cRXP_LOOT_Bloodied Insignia|r, then use it to start the quest
    .mob Skeleton
    .mob Ragged Ghoul
    .mob Mangled Cadaver
    .collect 268535,1,95195
    .use 268535
    .accept 95195 >>Accept Bloodied Insignia
step
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_Still inside Ruins of Lordaeron|r
    >>Talk to |cRXP_FRIENDLY_Captain Truman|r
    .turnin -95250 >>Turn in Abominable Creatures
    .target Captain Truman
step
    .goto Stormwind City,68.00,28.90
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>You already carry |cRXP_LOOT_Bloodied Insignia|r (Bloodied Insignia)
    *The arrow points to your next stop
    .complete -95195,1
    .isOnQuest 95195
step
    .goto Stormwind City,68.00,28.90
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Lady Dena Kennedy|r
    .turnin -95189 >>Turn in Crest of Lordaeron
    .target Lady Dena Kennedy
step
    .goto Stormwind City,56.31,53.99
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Orphan Matron Nightingale|r in the Cathedral District
    .turnin -92415 >>Turn in Remember That I Love You
    .target Orphan Matron Nightingale
step
    #label travel1
    .goto Stormwind City,69.17,82.72
    >>Talk to |cRXP_FRIENDLY_General Marcus Jonathan|r
    .turnin -95195 >>Turn in Bloodied Insignia
    .target General Marcus Jonathan
]])

-- Source: guides/alliance/dungeons/15_Shadowfang_Keep_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 11-20
<< Alliance Dwarf Paladin/Alliance Human Paladin/Alliance Rogue/Alliance Warlock
#name 15 Shadowfang Keep quests (A)
#displayname Shadowfang Keep (from level 15)

step << Dwarf Paladin/Human Paladin
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Start in: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .accept 1650 >>Accept The Tome of Valor (level 20) << Dwarf Paladin/Human Paladin
    .target Duthorian Rall
    *Only if you have done The Tome of Valor (1649)
    .isQuestTurnedIn 1649
step << Dwarf Paladin/Human Paladin
    .goto Westfall,41.69,89.24
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>Talk to |cRXP_FRIENDLY_Daphne Stilwell|r
    .turnin -1650 >>Turn in The Tome of Valor << Dwarf Paladin/Human Paladin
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
    .complete -1651,1
    .isOnQuest 1651
step << Dwarf Paladin/Human Paladin
    .goto Westfall,41.69,89.24
    >>Talk to |cRXP_FRIENDLY_Daphne Stilwell|r
    .turnin -1651 >>Turn in The Tome of Valor << Dwarf Paladin/Human Paladin
    .target Daphne Stilwell
    .isOnQuest 1651
step << Dwarf Paladin/Human Paladin
    .goto Westfall,41.69,89.24
    >>Talk to |cRXP_FRIENDLY_Daphne Stilwell|r
    .accept 1652 >>Accept The Tome of Valor (level 20) << Dwarf Paladin/Human Paladin
    .target Daphne Stilwell
    .isQuestTurnedIn 1651
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .turnin -1652 >>Turn in The Tome of Valor << Dwarf Paladin/Human Paladin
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
    >>Next stop: |cRXP_PICK_Dun Morogh|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .turnin -1653 >>Turn in The Test of Righteousness << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isOnQuest 1653
step << Dwarf Paladin/Human Paladin
    #label travel1
    .goto Dun Morogh,52.49,36.92
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .accept 1654 >>Accept The Test of Righteousness (level 20) << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isQuestTurnedIn 1653
step << Rogue
    #completewith travel2
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Rogue
    #label travel2
    .goto Silverpine Forest,47.12,70.99
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78261 >>Accept The Horn of Xelthos << Rogue
step << Warlock
    #completewith travel3
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    #label travel3
    .goto The Barrens,49.31,57.21
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Doan Karhan|r
    .accept 1740 >>Accept The Orb of Soran'ruk (level 20) << Warlock
    .target Doan Karhan
step << Dwarf Paladin/Human Paladin/Rogue/Warlock
    >>|cRXP_WARN_You now have every quest for Shadowfang Keep that starts outside. If one isn't ticked, go back and get it|r
    .accept 78261,1 >>The Horn of Xelthos << Rogue
    .accept 1740,1 >>The Orb of Soran'ruk << Warlock
    *Also The Test of Righteousness (Dwarf Paladin/Human Paladin only), if you could take it
    *Next, outside the instance: The Horn of Xelthos << Rogue
    +I have all the quests for Shadowfang Keep
step << Rogue
    #completewith travel4
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Rogue
    #label travel4
    .goto Stonetalon Mountains,58.22,51.74
    >>Next stop: |cRXP_PICK_Stonetalon Mountains|r
    >>Nearest flight point: |cRXP_PICK_Astranaar, Ashenvale|r
    >>Talk to |cRXP_FRIENDLY_Veenix|r or do what the quest asks there (The Horn of Xelthos)
    +The Horn of Xelthos: part 1 done
    .target Veenix
    .isOnQuest 78261
step << Dwarf Paladin/Human Paladin/Rogue/Warlock
    #completewith travel5
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin/Rogue/Warlock
    #label travel5
    .goto Silverpine Forest,44.80,67.80
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>|cRXP_WARN_Before you enter Shadowfang Keep: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 78261,1 >>The Horn of Xelthos << Rogue
    .accept 1740,1 >>The Orb of Soran'ruk << Warlock
    *Also The Test of Righteousness (Dwarf Paladin/Human Paladin only), if you could take it
    +Ready to enter Shadowfang Keep
step << Dwarf Paladin/Human Paladin
    #completewith inside1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    #completewith inside1
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_On the way in Shadowfang Keep|r
    >>After |cRXP_ENEMY_Rethilgore|r, free the prisoner in the cell beside him: he opens the door to the courtyard
    +Done
step << Dwarf Paladin/Human Paladin
    #label inside1
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Enter Shadowfang Keep with a group|r
    >>Open |cRXP_PICK_Jordan's Hammer|r. Loot |cRXP_LOOT_Jordan's Smithing Hammer|r (The Test of Righteousness)
    .complete -1654,3
    .isOnQuest 1654
step << Warlock
    #completewith travel7
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    #label travel7
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Before you leave Shadowfang Keep: get what is still missing|r
    >>Kill |cRXP_ENEMY_Shadowfang Darksoul|r. Loot |cRXP_LOOT_Large Soran'ruk Fragment|r (The Orb of Soran'ruk)
    .complete -1740,2
    .mob Shadowfang Darksoul
    .isOnQuest 1740
step << Rogue
    #completewith travel8
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Rogue
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Before you leave Shadowfang Keep: get what is still missing|r
    >>Open |cRXP_PICK_Ornamented Chest|r. Loot |cRXP_LOOT_Horn of Xelthos|r (The Horn of Xelthos)
    .complete -78261,1
    .complete -78261,2
    .isOnQuest 78261
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .turnin -78261 >>Turn in The Horn of Xelthos << Rogue
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78307 >>Accept The Horn of Xelthos << Rogue
    .isQuestTurnedIn 78261
step << Rogue
    #label travel8
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .turnin -78307 >>Turn in The Horn of Xelthos << Rogue
step << Dwarf Paladin/Human Paladin
    #completewith travel9
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Dwarf Paladin/Human Paladin
    .goto Darkshore,37.40,40.13
    >>Next stop: |cRXP_PICK_Darkshore|r
    >>Nearest flight point: |cRXP_PICK_Auberdine, Darkshore|r
    >>Talk to |cRXP_FRIENDLY_Thundris Windweaver|r in Auberdine
    .accept 1442 >>Accept Seeking the Kor Gem (level 20) << Dwarf Paladin/Human Paladin
    .target Thundris Windweaver
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    #label travel9
    .goto Darkshore,31.72,92.14
    >>Kill |cRXP_ENEMY_Blackfathom Oracle|r (elite, bring help). Loot |cRXP_LOOT_Corrupted Kor Gem|r (Seeking the Kor Gem)
    .complete -1442,1
    .mob Blackfathom Oracle
    .isOnQuest 1442
step << Warlock
    #completewith travel10
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    .goto Ashenvale,14.50,14.20
    >>Next stop: |cRXP_PICK_Ashenvale|r
    >>Nearest flight point: |cRXP_PICK_Astranaar, Ashenvale|r
    >>|cRXP_WARN_Before you enter Blackfathom Deeps: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 1740,1 >>The Orb of Soran'ruk << Warlock
    +Ready to enter Blackfathom Deeps
step << Warlock
    #label travel10
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Enter Blackfathom Deeps with a group|r
    >>Kill |cRXP_ENEMY_Twilight Acolyte|r. Loot 3 |cRXP_LOOT_Soran'ruk Fragment|r (The Orb of Soran'ruk)
    .complete -1740,1
    .mob Twilight Acolyte
    .isOnQuest 1740
step << Dwarf Paladin/Human Paladin
    #completewith travel11
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Dwarf Paladin/Human Paladin
    .goto Darkshore,37.40,40.13
    >>Next stop: |cRXP_PICK_Darkshore|r
    >>Nearest flight point: |cRXP_PICK_Auberdine, Darkshore|r
    >>Talk to |cRXP_FRIENDLY_Thundris Windweaver|r in Auberdine
    .turnin -1442 >>Turn in Seeking the Kor Gem << Dwarf Paladin/Human Paladin
    .target Thundris Windweaver
    .isOnQuest 1442
step << Dwarf Paladin/Human Paladin
    #label travel11
    .goto The Barrens,49.31,57.21
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>You got |cRXP_LOOT_Purified Kor Gem|r for turning in Seeking the Kor Gem (The Test of Righteousness)
    *The arrow points to your next stop
    .complete -1654,4
    .isOnQuest 1654
step << Warlock
    #completewith travel12
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    #label travel12
    .goto The Barrens,49.31,57.21
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Doan Karhan|r
    .turnin -1740 >>Turn in The Orb of Soran'ruk << Warlock
    .target Doan Karhan
step << Dwarf Paladin/Human Paladin
    #completewith travel13
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Westfall,42.50,71.70
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>|cRXP_WARN_Before you enter The Deadmines: get your group together|r
    *Also The Test of Righteousness (Dwarf Paladin/Human Paladin only), if you could take it
    +Ready to enter The Deadmines
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_Enter The Deadmines with a group|r
    >>Kill |cRXP_ENEMY_Goblin Woodcarver|r. Loot |cRXP_LOOT_Whitestone Oak Lumber|r (The Test of Righteousness)
    .complete -1654,1
    .mob Goblin Woodcarver
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Loch Modan,35.95,44.91
    >>Next stop: |cRXP_PICK_Loch Modan|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
    >>Talk to |cRXP_FRIENDLY_Bailor Stonehand|r in Thelsamar
    .accept 1655 >>Accept Bailor's Ore Shipment (level 20) << Dwarf Paladin/Human Paladin
    .target Bailor Stonehand
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Loch Modan,71.60,21.61
    >>Open |cRXP_PICK_Bailor's Ore|r. Loot |cRXP_LOOT_Jordan's Ore Shipment|r (Bailor's Ore Shipment)
    .complete -1655,1
    .isOnQuest 1655
step << Dwarf Paladin/Human Paladin
    .goto Loch Modan,35.95,44.91
    >>Talk to |cRXP_FRIENDLY_Bailor Stonehand|r in Thelsamar
    .turnin -1655 >>Turn in Bailor's Ore Shipment << Dwarf Paladin/Human Paladin
    .target Bailor Stonehand
    .isOnQuest 1655
step << Dwarf Paladin/Human Paladin
    .goto Dun Morogh,52.49,36.92
    >>Next stop: |cRXP_PICK_Dun Morogh|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>You got |cRXP_LOOT_Jordan's Refined Ore Shipment|r for turning in Bailor's Ore Shipment (The Test of Righteousness)
    *The arrow points to your next stop
    .complete -1654,2
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Dun Morogh,52.49,36.92
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .turnin -1654 >>Turn in The Test of Righteousness << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Dun Morogh,52.49,36.92
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .accept 1806 >>Accept The Test of Righteousness (level 20) << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isQuestTurnedIn 1654
step << Dwarf Paladin/Human Paladin
    #label travel13
    .goto Dun Morogh,52.49,36.92
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .turnin -1806 >>Turn in The Test of Righteousness << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isOnQuest 1806
]])

-- Source: guides/alliance/dungeons/18_Blackfathom_Deeps_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 11-20
<< Alliance
#name 18 Blackfathom Deeps quests (A)
#displayname Blackfathom Deeps (from level 18)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Ironforge,50.83,5.62
    >>Start in: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>|cRXP_WARN_The quests for Blackfathom Deeps, and those before them, open between level 18 and 20. This guide picks them all up before you go in, so at level 20 one trip does the most|r
    +Start collecting the quests
step
    #label travel1
    .goto Ironforge,50.83,5.62
    >>Talk to |cRXP_FRIENDLY_Gerrig Bonegrip|r in the Forlorn Cavern
    .accept 971 >>Accept Knowledge in the Deeps
    .target Gerrig Bonegrip
step << Dwarf Paladin/Human Paladin
    #completewith travel2
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .accept 1650 >>Accept The Tome of Valor (level 20) << Dwarf Paladin/Human Paladin
    .target Duthorian Rall
    *Only if you have done The Tome of Valor (1649)
    .isQuestTurnedIn 1649
step << Dwarf Paladin/Human Paladin
    .goto Westfall,41.69,89.24
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>Talk to |cRXP_FRIENDLY_Daphne Stilwell|r
    .turnin -1650 >>Turn in The Tome of Valor << Dwarf Paladin/Human Paladin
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
    .complete -1651,1
    .isOnQuest 1651
step << Dwarf Paladin/Human Paladin
    .goto Westfall,41.69,89.24
    >>Talk to |cRXP_FRIENDLY_Daphne Stilwell|r
    .turnin -1651 >>Turn in The Tome of Valor << Dwarf Paladin/Human Paladin
    .target Daphne Stilwell
    .isOnQuest 1651
step << Dwarf Paladin/Human Paladin
    .goto Westfall,41.69,89.24
    >>Talk to |cRXP_FRIENDLY_Daphne Stilwell|r
    .accept 1652 >>Accept The Tome of Valor (level 20) << Dwarf Paladin/Human Paladin
    .target Daphne Stilwell
    .isQuestTurnedIn 1651
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .turnin -1652 >>Turn in The Tome of Valor << Dwarf Paladin/Human Paladin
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
    >>Next stop: |cRXP_PICK_Dun Morogh|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .turnin -1653 >>Turn in The Test of Righteousness << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isOnQuest 1653
step << Dwarf Paladin/Human Paladin
    #label travel2
    .goto Dun Morogh,52.49,36.92
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .accept 1654 >>Accept The Test of Righteousness (level 20) << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isQuestTurnedIn 1653
step
    #completewith travel3
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    .goto The Barrens,49.31,57.21
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Doan Karhan|r
    .accept 1740 >>Accept The Orb of Soran'ruk (level 20) << Warlock
    .target Doan Karhan
step
    .goto Darnassus,55.36,25.03
    >>Next stop: |cRXP_PICK_Darnassus|r
    >>Nearest flight point: |cRXP_PICK_Rut'theran Village, Teldrassil|r
    >>Talk to |cRXP_FRIENDLY_Dawnwatcher Shaedlass|r upstairs
    .accept 1198 >>Accept In Search of Thaelrid
    .target Dawnwatcher Shaedlass
step
    .goto Darnassus,55.24,23.99
    >>Talk to |cRXP_FRIENDLY_Argent Guard Manados|r upstairs
    .accept 1199 >>Accept Twilight Falls (level 20)
    .target Argent Guard Manados
step << Dwarf Paladin/Human Paladin
    .goto Darkshore,37.40,40.13
    >>Next stop: |cRXP_PICK_Darkshore|r
    >>Nearest flight point: |cRXP_PICK_Auberdine, Darkshore|r
    >>Talk to |cRXP_FRIENDLY_Thundris Windweaver|r in Auberdine
    .accept 1442 >>Accept Seeking the Kor Gem (level 20) << Dwarf Paladin/Human Paladin
    .target Thundris Windweaver
    .isOnQuest 1654
step
    .goto Darkshore,38.33,43.04
    >>Next stop: |cRXP_PICK_Darkshore|r
    >>Nearest flight point: |cRXP_PICK_Auberdine, Darkshore|r
    >>Talk to |cRXP_FRIENDLY_Gershala Nightwhisper|r in Auberdine
    .accept 1275 >>Accept Researching the Corruption
    .target Gershala Nightwhisper
step
    .goto Ashenvale,13.55,12.06
    >>Next stop: |cRXP_PICK_Ashenvale|r
    >>Nearest flight point: |cRXP_PICK_Astranaar, Ashenvale|r
    >>|cRXP_WARN_You now have every quest for Blackfathom Deeps that starts outside. If one isn't ticked, go back and get it|r
    .accept 971,1 >>Knowledge in the Deeps
    .accept 1198,1 >>In Search of Thaelrid
    .accept 1275,1 >>Researching the Corruption
    .accept 1199,1 >>Twilight Falls
    .accept 1740,1 >>The Orb of Soran'ruk << Warlock
    *Also Seeking the Kor Gem (Dwarf Paladin/Human Paladin only), if you could take it
    *Also The Test of Righteousness (Dwarf Paladin/Human Paladin only), if you could take it
    *Next, outside the instance: Researching the Corruption
    *Next, outside the instance: Seeking the Kor Gem, The Test of Righteousness << Dwarf Paladin/Human Paladin
    +I have all the quests for Blackfathom Deeps
step
    .goto Ashenvale,13.55,12.06
    >>Kill |cRXP_ENEMY_Fallenroot Satyr|r or |cRXP_ENEMY_Blackfathom Tide Priestess|r (elite, bring help). Loot 8 |cRXP_LOOT_Corrupted Brain Stem|r (Researching the Corruption)
    *Researching the Corruption: outside the instance, before you go in. There is more of it inside
    .complete -1275,1
    .mob Fallenroot Satyr
    .mob Blackfathom Tide Priestess
    .isOnQuest 1275
step << Dwarf Paladin/Human Paladin
    .goto Ashenvale,13.55,12.06
    >>Kill |cRXP_ENEMY_Blackfathom Tide Priestess|r (elite, bring help). Loot |cRXP_LOOT_Corrupted Kor Gem|r (Seeking the Kor Gem)
    *Seeking the Kor Gem: outside the instance, before you go in. There is more of it inside
    .complete -1442,1
    .mob Blackfathom Tide Priestess
    .isOnQuest 1442
step << Dwarf Paladin/Human Paladin
    .goto Darkshore,37.40,40.13
    >>Next stop: |cRXP_PICK_Darkshore|r
    >>Nearest flight point: |cRXP_PICK_Auberdine, Darkshore|r
    >>Talk to |cRXP_FRIENDLY_Thundris Windweaver|r in Auberdine
    .turnin -1442 >>Turn in Seeking the Kor Gem << Dwarf Paladin/Human Paladin
    .target Thundris Windweaver
    .isOnQuest 1442
step << Dwarf Paladin/Human Paladin
    .goto Ashenvale,14.50,14.20
    >>Next stop: |cRXP_PICK_Ashenvale|r
    >>Nearest flight point: |cRXP_PICK_Astranaar, Ashenvale|r
    >>You got |cRXP_LOOT_Purified Kor Gem|r for turning in Seeking the Kor Gem (The Test of Righteousness)
    *The arrow points to your next stop
    .complete -1654,4
    .isOnQuest 1654
step
    .goto Ashenvale,14.50,14.20
    >>Next stop: |cRXP_PICK_Ashenvale|r
    >>Nearest flight point: |cRXP_PICK_Astranaar, Ashenvale|r
    >>|cRXP_WARN_Before you enter Blackfathom Deeps: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 971,1 >>Knowledge in the Deeps
    .accept 1198,1 >>In Search of Thaelrid
    .accept 1275,1 >>Researching the Corruption
    .accept 1199,1 >>Twilight Falls
    .accept 1740,1 >>The Orb of Soran'ruk << Warlock
    *You get these inside: Blackfathom Villainy
    +Ready to enter Blackfathom Deeps
step
    #completewith inside1
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Along the way in Blackfathom Deeps|r
    >>Kill |cRXP_ENEMY_Twilight Acolyte|r, |cRXP_ENEMY_Twilight Reaver|r or |cRXP_ENEMY_Twilight Aquamancer|r. Loot 10 |cRXP_LOOT_Twilight Pendant|r (Twilight Falls)
    .complete -1199,1
    .mob Twilight Acolyte
    .mob Twilight Reaver
    .mob Twilight Aquamancer
    .isOnQuest 1199
step << Warlock
    #completewith inside1
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Along the way in Blackfathom Deeps|r
    >>Kill |cRXP_ENEMY_Twilight Acolyte|r. Loot 3 |cRXP_LOOT_Soran'ruk Fragment|r (The Orb of Soran'ruk)
    .complete -1740,1
    .mob Twilight Acolyte
    .isOnQuest 1740
step
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Enter Blackfathom Deeps with a group|r
    >>Open |cRXP_PICK_Pitted Iron Chest|r. Loot |cRXP_LOOT_Lorgalis Manuscript|r (Knowledge in the Deeps)
    .complete -971,1
    .isOnQuest 971
step
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Still inside Blackfathom Deeps|r
    >>Talk to |cRXP_FRIENDLY_Argent Guard Thaelrid|r
    .turnin -1198 >>Turn in In Search of Thaelrid
    .target Argent Guard Thaelrid
step
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Still inside Blackfathom Deeps|r
    >>Talk to |cRXP_FRIENDLY_Argent Guard Thaelrid|r
    .accept 1200 >>Accept Blackfathom Villainy
    .target Argent Guard Thaelrid
step
    #label inside1
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Still inside Blackfathom Deeps|r
    >>Kill |cRXP_ENEMY_Twilight Lord Kelris|r. Loot |cRXP_LOOT_Head of Kelris|r (Blackfathom Villainy)
    .complete -1200,1
    .mob Twilight Lord Kelris
    .isOnQuest 1200
step << Warlock
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Before you leave Blackfathom Deeps: get what is still missing|r
    >>Kill |cRXP_ENEMY_Twilight Acolyte|r. Loot 3 |cRXP_LOOT_Soran'ruk Fragment|r (The Orb of Soran'ruk)
    .complete -1740,1
    .mob Twilight Acolyte
    .isOnQuest 1740
step
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Before you leave Blackfathom Deeps: get what is still missing|r
    >>Kill |cRXP_ENEMY_Twilight Acolyte|r, |cRXP_ENEMY_Twilight Reaver|r or |cRXP_ENEMY_Twilight Aquamancer|r. Loot 10 |cRXP_LOOT_Twilight Pendant|r (Twilight Falls)
    .complete -1199,1
    .mob Twilight Acolyte
    .mob Twilight Reaver
    .mob Twilight Aquamancer
    .isOnQuest 1199
step
    .goto Darkshore,38.33,43.04
    >>Next stop: |cRXP_PICK_Darkshore|r
    >>Nearest flight point: |cRXP_PICK_Auberdine, Darkshore|r
    >>Talk to |cRXP_FRIENDLY_Gershala Nightwhisper|r in Auberdine
    .turnin -1275 >>Turn in Researching the Corruption
    .target Gershala Nightwhisper
step
    .goto Darnassus,56.16,24.39
    >>Next stop: |cRXP_PICK_Darnassus|r
    >>Nearest flight point: |cRXP_PICK_Rut'theran Village, Teldrassil|r
    >>Talk to |cRXP_FRIENDLY_Dawnwatcher Selgorm|r upstairs
    .turnin -1200 >>Turn in Blackfathom Villainy
    .target Dawnwatcher Selgorm
step
    #label travel3
    .goto Darnassus,55.24,23.99
    >>Next stop: |cRXP_PICK_Darnassus|r
    >>Nearest flight point: |cRXP_PICK_Rut'theran Village, Teldrassil|r
    >>Talk to |cRXP_FRIENDLY_Argent Guard Manados|r upstairs
    .turnin -1199 >>Turn in Twilight Falls
    .target Argent Guard Manados
step
    #completewith travel4
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Westfall,42.50,71.70
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>|cRXP_WARN_Before you enter The Deadmines: get your group together|r
    *Also The Test of Righteousness (Dwarf Paladin/Human Paladin only), if you could take it
    +Ready to enter The Deadmines
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_Enter The Deadmines with a group|r
    >>Kill |cRXP_ENEMY_Goblin Woodcarver|r. Loot |cRXP_LOOT_Whitestone Oak Lumber|r (The Test of Righteousness)
    .complete -1654,1
    .mob Goblin Woodcarver
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin/Warlock
    .goto Silverpine Forest,44.80,67.80
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>|cRXP_WARN_Before you enter Shadowfang Keep: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 1740,1 >>The Orb of Soran'ruk << Warlock
    *Also The Test of Righteousness (Dwarf Paladin/Human Paladin only), if you could take it
    +Ready to enter Shadowfang Keep
step << Dwarf Paladin/Human Paladin
    #completewith inside2
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_On the way in Shadowfang Keep|r
    >>After |cRXP_ENEMY_Rethilgore|r, free the prisoner in the cell beside him: he opens the door to the courtyard
    +Done
step << Dwarf Paladin/Human Paladin
    #label inside2
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Enter Shadowfang Keep with a group|r
    >>Open |cRXP_PICK_Jordan's Hammer|r. Loot |cRXP_LOOT_Jordan's Smithing Hammer|r (The Test of Righteousness)
    .complete -1654,3
    .isOnQuest 1654
step << Warlock
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Before you leave Shadowfang Keep: get what is still missing|r
    >>Kill |cRXP_ENEMY_Shadowfang Darksoul|r. Loot |cRXP_LOOT_Large Soran'ruk Fragment|r (The Orb of Soran'ruk)
    .complete -1740,2
    .mob Shadowfang Darksoul
    .isOnQuest 1740
step << Dwarf Paladin/Human Paladin
    .goto Loch Modan,35.95,44.91
    >>Next stop: |cRXP_PICK_Loch Modan|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
    >>Talk to |cRXP_FRIENDLY_Bailor Stonehand|r in Thelsamar
    .accept 1655 >>Accept Bailor's Ore Shipment (level 20) << Dwarf Paladin/Human Paladin
    .target Bailor Stonehand
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Loch Modan,71.60,21.61
    >>Open |cRXP_PICK_Bailor's Ore|r. Loot |cRXP_LOOT_Jordan's Ore Shipment|r (Bailor's Ore Shipment)
    .complete -1655,1
    .isOnQuest 1655
step << Dwarf Paladin/Human Paladin
    .goto Loch Modan,35.95,44.91
    >>Talk to |cRXP_FRIENDLY_Bailor Stonehand|r in Thelsamar
    .turnin -1655 >>Turn in Bailor's Ore Shipment << Dwarf Paladin/Human Paladin
    .target Bailor Stonehand
    .isOnQuest 1655
step << Dwarf Paladin/Human Paladin
    .goto Ironforge,50.83,5.62
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>You got |cRXP_LOOT_Jordan's Refined Ore Shipment|r for turning in Bailor's Ore Shipment (The Test of Righteousness)
    *The arrow points to your next stop
    .complete -1654,2
    .isOnQuest 1654
step
    #label travel4
    .goto Ironforge,50.83,5.62
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Gerrig Bonegrip|r in the Forlorn Cavern
    .turnin -971 >>Turn in Knowledge in the Deeps
    .target Gerrig Bonegrip
step << Dwarf Paladin/Human Paladin
    #completewith travel5
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Dun Morogh,52.49,36.92
    >>Next stop: |cRXP_PICK_Dun Morogh|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .turnin -1654 >>Turn in The Test of Righteousness << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isOnQuest 1654
step << Dwarf Paladin/Human Paladin
    .goto Dun Morogh,52.49,36.92
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .accept 1806 >>Accept The Test of Righteousness (level 20) << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isQuestTurnedIn 1654
step << Dwarf Paladin/Human Paladin
    #label travel5
    .goto Dun Morogh,52.49,36.92
    >>Talk to |cRXP_FRIENDLY_Jordan Stilwell|r
    .turnin -1806 >>Turn in The Test of Righteousness << Dwarf Paladin/Human Paladin
    .target Jordan Stilwell
    .isOnQuest 1806
step << Warlock
    #completewith travel6
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    #label travel6
    .goto The Barrens,49.31,57.21
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Doan Karhan|r
    .turnin -1740 >>Turn in The Orb of Soran'ruk << Warlock
    .target Doan Karhan
]])

-- Source: guides/alliance/dungeons/20_Gnomeregan_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 11-20
<< Alliance
#name 20 Gnomeregan quests (A)
#displayname Gnomeregan (from level 20)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Stormwind City,51.05,48.39
    >>Start in: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>|cRXP_WARN_The quests for Gnomeregan, and those before them, open between level 20 and 28. This guide picks them all up before you go in, so at level 28 one trip does the most|r
    *Bring Silver Bar for Gnome Improvement
    *Bring Moss Agate for Gnome Improvement
    *Bring 30 silver for Gnome Improvement
    *Bring 3 silver for The Sparklematic 5200!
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
    .goto Ironforge,69.55,50.33
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Tinkmaster Overspark|r
    .turnin -2923 >>Turn in Tinkmaster Overspark
    .target Tinkmaster Overspark
step
    .goto Ironforge,69.55,50.33
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Tinkmaster Overspark|r
    .accept 2922 >>Accept Save Techbot's Brain!
    .target Tinkmaster Overspark
step
    .goto Ironforge,69.18,50.55
    >>Talk to |cRXP_FRIENDLY_Gnoarn|r
    .accept 2927 >>Accept The Day After
    .target Gnoarn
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
    .goto Dun Morogh,45.89,49.39
    >>Next stop: |cRXP_PICK_Dun Morogh|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Ozzie Togglevolt|r in Kharanos
    .turnin -2927 >>Turn in The Day After
    .target Ozzie Togglevolt
step
    .goto Dun Morogh,45.89,49.39
    >>Next stop: |cRXP_PICK_Dun Morogh|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Ozzie Togglevolt|r in Kharanos
    .accept 2926 >>Accept Gnogaine
    .target Ozzie Togglevolt
step
    .goto Dun Morogh,20.90,36.02
    >>Use |cRXP_LOOT_Empty Leaden Collection Phial|r on |cRXP_ENEMY_Irradiated Invader|r (elite, bring help) to get |cRXP_LOOT_Full Leaden Collection Phial|r (Gnogaine)
    *Gnogaine: outside the instance, before you go in. There is more of it inside
    .complete -2926,1
    .use 9283
    .target Irradiated Invader
    .isOnQuest 2926
step
    .goto Dun Morogh,45.89,49.39
    >>Talk to |cRXP_FRIENDLY_Ozzie Togglevolt|r in Kharanos
    .turnin -2926 >>Turn in Gnogaine
    .target Ozzie Togglevolt
step
    .goto Dun Morogh,45.89,49.39
    >>Talk to |cRXP_FRIENDLY_Ozzie Togglevolt|r in Kharanos
    .accept 2962 >>Accept The Only Cure is More Green Glow
    .target Ozzie Togglevolt
    .isQuestTurnedIn 2926
step
    .goto Dun Morogh,19.78,31.93
    >>|cRXP_WARN_You now have every quest for Gnomeregan that starts outside. If one isn't ticked, go back and get it|r
    .accept 2922,1 >>Save Techbot's Brain!
    .accept 2928,1 >>Gyrodrillmatic Excavationators
    .accept 2962,1 >>The Only Cure is More Green Glow
    .accept 2924,1 >>Essential Artificials
    .accept 2930,1 >>Data Rescue
    .accept 2929,1 >>The Grand Betrayal
    *Next, outside the instance: Save Techbot's Brain!
    +I have all the quests for Gnomeregan
step
    .goto Dun Morogh,19.78,31.93
    >>Kill |cRXP_ENEMY_Techbot|r. Loot |cRXP_LOOT_Techbot's Memory Core|r (Save Techbot's Brain!)
    *Save Techbot's Brain!: outside the instance, before you go in
    .complete -2922,1
    .mob Techbot
    .isOnQuest 2922
step
    .goto Dun Morogh,24.30,39.80
    >>Outside the instance, kill |cRXP_ENEMY_Caverndeep Pillagers|r, |cRXP_ENEMY_Caverndeep Invaders|r, |cRXP_ENEMY_Irradiated Invaders|r and |cRXP_ENEMY_Addled Lepers|r until one drops a |cRXP_LOOT_White Punch Card|r (Data Rescue)
    .itemcount 9280,<1
    .collect 9279,1
    .isOnQuest 2930
step
    .goto Dun Morogh,21.99,32.58
    >>Outside the instance, use the |cRXP_PICK_Matrix Punchograph 3005-A|r in the Train Depot with the card: you get a |cRXP_LOOT_Yellow Punch Card|r (Data Rescue)
    .collect 9280,1
    .isOnQuest 2930
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Before you enter Gnomeregan: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 2922,1 >>Save Techbot's Brain!
    .accept 2928,1 >>Gyrodrillmatic Excavationators
    .accept 2962,1 >>The Only Cure is More Green Glow
    .accept 2924,1 >>Essential Artificials
    .accept 2930,1 >>Data Rescue
    .accept 2929,1 >>The Grand Betrayal
    *You get these inside: A Fine Mess, The Sparklematic 5200!, Grime-Encrusted Ring, Return of the Ring
    +Ready to enter Gnomeregan
step
    #completewith inside2
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Along the way in Gnomeregan|r
    >>Open |cRXP_PICK_Artificial Extrapolator|r. Loot 12 |cRXP_LOOT_Essential Artificial|r (Essential Artificials)
    >>Kill |cRXP_ENEMY_Caverndeep Burrower|r, |cRXP_ENEMY_Caverndeep Ambusher|r or |cRXP_ENEMY_Caverndeep Invader|r. Loot |cRXP_LOOT_Robo-mechanical Guts|r (Gyrodrillmatic Excavationators)
    >>Kill |cRXP_ENEMY_Irradiated Slime|r, |cRXP_ENEMY_Corrosive Lurker|r or |cRXP_ENEMY_Irradiated Horror|r. Loot |cRXP_LOOT_High Potency Radioactive Fallout|r. You need |cRXP_LOOT_Heavy Leaden Collection Phial|r for this, which the quest gives you (The Only Cure is More Green Glow)
    .complete -2924,1
    .complete -2928,1
    .complete -2962,1
    .use 9364
    .mob Caverndeep Burrower
    .mob Caverndeep Ambusher
    .mob Caverndeep Invader
    .mob Irradiated Slime
    .mob Corrosive Lurker
    .mob Irradiated Horror
    .isOnQuest 2924,2928,2962
step
    #completewith inside1
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_On the way in Gnomeregan|r
    >>Use the |cRXP_PICK_Matrix Punchograph 3005-B|r in the Dormitory with the |cRXP_LOOT_Yellow Punch Card|r: you get a |cRXP_LOOT_Blue Punch Card|r (Data Rescue)
    .itemcount 9282,<1
    .collect 9282,1
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Enter Gnomeregan with a group|r
    >>Click |cRXP_PICK_The Sparklematic 5200|r
    .accept 2951 >>Accept The Sparklematic 5200! (level 25)
    *The Sparklematic 5200!: you also need 3 silver
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Kill |cRXP_ENEMY_Dark Iron Agent|r (elite, bring help) until you get |cRXP_LOOT_Grime-Encrusted Ring|r, then use it to start the quest
    .mob Dark Iron Agent
    .collect 9326,1,2945
    .use 9326
    .accept 2945 >>Accept Grime-Encrusted Ring (level 28)
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Click |cRXP_PICK_The Sparklematic 5200|r
    .turnin -2945 >>Turn in Grime-Encrusted Ring
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Click |cRXP_PICK_The Sparklematic 5200|r
    .accept 2947 >>Accept Return of the Ring (level 28)
    .isQuestTurnedIn 2945
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Kill |cRXP_ENEMY_Caverndeep Burrower|r, |cRXP_ENEMY_Caverndeep Ambusher|r or |cRXP_ENEMY_Caverndeep Invader|r. Loot |cRXP_LOOT_Grime-Encrusted Object|r (The Sparklematic 5200!)
    .complete -2951,1
    .mob Caverndeep Burrower
    .mob Caverndeep Ambusher
    .mob Caverndeep Invader
    .isOnQuest 2951
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Click |cRXP_PICK_The Sparklematic 5200|r
    .turnin -2951 >>Turn in The Sparklematic 5200!
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Click |cRXP_PICK_The Sparklematic 5200|r
    .accept 2952 >>Accept The Sparklematic 5200! (level 25)
    .isQuestTurnedIn 2951,4601,4602
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Click |cRXP_PICK_The Sparklematic 5200|r
    .turnin -2952 >>Turn in The Sparklematic 5200!
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Talk to |cRXP_FRIENDLY_Kernobee|r
    .accept 2904 >>Accept A Fine Mess (level 24)
    .target Kernobee
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Kernobee Rescue (A Fine Mess)
    .complete -2904,1
    .isOnQuest 2904
step
    #completewith inside1
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_On the way in Gnomeregan|r
    >>Use the |cRXP_PICK_Matrix Punchograph 3005-C|r on the platform of |cRXP_ENEMY_Electrocutioner 6000|r with the |cRXP_LOOT_Blue Punch Card|r: you get a |cRXP_LOOT_Red Punch Card|r for the last one (Data Rescue)
    .itemcount 9281,<1
    .collect 9281,1
step
    #completewith next
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_On the way in Gnomeregan|r
    >>|cRXP_ENEMY_Electrocutioner 6000|r drops the |cRXP_LOOT_Workshop Key|r. It opens the back door, a shortcut on later runs
    .itemcount 6893,<1
    .collect 6893,1
step
    #label inside1
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Open |cRXP_PICK_Matrix Punchograph 3005-D|r. Loot |cRXP_LOOT_Prismatic Punch Card|r (Data Rescue)
    .complete -2930,1
    .isOnQuest 2930
step
    #label inside2
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Kill |cRXP_ENEMY_Mekgineer Thermaplugg|r (The Grand Betrayal)
    .complete -2929,1
    .mob Mekgineer Thermaplugg
    .isOnQuest 2929
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Before you leave Gnomeregan: get what is still missing|r
    >>Open |cRXP_PICK_Artificial Extrapolator|r. Loot 12 |cRXP_LOOT_Essential Artificial|r (Essential Artificials)
    >>Kill |cRXP_ENEMY_Caverndeep Burrower|r, |cRXP_ENEMY_Caverndeep Ambusher|r or |cRXP_ENEMY_Caverndeep Invader|r. Loot |cRXP_LOOT_Robo-mechanical Guts|r (Gyrodrillmatic Excavationators)
    >>Kill |cRXP_ENEMY_Irradiated Slime|r, |cRXP_ENEMY_Corrosive Lurker|r or |cRXP_ENEMY_Irradiated Horror|r. Loot |cRXP_LOOT_High Potency Radioactive Fallout|r. You need |cRXP_LOOT_Heavy Leaden Collection Phial|r for this, which the quest gives you (The Only Cure is More Green Glow)
    .complete -2924,1
    .complete -2928,1
    .complete -2962,1
    .use 9364
    .mob Caverndeep Burrower
    .mob Caverndeep Ambusher
    .mob Caverndeep Invader
    .mob Irradiated Slime
    .mob Corrosive Lurker
    .mob Irradiated Horror
    .isOnQuest 2924,2928,2962
step
    .goto Dun Morogh,45.89,49.39
    >>Talk to |cRXP_FRIENDLY_Ozzie Togglevolt|r in Kharanos
    .turnin -2962 >>Turn in The Only Cure is More Green Glow
    .target Ozzie Togglevolt
step
    .goto Ironforge,36.38,3.61
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin -2947 >>Turn in Return of the Ring
    .target Talvash del Kissel
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .accept 2948 >>Accept Gnome Improvement (level 28)
    .target Talvash del Kissel
    *Gnome Improvement: you also need 30 silver
    .isQuestTurnedIn 2947
step
    .goto Ironforge,36.38,3.61
    >>Bring |cRXP_LOOT_Moss Agate|r: from the auction house, a vendor or a profession (Gnome Improvement)
    >>Bring |cRXP_LOOT_Silver Bar|r: from the auction house, a vendor or a profession (Gnome Improvement)
    *The arrow points to your next stop
    .complete -2948,2
    .complete -2948,1
    .isOnQuest 2948
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin -2948 >>Turn in Gnome Improvement
    .target Talvash del Kissel
step
    .goto Ironforge,67.92,46.10
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Klockmort Spannerspan|r
    .turnin -2924 >>Turn in Essential Artificials
    .target Klockmort Spannerspan
step
    .goto Ironforge,68.75,48.97
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_High Tinker Mekkatorque|r
    .turnin -2929 >>Turn in The Grand Betrayal
    .target High Tinker Mekkatorque
step
    .goto Ironforge,69.83,48.10
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Master Mechanic Castpipe|r
    .turnin -2930 >>Turn in Data Rescue
    .target Master Mechanic Castpipe
step
    .goto Ironforge,69.55,50.33
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Tinkmaster Overspark|r
    .turnin -2922 >>Turn in Save Techbot's Brain!
    .target Tinkmaster Overspark
step
    .goto Stormwind City,62.63,34.11
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Shoni the Shilent|r
    .turnin -2928 >>Turn in Gyrodrillmatic Excavationators
    .target Shoni the Shilent
step
    #label travel1
    .goto Stranglethorn Vale,27.60,77.48
    >>Next stop: |cRXP_PICK_Stranglethorn Vale|r
    >>Nearest flight point: |cRXP_PICK_Booty Bay, Stranglethorn Vale|r
    >>Talk to |cRXP_FRIENDLY_Scooty|r in Booty Bay
    .turnin -2904 >>Turn in A Fine Mess
    .target Scooty
]])

-- Source: guides/alliance/dungeons/20_Razorfen_Kraul_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 11-20
<< Alliance
#name 20 Razorfen Kraul quests (A)
#displayname Razorfen Kraul (from level 20)

step
    #completewith travel1
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    #label travel1
    .goto Thousand Needles,31.30,28.10
    >>Start in: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Thalanaar, Feralas|r
    >>|cRXP_WARN_The quests for Razorfen Kraul, and those before them, open between level 20 and 30. This guide picks them all up before you go in, so at level 30 one trip does the most|r
    +Start collecting the quests
step << Warrior
    #completewith travel2
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warrior
    .goto Redridge Mountains,21.49,44.72
    >>Next stop: |cRXP_PICK_Redridge Mountains|r
    >>Nearest flight point: |cRXP_PICK_Lakeshire, Redridge Mountains|r
    >>Talk to |cRXP_FRIENDLY_Yorus Barleybrew|r in Lakeshire, in the inn
    .accept 1699 >>Accept The Rethban Gauntlet << Warrior
    .target Yorus Barleybrew
step << Warrior
    .goto Redridge Mountains,14.05,24.71
    >>Enter the Rethban Caverns (The Rethban Gauntlet)
    .complete -1699,1
    .isOnQuest 1699
step << Warrior
    .goto Redridge Mountains,21.49,44.72
    >>Talk to |cRXP_FRIENDLY_Yorus Barleybrew|r in Lakeshire, in the inn
    .turnin -1699 >>Turn in The Rethban Gauntlet << Warrior
    .target Yorus Barleybrew
step << Warrior
    .goto Redridge Mountains,21.49,44.72
    >>Talk to |cRXP_FRIENDLY_Yorus Barleybrew|r in Lakeshire, in the inn
    .accept 1702 >>Accept The Shieldsmith << Warrior
    .target Yorus Barleybrew
    .isQuestTurnedIn 1699
step << Warrior
    .goto Stormwind City,64.62,37.23
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Furen Longbeard|r
    .turnin -1702 >>Turn in The Shieldsmith << Warrior
    .target Furen Longbeard
step << Warrior
    #label travel2
    .goto Stormwind City,64.62,37.23
    >>Talk to |cRXP_FRIENDLY_Furen Longbeard|r
    .accept 1701 >>Accept Fire Hardened Mail << Warrior
    .target Furen Longbeard
    .isQuestTurnedIn 1702
step << Shaman
    #completewith travel3
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Shaman
    .goto Ironforge,47.10,13.79
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Eldrun Stormbreaker|r
    .accept 94789 >>Accept Call of Air (level 30) << Shaman
    .target Eldrun Stormbreaker
step << Shaman
    .goto Arathi Highlands,59.84,27.57
    >>Next stop: |cRXP_PICK_Arathi Highlands|r
    >>Nearest flight point: |cRXP_PICK_Refuge Pointe, Arathi Highlands|r
    >>Talk to |cRXP_FRIENDLY_Veyric Thunderhame|r
    .turnin -94789 >>Turn in Call of Air << Shaman
    .target Veyric Thunderhame
step << Shaman
    #label travel3
    .goto Arathi Highlands,59.84,27.57
    >>Talk to |cRXP_FRIENDLY_Veyric Thunderhame|r
    .accept 96264 >>Accept Elemental Aid (level 30) << Shaman
    .target Veyric Thunderhame
    .isQuestTurnedIn 94789
step
    #completewith travel4
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Thousand Needles,31.30,28.10
    >>Next stop: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Thalanaar, Feralas|r
    >>Open |cRXP_PICK_Henrig Lonebrow's Journal|r until you get |cRXP_LOOT_Henrig Lonebrow's Journal|r, then use it to start the quest
    .collect 5791,1,1100
    .use 5791
    .accept 1100 >>Accept Lonebrow's Journal (level 29)
step
    .goto Feralas,89.64,46.57
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Thalanaar, Feralas|r
    >>Talk to |cRXP_FRIENDLY_Falfindel Waywarder|r in Thalanaar
    .turnin -1100 >>Turn in Lonebrow's Journal
    .target Falfindel Waywarder
step
    .goto Feralas,89.64,46.57
    >>Talk to |cRXP_FRIENDLY_Falfindel Waywarder|r in Thalanaar
    .accept 1101 >>Accept The Crone of the Kraul (level 29)
    .target Falfindel Waywarder
    .isQuestTurnedIn 1100
step
    .goto The Barrens,62.37,37.62
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r in Ratchet
    .accept 1221 >>Accept Blueleaf Tubers
    .target Mebok Mizzyrix
step
    .goto The Barrens,62.33,37.62
    >>|cRXP_WARN_You now have every quest for Razorfen Kraul that starts outside. If one isn't ticked, go back and get it|r
    .accept 1221,1 >>Blueleaf Tubers
    .accept 1701,1 >>Fire Hardened Mail << Warrior
    .accept 1101,1 >>The Crone of the Kraul
    .accept 96264,1 >>Elemental Aid << Shaman
    *Next, outside the instance: Blueleaf Tubers
    *Next, outside the instance: Fire Hardened Mail << Warrior
    +I have all the quests for Razorfen Kraul
step
    #label travel4
    .goto The Barrens,62.33,37.62
    >>Open |cRXP_PICK_Snufflenose Owner's Manual|r. Loot |cRXP_LOOT_Snufflenose Owner's Manual|r (Blueleaf Tubers)
    >>Open |cRXP_PICK_Crate with Holes|r. Loot |cRXP_LOOT_Crate With Holes|r (Blueleaf Tubers)
    .complete -1221,3
    .complete -1221,2
    .isOnQuest 1221
step << Warrior
    #completewith travel5
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warrior
    #label travel5
    .goto Stonetalon Mountains,33.64,74.66
    >>Next stop: |cRXP_PICK_Stonetalon Mountains|r
    >>Nearest flight point: |cRXP_PICK_Stonetalon Peak, Stonetalon Mountains|r
    >>Kill |cRXP_ENEMY_Chimaera Matriarch|r. Loot |cRXP_LOOT_Galvanized Horn|r (Fire Hardened Mail)
    >>Kill |cRXP_ENEMY_Fledgling Chimaera|r. Loot |cRXP_LOOT_Charred Horn|r (Fire Hardened Mail)
    .complete -1701,3
    .complete -1701,2
    .mob Chimaera Matriarch
    .mob Fledgling Chimaera
    .isOnQuest 1701
step << Warrior
    #completewith travel6
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warrior
    #label travel6
    .goto Wetlands,49.26,60.37
    >>Next stop: |cRXP_PICK_Wetlands|r
    >>Nearest flight point: |cRXP_PICK_Menethil Harbor, Wetlands|r
    >>Kill |cRXP_ENEMY_Leech Stalker|r or |cRXP_ENEMY_Cave Stalker|r. Loot |cRXP_LOOT_Scorched Spider Fang|r (Fire Hardened Mail)
    .complete -1701,1
    .mob Leech Stalker
    .mob Cave Stalker
    .isOnQuest 1701
step
    #completewith travel7
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto The Barrens,42.90,90.20
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>|cRXP_WARN_Before you enter Razorfen Kraul: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 1221,1 >>Blueleaf Tubers
    .accept 1701,1 >>Fire Hardened Mail << Warrior
    .accept 1101,1 >>The Crone of the Kraul
    .accept 96264,1 >>Elemental Aid << Shaman
    *You get these inside: Willix the Importer, Mortality Wanes
    +Ready to enter Razorfen Kraul
step
    #completewith inside1
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Along the way in Razorfen Kraul|r
    >>Open |cRXP_PICK_Blueleaf Tuber|r. Loot 6 |cRXP_LOOT_Blueleaf Tuber|r. You need |cRXP_LOOT_Snufflenose Command Stick|r for this, which the quest gives you (Blueleaf Tubers)
    .complete -1221,1
    .use 6684
    .isOnQuest 1221
step << Warrior
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Enter Razorfen Kraul with a group|r
    >>Kill |cRXP_ENEMY_Roogug|r. Loot |cRXP_LOOT_Vial of Phlogiston|r (Fire Hardened Mail)
    .complete -1701,4
    .mob Roogug
    .isOnQuest 1701
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Enter Razorfen Kraul with a group|r
    >>Talk to |cRXP_FRIENDLY_Heralath Fallowbrook|r
    .accept 1142 >>Accept Mortality Wanes (level 25)
    .target Heralath Fallowbrook
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Still inside Razorfen Kraul|r
    >>Kill |cRXP_ENEMY_Overlord Ramtusk|r, |cRXP_ENEMY_Charlga Razorflank|r or |cRXP_ENEMY_Aggem Thorncurse|r. Loot |cRXP_LOOT_Treshala's Pendant|r (Mortality Wanes)
    .complete -1142,1
    .mob Overlord Ramtusk
    .mob Charlga Razorflank
    .mob Aggem Thorncurse
    .isOnQuest 1142
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Still inside Razorfen Kraul|r
    >>Kill |cRXP_ENEMY_Charlga Razorflank|r. Loot |cRXP_LOOT_Razorflank's Medallion|r (The Crone of the Kraul)
    .complete -1101,1
    .mob Charlga Razorflank
    .isOnQuest 1101
step << Shaman
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Still inside Razorfen Kraul|r
    >>Kill |cRXP_ENEMY_Charlga Razorflank|r. Loot |cRXP_LOOT_Tattered Note|r (Elemental Aid)
    .complete -96264,1
    .mob Charlga Razorflank
    .isOnQuest 96264
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Still inside Razorfen Kraul|r
    >>Talk to |cRXP_FRIENDLY_Willix the Importer|r
    .accept 1144 >>Accept Willix the Importer (level 23)
    .target Willix the Importer
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Still inside Razorfen Kraul|r
    >>Help Willix the Importer escape from Razorfen Kraul (Willix the Importer)
    .complete -1144,1
    .isOnQuest 1144
step
    #label inside1
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Still inside Razorfen Kraul|r
    >>Talk to |cRXP_FRIENDLY_Willix the Importer|r
    .turnin -1144 >>Turn in Willix the Importer
    .target Willix the Importer
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Before you leave Razorfen Kraul: get what is still missing|r
    >>Open |cRXP_PICK_Blueleaf Tuber|r. Loot 6 |cRXP_LOOT_Blueleaf Tuber|r. You need |cRXP_LOOT_Snufflenose Command Stick|r for this, which the quest gives you (Blueleaf Tubers)
    .complete -1221,1
    .use 6684
    .isOnQuest 1221
step
    .goto Feralas,89.64,46.57
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Thalanaar, Feralas|r
    >>Talk to |cRXP_FRIENDLY_Falfindel Waywarder|r in Thalanaar
    .turnin -1101 >>Turn in The Crone of the Kraul
    .target Falfindel Waywarder
step
    .goto The Barrens,62.37,37.62
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r in Ratchet
    .turnin -1221 >>Turn in Blueleaf Tubers
    .target Mebok Mizzyrix
step
    #label travel7
    .goto Darnassus,69.54,67.75
    >>Next stop: |cRXP_PICK_Darnassus|r
    >>Nearest flight point: |cRXP_PICK_Rut'theran Village, Teldrassil|r
    >>Talk to |cRXP_FRIENDLY_Treshala Fallowbrook|r
    .turnin -1142 >>Turn in Mortality Wanes
    .target Treshala Fallowbrook
step << Shaman
    #completewith travel8
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Shaman
    .goto Arathi Highlands,59.84,27.57
    >>Next stop: |cRXP_PICK_Arathi Highlands|r
    >>Nearest flight point: |cRXP_PICK_Refuge Pointe, Arathi Highlands|r
    >>Talk to |cRXP_FRIENDLY_Veyric Thunderhame|r
    .turnin -96264 >>Turn in Elemental Aid << Shaman
    .target Veyric Thunderhame
step << Shaman
    .goto Arathi Highlands,59.84,27.57
    >>Talk to |cRXP_FRIENDLY_Veyric Thunderhame|r
    .accept 79358 >>Accept Storm, Earth, and Fire (level 30) << Shaman
    .target Veyric Thunderhame
    .isQuestTurnedIn 96264
step << Shaman
    .goto Badlands,49.89,68.38
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
    >>Kill |cRXP_ENEMY_Stonevault Bonesnapper|r, |cRXP_ENEMY_Stonevault Shaman|r or |cRXP_ENEMY_Murdaloc|r. Loot 5 |cRXP_LOOT_Twisted Fire Totem|r (Storm, Earth, and Fire)
    .complete -79358,3
    .mob Stonevault Bonesnapper
    .mob Stonevault Shaman
    .mob Murdaloc
    .isOnQuest 79358
step << Shaman
    #label travel8
    .goto Swamp of Sorrows,60.93,24.28
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Nethergarde Keep, Blasted Lands|r
    >>Kill |cRXP_ENEMY_Lost One Hunter|r, |cRXP_ENEMY_Lost One Muckdweller|r or |cRXP_ENEMY_Lost One Cook|r. Loot 5 |cRXP_LOOT_Twisted Earth Totem|r (Storm, Earth, and Fire)
    .complete -79358,2
    .mob Lost One Hunter
    .mob Lost One Muckdweller
    .mob Lost One Cook
    .isOnQuest 79358
step << Warrior
    #completewith travel9
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warrior
    .goto Stormwind City,64.62,37.23
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Furen Longbeard|r
    .turnin -1701 >>Turn in Fire Hardened Mail << Warrior
    .target Furen Longbeard
step << Warrior
    .goto Stormwind City,64.62,37.23
    >>Talk to |cRXP_FRIENDLY_Furen Longbeard|r
    .accept 1782 >>Accept Furen's Armor << Warrior
    .target Furen Longbeard
    .isQuestTurnedIn 1701
step << Warrior
    #label travel9
    .goto Stormwind City,64.62,37.23
    >>Talk to |cRXP_FRIENDLY_Furen Longbeard|r
    .turnin -1782 >>Turn in Furen's Armor << Warrior
    .target Furen Longbeard
step << Shaman
    #completewith travel10
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Shaman
    .goto Desolace,32.17,55.50
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Nijel's Point, Desolace|r
    >>Kill |cRXP_ENEMY_Maraudine Mauler|r, |cRXP_ENEMY_Maraudine Windchaser|r or |cRXP_ENEMY_Maraudine Wrangler|r. Loot 5 |cRXP_LOOT_Twisted Air Totem|r (Storm, Earth, and Fire)
    .complete -79358,4
    .mob Maraudine Mauler
    .mob Maraudine Windchaser
    .mob Maraudine Wrangler
    .isOnQuest 79358
step << Shaman
    #label travel10
    .goto Dustwallow Marsh,57.80,11.60
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Kill |cRXP_ENEMY_Mirefin Warrior|r, |cRXP_ENEMY_Mirefin Murloc|r or |cRXP_ENEMY_Mirefin Muckdweller|r. Loot 5 |cRXP_LOOT_Twisted Water Totem|r (Storm, Earth, and Fire)
    .complete -79358,1
    .mob Mirefin Warrior
    .mob Mirefin Murloc
    .mob Mirefin Muckdweller
    .isOnQuest 79358
step << Shaman
    #completewith travel11
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Shaman
    .goto Arathi Highlands,59.84,27.57
    >>Next stop: |cRXP_PICK_Arathi Highlands|r
    >>Nearest flight point: |cRXP_PICK_Refuge Pointe, Arathi Highlands|r
    >>Talk to |cRXP_FRIENDLY_Veyric Thunderhame|r
    .turnin -79358 >>Turn in Storm, Earth, and Fire << Shaman
    .target Veyric Thunderhame
step << Shaman
    #label travel11
    .goto Arathi Highlands,59.84,27.57
    >>Talk to |cRXP_FRIENDLY_Veyric Thunderhame|r
    .accept 96135 >>Accept Heed My Call (level 30) << Shaman
    .target Veyric Thunderhame
    .isQuestTurnedIn 79358
step << Shaman
    #completewith travel12
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Shaman
    #label travel12
    .goto Thousand Needles,36.71,39.17
    >>Next stop: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Thalanaar, Feralas|r
    >>Kill |cRXP_ENEMY_Ravaging Tempest|r (elite, bring help). Loot |cRXP_LOOT_Eye of the Tempest|r (Heed My Call)
    .complete -96135,1
    .mob Ravaging Tempest
    .isOnQuest 96135
step << Shaman
    #completewith travel13
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Shaman
    .goto Arathi Highlands,59.84,27.57
    >>Next stop: |cRXP_PICK_Arathi Highlands|r
    >>Nearest flight point: |cRXP_PICK_Refuge Pointe, Arathi Highlands|r
    >>Talk to |cRXP_FRIENDLY_Veyric Thunderhame|r
    .turnin -96135 >>Turn in Heed My Call << Shaman
    .target Veyric Thunderhame
step << Shaman
    .goto Arathi Highlands,59.84,27.57
    >>Talk to |cRXP_FRIENDLY_Veyric Thunderhame|r
    .accept 96016 >>Accept The Tempest's Weapons (level 30) << Shaman
    .target Veyric Thunderhame
    .isQuestTurnedIn 96135
step << Shaman
    #label travel13
    .goto Alterac Mountains,80.50,66.92
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Aerie Peak, The Hinterlands|r
    >>Talk to |cRXP_FRIENDLY_Bath'rah the Windwatcher|r
    .turnin -96016 >>Turn in The Tempest's Weapons << Shaman
    .target Bath'rah the Windwatcher
]])

-- Source: guides/alliance/dungeons/21_The_Stockade_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 21-30
<< Alliance
#name 21 The Stockade quests (A)
#displayname The Stockade (from level 21)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Wetlands,49.67,18.23
    >>Start in: |cRXP_PICK_Wetlands|r
    >>Nearest flight point: |cRXP_PICK_Menethil Harbor, Wetlands|r
    >>|cRXP_WARN_The quests for The Stockade, and those before them, open between level 21 and 22. This guide picks them all up before you go in, so at level 22 one trip does the most|r
    +Start collecting the quests
step
    .goto Wetlands,49.67,18.23
    >>Talk to |cRXP_FRIENDLY_Motley Garmason|r at Dun Modr
    .accept 303 >>Accept The Dark Iron War (level 22)
    .target Motley Garmason
step
    .goto Wetlands,48.01,16.61
    >>Kill 15 |cRXP_ENEMY_Dark Iron Dwarf|r (elite, bring help) (The Dark Iron War)
    >>Kill 5 |cRXP_ENEMY_Dark Iron Saboteur|r (elite, bring help) (The Dark Iron War)
    >>Kill 5 |cRXP_ENEMY_Dark Iron Tunneler|r (elite, bring help) (The Dark Iron War)
    >>Kill 5 |cRXP_ENEMY_Dark Iron Demolitionist|r (elite, bring help) (The Dark Iron War)
    .complete -303,1
    .complete -303,3
    .complete -303,2
    .complete -303,4
    .mob Dark Iron Dwarf
    .mob Dark Iron Saboteur
    .mob Dark Iron Tunneler
    .mob Dark Iron Demolitionist
    .isOnQuest 303
step
    .goto Wetlands,49.67,18.23
    >>Talk to |cRXP_FRIENDLY_Motley Garmason|r at Dun Modr
    .turnin -303 >>Turn in The Dark Iron War
    .target Motley Garmason
step
    .goto Wetlands,49.67,18.23
    >>Talk to |cRXP_FRIENDLY_Motley Garmason|r at Dun Modr
    .accept 378 >>Accept The Fury Runs Deep (level 22)
    .target Motley Garmason
    .isQuestTurnedIn 303
step
    .goto Redridge Mountains,21.17,46.58
    >>Next stop: |cRXP_PICK_Redridge Mountains|r
    >>Nearest flight point: |cRXP_PICK_Lakeshire, Redridge Mountains|r
    >>Talk to |cRXP_FRIENDLY_Guard Berton|r in Lakeshire
    .accept 386 >>Accept What Comes Around... (level 22)
    .target Guard Berton
step
    .goto Duskwood,71.92,47.79
    >>Next stop: |cRXP_PICK_Duskwood|r
    >>Nearest flight point: |cRXP_PICK_Darkshire, Duskwood|r
    >>Talk to |cRXP_FRIENDLY_Councilman Millstipe|r in Darkshire
    .accept 377 >>Accept Crime and Punishment (level 22)
    .target Councilman Millstipe
step
    .goto Westfall,42.50,71.70
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>|cRXP_WARN_Before you enter The Deadmines: get your group together|r
    *You get these inside: The Unsent Letter
    +Ready to enter The Deadmines
step
    #completewith inside1
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_On the way in The Deadmines|r
    >>Open |cRXP_PICK_Defias Gunpowder|r. Loot |cRXP_LOOT_Defias Gunpowder|r and use it on the |cRXP_PICK_Defias Cannon|r: it blows open the door to the ship
    .itemcount 5397,<1
    .collect 5397,1
step
    #label inside1
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_Enter The Deadmines with a group|r
    >>Kill |cRXP_ENEMY_Edwin VanCleef|r (elite, bring help) until you get |cRXP_LOOT_An Unsent Letter|r, then use it to start the quest
    .mob Edwin VanCleef
    .collect 2874,1,373
    .use 2874
    .accept 373 >>Accept The Unsent Letter
step
    .goto Stormwind City,76.42,63.67
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Nikova Raskol|r
    .accept 388 >>Accept The Color of Blood (level 22)
    .target Nikova Raskol
step
    .goto Stormwind City,57.74,47.86
    >>Talk to |cRXP_FRIENDLY_Baros Alexston|r
    .turnin -373 >>Turn in The Unsent Letter
    .target Baros Alexston
step
    .goto Stormwind City,57.74,47.86
    >>Talk to |cRXP_FRIENDLY_Baros Alexston|r
    .accept 389 >>Accept Bazil Thredd
    .target Baros Alexston
    .isQuestTurnedIn 373
step
    .goto Stormwind City,51.49,69.38
    >>Talk to |cRXP_FRIENDLY_Warden Thelwater|r at the Stockade
    .accept 387 >>Accept Quell the Uprising (level 22)
    .target Warden Thelwater
step
    .goto Stormwind City,51.49,69.38
    >>Talk to |cRXP_FRIENDLY_Warden Thelwater|r at the Stockade
    .turnin -389 >>Turn in Bazil Thredd
    .target Warden Thelwater
step
    .goto Stormwind City,51.49,69.38
    >>Talk to |cRXP_FRIENDLY_Warden Thelwater|r at the Stockade
    .accept 391 >>Accept The Stockade Riots
    .target Warden Thelwater
    .isQuestTurnedIn 389
step
    .goto Stormwind City,52.41,70.01
    >>|cRXP_WARN_Before you enter The Stockade: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 391,1 >>The Stockade Riots
    .accept 386,1 >>What Comes Around...
    .accept 377,1 >>Crime and Punishment
    .accept 387,1 >>Quell the Uprising
    .accept 388,1 >>The Color of Blood
    .accept 378,1 >>The Fury Runs Deep
    +Ready to enter The Stockade
step
    #completewith inside2
    .goto Stormwind City,52.41,70.01
    >>|cRXP_WARN_Along the way in The Stockade|r
    >>Kill 10 |cRXP_ENEMY_Defias Prisoner|r (Quell the Uprising)
    >>Kill 8 |cRXP_ENEMY_Defias Convict|r (Quell the Uprising)
    >>Kill 8 |cRXP_ENEMY_Defias Insurgent|r (Quell the Uprising)
    >>Kill |cRXP_ENEMY_Dextren Ward|r, |cRXP_ENEMY_Defias Prisoner|r or |cRXP_ENEMY_Defias Captive|r. Loot 10 |cRXP_LOOT_Red Wool Bandana|r (The Color of Blood)
    .complete -387,1
    .complete -387,2
    .complete -387,3
    .complete -388,1
    .mob Defias Prisoner
    .mob Defias Convict
    .mob Defias Insurgent
    .mob Dextren Ward
    .mob Defias Captive
    .isOnQuest 387,388
step
    .goto Stormwind City,52.41,70.01
    >>|cRXP_WARN_Enter The Stockade with a group|r
    >>Kill |cRXP_ENEMY_Targorr the Dread|r. Loot |cRXP_LOOT_Head of Targorr|r (What Comes Around...)
    .complete -386,1
    .mob Targorr the Dread
    .isOnQuest 386
step
    .goto Stormwind City,52.41,70.01
    >>|cRXP_WARN_Still inside The Stockade|r
    >>Kill |cRXP_ENEMY_Kam Deepfury|r. Loot |cRXP_LOOT_Head of Deepfury|r (The Fury Runs Deep)
    .complete -378,1
    .mob Kam Deepfury
    .isOnQuest 378
step
    .goto Stormwind City,52.41,70.01
    >>|cRXP_WARN_Still inside The Stockade|r
    >>Kill |cRXP_ENEMY_Bazil Thredd|r. Loot |cRXP_LOOT_Head of Bazil Thredd|r (The Stockade Riots)
    .complete -391,1
    .mob Bazil Thredd
    .isOnQuest 391
step
    #label inside2
    .goto Stormwind City,52.41,70.01
    >>|cRXP_WARN_Still inside The Stockade|r
    >>Kill |cRXP_ENEMY_Dextren Ward|r. Loot |cRXP_LOOT_Hand of Dextren Ward|r (Crime and Punishment)
    .complete -377,1
    .mob Dextren Ward
    .isOnQuest 377
step
    .goto Stormwind City,52.41,70.01
    >>|cRXP_WARN_Before you leave The Stockade: get what is still missing|r
    >>Kill 10 |cRXP_ENEMY_Defias Prisoner|r (Quell the Uprising)
    >>Kill 8 |cRXP_ENEMY_Defias Convict|r (Quell the Uprising)
    >>Kill 8 |cRXP_ENEMY_Defias Insurgent|r (Quell the Uprising)
    >>Kill |cRXP_ENEMY_Dextren Ward|r, |cRXP_ENEMY_Defias Prisoner|r or |cRXP_ENEMY_Defias Captive|r. Loot 10 |cRXP_LOOT_Red Wool Bandana|r (The Color of Blood)
    .complete -387,1
    .complete -387,2
    .complete -387,3
    .complete -388,1
    .mob Defias Prisoner
    .mob Defias Convict
    .mob Defias Insurgent
    .mob Dextren Ward
    .mob Defias Captive
    .isOnQuest 387,388
step
    .goto Stormwind City,51.49,69.38
    >>Talk to |cRXP_FRIENDLY_Warden Thelwater|r at the Stockade
    .turnin -387 >>Turn in Quell the Uprising
    .turnin -391 >>Turn in The Stockade Riots
    .target Warden Thelwater
step
    .goto Stormwind City,76.42,63.67
    >>Talk to |cRXP_FRIENDLY_Nikova Raskol|r
    .turnin -388 >>Turn in The Color of Blood
    .target Nikova Raskol
step
    .goto Duskwood,71.92,47.79
    >>Next stop: |cRXP_PICK_Duskwood|r
    >>Nearest flight point: |cRXP_PICK_Darkshire, Duskwood|r
    >>Talk to |cRXP_FRIENDLY_Councilman Millstipe|r in Darkshire
    .turnin -377 >>Turn in Crime and Punishment
    .target Councilman Millstipe
step
    .goto Redridge Mountains,21.17,46.58
    >>Next stop: |cRXP_PICK_Redridge Mountains|r
    >>Nearest flight point: |cRXP_PICK_Lakeshire, Redridge Mountains|r
    >>Talk to |cRXP_FRIENDLY_Guard Berton|r in Lakeshire
    .turnin -386 >>Turn in What Comes Around...
    .target Guard Berton
step
    #label travel1
    .goto Wetlands,49.67,18.23
    >>Next stop: |cRXP_PICK_Wetlands|r
    >>Nearest flight point: |cRXP_PICK_Menethil Harbor, Wetlands|r
    >>Talk to |cRXP_FRIENDLY_Motley Garmason|r at Dun Modr
    .turnin -378 >>Turn in The Fury Runs Deep
    .target Motley Garmason
]])

-- Source: guides/alliance/dungeons/24_Excavation_Site_Wetlands_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 21-30
<< Alliance
#name 24 Excavation Site: Wetlands quests (A)
#displayname Excavation Site: Wetlands (from level 24)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Redridge Mountains,25.79,46.44
    >>Start in: |cRXP_PICK_Redridge Mountains|r
    >>Nearest flight point: |cRXP_PICK_Lakeshire, Redridge Mountains|r
    >>Talk to |cRXP_FRIENDLY_Dorin Songblade|r in Lakeshire
    .accept 95772 >>Accept Songblade Search
    .target Dorin Songblade
step
    .goto Wetlands,8.55,55.74
    >>Next stop: |cRXP_PICK_Wetlands|r
    >>Nearest flight point: |cRXP_PICK_Menethil Harbor, Wetlands|r
    >>Talk to |cRXP_FRIENDLY_James Halloran|r in Menethil Harbor
    .accept 484 >>Accept Young Crocolisk Skins
    .target James Halloran
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r in the Green Belt
    .accept 276 >>Accept Tramping Paws
    .target Rethiel the Greenwarden
step
    .goto Wetlands,62.55,69.85
    >>Kill 15 |cRXP_ENEMY_Mosshide Gnoll|r (Tramping Paws)
    .complete -276,1
    .mob Mosshide Gnoll
    .isOnQuest 276
step
    .goto Wetlands,63.79,63.21
    >>Kill 10 |cRXP_ENEMY_Mosshide Mongrel|r (Tramping Paws)
    .complete -276,2
    .mob Mosshide Mongrel
    .isOnQuest 276
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r in the Green Belt
    .turnin -276 >>Turn in Tramping Paws
    .target Rethiel the Greenwarden
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r in the Green Belt
    .accept 277 >>Accept Fire Taboo
    .target Rethiel the Greenwarden
    .isQuestTurnedIn 276
step
    .goto Wetlands,43.06,32.88
    >>Kill |cRXP_ENEMY_Mosshide Fenrunner|r, |cRXP_ENEMY_Mosshide Trapper|r or |cRXP_ENEMY_Mosshide Brute|r. Loot 9 |cRXP_LOOT_Crude Flint|r (Fire Taboo)
    .complete -277,1
    .mob Mosshide Fenrunner
    .mob Mosshide Trapper
    .mob Mosshide Brute
    .isOnQuest 277
step
    .goto Wetlands,52.20,36.23
    >>Kill |cRXP_ENEMY_Young Wetlands Crocolisk|r. Loot 6 |cRXP_LOOT_Young Crocolisk Skin|r (Young Crocolisk Skins)
    .complete -484,1
    .mob Young Wetlands Crocolisk
    .isOnQuest 484
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r in the Green Belt
    .turnin -277 >>Turn in Fire Taboo
    .target Rethiel the Greenwarden
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r in the Green Belt
    .accept 275 >>Accept Blisters on the Land
    .target Rethiel the Greenwarden
    .isQuestTurnedIn 277
step
    .goto Wetlands,37.41,33.39
    >>Kill 12 |cRXP_ENEMY_Fen Creeper|r (Blisters on the Land)
    .complete -275,1
    .mob Fen Creeper
    .isOnQuest 275
step
    .goto Wetlands,8.55,55.74
    >>Talk to |cRXP_FRIENDLY_James Halloran|r in Menethil Harbor
    .turnin -484 >>Turn in Young Crocolisk Skins
    .target James Halloran
step
    .goto Wetlands,8.55,55.74
    >>Talk to |cRXP_FRIENDLY_James Halloran|r in Menethil Harbor
    .accept 98815 >>Accept Highland Hides
    .target James Halloran
    .isQuestTurnedIn 484
step
    .goto Wetlands,11.88,58.82
    >>Talk to |cRXP_FRIENDLY_Caitlin Grassman|r in Menethil Harbor
    .accept 95647 >>Accept Lost in the Thicket Things
    .target Caitlin Grassman
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r in the Green Belt
    .turnin -275 >>Turn in Blisters on the Land
    .target Rethiel the Greenwarden
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r in the Green Belt
    .accept 95646 >>Accept Horrors in the Highland
    .target Rethiel the Greenwarden
    .isQuestTurnedIn 275
step
    .goto Wetlands,49.20,60.54
    >>|cRXP_WARN_You now have every quest for Excavation Site: Wetlands that starts outside. If one isn't ticked, go back and get it|r
    .accept 98815,1 >>Highland Hides
    .accept 95646,1 >>Horrors in the Highland
    .accept 95647,1 >>Lost in the Thicket Things
    .accept 95772,1 >>Songblade Search
    *Next, outside the instance: Horrors in the Highland
    +I have all the quests for Excavation Site: Wetlands
step
    .goto Wetlands,49.20,60.54
    >>Kill |cRXP_ENEMY_Highland Horror|r (elite, bring help). Loot |cRXP_LOOT_Horrible Rootcore|r (Horrors in the Highland)
    *Horrors in the Highland: outside the instance, before you go in. There is more of it inside
    .complete -95646,1
    .mob Highland Horror
    .isOnQuest 95646
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r in the Green Belt
    .turnin -95646 >>Turn in Horrors in the Highland
    .target Rethiel the Greenwarden
step
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_Before you enter Excavation Site: Wetlands: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 98815,1 >>Highland Hides
    .accept 95647,1 >>Lost in the Thicket Things
    .accept 95772,1 >>Songblade Search
    *You get these inside: Fallen in the Fen, Heartwoven, Lost Relic Carry
    +Ready to enter Excavation Site: Wetlands
step
    #completewith inside1
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_Along the way in Excavation Site: Wetlands|r
    >>Kill |cRXP_ENEMY_Shadetooth|r, |cRXP_ENEMY_Thicket Lurker|r or |cRXP_ENEMY_Thicket Hunter|r. Loot 4 |cRXP_LOOT_Thicket Raptor Hide|r (Highland Hides)
    .complete -98815,1
    .mob Shadetooth
    .mob Thicket Lurker
    .mob Thicket Hunter
    .isOnQuest 98815
step
    #completewith inside2
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_Along the way in Excavation Site: Wetlands|r
    >>Talk to |cRXP_FRIENDLY_Ardin Grassman|r or do what the quest asks there (Lost in the Thicket Things)
    .complete -95647,1
    .target Ardin Grassman
    .isOnQuest 95647
step
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_Enter Excavation Site: Wetlands with a group|r
    >>Kill |cRXP_ENEMY_Relic Guardian|r (elite, bring help) until you get |cRXP_LOOT_Titan Relic|r, then use it to start the quest
    .mob Relic Guardian
    .collect 270865,1,95810
    .use 270865
    .accept 95810 >>Accept Lost Relic Carry
step
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_Still inside Excavation Site: Wetlands|r
    >>Talk to |cRXP_FRIENDLY_Daewyn Songblade|r
    .turnin -95772 >>Turn in Songblade Search
    .target Daewyn Songblade
step
    #label inside2
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_Still inside Excavation Site: Wetlands|r
    >>Talk to |cRXP_FRIENDLY_Daewyn Songblade|r
    .accept 95795 >>Accept Fallen in the Fen
    .target Daewyn Songblade
    .isQuestTurnedIn 95772
step
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_Still inside Excavation Site: Wetlands|r
    >>Talk to |cRXP_FRIENDLY_Ardin Grassman|r or do what the quest asks there (Lost in the Thicket Things)
    .complete -95647,1
    .target Ardin Grassman
    .isOnQuest 95647
step
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_Still inside Excavation Site: Wetlands|r
    >>Talk to |cRXP_FRIENDLY_Ardin Grassman|r
    .turnin -95647 >>Turn in Lost in the Thicket Things
    .target Ardin Grassman
step
    #label inside1
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_Still inside Excavation Site: Wetlands|r
    >>Talk to |cRXP_FRIENDLY_Ardin Grassman|r
    .accept 95809 >>Accept Heartwoven
    .target Ardin Grassman
    .isQuestTurnedIn 95647
step
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_Before you leave Excavation Site: Wetlands: get what is still missing|r
    >>Kill |cRXP_ENEMY_Shadetooth|r, |cRXP_ENEMY_Thicket Lurker|r or |cRXP_ENEMY_Thicket Hunter|r. Loot 4 |cRXP_LOOT_Thicket Raptor Hide|r (Highland Hides)
    .complete -98815,1
    .mob Shadetooth
    .mob Thicket Lurker
    .mob Thicket Hunter
    .isOnQuest 98815
step
    .goto Wetlands,38.81,52.39
    >>You already carry |cRXP_LOOT_Titan Relic|r (Lost Relic Carry)
    *The arrow points to your next stop
    .complete -95810,1
    .isOnQuest 95810
step
    .goto Wetlands,38.81,52.39
    >>Talk to |cRXP_FRIENDLY_Prospector Whelgar|r
    .turnin -95810 >>Turn in Lost Relic Carry
    .target Prospector Whelgar
step
    .goto Wetlands,38.81,52.39
    >>Talk to |cRXP_FRIENDLY_Prospector Whelgar|r
    .accept 98824 >>Accept Prehistoric Prism
    .target Prospector Whelgar
    .isQuestTurnedIn 95810
step
    .goto Wetlands,8.55,55.74
    >>You already carry |cRXP_LOOT_Titan Relic|r (Prehistoric Prism)
    *The arrow points to your next stop
    .complete -98824,1
    .isOnQuest 98824
step
    .goto Wetlands,8.55,55.74
    >>Talk to |cRXP_FRIENDLY_James Halloran|r in Menethil Harbor
    .turnin -98815 >>Turn in Highland Hides
    .target James Halloran
step
    .goto Wetlands,11.88,58.82
    >>Talk to |cRXP_FRIENDLY_Caitlin Grassman|r in Menethil Harbor
    .turnin -95809 >>Turn in Heartwoven
    .target Caitlin Grassman
step
    .goto Ironforge,69.93,18.55
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_High Explorer Magellas|r in the Hall of Explorers
    .turnin -98824 >>Turn in Prehistoric Prism
    .target High Explorer Magellas
step
    #label travel1
    .goto Redridge Mountains,25.79,46.44
    >>Next stop: |cRXP_PICK_Redridge Mountains|r
    >>Nearest flight point: |cRXP_PICK_Lakeshire, Redridge Mountains|r
    >>Talk to |cRXP_FRIENDLY_Dorin Songblade|r in Lakeshire
    .turnin -95795 >>Turn in Fallen in the Fen
    .target Dorin Songblade
]])

-- Source: guides/alliance/dungeons/25_City_of_Dalaran_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 21-30
<< Alliance
#name 25 City of Dalaran quests (A)
#displayname City of Dalaran (from level 25)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Stormwind City,48.71,87.62
    >>Start in: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>|cRXP_WARN_The quests for City of Dalaran, and those before them, open between level 25 and 30. This guide picks them all up before you go in, so at level 30 one trip does the most|r
    +Start collecting the quests
step
    .goto Stormwind City,48.71,87.62
    >>Talk to |cRXP_FRIENDLY_High Sorcerer Andromath|r at the top of the mages' tower
    .accept 92489 >>Accept Power Overwhelming
    .target High Sorcerer Andromath
step
    .goto Stormwind City,31.50,62.61
    >>Talk to |cRXP_FRIENDLY_Shylamiir|r
    .accept 92456 >>Accept A Green Sample
    .target Shylamiir
step
    .goto Hillsbrad Foothills,48.33,60.03
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Emissary Jacques|r in Southshore
    .accept 92432 >>Accept An Alarming Request (level 30)
    .target Emissary Jacques
step
    .goto Silverpine Forest,68.62,45.13
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Image of Archmage Modera|r
    .turnin -92432 >>Turn in An Alarming Request
    .target Image of Archmage Modera
step
    .goto Silverpine Forest,68.62,45.13
    >>Talk to |cRXP_FRIENDLY_Image of Archmage Modera|r
    .accept 92457 >>Accept Starving Arcane
    .accept 92458 >>Accept Heart of Disruption
    .target Image of Archmage Modera
    .isQuestTurnedIn 92432
step
    .goto Alterac Mountains,8.46,59.21
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>|cRXP_WARN_Before you enter City of Dalaran: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 92456,1 >>A Green Sample
    .accept 92457,1 >>Starving Arcane
    .accept 92458,1 >>Heart of Disruption
    .accept 92489,1 >>Power Overwhelming
    +Ready to enter City of Dalaran
step
    #completewith inside1
    .goto Alterac Mountains,8.46,59.21
    >>|cRXP_WARN_Along the way in City of Dalaran|r
    >>Open |cRXP_PICK_Fel Plant|r. Loot |cRXP_LOOT_Fel Infused Blossom|r (A Green Sample)
    >>Kill 8 |cRXP_ENEMY_Seeking Remnant|r (Starving Arcane)
    >>Kill 8 |cRXP_ENEMY_Saturated Remnant|r (Starving Arcane)
    >>Kill 8 |cRXP_ENEMY_Mana Echo|r (Starving Arcane)
    .complete -92456,1
    .complete -92457,1
    .complete -92457,2
    .complete -92457,3
    .mob Seeking Remnant
    .mob Saturated Remnant
    .mob Mana Echo
    .isOnQuest 92456,92457
step
    .goto Alterac Mountains,8.46,59.21
    >>|cRXP_WARN_Enter City of Dalaran with a group|r
    >>Kill |cRXP_ENEMY_Arcanic Enigma|r (Power Overwhelming)
    .complete -92489,1
    .mob Arcanic Enigma
    .isOnQuest 92489
step
    #label inside1
    .goto Alterac Mountains,8.46,59.21
    >>|cRXP_WARN_Still inside City of Dalaran|r
    >>Kill |cRXP_ENEMY_Shade of the Archmage|r. Loot |cRXP_LOOT_Arcane Mote|r (Heart of Disruption)
    .complete -92458,1
    .mob Shade of the Archmage
    .isOnQuest 92458
step
    .goto Alterac Mountains,8.46,59.21
    >>|cRXP_WARN_Before you leave City of Dalaran: get what is still missing|r
    >>Open |cRXP_PICK_Fel Plant|r. Loot |cRXP_LOOT_Fel Infused Blossom|r (A Green Sample)
    >>Kill 8 |cRXP_ENEMY_Seeking Remnant|r (Starving Arcane)
    >>Kill 8 |cRXP_ENEMY_Saturated Remnant|r (Starving Arcane)
    >>Kill 8 |cRXP_ENEMY_Mana Echo|r (Starving Arcane)
    .complete -92456,1
    .complete -92457,1
    .complete -92457,2
    .complete -92457,3
    .mob Seeking Remnant
    .mob Saturated Remnant
    .mob Mana Echo
    .isOnQuest 92456,92457
step
    .goto Silverpine Forest,68.62,45.13
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Image of Archmage Modera|r
    .turnin -92457 >>Turn in Starving Arcane
    .turnin -92458 >>Turn in Heart of Disruption
    .target Image of Archmage Modera
step
    .goto Stormwind City,31.50,62.61
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Shylamiir|r
    .turnin -92456 >>Turn in A Green Sample
    .target Shylamiir
step
    #label travel1
    .goto Stormwind City,48.71,87.62
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_High Sorcerer Andromath|r at the top of the mages' tower
    .turnin -92489 >>Turn in Power Overwhelming
    .target High Sorcerer Andromath
]])

-- Source: guides/alliance/dungeons/27_Scarlet_Monastery_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 21-30
<< Alliance
#name 27 Scarlet Monastery quests (A)
#displayname Scarlet Monastery (from level 27)

step
    #completewith travel1
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Desolace,66.52,7.91
    >>Start in: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Nijel's Point, Desolace|r
    >>|cRXP_WARN_The quests for Scarlet Monastery, and those before them, open between level 27 and 35. This guide picks them all up before you go in, so at level 35 one trip does the most|r
    +Start collecting the quests
step
    .goto Desolace,66.52,7.91
    >>Talk to |cRXP_FRIENDLY_Brother Anton|r at Nijel's Point
    .accept 261 >>Accept Down the Scarlet Path (level 34)
    .target Brother Anton
step
    .goto Desolace,63.86,88.83
    >>Kill 30 |cRXP_ENEMY_Undead Ravager|r (Down the Scarlet Path)
    .complete -261,1
    .mob Undead Ravager
    .isOnQuest 261
step
    .goto Desolace,66.52,7.91
    >>Talk to |cRXP_FRIENDLY_Brother Anton|r at Nijel's Point
    .turnin -261 >>Turn in Down the Scarlet Path
    .target Brother Anton
step
    #label travel1
    .goto Desolace,66.52,7.91
    >>Talk to |cRXP_FRIENDLY_Brother Anton|r at Nijel's Point
    .accept 1052 >>Accept Down the Scarlet Path (level 34)
    .target Brother Anton
    .isQuestTurnedIn 261
step
    #completewith travel2
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    .goto Stormwind City,48.48,49.09
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Katherine the Pure|r in the Cathedral of Light
    .accept 79946 >>Accept A Brother In Need (level 35) << Paladin
    .target Katherine the Pure
    *Only if you have done Orders from the Grand Crusader (79945)
    .isQuestTurnedIn 79945
step
    #label travel2
    .goto Ironforge,74.97,12.48
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Librarian Mae Paledust|r
    .accept 1050 >>Accept Mythology of the Titans (level 28)
    .target Librarian Mae Paledust
step << Mage
    #completewith travel3
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Mage
    #label travel3
    .goto Ironforge,27.25,8.30
    >>Talk to |cRXP_FRIENDLY_Bink|r
    .accept 1947 >>Accept Journey to the Marsh (level 30) << Mage
    .target Bink
step << Rogue
    #completewith inside1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78261 >>Accept The Horn of Xelthos << Rogue
step << Rogue
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Before you enter Shadowfang Keep: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 78261,1 >>The Horn of Xelthos << Rogue
    +Ready to enter Shadowfang Keep
step << Rogue
    #completewith inside1
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_On the way in Shadowfang Keep|r
    >>After |cRXP_ENEMY_Rethilgore|r, free the prisoner in the cell beside him: he opens the door to the courtyard
    +Done
step << Rogue
    #label inside1
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Enter Shadowfang Keep with a group|r
    >>Open |cRXP_PICK_Ornamented Chest|r. Loot |cRXP_LOOT_Horn of Xelthos|r (The Horn of Xelthos)
    +The Horn of Xelthos: part 2 done
    .isOnQuest 78261
step << Rogue
    #completewith travel5
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Rogue
    #label travel5
    .goto Stonetalon Mountains,58.22,51.74
    >>Next stop: |cRXP_PICK_Stonetalon Mountains|r
    >>Nearest flight point: |cRXP_PICK_Astranaar, Ashenvale|r
    >>Talk to |cRXP_FRIENDLY_Veenix|r or do what the quest asks there (The Horn of Xelthos)
    .complete -78261,1
    .complete -78261,2
    .target Veenix
    .isOnQuest 78261
step << Mage
    #completewith travel6
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin -1947 >>Turn in Journey to the Marsh << Mage
    .target Tabetha
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .accept 1949 >>Accept Hidden Secrets (level 30) << Mage
    .target Tabetha
    .isQuestTurnedIn 1947
step << Mage
    .goto Thousand Needles,78.29,75.70
    >>Next stop: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Magus Tirth|r in the Shimmering Flats
    .turnin -1949 >>Turn in Hidden Secrets << Mage
    .target Magus Tirth
step << Mage
    .goto Thousand Needles,78.29,75.70
    >>Talk to |cRXP_FRIENDLY_Magus Tirth|r in the Shimmering Flats
    .accept 1950 >>Accept Get the Scoop (level 30) << Mage
    .target Magus Tirth
    .isQuestTurnedIn 1949
step << Mage
    .goto Thousand Needles,79.61,75.63
    >>Talk to |cRXP_FRIENDLY_"Plucky" Johnson|r or do what the quest asks there (Get the Scoop)
    .complete -1950,1
    .target "Plucky" Johnson
    .isOnQuest 1950
step << Mage
    .goto Thousand Needles,78.29,75.70
    >>Talk to |cRXP_FRIENDLY_Magus Tirth|r in the Shimmering Flats
    .turnin -1950 >>Turn in Get the Scoop << Mage
    .target Magus Tirth
step << Mage
    #label travel6
    .goto Thousand Needles,78.29,75.70
    >>Talk to |cRXP_FRIENDLY_Magus Tirth|r in the Shimmering Flats
    .accept 1951 >>Accept Rituals of Power (level 30) << Mage
    .target Magus Tirth
    .isQuestTurnedIn 1950
step
    #completewith travel7
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Hillsbrad Foothills,51.47,58.35
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Raleigh the Devout|r in Southshore, upstairs in the inn
    .turnin -1052 >>Turn in Down the Scarlet Path
    .target Raleigh the Devout
step
    .goto Hillsbrad Foothills,51.47,58.35
    >>Talk to |cRXP_FRIENDLY_Raleigh the Devout|r in Southshore, upstairs in the inn
    .accept 1053 >>Accept In the Name of the Light (level 34)
    .target Raleigh the Devout
    .isQuestTurnedIn 1052
step
    .goto Alterac Mountains,9.51,62.25
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Magus Olvek|r
    .accept 96800 >>Accept Past Due (level 30)
    .target Magus Olvek
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Click |cRXP_PICK_Dead Drop|r
    .turnin -78261 >>Turn in The Horn of Xelthos << Rogue
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78307 >>Accept The Horn of Xelthos << Rogue
    .isQuestTurnedIn 78261
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .turnin -78307 >>Turn in The Horn of Xelthos << Rogue
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78676 >>Accept The Eye of Bhossca << Rogue
    .isQuestTurnedIn 78307
step
    .goto Tirisfal Glades,82.60,33.80
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>|cRXP_WARN_Before you enter Scarlet Monastery: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 78676,1 >>The Eye of Bhossca << Rogue
    .accept 1050,1 >>Mythology of the Titans
    .accept 96800,1 >>Past Due
    .accept 1951,1 >>Rituals of Power << Mage
    .accept 1053,1 >>In the Name of the Light
    *Also A Brother In Need (Paladin only), if you have done Orders from the Grand Crusader (79945)
    *You get these inside: By The Light's Grace (Paladin only), Aeonas the Vindicated (Paladin only)
    +Ready to enter Scarlet Monastery
step << Rogue
    #completewith inside3
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Along the way in Scarlet Monastery|r
    >>Open |cRXP_PICK_Padlocked Reliquary|r. Loot |cRXP_LOOT_Eye of Bhossca|r (The Eye of Bhossca)
    .complete -78676,1
    .isOnQuest 78676
step
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Enter Scarlet Monastery with a group|r
    >>Kill |cRXP_ENEMY_Houndmaster Loksey|r (In the Name of the Light)
    .complete -1053,4
    .mob Houndmaster Loksey
    .isOnQuest 1053
step
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Open |cRXP_PICK_Mythology of the Titans|r. Loot |cRXP_LOOT_Mythology of the Titans|r (Mythology of the Titans)
    >>Open |cRXP_PICK_The Lost Magic of the Runemasters|r. Loot |cRXP_LOOT_The Lost Magic of the Runemasters|r (Past Due)
    .complete -1050,1
    .complete -96800,1
    .isOnQuest 1050,96800
step << Mage
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Open |cRXP_PICK_Rituals of Power|r. Loot |cRXP_LOOT_Rituals of Power|r (Rituals of Power)
    .complete -1951,1
    .isOnQuest 1951
step
    #completewith inside2
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_On the way in Scarlet Monastery|r
    >>Kill |cRXP_ENEMY_Arcanist Doan|r in the Library, then open |cRXP_PICK_Doan's Strongbox|r behind him. Loot |cRXP_LOOT_The Scarlet Key|r: it opens the doors of the Armory and the Cathedral. One in the group is enough
    .itemcount 7146,<1
    .collect 7146,1
step
    #label inside2
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Kill |cRXP_ENEMY_Herod|r (In the Name of the Light)
    .complete -1053,3
    .mob Herod
    .isOnQuest 1053
step
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Kill |cRXP_ENEMY_Scarlet Commander Mograine|r (In the Name of the Light)
    .complete -1053,2
    .mob Scarlet Commander Mograine
    .isOnQuest 1053
step
    #label inside3
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Kill |cRXP_ENEMY_High Inquisitor Whitemane|r (In the Name of the Light)
    .complete -1053,1
    .mob High Inquisitor Whitemane
    .isOnQuest 1053
step << Paladin
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Talk to |cRXP_FRIENDLY_Aeonas|r
    .turnin -79946 >>Turn in A Brother In Need << Paladin
    .target Aeonas
    .isOnQuest 79946
step << Paladin
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Talk to |cRXP_FRIENDLY_Aeonas|r
    .accept 79963 >>Accept By The Light's Grace (level 35) << Paladin
    .target Aeonas
    .isQuestTurnedIn 79946
step << Paladin
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Heal |cRXP_FRIENDLY_Aeonas|r to full health. He is in the chamber at the back of the Cathedral (By The Light's Grace)
    +Done
    .isOnQuest 79963
step << Paladin
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Talk to |cRXP_FRIENDLY_Aeonas|r
    .turnin -79963 >>Turn in By The Light's Grace << Paladin
    .target Aeonas
    .isOnQuest 79963
step << Paladin
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Talk to |cRXP_FRIENDLY_Aeonas|r
    .accept 79970 >>Accept Aeonas the Vindicated (level 35) << Paladin
    .target Aeonas
    .isQuestTurnedIn 79963
step << Rogue
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Before you leave Scarlet Monastery: get what is still missing|r
    >>Open |cRXP_PICK_Padlocked Reliquary|r. Loot |cRXP_LOOT_Eye of Bhossca|r (The Eye of Bhossca)
    .complete -78676,1
    .isOnQuest 78676
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Click |cRXP_PICK_Dead Drop|r
    .turnin -78676 >>Turn in The Eye of Bhossca << Rogue
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78699 >>Accept The Eye of Bhossca << Rogue
    .isQuestTurnedIn 78676
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .turnin -78699 >>Turn in The Eye of Bhossca << Rogue
step
    .goto Alterac Mountains,9.51,62.25
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Magus Olvek|r
    .turnin -96800 >>Turn in Past Due
    .target Magus Olvek
step
    .goto Hillsbrad Foothills,51.47,58.35
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Raleigh the Devout|r in Southshore, upstairs in the inn
    .turnin -1053 >>Turn in In the Name of the Light
    .target Raleigh the Devout
step
    #label travel7
    .goto Ironforge,74.97,12.48
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Librarian Mae Paledust|r
    .turnin -1050 >>Turn in Mythology of the Titans
    .target Librarian Mae Paledust
step << Paladin
    #completewith travel8
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    .goto Stormwind City,48.65,49.12
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Aeonas the Vindicated|r or do what the quest asks there (Aeonas the Vindicated)
    .complete -79970,1
    .target Aeonas the Vindicated
    .isOnQuest 79970
step << Paladin
    #label travel8
    .goto Stormwind City,48.65,49.12
    >>Talk to |cRXP_FRIENDLY_Aeonas the Vindicated|r
    .turnin -79970 >>Turn in Aeonas the Vindicated << Paladin
    .target Aeonas the Vindicated
    .isOnQuest 79970
step << Mage
    #completewith travel9
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    #label travel9
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin -1951 >>Turn in Rituals of Power << Mage
    .target Tabetha
]])

-- Source: guides/alliance/dungeons/28_Razorfen_Downs_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 21-30
<< Alliance
#name 28 Razorfen Downs quests (A)
#displayname Razorfen Downs (from level 28)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Alterac Mountains,15.30,73.93
    >>Start in: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>|cRXP_WARN_The quests for Razorfen Downs, and those before them, open between level 28 and 39. This guide picks them all up before you go in, so at level 39 one trip does the most|r
    +Start collecting the quests
step
    .goto Alterac Mountains,15.30,73.93
    >>Talk to |cRXP_FRIENDLY_Archmage Lan'dalock|r in the City of Dalaran
    .accept 96773 >>Accept The Coldbringer's Eye (level 34)
    .target Archmage Lan'dalock
step
    #label travel1
    .goto Stormwind City,50.31,45.47
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Archbishop Benedictus|r
    .accept 3636 >>Accept Bring the Light (level 39)
    .target Archbishop Benedictus
step
    #completewith travel2
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto 2652,72.73,31.17
    >>Next stop: |cRXP_PICK_Shen'dralas|r
    >>Talk to |cRXP_FRIENDLY_Kog'thug the Brave|r at Bristleback Retreat
    .accept 93604 >>Accept Agamaggan's Blood (level 35)
    .target Kog'thug the Brave
    *Only if you have done Passing the Blame (93601, starts in Shen'dralas)
    .isQuestTurnedIn 93601
step
    .goto The Barrens,49.01,94.94
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Myriam Moonsinger|r
    .accept 6626 >>Accept A Host of Evil
    .target Myriam Moonsinger
step
    .goto The Barrens,49.12,93.47
    >>|cRXP_WARN_You now have every quest for Razorfen Downs that starts outside. If one isn't ticked, go back and get it|r
    .accept 6626,1 >>A Host of Evil
    .accept 96773,1 >>The Coldbringer's Eye
    .accept 3636,1 >>Bring the Light
    *Also Agamaggan's Blood, if you have done Passing the Blame (93601, starts in Shen'dralas)
    *Next, outside the instance: Agamaggan's Blood, A Host of Evil
    +I have all the quests for Razorfen Downs
step
    .goto The Barrens,49.12,93.47
    >>Kill |cRXP_ENEMY_Virulent Blood of Agamaggan|r (elite, bring help). Loot |cRXP_LOOT_Virulent Blood of Agamaggan|r (Agamaggan's Blood)
    .complete -93604,1
    .mob Virulent Blood of Agamaggan
    .isOnQuest 93604
step
    .goto The Barrens,47.30,89.79
    >>Kill 8 |cRXP_ENEMY_Death's Head Cultist|r (A Host of Evil)
    >>Kill 8 |cRXP_ENEMY_Razorfen Battleguard|r (elite, bring help) (A Host of Evil)
    *A Host of Evil: outside the instance, before you go in
    .complete -6626,3
    .complete -6626,1
    .mob Death's Head Cultist
    .mob Razorfen Battleguard
    .isOnQuest 6626
step
    .goto The Barrens,47.05,91.74
    >>Kill 8 |cRXP_ENEMY_Razorfen Thornweaver|r (elite, bring help) (A Host of Evil)
    *A Host of Evil: outside the instance, before you go in
    .complete -6626,2
    .mob Razorfen Thornweaver
    .isOnQuest 6626
step
    .goto The Barrens,49.00,93.90
    >>|cRXP_WARN_Before you enter Razorfen Downs: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 6626,1 >>A Host of Evil
    .accept 96773,1 >>The Coldbringer's Eye
    .accept 3636,1 >>Bring the Light
    *You get these inside: Scourge of the Downs, Extinguishing the Idol
    +Ready to enter Razorfen Downs
step
    #completewith inside1
    .goto The Barrens,49.00,93.90
    >>|cRXP_WARN_Along the way in Razorfen Downs|r
    >>Open |cRXP_PICK_The Coldbringer's Eye|r. Loot |cRXP_LOOT_The Coldbringer's Eye|r (The Coldbringer's Eye)
    .complete -96773,1
    .isOnQuest 96773
step
    .goto The Barrens,49.00,93.90
    >>|cRXP_WARN_Enter Razorfen Downs with a group|r
    >>Talk to |cRXP_FRIENDLY_Belnistrasz|r
    .accept 3523 >>Accept Scourge of the Downs (level 32)
    .target Belnistrasz
step
    .goto The Barrens,49.00,93.90
    >>|cRXP_WARN_Still inside Razorfen Downs|r
    >>Talk to |cRXP_FRIENDLY_Belnistrasz|r
    .turnin -3523 >>Turn in Scourge of the Downs
    .target Belnistrasz
step
    .goto The Barrens,49.00,93.90
    >>|cRXP_WARN_Still inside Razorfen Downs|r
    >>Talk to |cRXP_FRIENDLY_Belnistrasz|r
    .accept 3525 >>Accept Extinguishing the Idol (level 32)
    .target Belnistrasz
    .isQuestTurnedIn 3523
step
    .goto The Barrens,49.00,93.90
    >>|cRXP_WARN_Still inside Razorfen Downs|r
    >>Protect Belnistrasz while he performs the ritual to shut down the idol (Extinguishing the Idol)
    .complete -3525,1
    .isOnQuest 3525
step
    .goto The Barrens,49.00,93.90
    >>|cRXP_WARN_Still inside Razorfen Downs|r
    >>Click |cRXP_PICK_Belnistrasz's Brazier|r
    .turnin -3525 >>Turn in Extinguishing the Idol
step
    #label inside1
    .goto The Barrens,49.00,93.90
    >>|cRXP_WARN_Still inside Razorfen Downs|r
    >>Kill |cRXP_ENEMY_Amnennar the Coldbringer|r (Bring the Light)
    .complete -3636,1
    .mob Amnennar the Coldbringer
    .isOnQuest 3636
step
    .goto The Barrens,49.00,93.90
    >>|cRXP_WARN_Before you leave Razorfen Downs: get what is still missing|r
    >>Open |cRXP_PICK_The Coldbringer's Eye|r. Loot |cRXP_LOOT_The Coldbringer's Eye|r (The Coldbringer's Eye)
    .complete -96773,1
    .isOnQuest 96773
step
    .goto The Barrens,49.01,94.94
    >>Talk to |cRXP_FRIENDLY_Myriam Moonsinger|r
    .turnin -6626 >>Turn in A Host of Evil
    .target Myriam Moonsinger
step
    #label travel2
    .goto 2652,72.73,31.17
    >>Next stop: |cRXP_PICK_Shen'dralas|r
    >>Talk to |cRXP_FRIENDLY_Kog'thug the Brave|r at Bristleback Retreat
    .turnin -93604 >>Turn in Agamaggan's Blood
    .target Kog'thug the Brave
    .isOnQuest 93604
step
    #completewith travel3
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Stormwind City,50.31,45.47
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Archbishop Benedictus|r
    .turnin -3636 >>Turn in Bring the Light
    .target Archbishop Benedictus
step
    #label travel3
    .goto Alterac Mountains,15.30,73.93
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Archmage Lan'dalock|r in the City of Dalaran
    .turnin -96773 >>Turn in The Coldbringer's Eye
    .target Archmage Lan'dalock
]])

-- Source: guides/alliance/dungeons/30_Uldaman_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 21-30
<< Alliance
#name 30 Uldaman quests (A)
#displayname Uldaman (from level 30)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    #label travel1
    .goto Loch Modan,37.07,49.38
    >>Start in: |cRXP_PICK_Loch Modan|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
    >>|cRXP_WARN_The quests for Uldaman, and those before them, open between level 30 and 40. This guide picks them all up before you go in, so at level 40 one trip does the most|r
    *Bring 5 Silver Bar for Lore for a Price
    +Start collecting the quests
step << Mage
    #completewith travel2
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .accept 1954 >>Accept The Infernal Orb (level 35) << Mage
    .target Tabetha
step << Mage
    .goto Desolace,80.47,77.84
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Nijel's Point, Desolace|r
    >>Kill |cRXP_ENEMY_Burning Blade Summoner|r. Loot |cRXP_LOOT_Infernal Orb|r (The Infernal Orb)
    .complete -1954,1
    .mob Burning Blade Summoner
    .isOnQuest 1954
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin -1954 >>Turn in The Infernal Orb << Mage
    .target Tabetha
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .accept 1955 >>Accept The Exorcism (level 35) << Mage
    .target Tabetha
    .isQuestTurnedIn 1954
step << Mage
    .goto Dustwallow Marsh,45.79,56.97
    >>Kill |cRXP_ENEMY_Demon of the Orb|r (elite, bring help) (The Exorcism)
    >>Kill the Demon of the Orb (The Exorcism)
    .complete -1955,1
    .complete -1955,2
    .mob Demon of the Orb
    .isOnQuest 1955
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin -1955 >>Turn in The Exorcism << Mage
    .target Tabetha
step << Mage
    #label travel2
    .goto Dustwallow Marsh,46.06,57.09
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .accept 1956 >>Accept Power in Uldaman (level 35) << Mage
    .target Tabetha
    .isQuestTurnedIn 1955
step
    #completewith travel3
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Loch Modan,37.07,49.38
    >>Next stop: |cRXP_PICK_Loch Modan|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
    >>Talk to |cRXP_FRIENDLY_Ghak Healtouch|r in Thelsamar
    .accept 2500 >>Accept Badlands Reagent Run (level 36)
    .target Ghak Healtouch
step
    .goto Loch Modan,65.93,65.62
    >>Talk to |cRXP_FRIENDLY_Prospector Ironband|r at Ironband's Excavation Site
    .accept 738 >>Accept Find Agmond
    .target Prospector Ironband
step
    .goto Badlands,53.03,33.94
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
    >>Click |cRXP_PICK_Crumpled Map|r
    .accept 720 >>Accept A Sign of Hope (level 35)
step
    .goto Badlands,53.42,43.39
    >>Talk to |cRXP_FRIENDLY_Prospector Ryedol|r
    .turnin -720 >>Turn in A Sign of Hope
    .target Prospector Ryedol
step
    .goto Badlands,53.42,43.39
    >>Talk to |cRXP_FRIENDLY_Prospector Ryedol|r
    .accept 721 >>Accept A Sign of Hope (level 35)
    .target Prospector Ryedol
    .isQuestTurnedIn 720
step
    .goto Badlands,37.90,10.59
    >>Talk to |cRXP_FRIENDLY_Hammertoe Grez|r
    .turnin -721 >>Turn in A Sign of Hope
    .target Hammertoe Grez
step
    .goto Badlands,37.90,10.59
    >>Talk to |cRXP_FRIENDLY_Hammertoe Grez|r
    .accept 722 >>Accept Amulet of Secrets (level 35)
    .target Hammertoe Grez
    .isQuestTurnedIn 721
step
    .goto Badlands,38.99,19.73
    >>Kill |cRXP_ENEMY_Magregan Deepshadow|r (elite, bring help). Loot |cRXP_LOOT_Hammertoe's Amulet|r (Amulet of Secrets)
    *Amulet of Secrets: outside the instance, before you go in
    .complete -722,1
    .mob Magregan Deepshadow
    .isOnQuest 722
step
    .goto Badlands,37.90,10.59
    >>Talk to |cRXP_FRIENDLY_Hammertoe Grez|r
    .turnin -722 >>Turn in Amulet of Secrets
    .target Hammertoe Grez
step
    .goto Badlands,37.90,10.59
    >>Talk to |cRXP_FRIENDLY_Hammertoe Grez|r
    .accept 723 >>Accept Prospect of Faith (level 35)
    .target Hammertoe Grez
    .isQuestTurnedIn 722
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
    .goto Badlands,53.42,43.39
    >>Talk to |cRXP_FRIENDLY_Prospector Ryedol|r
    .turnin -723 >>Turn in Prospect of Faith
    .target Prospector Ryedol
step
    .goto Badlands,53.42,43.39
    >>Talk to |cRXP_FRIENDLY_Prospector Ryedol|r
    .accept 724 >>Accept Prospect of Faith (level 35)
    .target Prospector Ryedol
    .isQuestTurnedIn 723
step
    .goto Badlands,56.66,60.97
    >>Kill |cRXP_ENEMY_Feral Crag Coyote|r. Loot |cRXP_LOOT_Crag Coyote Fang|r (Badlands Reagent Run)
    .complete -2500,2
    .mob Feral Crag Coyote
    .isOnQuest 2500
step
    .goto Badlands,50.89,62.40
    >>Click |cRXP_PICK_Battered Dwarven Skeleton|r
    .turnin -738 >>Turn in Find Agmond
step
    .goto Badlands,50.89,62.40
    >>Click |cRXP_PICK_Battered Dwarven Skeleton|r
    .accept 739 >>Accept Murdaloc
    .isQuestTurnedIn 738
step
    .goto Badlands,50.93,67.70
    >>Kill 12 |cRXP_ENEMY_Stonevault Bonesnapper|r (Murdaloc)
    .complete -739,2
    .mob Stonevault Bonesnapper
    .isOnQuest 739
step
    .goto Badlands,51.22,76.78
    >>Talk to |cRXP_FRIENDLY_Theldurin the Lost|r
    .accept 709 >>Accept Solution to Doom
    .target Theldurin the Lost
step
    .goto Badlands,49.63,66.31
    >>Kill |cRXP_ENEMY_Murdaloc|r (Murdaloc)
    .complete -739,1
    .mob Murdaloc
    .isOnQuest 739
step
    .goto Badlands,42.39,52.93
    >>Talk to |cRXP_FRIENDLY_Rigglefuzz|r
    .accept 2418 >>Accept Power Stones
    .target Rigglefuzz
step
    .goto Badlands,15.04,61.82
    >>Kill |cRXP_ENEMY_Giant Buzzard|r. Loot |cRXP_LOOT_Buzzard Gizzard|r (Badlands Reagent Run)
    .complete -2500,1
    .mob Giant Buzzard
    .isOnQuest 2500
step
    .goto Badlands,15.07,37.57
    >>Kill |cRXP_ENEMY_Lesser Rock Elemental|r or |cRXP_ENEMY_Rock Elemental|r. Loot |cRXP_LOOT_Rock Elemental Shard|r (Badlands Reagent Run)
    .complete -2500,3
    .mob Lesser Rock Elemental
    .mob Rock Elemental
    .isOnQuest 2500
step
    .goto Ironforge,74.19,9.39
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Krom Stoutarm|r
    .accept 1360 >>Accept Reclaimed Treasures (level 33)
    .target Krom Stoutarm
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r in the Hall of Explorers
    .turnin -724 >>Turn in Prospect of Faith
    .target Historian Karnik
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r in the Hall of Explorers
    .accept 725 >>Accept Passing Word of a Threat (level 35)
    .target Historian Karnik
    .isQuestTurnedIn 724
step
    .goto Ironforge,77.34,9.71
    >>Talk to |cRXP_FRIENDLY_Advisor Belgrum|r
    .turnin -725 >>Turn in Passing Word of a Threat
    .target Advisor Belgrum
step
    .goto Ironforge,77.34,9.71
    >>Talk to |cRXP_FRIENDLY_Advisor Belgrum|r
    .accept 726 >>Accept Passing Word of a Threat (level 35)
    .target Advisor Belgrum
    .isQuestTurnedIn 725
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r in the Hall of Explorers
    .turnin -726 >>Turn in Passing Word of a Threat
    .target Historian Karnik
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r in the Hall of Explorers
    .accept 762 >>Accept An Ambassador of Evil (level 35)
    .target Historian Karnik
    .isQuestTurnedIn 726
step
    .goto Ironforge,74.64,11.74
    >>Talk to |cRXP_FRIENDLY_Prospector Stormpike|r
    .accept 2398 >>Accept The Lost Dwarves (level 35)
    .target Prospector Stormpike
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin -2198 >>Turn in The Shattered Necklace
    .target Talvash del Kissel
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .accept 2199 >>Accept Lore for a Price (level 37)
    .target Talvash del Kissel
    .isQuestTurnedIn 2198
step
    .goto Ironforge,36.38,3.61
    >>Bring 5 |cRXP_LOOT_Silver Bar|r: from the auction house, a vendor or a profession (Lore for a Price)
    *The arrow points to your next stop
    .complete -2199,1
    .isOnQuest 2199
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin -2199 >>Turn in Lore for a Price
    .target Talvash del Kissel
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .accept 2200 >>Accept Back to Uldaman (level 37)
    .target Talvash del Kissel
    .isQuestTurnedIn 2199
step
    .goto Badlands,42.10,28.88
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
    >>In Angor Fortress: Kill |cRXP_ENEMY_Ambassador Infernus|r (elite, bring help). Loot |cRXP_LOOT_Ambassador Infernus' Bracer|r (An Ambassador of Evil)
    .complete -762,1
    .mob Ambassador Infernus
    .isOnQuest 762
step
    .goto Loch Modan,65.93,65.62
    >>Next stop: |cRXP_PICK_Loch Modan|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
    >>Talk to |cRXP_FRIENDLY_Prospector Ironband|r at Ironband's Excavation Site
    .turnin -739 >>Turn in Murdaloc
    .target Prospector Ironband
step
    .goto Loch Modan,65.93,65.62
    >>Talk to |cRXP_FRIENDLY_Prospector Ironband|r at Ironband's Excavation Site
    .accept 704 >>Accept Agmond's Fate
    .target Prospector Ironband
    .isQuestTurnedIn 739
step
    .goto Loch Modan,37.07,49.38
    >>Next stop: |cRXP_PICK_Loch Modan|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
    >>Talk to |cRXP_FRIENDLY_Ghak Healtouch|r in Thelsamar
    .turnin -2500 >>Turn in Badlands Reagent Run
    .target Ghak Healtouch
step
    .goto Loch Modan,37.07,49.38
    >>Talk to |cRXP_FRIENDLY_Ghak Healtouch|r in Thelsamar
    .accept 17 >>Accept Uldaman Reagent Run (level 38)
    .target Ghak Healtouch
    .isQuestTurnedIn 2500
step
    .goto Ironforge,77.34,9.71
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Advisor Belgrum|r
    .turnin -762 >>Turn in An Ambassador of Evil
    .target Advisor Belgrum
step
    .goto Ironforge,77.34,9.71
    >>Talk to |cRXP_FRIENDLY_Advisor Belgrum|r
    .accept 1139 >>Accept The Lost Tablets of Will (level 35)
    .target Advisor Belgrum
    .isQuestTurnedIn 762
step
    .goto Badlands,47.40,10.80
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
    >>|cRXP_WARN_You now have every quest for Uldaman that starts outside. If one isn't ticked, go back and get it|r
    .accept 2418,1 >>Power Stones
    .accept 704,1 >>Agmond's Fate
    .accept 709,1 >>Solution to Doom
    .accept 1360,1 >>Reclaimed Treasures
    .accept 1956,1 >>Power in Uldaman << Mage
    .accept 2398,1 >>The Lost Dwarves
    .accept 1139,1 >>The Lost Tablets of Will
    .accept 2200,1 >>Back to Uldaman
    .accept 17,1 >>Uldaman Reagent Run
    *Next, outside the instance: Power Stones, Solution to Doom, Uldaman Reagent Run, Agmond's Fate, Reclaimed Treasures
    +I have all the quests for Uldaman
step
    .goto Badlands,47.40,10.80
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help). Loot 8 |cRXP_LOOT_Dentrium Power Stone|r (Power Stones)
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help). Loot 8 |cRXP_LOOT_An'Alleum Power Stone|r (Power Stones)
    *Power Stones: outside the instance, before you go in. There is more of it inside
    .complete -2418,1
    .complete -2418,2
    .mob Shadowforge Digger
    .mob Shadowforge Surveyor
    .mob Shadowforge Ruffian
    .isOnQuest 2418
step
    .goto Badlands,39.34,18.82
    >>Open |cRXP_PICK_Ancient Chest|r. Loot |cRXP_LOOT_Tablet of Ryun'eh|r (Solution to Doom)
    >>Open |cRXP_PICK_Magenta Cap Clusters|r. Loot 12 |cRXP_LOOT_Magenta Fungus Cap|r (Uldaman Reagent Run)
    *Solution to Doom: outside the instance, before you go in
    *Uldaman Reagent Run: outside the instance, before you go in. There is more of it inside
    .complete -709,1
    .complete -17,1
    .isOnQuest 709,17
step
    .goto Badlands,35.52,16.36
    >>Open |cRXP_PICK_Carved Stone Urn|r. Loot 4 |cRXP_LOOT_Carved Stone Urn|r (Agmond's Fate)
    *Agmond's Fate: outside the instance, before you go in
    .complete -704,1
    .isOnQuest 704
step
    .goto Badlands,35.56,23.51
    >>Open |cRXP_PICK_Krom Stoutarm's Chest|r. Loot |cRXP_LOOT_Krom Stoutarm's Treasure|r (Reclaimed Treasures)
    *Reclaimed Treasures: outside the instance, before you go in
    .complete -1360,1
    .isOnQuest 1360
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Before you enter Uldaman: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 2418,1 >>Power Stones
    .accept 704,1 >>Agmond's Fate
    .accept 709,1 >>Solution to Doom
    .accept 1360,1 >>Reclaimed Treasures
    .accept 1956,1 >>Power in Uldaman << Mage
    .accept 2398,1 >>The Lost Dwarves
    .accept 1139,1 >>The Lost Tablets of Will
    .accept 2200,1 >>Back to Uldaman
    .accept 17,1 >>Uldaman Reagent Run
    *You get these inside: The Hidden Chamber, Find the Gems, Restoring the Necklace, The Platinum Discs
    +Ready to enter Uldaman
step
    #completewith inside1
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_On the way in Uldaman|r
    >>Open |cRXP_PICK_Baelog's Chest|r. Loot |cRXP_LOOT_Gni'kiv Medallion|r
    >>Kill |cRXP_ENEMY_Revelosh|r. Loot |cRXP_LOOT_The Shaft of Tsol|r
    >>Combine the two to the |cRXP_LOOT_Staff of Prehistoria|r and use it in the Map Chamber: it opens the door to |cRXP_ENEMY_Ironaya|r. One in the group is enough
    .itemcount 7733,<1
    .collect 7733,1
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Enter Uldaman with a group|r
    >>Talk to |cRXP_FRIENDLY_Baelog|r
    .turnin -2398 >>Turn in The Lost Dwarves
    .target Baelog
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Talk to |cRXP_FRIENDLY_Baelog|r
    .accept 2240 >>Accept The Hidden Chamber (level 35)
    .target Baelog
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Talk to |cRXP_FRIENDLY_Remains of a Paladin|r
    .turnin -2200 >>Turn in Back to Uldaman
    .target Remains of a Paladin
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Talk to |cRXP_FRIENDLY_Remains of a Paladin|r
    .accept 2201 >>Accept Find the Gems (level 37)
    .target Remains of a Paladin
    .isQuestTurnedIn 2200
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Open |cRXP_PICK_Conspicuous Urn|r. Loot |cRXP_LOOT_Shattered Necklace Topaz|r (Find the Gems)
    .complete -2201,3
    .isOnQuest 2201
step
    #label inside1
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Explore the Hidden Chamber (The Hidden Chamber)
    .complete -2240,1
    .isOnQuest 2240
step << Mage
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Kill |cRXP_ENEMY_Obsidian Sentinel|r. Loot |cRXP_LOOT_Obsidian Power Source|r (Power in Uldaman)
    .complete -1956,1
    .mob Obsidian Sentinel
    .isOnQuest 1956
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Open |cRXP_PICK_Tablet of Will|r. Loot |cRXP_LOOT_Tablet of Will|r (The Lost Tablets of Will)
    >>Open |cRXP_PICK_Shadowforge Cache|r. Loot |cRXP_LOOT_Shattered Necklace Ruby|r (Find the Gems)
    .complete -1139,1
    .complete -2201,1
    .isOnQuest 1139,2201
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Kill |cRXP_ENEMY_Grimlok|r. Loot |cRXP_LOOT_Shattered Necklace Sapphire|r (Find the Gems)
    .complete -2201,2
    .mob Grimlok
    .isOnQuest 2201
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Click |cRXP_PICK_Talvash's Scrying Bowl|r
    .turnin -2201 >>Turn in Find the Gems
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Click |cRXP_PICK_Talvash's Scrying Bowl|r
    .accept 2204 >>Accept Restoring the Necklace (level 37)
    .isQuestTurnedIn 2201
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Kill |cRXP_ENEMY_Archaedas|r. Loot |cRXP_LOOT_Shattered Necklace Power Source|r (Restoring the Necklace)
    .complete -2204,1
    .mob Archaedas
    .isOnQuest 2204
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Click |cRXP_PICK_The Discs of Norgannon|r
    .accept 2278 >>Accept The Platinum Discs (level 40)
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Go to |cRXP_PICK_Lore Keeper of Norgannon|r and do what the quest asks (The Platinum Discs)
    .complete -2278,1
    .target Lore Keeper of Norgannon
    .isOnQuest 2278
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Click |cRXP_PICK_The Discs of Norgannon|r
    .turnin -2278 >>Turn in The Platinum Discs
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Click |cRXP_PICK_The Discs of Norgannon|r
    .accept 2279 >>Accept The Platinum Discs (level 40)
    .isQuestTurnedIn 2278
step
    .goto Badlands,42.39,52.93
    >>Talk to |cRXP_FRIENDLY_Rigglefuzz|r
    .turnin -2418 >>Turn in Power Stones
    .target Rigglefuzz
step
    .goto Badlands,51.22,76.78
    >>Talk to |cRXP_FRIENDLY_Theldurin the Lost|r
    .turnin -709 >>Turn in Solution to Doom
    .target Theldurin the Lost
step
    .goto Loch Modan,65.93,65.62
    >>Next stop: |cRXP_PICK_Loch Modan|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
    >>Talk to |cRXP_FRIENDLY_Prospector Ironband|r at Ironband's Excavation Site
    .turnin -704 >>Turn in Agmond's Fate
    .target Prospector Ironband
step
    .goto Loch Modan,37.07,49.38
    >>Next stop: |cRXP_PICK_Loch Modan|r
    >>Nearest flight point: |cRXP_PICK_Thelsamar, Loch Modan|r
    >>Talk to |cRXP_FRIENDLY_Ghak Healtouch|r in Thelsamar
    .turnin -17 >>Turn in Uldaman Reagent Run
    .target Ghak Healtouch
step
    .goto Ironforge,77.34,9.71
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Advisor Belgrum|r
    .turnin -1139 >>Turn in The Lost Tablets of Will
    .target Advisor Belgrum
step
    .goto Ironforge,74.19,9.39
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Krom Stoutarm|r
    .turnin -1360 >>Turn in Reclaimed Treasures
    .target Krom Stoutarm
step
    .goto Ironforge,74.64,11.74
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Prospector Stormpike|r
    .turnin -2240 >>Turn in The Hidden Chamber
    .target Prospector Stormpike
step
    .goto Ironforge,69.93,18.55
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_High Explorer Magellas|r in the Hall of Explorers
    .turnin -2279 >>Turn in The Platinum Discs
    .target High Explorer Magellas
step
    .goto Ironforge,69.93,18.55
    >>Talk to |cRXP_FRIENDLY_High Explorer Magellas|r in the Hall of Explorers
    .accept 2439 >>Accept The Platinum Discs (level 40)
    .target High Explorer Magellas
    .isQuestTurnedIn 2279
step
    .goto Ironforge,36.38,3.61
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin -2204 >>Turn in Restoring the Necklace
    .target Talvash del Kissel
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .accept 2361 >>Accept Restoring the Necklace (level 37)
    .target Talvash del Kissel
    .isQuestTurnedIn 2204
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin -2361 >>Turn in Restoring the Necklace
    .target Talvash del Kissel
step
    #label travel3
    .goto Ironforge,33.88,59.15
    >>Talk to |cRXP_FRIENDLY_Dinita Stonemantle|r
    .turnin -2439 >>Turn in The Platinum Discs
    .target Dinita Stonemantle
step << Mage
    #completewith travel4
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    #label travel4
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin -1956 >>Turn in Power in Uldaman << Mage
    .target Tabetha
]])

-- Source: guides/alliance/dungeons/32_The_Drowned_City_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 31-40
<< Alliance
#name 32 The Drowned City quests (A)
#displayname The Drowned City (from level 32)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Start in: |cRXP_PICK_Stranglethorn Vale|r
    >>Nearest flight point: |cRXP_PICK_Booty Bay, Stranglethorn Vale|r
    >>|cRXP_WARN_The quests for The Drowned City, and those before them, open between level 32 and 34. This guide picks them all up before you go in, so at level 34 one trip does the most|r
    *Bring 7 Jungle Remedy for Bad Medicine
    +Start collecting the quests
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r in Booty Bay, upstairs in the inn
    .accept 95789 >>Accept Shady Saltseers (level 34)
    .accept 95791 >>Accept The Saltseer Captain (level 34)
    .target Krazek
step
    .goto Stranglethorn Vale,38.02,3.33
    >>Talk to |cRXP_FRIENDLY_Sergeant Yohwa|r at the Rebel Camp
    .accept 203 >>Accept The Second Rebellion
    .accept 204 >>Accept Bad Medicine
    .target Sergeant Yohwa
step
    .goto Stranglethorn Vale,44.10,9.54
    >>Bring 7 |cRXP_LOOT_Jungle Remedy|r: from the auction house, a vendor or a profession (Bad Medicine)
    *The arrow points to your next stop
    .complete -204,1
    .isOnQuest 204
step
    .goto Stranglethorn Vale,44.10,9.54
    >>Open |cRXP_PICK_Kurzen Supplies|r. Loot |cRXP_LOOT_Venom Fern Extract|r (Bad Medicine)
    >>Kill 15 |cRXP_ENEMY_Kurzen Jungle Fighter|r (The Second Rebellion)
    .complete -204,2
    .complete -203,1
    .mob Kurzen Jungle Fighter
    .isOnQuest 204,203
step
    .goto Stranglethorn Vale,38.02,3.33
    >>Talk to |cRXP_FRIENDLY_Sergeant Yohwa|r at the Rebel Camp
    .turnin -203 >>Turn in The Second Rebellion
    .turnin -204 >>Turn in Bad Medicine
    .target Sergeant Yohwa
step
    .goto Stranglethorn Vale,37.83,3.56
    >>Talk to |cRXP_FRIENDLY_Brother Nimetz|r at the Rebel Camp
    .accept 207 >>Accept Kurzen's Mystery
    .target Brother Nimetz
    .isQuestTurnedIn 204
    .isQuestTurnedIn 203
step
    .goto Stranglethorn Vale,29.48,19.14
    >>Open |cRXP_PICK_Moon Over the Vale|r. Loot |cRXP_LOOT_The First Troll Legend|r (Kurzen's Mystery)
    .complete -207,1
    .isOnQuest 207
step
    .goto Stranglethorn Vale,24.82,23.03
    >>Open |cRXP_PICK_Gri'lek the Wanderer|r. Loot |cRXP_LOOT_The Second Troll Legend|r (Kurzen's Mystery)
    .complete -207,2
    .isOnQuest 207
step
    .goto Stranglethorn Vale,22.95,12.02
    >>Open |cRXP_PICK_Fall of Gurubashi|r. Loot |cRXP_LOOT_The Third Troll Legend|r (Kurzen's Mystery)
    .complete -207,3
    .isOnQuest 207
step
    .goto Stranglethorn Vale,24.70,8.93
    >>Open |cRXP_PICK_The Emperor's Tomb|r. Loot |cRXP_LOOT_The Fourth Troll Legend|r (Kurzen's Mystery)
    .complete -207,4
    .isOnQuest 207
step
    .goto Stranglethorn Vale,37.83,3.56
    >>Talk to |cRXP_FRIENDLY_Brother Nimetz|r at the Rebel Camp
    .turnin -207 >>Turn in Kurzen's Mystery
    .target Brother Nimetz
step
    .goto Stranglethorn Vale,37.83,3.56
    >>Talk to |cRXP_FRIENDLY_Brother Nimetz|r at the Rebel Camp
    .accept 205 >>Accept Troll Witchery
    .target Brother Nimetz
    .isQuestTurnedIn 207
step
    .goto Stranglethorn Vale,46.48,39.09
    >>Kill |cRXP_ENEMY_Skullsplitter Mystic|r. Loot 4 |cRXP_LOOT_Skullsplitter Fetish|r (Troll Witchery)
    .complete -205,1
    .mob Skullsplitter Mystic
    .isOnQuest 205
step
    .goto Stranglethorn Vale,37.83,3.56
    >>Talk to |cRXP_FRIENDLY_Brother Nimetz|r at the Rebel Camp
    .turnin -205 >>Turn in Troll Witchery
    .target Brother Nimetz
step
    .goto Stranglethorn Vale,37.83,3.56
    >>Talk to |cRXP_FRIENDLY_Brother Nimetz|r at the Rebel Camp
    .accept 95786 >>Accept An Acquaintance in Southshore
    .target Brother Nimetz
    .isQuestTurnedIn 205
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r in Southshore
    .turnin -95786 >>Turn in An Acquaintance in Southshore
    .target Loremaster Dibbs
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r in Southshore
    .accept 95787 >>Accept Take Two With Water
    .accept 95788 >>Accept Magics of the Drowned City
    .target Loremaster Dibbs
    .isQuestTurnedIn 95786
step
    .goto Alterac Mountains,15.37,74.09
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Archmage Timear|r in the City of Dalaran
    .accept 97130 >>Accept Ancient Gurubashi Secrets (level 34)
    .target Archmage Timear
step
    .goto Stranglethorn Vale,21.24,27.81
    >>Next stop: |cRXP_PICK_Stranglethorn Vale|r
    >>Nearest flight point: |cRXP_PICK_Booty Bay, Stranglethorn Vale|r
    >>|cRXP_WARN_Before you enter The Drowned City: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 95787,1 >>Take Two With Water
    .accept 95788,1 >>Magics of the Drowned City
    .accept 95789,1 >>Shady Saltseers
    .accept 95791,1 >>The Saltseer Captain
    .accept 97130,1 >>Ancient Gurubashi Secrets
    +Ready to enter The Drowned City
step
    #completewith inside1
    .goto Stranglethorn Vale,21.24,27.81
    >>|cRXP_WARN_Along the way in The Drowned City|r
    >>Open |cRXP_PICK_The First Tablet of I'lalai|r. Loot |cRXP_LOOT_The First Tablet of I'lalai|r (Take Two With Water)
    >>Open |cRXP_PICK_The Second Tablet of I'lalai|r. Loot |cRXP_LOOT_The Second Tablet of I'lalai|r (Take Two With Water)
    >>Open |cRXP_PICK_The Third Tablet of I'lalai|r. Loot |cRXP_LOOT_The Third Tablet of I'lalai|r (Take Two With Water)
    >>Open |cRXP_PICK_The Fourth Tablet of I'lalai|r. Loot |cRXP_LOOT_The Fourth Tablet of I'lalai|r (Take Two With Water)
    >>Kill |cRXP_ENEMY_Risen Sentry|r, |cRXP_ENEMY_Profane Necromancer|r or |cRXP_ENEMY_Undying Offering|r. Loot 5 |cRXP_LOOT_I'lalai Fetish|r (Magics of the Drowned City)
    >>Kill |cRXP_ENEMY_Saltseer Manhunter|r, |cRXP_ENEMY_Saltseer Murderer|r or |cRXP_ENEMY_Saltseer Cultist|r. Loot 10 |cRXP_LOOT_Voodoo-Infused Artifact|r (Shady Saltseers)
    >>Kill 3 |cRXP_ENEMY_Saltseer Coroner|r (The Saltseer Captain)
    .complete -95787,1
    .complete -95787,2
    .complete -95787,3
    .complete -95787,4
    .complete -95788,1
    .complete -95789,1
    .complete -95791,2
    .mob Risen Sentry
    .mob Profane Necromancer
    .mob Undying Offering
    .mob Saltseer Manhunter
    .mob Saltseer Murderer
    .mob Saltseer Cultist
    .mob Saltseer Coroner
    .isOnQuest 95787,95788,95789,95791
step
    .goto Stranglethorn Vale,21.24,27.81
    >>|cRXP_WARN_Enter The Drowned City with a group|r
    >>Kill |cRXP_ENEMY_Captain Dreadrise|r (The Saltseer Captain)
    .complete -95791,1
    .mob Captain Dreadrise
    .isOnQuest 95791
step
    #label inside1
    .goto Stranglethorn Vale,21.24,27.81
    >>|cRXP_WARN_Still inside The Drowned City|r
    >>Kill |cRXP_ENEMY_Deathless Marrow|r. Loot |cRXP_LOOT_Ancient Gurubashi Idol|r (Ancient Gurubashi Secrets)
    .complete -97130,1
    .mob Deathless Marrow
    .isOnQuest 97130
step
    .goto Stranglethorn Vale,21.24,27.81
    >>|cRXP_WARN_Before you leave The Drowned City: get what is still missing|r
    >>Open |cRXP_PICK_The First Tablet of I'lalai|r. Loot |cRXP_LOOT_The First Tablet of I'lalai|r (Take Two With Water)
    >>Open |cRXP_PICK_The Second Tablet of I'lalai|r. Loot |cRXP_LOOT_The Second Tablet of I'lalai|r (Take Two With Water)
    >>Open |cRXP_PICK_The Third Tablet of I'lalai|r. Loot |cRXP_LOOT_The Third Tablet of I'lalai|r (Take Two With Water)
    >>Open |cRXP_PICK_The Fourth Tablet of I'lalai|r. Loot |cRXP_LOOT_The Fourth Tablet of I'lalai|r (Take Two With Water)
    >>Kill |cRXP_ENEMY_Risen Sentry|r, |cRXP_ENEMY_Profane Necromancer|r or |cRXP_ENEMY_Undying Offering|r. Loot 5 |cRXP_LOOT_I'lalai Fetish|r (Magics of the Drowned City)
    >>Kill |cRXP_ENEMY_Saltseer Manhunter|r, |cRXP_ENEMY_Saltseer Murderer|r or |cRXP_ENEMY_Saltseer Cultist|r. Loot 10 |cRXP_LOOT_Voodoo-Infused Artifact|r (Shady Saltseers)
    >>Kill 3 |cRXP_ENEMY_Saltseer Coroner|r (The Saltseer Captain)
    .complete -95787,1
    .complete -95787,2
    .complete -95787,3
    .complete -95787,4
    .complete -95788,1
    .complete -95789,1
    .complete -95791,2
    .mob Risen Sentry
    .mob Profane Necromancer
    .mob Undying Offering
    .mob Saltseer Manhunter
    .mob Saltseer Murderer
    .mob Saltseer Cultist
    .mob Saltseer Coroner
    .isOnQuest 95787,95788,95789,95791
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r in Booty Bay, upstairs in the inn
    .turnin -95789 >>Turn in Shady Saltseers
    .turnin -95791 >>Turn in The Saltseer Captain
    .target Krazek
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r in Southshore
    .turnin -95787 >>Turn in Take Two With Water
    .turnin -95788 >>Turn in Magics of the Drowned City
    .target Loremaster Dibbs
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r in Southshore
    .accept 95798 >>Accept The Web of Magic
    .target Loremaster Dibbs
    .isQuestTurnedIn 95788
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r in Southshore
    .accept 95799 >>Accept Findings for the Explorer's League
    .target Loremaster Dibbs
    .isQuestTurnedIn 95787
step
    .goto Alterac Mountains,15.37,74.09
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Archmage Timear|r in the City of Dalaran
    .turnin -97130 >>Turn in Ancient Gurubashi Secrets
    .target Archmage Timear
step
    .goto Alterac Mountains,12.01,70.45
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Abra Cadabra|r in the City of Dalaran
    .turnin -95798 >>Turn in The Web of Magic
    .target Abra Cadabra
step
    #label travel1
    .goto Ironforge,77.54,11.82
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r in the Hall of Explorers
    .turnin -95799 >>Turn in Findings for the Explorer's League
    .target Historian Karnik
]])

-- Source: guides/alliance/dungeons/37_Kroldok_Stronghold_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 31-40
<< Alliance
#name 37 Krol'dok Stronghold quests (A)
#displayname Krol'dok Stronghold (from level 37)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Alterac Mountains,17.80,65.95
    >>Start in: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>|cRXP_WARN_The quests for Krol'dok Stronghold, and those before them, open between level 37 and 40. This guide picks them all up before you go in, so at level 40 one trip does the most|r
    *Bring 4 Thick Leather for Key Ingredients
    *Bring 12 Iron Bar for Key Ingredients
    +Start collecting the quests
step
    .goto Alterac Mountains,17.80,65.95
    >>Talk to |cRXP_FRIENDLY_Ranath Nightstride|r in the City of Dalaran
    .accept 96771 >>Accept Vengeance of the Highborne
    .target Ranath Nightstride
step
    .goto 2548,66.75,81.10
    >>Next stop: |cRXP_PICK_Riverglades|r
    >>Nearest flight point: |cRXP_PICK_Farhold Keep, Riverglades|r
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r in Farholde Keep
    .accept 94879 >>Accept Scraps of Knowledge
    .accept 94881 >>Accept Curious Trinkets
    .target Ashe Amberhall
step
    .goto 2548,46.27,48.49
    >>In Sunnyglade: Kill |cRXP_ENEMY_Twilight Neophyte|r or |cRXP_ENEMY_Twilight Shadowmancer|r. Loot 25 |cRXP_LOOT_Twilight Charm|r (Curious Trinkets)
    >>In Sunnyglade: Open |cRXP_PICK_Twilight Page|r. Loot 5 |cRXP_LOOT_Twilight Page|r (Scraps of Knowledge)
    .complete -94881,1
    .complete -94879,1
    .mob Twilight Neophyte
    .mob Twilight Shadowmancer
    .isOnQuest 94881,94879
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r in Farholde Keep
    .turnin -94879 >>Turn in Scraps of Knowledge
    .turnin -94881 >>Turn in Curious Trinkets
    .target Ashe Amberhall
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r in Farholde Keep
    .accept 94907 >>Accept A Small Favor
    .target Ashe Amberhall
    .isQuestTurnedIn 94881
step
    .goto 2548,66.67,81.01
    >>Talk to |cRXP_FRIENDLY_Demar Brant|r in Farholde Keep
    .accept 94886 >>Accept The Western Front (level 38)
    .target Demar Brant
    .isQuestTurnedIn 94879
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .turnin -94886 >>Turn in The Western Front
    .target Sergeant Riftan
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .accept 94888 >>Accept No Soldier Left Behind (level 38)
    .accept 94889 >>Accept Carving a Path (level 38)
    .target Sergeant Riftan
    .isQuestTurnedIn 94886
step
    .goto 2548,29.53,43.40
    >>In the Twilight's Shroud: Kill 8 |cRXP_ENEMY_Twilight Fanatic|r (Carving a Path)
    >>In the Twilight's Shroud: Go to |cRXP_PICK_Farholde Scout|r and do what the quest asks, 5 times (No Soldier Left Behind)
    >>In the Twilight's Shroud: Kill 8 |cRXP_ENEMY_Twilight Champion|r (Carving a Path)
    >>In the Twilight's Shroud: Kill 8 |cRXP_ENEMY_Twilight Corrupter|r (Carving a Path)
    .complete -94889,1
    .complete -94888,1
    .complete -94889,3
    .complete -94889,2
    .mob Twilight Fanatic
    .mob Twilight Champion
    .mob Twilight Corrupter
    .target Farholde Scout
    .isOnQuest 94889,94888
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .turnin -94888 >>Turn in No Soldier Left Behind
    .turnin -94889 >>Turn in Carving a Path
    .target Sergeant Riftan
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .accept 94890 >>Accept Bring Me His Head (level 38)
    .target Sergeant Riftan
    .isQuestTurnedIn 94888
    .isQuestTurnedIn 94889
step
    .goto 2548,26.61,47.77
    >>Go to |cRXP_PICK_Twilight Thrall|r and do what the quest asks (A Small Favor)
    .complete -94907,1
    .use 268646
    .target Twilight Thrall
    .isOnQuest 94907
step
    .goto 2548,25.95,44.24
    >>In the Twilight's Shroud: Kill |cRXP_ENEMY_Overlord Kilgar|r (elite, bring help). Loot |cRXP_LOOT_Kilgar's Head|r (Bring Me His Head)
    .complete -94890,1
    .mob Overlord Kilgar
    .isOnQuest 94890
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .turnin -94890 >>Turn in Bring Me His Head
    .target Sergeant Riftan
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .accept 94983 >>Accept Twilight Mementos (level 38)
    .target Sergeant Riftan
    .isQuestTurnedIn 94890
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r in Farholde Keep
    .turnin -94907 >>Turn in A Small Favor
    .target Ashe Amberhall
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r in Farholde Keep
    .accept 94984 >>Accept Tome of Twilight (level 39)
    .target Ashe Amberhall
    .isQuestTurnedIn 94907
step
    .goto 2548,66.67,81.01
    >>Talk to |cRXP_FRIENDLY_Demar Brant|r in Farholde Keep
    .accept 94982 >>Accept Eye of Mugg (level 40)
    .target Demar Brant
    .isQuestTurnedIn 94890
step
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_Before you enter Krol'dok Stronghold: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 96771,1 >>Vengeance of the Highborne
    .accept 94983,1 >>Twilight Mementos
    .accept 94984,1 >>Tome of Twilight
    .accept 94982,1 >>Eye of Mugg
    *You get these inside: Krol'dok Moulding
    +Ready to enter Krol'dok Stronghold
step
    #completewith inside1
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_Along the way in Krol'dok Stronghold|r
    >>Kill |cRXP_ENEMY_Twilight Grunt|r, |cRXP_ENEMY_Twilight Warlock|r or |cRXP_ENEMY_Twilight Outrider|r. Loot 8 |cRXP_LOOT_Twilight Bangle|r (Twilight Mementos)
    >>Kill |cRXP_ENEMY_Zalfan Moonshadow|r (Vengeance of the Highborne)
    .complete -94983,1
    .complete -96771,1
    .mob Twilight Grunt
    .mob Twilight Warlock
    .mob Twilight Outrider
    .mob Zalfan Moonshadow
    .isOnQuest 94983,96771
step
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_Enter Krol'dok Stronghold with a group|r
    >>Kill |cRXP_ENEMY_Nar'gurk|r. Loot |cRXP_LOOT_Tome of Twilight|r (Tome of Twilight)
    .complete -94984,1
    .mob Nar'gurk
    .isOnQuest 94984
step
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_Still inside Krol'dok Stronghold|r
    >>Kill |cRXP_ENEMY_Overlord Mugg|r. Loot |cRXP_LOOT_Eye of Mugg|r (Eye of Mugg)
    .complete -94982,1
    .mob Overlord Mugg
    .isOnQuest 94982
step
    #label inside1
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_Still inside Krol'dok Stronghold|r
    >>Kill |cRXP_ENEMY_Tunk|r (elite, bring help) until you get |cRXP_LOOT_Krol'dok Moulding|r, then use it to start the quest
    .mob Tunk
    .collect 267138,1,94980
    .use 267138
    .accept 94980 >>Accept Krol'dok Moulding (level 38)
step
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_Before you leave Krol'dok Stronghold: get what is still missing|r
    >>Kill |cRXP_ENEMY_Twilight Grunt|r, |cRXP_ENEMY_Twilight Warlock|r or |cRXP_ENEMY_Twilight Outrider|r. Loot 8 |cRXP_LOOT_Twilight Bangle|r (Twilight Mementos)
    >>Kill |cRXP_ENEMY_Zalfan Moonshadow|r (Vengeance of the Highborne)
    .complete -94983,1
    .complete -96771,1
    .mob Twilight Grunt
    .mob Twilight Warlock
    .mob Twilight Outrider
    .mob Zalfan Moonshadow
    .isOnQuest 94983,96771
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .turnin -94983 >>Turn in Twilight Mementos
    .target Sergeant Riftan
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .accept 94997 >>Accept Lingering Essence (level 38)
    .target Sergeant Riftan
    .isQuestTurnedIn 94983
step
    .goto 2548,64.46,82.03
    >>Talk to |cRXP_FRIENDLY_Alphonse Dumas|r in Farholde Keep
    .turnin -94980 >>Turn in Krol'dok Moulding
    .target Alphonse Dumas
step
    .goto 2548,64.46,82.03
    >>Talk to |cRXP_FRIENDLY_Alphonse Dumas|r in Farholde Keep
    .accept 94981 >>Accept Key Ingredients (level 38)
    .target Alphonse Dumas
    .isQuestTurnedIn 94980
step
    .goto 2548,64.46,82.03
    >>Bring 12 |cRXP_LOOT_Iron Bar|r: from the auction house, a vendor or a profession (Key Ingredients)
    >>Bring 4 |cRXP_LOOT_Thick Leather|r: from the auction house, a vendor or a profession (Key Ingredients)
    *The arrow points to your next stop
    .complete -94981,2
    .complete -94981,1
    .isOnQuest 94981
step
    .goto 2548,64.46,82.03
    >>Talk to |cRXP_FRIENDLY_Alphonse Dumas|r in Farholde Keep
    .turnin -94981 >>Turn in Key Ingredients
    .target Alphonse Dumas
step
    .goto 2548,66.67,81.01
    >>Talk to |cRXP_FRIENDLY_Demar Brant|r in Farholde Keep
    .turnin -94982 >>Turn in Eye of Mugg
    .target Demar Brant
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r in Farholde Keep
    .turnin -94984 >>Turn in Tome of Twilight
    .turnin -94997 >>Turn in Lingering Essence
    .target Ashe Amberhall
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r in Farholde Keep
    .accept 94998 >>Accept Curios of Curiosity (level 38)
    .target Ashe Amberhall
    .isQuestTurnedIn 94997
step
    .goto 2548,66.21,83.36
    >>Talk to |cRXP_FRIENDLY_Melanie Sable|r
    .turnin -94998 >>Turn in Curios of Curiosity
    .target Melanie Sable
step
    #label travel1
    .goto Alterac Mountains,17.80,65.95
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Ranath Nightstride|r in the City of Dalaran
    .turnin -96771 >>Turn in Vengeance of the Highborne
    .target Ranath Nightstride
]])

-- Source: guides/alliance/dungeons/39_Maraudon_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 31-40
<< Alliance
#name 39 Maraudon quests (A)
#displayname Maraudon (from level 39)

step
    #completewith travel1
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto 2652,43.68,34.74
    >>Start in: |cRXP_PICK_Shen'dralas|r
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
    .isOnQuest 92914
step
    .goto 2652,73.62,23.07
    >>Go to |cRXP_PICK_Shen'dralar Pylon|r and do what the quest asks (Strange Pylons)
    +Strange Pylons: part 2 done
    .isOnQuest 92914
step
    .goto 2652,47.38,77.31
    >>Temple pylon found (Strange Pylons)
    .complete -92914,1
    .complete -92914,2
    .complete -92914,3
    .isOnQuest 92914
step
    .goto 2652,35.17,46.61
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r
    .turnin -92914 >>Turn in Strange Pylons
    .target Mordent Evenshade
step
    .goto 2652,35.17,46.61
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r
    .accept 96010 >>Accept Fragments of the Pylons
    .target Mordent Evenshade
    .isQuestTurnedIn 92914
step << Paladin
    .goto Felwood,44.66,51.95
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Talonbranch Glade, Felwood|r
    >>Talk to |cRXP_FRIENDLY_Gregory|r
    .accept 81790 >>Accept Materials of Significance (level 45) << Paladin
    .target Gregory
step
    .goto Desolace,68.50,8.88
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Nijel's Point, Desolace|r
    >>Talk to |cRXP_FRIENDLY_Talendria|r at Nijel's Point
    .accept 7041 >>Accept Vyletongue Corruption (level 41)
    .target Talendria
step
    .goto Desolace,63.83,10.67
    >>Talk to |cRXP_FRIENDLY_Keeper Marandis|r at Nijel's Point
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
    .goto Desolace,36.38,85.69
    >>At the Magram and Gelkis villages: Open |cRXP_PICK_Pylon Shard|r. Loot |cRXP_LOOT_Pylon Shard|r (Fragments of the Pylons)
    .complete -96010,2
    .isOnQuest 96010
step
    .goto Desolace,50.42,86.65
    >>Talk to |cRXP_FRIENDLY_Centaur Pariah|r
    .accept 7067 >>Accept The Pariah's Instructions
    .target Centaur Pariah
step
    .goto Desolace,68.07,79.04
    >>At the Magram and Gelkis villages: Open |cRXP_PICK_Pylon Shard|r. Loot |cRXP_LOOT_Pylon Fragment|r (Fragments of the Pylons)
    .complete -96010,1
    .isOnQuest 96010
step
    .goto Dustwallow Marsh,66.42,49.26
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Archmage Tervosh|r in Theramore, at the top of the tower
    .accept 7070 >>Accept Shadowshard Fragments
    .target Archmage Tervosh
step
    .goto 2652,35.17,46.61
    >>Next stop: |cRXP_PICK_Shen'dralas|r
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r
    .turnin -96010 >>Turn in Fragments of the Pylons
    .target Mordent Evenshade
step
    .goto 2652,35.17,46.61
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r
    .accept 96018 >>Accept Powering the Pylons
    .target Mordent Evenshade
    .isQuestTurnedIn 96010
step
    .goto 2652,43.68,34.74
    >>Go to |cRXP_PICK_Shen'dralar Pylon|r and do what the quest asks (Powering the Pylons)
    +Powering the Pylons: part 2 done
    .use 271882
    .isOnQuest 96018
step
    .goto 2652,73.62,23.07
    >>Go to |cRXP_PICK_Shen'dralar Pylon|r and do what the quest asks (Powering the Pylons)
    +Powering the Pylons: part 3 done
    .use 271882
    .isOnQuest 96018
step
    .goto 2652,46.03,78.06
    >>In the temple in Shen'dralas: Open |cRXP_PICK_Mana Sieve|r. Loot |cRXP_LOOT_Mana Sieve|r (Powering the Pylons)
    .complete -96018,1
    .complete -96018,2
    .complete -96018,3
    .isOnQuest 96018
step
    .goto 2652,35.17,46.61
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r
    .turnin -96018 >>Turn in Powering the Pylons
    .target Mordent Evenshade
step
    .goto 2652,35.17,46.61
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r
    .accept 93016 >>Accept A Brief History Lesson
    .target Mordent Evenshade
    .isQuestTurnedIn 96018
step
    .goto 2652,35.17,46.61
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r again (A Brief History Lesson)
    .complete -93016,1
    .target Mordent Evenshade
    .isOnQuest 93016
step
    .goto 2652,35.17,46.61
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r
    .turnin -93016 >>Turn in A Brief History Lesson
    .target Mordent Evenshade
step
    .goto 2652,35.17,46.61
    >>Talk to |cRXP_FRIENDLY_Mordent Evenshade|r
    .accept 93394 >>Accept Meeting the Magister
    .target Mordent Evenshade
    .isQuestTurnedIn 93016
step
    .goto 2652,47.37,76.46
    >>Talk to |cRXP_FRIENDLY_Magister Kirandis|r in the temple
    .turnin -93394 >>Turn in Meeting the Magister
    .target Magister Kirandis
step
    .goto 2652,53.32,76.02
    >>Talk to |cRXP_FRIENDLY_Mithera|r at the temple
    .accept 93341 >>Accept Forlorn Gardens
    .target Mithera
    .isQuestTurnedIn 93394
step
    .goto 2652,70.30,79.71
    >>Pedestal examined (Forlorn Gardens)
    .complete -93341,1
    .isOnQuest 93341
step
    .goto 2652,53.32,76.02
    >>Talk to |cRXP_FRIENDLY_Mithera|r at the temple
    .turnin -93341 >>Turn in Forlorn Gardens
    .target Mithera
step
    .goto 2652,53.32,76.02
    >>Talk to |cRXP_FRIENDLY_Mithera|r at the temple
    .accept 93594 >>Accept Word of the Woods
    .target Mithera
    .isQuestTurnedIn 93341
step
    .goto 2652,69.66,71.78
    >>Talk to |cRXP_FRIENDLY_Woodwyrd|r in the Forlorn Gardens
    .turnin -93594 >>Turn in Word of the Woods
    .target Woodwyrd
step
    .goto 2652,69.66,71.78
    >>Talk to |cRXP_FRIENDLY_Woodwyrd|r in the Forlorn Gardens
    .accept 93404 >>Accept Rot and Regret
    .target Woodwyrd
    .isQuestTurnedIn 93594
step
    .goto 2652,69.66,71.78
    >>Next stop: |cRXP_PICK_Shen'dralas|r
    >>|cRXP_WARN_You now have every quest for Maraudon that starts outside. If one isn't ticked, go back and get it|r
    .accept 93404,1 >>Rot and Regret
    .accept 7070,1 >>Shadowshard Fragments
    .accept 7067,1 >>The Pariah's Instructions
    .accept 7028,1 >>Twisted Evils
    .accept 7041,1 >>Vyletongue Corruption
    .accept 7044,1 >>Legends of Maraudon
    .accept 7065,1 >>Corruption of Earth and Seed
    .accept 81790,1 >>Materials of Significance << Paladin
    *Next, outside the instance: Rot and Regret, Vyletongue Corruption, Shadowshard Fragments
    *Next, outside the instance: Materials of Significance << Paladin
    +I have all the quests for Maraudon
step
    .goto 2652,69.66,71.78
    >>Talk to |cRXP_FRIENDLY_Woodwyrd|r again (Rot and Regret)
    +Rot and Regret: part 2 done
    .target Woodwyrd
    .isOnQuest 93404
step << Paladin
    .goto Felwood,43.69,39.06
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Talonbranch Glade, Felwood|r
    >>Get |cRXP_LOOT_Symbol of Faith|r. Check the quest log for where (Materials of Significance)
    *The arrow points to your next stop
    .complete -81790,4
    .isOnQuest 81790
step << Paladin
    .goto Felwood,43.69,39.06
    >>Kill |cRXP_ENEMY_Infernal Sentry|r or |cRXP_ENEMY_Infernal Bodyguard|r (elite, bring help). Loot |cRXP_LOOT_Fiery Infernal Core|r (Materials of Significance)
    .complete -81790,1
    .mob Infernal Sentry
    .mob Infernal Bodyguard
    .isOnQuest 81790
step
    .goto Desolace,33.22,65.67
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Nijel's Point, Desolace|r
    >>Open |cRXP_PICK_Maraudon Orange Crystal Pool|r. Loot |cRXP_LOOT_Filled Cerulean Vial|r. You need |cRXP_LOOT_Coated Cerulean Vial|r for this, which the quest gives you (Vyletongue Corruption)
    +Vyletongue Corruption: part 2 done
    *Vyletongue Corruption: outside the instance, before you go in
    .use 17693
    .isOnQuest 7041
step
    .goto Desolace,28.13,55.59
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Nijel's Point, Desolace|r
    >>Kill |cRXP_ENEMY_Shadowshard Smasher|r or |cRXP_ENEMY_Shadowshard Rumbler|r (elite, bring help). Loot 10 |cRXP_LOOT_Shadowshard Fragment|r (Shadowshard Fragments)
    *Shadowshard Fragments: outside the instance, before you go in
    .complete -7070,1
    .mob Shadowshard Smasher
    .mob Shadowshard Rumbler
    .isOnQuest 7070
step
    .goto Desolace,28.15,62.39
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Nijel's Point, Desolace|r
    >>Kill |cRXP_ENEMY_The Nameless Prophet|r in the cave before the portals of Maraudon. Loot the |cRXP_LOOT_Amulet of Spirits|r (The Pariah's Instructions)
    .itemcount 17758,<1
    .collect 17757,1
    .mob The Nameless Prophet
    .isOnQuest 7067
step
    .goto Desolace,29.66,60.48
    >>Use the |cRXP_LOOT_Amulet of Spirits|r on |cRXP_ENEMY_Spirit of Kolk|r, then kill |cRXP_ENEMY_Kolk|r. Loot the |cRXP_LOOT_Gem of the First Khan|r (The Pariah's Instructions)
    .itemcount 17758,<1
    .collect 17761,1
    .use 17757
    .mob Spirit of Kolk
    .mob Kolk
    .isOnQuest 7067
step
    .goto Desolace,29.43,56.93
    >>Use the |cRXP_LOOT_Amulet of Spirits|r on |cRXP_ENEMY_Spirit of Gelk|r, then kill |cRXP_ENEMY_Gelk|r. Loot the |cRXP_LOOT_Gem of the Second Khan|r (The Pariah's Instructions)
    .itemcount 17758,<1
    .collect 17762,1
    .use 17757
    .mob Spirit of Gelk
    .mob Gelk
    .isOnQuest 7067
step
    .goto Desolace,35.79,60.43
    >>Use the |cRXP_LOOT_Amulet of Spirits|r on |cRXP_ENEMY_Spirit of Magra|r, then kill |cRXP_ENEMY_Magra|r. Loot the |cRXP_LOOT_Gem of the Third Khan|r (The Pariah's Instructions)
    .itemcount 17758,<1
    .collect 17763,1
    .use 17757
    .mob Spirit of Magra
    .mob Magra
    .isOnQuest 7067
step
    .goto Desolace,29.10,62.50
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Nijel's Point, Desolace|r
    >>|cRXP_WARN_Before you enter Maraudon: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 93404,1 >>Rot and Regret
    .accept 7070,1 >>Shadowshard Fragments
    .accept 7067,1 >>The Pariah's Instructions
    .accept 7028,1 >>Twisted Evils
    .accept 7041,1 >>Vyletongue Corruption
    .accept 7044,1 >>Legends of Maraudon
    .accept 7065,1 >>Corruption of Earth and Seed
    .accept 81790,1 >>Materials of Significance << Paladin
    *You get these inside: The Scepter of Celebras, Seed of Life
    +Ready to enter Maraudon
step
    #completewith inside1
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Along the way in Maraudon|r
    >>Go to |cRXP_PICK_Noxxious Scion|r and do what the quest asks, 8 times (Vyletongue Corruption)
    >>Kill |cRXP_ENEMY_Cursed Centaur|r, |cRXP_ENEMY_Putridus Satyr|r or |cRXP_ENEMY_Putridus Trickster|r. Loot 25 |cRXP_LOOT_Theradric Crystal Carving|r (Twisted Evils)
    >>Use the |cRXP_LOOT_Amulet of Spirits|r on |cRXP_ENEMY_Spirit of Maraudos|r and |cRXP_ENEMY_Spirit of Veng|r in here and kill them too. Combine the five gems with it to get the |cRXP_LOOT_Amulet of Union|r (The Pariah's Instructions)
    >>Open |cRXP_PICK_Earth Song Splash|r. Loot |cRXP_LOOT_Vial of Earth Song Water|r (Rot and Regret)
    .complete -7041,1
    .complete -7041,2
    .complete -7028,1
    .complete -7067,1
    .complete -93404,1
    .complete -93404,2
    .use 17693
    .use 17757
    .mob Cursed Centaur
    .mob Putridus Satyr
    .mob Putridus Trickster
    .target Noxxious Scion
    .isOnQuest 7041,7028,7067,93404
step << Paladin
    #completewith inside1
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Along the way in Maraudon|r
    >>Open |cRXP_PICK_Grave Mound|r. Loot |cRXP_LOOT_Shimmering Grave Dust|r (Materials of Significance)
    .complete -81790,2
    .isOnQuest 81790
step
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Enter Maraudon with a group|r
    >>Kill |cRXP_ENEMY_Noxxion|r or |cRXP_ENEMY_Noxxion's Spawn|r. Loot |cRXP_LOOT_Celebrian Rod|r (Legends of Maraudon)
    .complete -7044,2
    .mob Noxxion
    .mob Noxxion's Spawn
    .isOnQuest 7044
step
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Still inside Maraudon|r
    >>Kill |cRXP_ENEMY_Lord Vyletongue|r. Loot |cRXP_LOOT_Celebrian Diamond|r (Legends of Maraudon)
    .complete -7044,1
    .mob Lord Vyletongue
    .isOnQuest 7044
step
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Still inside Maraudon|r
    >>Kill |cRXP_ENEMY_Celebras the Cursed|r first: he turns into Celebras the Redeemed
    >>Talk to |cRXP_FRIENDLY_Celebras the Redeemed|r
    .turnin -7044 >>Turn in Legends of Maraudon
    .target Celebras the Redeemed
step
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Still inside Maraudon|r
    >>Talk to |cRXP_FRIENDLY_Celebras the Redeemed|r
    .accept 7046 >>Accept The Scepter of Celebras (level 41)
    .target Celebras the Redeemed
    .isQuestTurnedIn 7044
step
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Still inside Maraudon|r
    >>Go to |cRXP_PICK_Incantation of Celebras|r and do what the quest asks (The Scepter of Celebras)
    .complete -7046,1
    .isOnQuest 7046
step
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Still inside Maraudon|r
    >>Talk to |cRXP_FRIENDLY_Celebras the Redeemed|r
    *The Scepter of Celebras opens a portal near the entrance on later runs, straight to the inner part of Maraudon
    .turnin -7046 >>Turn in The Scepter of Celebras
    .target Celebras the Redeemed
step
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Still inside Maraudon|r
    >>Kill |cRXP_ENEMY_Princess Theradras|r (Corruption of Earth and Seed)
    .complete -7065,1
    .mob Princess Theradras
    .isOnQuest 7065
step
    #label inside1
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Still inside Maraudon|r
    >>Talk to |cRXP_FRIENDLY_Zaetar's Spirit|r
    .accept 7066 >>Accept Seed of Life (level 45)
    .target Zaetar's Spirit
step << Paladin
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Before you leave Maraudon: get what is still missing|r
    >>Open |cRXP_PICK_Grave Mound|r. Loot |cRXP_LOOT_Shimmering Grave Dust|r (Materials of Significance)
    .complete -81790,2
    .isOnQuest 81790
step
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Before you leave Maraudon: get what is still missing|r
    >>Go to |cRXP_PICK_Noxxious Scion|r and do what the quest asks, 8 times (Vyletongue Corruption)
    >>Kill |cRXP_ENEMY_Cursed Centaur|r, |cRXP_ENEMY_Putridus Satyr|r or |cRXP_ENEMY_Putridus Trickster|r. Loot 25 |cRXP_LOOT_Theradric Crystal Carving|r (Twisted Evils)
    >>Use the |cRXP_LOOT_Amulet of Spirits|r on |cRXP_ENEMY_Spirit of Maraudos|r and |cRXP_ENEMY_Spirit of Veng|r in here and kill them too. Combine the five gems with it to get the |cRXP_LOOT_Amulet of Union|r (The Pariah's Instructions)
    >>Open |cRXP_PICK_Earth Song Splash|r. Loot |cRXP_LOOT_Vial of Earth Song Water|r (Rot and Regret)
    .complete -7041,1
    .complete -7041,2
    .complete -7028,1
    .complete -7067,1
    .complete -93404,1
    .complete -93404,2
    .use 17693
    .use 17757
    .mob Cursed Centaur
    .mob Putridus Satyr
    .mob Putridus Trickster
    .target Noxxious Scion
    .isOnQuest 7041,7028,7067,93404
step
    .goto Desolace,50.42,86.65
    >>Talk to |cRXP_FRIENDLY_Centaur Pariah|r
    .turnin -7067 >>Turn in The Pariah's Instructions
    .target Centaur Pariah
step
    .goto Desolace,62.20,39.63
    >>Talk to |cRXP_FRIENDLY_Willow|r
    .turnin -7028 >>Turn in Twisted Evils
    .target Willow
step
    .goto Desolace,63.83,10.67
    >>Talk to |cRXP_FRIENDLY_Keeper Marandis|r at Nijel's Point
    .turnin -7065 >>Turn in Corruption of Earth and Seed
    .target Keeper Marandis
step
    .goto Desolace,68.50,8.88
    >>Talk to |cRXP_FRIENDLY_Talendria|r at Nijel's Point
    .turnin -7041 >>Turn in Vyletongue Corruption
    .target Talendria
step
    #label travel1
    .goto Dustwallow Marsh,66.42,49.26
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Archmage Tervosh|r in Theramore, at the top of the tower
    .turnin -7070 >>Turn in Shadowshard Fragments
    .target Archmage Tervosh
step << Paladin
    #completewith inside2
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Depths: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 81790,1 >>Materials of Significance << Paladin
    +Ready to enter Blackrock Depths
step << Paladin
    #completewith inside2
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>The gates to the inner city open with the |cRXP_LOOT_Shadowforge Key|r (Dark Iron Legacy), or with a high Lockpicking skill. One in the group is enough
    .itemcount 11000,<1
    .collect 11000,1
step << Paladin
    #label inside2
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Depths with a group|r
    >>Get |cRXP_LOOT_Triple-Brewed Molten Lager|r from |cRXP_FRIENDLY_Plugger Spazzring|r. You may have to buy it or do something for it (Materials of Significance)
    .complete -81790,3
    .target Plugger Spazzring
    .isOnQuest 81790
step
    #completewith travel3
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Paladin
    .goto Felwood,44.66,51.95
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Talonbranch Glade, Felwood|r
    >>Talk to |cRXP_FRIENDLY_Gregory|r
    .turnin -81790 >>Turn in Materials of Significance << Paladin
    .target Gregory
step
    .goto Moonglade,36.18,41.79
    >>Next stop: |cRXP_PICK_Moonglade|r
    >>Nearest flight point: |cRXP_PICK_Nighthaven, Moonglade|r
    >>Talk to |cRXP_FRIENDLY_Keeper Remulos|r
    .turnin -7066 >>Turn in Seed of Life
    .target Keeper Remulos
step
    #label travel3
    .goto 2652,69.66,71.78
    >>Next stop: |cRXP_PICK_Shen'dralas|r
    >>Talk to |cRXP_FRIENDLY_Woodwyrd|r in the Forlorn Gardens
    .turnin -93404 >>Turn in Rot and Regret
    .target Woodwyrd
]])

-- Source: guides/alliance/dungeons/39_ZulFarrak_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 31-40
<< Alliance
#name 39 Zul'Farrak quests (A)
#displayname Zul'Farrak (from level 39)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto The Hinterlands,9.75,44.47
    >>Start in: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Aerie Peak, The Hinterlands|r
    >>|cRXP_WARN_The quests for Zul'Farrak, and those before them, open between level 39 and 45. This guide picks them all up before you go in, so at level 45 one trip does the most|r
    +Start collecting the quests
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .accept 2988 >>Accept Witherbark Cages (level 40)
    .target Gryphon Master Talonaxe
step
    .goto The Hinterlands,23.13,58.82
    >>At the two Witherbark villages: Go to |cRXP_PICK_Second Witherbark Cage|r and do what the quest asks (Witherbark Cages)
    >>At the two Witherbark villages: Go to |cRXP_PICK_First Witherbark Cage|r and do what the quest asks (Witherbark Cages)
    .complete -2988,2
    .complete -2988,1
    .isOnQuest 2988
step
    .goto The Hinterlands,31.99,57.31
    >>At the two Witherbark villages: Go to |cRXP_PICK_Third Witherbark Cage|r and do what the quest asks (Witherbark Cages)
    .complete -2988,3
    .isOnQuest 2988
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .turnin -2988 >>Turn in Witherbark Cages
    .target Gryphon Master Talonaxe
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .accept 2989 >>Accept The Altar of Zul (level 40)
    .target Gryphon Master Talonaxe
    .isQuestTurnedIn 2988
step
    .goto The Hinterlands,48.98,68.66
    >>Search the Altar of Zul (The Altar of Zul)
    .complete -2989,1
    .isOnQuest 2989
step
    .goto The Hinterlands,48.64,68.24
    >>|cRXP_WARN_Needed inside Zul'Farrak, to summon Gahz'rilla. One in the group is enough, and it works on every later run|r
    >>Kill |cRXP_ENEMY_Qiaga the Keeper|r (elite, bring help) at the top of the Altar of Zul. Loot the |cRXP_LOOT_Sacred Mallet|r (Gahz'rilla)
    .itemcount 9240,<1
    .collect 9241,1
    .mob Qiaga the Keeper
step
    .goto The Hinterlands,59.68,77.83
    >>Use the |cRXP_LOOT_Sacred Mallet|r at the |cRXP_PICK_altar|r at the very top of Jintha'Alor. It becomes the |cRXP_LOOT_Mallet of Zul'Farrak|r. The way up is full of elites, bring help (Gahz'rilla)
    .itemcount 9240,<1
    .collect 9240,1
    .use 9241
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .turnin -2989 >>Turn in The Altar of Zul
    .target Gryphon Master Talonaxe
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .accept 2990 >>Accept Thadius Grimshade (level 40)
    .target Gryphon Master Talonaxe
    .isQuestTurnedIn 2989
step << Rogue
    .goto Alterac Mountains,84.45,80.32
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Aerie Peak, The Hinterlands|r
    >>Talk to |cRXP_FRIENDLY_Fahrad|r at Ravenholdt Manor, upstairs
    .accept 80526 >>Accept Fool Me Twice (level 45) << Rogue
    .target Fahrad
step << Rogue
    .goto Alterac Mountains,84.45,80.32
    >>Talk to |cRXP_FRIENDLY_Fahrad|r at Ravenholdt Manor, upstairs
    .turnin -80526 >>Turn in Fool Me Twice << Rogue
    .target Fahrad
step << Rogue
    .goto Alterac Mountains,84.45,80.32
    >>Talk to |cRXP_FRIENDLY_Fahrad|r at Ravenholdt Manor, upstairs
    .accept 80411 >>Accept The Talisman of Kazdor (level 45) << Rogue
    .target Fahrad
    .isQuestTurnedIn 80526
step
    .goto Alterac Mountains,15.30,73.93
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Archmage Lan'dalock|r in the City of Dalaran
    .accept 96770 >>Accept The Witch Doctor's Head
    .target Archmage Lan'dalock
step
    .goto Ironforge,27.25,8.30
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Bink|r
    .accept 2861 >>Accept Tabetha's Task (level 40)
    .target Bink
step << Mage
    .goto Stormwind City,48.94,86.54
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Garion Wendell|r
    .accept 82084 >>Accept A Lesson in Literacy (level 42) << Mage
    .target Garion Wendell
step
    .goto Blasted Lands,66.90,19.47
    >>Next stop: |cRXP_PICK_Blasted Lands|r
    >>Nearest flight point: |cRXP_PICK_Nethergarde Keep, Blasted Lands|r
    >>Talk to |cRXP_FRIENDLY_Thadius Grimshade|r in Nethergarde Keep, at the top of the tower
    .turnin -2990 >>Turn in Thadius Grimshade
    .target Thadius Grimshade
step
    #label travel1
    .goto Blasted Lands,66.90,19.47
    >>Talk to |cRXP_FRIENDLY_Thadius Grimshade|r in Nethergarde Keep, at the top of the tower
    .accept 2991 >>Accept Nekrum's Medallion (level 40)
    .target Thadius Grimshade
    .isQuestTurnedIn 2990
step
    #completewith travel2
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Tanaris,66.99,22.36
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .accept 3520 >>Accept Screecher Spirits (level 40)
    .target Yeh'kinya
step
    .goto Feralas,58.19,57.76
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Feathermoon, Feralas|r
    >>Go to |cRXP_PICK_Screecher Spirit|r and do what the quest asks, 3 times (Screecher Spirits)
    .complete -3520,1
    .use 10699
    .target Screecher Spirit
    .isOnQuest 3520
step
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin -2861 >>Turn in Tabetha's Task
    .target Tabetha
step
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .accept 2846 >>Accept Tiara of the Deep (level 40)
    .target Tabetha
step
    .goto Thousand Needles,78.14,77.12
    >>Next stop: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Wizzle Brassbolts|r in the Shimmering Flats
    .accept 2770 >>Accept Gahz'rilla (level 40)
    .target Wizzle Brassbolts
step
    .goto Tanaris,66.99,22.36
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .turnin -3520 >>Turn in Screecher Spirits
    .target Yeh'kinya
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .accept 3527 >>Accept The Prophecy of Mosh'aru (level 40)
    .target Yeh'kinya
    .isQuestTurnedIn 3520
step
    .goto Tanaris,52.46,28.51
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r in Gadgetzan
    .accept 2768 >>Accept Divino-matic Rod (level 40)
    .target Chief Engineer Bilgewhizzle
step
    .goto Tanaris,51.41,28.75
    >>Talk to |cRXP_FRIENDLY_Trenton Lighthammer|r in Gadgetzan
    .accept 3042 >>Accept Troll Temper (level 40)
    .target Trenton Lighthammer
step
    #label travel2
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r in Gadgetzan
    .accept 2865 >>Accept Scarab Shells (level 40)
    .target Tran'rek
step
    >>|cRXP_WARN_You now have every quest for Zul'Farrak that starts outside. If one isn't ticked, go back and get it|r
    .accept 96770,1 >>The Witch Doctor's Head
    .accept 2865,1 >>Scarab Shells
    .accept 3042,1 >>Troll Temper
    .accept 2846,1 >>Tiara of the Deep
    .accept 2768,1 >>Divino-matic Rod
    .accept 2991,1 >>Nekrum's Medallion
    .accept 3527,1 >>The Prophecy of Mosh'aru
    .accept 2770,1 >>Gahz'rilla
    .accept 82084,1 >>A Lesson in Literacy << Mage
    .accept 80411,1 >>The Talisman of Kazdor << Rogue
    *Next, outside the instance: A Lesson in Literacy << Mage
    +I have all the quests for Zul'Farrak
step << Mage
    #completewith travel3
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Mage
    #label travel3
    .goto The Hinterlands,53.60,49.20
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Aerie Peak, The Hinterlands|r
    >>Kill |cRXP_ENEMY_Savage Owlbeast|r or |cRXP_ENEMY_Primitive Owlbeast|r. Loot |cRXP_LOOT_Pristine Owlbeast Quill|r (A Lesson in Literacy)
    .complete -82084,1
    .mob Savage Owlbeast
    .mob Primitive Owlbeast
    .isOnQuest 82084
step
    #completewith travel4
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    .goto Feralas,75.90,61.59
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Thalanaar, Feralas|r
    >>Kill |cRXP_ENEMY_Zukk'ash Worker|r, |cRXP_ENEMY_Zukk'ash Tunneler|r or |cRXP_ENEMY_Zukk'ash Wasp|r. Loot |cRXP_LOOT_Zukk'ash Resin|r (A Lesson in Literacy)
    .complete -82084,2
    .mob Zukk'ash Worker
    .mob Zukk'ash Tunneler
    .mob Zukk'ash Wasp
    .isOnQuest 82084
step
    .goto Tanaris,38.70,20.10
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>|cRXP_WARN_Before you enter Zul'Farrak: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 96770,1 >>The Witch Doctor's Head
    .accept 2865,1 >>Scarab Shells
    .accept 3042,1 >>Troll Temper
    .accept 2846,1 >>Tiara of the Deep
    .accept 2768,1 >>Divino-matic Rod
    .accept 2991,1 >>Nekrum's Medallion
    .accept 3527,1 >>The Prophecy of Mosh'aru
    .accept 2770,1 >>Gahz'rilla
    .accept 82084,1 >>A Lesson in Literacy << Mage
    .accept 80411,1 >>The Talisman of Kazdor << Rogue
    +Ready to enter Zul'Farrak
step
    #completewith inside1
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Along the way in Zul'Farrak|r
    >>Kill |cRXP_ENEMY_Scarab|r. Loot 5 |cRXP_LOOT_Uncracked Scarab Shell|r (Scarab Shells)
    >>Kill |cRXP_ENEMY_Sandfury Shadowcaster|r, |cRXP_ENEMY_Sandfury Blood Drinker|r or |cRXP_ENEMY_Sandfury Witch Doctor|r. Loot 20 |cRXP_LOOT_Troll Temper|r (Troll Temper)
    .complete -2865,1
    .complete -3042,1
    .mob Scarab
    .mob Sandfury Shadowcaster
    .mob Sandfury Blood Drinker
    .mob Sandfury Witch Doctor
    .isOnQuest 2865,3042
step << Rogue
    #completewith inside1
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Along the way in Zul'Farrak|r
    >>Open |cRXP_PICK_Spellbound War Chest|r. Loot |cRXP_LOOT_Talisman of Kazdor|r (The Talisman of Kazdor)
    .complete -80411,1
    .isOnQuest 80411
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Enter Zul'Farrak with a group|r
    >>Kill |cRXP_ENEMY_Theka the Martyr|r or |cRXP_ENEMY_Theka the Martyr Shapeshift|r. Loot |cRXP_LOOT_First Mosh'aru Tablet|r (The Prophecy of Mosh'aru)
    .complete -3527,1
    .mob Theka the Martyr
    .mob Theka the Martyr Shapeshift
    .isOnQuest 3527
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Still inside Zul'Farrak|r
    >>Kill |cRXP_ENEMY_Witch Doctor Zum'rah|r. Loot |cRXP_LOOT_Zum'rah's Head|r (The Witch Doctor's Head)
    .complete -96770,1
    .mob Witch Doctor Zum'rah
    .isOnQuest 96770
step << Mage
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Still inside Zul'Farrak|r
    >>Open |cRXP_PICK_Shallow Grave|r. Loot |cRXP_LOOT_Farraki Papyrus|r (A Lesson in Literacy)
    .complete -82084,3
    .isOnQuest 82084
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Still inside Zul'Farrak|r
    >>Kill |cRXP_ENEMY_Nekrum Gutchewer|r. Loot |cRXP_LOOT_Nekrum's Medallion|r (Nekrum's Medallion)
    .complete -2991,1
    .mob Nekrum Gutchewer
    .isOnQuest 2991
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Still inside Zul'Farrak|r
    >>Kill |cRXP_ENEMY_Sergeant Bly|r. Loot |cRXP_LOOT_Divino-matic Rod|r (Divino-matic Rod)
    .complete -2768,1
    .mob Sergeant Bly
    .isOnQuest 2768
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Still inside Zul'Farrak|r
    >>Kill |cRXP_ENEMY_Hydromancer Velratha|r. Loot |cRXP_LOOT_Tiara of the Deep|r (Tiara of the Deep) and |cRXP_LOOT_Second Mosh'aru Tablet|r (The Prophecy of Mosh'aru)
    .complete -2846,1
    .complete -3527,2
    .mob Hydromancer Velratha
    .isOnQuest 2846,3527
step
    #label inside1
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Still inside Zul'Farrak|r
    >>Use the |cRXP_LOOT_Mallet of Zul'Farrak|r at the |cRXP_PICK_Gong of Zul'Farrak|r by the pool to summon |cRXP_ENEMY_Gahz'rilla|r. One in the group is enough
    >>Kill |cRXP_ENEMY_Gahz'rilla|r. Loot |cRXP_LOOT_Gahz'rilla's Electrified Scale|r (Gahz'rilla)
    .complete -2770,1
    .use 9240
    .mob Gahz'rilla
    .isOnQuest 2770
step << Rogue
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Before you leave Zul'Farrak: get what is still missing|r
    >>Open |cRXP_PICK_Spellbound War Chest|r. Loot |cRXP_LOOT_Talisman of Kazdor|r (The Talisman of Kazdor)
    .complete -80411,1
    .isOnQuest 80411
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Before you leave Zul'Farrak: get what is still missing|r
    >>Kill |cRXP_ENEMY_Scarab|r. Loot 5 |cRXP_LOOT_Uncracked Scarab Shell|r (Scarab Shells)
    >>Kill |cRXP_ENEMY_Sandfury Shadowcaster|r, |cRXP_ENEMY_Sandfury Blood Drinker|r or |cRXP_ENEMY_Sandfury Witch Doctor|r. Loot 20 |cRXP_LOOT_Troll Temper|r (Troll Temper)
    .complete -2865,1
    .complete -3042,1
    .mob Scarab
    .mob Sandfury Shadowcaster
    .mob Sandfury Blood Drinker
    .mob Sandfury Witch Doctor
    .isOnQuest 2865,3042
step
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r in Gadgetzan
    .turnin -2865 >>Turn in Scarab Shells
    .target Tran'rek
step
    .goto Tanaris,51.41,28.75
    >>Talk to |cRXP_FRIENDLY_Trenton Lighthammer|r in Gadgetzan
    .turnin -3042 >>Turn in Troll Temper
    .target Trenton Lighthammer
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r in Gadgetzan
    .turnin -2768 >>Turn in Divino-matic Rod
    .target Chief Engineer Bilgewhizzle
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .turnin -3527 >>Turn in The Prophecy of Mosh'aru
    .target Yeh'kinya
step
    .goto Thousand Needles,78.14,77.12
    >>Next stop: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Wizzle Brassbolts|r in the Shimmering Flats
    .turnin -2770 >>Turn in Gahz'rilla
    .target Wizzle Brassbolts
step
    #label travel4
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin -2846 >>Turn in Tiara of the Deep
    .target Tabetha
step
    #completewith travel5
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Blasted Lands,66.90,19.47
    >>Next stop: |cRXP_PICK_Blasted Lands|r
    >>Nearest flight point: |cRXP_PICK_Nethergarde Keep, Blasted Lands|r
    >>Talk to |cRXP_FRIENDLY_Thadius Grimshade|r in Nethergarde Keep, at the top of the tower
    .turnin -2991 >>Turn in Nekrum's Medallion
    .target Thadius Grimshade
step << Mage
    .goto Stormwind City,48.94,86.54
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Garion Wendell|r
    .turnin -82084 >>Turn in A Lesson in Literacy << Mage
    .target Garion Wendell
step
    #label travel5
    .goto Alterac Mountains,15.30,73.93
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Archmage Lan'dalock|r in the City of Dalaran
    .turnin -96770 >>Turn in The Witch Doctor's Head
    .target Archmage Lan'dalock
step << Rogue
    #completewith travel6
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Rogue
    #label travel6
    .goto Alterac Mountains,84.45,80.32
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Aerie Peak, The Hinterlands|r
    >>Talk to |cRXP_FRIENDLY_Fahrad|r at Ravenholdt Manor, upstairs
    .turnin -80411 >>Turn in The Talisman of Kazdor << Rogue
    .target Fahrad
]])

-- Source: guides/alliance/dungeons/42_The_Temple_of_AtalHakkar_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 41-50
<< Alliance
#name 42 The Temple of Atal'Hakkar quests (A)
#displayname The Temple of Atal'Hakkar (from level 42)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Stormwind City,69.45,40.40
    >>Start in: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>|cRXP_WARN_The quests for The Temple of Atal'Hakkar, and those before them, open between level 42 and 50. This guide picks them all up before you go in, so at level 50 one trip does the most|r
    +Start collecting the quests
step
    .goto Stormwind City,69.45,40.40
    >>Talk to |cRXP_FRIENDLY_Brohann Caskbelly|r
    .accept 1448 >>Accept In Search of The Temple
    .target Brohann Caskbelly
step
    .goto Swamp of Sorrows,66.60,48.10
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Nethergarde Keep, Blasted Lands|r
    >>Search for the Temple of Atal'Hakkar (In Search of The Temple)
    .complete -1448,1
    .isOnQuest 1448
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Nethergarde Keep, Blasted Lands|r
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .accept 8423 >>Accept Warrior Kinship (level 50) << Warrior
    .target Fallen Hero of the Horde
step
    .goto Stormwind City,69.45,40.40
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Brohann Caskbelly|r
    .turnin -1448 >>Turn in In Search of The Temple
    .target Brohann Caskbelly
step
    .goto Stormwind City,69.45,40.40
    >>Talk to |cRXP_FRIENDLY_Brohann Caskbelly|r
    .accept 1449 >>Accept To The Hinterlands
    .target Brohann Caskbelly
    .isQuestTurnedIn 1448
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,42.70,84.03
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r at Chillwind Camp
    .accept 8414 >>Accept Dispelling Evil (level 50) << Dwarf Paladin/Human Paladin
    .target Commander Ashlam Valorfist
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,44.60,68.54
    >>Kill |cRXP_ENEMY_Searing Ghoul|r, |cRXP_ENEMY_Skeletal Acolyte|r or |cRXP_ENEMY_Skeletal Executioner|r. Loot 20 |cRXP_LOOT_Minion's Scourgestone|r (Dispelling Evil)
    .complete -8414,1
    .mob Searing Ghoul
    .mob Skeletal Acolyte
    .mob Skeletal Executioner
    .isOnQuest 8414
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,52.05,83.27
    >>Talk to |cRXP_FRIENDLY_High Priest Thel'danis|r
    .turnin -8414 >>Turn in Dispelling Evil << Dwarf Paladin/Human Paladin
    .target High Priest Thel'danis
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,52.05,83.27
    >>Talk to |cRXP_FRIENDLY_High Priest Thel'danis|r
    .accept 8416 >>Accept Inert Scourgestones (level 50) << Dwarf Paladin/Human Paladin
    .target High Priest Thel'danis
    .isQuestTurnedIn 8414
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r at Chillwind Camp
    .turnin -8416 >>Turn in Inert Scourgestones << Dwarf Paladin/Human Paladin
    .target Commander Ashlam Valorfist
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r at Chillwind Camp
    .accept 8418 >>Accept Forging the Mightstone (level 50) << Dwarf Paladin/Human Paladin
    .target Commander Ashlam Valorfist
    .isQuestTurnedIn 8416
step << Rogue
    .goto Alterac Mountains,86.02,78.88
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Aerie Peak, The Hinterlands|r
    >>Talk to |cRXP_FRIENDLY_Lord Jorach Ravenholdt|r at Ravenholdt Manor, upstairs
    .accept 8234 >>Accept Sealed Azure Bag (level 50) << Rogue
    .target Lord Jorach Ravenholdt
step
    .goto The Hinterlands,11.81,46.76
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Aerie Peak, The Hinterlands|r
    >>Talk to |cRXP_FRIENDLY_Falstad Wildhammer|r in Aerie Peak
    .turnin -1449 >>Turn in To The Hinterlands
    .target Falstad Wildhammer
step
    .goto The Hinterlands,11.81,46.76
    >>Talk to |cRXP_FRIENDLY_Falstad Wildhammer|r in Aerie Peak
    .accept 1450 >>Accept Gryphon Master Talonaxe
    .target Falstad Wildhammer
    .isQuestTurnedIn 1449
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .turnin -1450 >>Turn in Gryphon Master Talonaxe
    .target Gryphon Master Talonaxe
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .accept 1451 >>Accept Rhapsody Shindigger
    .target Gryphon Master Talonaxe
    .isQuestTurnedIn 1450
step
    .goto The Hinterlands,26.94,48.59
    >>Talk to |cRXP_FRIENDLY_Rhapsody Shindigger|r
    .turnin -1451 >>Turn in Rhapsody Shindigger
    .target Rhapsody Shindigger
step
    #label travel1
    .goto The Hinterlands,26.94,48.59
    >>Talk to |cRXP_FRIENDLY_Rhapsody Shindigger|r
    .accept 1452 >>Accept Rhapsody's Kalimdor Kocktail
    .target Rhapsody Shindigger
    .isQuestTurnedIn 1451
step
    #completewith travel2
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Tanaris,66.99,22.36
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .accept 3520 >>Accept Screecher Spirits
    .target Yeh'kinya
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Next stop: |cRXP_PICK_Un'Goro Crater|r
    >>Nearest flight point: |cRXP_PICK_Marshal's Refuge, Un'Goro Crater|r
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .accept 9052 >>Accept Bloodpetal Poison (level 50) << Druid
    .target Torwa Pathfinder
step << Druid
    .goto Un'Goro Crater,48.33,81.52
    >>Kill |cRXP_ENEMY_Gorishi Wasp|r or |cRXP_ENEMY_Gorishi Stinger|r. Loot 8 |cRXP_LOOT_Gorishi Sting|r (Bloodpetal Poison)
    .complete -9052,1
    .mob Gorishi Wasp
    .mob Gorishi Stinger
    .isOnQuest 9052
step
    .goto Un'Goro Crater,42.94,9.64
    >>Next stop: |cRXP_PICK_Un'Goro Crater|r
    >>Nearest flight point: |cRXP_PICK_Marshal's Refuge, Un'Goro Crater|r
    >>Talk to |cRXP_FRIENDLY_Muigin|r at Marshal's Refuge
    .accept 4141 >>Accept Muigin and Larion (level 47)
    .target Muigin
step << Druid
    .goto Un'Goro Crater,61.93,23.73
    >>Open |cRXP_PICK_Bloodpetal Sprout|r. Loot 8 |cRXP_LOOT_Bloodcap|r (Bloodpetal Poison)
    .complete -9052,2
    .isOnQuest 9052
step
    .goto Un'Goro Crater,65.54,27.82
    >>Kill |cRXP_ENEMY_Bloodpetal Lasher|r or |cRXP_ENEMY_Bloodpetal Thresher|r. Loot 15 |cRXP_LOOT_Bloodpetal|r (Muigin and Larion)
    .complete -4141,1
    .mob Bloodpetal Lasher
    .mob Bloodpetal Thresher
    .isOnQuest 4141
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin -9052 >>Turn in Bloodpetal Poison << Druid
    .target Torwa Pathfinder
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .accept 9051 >>Accept Toxic Test (level 50) << Druid
    .target Torwa Pathfinder
    .isQuestTurnedIn 9052
step << Druid
    .goto Un'Goro Crater,57.26,23.68
    >>Go to |cRXP_PICK_Devilsaur|r and do what the quest asks (Toxic Test)
    .complete -9051,1
    .use 22432
    .target Devilsaur
    .isOnQuest 9051
step
    .goto Un'Goro Crater,42.94,9.64
    >>Talk to |cRXP_FRIENDLY_Muigin|r at Marshal's Refuge
    .turnin -4141 >>Turn in Muigin and Larion
    .target Muigin
step
    .goto Un'Goro Crater,42.94,9.64
    >>Talk to |cRXP_FRIENDLY_Muigin|r at Marshal's Refuge
    .accept 4142 >>Accept A Visit to Gregan (level 47)
    .target Muigin
    .isQuestTurnedIn 4141
step
    .goto Feralas,31.83,45.61
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Feathermoon, Feralas|r
    >>Talk to |cRXP_FRIENDLY_Angelas Moonbreeze|r in Feathermoon Stronghold
    .accept 3445 >>Accept The Sunken Temple (level 46)
    .target Angelas Moonbreeze
step
    .goto Feralas,43.97,36.36
    >>Go to |cRXP_PICK_Screecher Spirit|r and do what the quest asks, 3 times (Screecher Spirits)
    .complete -3520,1
    .use 10699
    .target Screecher Spirit
    .isOnQuest 3520
step
    .goto Feralas,45.12,25.57
    >>Talk to |cRXP_FRIENDLY_Gregan Brewspewer|r
    .turnin -4142 >>Turn in A Visit to Gregan
    .target Gregan Brewspewer
step
    .goto Feralas,45.12,25.57
    >>Talk to |cRXP_FRIENDLY_Gregan Brewspewer|r
    .accept 4143 >>Accept Haze of Evil (level 47)
    .target Gregan Brewspewer
    .isQuestTurnedIn 4142
step
    .goto Feralas,49.49,31.33
    >>Kill |cRXP_ENEMY_Ironfur Patriarch|r. Loot 3 |cRXP_LOOT_Ironfur Liver|r (Rhapsody's Kalimdor Kocktail)
    >>Kill |cRXP_ENEMY_Groddoc Thunderer|r. Loot 3 |cRXP_LOOT_Groddoc Liver|r (Rhapsody's Kalimdor Kocktail)
    .complete -1452,2
    .complete -1452,3
    .mob Ironfur Patriarch
    .mob Groddoc Thunderer
    .isOnQuest 1452
step
    .goto Tanaris,66.99,22.36
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .turnin -3520 >>Turn in Screecher Spirits
    .target Yeh'kinya
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .accept 3527 >>Accept The Prophecy of Mosh'aru
    .target Yeh'kinya
    .isQuestTurnedIn 3520
step
    .goto Tanaris,52.71,45.92
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin -3445 >>Turn in The Sunken Temple
    .target Marvon Rivetseeker
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .accept 3444 >>Accept The Stone Circle (level 46)
    .target Marvon Rivetseeker
    .isQuestTurnedIn 3445
step
    .goto Tanaris,44.38,40.05
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Kill |cRXP_ENEMY_Fire Roc|r. Loot 3 |cRXP_LOOT_Roc Gizzard|r (Rhapsody's Kalimdor Kocktail)
    .complete -1452,1
    .mob Fire Roc
    .isOnQuest 1452
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Next stop: |cRXP_PICK_Un'Goro Crater|r
    >>Nearest flight point: |cRXP_PICK_Marshal's Refuge, Un'Goro Crater|r
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin -9051 >>Turn in Toxic Test << Druid
    .target Torwa Pathfinder
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .accept 9053 >>Accept A Better Ingredient (level 50) << Druid
    .target Torwa Pathfinder
    .isQuestTurnedIn 9051
step
    .goto Tanaris,38.70,20.10
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>|cRXP_WARN_Before you enter Zul'Farrak: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 3527,1 >>The Prophecy of Mosh'aru
    +Ready to enter Zul'Farrak
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Enter Zul'Farrak with a group|r
    >>Kill |cRXP_ENEMY_Theka the Martyr|r or |cRXP_ENEMY_Theka the Martyr Shapeshift|r. Loot |cRXP_LOOT_First Mosh'aru Tablet|r (The Prophecy of Mosh'aru)
    .complete -3527,1
    .mob Theka the Martyr
    .mob Theka the Martyr Shapeshift
    .isOnQuest 3527
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Still inside Zul'Farrak|r
    >>Kill |cRXP_ENEMY_Hydromancer Velratha|r. Loot |cRXP_LOOT_Second Mosh'aru Tablet|r (The Prophecy of Mosh'aru)
    .complete -3527,2
    .mob Hydromancer Velratha
    .isOnQuest 3527
step
    .goto The Barrens,62.50,38.54
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>In Marvon Rivetseeker's workshop in Ratchet: Open |cRXP_PICK_Marvon's Chest|r. Loot |cRXP_LOOT_Stone Circle|r (The Stone Circle)
    .complete -3444,1
    .isOnQuest 3444
step
    .goto Tanaris,66.99,22.36
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .turnin -3527 >>Turn in The Prophecy of Mosh'aru
    .target Yeh'kinya
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .accept 4787 >>Accept The Ancient Egg
    .target Yeh'kinya
    .isQuestTurnedIn 3527
step
    .goto Tanaris,52.71,45.92
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin -3444 >>Turn in The Stone Circle
    .target Marvon Rivetseeker
step
    #label travel2
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .accept 3446 >>Accept Into the Depths (level 46)
    .accept 3447 >>Accept Secret of the Circle (level 46)
    .target Marvon Rivetseeker
    .isQuestTurnedIn 3444
step
    #completewith travel3
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto The Hinterlands,57.58,86.79
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Aerie Peak, The Hinterlands|r
    >>Open |cRXP_PICK_Ancient Egg|r. Loot |cRXP_LOOT_Ancient Egg|r (The Ancient Egg)
    .complete -4787,1
    .isOnQuest 4787
step
    .goto The Hinterlands,33.75,75.21
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Aerie Peak, The Hinterlands|r
    >>Talk to |cRXP_FRIENDLY_Atal'ai Exile|r
    .accept 1446 >>Accept Jammal'an the Prophet
    .target Atal'ai Exile
step
    .goto The Hinterlands,26.94,48.59
    >>Talk to |cRXP_FRIENDLY_Rhapsody Shindigger|r
    .turnin -1452 >>Turn in Rhapsody's Kalimdor Kocktail
    .target Rhapsody Shindigger
step
    #label travel3
    .goto The Hinterlands,26.94,48.59
    >>Talk to |cRXP_FRIENDLY_Rhapsody Shindigger|r
    .accept 1469 >>Accept Rhapsody's Tale
    .target Rhapsody Shindigger
    .isQuestTurnedIn 1452
step
    #completewith travel4
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Tanaris,66.99,22.36
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .turnin -4787 >>Turn in The Ancient Egg
    .target Yeh'kinya
step
    #label travel4
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .accept 3528 >>Accept The God Hakkar
    .target Yeh'kinya
    .isQuestTurnedIn 4787
step << Hunter
    #completewith travel5
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter
    #label travel5
    .goto Darnassus,42.21,7.27
    >>Next stop: |cRXP_PICK_Darnassus|r
    >>Nearest flight point: |cRXP_PICK_Rut'theran Village, Teldrassil|r
    >>Talk to |cRXP_FRIENDLY_Dorion|r
    .accept 8151 >>Accept The Hunter's Charm (level 50) << Hunter
    .target Dorion
step << Mage
    #completewith travel6
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    #label travel6
    .goto Azshara,29.25,40.21
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Talrendis Point, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .accept 8251 >>Accept Magic Dust (level 50) << Mage
    .target Archmage Xylem
step << Hunter
    #completewith travel7
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter
    .goto Azshara,42.40,42.62
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Talrendis Point, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .turnin -8151 >>Turn in The Hunter's Charm << Hunter
    .target Ogtinc
step << Hunter
    #label travel7
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 8153 >>Accept Courser Antlers (level 50) << Hunter
    .target Ogtinc
    .isQuestTurnedIn 8151
step << Priest
    #completewith travel8
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Priest
    #label travel8
    .goto Azshara,42.40,42.62
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Talrendis Point, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 8255 >>Accept Of Coursers We Know (level 50) << Priest
    .target Ogtinc
step << Rogue
    #completewith travel9
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Rogue
    #label travel9
    .goto Azshara,47.58,30.33
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Talrendis Point, Azshara|r
    >>Kill |cRXP_ENEMY_Blackmaw Shaman|r or |cRXP_ENEMY_Timbermaw Shaman|r. Loot |cRXP_LOOT_Sealed Azure Bag|r (Sealed Azure Bag)
    .complete -8234,1
    .mob Blackmaw Shaman
    .mob Timbermaw Shaman
    .isOnQuest 8234
step << Mage
    #completewith travel10
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    #label travel10
    .goto Azshara,58.02,28.18
    >>Kill |cRXP_ENEMY_Blood Elf Reclaimer|r or |cRXP_ENEMY_Blood Elf Surveyor|r. Loot 10 |cRXP_LOOT_Glittering Dust|r (Magic Dust)
    .complete -8251,1
    .mob Blood Elf Reclaimer
    .mob Blood Elf Surveyor
    .isOnQuest 8251
step << Hunter
    #completewith travel11
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter
    #label travel11
    .goto Azshara,48.04,82.53
    >>Kill |cRXP_ENEMY_Mosshoof Courser|r. Loot |cRXP_LOOT_Perfect Courser Antler|r (Courser Antlers)
    .complete -8153,1
    .mob Mosshoof Courser
    .isOnQuest 8153
step << Priest
    #completewith travel12
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Priest
    #label travel12
    .goto Azshara,48.04,82.53
    >>Kill |cRXP_ENEMY_Mosshoof Courser|r. Loot 4 |cRXP_LOOT_Healthy Courser Gland|r (Of Coursers We Know)
    .complete -8255,1
    .mob Mosshoof Courser
    .isOnQuest 8255
step << Hunter/Priest
    #completewith travel13
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter/Priest
    #label travel13
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .turnin -8153 >>Turn in Courser Antlers << Hunter
    .turnin -8255 >>Turn in Of Coursers We Know << Priest
    .target Ogtinc
step << Hunter
    #completewith travel14
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter
    #label travel14
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 8231 >>Accept Wavethrashing (level 50) << Hunter
    .target Ogtinc
    .isQuestTurnedIn 8153
step << Priest
    #completewith travel15
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Priest
    #label travel15
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 8256 >>Accept The Ichor of Undeath (level 50) << Priest
    .target Ogtinc
    .isQuestTurnedIn 8255
step << Mage/Rogue
    #completewith travel16
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage/Rogue
    #label travel16
    .goto Azshara,29.25,40.21
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Talrendis Point, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .turnin -8234 >>Turn in Sealed Azure Bag << Rogue
    .turnin -8251 >>Turn in Magic Dust << Mage
    .target Archmage Xylem
step << Rogue
    #completewith travel17
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Rogue
    #label travel17
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .accept 8235 >>Accept Encoded Fragments (level 50) << Rogue
    .target Archmage Xylem
    .isQuestTurnedIn 8234
step << Mage
    #completewith travel18
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    #label travel18
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .accept 8252 >>Accept The Siren's Coral (level 50) << Mage
    .target Archmage Xylem
    .isQuestTurnedIn 8251
step << Priest
    #completewith travel19
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Priest
    #label travel19
    .goto Azshara,16.57,69.40
    >>Kill |cRXP_ENEMY_Highborne Apparition|r or |cRXP_ENEMY_Highborne Lichling|r. Loot |cRXP_LOOT_Ichor of Undeath|r (The Ichor of Undeath)
    .complete -8256,1
    .mob Highborne Apparition
    .mob Highborne Lichling
    .isOnQuest 8256
step << Hunter
    #completewith travel20
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter
    #label travel20
    .goto Azshara,85.54,11.69
    >>Kill |cRXP_ENEMY_Young Wavethrasher|r. Loot 6 |cRXP_LOOT_Wavethrasher Scales|r (Wavethrashing)
    .complete -8231,1
    .mob Young Wavethrasher
    .isOnQuest 8231
step << Rogue
    #completewith travel21
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Rogue
    #label travel21
    .goto Azshara,69.16,27.22
    >>Kill |cRXP_ENEMY_Forest Ooze|r. Loot 10 |cRXP_LOOT_Encoded Fragment|r (Encoded Fragments)
    .complete -8235,1
    .mob Forest Ooze
    .isOnQuest 8235
step << Hunter/Priest
    #completewith travel22
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter/Priest
    #label travel22
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .turnin -8231 >>Turn in Wavethrashing << Hunter
    .turnin -8256 >>Turn in The Ichor of Undeath << Priest
    .target Ogtinc
step << Hunter
    #completewith travel23
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter
    #label travel23
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 8232 >>Accept The Green Drake (level 50) << Hunter
    .target Ogtinc
    .isQuestTurnedIn 8231
step << Priest
    #completewith travel24
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Priest
    #label travel24
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 8257 >>Accept Blood of Morphaz (level 50) << Priest
    .target Ogtinc
    .isQuestTurnedIn 8256
step << Mage
    #completewith travel25
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    #label travel25
    .goto Azshara,38.12,53.04
    >>Kill |cRXP_ENEMY_Spitelash Siren|r. Loot 6 |cRXP_LOOT_Enchanted Coral|r (The Siren's Coral)
    .complete -8252,1
    .mob Spitelash Siren
    .isOnQuest 8252
step << Mage/Rogue
    #completewith travel26
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage/Rogue
    #label travel26
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .turnin -8235 >>Turn in Encoded Fragments << Rogue
    .turnin -8252 >>Turn in The Siren's Coral << Mage
    .target Archmage Xylem
step << Rogue
    #completewith travel27
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Rogue
    #label travel27
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .accept 8236 >>Accept The Azure Key (level 50) << Rogue
    .target Archmage Xylem
    .isQuestTurnedIn 8235
step << Mage
    #completewith travel28
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    #label travel28
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .accept 8253 >>Accept Destroy Morphaz (level 50) << Mage
    .target Archmage Xylem
    .isQuestTurnedIn 8252
step
    #completewith travel29
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Stormwind City,69.45,40.40
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Brohann Caskbelly|r
    .turnin -1469 >>Turn in Rhapsody's Tale
    .target Brohann Caskbelly
step
    #label travel29
    .goto Stormwind City,69.45,40.40
    >>Talk to |cRXP_FRIENDLY_Brohann Caskbelly|r
    .accept 1475 >>Accept Into The Temple of Atal'Hakkar
    .target Brohann Caskbelly
    .isQuestTurnedIn 1469
step << Warlock
    #completewith travel30
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    #label travel30
    .goto Stormwind City,39.24,84.96
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Demisette Cloyce|r
    .accept 8419 >>Accept An Imp's Request (level 50) << Warlock
    .target Demisette Cloyce
step << Warlock
    #completewith travel31
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    .goto Felwood,36.90,66.85
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Astranaar, Ashenvale|r
    >>Kill |cRXP_ENEMY_Jadefire Felsworn|r, |cRXP_ENEMY_Jadefire Shadowstalker|r or |cRXP_ENEMY_Jadefire Rogue|r. Loot |cRXP_LOOT_Felcloth|r (An Imp's Request)
    .complete -8419,1
    .mob Jadefire Felsworn
    .mob Jadefire Shadowstalker
    .mob Jadefire Rogue
    .isOnQuest 8419
step << Warlock
    .goto Felwood,41.36,45.02
    >>Talk to |cRXP_FRIENDLY_Impsy|r
    .turnin -8419 >>Turn in An Imp's Request << Warlock
    .target Impsy
step << Warlock
    .goto Felwood,41.36,45.02
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Talonbranch Glade, Felwood|r
    >>Talk to |cRXP_FRIENDLY_Impsy|r
    .accept 8421 >>Accept The Wrong Stuff (level 50) << Warlock
    .target Impsy
    .isQuestTurnedIn 8419,8420
step << Warlock
    .goto Felwood,41.74,48.88
    >>Kill |cRXP_ENEMY_Tainted Ooze|r. Loot 4 |cRXP_LOOT_Bloodvenom Essence|r (The Wrong Stuff)
    .complete -8421,2
    .mob Tainted Ooze
    .isOnQuest 8421
step << Warlock
    .goto Felwood,47.84,26.45
    >>Kill |cRXP_ENEMY_Irontree Stomper|r or |cRXP_ENEMY_Irontree Wanderer|r. Loot 10 |cRXP_LOOT_Rotting Wood|r (The Wrong Stuff)
    .complete -8421,1
    .mob Irontree Stomper
    .mob Irontree Wanderer
    .isOnQuest 8421
step << Warlock
    .goto Felwood,41.36,45.02
    >>Talk to |cRXP_FRIENDLY_Impsy|r
    .turnin -8421 >>Turn in The Wrong Stuff << Warlock
    .target Impsy
step << Warlock
    #label travel31
    .goto Felwood,41.36,45.02
    >>Talk to |cRXP_FRIENDLY_Impsy|r
    .accept 8422 >>Accept Trolls of a Feather (level 50) << Warlock
    .target Impsy
    .isQuestTurnedIn 8421
step
    #completewith travel32
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warrior
    .goto Blasted Lands,51.40,38.60
    >>Next stop: |cRXP_PICK_Blasted Lands|r
    >>Nearest flight point: |cRXP_PICK_Nethergarde Keep, Blasted Lands|r
    >>Kill 7 |cRXP_ENEMY_Helboar|r (Warrior Kinship)
    .complete -8423,1
    .mob Helboar
    .isOnQuest 8423
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Nethergarde Keep, Blasted Lands|r
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin -8423 >>Turn in Warrior Kinship << Warrior
    .target Fallen Hero of the Horde
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .accept 8424 >>Accept War on the Shadowsworn (level 50) << Warrior
    .target Fallen Hero of the Horde
    .isQuestTurnedIn 8423
step << Warrior
    .goto Blasted Lands,66.72,31.69
    >>Next stop: |cRXP_PICK_Blasted Lands|r
    >>Nearest flight point: |cRXP_PICK_Nethergarde Keep, Blasted Lands|r
    >>Kill |cRXP_ENEMY_Shadowsworn Adept|r (War on the Shadowsworn)
    >>Kill |cRXP_ENEMY_Shadowsworn Thug|r (War on the Shadowsworn)
    >>Kill |cRXP_ENEMY_Shadowsworn Cultist|r (War on the Shadowsworn)
    .complete -8424,1
    .complete -8424,3
    .complete -8424,2
    .mob Shadowsworn Adept
    .mob Shadowsworn Thug
    .mob Shadowsworn Cultist
    .isOnQuest 8424
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Nethergarde Keep, Blasted Lands|r
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin -8424 >>Turn in War on the Shadowsworn << Warrior
    .target Fallen Hero of the Horde
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .accept 8425 >>Accept Voodoo Feathers (level 50) << Warrior
    .target Fallen Hero of the Horde
    .isQuestTurnedIn 8424
step
    .goto Swamp of Sorrows,74.77,46.71
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Nethergarde Keep, Blasted Lands|r
    >>|cRXP_WARN_You now have every quest for The Temple of Atal'Hakkar that starts outside. If one isn't ticked, go back and get it|r
    .accept 1446,1 >>Jammal'an the Prophet
    .accept 3528,1 >>The God Hakkar
    .accept 1475,1 >>Into The Temple of Atal'Hakkar
    .accept 3446,1 >>Into the Depths
    .accept 3447,1 >>Secret of the Circle
    .accept 4143,1 >>Haze of Evil
    .accept 8232,1 >>The Green Drake << Hunter
    .accept 8236,1 >>The Azure Key << Rogue
    .accept 8253,1 >>Destroy Morphaz << Mage
    .accept 8257,1 >>Blood of Morphaz << Priest
    .accept 8418,1 >>Forging the Mightstone << Dwarf Paladin/Human Paladin
    .accept 8422,1 >>Trolls of a Feather << Warlock
    .accept 8425,1 >>Voodoo Feathers << Warrior
    .accept 9053,1 >>A Better Ingredient << Druid
    *Next, outside the instance: Into The Temple of Atal'Hakkar
    +I have all the quests for The Temple of Atal'Hakkar
step
    .goto Swamp of Sorrows,74.77,46.71
    >>Open |cRXP_PICK_Atal'ai Tablet|r. Loot 10 |cRXP_LOOT_Atal'ai Tablet|r (Into The Temple of Atal'Hakkar)
    *Into The Temple of Atal'Hakkar: outside the instance, before you go in. There is more of it inside
    .complete -1475,1
    .isOnQuest 1475
step
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Before you enter The Temple of Atal'Hakkar: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 1446,1 >>Jammal'an the Prophet
    .accept 3528,1 >>The God Hakkar
    .accept 1475,1 >>Into The Temple of Atal'Hakkar
    .accept 3446,1 >>Into the Depths
    .accept 3447,1 >>Secret of the Circle
    .accept 4143,1 >>Haze of Evil
    .accept 8232,1 >>The Green Drake << Hunter
    .accept 8236,1 >>The Azure Key << Rogue
    .accept 8253,1 >>Destroy Morphaz << Mage
    .accept 8257,1 >>Blood of Morphaz << Priest
    .accept 8418,1 >>Forging the Mightstone << Dwarf Paladin/Human Paladin
    .accept 8422,1 >>Trolls of a Feather << Warlock
    .accept 8425,1 >>Voodoo Feathers << Warrior
    .accept 9053,1 >>A Better Ingredient << Druid
    *You get these inside: The Essence of Eranikus
    +Ready to enter The Temple of Atal'Hakkar
step
    #completewith inside1
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Along the way in The Temple of Atal'Hakkar|r
    >>Kill |cRXP_ENEMY_Murk Worm|r, |cRXP_ENEMY_Saturated Ooze|r or |cRXP_ENEMY_Deep Lurker|r. Loot 5 |cRXP_LOOT_Atal'ai Haze|r (Haze of Evil)
    .complete -4143,1
    .mob Murk Worm
    .mob Saturated Ooze
    .mob Deep Lurker
    .isOnQuest 4143
step
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Enter The Temple of Atal'Hakkar with a group|r
    >>Click |cRXP_PICK_Altar of Hakkar|r
    .turnin -3446 >>Turn in Into the Depths
step << Druid
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>Click the statues around the circle in this order: south, north, southwest, southeast, northwest, northeast. Atal'alarion shows up, and so does the Idol of Hakkar
    >>Kill |cRXP_ENEMY_Atal'alarion|r. Loot |cRXP_LOOT_Putrid Vine|r (A Better Ingredient)
    .complete -9053,1
    .mob Atal'alarion
    .isOnQuest 9053
step
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>Click the statues around the circle in this order: south, north, southwest, southeast, northwest, northeast. Atal'alarion shows up, and so does the Idol of Hakkar
    >>Click |cRXP_PICK_Idol of Hakkar|r
    .turnin -3447 >>Turn in Secret of the Circle
step << Dwarf Paladin/Human Paladin
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>Kill |cRXP_ENEMY_Gasher|r or |cRXP_ENEMY_Zul'Lor|r. Loot |cRXP_LOOT_Amber Voodoo Feather|r (Forging the Mightstone)
    >>Kill |cRXP_ENEMY_Hukku|r or |cRXP_ENEMY_Mijan|r. Loot |cRXP_LOOT_Blue Voodoo Feather|r (Forging the Mightstone)
    >>Kill |cRXP_ENEMY_Zolo|r or |cRXP_ENEMY_Loro|r. Loot |cRXP_LOOT_Green Voodoo Feather|r (Forging the Mightstone)
    .complete -8418,1
    .complete -8418,2
    .complete -8418,3
    .mob Gasher
    .mob Zul'Lor
    .mob Hukku
    .mob Mijan
    .mob Zolo
    .mob Loro
    .isOnQuest 8418
step << Warlock
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>Kill |cRXP_ENEMY_Gasher|r or |cRXP_ENEMY_Zul'Lor|r. Loot |cRXP_LOOT_Amber Voodoo Feather|r (Trolls of a Feather)
    >>Kill |cRXP_ENEMY_Hukku|r or |cRXP_ENEMY_Mijan|r. Loot |cRXP_LOOT_Blue Voodoo Feather|r (Trolls of a Feather)
    >>Kill |cRXP_ENEMY_Zolo|r or |cRXP_ENEMY_Loro|r. Loot |cRXP_LOOT_Green Voodoo Feather|r (Trolls of a Feather)
    .complete -8422,1
    .complete -8422,2
    .complete -8422,3
    .mob Gasher
    .mob Zul'Lor
    .mob Hukku
    .mob Mijan
    .mob Zolo
    .mob Loro
    .isOnQuest 8422
step << Warrior
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>Kill |cRXP_ENEMY_Gasher|r or |cRXP_ENEMY_Zul'Lor|r. Loot |cRXP_LOOT_Amber Voodoo Feather|r (Voodoo Feathers)
    >>Kill |cRXP_ENEMY_Hukku|r or |cRXP_ENEMY_Mijan|r. Loot |cRXP_LOOT_Blue Voodoo Feather|r (Voodoo Feathers)
    >>Kill |cRXP_ENEMY_Zolo|r or |cRXP_ENEMY_Loro|r. Loot |cRXP_LOOT_Green Voodoo Feather|r (Voodoo Feathers)
    .complete -8425,1
    .complete -8425,2
    .complete -8425,3
    .mob Gasher
    .mob Zul'Lor
    .mob Hukku
    .mob Mijan
    .mob Zolo
    .mob Loro
    .isOnQuest 8425
step
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>Use the |cRXP_LOOT_Egg of Hakkar|r in the Sanctum of the Fallen God. Kill the |cRXP_ENEMY_Hakkari Bloodkeepers|r and put out the four Eternal Flames with their |cRXP_LOOT_Hakkari Blood|r. Then kill the |cRXP_ENEMY_Avatar of Hakkar|r and use his |cRXP_LOOT_Essence of Hakkar|r on the egg (The God Hakkar)
    .complete -3528,1
    .use 10465
    .isOnQuest 3528
step
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>The way to him opens once the six trolls on the balconies are dead: Gasher, Zul'Lor, Hukku, Mijan, Zolo and Loro
    >>Kill |cRXP_ENEMY_Jammal'an the Prophet|r. Loot |cRXP_LOOT_Head of Jammal'an|r (Jammal'an the Prophet)
    .complete -1446,1
    .mob Jammal'an the Prophet
    .isOnQuest 1446
step << Hunter
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>Kill |cRXP_ENEMY_Morphaz|r. Loot |cRXP_LOOT_Tooth of Morphaz|r (The Green Drake)
    .complete -8232,1
    .mob Morphaz
    .isOnQuest 8232
step << Rogue
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>Kill |cRXP_ENEMY_Morphaz|r. Loot |cRXP_LOOT_Azure Key|r (The Azure Key)
    .complete -8236,1
    .mob Morphaz
    .isOnQuest 8236
step << Mage
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>Kill |cRXP_ENEMY_Morphaz|r. Loot |cRXP_LOOT_Arcane Shard|r (Destroy Morphaz)
    .complete -8253,1
    .mob Morphaz
    .isOnQuest 8253
step << Priest
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>Kill |cRXP_ENEMY_Morphaz|r. Loot |cRXP_LOOT_Blood of Morphaz|r (Blood of Morphaz)
    .complete -8257,1
    .mob Morphaz
    .isOnQuest 8257
step
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>Kill |cRXP_ENEMY_Shade of Eranikus|r (elite, bring help) until you get |cRXP_LOOT_Essence of Eranikus|r, then use it to start the quest
    .mob Shade of Eranikus
    .collect 10454,1,3373
    .use 10454
    .accept 3373 >>Accept The Essence of Eranikus (level 48)
step
    #label inside1
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>Click |cRXP_PICK_Essence Font|r
    .turnin -3373 >>Turn in The Essence of Eranikus
step
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Before you leave The Temple of Atal'Hakkar: get what is still missing|r
    >>Kill |cRXP_ENEMY_Murk Worm|r, |cRXP_ENEMY_Saturated Ooze|r or |cRXP_ENEMY_Deep Lurker|r. Loot 5 |cRXP_LOOT_Atal'ai Haze|r (Haze of Evil)
    .complete -4143,1
    .mob Murk Worm
    .mob Saturated Ooze
    .mob Deep Lurker
    .isOnQuest 4143
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin -8425 >>Turn in Voodoo Feathers << Warrior
    .target Fallen Hero of the Horde
step
    .goto Stormwind City,69.45,40.40
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Brohann Caskbelly|r
    .turnin -1475 >>Turn in Into The Temple of Atal'Hakkar
    .target Brohann Caskbelly
step
    #label travel32
    .goto The Hinterlands,33.75,75.21
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Aerie Peak, The Hinterlands|r
    >>Talk to |cRXP_FRIENDLY_Atal'ai Exile|r
    .turnin -1446 >>Turn in Jammal'an the Prophet
    .target Atal'ai Exile
step << Rogue
    #completewith travel33
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Rogue
    #label travel33
    .goto Alterac Mountains,86.02,78.88
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Aerie Peak, The Hinterlands|r
    >>Talk to |cRXP_FRIENDLY_Lord Jorach Ravenholdt|r at Ravenholdt Manor, upstairs
    .turnin -8236 >>Turn in The Azure Key << Rogue
    .target Lord Jorach Ravenholdt
step << Dwarf Paladin/Human Paladin
    #completewith travel34
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    #label travel34
    .goto Western Plaguelands,42.70,84.03
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r at Chillwind Camp
    .turnin -8418 >>Turn in Forging the Mightstone << Dwarf Paladin/Human Paladin
    .target Commander Ashlam Valorfist
step
    #completewith travel35
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    .goto Felwood,41.36,45.02
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Talonbranch Glade, Felwood|r
    >>Talk to |cRXP_FRIENDLY_Impsy|r
    .turnin -8422 >>Turn in Trolls of a Feather << Warlock
    .target Impsy
step << Priest
    .goto Felwood,51.21,82.11
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Astranaar, Ashenvale|r
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r in the Emerald Sanctuary
    .turnin -8257 >>Turn in Blood of Morphaz << Priest
    .target Greta Mosshoof
step << Mage
    .goto Azshara,29.25,40.21
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Talrendis Point, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .turnin -8253 >>Turn in Destroy Morphaz << Mage
    .target Archmage Xylem
step << Hunter
    .goto Azshara,42.40,42.62
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Talrendis Point, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .turnin -8232 >>Turn in The Green Drake << Hunter
    .target Ogtinc
step
    .goto Tanaris,66.99,22.36
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .turnin -3528 >>Turn in The God Hakkar
    .target Yeh'kinya
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Next stop: |cRXP_PICK_Un'Goro Crater|r
    >>Nearest flight point: |cRXP_PICK_Marshal's Refuge, Un'Goro Crater|r
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin -9053 >>Turn in A Better Ingredient << Druid
    .target Torwa Pathfinder
step
    #label travel35
    .goto Un'Goro Crater,42.94,9.64
    >>Next stop: |cRXP_PICK_Un'Goro Crater|r
    >>Nearest flight point: |cRXP_PICK_Marshal's Refuge, Un'Goro Crater|r
    >>Talk to |cRXP_FRIENDLY_Muigin|r at Marshal's Refuge
    .turnin -4143 >>Turn in Haze of Evil
    .target Muigin
]])

-- Source: guides/alliance/dungeons/46_Alcaz_Prison_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 41-50
<< Alliance
#name 46 Alcaz Prison quests (A)
#displayname Alcaz Prison (from level 46)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Alterac Mountains,15.30,73.93
    >>Start in: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>|cRXP_WARN_The quests for Alcaz Prison, and those before them, open between level 46 and 48. This guide picks them all up before you go in, so at level 48 one trip does the most|r
    +Start collecting the quests
step
    .goto Alterac Mountains,15.30,73.93
    >>Talk to |cRXP_FRIENDLY_Archmage Lan'dalock|r in the City of Dalaran
    .accept 96772 >>Accept The Dragon's Journal
    .target Archmage Lan'dalock
step
    #label travel1
    .goto Stormwind City,78.31,70.74
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Master Mathias Shaw|r upstairs at the barracks
    .accept 95194 >>Accept Our Man in Theramore (level 48)
    .target Master Mathias Shaw
step
    #completewith travel2
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Dustwallow Marsh,66.21,45.08
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r or do what the quest asks there (Our Man in Theramore)
    .complete -95194,1
    .target Sully McCleary
    .isOnQuest 95194
step
    .goto Dustwallow Marsh,66.21,45.08
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r in Theramore, in or next to the inn
    .turnin -95194 >>Turn in Our Man in Theramore
    .target Sully McCleary
step
    .goto Dustwallow Marsh,66.21,45.08
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r in Theramore, in or next to the inn
    .accept 95196 >>Accept Watch Yer Back (level 48)
    .target Sully McCleary
    .isQuestTurnedIn 95194
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r again (Watch Yer Back)
    .complete -95196,1
    .target Sully McCleary
    .isOnQuest 95196
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .turnin -95196 >>Turn in Watch Yer Back
    .target Sully McCleary
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .accept 95198 >>Accept The Return of the King? (level 48)
    .target Sully McCleary
    .isQuestTurnedIn 95196
step
    .goto Dustwallow Marsh,66.34,49.44
    >>Go to |cRXP_PICK_Theramore Guard|r and do what the quest asks (The Return of the King?)
    .complete -95198,1
    .use 269000
    .target Theramore Guard
    .isOnQuest 95198
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .turnin -95198 >>Turn in The Return of the King?
    .target Sully McCleary
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .accept 95262 >>Accept The Secret Prison (level 48)
    .accept 96381 >>Accept A Bit of Wet Work (level 48)
    .target Sully McCleary
    .isQuestTurnedIn 95198
step
    .goto Dustwallow Marsh,75.27,14.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>|cRXP_WARN_Before you enter Alcaz Prison: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 96772,1 >>The Dragon's Journal
    .accept 95262,1 >>The Secret Prison
    .accept 96381,1 >>A Bit of Wet Work
    *You get these inside: Somber News, The Man in the Iron Chains, More Valuable Than Gold
    +Ready to enter Alcaz Prison
step
    #completewith inside2
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Along the way in Alcaz Prison|r
    >>Kill 15 |cRXP_ENEMY_Strashaz Soldier|r (A Bit of Wet Work)
    >>Kill 8 |cRXP_ENEMY_Strashaz Enchantress|r (A Bit of Wet Work)
    *A Bit of Wet Work has more parts after this
    +Done here
    .mob Strashaz Soldier
    .mob Strashaz Enchantress
    .isOnQuest 96381
step
    #completewith inside3
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Along the way in Alcaz Prison|r
    >>Talk to |cRXP_FRIENDLY_Mason Connery|r or do what the quest asks there (The Secret Prison)
    .complete -95262,2
    .target Mason Connery
    .isOnQuest 95262
step
    #completewith inside1
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_On the way in Alcaz Prison|r
    >>Kill |cRXP_ENEMY_Overseer Wrex|r: his keyring opens the gate to the next level
    +Done
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Enter Alcaz Prison with a group|r
    >>Talk to |cRXP_FRIENDLY_Mason Connery|r
    .accept 96335 >>Accept The Man in the Iron Chains (level 48)
    .target Mason Connery
step
    #label inside1
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Kill |cRXP_ENEMY_The Questioner|r. Loot |cRXP_LOOT_Ornate Shackle Key|r (The Man in the Iron Chains)
    .complete -96335,1
    .mob The Questioner
    .isOnQuest 96335
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Kill |cRXP_ENEMY_Tidemistress Ca'zass|r. Loot |cRXP_LOOT_Ca'zass's Head|r (A Bit of Wet Work)
    +A Bit of Wet Work: part 3 done
    .mob Tidemistress Ca'zass
    .isOnQuest 96381
step
    #label inside3
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Kill |cRXP_ENEMY_Blazeroar|r (The Secret Prison)
    >>Kill |cRXP_ENEMY_Blazeroar|r. Loot |cRXP_LOOT_Zarla's Journal|r (The Dragon's Journal)
    .complete -95262,1
    .complete -96772,1
    .mob Blazeroar
    .isOnQuest 95262,96772
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Talk to |cRXP_FRIENDLY_Mason Connery|r or do what the quest asks there (The Secret Prison)
    .complete -95262,2
    .target Mason Connery
    .isOnQuest 95262
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Click |cRXP_PICK_Perfumed Note|r
    .turnin -95262 >>Turn in The Secret Prison
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Click |cRXP_PICK_Perfumed Note|r
    .accept 95263 >>Accept Somber News (level 48)
    .isQuestTurnedIn 95262
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Talk to |cRXP_FRIENDLY_Mason Connery|r
    .turnin -96335 >>Turn in The Man in the Iron Chains
    .target Mason Connery
step
    #label inside2
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Talk to |cRXP_FRIENDLY_Mason Connery|r
    .accept 96337 >>Accept More Valuable Than Gold (level 48)
    .target Mason Connery
    .isQuestTurnedIn 96335
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Before you leave Alcaz Prison: get what is still missing|r
    >>Kill 15 |cRXP_ENEMY_Strashaz Soldier|r (A Bit of Wet Work)
    >>Kill 8 |cRXP_ENEMY_Strashaz Enchantress|r (A Bit of Wet Work)
    *A Bit of Wet Work also needs Tidemistress Ca'zass
    .complete -96381,1
    .complete -96381,2
    .complete -96381,3
    .mob Strashaz Soldier
    .mob Strashaz Enchantress
    .isOnQuest 96381
step
    #label travel2
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .turnin -95263 >>Turn in Somber News
    .turnin -96381 >>Turn in A Bit of Wet Work
    .target Sully McCleary
step
    #completewith travel3
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Westfall,43.37,67.83
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Sentinel Hill, Westfall|r
    >>Go to |cRXP_PICK_Loose Floorboard|r and do what the quest asks (More Valuable Than Gold)
    .complete -96337,1
    .use 274077
    .isOnQuest 96337
step
    .goto Westfall,43.42,67.88
    >>Click |cRXP_PICK_Connery's Trunk|r
    .turnin -96337 >>Turn in More Valuable Than Gold
step
    .goto Stormwind City,78.29,71.14
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Renzik "The Shiv"|r
    .accept 96377 >>Accept State Secrets (level 48)
    .target Renzik "The Shiv"
    .isQuestTurnedIn 96337
step
    .goto Stormwind City,78.29,71.14
    >>You already carry |cRXP_LOOT_Document Box|r (State Secrets)
    *The arrow points to your next stop
    .complete -96377,1
    .isOnQuest 96377
step
    .goto Stormwind City,78.29,71.14
    >>Talk to |cRXP_FRIENDLY_Renzik "The Shiv"|r
    .turnin -96377 >>Turn in State Secrets
    .target Renzik "The Shiv"
step
    #label travel3
    .goto Alterac Mountains,15.30,73.93
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Archmage Lan'dalock|r in the City of Dalaran
    .turnin -96772 >>Turn in The Dragon's Journal
    .target Archmage Lan'dalock
]])

-- Source: guides/alliance/dungeons/47_Blackmaw_Hold_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 41-50
<< Alliance
#name 47 Blackmaw Hold quests (A)
#displayname Blackmaw Hold (from level 47)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Alterac Mountains,15.37,74.09
    >>Start in: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>|cRXP_WARN_The quests for Blackmaw Hold, and those before them, open between level 47 and 55. This guide picks them all up before you go in, so at level 55 one trip does the most|r
    +Start collecting the quests
step
    #label travel1
    .goto Alterac Mountains,15.37,74.09
    >>Talk to |cRXP_FRIENDLY_Archmage Timear|r in the City of Dalaran
    .accept 97173 >>Accept Blackmaw Magic (level 52)
    .target Archmage Timear
step
    #completewith travel2
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Azshara,11.81,78.36
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Talrendis Point, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Commander Truesong|r at Talrendis Point
    .accept 92345 >>Accept Beneath Nordrassil
    .target Commander Truesong
step
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 92069 >>Accept Claws That Rend, Tusks that Gore
    .target Ogtinc
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r at the Ruins of Eldarath
    .accept 86746 >>Accept The Legashi Threat
    .accept 97327 >>Accept Blackmaw Pouches (level 55)
    .target Ekkal
step
    .goto Azshara,58.46,20.90
    >>Kill 5 |cRXP_ENEMY_Legashi Satyr|r (The Legashi Threat)
    >>Kill 5 |cRXP_ENEMY_Legashi Hellcaller|r (The Legashi Threat)
    >>Kill 5 |cRXP_ENEMY_Legashi Rogue|r (The Legashi Threat)
    .complete -86746,1
    .complete -86746,3
    .complete -86746,2
    .mob Legashi Satyr
    .mob Legashi Hellcaller
    .mob Legashi Rogue
    .isOnQuest 86746
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r at the Ruins of Eldarath
    .turnin -86746 >>Turn in The Legashi Threat
    .target Ekkal
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r at the Ruins of Eldarath
    .accept 86752 >>Accept Report to Rageroar
    .target Ekkal
    .isQuestTurnedIn 86746
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r at Ursolan
    .turnin -86752 >>Turn in Report to Rageroar
    .target Gatekeeper Rageroar
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r at Ursolan
    .accept 86791 >>Accept Missing Blackmaw Scouts
    .target Gatekeeper Rageroar
    .isQuestTurnedIn 86752
step
    .goto Azshara,63.01,21.43
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .turnin -86791 >>Turn in Missing Blackmaw Scouts
    .target Korsa
step
    .goto Azshara,63.01,21.43
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .accept 86777 >>Accept Master Feardred
    .accept 86792 >>Accept Thinning Their Forces
    .target Korsa
    .isQuestTurnedIn 86791
step
    .goto Azshara,64.28,17.73
    >>Kill 6 |cRXP_ENEMY_Legashi Hellraiser|r (Thinning Their Forces)
    >>Kill 4 |cRXP_ENEMY_Legashi Soulstealer|r (Thinning Their Forces)
    >>Kill 2 |cRXP_ENEMY_Legashi Blackguard|r (Thinning Their Forces)
    .complete -86792,1
    .complete -86792,2
    .complete -86792,3
    .mob Legashi Hellraiser
    .mob Legashi Soulstealer
    .mob Legashi Blackguard
    .isOnQuest 86792
step
    .goto Azshara,61.72,25.42
    >>Kill |cRXP_ENEMY_Master Feardred|r. Loot |cRXP_LOOT_Feardred's Amulet|r (Master Feardred)
    .complete -86777,1
    .mob Master Feardred
    .isOnQuest 86777
step
    .goto Azshara,63.01,21.43
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .turnin -86792 >>Turn in Thinning Their Forces
    .turnin -86777 >>Turn in Master Feardred
    .target Korsa
step
    .goto Azshara,63.01,21.43
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .accept 86797 >>Accept Return to Rageroar
    .target Korsa
    .isQuestTurnedIn 86777
    .isQuestTurnedIn 86792
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r at Ursolan
    .turnin -86797 >>Turn in Return to Rageroar
    .target Gatekeeper Rageroar
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r at Ursolan
    .accept 86798 >>Accept Timbermaw Reinforcements
    .target Gatekeeper Rageroar
    .isQuestTurnedIn 86797
step
    .goto Felwood,65.18,2.68
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Talonbranch Glade, Felwood|r
    >>Talk to |cRXP_FRIENDLY_Gorn One Eye|r at Timbermaw Hold
    .turnin -86798 >>Turn in Timbermaw Reinforcements
    .target Gorn One Eye
step
    .goto Felwood,65.18,2.68
    >>Talk to |cRXP_FRIENDLY_Gorn One Eye|r at Timbermaw Hold
    .accept 87346 >>Accept Chieftain Bloodmaw
    .target Gorn One Eye
    .isQuestTurnedIn 86798
step
    .goto Felwood,62.75,7.74
    >>Kill |cRXP_ENEMY_Chieftain Bloodmaw|r. Loot |cRXP_LOOT_Bloodmaw's Basher|r (Chieftain Bloodmaw)
    .complete -87346,1
    .mob Chieftain Bloodmaw
    .isOnQuest 87346
step
    .goto Felwood,65.18,2.68
    >>Talk to |cRXP_FRIENDLY_Gorn One Eye|r at Timbermaw Hold
    .turnin -87346 >>Turn in Chieftain Bloodmaw
    .target Gorn One Eye
step
    .goto Felwood,65.18,2.68
    >>Talk to |cRXP_FRIENDLY_Gorn One Eye|r at Timbermaw Hold
    .accept 86814 >>Accept Blackmaw Counter-Offensive
    .target Gorn One Eye
    .isQuestTurnedIn 87346
step
    .goto Darnassus,35.37,8.40
    >>Next stop: |cRXP_PICK_Darnassus|r
    >>Nearest flight point: |cRXP_PICK_Rut'theran Village, Teldrassil|r
    >>Talk to |cRXP_FRIENDLY_Mathrengyl Bearwalker|r on the middle floor of the tree in the Cenarion Enclave
    .turnin -92345 >>Turn in Beneath Nordrassil
    .target Mathrengyl Bearwalker
step
    .goto Darnassus,35.37,8.40
    >>Talk to |cRXP_FRIENDLY_Mathrengyl Bearwalker|r on the middle floor of the tree in the Cenarion Enclave
    .accept 92344 >>Accept Get to the Roots of It
    .target Mathrengyl Bearwalker
    .isQuestTurnedIn 92345
step
    .goto Azshara,66.75,18.80
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Talrendis Point, Azshara|r
    >>Go to |cRXP_PICK_Prince Halanox|r and do what the quest asks (Blackmaw Counter-Offensive)
    .complete -86814,1
    .use 235518
    .target Prince Halanox
    .isOnQuest 86814
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r at Ursolan
    .turnin -86814 >>Turn in Blackmaw Counter-Offensive
    .target Gatekeeper Rageroar
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r at Ursolan
    .accept 92065 >>Accept Blackmaw Reclamation
    .target Gatekeeper Rageroar
    .isQuestTurnedIn 86814
step
    .goto Azshara,41.31,20.10
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Talrendis Point, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Nok|r at Ursolan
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
    >>|cRXP_WARN_You now have every quest for Blackmaw Hold that starts outside. If one isn't ticked, go back and get it|r
    .accept 92344,1 >>Get to the Roots of It
    .accept 92069,1 >>Claws That Rend, Tusks that Gore
    .accept 92066,1 >>The Twin Bears
    .accept 92070,1 >>A Lost Memento
    .accept 92065,1 >>Blackmaw Reclamation
    .accept 97173,1 >>Blackmaw Magic
    .accept 97327,1 >>Blackmaw Pouches
    *Next, outside the instance: A Lost Memento, Blackmaw Pouches
    +I have all the quests for Blackmaw Hold
step
    .goto Azshara,35.80,26.50
    >>You already carry |cRXP_LOOT_Feathered Charm Necklace|r (A Lost Memento)
    *The arrow points to your next stop
    .complete -92070,1
    .isOnQuest 92070
step
    .goto Azshara,35.80,26.50
    >>In Blackmaw Hold: Kill |cRXP_ENEMY_Legashi Slayer|r, |cRXP_ENEMY_Blackmaw Headhunter|r or |cRXP_ENEMY_Legashi Satyr|r (elite, bring help). Loot 5 |cRXP_LOOT_Blackmaw Pouch|r (Blackmaw Pouches)
    *Blackmaw Pouches: outside the instance, before you go in. There is more of it inside
    .complete -97327,1
    .mob Legashi Slayer
    .mob Blackmaw Headhunter
    .mob Legashi Satyr
    .isOnQuest 97327
step
    .goto Azshara,38.58,33.22
    >>|cRXP_WARN_Before you enter Blackmaw Hold: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 92344,1 >>Get to the Roots of It
    .accept 92069,1 >>Claws That Rend, Tusks that Gore
    .accept 92066,1 >>The Twin Bears
    .accept 92070,1 >>A Lost Memento
    .accept 92065,1 >>Blackmaw Reclamation
    .accept 97173,1 >>Blackmaw Magic
    .accept 97327,1 >>Blackmaw Pouches
    +Ready to enter Blackmaw Hold
step
    #completewith inside1
    .goto Azshara,38.58,33.22
    >>|cRXP_WARN_Along the way in Blackmaw Hold|r
    >>Open |cRXP_PICK_Totem of Ursoc|r. Loot |cRXP_LOOT_Totem of Ursoc|r (The Twin Bears)
    >>Open |cRXP_PICK_Totem of Ursol|r. Loot |cRXP_LOOT_Totem of Ursol|r (The Twin Bears)
    >>Open |cRXP_PICK_Nordrassil Root Cap|r. Loot 10 |cRXP_LOOT_Nordrassil Root Cap|r (Get to the Roots of It)
    .complete -92066,1
    .complete -92066,2
    .complete -92344,1
    .isOnQuest 92066,92344
step
    .goto Azshara,38.58,33.22
    >>|cRXP_WARN_Enter Blackmaw Hold with a group|r
    >>Kill |cRXP_ENEMY_Bonesnout the Unbroken|r. Loot |cRXP_LOOT_Tusks of the Unbroken|r (Claws That Rend, Tusks that Gore)
    .complete -92069,2
    .mob Bonesnout the Unbroken
    .isOnQuest 92069
step
    .goto Azshara,38.58,33.22
    >>|cRXP_WARN_Still inside Blackmaw Hold|r
    >>Kill |cRXP_ENEMY_Withermaw|r. Loot |cRXP_LOOT_Claws of the Great Bear|r (Claws That Rend, Tusks that Gore)
    .complete -92069,1
    .mob Withermaw
    .isOnQuest 92069
step
    .goto Azshara,38.58,33.22
    >>|cRXP_WARN_Still inside Blackmaw Hold|r
    >>Kill |cRXP_ENEMY_Elder Shaman Bloodmane|r. Loot |cRXP_LOOT_Blackmaw Ritual Totem|r (Blackmaw Magic)
    .complete -97173,1
    .mob Elder Shaman Bloodmane
    .isOnQuest 97173
step
    #label inside1
    .goto Azshara,38.58,33.22
    >>|cRXP_WARN_Still inside Blackmaw Hold|r
    >>Kill |cRXP_ENEMY_Varrox Bleakhoof|r. Loot |cRXP_LOOT_Head of Varrox Bleakhoof|r (Blackmaw Reclamation)
    .complete -92065,1
    .mob Varrox Bleakhoof
    .isOnQuest 92065
step
    .goto Azshara,38.58,33.22
    >>|cRXP_WARN_Before you leave Blackmaw Hold: get what is still missing|r
    >>Open |cRXP_PICK_Totem of Ursoc|r. Loot |cRXP_LOOT_Totem of Ursoc|r (The Twin Bears)
    >>Open |cRXP_PICK_Totem of Ursol|r. Loot |cRXP_LOOT_Totem of Ursol|r (The Twin Bears)
    >>Open |cRXP_PICK_Nordrassil Root Cap|r. Loot 10 |cRXP_LOOT_Nordrassil Root Cap|r (Get to the Roots of It)
    .complete -92066,1
    .complete -92066,2
    .complete -92344,1
    .isOnQuest 92066,92344
step
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .turnin -92069 >>Turn in Claws That Rend, Tusks that Gore
    .target Ogtinc
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r at the Ruins of Eldarath
    .turnin -97327 >>Turn in Blackmaw Pouches
    .target Ekkal
step
    .goto Azshara,41.31,20.10
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Nok|r at Ursolan
    .turnin -92066 >>Turn in The Twin Bears
    .target Lorekeeper Nok
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r at Ursolan
    .turnin -92065 >>Turn in Blackmaw Reclamation
    .target Gatekeeper Rageroar
step
    .goto Azshara,43.17,18.09
    >>Talk to |cRXP_FRIENDLY_Unele|r
    .turnin -92070 >>Turn in A Lost Memento
    .target Unele
step
    #label travel2
    .goto Darnassus,35.37,8.40
    >>Next stop: |cRXP_PICK_Darnassus|r
    >>Nearest flight point: |cRXP_PICK_Rut'theran Village, Teldrassil|r
    >>Talk to |cRXP_FRIENDLY_Mathrengyl Bearwalker|r on the middle floor of the tree in the Cenarion Enclave
    .turnin -92344 >>Turn in Get to the Roots of It
    .target Mathrengyl Bearwalker
step
    #completewith travel3
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    #label travel3
    .goto Alterac Mountains,15.37,74.09
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Archmage Timear|r in the City of Dalaran
    .turnin -97173 >>Turn in Blackmaw Magic
    .target Archmage Timear
]])

-- Source: guides/alliance/dungeons/48_Blackrock_Depths_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 41-50
<< Alliance
#name 48 Blackrock Depths quests (A)
#displayname Blackrock Depths (from level 48)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Ironforge,38.37,55.31
    >>Start in: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>|cRXP_WARN_The quests for Blackrock Depths, and those before them, open between level 48 and 52. This guide picks them all up before you go in, so at level 52 one trip does the most|r
    *Bring 4 Gromsblood for The Love Potion
    +Start collecting the quests
step
    .goto Ironforge,38.37,55.31
    >>Talk to |cRXP_FRIENDLY_Royal Historian Archesonus|r
    .accept 3702 >>Accept The Smoldering Ruins of Thaurissan (level 50)
    .target Royal Historian Archesonus
step
    .goto Ironforge,38.37,55.31
    >>Talk to |cRXP_FRIENDLY_Royal Historian Archesonus|r again (The Smoldering Ruins of Thaurissan)
    .complete -3702,1
    .target Royal Historian Archesonus
    .isOnQuest 3702
step
    .goto Ironforge,38.37,55.31
    >>Talk to |cRXP_FRIENDLY_Royal Historian Archesonus|r
    .turnin -3702 >>Turn in The Smoldering Ruins of Thaurissan
    .target Royal Historian Archesonus
step
    .goto Ironforge,38.37,55.31
    >>Talk to |cRXP_FRIENDLY_Royal Historian Archesonus|r
    .accept 3701 >>Accept The Smoldering Ruins of Thaurissan (level 50)
    .target Royal Historian Archesonus
    .isQuestTurnedIn 3702
step
    .goto Searing Gorge,39.06,38.99
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3441 >>Accept Divine Retribution
    .target Velarok Windblade
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r again (Divine Retribution)
    .complete -3441,1
    .target Velarok Windblade
    .isOnQuest 3441
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin -3441 >>Turn in Divine Retribution
    .target Velarok Windblade
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3442 >>Accept The Flawless Flame
    .target Velarok Windblade
    .isQuestTurnedIn 3441
step
    .goto Searing Gorge,52.24,50.37
    >>Kill |cRXP_ENEMY_Magma Elemental|r or |cRXP_ENEMY_Blazing Elemental|r. Loot 4 |cRXP_LOOT_Heart of Flame|r (The Flawless Flame)
    >>Kill |cRXP_ENEMY_Heavy War Golem|r or |cRXP_ENEMY_Magma Elemental|r. Loot 4 |cRXP_LOOT_Golem Oil|r (The Flawless Flame)
    .complete -3442,1
    .complete -3442,2
    .mob Magma Elemental
    .mob Blazing Elemental
    .mob Heavy War Golem
    .isOnQuest 3442
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin -3442 >>Turn in The Flawless Flame
    .target Velarok Windblade
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3443 >>Accept Forging the Shaft
    .target Velarok Windblade
    .isQuestTurnedIn 3442
step
    .goto Searing Gorge,40.01,48.33
    >>Kill |cRXP_ENEMY_Slave Worker|r, |cRXP_ENEMY_Dark Iron Slaver|r or |cRXP_ENEMY_Dark Iron Taskmaster|r. Loot 8 |cRXP_LOOT_Thorium Plated Dagger|r (Forging the Shaft)
    .complete -3443,1
    .mob Slave Worker
    .mob Dark Iron Slaver
    .mob Dark Iron Taskmaster
    .isOnQuest 3443
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin -3443 >>Turn in Forging the Shaft
    .target Velarok Windblade
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3452 >>Accept The Flame's Casing
    .target Velarok Windblade
    .isQuestTurnedIn 3443
step
    .goto Searing Gorge,26.08,26.13
    >>Kill |cRXP_ENEMY_Twilight Fire Guard|r, |cRXP_ENEMY_Twilight Geomancer|r or |cRXP_ENEMY_Twilight Dark Shaman|r (elite, bring help). Loot |cRXP_LOOT_Symbol of Ragnaros|r (The Flame's Casing)
    .complete -3452,1
    .mob Twilight Fire Guard
    .mob Twilight Geomancer
    .mob Twilight Dark Shaman
    .isOnQuest 3452
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin -3452 >>Turn in The Flame's Casing
    .target Velarok Windblade
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3453 >>Accept The Torch of Retribution
    .target Velarok Windblade
    .isQuestTurnedIn 3452
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r again (The Torch of Retribution)
    .complete -3453,1
    .target Velarok Windblade
    .isOnQuest 3453
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin -3453 >>Turn in The Torch of Retribution
    .target Velarok Windblade
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3454 >>Accept The Torch of Retribution
    .target Velarok Windblade
    .isQuestTurnedIn 3453
step
    .goto Searing Gorge,39.06,39.07
    >>Click |cRXP_PICK_Torch of Retribution|r
    .turnin -3454 >>Turn in The Torch of Retribution
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3462 >>Accept Squire Maltrake
    .target Velarok Windblade
    .isQuestTurnedIn 3454
step
    .goto Searing Gorge,39.17,39.00
    >>Talk to |cRXP_FRIENDLY_Squire Maltrake|r
    .turnin -3462 >>Turn in Squire Maltrake
    .target Squire Maltrake
step
    .goto Searing Gorge,39.17,39.00
    >>Talk to |cRXP_FRIENDLY_Squire Maltrake|r
    .accept 3463 >>Accept Set Them Ablaze!
    .target Squire Maltrake
    .isQuestTurnedIn 3462
step
    .goto Searing Gorge,33.30,54.48
    >>Go to |cRXP_PICK_Sentry Brazier|r and do what the quest asks (Set Them Ablaze!)
    .complete -3463,4
    .use 10515
    .isOnQuest 3463
step
    .goto Searing Gorge,35.67,60.68
    >>Go to |cRXP_PICK_Sentry Brazier|r and do what the quest asks (Set Them Ablaze!)
    .complete -3463,1
    .use 10515
    .isOnQuest 3463
step
    .goto Searing Gorge,44.03,60.91
    >>Go to |cRXP_PICK_Sentry Brazier|r and do what the quest asks (Set Them Ablaze!)
    .complete -3463,2
    .use 10515
    .isOnQuest 3463
step
    .goto Searing Gorge,50.07,54.74
    >>Go to |cRXP_PICK_Sentry Brazier|r and do what the quest asks (Set Them Ablaze!)
    .complete -3463,3
    .use 10515
    .isOnQuest 3463
step
    .goto Searing Gorge,39.17,39.00
    >>Talk to |cRXP_FRIENDLY_Squire Maltrake|r
    .turnin -3463 >>Turn in Set Them Ablaze!
    .target Squire Maltrake
step
    .goto Searing Gorge,38.85,38.99
    >>Click |cRXP_PICK_Hoard of the Black Dragonflight|r
    .accept 3481 >>Accept Trinkets...
    .isQuestTurnedIn 3463
step
    .goto Searing Gorge,38.85,38.99
    >>Click |cRXP_PICK_Hoard of the Black Dragonflight|r
    .turnin -3481 >>Turn in Trinkets...
step
    .goto Burning Steppes,66.06,21.95
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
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
    >>Kill 4 |cRXP_ENEMY_Black Wyrmkin|r (elite, bring help) (Dragonkin Menace)
    .complete -4182,3
    .mob Black Wyrmkin
    .isOnQuest 4182
step
    .goto Burning Steppes,84.90,28.47
    >>Kill |cRXP_ENEMY_Black Drake|r (elite, bring help) (Dragonkin Menace)
    >>Kill 10 |cRXP_ENEMY_Black Dragonspawn|r (elite, bring help) (Dragonkin Menace)
    .complete -4182,4
    .complete -4182,2
    .mob Black Drake
    .mob Black Dragonspawn
    .isOnQuest 4182
step
    .goto Burning Steppes,95.09,31.56
    >>Talk to |cRXP_FRIENDLY_Cyrus Therepentous|r
    .accept 4022 >>Accept A Taste of Flame (level 52)
    .target Cyrus Therepentous
    .isQuestTurnedIn 3481
step
    .goto Burning Steppes,95.09,31.56
    >>Go to |cRXP_PICK_Cyrus Therepentous|r and do what the quest asks (A Taste of Flame)
    >>Kill |cRXP_ENEMY_Frenzied Black Drake|r (elite, bring help). Loot |cRXP_LOOT_Black Dragonflight Molt|r (A Taste of Flame)
    .complete -4022,1
    .complete -4022,2
    .mob Frenzied Black Drake
    .target Cyrus Therepentous
    .isOnQuest 4022
step
    .goto Burning Steppes,95.09,31.56
    >>Talk to |cRXP_FRIENDLY_Cyrus Therepentous|r
    .turnin -4022 >>Turn in A Taste of Flame
    .target Cyrus Therepentous
step
    .goto Burning Steppes,95.09,31.56
    >>Talk to |cRXP_FRIENDLY_Cyrus Therepentous|r
    .accept 4024 >>Accept A Taste of Flame (level 52)
    .target Cyrus Therepentous
    .isQuestTurnedIn 4022,4023
step
    .goto Burning Steppes,91.86,38.48
    >>Kill 15 |cRXP_ENEMY_Black Broodling|r (Dragonkin Menace)
    .complete -4182,1
    .mob Black Broodling
    .isOnQuest 4182
step
    .goto Burning Steppes,85.82,68.95
    >>Talk to |cRXP_FRIENDLY_Helendis Riverhorn|r
    .turnin -4182 >>Turn in Dragonkin Menace
    .target Helendis Riverhorn
step
    .goto Burning Steppes,85.82,68.95
    >>Talk to |cRXP_FRIENDLY_Helendis Riverhorn|r
    .accept 4183 >>Accept The True Masters
    .target Helendis Riverhorn
    .isQuestTurnedIn 4182
step
    .goto Burning Steppes,85.41,70.06
    >>Talk to |cRXP_FRIENDLY_Jalinda Sprig|r
    .accept 4262 >>Accept Overmaster Pyron
    .target Jalinda Sprig
step
    .goto Redridge Mountains,24.90,44.45
    >>Next stop: |cRXP_PICK_Redridge Mountains|r
    >>Nearest flight point: |cRXP_PICK_Lakeshire, Redridge Mountains|r
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r in Lakeshire
    .turnin -4183 >>Turn in The True Masters
    .target Magistrate Solomon
step
    .goto Redridge Mountains,24.90,44.45
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r in Lakeshire
    .accept 4184 >>Accept The True Masters
    .target Magistrate Solomon
    .isQuestTurnedIn 4183
step
    .goto Burning Steppes,28.96,28.93
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>He is a ghost: you only see him while you are dead. Die close by and talk to him before you go back to your body
    >>Talk to |cRXP_FRIENDLY_Franclorn Forgewright|r
    .accept 3801 >>Accept Dark Iron Legacy
    .target Franclorn Forgewright
step
    .goto Burning Steppes,28.96,28.93
    >>He is a ghost: you only see him while you are dead. Die close by and talk to him before you go back to your body
    >>Talk to |cRXP_FRIENDLY_Franclorn Forgewright|r
    .turnin -3801 >>Turn in Dark Iron Legacy
    .target Franclorn Forgewright
step
    .goto Burning Steppes,28.96,28.93
    >>He is a ghost: you only see him while you are dead. Die close by and talk to him before you go back to your body
    >>Talk to |cRXP_FRIENDLY_Franclorn Forgewright|r
    .accept 3802 >>Accept Dark Iron Legacy
    .target Franclorn Forgewright
    .isQuestTurnedIn 3801
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>At the quarry: Kill |cRXP_ENEMY_Overmaster Pyron|r (elite, bring help) (Overmaster Pyron)
    .complete -4262,1
    .mob Overmaster Pyron
    .isOnQuest 4262
step
    .goto Stormwind City,80.21,38.35
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r in Stormwind Keep
    .turnin -4184 >>Turn in The True Masters
    .target Highlord Bolvar Fordragon
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r in Stormwind Keep
    .accept 4185 >>Accept The True Masters
    .target Highlord Bolvar Fordragon
    .isQuestTurnedIn 4184
step
    .goto Stormwind City,80.10,38.17
    >>Talk to |cRXP_FRIENDLY_Lady Katrana Prestor|r or do what the quest asks there (The True Masters)
    .complete -4185,1
    .target Lady Katrana Prestor
    .isOnQuest 4185
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r in Stormwind Keep
    .turnin -4185 >>Turn in The True Masters
    .target Highlord Bolvar Fordragon
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r in Stormwind Keep
    .accept 4186 >>Accept The True Masters
    .target Highlord Bolvar Fordragon
    .isQuestTurnedIn 4185
step
    .goto Redridge Mountains,24.90,44.45
    >>Next stop: |cRXP_PICK_Redridge Mountains|r
    >>Nearest flight point: |cRXP_PICK_Lakeshire, Redridge Mountains|r
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r in Lakeshire
    .turnin -4186 >>Turn in The True Masters
    .target Magistrate Solomon
step
    .goto Redridge Mountains,24.90,44.45
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r in Lakeshire
    .accept 4223 >>Accept The True Masters
    .target Magistrate Solomon
    .isQuestTurnedIn 4186
step
    .goto Burning Steppes,85.41,70.06
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Jalinda Sprig|r
    .turnin -4262 >>Turn in Overmaster Pyron
    .target Jalinda Sprig
step
    .goto Burning Steppes,85.41,70.06
    >>Talk to |cRXP_FRIENDLY_Jalinda Sprig|r
    .accept 4263 >>Accept Incendius!
    .target Jalinda Sprig
    .isQuestTurnedIn 4262
step
    .goto Burning Steppes,84.74,69.02
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -4223 >>Turn in The True Masters
    .target Marshal Maxwell
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .accept 4224 >>Accept The True Masters
    .target Marshal Maxwell
    .isQuestTurnedIn 4223
step
    .goto Burning Steppes,84.56,68.68
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Oralius|r at Morgan's Vigil
    .accept 4286 >>Accept The Good Stuff (level 50)
    .target Oralius
step
    .goto Burning Steppes,65.15,23.91
    >>Talk to |cRXP_FRIENDLY_Maxwort Uberglint|r at Flame Crest
    .accept 4123 >>Accept The Heart of the Mountain (level 50)
    .target Maxwort Uberglint
step
    .goto Burning Steppes,65.01,23.76
    >>In a cave: Talk to |cRXP_FRIENDLY_Ragged John|r or do what the quest asks there (The True Masters)
    .complete -4224,1
    .target Ragged John
    .isOnQuest 4224
step
    .goto Burning Steppes,69.88,38.12
    >>Go to |cRXP_PICK_Thaurissan Relic|r and do what the quest asks (The Smoldering Ruins of Thaurissan)
    .complete -3701,1
    .isOnQuest 3701
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -4224 >>Turn in The True Masters
    .target Marshal Maxwell
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .accept 4241 >>Accept Marshal Windsor
    .target Marshal Maxwell
    .isQuestTurnedIn 4224
step
    .goto Ironforge,38.37,55.31
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Royal Historian Archesonus|r
    .turnin -3701 >>Turn in The Smoldering Ruins of Thaurissan
    .target Royal Historian Archesonus
step
    .goto Ironforge,39.09,56.20
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .accept 4341 >>Accept Kharan Mighthammer (level 50)
    .target King Magni Bronzebeard
    .isQuestTurnedIn 3701
step
    .goto Dun Morogh,46.83,52.36
    >>Next stop: |cRXP_PICK_Dun Morogh|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Ragnar Thunderbrew|r in Kharanos
    .accept 4126 >>Accept Hurley Blackbreath (level 50)
    .target Ragnar Thunderbrew
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Depths: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 3802,1 >>Dark Iron Legacy
    .accept 4136,1 >>Ribbly Screwspigot
    .accept 4241,1 >>Marshal Windsor
    .accept 4263,1 >>Incendius!
    .accept 4123,1 >>The Heart of the Mountain
    .accept 4126,1 >>Hurley Blackbreath
    .accept 4286,1 >>The Good Stuff
    .accept 4341,1 >>Kharan Mighthammer
    .accept 4024,1 >>A Taste of Flame
    *You get these inside: Abandoned Hope, Ever After, The Love Potion, Kharan's Tale, The Bearer of Bad News
    +Ready to enter Blackrock Depths
step
    #completewith inside4
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Along the way in Blackrock Depths|r
    >>Kill |cRXP_ENEMY_Anvilrage Overseer|r, |cRXP_ENEMY_Anvilrage Warden|r or |cRXP_ENEMY_Anvilrage Guardsman|r. Loot 20 |cRXP_LOOT_Dark Iron Fanny Pack|r (The Good Stuff)
    .complete -4286,1
    .mob Anvilrage Overseer
    .mob Anvilrage Warden
    .mob Anvilrage Guardsman
    .isOnQuest 4286
step
    #completewith inside1
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>Kill |cRXP_ENEMY_High Interrogator Gerstahn|r first. Loot the |cRXP_LOOT_Prison Cell Key|r: it opens the cells of Kharan Mighthammer, Commander Gor'shak and Marshal Windsor. One in the group is enough
    .itemcount 11140,<1
    .collect 11140,1
step
    #completewith inside2
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>Collect 12 |cRXP_LOOT_Relic Coffer Keys|r in the whole group, from the Dark Iron dwarves in here. Open all the |cRXP_PICK_Relic Coffers|r in the Black Vault with them, then kill |cRXP_ENEMY_Watchman Doomgrip|r, who shows up: the Heart of the Mountain is in the safe he guards
    .itemcount 11078,<12
    .collect 11078,12
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Depths with a group|r
    >>Talk to |cRXP_FRIENDLY_Kharan Mighthammer|r
    .turnin -4341 >>Turn in Kharan Mighthammer
    .target Kharan Mighthammer
step
    #label inside1
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Kharan Mighthammer|r
    .accept 4342 >>Accept Kharan's Tale (level 50)
    .target Kharan Mighthammer
    .isQuestTurnedIn 4341
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Kharan Mighthammer|r again (Kharan's Tale)
    .complete -4342,1
    .target Kharan Mighthammer
    .isOnQuest 4342
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Kharan Mighthammer|r
    .turnin -4342 >>Turn in Kharan's Tale
    .target Kharan Mighthammer
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Kharan Mighthammer|r
    .accept 4361 >>Accept The Bearer of Bad News (level 50)
    .target Kharan Mighthammer
    .isQuestTurnedIn 4342
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .turnin -4241 >>Turn in Marshal Windsor
    .target Marshal Windsor
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .accept 4242 >>Accept Abandoned Hope
    .target Marshal Windsor
    .isQuestTurnedIn 4241
step
    #label inside2
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Open |cRXP_PICK_Heart of the Mountain|r. Loot |cRXP_LOOT_The Heart of the Mountain|r (The Heart of the Mountain)
    .complete -4123,1
    .isOnQuest 4123
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_Fineous Darkvire|r. Loot |cRXP_LOOT_Ironfel|r (Dark Iron Legacy)
    .complete -3802,1
    .mob Fineous Darkvire
    .isOnQuest 3802
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Click |cRXP_PICK_Monument of Franclorn Forgewright|r
    *The Shadowforge Key opens shortcuts in Blackrock Depths
    .turnin -3802 >>Turn in Dark Iron Legacy
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_Lord Incendius|r (Incendius!)
    .complete -4263,1
    .mob Lord Incendius
    .isOnQuest 4263
step
    #completewith inside3
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>The gates to the inner city open with the |cRXP_LOOT_Shadowforge Key|r (Dark Iron Legacy), or with a high Lockpicking skill. One in the group is enough
    .itemcount 11000,<1
    .collect 11000,1
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_Bael'Gar|r. Loot |cRXP_LOOT_Encased Fiery Essence|r. You need |cRXP_LOOT_Altered Black Dragonflight Molt|r for this, which the quest gives you (A Taste of Flame)
    .complete -4024,1
    .use 11231
    .mob Bael'Gar
    .isOnQuest 4024
step
    #label inside3
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_Hurley Blackbreath|r or |cRXP_ENEMY_Blackbreath Crony|r. Loot |cRXP_LOOT_Lost Thunderbrew Recipe|r (Hurley Blackbreath)
    .complete -4126,1
    .mob Hurley Blackbreath
    .mob Blackbreath Crony
    .isOnQuest 4126
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Mistress Nagmara|r
    .accept 4201 >>Accept The Love Potion (level 50)
    .target Mistress Nagmara
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_Ribbly Screwspigot|r. Loot |cRXP_LOOT_Ribbly's Head|r (Ribbly Screwspigot)
    .complete -4136,1
    .mob Ribbly Screwspigot
    .isOnQuest 4136
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Rugged Traveler|r
    .accept 82062 >>Accept Ever After
    .target Rugged Traveler
step
    #label inside4
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Rugged Traveler|r
    .turnin -82062 >>Turn in Ever After
    .target Rugged Traveler
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Before you leave Blackrock Depths: get what is still missing|r
    >>Kill |cRXP_ENEMY_Anvilrage Overseer|r, |cRXP_ENEMY_Anvilrage Warden|r or |cRXP_ENEMY_Anvilrage Guardsman|r. Loot 20 |cRXP_LOOT_Dark Iron Fanny Pack|r (The Good Stuff)
    .complete -4286,1
    .mob Anvilrage Overseer
    .mob Anvilrage Warden
    .mob Anvilrage Guardsman
    .isOnQuest 4286
step
    .goto Burning Steppes,65.15,23.91
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Bring 4 |cRXP_LOOT_Gromsblood|r: from the auction house, a vendor or a profession (The Love Potion)
    *The arrow points to your next stop
    .complete -4201,1
    .isOnQuest 4201
step
    .goto Burning Steppes,65.15,23.91
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Maxwort Uberglint|r at Flame Crest
    .turnin -4123 >>Turn in The Heart of the Mountain
    .target Maxwort Uberglint
step
    .goto Burning Steppes,66.06,21.95
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Yuka Screwspigot|r
    .turnin -4136 >>Turn in Ribbly Screwspigot
    .target Yuka Screwspigot
step
    .goto Burning Steppes,95.09,31.56
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Cyrus Therepentous|r
    .turnin -4024 >>Turn in A Taste of Flame
    .target Cyrus Therepentous
step
    .goto Burning Steppes,84.74,69.02
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -4242 >>Turn in Abandoned Hope
    .target Marshal Maxwell
step
    #label travel1
    .goto Burning Steppes,85.41,70.06
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Jalinda Sprig|r
    .turnin -4263 >>Turn in Incendius!
    .target Jalinda Sprig
step
    #completewith travel2
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Azshara,50.04,81.70
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Talrendis Point, Azshara|r
    >>Kill |cRXP_ENEMY_Cliff Thunderer|r, |cRXP_ENEMY_Cliff Breaker|r or |cRXP_ENEMY_Cliff Walker|r (elite, bring help). Loot 10 |cRXP_LOOT_Giant Silver Vein|r (The Love Potion)
    .complete -4201,2
    .mob Cliff Thunderer
    .mob Cliff Breaker
    .mob Cliff Walker
    .isOnQuest 4201
step
    #label travel2
    .goto Un'Goro Crater,31.96,49.63
    >>Next stop: |cRXP_PICK_Un'Goro Crater|r
    >>Nearest flight point: |cRXP_PICK_Marshal's Refuge, Un'Goro Crater|r
    >>Open |cRXP_PICK_Golakka Crater|r. Loot |cRXP_LOOT_Nagmara's Filled Vial|r. You need |cRXP_LOOT_Nagmara's Vial|r for this, which the quest gives you (The Love Potion)
    .complete -4201,3
    .use 11412
    .isOnQuest 4201
step
    #completewith travel3
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Ironforge,39.09,56.20
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .turnin -4361 >>Turn in The Bearer of Bad News
    .target King Magni Bronzebeard
step
    .goto Ironforge,39.09,56.20
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .accept 4362 >>Accept The Fate of the Kingdom (level 50)
    .target King Magni Bronzebeard
    .isQuestTurnedIn 4361
step
    .goto Dun Morogh,46.83,52.36
    >>Next stop: |cRXP_PICK_Dun Morogh|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Ragnar Thunderbrew|r in Kharanos
    .turnin -4126 >>Turn in Hurley Blackbreath
    .target Ragnar Thunderbrew
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Depths: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 4201,1 >>The Love Potion
    .accept 4362,1 >>The Fate of the Kingdom
    *You get these inside: A Crumpled Up Note, A Shred of Hope, Jail Break!, The Princess's Surprise
    +Ready to enter Blackrock Depths
step
    #completewith inside5
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>Kill |cRXP_ENEMY_High Interrogator Gerstahn|r first. Loot the |cRXP_LOOT_Prison Cell Key|r: it opens the cells of Kharan Mighthammer, Commander Gor'shak and Marshal Windsor. One in the group is enough
    .itemcount 11140,<1
    .collect 11140,1
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Depths with a group|r
    >>Kill |cRXP_ENEMY_Anvilrage Overseer|r, |cRXP_ENEMY_Anvilrage Warden|r or |cRXP_ENEMY_Anvilrage Guardsman|r (elite, bring help) until you get |cRXP_LOOT_A Crumpled Up Note|r, then use it to start the quest
    .mob Anvilrage Overseer
    .mob Anvilrage Warden
    .mob Anvilrage Guardsman
    .collect 11446,1,4264
    .use 11446
    .accept 4264 >>Accept A Crumpled Up Note (level 50)
    .isQuestTurnedIn 4242
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .turnin -4264 >>Turn in A Crumpled Up Note
    .target Marshal Windsor
step
    #label inside5
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .accept 4282 >>Accept A Shred of Hope (level 50)
    .target Marshal Windsor
    .isQuestTurnedIn 4264
step
    #completewith inside6
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>The gates to the inner city open with the |cRXP_LOOT_Shadowforge Key|r (Dark Iron Legacy), or with a high Lockpicking skill. One in the group is enough
    .itemcount 11000,<1
    .collect 11000,1
step
    #label inside6
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_General Angerforge|r. Loot |cRXP_LOOT_Marshal Windsor's Lost Information|r (A Shred of Hope)
    .complete -4282,1
    .mob General Angerforge
    .isOnQuest 4282
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_Golem Lord Argelmach|r. Loot |cRXP_LOOT_Marshal Windsor's Lost Information|r (A Shred of Hope)
    .complete -4282,2
    .mob Golem Lord Argelmach
    .isOnQuest 4282
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .turnin -4282 >>Turn in A Shred of Hope
    .target Marshal Windsor
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .accept 4322 >>Accept Jail Break! (level 50)
    .target Marshal Windsor
    .isQuestTurnedIn 4282
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Jail Break! (Jail Break!)
    .complete -4322,1
    .isOnQuest 4322
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Mistress Nagmara|r
    .turnin -4201 >>Turn in The Love Potion
    .target Mistress Nagmara
step
    #completewith inside7
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>To leave the Grim Guzzler by the back door, buy |cRXP_LOOT_Dark Iron Ale Mugs|r at the bar and give them to Private Rocknot until |cRXP_ENEMY_Phalanx|r breaks it open, or do Mistress Nagmara's quest for a love potion and she opens it
    +Done
step
    #completewith inside7
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>In the Lyceum, kill the two |cRXP_ENEMY_Shadowforge Flame Keepers|r, loot a |cRXP_LOOT_Shadowforge Torch|r from each and light both braziers: that opens the way to |cRXP_ENEMY_Magmus|r and the Emperor
    .itemcount 11885,<1
    .collect 11885,1
step
    #label inside7
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_Emperor Dagran Thaurissan|r (The Fate of the Kingdom)
    .complete -4362,1
    .mob Emperor Dagran Thaurissan
    .isOnQuest 4362
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Princess Moira Bronzebeard|r
    .turnin -4362 >>Turn in The Fate of the Kingdom
    .target Princess Moira Bronzebeard
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Princess Moira Bronzebeard|r
    .accept 4363 >>Accept The Princess's Surprise (level 50)
    .target Princess Moira Bronzebeard
    .isQuestTurnedIn 4362
step
    .goto Burning Steppes,84.56,68.68
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Oralius|r at Morgan's Vigil
    .turnin -4286 >>Turn in The Good Stuff
    .target Oralius
step
    .goto Burning Steppes,84.74,69.02
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -4322 >>Turn in Jail Break!
    .target Marshal Maxwell
step
    #label travel3
    .goto Ironforge,39.09,56.20
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .turnin -4363 >>Turn in The Princess's Surprise
    .target King Magni Bronzebeard
]])

-- Source: guides/alliance/dungeons/50_Blackrock_Spire_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 41-50
<< Alliance
#name 50 Blackrock Spire quests (A)
#displayname Blackrock Spire (from level 50)

step
    #completewith travel1
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Tanaris,66.99,22.36
    >>Start in: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>|cRXP_WARN_The quests for Blackrock Spire, and those before them, open between level 50 and 60. This guide picks them all up before you go in, so at level 60 one trip does the most|r
    +Start collecting the quests
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .accept 3520 >>Accept Screecher Spirits
    .target Yeh'kinya
step
    .goto Feralas,58.19,57.76
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Feathermoon, Feralas|r
    >>Go to |cRXP_PICK_Screecher Spirit|r and do what the quest asks, 3 times (Screecher Spirits)
    .complete -3520,1
    .use 10699
    .target Screecher Spirit
    .isOnQuest 3520
step
    .goto Tanaris,66.99,22.36
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .turnin -3520 >>Turn in Screecher Spirits
    .target Yeh'kinya
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .accept 3527 >>Accept The Prophecy of Mosh'aru
    .target Yeh'kinya
    .isQuestTurnedIn 3520
step
    .goto Tanaris,38.70,20.10
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>|cRXP_WARN_Before you enter Zul'Farrak: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 3527,1 >>The Prophecy of Mosh'aru
    +Ready to enter Zul'Farrak
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Enter Zul'Farrak with a group|r
    >>Kill |cRXP_ENEMY_Theka the Martyr|r or |cRXP_ENEMY_Theka the Martyr Shapeshift|r. Loot |cRXP_LOOT_First Mosh'aru Tablet|r (The Prophecy of Mosh'aru)
    .complete -3527,1
    .mob Theka the Martyr
    .mob Theka the Martyr Shapeshift
    .isOnQuest 3527
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Still inside Zul'Farrak|r
    >>Kill |cRXP_ENEMY_Hydromancer Velratha|r. Loot |cRXP_LOOT_Second Mosh'aru Tablet|r (The Prophecy of Mosh'aru)
    .complete -3527,2
    .mob Hydromancer Velratha
    .isOnQuest 3527
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .turnin -3527 >>Turn in The Prophecy of Mosh'aru
    .target Yeh'kinya
step
    #label travel1
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .accept 4787 >>Accept The Ancient Egg
    .target Yeh'kinya
    .isQuestTurnedIn 3527
step
    #completewith travel2
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    #label travel2
    .goto The Hinterlands,57.58,86.79
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Aerie Peak, The Hinterlands|r
    >>Open |cRXP_PICK_Ancient Egg|r. Loot |cRXP_LOOT_Ancient Egg|r (The Ancient Egg)
    .complete -4787,1
    .isOnQuest 4787
step
    #completewith travel3
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Tanaris,66.99,22.36
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .turnin -4787 >>Turn in The Ancient Egg
    .target Yeh'kinya
step
    #label travel3
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .accept 3528 >>Accept The God Hakkar
    .target Yeh'kinya
    .isQuestTurnedIn 4787
step
    #completewith travel4
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Swamp of Sorrows,69.90,53.50
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Nethergarde Keep, Blasted Lands|r
    >>|cRXP_WARN_Before you enter The Temple of Atal'Hakkar: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 3528,1 >>The God Hakkar
    +Ready to enter The Temple of Atal'Hakkar
step
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Enter The Temple of Atal'Hakkar with a group|r
    >>Use the |cRXP_LOOT_Egg of Hakkar|r in the Sanctum of the Fallen God. Kill the |cRXP_ENEMY_Hakkari Bloodkeepers|r and put out the four Eternal Flames with their |cRXP_LOOT_Hakkari Blood|r. Then kill the |cRXP_ENEMY_Avatar of Hakkar|r and use his |cRXP_LOOT_Essence of Hakkar|r on the egg (The God Hakkar)
    .complete -3528,1
    .use 10465
    .isOnQuest 3528
step
    .goto Burning Steppes,85.82,68.95
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Helendis Riverhorn|r
    .accept 4182 >>Accept Dragonkin Menace
    .accept 4701 >>Accept Put Her Down (level 55)
    .target Helendis Riverhorn
step
    .goto Burning Steppes,77.32,61.90
    >>Kill 4 |cRXP_ENEMY_Black Wyrmkin|r (elite, bring help) (Dragonkin Menace)
    .complete -4182,3
    .mob Black Wyrmkin
    .isOnQuest 4182
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .accept 4726 >>Accept Broodling Essence
    .target Tinkee Steamboil
step
    .goto Burning Steppes,65.89,21.92
    >>Talk to |cRXP_FRIENDLY_Kibler|r
    .accept 4862 >>Accept En-Ay-Es-Tee-Why (level 55)
    .accept 4729 >>Accept Kibler's Exotic Pets (level 55)
    .target Kibler
step
    .goto Burning Steppes,84.90,28.47
    >>Kill |cRXP_ENEMY_Black Drake|r (elite, bring help) (Dragonkin Menace)
    >>Kill 10 |cRXP_ENEMY_Black Dragonspawn|r (elite, bring help) (Dragonkin Menace)
    .complete -4182,4
    .complete -4182,2
    .mob Black Drake
    .mob Black Dragonspawn
    .isOnQuest 4182
step
    .goto Burning Steppes,91.86,38.48
    >>Open |cRXP_PICK_Broodling Essence|r. Loot 8 |cRXP_LOOT_Broodling Essence|r. You need |cRXP_LOOT_Draco-Incarcinatrix 900|r for this, which the quest gives you (Broodling Essence)
    >>Kill 15 |cRXP_ENEMY_Black Broodling|r (Dragonkin Menace)
    .complete -4726,1
    .complete -4182,1
    .use 12284
    .mob Black Broodling
    .isOnQuest 4726,4182
step
    .goto Burning Steppes,85.82,68.95
    >>Talk to |cRXP_FRIENDLY_Helendis Riverhorn|r
    .turnin -4182 >>Turn in Dragonkin Menace
    .target Helendis Riverhorn
step
    .goto Burning Steppes,85.82,68.95
    >>Talk to |cRXP_FRIENDLY_Helendis Riverhorn|r
    .accept 4183 >>Accept The True Masters
    .target Helendis Riverhorn
    .isQuestTurnedIn 4182
step
    .goto Redridge Mountains,24.90,44.45
    >>Next stop: |cRXP_PICK_Redridge Mountains|r
    >>Nearest flight point: |cRXP_PICK_Lakeshire, Redridge Mountains|r
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r in Lakeshire
    .turnin -4183 >>Turn in The True Masters
    .target Magistrate Solomon
step
    .goto Redridge Mountains,24.90,44.45
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r in Lakeshire
    .accept 4184 >>Accept The True Masters
    .target Magistrate Solomon
    .isQuestTurnedIn 4183
step
    .goto Stormwind City,80.21,38.35
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r in Stormwind Keep
    .turnin -4184 >>Turn in The True Masters
    .target Highlord Bolvar Fordragon
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r in Stormwind Keep
    .accept 4185 >>Accept The True Masters
    .target Highlord Bolvar Fordragon
    .isQuestTurnedIn 4184
step
    .goto Stormwind City,80.10,38.17
    >>Talk to |cRXP_FRIENDLY_Lady Katrana Prestor|r or do what the quest asks there (The True Masters)
    .complete -4185,1
    .target Lady Katrana Prestor
    .isOnQuest 4185
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r in Stormwind Keep
    .turnin -4185 >>Turn in The True Masters
    .target Highlord Bolvar Fordragon
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r in Stormwind Keep
    .accept 4186 >>Accept The True Masters
    .target Highlord Bolvar Fordragon
    .isQuestTurnedIn 4185
step
    .goto Stormwind City,76.94,47.83
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Count Remington Ridgewell|r
    .accept 4766 >>Accept Mayara Brightwing (level 57)
    .target Count Remington Ridgewell
step
    .goto Redridge Mountains,24.90,44.45
    >>Next stop: |cRXP_PICK_Redridge Mountains|r
    >>Nearest flight point: |cRXP_PICK_Lakeshire, Redridge Mountains|r
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r in Lakeshire
    .turnin -4186 >>Turn in The True Masters
    .target Magistrate Solomon
step
    .goto Redridge Mountains,24.90,44.45
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r in Lakeshire
    .accept 4223 >>Accept The True Masters
    .target Magistrate Solomon
    .isQuestTurnedIn 4186
step
    .goto Burning Steppes,84.74,69.02
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -4223 >>Turn in The True Masters
    .target Marshal Maxwell
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .accept 4224 >>Accept The True Masters
    .target Marshal Maxwell
    .isQuestTurnedIn 4223
step
    .goto Burning Steppes,84.84,69.12
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Mayara Brightwing|r
    .turnin -4766 >>Turn in Mayara Brightwing
    .target Mayara Brightwing
step
    .goto Burning Steppes,84.84,69.12
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Mayara Brightwing|r
    .accept 4764 >>Accept Doomrigger's Clasp (level 57)
    .target Mayara Brightwing
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .turnin -4726 >>Turn in Broodling Essence
    .target Tinkee Steamboil
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .accept 4808 >>Accept Felnok Steelspring
    .target Tinkee Steamboil
    .isQuestTurnedIn 4726
step
    .goto Burning Steppes,65.01,23.76
    >>Talk to |cRXP_FRIENDLY_Ragged John|r at Flame Crest
    .accept 4866 >>Accept Mother's Milk (level 55)
    .target Ragged John
step
    .goto Burning Steppes,65.01,23.76
    >>In a cave: Talk to |cRXP_FRIENDLY_Ragged John|r or do what the quest asks there (The True Masters)
    .complete -4224,1
    .target Ragged John
    .isOnQuest 4224
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -4224 >>Turn in The True Masters
    .target Marshal Maxwell
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .accept 4241 >>Accept Marshal Windsor
    .target Marshal Maxwell
    .isQuestTurnedIn 4224
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Depths: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 4241,1 >>Marshal Windsor
    *You get these inside: Abandoned Hope
    +Ready to enter Blackrock Depths
step
    #completewith inside1
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>Kill |cRXP_ENEMY_High Interrogator Gerstahn|r first. Loot the |cRXP_LOOT_Prison Cell Key|r: it opens the cells of Kharan Mighthammer, Commander Gor'shak and Marshal Windsor. One in the group is enough
    .itemcount 11140,<1
    .collect 11140,1
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Depths with a group|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .turnin -4241 >>Turn in Marshal Windsor
    .target Marshal Windsor
step
    #label inside1
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .accept 4242 >>Accept Abandoned Hope
    .target Marshal Windsor
    .isQuestTurnedIn 4241
step
    .goto Burning Steppes,84.74,69.02
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -4242 >>Turn in Abandoned Hope
    .target Marshal Maxwell
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Depths: get your group together|r
    *You get these inside: A Crumpled Up Note, A Shred of Hope, Jail Break!
    +Ready to enter Blackrock Depths
step
    #completewith inside2
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>Kill |cRXP_ENEMY_High Interrogator Gerstahn|r first. Loot the |cRXP_LOOT_Prison Cell Key|r: it opens the cells of Kharan Mighthammer, Commander Gor'shak and Marshal Windsor. One in the group is enough
    .itemcount 11140,<1
    .collect 11140,1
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
    .isQuestTurnedIn 4242
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .turnin -4264 >>Turn in A Crumpled Up Note
    .target Marshal Windsor
step
    #label inside2
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .accept 4282 >>Accept A Shred of Hope
    .target Marshal Windsor
    .isQuestTurnedIn 4264
step
    #completewith inside3
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>The gates to the inner city open with the |cRXP_LOOT_Shadowforge Key|r (Dark Iron Legacy), or with a high Lockpicking skill. One in the group is enough
    .itemcount 11000,<1
    .collect 11000,1
step
    #label inside3
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_General Angerforge|r. Loot |cRXP_LOOT_Marshal Windsor's Lost Information|r (A Shred of Hope)
    .complete -4282,1
    .mob General Angerforge
    .isOnQuest 4282
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_Golem Lord Argelmach|r. Loot |cRXP_LOOT_Marshal Windsor's Lost Information|r (A Shred of Hope)
    .complete -4282,2
    .mob Golem Lord Argelmach
    .isOnQuest 4282
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .turnin -4282 >>Turn in A Shred of Hope
    .target Marshal Windsor
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Marshal Windsor|r
    .accept 4322 >>Accept Jail Break!
    .target Marshal Windsor
    .isQuestTurnedIn 4282
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Jail Break! (Jail Break!)
    .complete -4322,1
    .isOnQuest 4322
step
    .goto Burning Steppes,84.74,69.02
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -4322 >>Turn in Jail Break!
    .target Marshal Maxwell
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .accept 6402 >>Accept Stormwind Rendezvous
    .target Marshal Maxwell
    .isQuestTurnedIn 4322
step
    .goto Stormwind City,73.61,91.05
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Reginald Windsor|r
    .turnin -6402 >>Turn in Stormwind Rendezvous
    .target Reginald Windsor
step
    .goto Stormwind City,73.61,91.05
    >>Talk to |cRXP_FRIENDLY_Reginald Windsor|r
    .accept 6403 >>Accept The Great Masquerade
    .target Reginald Windsor
    .isQuestTurnedIn 6402
step
    .goto Stormwind City,79.69,38.82
    >>Reginald's March (The Great Masquerade)
    .complete -6403,1
    .isOnQuest 6403
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r in Stormwind Keep
    .turnin -6403 >>Turn in The Great Masquerade
    .target Highlord Bolvar Fordragon
step
    #label travel4
    .goto Stormwind City,80.21,38.35
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r in Stormwind Keep
    .accept 6501 >>Accept The Dragon's Eye
    .target Highlord Bolvar Fordragon
    .isQuestTurnedIn 6403,99435
step
    #completewith travel5
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Winterspring,61.63,38.61
    >>Next stop: |cRXP_PICK_Winterspring|r
    >>Nearest flight point: |cRXP_PICK_Everlook, Winterspring|r
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r in Everlook, in or next to the inn
    .turnin -4808 >>Turn in Felnok Steelspring
    .target Felnok Steelspring
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r in Everlook, in or next to the inn
    .accept 4809 >>Accept Chillwind Horns
    .target Felnok Steelspring
    .isQuestTurnedIn 4808
step
    .goto Winterspring,66.52,51.22
    >>Kill |cRXP_ENEMY_Chillwind Chimaera|r. Loot 8 |cRXP_LOOT_Uncracked Chillwind Horn|r (Chillwind Horns)
    .complete -4809,1
    .mob Chillwind Chimaera
    .isOnQuest 4809
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r in Everlook, in or next to the inn
    .turnin -4809 >>Turn in Chillwind Horns
    .target Felnok Steelspring
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r in Everlook, in or next to the inn
    .accept 4810 >>Accept Return to Tinkee
    .target Felnok Steelspring
    .isQuestTurnedIn 4809
step
    .goto Winterspring,54.55,51.20
    >>Next stop: |cRXP_PICK_Winterspring|r
    >>Nearest flight point: |cRXP_PICK_Everlook, Winterspring|r
    >>Talk to |cRXP_FRIENDLY_Haleh|r at the top of the mountain of Mazthoril
    .turnin -6501 >>Turn in The Dragon's Eye
    .target Haleh
step
    .goto Winterspring,54.55,51.20
    >>Talk to |cRXP_FRIENDLY_Haleh|r at the top of the mountain of Mazthoril
    .accept 6502 >>Accept Drakefire Amulet
    .target Haleh
    .isQuestTurnedIn 6501
step
    .goto 2482,68.50,47.75
    >>Next stop: |cRXP_PICK_Mount Hyjal|r
    >>Nearest flight point: |cRXP_PICK_Mount Hyjal|r
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .accept 98969 >>Accept The Eyes of the Spire (level 60) << Warrior/Shaman/Warlock
    .accept 98970 >>Accept The Eyes of the Spire (level 60) << Hunter/Mage/Druid
    .accept 98974 >>Accept The Eyes of the Spire (level 60) << Paladin/Rogue/Priest
    .target Loren Ravenlock
step
    .goto Tanaris,66.99,22.36
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .turnin -3528 >>Turn in The God Hakkar
    .target Yeh'kinya
step
    #label travel5
    .goto Tanaris,66.89,24.03
    >>Talk to |cRXP_FRIENDLY_Prospector Ironboot|r in Steamwheedle Port
    .accept 5065 >>Accept The Lost Tablets of Mosh'aru
    .target Prospector Ironboot
    .isQuestTurnedIn 3528
step
    #completewith travel6
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    #label travel6
    .goto Eastern Plaguelands,63.76,10.22
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Open |cRXP_PICK_Fourth Mosh'aru Tablet|r. Loot |cRXP_LOOT_Fourth Mosh'aru Tablet|r (The Lost Tablets of Mosh'aru)
    >>Open |cRXP_PICK_Third Mosh'aru Tablet|r. Loot |cRXP_LOOT_Third Mosh'aru Tablet|r (The Lost Tablets of Mosh'aru)
    .complete -5065,2
    .complete -5065,1
    .isOnQuest 5065
step
    #completewith travel7
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Tanaris,66.89,24.03
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Prospector Ironboot|r in Steamwheedle Port
    .turnin -5065 >>Turn in The Lost Tablets of Mosh'aru
    .target Prospector Ironboot
step
    #label travel7
    .goto Tanaris,66.89,24.03
    >>Talk to |cRXP_FRIENDLY_Prospector Ironboot|r in Steamwheedle Port
    .accept 4788 >>Accept The Final Tablets
    .target Prospector Ironboot
    .isQuestTurnedIn 5065
step
    #completewith travel8
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Burning Steppes,65.24,24.00
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .turnin -4810 >>Turn in Return to Tinkee
    .target Tinkee Steamboil
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .accept 4734 >>Accept Egg Freezing (level 57)
    .target Tinkee Steamboil
    .isQuestTurnedIn 4810
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Spire: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 4788,1 >>The Final Tablets
    .accept 6502,1 >>Drakefire Amulet
    .accept 4701,1 >>Put Her Down
    .accept 4729,1 >>Kibler's Exotic Pets
    .accept 4862,1 >>En-Ay-Es-Tee-Why
    .accept 4866,1 >>Mother's Milk
    .accept 4734,1 >>Egg Freezing
    .accept 4764,1 >>Doomrigger's Clasp
    .accept 98969,1 >>The Eyes of the Spire << Warrior/Shaman/Warlock
    .accept 98970,1 >>The Eyes of the Spire << Hunter/Mage/Druid
    .accept 98974,1 >>The Eyes of the Spire << Paladin/Rogue/Priest
    *You get these inside: Bijou's Belongings, Message to Maxwell, Urok Doomhowl, Pip Quickwit, At Your Service!, General Drakkisath's Command, Seal of Ascension, The Matron Protectorate, End of the Dark Horde
    +Ready to enter Blackrock Spire
step
    #completewith inside6
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Along the way in Blackrock Spire|r
    >>Use |cRXP_LOOT_Empty Worg Pup Cage|r on |cRXP_ENEMY_Bloodaxe Worg Pup|r to get |cRXP_LOOT_Caged Worg Pup|r (Kibler's Exotic Pets)
    >>Go to |cRXP_PICK_Rookery Egg|r and do what the quest asks (Egg Freezing)
    >>Open |cRXP_PICK_Spire Spider Egg|r. Loot 15 |cRXP_LOOT_Spire Spider Egg|r (En-Ay-Es-Tee-Why)
    .complete -4729,1
    .complete -4734,1
    .complete -4862,1
    .use 12262
    .use 12286
    .target Bloodaxe Worg Pup
    .isOnQuest 4729,4734,4862
step << Shaman/Warlock/Warrior
    #completewith inside7
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Along the way in Blackrock Spire|r
    >>Get |cRXP_LOOT_Corrupted Helm of the Harbinger|r. Check the quest log for where (The Eyes of the Spire)
    .complete -98969,1
    .isOnQuest 98969
step << Druid/Hunter/Mage
    #completewith inside8
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Along the way in Blackrock Spire|r
    >>Get |cRXP_LOOT_Corrupted Helm of the Warden|r. Check the quest log for where (The Eyes of the Spire)
    .complete -98970,3
    .isOnQuest 98970
step << Paladin/Priest/Rogue
    #completewith inside9
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Along the way in Blackrock Spire|r
    >>Get |cRXP_LOOT_Corrupted Helm of the Sentinel|r. Check the quest log for where (The Eyes of the Spire)
    .complete -98974,1
    .isOnQuest 98974
step
    #completewith inside4
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Spire|r
    >>Take a |cRXP_LOOT_Roughshod Pike|r from the wall near the entrance, where two orcs sleep, before you get to the ogres: you need it to summon |cRXP_ENEMY_Urok Doomhowl|r
    .itemcount 12533,<1
    .collect 12533,1
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Spire with a group|r
    >>Talk to |cRXP_FRIENDLY_Scarshield Infiltrator|r
    .accept 4742 >>Accept Seal of Ascension (level 57)
    .target Scarshield Infiltrator
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Scarshield Grunt|r, |cRXP_ENEMY_Scarshield Sentry|r or |cRXP_ENEMY_Scarshield Acolyte|r. Loot |cRXP_LOOT_Unadorned Seal of Ascension|r (Seal of Ascension)
    .complete -4742,4
    .mob Scarshield Grunt
    .mob Scarshield Sentry
    .mob Scarshield Acolyte
    .isOnQuest 4742
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Talk to |cRXP_FRIENDLY_Warosh|r
    .accept 4867 >>Accept Urok Doomhowl (level 55)
    .target Warosh
step
    #completewith inside4
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Highlord Omokk|r. Loot |cRXP_LOOT_Omokk's Head|r: you need it to summon |cRXP_ENEMY_Urok Doomhowl|r
    .itemcount 12534,<1
    .collect 12534,1
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Highlord Omokk|r. Loot |cRXP_LOOT_Gemstone of Spirestone|r (Seal of Ascension)
    .complete -4742,1
    .mob Highlord Omokk
    .isOnQuest 4742
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Open |cRXP_PICK_Fifth Mosh'aru Tablet|r. Loot |cRXP_LOOT_Fifth Mosh'aru Tablet|r (The Final Tablets)
    .complete -4788,1
    .isOnQuest 4788
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Talk to |cRXP_FRIENDLY_Bijou|r
    .accept 5001 >>Accept Bijou's Belongings (level 55)
    .target Bijou
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_War Master Voone|r. Loot |cRXP_LOOT_Gemstone of Smolderthorn|r (Seal of Ascension)
    .complete -4742,2
    .mob War Master Voone
    .isOnQuest 4742
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Open |cRXP_PICK_Sixth Mosh'aru Tablet|r. Loot |cRXP_LOOT_Sixth Mosh'aru Tablet|r (The Final Tablets)
    .complete -4788,2
    .isOnQuest 4788
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Open |cRXP_PICK_Bijou's Belongings|r. Loot |cRXP_LOOT_Bijou's Belongings|r (Bijou's Belongings)
    .complete -5001,1
    .isOnQuest 5001
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Talk to |cRXP_FRIENDLY_Bijou|r
    .turnin -5001 >>Turn in Bijou's Belongings
    .target Bijou
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Talk to |cRXP_FRIENDLY_Bijou|r
    .accept 5002 >>Accept Message to Maxwell (level 55)
    .target Bijou
    .isQuestTurnedIn 5001
step
    #label inside4
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Put |cRXP_LOOT_Omokk's Head|r on the |cRXP_LOOT_Roughshod Pike|r at |cRXP_PICK_Urok's Tribute Pile|r, past the spiders. He comes after waves of ogres
    >>Kill |cRXP_ENEMY_Urok Doomhowl|r. Loot |cRXP_LOOT_Warosh's Mojo|r (Urok Doomhowl)
    .complete -4867,1
    .mob Urok Doomhowl
    .isOnQuest 4867
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Talk to |cRXP_FRIENDLY_Warosh|r
    .turnin -4867 >>Turn in Urok Doomhowl
    .target Warosh
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Halycon|r (Put Her Down)
    .complete -4701,1
    .mob Halycon
    .isOnQuest 4701
step
    #completewith inside5
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Spire|r
    >>The door to the upper part opens with a |cRXP_LOOT_Seal of Ascension|r, from the quests of the same name. One in the group is enough
    .itemcount 12344,<1
    .collect 12344,1
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Overlord Wyrmthalak|r (elite, bring help) until you get |cRXP_LOOT_General Drakkisath's Command|r, then use it to start the quest
    .mob Overlord Wyrmthalak
    .collect 12780,1,5089
    .use 12780
    .accept 5089 >>Accept General Drakkisath's Command (level 55)
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Overlord Wyrmthalak|r. Loot |cRXP_LOOT_Gemstone of Bloodaxe|r (Seal of Ascension)
    .complete -4742,3
    .mob Overlord Wyrmthalak
    .isOnQuest 4742
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Talk to |cRXP_FRIENDLY_Scarshield Infiltrator|r
    .turnin -4742 >>Turn in Seal of Ascension
    .target Scarshield Infiltrator
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Talk to |cRXP_FRIENDLY_Scarshield Infiltrator|r
    .accept 4743 >>Accept Seal of Ascension (level 57)
    .target Scarshield Infiltrator
    .isQuestTurnedIn 4742
step
    #label inside5
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Open |cRXP_PICK_Doomrigger's Coffer|r. Loot |cRXP_LOOT_Doomrigger's Clasp|r (Doomrigger's Clasp)
    .complete -4764,1
    .isOnQuest 4764
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Warchief Rend Blackhand|r (elite, bring help) until you get |cRXP_LOOT_Head of Rend Blackhand|r, then use it to start the quest
    .mob Warchief Rend Blackhand
    .collect 227911,1,84377
    .use 227911
    .accept 84377 >>Accept End of the Dark Horde (level 60)
step << Shaman/Warlock/Warrior
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Warchief Rend Blackhand|r. Loot |cRXP_LOOT_Eye of Blackhand|r (The Eyes of the Spire)
    .complete -98969,2
    .mob Warchief Rend Blackhand
    .isOnQuest 98969
step << Druid/Hunter/Mage
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Warchief Rend Blackhand|r. Loot |cRXP_LOOT_Eye of Blackhand|r (The Eyes of the Spire)
    .complete -98970,1
    .mob Warchief Rend Blackhand
    .isOnQuest 98970
step << Paladin/Priest/Rogue
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Warchief Rend Blackhand|r. Loot |cRXP_LOOT_Eye of Blackhand|r (The Eyes of the Spire)
    .complete -98974,2
    .mob Warchief Rend Blackhand
    .isOnQuest 98974
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Talk to |cRXP_FRIENDLY_Awbee|r
    .accept 5160 >>Accept The Matron Protectorate (level 57)
    .target Awbee
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Talk to |cRXP_FRIENDLY_Pip Quickwit|r
    .accept 5047 >>Accept Pip Quickwit, At Your Service! (level 55)
    .target Pip Quickwit
step
    #label inside6
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_General Drakkisath|r. Loot |cRXP_LOOT_Blood of the Black Dragon Champion|r (Drakefire Amulet)
    .complete -6502,1
    .mob General Drakkisath
    .isOnQuest 6502
step << Shaman/Warlock/Warrior
    #label inside7
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_General Drakkisath|r. Loot |cRXP_LOOT_Eye of Drakkisath|r (The Eyes of the Spire)
    .complete -98969,3
    .mob General Drakkisath
    .isOnQuest 98969
step << Druid/Hunter/Mage
    #label inside8
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_General Drakkisath|r. Loot |cRXP_LOOT_Eye of Drakkisath|r (The Eyes of the Spire)
    .complete -98970,2
    .mob General Drakkisath
    .isOnQuest 98970
step << Paladin/Priest/Rogue
    #label inside9
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_General Drakkisath|r. Loot |cRXP_LOOT_Eye of Drakkisath|r (The Eyes of the Spire)
    .complete -98974,3
    .mob General Drakkisath
    .isOnQuest 98974
step << Shaman/Warlock/Warrior
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Before you leave Blackrock Spire: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Helm of the Harbinger|r. Check the quest log for where (The Eyes of the Spire)
    .complete -98969,1
    .isOnQuest 98969
step << Druid/Hunter/Mage
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Before you leave Blackrock Spire: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Helm of the Warden|r. Check the quest log for where (The Eyes of the Spire)
    .complete -98970,3
    .isOnQuest 98970
step << Paladin/Priest/Rogue
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Before you leave Blackrock Spire: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Helm of the Sentinel|r. Check the quest log for where (The Eyes of the Spire)
    .complete -98974,1
    .isOnQuest 98974
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Before you leave Blackrock Spire: get what is still missing|r
    >>Use |cRXP_LOOT_Empty Worg Pup Cage|r on |cRXP_ENEMY_Bloodaxe Worg Pup|r to get |cRXP_LOOT_Caged Worg Pup|r (Kibler's Exotic Pets)
    >>Go to |cRXP_PICK_Rookery Egg|r and do what the quest asks (Egg Freezing)
    >>Open |cRXP_PICK_Spire Spider Egg|r. Loot 15 |cRXP_LOOT_Spire Spider Egg|r (En-Ay-Es-Tee-Why)
    .complete -4729,1
    .complete -4734,1
    .complete -4862,1
    .use 12262
    .use 12286
    .target Bloodaxe Worg Pup
    .isOnQuest 4729,4734,4862
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Let Mother Smolderweb poison you, then go straight to Ragged John while the poison lasts (Mother's Milk)
    +Done, going there now
    .isOnQuest 4866
step
    .goto Burning Steppes,65.01,23.76
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Ragged John|r again (Mother's Milk)
    .complete -4866,1
    .target Ragged John
    .isOnQuest 4866
step
    .goto Burning Steppes,65.01,23.76
    >>Talk to |cRXP_FRIENDLY_Ragged John|r at Flame Crest
    .turnin -4866 >>Turn in Mother's Milk
    .target Ragged John
step
    .goto Burning Steppes,65.24,24.00
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .turnin -4734 >>Turn in Egg Freezing
    .target Tinkee Steamboil
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .accept 4735 >>Accept Egg Collection (level 57)
    .target Tinkee Steamboil
    .isQuestTurnedIn 4734
step
    .goto Burning Steppes,84.74,69.02
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -5002 >>Turn in Message to Maxwell
    .turnin -5089 >>Turn in General Drakkisath's Command
    .target Marshal Maxwell
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .accept 5081 >>Accept Maxwell's Mission (level 55)
    .target Marshal Maxwell
    .isQuestTurnedIn 5002
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .accept 5102 >>Accept General Drakkisath's Demise (level 55)
    .target Marshal Maxwell
    .isQuestTurnedIn 5089
step
    .goto Burning Steppes,84.84,69.12
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Mayara Brightwing|r
    .turnin -4764 >>Turn in Doomrigger's Clasp
    .target Mayara Brightwing
step
    .goto Burning Steppes,84.84,69.12
    >>Talk to |cRXP_FRIENDLY_Mayara Brightwing|r
    .accept 4765 >>Accept Delivery to Ridgewell (level 57)
    .target Mayara Brightwing
    .isQuestTurnedIn 4764
step
    #label travel8
    .goto Burning Steppes,85.82,68.95
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Helendis Riverhorn|r
    .turnin -4701 >>Turn in Put Her Down
    .target Helendis Riverhorn
step
    #completewith travel9
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Winterspring,60.99,38.78
    >>Next stop: |cRXP_PICK_Winterspring|r
    >>Nearest flight point: |cRXP_PICK_Everlook, Winterspring|r
    >>Talk to |cRXP_FRIENDLY_Malyfous Darkhammer|r in Everlook, in or next to the inn
    .turnin -5047 >>Turn in Pip Quickwit, At Your Service!
    .target Malyfous Darkhammer
step
    .goto Winterspring,54.55,51.20
    >>Next stop: |cRXP_PICK_Winterspring|r
    >>Nearest flight point: |cRXP_PICK_Everlook, Winterspring|r
    >>Talk to |cRXP_FRIENDLY_Haleh|r at the top of the mountain of Mazthoril
    .turnin -6502 >>Turn in Drakefire Amulet
    .turnin -5160 >>Turn in The Matron Protectorate
    .target Haleh
step
    .goto Winterspring,54.55,51.20
    >>Talk to |cRXP_FRIENDLY_Haleh|r at the top of the mountain of Mazthoril
    .accept 5161 >>Accept Wrath of the Blue Flight (level 57)
    .target Haleh
    .isQuestTurnedIn 5160
step
    .goto Winterspring,54.55,51.20
    >>Talk to |cRXP_FRIENDLY_Haleh|r at the top of the mountain of Mazthoril
    .turnin -5161 >>Turn in Wrath of the Blue Flight
    .target Haleh
step
    .goto Winterspring,54.55,51.20
    >>Talk to |cRXP_FRIENDLY_Haleh|r at the top of the mountain of Mazthoril
    .accept 5162 >>Accept Wrath of the Blue Flight (level 57)
    .target Haleh
    .isQuestTurnedIn 5161
step
    .goto 2482,68.50,47.75
    >>Next stop: |cRXP_PICK_Mount Hyjal|r
    >>Nearest flight point: |cRXP_PICK_Mount Hyjal|r
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .turnin -98969 >>Turn in The Eyes of the Spire << Warrior/Shaman/Warlock
    .turnin -98970 >>Turn in The Eyes of the Spire << Hunter/Mage/Druid
    .turnin -98974 >>Turn in The Eyes of the Spire << Paladin/Rogue/Priest
    .target Loren Ravenlock
step
    .goto Dustwallow Marsh,56.37,87.83
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Theramore, Dustwallow Marsh|r
    >>Open |cRXP_PICK_Forged Seal of Ascension|r. Loot |cRXP_LOOT_Forged Seal of Ascension|r (Seal of Ascension)
    .complete -4743,1
    .isOnQuest 4743
step
    #label travel9
    .goto Tanaris,66.89,24.03
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Prospector Ironboot|r in Steamwheedle Port
    .turnin -4788 >>Turn in The Final Tablets
    .target Prospector Ironboot
step
    #completewith travel10
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Western Plaguelands,39.37,66.78
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Jeziba|r
    .turnin -5162 >>Turn in Wrath of the Blue Flight
    .target Jeziba
step
    .goto Western Plaguelands,39.37,66.78
    >>Talk to |cRXP_FRIENDLY_Jeziba|r
    .accept 5164 >>Accept Catalogue of the Wayward (level 57)
    .target Jeziba
    .isQuestTurnedIn 5162
step
    .goto Western Plaguelands,39.35,66.60
    >>Click |cRXP_PICK_Catalogue of the Wayward|r
    .turnin -5164 >>Turn in Catalogue of the Wayward
step
    .goto Western Plaguelands,39.35,66.60
    >>Click |cRXP_PICK_Catalogue of the Wayward|r
    .accept 5166 >>Accept Breastplate of the Chromatic Flight (level 57)
    .accept 5167 >>Accept Legplates of the Chromatic Defier (level 57)
    .isQuestTurnedIn 5164
step
    .goto Stormwind City,78.31,70.74
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Master Mathias Shaw|r upstairs at the barracks
    .turnin -84377 >>Turn in End of the Dark Horde
    .target Master Mathias Shaw
step
    .goto Stormwind City,76.94,47.83
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Count Remington Ridgewell|r
    .turnin -4765 >>Turn in Delivery to Ridgewell
    .target Count Remington Ridgewell
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Spire: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5081,1 >>Maxwell's Mission
    .accept 5102,1 >>General Drakkisath's Demise
    .accept 4735,1 >>Egg Collection
    .accept 4743,1 >>Seal of Ascension
    .accept 5166,1 >>Breastplate of the Chromatic Flight
    .accept 5167,1 >>Legplates of the Chromatic Defier
    +Ready to enter Blackrock Spire
step
    #completewith inside11
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Along the way in Blackrock Spire|r
    >>Open |cRXP_PICK_Rookery Egg|r. Loot 8 |cRXP_LOOT_Collected Dragon Egg|r. You need |cRXP_LOOT_Collectronic Module|r for this, which the quest gives you (Egg Collection)
    >>Kill |cRXP_ENEMY_Chromatic Whelp|r, |cRXP_ENEMY_Chromatic Dragonspawn|r or |cRXP_ENEMY_Chromatic Elite Guard|r. Loot 10 |cRXP_LOOT_Brilliant Chromatic Scale|r (Breastplate of the Chromatic Flight, Legplates of the Chromatic Defier, for each)
    .complete -4735,1
    .complete -5166,2
    .complete -5167,2
    .use 12287
    .mob Chromatic Whelp
    .mob Chromatic Dragonspawn
    .mob Chromatic Elite Guard
    .isOnQuest 4735,5166,5167
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Spire with a group|r
    >>Talk to |cRXP_FRIENDLY_Scarshield Infiltrator|r
    *The Seal of Ascension opens the door to the upper part of Blackrock Spire
    .turnin -4743 >>Turn in Seal of Ascension
    .target Scarshield Infiltrator
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Highlord Omokk|r (Maxwell's Mission)
    .complete -5081,2
    .mob Highlord Omokk
    .isOnQuest 5081
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_War Master Voone|r (Maxwell's Mission)
    .complete -5081,1
    .mob War Master Voone
    .isOnQuest 5081
step
    #completewith inside10
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Spire|r
    >>The door to the upper part opens with a |cRXP_LOOT_Seal of Ascension|r, from the quests of the same name. One in the group is enough
    .itemcount 12344,<1
    .collect 12344,1
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Overlord Wyrmthalak|r (Maxwell's Mission)
    .complete -5081,3
    .mob Overlord Wyrmthalak
    .isOnQuest 5081
step
    #label inside10
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Gyth|r. Loot |cRXP_LOOT_Chromatic Carapace|r (Breastplate of the Chromatic Flight, Legplates of the Chromatic Defier)
    .complete -5166,1
    .complete -5167,1
    .mob Gyth
    .isOnQuest 5166,5167
step
    #label inside11
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_General Drakkisath|r (General Drakkisath's Demise)
    .complete -5102,1
    .mob General Drakkisath
    .isOnQuest 5102
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Before you leave Blackrock Spire: get what is still missing|r
    >>Open |cRXP_PICK_Rookery Egg|r. Loot 8 |cRXP_LOOT_Collected Dragon Egg|r. You need |cRXP_LOOT_Collectronic Module|r for this, which the quest gives you (Egg Collection)
    >>Kill |cRXP_ENEMY_Chromatic Whelp|r, |cRXP_ENEMY_Chromatic Dragonspawn|r or |cRXP_ENEMY_Chromatic Elite Guard|r. Loot 10 |cRXP_LOOT_Brilliant Chromatic Scale|r (Breastplate of the Chromatic Flight, Legplates of the Chromatic Defier, for each)
    .complete -4735,1
    .complete -5166,2
    .complete -5167,2
    .use 12287
    .mob Chromatic Whelp
    .mob Chromatic Dragonspawn
    .mob Chromatic Elite Guard
    .isOnQuest 4735,5166,5167
step
    .goto Burning Steppes,65.89,21.92
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Kibler|r
    .turnin -4862 >>Turn in En-Ay-Es-Tee-Why
    .turnin -4729 >>Turn in Kibler's Exotic Pets
    .target Kibler
step
    .goto Burning Steppes,65.24,24.00
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .turnin -4735 >>Turn in Egg Collection
    .target Tinkee Steamboil
step
    .goto Burning Steppes,84.74,69.02
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -5081 >>Turn in Maxwell's Mission
    .turnin -5102 >>Turn in General Drakkisath's Demise
    .target Marshal Maxwell
step
    .goto Eastern Plaguelands,26.52,10.36
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>|cRXP_WARN_Before you enter Stratholme: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5166,1 >>Breastplate of the Chromatic Flight
    +Ready to enter Stratholme
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Enter Stratholme with a group|r
    >>Kill |cRXP_ENEMY_Patchwork Horror|r, |cRXP_ENEMY_Bile Spewer|r or |cRXP_ENEMY_Venom Belcher|r. Loot 10 |cRXP_LOOT_Frayed Abomination Stitching|r (Breastplate of the Chromatic Flight)
    .complete -5166,4
    .mob Patchwork Horror
    .mob Bile Spewer
    .mob Venom Belcher
    .isOnQuest 5166
step
    .goto Western Plaguelands,69.70,73.20
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>The gate of Scholomance is locked. Somebody in the group needs the |cRXP_LOOT_Skeleton Key|r (The Key to Scholomance), or Lockpicking 280
    .itemcount 13704,<1
    +I have it, or somebody in my group can open it
step
    .goto Western Plaguelands,69.70,73.20
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>|cRXP_WARN_Before you enter Scholomance: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5167,1 >>Legplates of the Chromatic Defier
    +Ready to enter Scholomance
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Open |cRXP_PICK_Skin of Shadow|r. Loot 5 |cRXP_LOOT_Skin of Shadow|r (Legplates of the Chromatic Defier)
    .complete -5167,4
    .isOnQuest 5167
step
    .goto Western Plaguelands,43.60,70.40
    >>Open |cRXP_PICK_Blood of Heroes|r. Loot 10 |cRXP_LOOT_Blood of Heroes|r (Legplates of the Chromatic Defier, Breastplate of the Chromatic Flight, for each)
    .complete -5167,3
    .complete -5166,3
    .isOnQuest 5167,5166
step
    #label travel10
    .goto Western Plaguelands,39.37,66.78
    >>Talk to |cRXP_FRIENDLY_Jeziba|r
    .turnin -5166 >>Turn in Breastplate of the Chromatic Flight
    .turnin -5167 >>Turn in Legplates of the Chromatic Defier
    .target Jeziba
]])

-- Source: guides/alliance/dungeons/52_Scholomance_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 51-60
<< Alliance
#name 52 Scholomance quests (A)
#displayname Scholomance (from level 52)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Burning Steppes,65.24,24.00
    >>Start in: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>|cRXP_WARN_The quests for Scholomance, and those before them, open between level 52 and 60. This guide picks them all up before you go in, so at level 60 one trip does the most|r
    *Bring 15 gold for Mold Rhymes With...
    *Bring 2 Thorium Bar for Fire Plume Forged
    +Start collecting the quests
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .accept 4726 >>Accept Broodling Essence
    .target Tinkee Steamboil
step
    .goto Burning Steppes,59.19,32.29
    >>Open |cRXP_PICK_Broodling Essence|r. Loot 8 |cRXP_LOOT_Broodling Essence|r. You need |cRXP_LOOT_Draco-Incarcinatrix 900|r for this, which the quest gives you (Broodling Essence)
    .complete -4726,1
    .use 12284
    .isOnQuest 4726
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .turnin -4726 >>Turn in Broodling Essence
    .target Tinkee Steamboil
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .accept 4808 >>Accept Felnok Steelspring
    .target Tinkee Steamboil
    .isQuestTurnedIn 4726
step
    .goto Western Plaguelands,42.70,84.03
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r at Chillwind Camp
    .accept 5092 >>Accept Clear the Way
    .target Commander Ashlam Valorfist
step
    .goto Western Plaguelands,38.47,55.65
    >>Kill 10 |cRXP_ENEMY_Slavering Ghoul|r (Clear the Way)
    >>Kill 10 |cRXP_ENEMY_Skeletal Flayer|r (Clear the Way)
    .complete -5092,2
    .complete -5092,1
    .mob Slavering Ghoul
    .mob Skeletal Flayer
    .isOnQuest 5092
step
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r at Chillwind Camp
    .turnin -5092 >>Turn in Clear the Way
    .target Commander Ashlam Valorfist
step
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r at Chillwind Camp
    .accept 5097 >>Accept All Along the Watchtowers
    .target Commander Ashlam Valorfist
    .isQuestTurnedIn 5092
step
    .goto Western Plaguelands,40.05,71.60
    >>In the doorway of the tower: Go to |cRXP_PICK_Andorhal Tower One|r and do what the quest asks (All Along the Watchtowers)
    .complete -5097,1
    .use 12815
    .target Andorhal Tower One
    .isOnQuest 5097
step
    .goto Western Plaguelands,42.33,66.24
    >>In the doorway of the tower: Go to |cRXP_PICK_Andorhal Tower Two|r and do what the quest asks (All Along the Watchtowers)
    .complete -5097,2
    .use 12815
    .target Andorhal Tower Two
    .isOnQuest 5097
step
    .goto Western Plaguelands,44.30,63.25
    >>In the doorway of the tower: Go to |cRXP_PICK_Andorhal Tower Three|r and do what the quest asks (All Along the Watchtowers)
    .complete -5097,3
    .use 12815
    .target Andorhal Tower Three
    .isOnQuest 5097
step
    .goto Western Plaguelands,46.62,71.05
    >>In the doorway of the tower: Go to |cRXP_PICK_Andorhal Tower Four|r and do what the quest asks (All Along the Watchtowers)
    .complete -5097,4
    .use 12815
    .target Andorhal Tower Four
    .isOnQuest 5097
step
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r at Chillwind Camp
    .turnin -5097 >>Turn in All Along the Watchtowers
    .target Commander Ashlam Valorfist
step
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r at Chillwind Camp
    .accept 5533 >>Accept Scholomance (level 55)
    .target Commander Ashlam Valorfist
    .isQuestTurnedIn 5097
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r at Chillwind Camp
    .turnin -5533 >>Turn in Scholomance
    .target Alchemist Arbington
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r at Chillwind Camp
    .accept 5537 >>Accept Skeletal Fragments (level 55)
    .target Alchemist Arbington
    .isQuestTurnedIn 5533
step
    .goto Western Plaguelands,44.60,68.54
    >>Kill |cRXP_ENEMY_Skeletal Acolyte|r, |cRXP_ENEMY_Skeletal Executioner|r or |cRXP_ENEMY_Skeletal Warlord|r (elite, bring help). Loot 15 |cRXP_LOOT_Skeletal Fragments|r (Skeletal Fragments)
    .complete -5537,1
    .mob Skeletal Acolyte
    .mob Skeletal Executioner
    .mob Skeletal Warlord
    .isOnQuest 5537
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r at Chillwind Camp
    .turnin -5537 >>Turn in Skeletal Fragments
    .target Alchemist Arbington
step
    #label travel1
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r at Chillwind Camp
    .accept 5538 >>Accept Mold Rhymes With... (level 55)
    .target Alchemist Arbington
    *Mold Rhymes With...: you also need 15 gold
    .isQuestTurnedIn 5537
step
    #completewith travel2
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Winterspring,61.63,38.61
    >>Next stop: |cRXP_PICK_Winterspring|r
    >>Nearest flight point: |cRXP_PICK_Everlook, Winterspring|r
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r in Everlook, in or next to the inn
    .turnin -4808 >>Turn in Felnok Steelspring
    .target Felnok Steelspring
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r in Everlook, in or next to the inn
    .accept 4809 >>Accept Chillwind Horns
    .target Felnok Steelspring
    .isQuestTurnedIn 4808
step
    .goto Winterspring,66.52,51.22
    >>Kill |cRXP_ENEMY_Chillwind Chimaera|r. Loot 8 |cRXP_LOOT_Uncracked Chillwind Horn|r (Chillwind Horns)
    .complete -4809,1
    .mob Chillwind Chimaera
    .isOnQuest 4809
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r in Everlook, in or next to the inn
    .turnin -4809 >>Turn in Chillwind Horns
    .target Felnok Steelspring
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r in Everlook, in or next to the inn
    .accept 4810 >>Accept Return to Tinkee
    .target Felnok Steelspring
    .isQuestTurnedIn 4809
step
    .goto 2482,68.50,47.75
    >>Next stop: |cRXP_PICK_Mount Hyjal|r
    >>Nearest flight point: |cRXP_PICK_Mount Hyjal|r
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .accept 99036 >>Accept The Path of Frost (level 60) << Warrior/Shaman/Warlock
    .accept 99039 >>Accept The Path of Frost (level 60) << Paladin/Rogue/Priest
    .accept 99042 >>Accept The Path of Frost (level 60) << Hunter/Mage/Druid
    .target Loren Ravenlock
step
    .goto Tanaris,51.46,28.81
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Krinkle Goodsteel|r in Gadgetzan
    .turnin -5538 >>Turn in Mold Rhymes With...
    .target Krinkle Goodsteel
step
    .goto Tanaris,51.46,28.81
    >>Talk to |cRXP_FRIENDLY_Krinkle Goodsteel|r in Gadgetzan
    .accept 5801 >>Accept Fire Plume Forged (level 55)
    .target Krinkle Goodsteel
    *Fire Plume Forged: you also need 2 Thorium Bar
    .isQuestTurnedIn 5538
step
    #label travel2
    .goto Un'Goro Crater,48.86,47.01
    >>Next stop: |cRXP_PICK_Un'Goro Crater|r
    >>Nearest flight point: |cRXP_PICK_Marshal's Refuge, Un'Goro Crater|r
    >>Open |cRXP_PICK_Fire Plume Ridge Lava Lake|r. Loot |cRXP_LOOT_Unfinished Skeleton Key|r. You need |cRXP_LOOT_Skeleton Key Mold|r for this, which the quest gives you (Fire Plume Forged)
    .complete -5801,1
    .use 14644
    .isOnQuest 5801
step
    #completewith travel3
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .accept 7638 >>Accept Lord Grayson Shadowbreaker (level 60) << Dwarf Paladin/Human Paladin
    .target Duthorian Rall
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7638 >>Turn in Lord Grayson Shadowbreaker << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .accept 7637 >>Accept Emphasis on Sacrifice (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
    *Emphasis on Sacrifice: you also need 150 gold
    .isQuestTurnedIn 7638
step
    .goto Burning Steppes,65.24,24.00
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .turnin -4810 >>Turn in Return to Tinkee
    .target Tinkee Steamboil
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .accept 4734 >>Accept Egg Freezing (level 57)
    .target Tinkee Steamboil
    .isQuestTurnedIn 4810
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Spire: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 4734,1 >>Egg Freezing
    +Ready to enter Blackrock Spire
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Spire with a group|r
    >>Go to |cRXP_PICK_Rookery Egg|r and do what the quest asks (Egg Freezing)
    .complete -4734,1
    .use 12286
    .isOnQuest 4734
step
    .goto Burning Steppes,65.24,24.00
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .turnin -4734 >>Turn in Egg Freezing
    .target Tinkee Steamboil
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .accept 4735 >>Accept Egg Collection (level 57)
    .target Tinkee Steamboil
    .isQuestTurnedIn 4734
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Spire: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 4735,1 >>Egg Collection
    +Ready to enter Blackrock Spire
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Spire with a group|r
    >>Open |cRXP_PICK_Rookery Egg|r. Loot 8 |cRXP_LOOT_Collected Dragon Egg|r. You need |cRXP_LOOT_Collectronic Module|r for this, which the quest gives you (Egg Collection)
    .complete -4735,1
    .use 12287
    .isOnQuest 4735
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .accept 7623 >>Accept Lord Banehollow (level 60) << Warlock
    .target Gorzeeki Wildeyes
step
    .goto Burning Steppes,65.24,24.00
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .turnin -4735 >>Turn in Egg Collection
    .target Tinkee Steamboil
step
    #label travel3
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .accept 5522 >>Accept Leonid Barthalomew (level 57)
    .target Tinkee Steamboil
    .isQuestTurnedIn 4735
step << Shaman
    #completewith travel4
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Shaman
    .goto Ironforge,47.10,13.79
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Eldrun Stormbreaker|r
    .accept 97168 >>Accept Material Assistance (level 58) << Shaman
    .target Eldrun Stormbreaker
step << Shaman
    #label travel4
    .goto Ironforge,24.73,8.16
    >>Bring |cRXP_LOOT_Azerothian Diamond|r: from the auction house, a vendor or a profession (Material Assistance)
    *The arrow points to your next stop
    .complete -97168,1
    .isOnQuest 97168
step << Dwarf Paladin/Human Paladin
    #completewith travel5
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Ironforge,24.73,8.16
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_High Priest Rohan|r
    .turnin -7637 >>Turn in Emphasis on Sacrifice << Dwarf Paladin/Human Paladin
    .target High Priest Rohan
step << Dwarf Paladin/Human Paladin
    .goto Ironforge,24.73,8.16
    >>Talk to |cRXP_FRIENDLY_High Priest Rohan|r
    .accept 7639 >>Accept To Show Due Judgment (level 60) << Dwarf Paladin/Human Paladin
    .target High Priest Rohan
    .isQuestTurnedIn 7637
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7639 >>Turn in To Show Due Judgment << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    #label travel5
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .accept 7640 >>Accept Exorcising Terrordale (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
    .isQuestTurnedIn 7639
step << Warlock
    #completewith travel6
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    .goto Felwood,35.93,44.42
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Talonbranch Glade, Felwood|r
    >>Talk to |cRXP_FRIENDLY_Lord Banehollow|r
    .turnin -7623 >>Turn in Lord Banehollow << Warlock
    .target Lord Banehollow
step << Warlock
    .goto Felwood,35.93,44.42
    >>Talk to |cRXP_FRIENDLY_Lord Banehollow|r
    .accept 7624 >>Accept Ulathek the Traitor (level 60) << Warlock
    .target Lord Banehollow
    .isQuestTurnedIn 7623
step << Warlock
    .goto Felwood,40.76,48.42
    >>Kill |cRXP_ENEMY_Ulathek|r. Loot |cRXP_LOOT_The Traitor's Heart|r (Ulathek the Traitor)
    .complete -7624,1
    .mob Ulathek
    .isOnQuest 7624
step << Warlock
    .goto Felwood,35.93,44.42
    >>Talk to |cRXP_FRIENDLY_Lord Banehollow|r
    .turnin -7624 >>Turn in Ulathek the Traitor << Warlock
    .target Lord Banehollow
step << Warlock
    .goto Felwood,35.93,44.42
    >>Talk to |cRXP_FRIENDLY_Lord Banehollow|r
    .accept 7625 >>Accept Xorothian Stardust (level 60) << Warlock
    .target Lord Banehollow
    .isQuestTurnedIn 7624
step << Warlock
    #label travel6
    .goto Felwood,36.18,44.46
    >>Get |cRXP_LOOT_Xorothian Stardust|r from |cRXP_FRIENDLY_Ur'dan|r. You may have to buy it or do something for it (Xorothian Stardust)
    .complete -7625,1
    .target Ur'dan
    .isOnQuest 7625
step
    #completewith travel7
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r at Light's Hope Chapel
    .turnin -5522 >>Turn in Leonid Barthalomew
    .target Leonid Barthalomew the Revered
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r at Light's Hope Chapel
    .accept 5529 >>Accept Plagued Hatchlings (level 55)
    .target Betina Bigglezink
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r at Light's Hope Chapel
    .accept 4771 >>Accept Dawn's Gambit (level 57)
    .target Betina Bigglezink
    .isQuestTurnedIn 5522
step << Dwarf Paladin/Human Paladin
    .goto Eastern Plaguelands,11.23,21.10
    >>Kill 25 |cRXP_ENEMY_Terrordale Spirit|r. You need |cRXP_LOOT_Exorcism Censer|r for this, which the quest gives you (Exorcising Terrordale)
    .complete -7640,1
    .use 18752
    .mob Terrordale Spirit
    .isOnQuest 7640
step
    #label travel7
    .goto Western Plaguelands,70.22,73.71
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5382 >>Accept Doctor Theolen Krastinov, the Butcher (level 55)
    .target Eva Sarkhoff
step << Dwarf Paladin/Human Paladin
    #completewith travel8
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7640 >>Turn in Exorcising Terrordale << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .accept 7641 >>Accept The Work of Grimand Elmore (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
    .isQuestTurnedIn 7640
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r in the Dwarven District
    .turnin -7641 >>Turn in The Work of Grimand Elmore << Dwarf Paladin/Human Paladin
    .target Grimand Elmore
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r in the Dwarven District
    .accept 7642 >>Accept Collection of Goods (level 60) << Dwarf Paladin/Human Paladin
    .target Grimand Elmore
    *Collection of Goods: you also need 150 gold
    .isQuestTurnedIn 7641
step << Dwarf Paladin/Human Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Bring 6 |cRXP_LOOT_Arcanite Bar|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring 40 |cRXP_LOOT_Runecloth|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring 10 |cRXP_LOOT_Arthas' Tears|r: from the auction house, a vendor or a profession (Collection of Goods)
    *The arrow points to your next stop
    .complete -7642,4
    .complete -7642,3
    .complete -7642,2
    .isOnQuest 7642
step << Dwarf Paladin/Human Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>|cRXP_WARN_Before you enter Stratholme: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 7642,1 >>Collection of Goods << Dwarf Paladin/Human Paladin
    +Ready to enter Stratholme
step << Dwarf Paladin/Human Paladin
    #label travel8
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Enter Stratholme with a group|r
    >>Open |cRXP_PICK_Supply Crate|r or |cRXP_PICK_Stratholme Supply Crate|r. Loot 5 |cRXP_LOOT_Stratholme Holy Water|r (Collection of Goods)
    .complete -7642,1
    .isOnQuest 7642
step << Warlock
    #completewith travel9
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin -7625 >>Turn in Xorothian Stardust << Warlock
    .target Gorzeeki Wildeyes
step << Warlock
    #label travel9
    .goto Burning Steppes,12.44,31.63
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .accept 7629 >>Accept Imp Delivery (level 60) << Warlock
    .target Gorzeeki Wildeyes
    .isQuestTurnedIn 7625
step << Dwarf Paladin/Human Paladin
    #completewith travel10
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r in the Dwarven District
    .turnin -7642 >>Turn in Collection of Goods << Dwarf Paladin/Human Paladin
    .target Grimand Elmore
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r in the Dwarven District
    .accept 7648 >>Accept Grimand's Finest Work (level 60) << Dwarf Paladin/Human Paladin
    .target Grimand Elmore
    .isQuestTurnedIn 7642
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7648 >>Turn in Grimand's Finest Work << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .accept 7643 >>Accept Ancient Equine Spirit (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
    .isQuestTurnedIn 7648
step << Dwarf Paladin/Human Paladin
    #label travel10
    .goto Hillsbrad Foothills,52.19,55.48
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Get |cRXP_LOOT_Manna-Enriched Horse Feed|r from |cRXP_FRIENDLY_Merideth Carlson|r. In return, bring 20 |cRXP_LOOT_Enriched Manna Biscuit|r: from the auction house, a vendor or a profession (Ancient Equine Spirit)
    .complete -7643,1
    .target Merideth Carlson
    .isOnQuest 7643
step << Dwarf Paladin/Human Paladin
    #completewith inside1
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Dwarf Paladin/Human Paladin
    .goto Feralas,59.20,45.10
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Feathermoon, Feralas|r
    >>|cRXP_WARN_Before you enter Dire Maul: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 7643,1 >>Ancient Equine Spirit << Dwarf Paladin/Human Paladin
    *You get these inside: Blessed Arcanite Barding (Dwarf Paladin/Human Paladin only)
    +Ready to enter Dire Maul
step << Dwarf Paladin/Human Paladin
    #completewith inside1
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_On the way in Dire Maul|r
    >>Chase |cRXP_ENEMY_Pusillin|r through the east wing and kill him. Loot the |cRXP_LOOT_Crescent Key|r: it opens the west and north wings. One in the group is enough
    .itemcount 18249,<1
    .collect 18249,1
step << Dwarf Paladin/Human Paladin
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Enter Dire Maul with a group|r
    >>Talk to |cRXP_FRIENDLY_Ancient Equine Spirit|r
    .turnin -7643 >>Turn in Ancient Equine Spirit << Dwarf Paladin/Human Paladin
    .target Ancient Equine Spirit
step << Dwarf Paladin/Human Paladin
    #label inside1
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Ancient Equine Spirit|r
    .accept 7644 >>Accept Blessed Arcanite Barding (level 60) << Dwarf Paladin/Human Paladin
    .target Ancient Equine Spirit
    .isQuestTurnedIn 7643
step
    #completewith travel12
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7644 >>Turn in Blessed Arcanite Barding << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .accept 7646 >>Accept The Divination Scryer (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
    .isQuestTurnedIn 7644
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,43.45,83.73
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Bring |cRXP_LOOT_Azerothian Diamond|r: from the auction house, a vendor or a profession (The Divination Scryer)
    *The arrow points to your next stop
    .complete -7646,1
    .isOnQuest 7646
step
    .goto Western Plaguelands,43.45,83.73
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Weldon Barov|r at Chillwind Camp
    .accept 5343 >>Accept Barov Family Fortune
    .target Weldon Barov
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r at Chillwind Camp
    .turnin -5801 >>Turn in Fire Plume Forged
    .target Alchemist Arbington
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r at Chillwind Camp
    .accept 5803 >>Accept Araj's Scarab (level 55)
    .target Alchemist Arbington
    .isQuestTurnedIn 5801
step
    .goto Western Plaguelands,45.27,69.21
    >>Open |cRXP_PICK_Araj's Phylactery|r. Loot |cRXP_LOOT_Araj's Scarab|r (Araj's Scarab)
    .complete -5803,1
    .isOnQuest 5803
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,44.60,68.54
    >>Kill |cRXP_ENEMY_Fallen Hero|r, |cRXP_ENEMY_Skeletal Warlord|r or |cRXP_ENEMY_Flesh Golem|r (elite, bring help). Loot |cRXP_LOOT_Pristine Black Diamond|r (The Divination Scryer)
    .complete -7646,2
    .mob Fallen Hero
    .mob Skeletal Warlord
    .mob Flesh Golem
    .isOnQuest 7646
step << Shaman
    .goto Western Plaguelands,44.60,68.54
    >>Kill |cRXP_ENEMY_Fallen Hero|r, |cRXP_ENEMY_Skeletal Warlord|r or |cRXP_ENEMY_Flesh Golem|r (elite, bring help). Loot |cRXP_LOOT_Pristine Black Diamond|r (Material Assistance)
    .complete -97168,2
    .mob Fallen Hero
    .mob Skeletal Warlord
    .mob Flesh Golem
    .isOnQuest 97168
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r at Chillwind Camp
    .turnin -5803 >>Turn in Araj's Scarab
    .target Alchemist Arbington
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r at Chillwind Camp
    .accept 5505 >>Accept The Key to Scholomance (level 55)
    .target Alchemist Arbington
    .isQuestTurnedIn 5803
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r at Chillwind Camp
    *The Skeleton Key opens the gate of Scholomance
    .turnin -5505 >>Turn in The Key to Scholomance
    .target Alchemist Arbington
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7646 >>Turn in The Divination Scryer << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .accept 7647 >>Accept Judgment and Redemption (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
    .isQuestTurnedIn 7646
step << Shaman
    .goto Ironforge,47.10,13.79
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Eldrun Stormbreaker|r
    .turnin -97168 >>Turn in Material Assistance << Shaman
    .target Eldrun Stormbreaker
step << Shaman
    .goto Ironforge,47.10,13.79
    >>Talk to |cRXP_FRIENDLY_Eldrun Stormbreaker|r
    .accept 97169 >>Accept The Darkreaver Menace (level 58) << Shaman
    .target Eldrun Stormbreaker
    .isQuestTurnedIn 97168
step
    >>|cRXP_WARN_You now have every quest for Scholomance that starts outside. If one isn't ticked, go back and get it|r
    .accept 5343,1 >>Barov Family Fortune
    .accept 5529,1 >>Plagued Hatchlings
    .accept 5382,1 >>Doctor Theolen Krastinov, the Butcher
    .accept 4771,1 >>Dawn's Gambit
    .accept 97169,1 >>The Darkreaver Menace << Shaman
    .accept 7629,1 >>Imp Delivery << Warlock
    .accept 7647,1 >>Judgment and Redemption << Dwarf Paladin/Human Paladin
    .accept 99036,1 >>The Path of Frost << Warrior/Shaman/Warlock
    .accept 99039,1 >>The Path of Frost << Paladin/Rogue/Priest
    .accept 99042,1 >>The Path of Frost << Hunter/Mage/Druid
    *Next, outside the instance: Judgment and Redemption << Dwarf Paladin/Human Paladin
    +I have all the quests for Scholomance
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,69.70,73.20
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Open |cRXP_LOOT_Lord Grayson's Satchel|r, which the quest gives you: |cRXP_LOOT_Blessed Arcanite Barding|r is in it (Judgment and Redemption)
    *The arrow points to your next stop
    .complete -7647,2
    .use 18804
    .isOnQuest 7647
step
    .goto Western Plaguelands,69.70,73.20
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>The gate of Scholomance is locked. Somebody in the group needs the |cRXP_LOOT_Skeleton Key|r (The Key to Scholomance), or Lockpicking 280
    .itemcount 13704,<1
    +I have it, or somebody in my group can open it
step
    .goto Western Plaguelands,69.70,73.20
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>|cRXP_WARN_Before you enter Scholomance: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5343,1 >>Barov Family Fortune
    .accept 5529,1 >>Plagued Hatchlings
    .accept 5382,1 >>Doctor Theolen Krastinov, the Butcher
    .accept 4771,1 >>Dawn's Gambit
    .accept 97169,1 >>The Darkreaver Menace << Shaman
    .accept 7629,1 >>Imp Delivery << Warlock
    .accept 7647,1 >>Judgment and Redemption << Dwarf Paladin/Human Paladin
    .accept 99036,1 >>The Path of Frost << Warrior/Shaman/Warlock
    .accept 99039,1 >>The Path of Frost << Paladin/Rogue/Priest
    .accept 99042,1 >>The Path of Frost << Hunter/Mage/Druid
    +Ready to enter Scholomance
step
    #completewith inside3
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Along the way in Scholomance|r
    >>Kill 20 |cRXP_ENEMY_Plagued Hatchling|r (Plagued Hatchlings)
    .complete -5529,1
    .mob Plagued Hatchling
    .isOnQuest 5529
step << Warlock
    #completewith inside3
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Along the way in Scholomance|r
    >>Go to |cRXP_PICK_J'eevee|r and do what the quest asks (Imp Delivery)
    .complete -7629,1
    .use 18688
    .target J'eevee
    .isOnQuest 7629
step << Shaman/Warlock/Warrior
    #completewith inside4
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Along the way in Scholomance|r
    >>Get |cRXP_LOOT_Corrupted Boots of the Harbinger|r. Check the quest log for where (The Path of Frost)
    .complete -99036,1
    .isOnQuest 99036
step << Paladin/Priest/Rogue
    #completewith inside5
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Along the way in Scholomance|r
    >>Get |cRXP_LOOT_Corrupted Boots of the Sentinel|r. Check the quest log for where (The Path of Frost)
    .complete -99039,1
    .isOnQuest 99039
step << Druid/Hunter/Mage
    #completewith inside6
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Along the way in Scholomance|r
    >>Get |cRXP_LOOT_Corrupted Boots of the Warden|r. Check the quest log for where (The Path of Frost)
    .complete -99042,1
    .isOnQuest 99042
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Open |cRXP_PICK_The Deed to Southshore|r. Loot |cRXP_LOOT_The Deed to Southshore|r (Barov Family Fortune)
    .complete -5343,3
    .isOnQuest 5343
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Open |cRXP_PICK_The Deed to Tarren Mill|r. Loot |cRXP_LOOT_The Deed to Tarren Mill|r (Barov Family Fortune)
    .complete -5343,4
    .isOnQuest 5343
step
    #completewith inside2
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_On the way in Scholomance|r
    >>Kill |cRXP_ENEMY_Rattlegore|r. Loot the |cRXP_LOOT_Viewing Room Key|r: it opens the room for |cRXP_LOOT_Dawn's Gambit|r. One in the group is enough
    .itemcount 13873,<1
    .collect 13873,1
step << Shaman
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Kill |cRXP_ENEMY_Death Knight Darkreaver|r. Loot |cRXP_LOOT_Darkreaver's Head|r (The Darkreaver Menace)
    .complete -97169,1
    .mob Death Knight Darkreaver
    .isOnQuest 97169
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Use the |cRXP_LOOT_Divination Scryer|r in Rattlegore's room in the basement. Beat the spirits that come, then kill |cRXP_ENEMY_Death Knight Darkreaver|r and talk to his fallen charger (Judgment and Redemption)
    .complete -7647,1
    .use 18746
    .isOnQuest 7647
step << Dwarf Paladin/Human Paladin
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Talk to |cRXP_FRIENDLY_Darkreaver's Fallen Charger|r
    .turnin -7647 >>Turn in Judgment and Redemption << Dwarf Paladin/Human Paladin
    .target Darkreaver's Fallen Charger
step
    #label inside2
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Place Dawn's Gambit (Dawn's Gambit)
    +Dawn's Gambit: part 2 done
    .use 12368
    .isOnQuest 4771
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Kill |cRXP_ENEMY_Vectus|r. You need |cRXP_LOOT_Dawn's Gambit|r for this, which the quest gives you (Dawn's Gambit)
    .complete -4771,1
    .complete -4771,2
    .use 12368
    .mob Vectus
    .isOnQuest 4771
step << Shaman/Warlock/Warrior
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Kill |cRXP_ENEMY_Ras Frostwhisper|r. Loot |cRXP_LOOT_Everfrost Sample|r (The Path of Frost)
    .complete -99036,2
    .mob Ras Frostwhisper
    .isOnQuest 99036
step << Paladin/Priest/Rogue
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Kill |cRXP_ENEMY_Ras Frostwhisper|r. Loot |cRXP_LOOT_Everfrost Sample|r (The Path of Frost)
    .complete -99039,2
    .mob Ras Frostwhisper
    .isOnQuest 99039
step << Druid/Hunter/Mage
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Kill |cRXP_ENEMY_Ras Frostwhisper|r. Loot |cRXP_LOOT_Everfrost Sample|r (The Path of Frost)
    .complete -99042,2
    .mob Ras Frostwhisper
    .isOnQuest 99042
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Open |cRXP_PICK_The Deed to Brill|r. Loot |cRXP_LOOT_The Deed to Brill|r (Barov Family Fortune)
    .complete -5343,1
    .isOnQuest 5343
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Kill |cRXP_ENEMY_Doctor Theolen Krastinov|r (Doctor Theolen Krastinov, the Butcher)
    +Doctor Theolen Krastinov, the Butcher: part 1 done
    .mob Doctor Theolen Krastinov
    .isOnQuest 5382
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Go to |cRXP_PICK_Remains of Eva Sarkhoff|r and do what the quest asks (Doctor Theolen Krastinov, the Butcher)
    >>Go to |cRXP_PICK_Remains of Lucien Sarkhoff|r and do what the quest asks (Doctor Theolen Krastinov, the Butcher)
    .complete -5382,1
    .complete -5382,2
    .complete -5382,3
    .isOnQuest 5382
step
    #label inside3
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Open |cRXP_PICK_The Deed to Caer Darrow|r. Loot |cRXP_LOOT_The Deed to Caer Darrow|r (Barov Family Fortune)
    .complete -5343,2
    .isOnQuest 5343
step << Shaman/Warlock/Warrior
    #label inside4
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>He comes once the six bosses in the rooms around his are dead: Instructor Malicia, Doctor Theolen Krastinov, Lorekeeper Polkelt, The Ravenian, Lord Alexei Barov and Lady Illucia Barov
    >>Kill |cRXP_ENEMY_Darkmaster Gandling|r. Loot |cRXP_LOOT_Gandling's Signet Ring|r (The Path of Frost)
    .complete -99036,3
    .mob Darkmaster Gandling
    .isOnQuest 99036
step << Paladin/Priest/Rogue
    #label inside5
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>He comes once the six bosses in the rooms around his are dead: Instructor Malicia, Doctor Theolen Krastinov, Lorekeeper Polkelt, The Ravenian, Lord Alexei Barov and Lady Illucia Barov
    >>Kill |cRXP_ENEMY_Darkmaster Gandling|r. Loot |cRXP_LOOT_Gandling's Signet Ring|r (The Path of Frost)
    .complete -99039,3
    .mob Darkmaster Gandling
    .isOnQuest 99039
step << Druid/Hunter/Mage
    #label inside6
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>He comes once the six bosses in the rooms around his are dead: Instructor Malicia, Doctor Theolen Krastinov, Lorekeeper Polkelt, The Ravenian, Lord Alexei Barov and Lady Illucia Barov
    >>Kill |cRXP_ENEMY_Darkmaster Gandling|r. Loot |cRXP_LOOT_Gandling's Signet Ring|r (The Path of Frost)
    .complete -99042,3
    .mob Darkmaster Gandling
    .isOnQuest 99042
step << Warlock
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Before you leave Scholomance: get what is still missing|r
    >>Go to |cRXP_PICK_J'eevee|r and do what the quest asks (Imp Delivery)
    .complete -7629,1
    .use 18688
    .target J'eevee
    .isOnQuest 7629
step << Shaman/Warlock/Warrior
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Before you leave Scholomance: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Boots of the Harbinger|r. Check the quest log for where (The Path of Frost)
    .complete -99036,1
    .isOnQuest 99036
step << Paladin/Priest/Rogue
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Before you leave Scholomance: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Boots of the Sentinel|r. Check the quest log for where (The Path of Frost)
    .complete -99039,1
    .isOnQuest 99039
step << Druid/Hunter/Mage
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Before you leave Scholomance: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Boots of the Warden|r. Check the quest log for where (The Path of Frost)
    .complete -99042,1
    .isOnQuest 99042
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Before you leave Scholomance: get what is still missing|r
    >>Kill 20 |cRXP_ENEMY_Plagued Hatchling|r (Plagued Hatchlings)
    .complete -5529,1
    .mob Plagued Hatchling
    .isOnQuest 5529
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin -5382 >>Turn in Doctor Theolen Krastinov, the Butcher
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5515 >>Accept Krastinov's Bag of Horrors (level 55)
    .target Eva Sarkhoff
    .isQuestTurnedIn 5382
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Before you enter Scholomance: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5515,1 >>Krastinov's Bag of Horrors
    +Ready to enter Scholomance
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Kill |cRXP_ENEMY_Jandice Barov|r. Loot |cRXP_LOOT_Krastinov's Bag of Horrors|r (Krastinov's Bag of Horrors)
    .complete -5515,1
    .mob Jandice Barov
    .isOnQuest 5515
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin -5515 >>Turn in Krastinov's Bag of Horrors
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5384 >>Accept Kirtonos the Herald (level 55)
    .target Eva Sarkhoff
    .isQuestTurnedIn 5515
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Before you enter Scholomance: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5384,1 >>Kirtonos the Herald
    +Ready to enter Scholomance
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Put the |cRXP_LOOT_Blood of Innocents|r, which the quest gives you, in the |cRXP_PICK_brazier|r on the porch to summon him
    >>Kill |cRXP_ENEMY_Kirtonos the Herald|r (Kirtonos the Herald)
    .complete -5384,1
    .use 13523
    .mob Kirtonos the Herald
    .isOnQuest 5384
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin -5384 >>Turn in Kirtonos the Herald
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r in Caer Darrow
    .accept 5461 >>Accept The Human, Ras Frostwhisper (level 57)
    .target Magistrate Marduke
    .isQuestTurnedIn 5384
step
    .goto Western Plaguelands,43.45,83.73
    >>Talk to |cRXP_FRIENDLY_Weldon Barov|r at Chillwind Camp
    .turnin -5343 >>Turn in Barov Family Fortune
    .target Weldon Barov
step
    .goto Arathi Highlands,18.50,66.20
    >>Next stop: |cRXP_PICK_Arathi Highlands|r
    >>Nearest flight point: |cRXP_PICK_Refuge Pointe, Arathi Highlands|r
    >>Open |cRXP_PICK_Keepsake of Remembrance|r. Loot |cRXP_LOOT_Keepsake of Remembrance|r (The Human, Ras Frostwhisper)
    .complete -5461,1
    .isOnQuest 5461
step
    .goto Western Plaguelands,70.57,74.11
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r in Caer Darrow
    .turnin -5461 >>Turn in The Human, Ras Frostwhisper
    .target Magistrate Marduke
step
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r in Caer Darrow
    .accept 5462 >>Accept The Dying, Ras Frostwhisper (level 57)
    .target Magistrate Marduke
    .isQuestTurnedIn 5461
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r at Light's Hope Chapel
    .turnin -4771 >>Turn in Dawn's Gambit
    .turnin -5529 >>Turn in Plagued Hatchlings
    .target Betina Bigglezink
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r at Light's Hope Chapel
    .turnin -5462 >>Turn in The Dying, Ras Frostwhisper
    .target Leonid Barthalomew the Revered
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r at Light's Hope Chapel
    .accept 5463 >>Accept Menethil's Gift (level 57)
    .target Leonid Barthalomew the Revered
    .isQuestTurnedIn 5462
step
    .goto Eastern Plaguelands,26.52,10.36
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>|cRXP_WARN_Before you enter Stratholme: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5463,1 >>Menethil's Gift
    *You get these inside: Menethil's Gift
    +Ready to enter Stratholme
step
    #completewith next
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_On the way in Stratholme|r
    >>|cRXP_ENEMY_Magistrate Barthilas|r drops the |cRXP_LOOT_Key to the City|r. It opens the Service Entrance, a shortcut on later runs
    .itemcount 12382,<1
    .collect 12382,1
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Enter Stratholme with a group|r
    >>The gate to Ramstein and the Baron opens once Baroness Anastari, Nerub'enkan, Maleki the Pallid and the acolytes in their ziggurats are dead
    >>It is the glowing rune on the floor of Baron Rivendare's room
    >>Click |cRXP_PICK_Menethil's Gift|r
    .turnin -5463 >>Turn in Menethil's Gift
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>It is the glowing rune on the floor of Baron Rivendare's room
    >>Click |cRXP_PICK_Menethil's Gift|r
    .accept 5464 >>Accept Menethil's Gift (level 57)
    .isQuestTurnedIn 5463
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r at Light's Hope Chapel
    .turnin -5464 >>Turn in Menethil's Gift
    .target Leonid Barthalomew the Revered
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r at Light's Hope Chapel
    .accept 5465 >>Accept Soulbound Keepsake (level 57)
    .target Leonid Barthalomew the Revered
    .isQuestTurnedIn 5464
step
    .goto Western Plaguelands,70.57,74.11
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r in Caer Darrow
    .turnin -5465 >>Turn in Soulbound Keepsake
    .target Magistrate Marduke
step
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r in Caer Darrow
    .accept 5466 >>Accept The Lich, Ras Frostwhisper (level 57)
    .target Magistrate Marduke
    .isQuestTurnedIn 5465
step
    .goto Western Plaguelands,69.70,73.20
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>|cRXP_WARN_Before you enter Scholomance: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5466,1 >>The Lich, Ras Frostwhisper
    +Ready to enter Scholomance
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Kill |cRXP_ENEMY_Ras Frostwhisper|r. Loot |cRXP_LOOT_Human Head of Ras Frostwhisper|r. You need |cRXP_LOOT_Soulbound Keepsake|r for this, which the quest gives you (The Lich, Ras Frostwhisper)
    .complete -5466,1
    .use 13752
    .mob Ras Frostwhisper
    .isOnQuest 5466
step
    #label travel12
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r in Caer Darrow
    .turnin -5466 >>Turn in The Lich, Ras Frostwhisper
    .target Magistrate Marduke
step << Shaman
    #completewith travel13
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Shaman
    #label travel13
    .goto Ironforge,47.10,13.79
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Eldrun Stormbreaker|r
    .turnin -97169 >>Turn in The Darkreaver Menace << Shaman
    .target Eldrun Stormbreaker
step << Warlock
    #completewith travel14
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    #label travel14
    .goto Burning Steppes,12.44,31.63
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin -7629 >>Turn in Imp Delivery << Warlock
    .target Gorzeeki Wildeyes
step
    #completewith travel15
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    #label travel15
    .goto 2482,68.50,47.75
    >>Next stop: |cRXP_PICK_Mount Hyjal|r
    >>Nearest flight point: |cRXP_PICK_Mount Hyjal|r
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .turnin -99036 >>Turn in The Path of Frost << Warrior/Shaman/Warlock
    .turnin -99039 >>Turn in The Path of Frost << Paladin/Rogue/Priest
    .turnin -99042 >>Turn in The Path of Frost << Hunter/Mage/Druid
    .target Loren Ravenlock
]])

-- Source: guides/alliance/dungeons/52_Stratholme_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 51-60
<< Alliance
#name 52 Stratholme quests (A)
#displayname Stratholme (from level 52)

step
    #completewith travel1
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto 2482,68.50,47.75
    >>Start in: |cRXP_PICK_Mount Hyjal|r
    >>Nearest flight point: |cRXP_PICK_Mount Hyjal|r
    >>|cRXP_WARN_The quests for Stratholme, and those before them, open between level 52 and 60. This guide picks them all up before you go in, so at level 60 one trip does the most|r
    +Start collecting the quests
step
    #label travel1
    .goto 2482,68.50,47.75
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .accept 98979 >>Accept The Weight of the World (level 60) << Paladin/Rogue/Priest
    .accept 98981 >>Accept The Weight of the World (level 60) << Warrior/Shaman/Warlock
    .accept 99004 >>Accept The Weight of the World (level 60) << Hunter/Mage/Druid
    .target Loren Ravenlock
step
    #completewith travel2
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,28.52,75.86
    >>Next stop: |cRXP_PICK_Stranglethorn Vale|r
    >>Nearest flight point: |cRXP_PICK_Booty Bay, Stranglethorn Vale|r
    >>Talk to |cRXP_FRIENDLY_Pix Xizzix|r in Booty Bay
    .accept 83934 >>Accept Show Me the Money! (level 55)
    .target Pix Xizzix
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .accept 7638 >>Accept Lord Grayson Shadowbreaker (level 60) << Dwarf Paladin/Human Paladin
    .target Duthorian Rall
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7638 >>Turn in Lord Grayson Shadowbreaker << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .accept 7637 >>Accept Emphasis on Sacrifice (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
    *Emphasis on Sacrifice: you also need 150 gold
    .isQuestTurnedIn 7638
step << Dwarf Paladin/Human Paladin
    .goto Ironforge,24.73,8.16
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_High Priest Rohan|r
    .turnin -7637 >>Turn in Emphasis on Sacrifice << Dwarf Paladin/Human Paladin
    .target High Priest Rohan
step << Dwarf Paladin/Human Paladin
    .goto Ironforge,24.73,8.16
    >>Talk to |cRXP_FRIENDLY_High Priest Rohan|r
    .accept 7639 >>Accept To Show Due Judgment (level 60) << Dwarf Paladin/Human Paladin
    .target High Priest Rohan
    .isQuestTurnedIn 7637
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7639 >>Turn in To Show Due Judgment << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .accept 7640 >>Accept Exorcising Terrordale (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
    .isQuestTurnedIn 7639
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5542 >>Accept Demon Dogs
    .accept 5543 >>Accept Blood Tinged Skies
    .accept 5544 >>Accept Carrion Grubbage
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,38.04,59.29
    >>Kill 20 |cRXP_ENEMY_Plaguehound Runt|r (Demon Dogs)
    .complete -5542,1
    .mob Plaguehound Runt
    .isOnQuest 5542
step
    .goto Eastern Plaguelands,47.07,65.34
    >>Kill 30 |cRXP_ENEMY_Plaguebat|r (Blood Tinged Skies)
    .complete -5543,1
    .mob Plaguebat
    .isOnQuest 5543
step << Paladin
    .goto Eastern Plaguelands,53.44,58.54
    >>Talk to |cRXP_FRIENDLY_Orthas|r
    .accept 84318 >>Accept Oi! (level 54) << Paladin
    .target Orthas
step << Paladin
    .goto Eastern Plaguelands,53.47,58.58
    >>Open |cRXP_PICK_Orthas's Hammer|r. Loot |cRXP_LOOT_Ornate Warhammer|r (Oi!)
    .complete -84318,1
    .isOnQuest 84318
step << Paladin
    .goto Eastern Plaguelands,53.44,58.54
    >>Talk to |cRXP_FRIENDLY_Orthas|r
    .turnin -84318 >>Turn in Oi! << Paladin
    .target Orthas
step << Paladin
    .goto Eastern Plaguelands,53.44,58.54
    >>Talk to |cRXP_FRIENDLY_Orthas|r
    .accept 84319 >>Accept Oh No Ye Don't! (level 54) << Paladin
    .target Orthas
    .isQuestTurnedIn 84318
step
    .goto Eastern Plaguelands,48.06,49.08
    >>Kill 5 |cRXP_ENEMY_Plaguehound|r (Demon Dogs)
    .complete -5542,2
    .mob Plaguehound
    .isOnQuest 5542
step
    .goto Eastern Plaguelands,50.97,45.73
    >>Kill |cRXP_ENEMY_Carrion Grub|r. Loot 15 |cRXP_LOOT_Slab of Carrion Worm Meat|r (Carrion Grubbage)
    .complete -5544,1
    .mob Carrion Grub
    .isOnQuest 5544
step
    .goto Eastern Plaguelands,27.40,32.90
    >>Kill 5 |cRXP_ENEMY_Frenzied Plaguehound|r (Demon Dogs)
    .complete -5542,3
    .mob Frenzied Plaguehound
    .isOnQuest 5542
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin -5543 >>Turn in Blood Tinged Skies
    .turnin -5542 >>Turn in Demon Dogs
    .turnin -5544 >>Turn in Carrion Grubbage
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5742 >>Accept Redemption
    .target Tirion Fordring
    .isQuestTurnedIn 5542
    .isQuestTurnedIn 5543
    .isQuestTurnedIn 5544
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r again (Redemption)
    .complete -5742,1
    .target Tirion Fordring
    .isOnQuest 5742
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin -5742 >>Turn in Redemption
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5781 >>Accept Of Forgotten Memories
    .target Tirion Fordring
    .isQuestTurnedIn 5742
step
    .goto Western Plaguelands,70.22,73.71
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5382 >>Accept Doctor Theolen Krastinov, the Butcher (level 55)
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,69.70,73.20
    >>The gate of Scholomance is locked. Somebody in the group needs the |cRXP_LOOT_Skeleton Key|r (The Key to Scholomance), or Lockpicking 280
    .itemcount 13704,<1
    +I have it, or somebody in my group can open it
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Before you enter Scholomance: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5382,1 >>Doctor Theolen Krastinov, the Butcher
    +Ready to enter Scholomance
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Kill |cRXP_ENEMY_Doctor Theolen Krastinov|r (Doctor Theolen Krastinov, the Butcher)
    +Doctor Theolen Krastinov, the Butcher: part 1 done
    .mob Doctor Theolen Krastinov
    .isOnQuest 5382
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Go to |cRXP_PICK_Remains of Eva Sarkhoff|r and do what the quest asks (Doctor Theolen Krastinov, the Butcher)
    >>Go to |cRXP_PICK_Remains of Lucien Sarkhoff|r and do what the quest asks (Doctor Theolen Krastinov, the Butcher)
    .complete -5382,1
    .complete -5382,2
    .complete -5382,3
    .isOnQuest 5382
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin -5382 >>Turn in Doctor Theolen Krastinov, the Butcher
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5515 >>Accept Krastinov's Bag of Horrors (level 55)
    .target Eva Sarkhoff
    .isQuestTurnedIn 5382
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Before you enter Scholomance: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5515,1 >>Krastinov's Bag of Horrors
    +Ready to enter Scholomance
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Kill |cRXP_ENEMY_Jandice Barov|r. Loot |cRXP_LOOT_Krastinov's Bag of Horrors|r (Krastinov's Bag of Horrors)
    .complete -5515,1
    .mob Jandice Barov
    .isOnQuest 5515
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin -5515 >>Turn in Krastinov's Bag of Horrors
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5384 >>Accept Kirtonos the Herald (level 55)
    .target Eva Sarkhoff
    .isQuestTurnedIn 5515
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Before you enter Scholomance: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5384,1 >>Kirtonos the Herald
    +Ready to enter Scholomance
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Put the |cRXP_LOOT_Blood of Innocents|r, which the quest gives you, in the |cRXP_PICK_brazier|r on the porch to summon him
    >>Kill |cRXP_ENEMY_Kirtonos the Herald|r (Kirtonos the Herald)
    .complete -5384,1
    .use 13523
    .mob Kirtonos the Herald
    .isOnQuest 5384
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .turnin -5384 >>Turn in Kirtonos the Herald
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r in Caer Darrow
    .accept 5461 >>Accept The Human, Ras Frostwhisper (level 57)
    .target Magistrate Marduke
    .isQuestTurnedIn 5384
step
    .goto Arathi Highlands,29.30,64.90
    >>Next stop: |cRXP_PICK_Arathi Highlands|r
    >>Nearest flight point: |cRXP_PICK_Refuge Pointe, Arathi Highlands|r
    >>Open |cRXP_PICK_Keepsake of Remembrance|r. Loot |cRXP_LOOT_Keepsake of Remembrance|r (The Human, Ras Frostwhisper)
    .complete -5461,1
    .isOnQuest 5461
step
    .goto Western Plaguelands,70.57,74.11
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r in Caer Darrow
    .turnin -5461 >>Turn in The Human, Ras Frostwhisper
    .target Magistrate Marduke
step
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r in Caer Darrow
    .accept 5462 >>Accept The Dying, Ras Frostwhisper (level 57)
    .target Magistrate Marduke
    .isQuestTurnedIn 5461
step
    .goto Eastern Plaguelands,23.85,74.22
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>At the Undercroft: Kill |cRXP_ENEMY_Mercutio Filthgorger|r. Loot |cRXP_LOOT_Taelan's Hammer|r (Of Forgotten Memories)
    .complete -5781,1
    .mob Mercutio Filthgorger
    .isOnQuest 5781
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin -5781 >>Turn in Of Forgotten Memories
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5845 >>Accept Of Lost Honor
    .target Tirion Fordring
    .isQuestTurnedIn 5781
step
    .goto Eastern Plaguelands,69.93,53.72
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Caretaker Alen|r at Light's Hope Chapel
    .accept 5281 >>Accept The Restless Souls (level 55)
    .target Caretaker Alen
step
    .goto Eastern Plaguelands,71.63,50.09
    >>Talk to |cRXP_FRIENDLY_Duke Nicholas Zverenhoff|r at Light's Hope Chapel
    .accept 5251 >>Accept The Archivist (level 55)
    .target Duke Nicholas Zverenhoff
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r at Light's Hope Chapel
    .accept 5212 >>Accept The Flesh Does Not Lie (level 55)
    .target Betina Bigglezink
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r at Light's Hope Chapel
    .accept 5243 >>Accept Houses of the Holy (level 55)
    .target Leonid Barthalomew the Revered
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r at Light's Hope Chapel
    .turnin -5462 >>Turn in The Dying, Ras Frostwhisper
    .target Leonid Barthalomew the Revered
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r at Light's Hope Chapel
    .accept 5463 >>Accept Menethil's Gift (level 57)
    .target Leonid Barthalomew the Revered
    .isQuestTurnedIn 5462
step
    .goto Eastern Plaguelands,70.88,48.43
    >>Talk to |cRXP_FRIENDLY_Smokey LaRue|r at Light's Hope Chapel
    .accept 5214 >>Accept The Great Ezra Grimm (level 55)
    .target Smokey LaRue
step
    .goto Eastern Plaguelands,62.53,26.81
    >>Open |cRXP_PICK_Symbol of Lost Honor|r. Loot |cRXP_LOOT_Symbol of Lost Honor|r (Of Lost Honor)
    .complete -5845,1
    .isOnQuest 5845
step << Paladin
    .goto Eastern Plaguelands,27.47,23.15
    >>In Plaguewood: Kill |cRXP_ENEMY_Stitched Horror|r. Loot |cRXP_LOOT_Partially-Digested Plate Armor|r (Oh No Ye Don't!)
    .complete -84319,1
    .mob Stitched Horror
    .isOnQuest 84319
step << Dwarf Paladin/Human Paladin
    .goto Eastern Plaguelands,11.23,21.10
    >>Kill 25 |cRXP_ENEMY_Terrordale Spirit|r. You need |cRXP_LOOT_Exorcism Censer|r for this, which the quest gives you (Exorcising Terrordale)
    .complete -7640,1
    .use 18752
    .mob Terrordale Spirit
    .isOnQuest 7640
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin -5845 >>Turn in Of Lost Honor
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5846 >>Accept Of Love and Family
    .target Tirion Fordring
    .isQuestTurnedIn 5845
step
    .goto Western Plaguelands,65.77,75.37
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Artist Renfray|r
    .turnin -5846 >>Turn in Of Love and Family
    .target Artist Renfray
step
    .goto Western Plaguelands,65.77,75.37
    >>Talk to |cRXP_FRIENDLY_Artist Renfray|r
    .accept 5848 >>Accept Of Love and Family
    .target Artist Renfray
    .isQuestTurnedIn 5846
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7640 >>Turn in Exorcising Terrordale << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .accept 7641 >>Accept The Work of Grimand Elmore (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
    .isQuestTurnedIn 7640
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r in the Dwarven District
    .turnin -7641 >>Turn in The Work of Grimand Elmore << Dwarf Paladin/Human Paladin
    .target Grimand Elmore
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r in the Dwarven District
    .accept 7642 >>Accept Collection of Goods (level 60) << Dwarf Paladin/Human Paladin
    .target Grimand Elmore
    *Collection of Goods: you also need 150 gold
    .isQuestTurnedIn 7641
step << Paladin
    .goto Eastern Plaguelands,53.44,58.54
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Orthas|r
    .turnin -84319 >>Turn in Oh No Ye Don't! << Paladin
    .target Orthas
step << Paladin
    .goto Eastern Plaguelands,53.44,58.54
    >>Talk to |cRXP_FRIENDLY_Orthas|r
    .accept 84330 >>Accept A Wee Bit O' Necromancy (level 54) << Paladin
    .target Orthas
    .isQuestTurnedIn 84319
step
    .goto Eastern Plaguelands,11.36,26.60
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Egan|r in Terrordale
    .turnin -5281 >>Turn in The Restless Souls
    .target Egan
step
    .goto Eastern Plaguelands,11.36,26.60
    >>Talk to |cRXP_FRIENDLY_Egan|r in Terrordale
    .accept 5282 >>Accept The Restless Souls (level 55)
    .target Egan
    .isQuestTurnedIn 5281
step
    >>|cRXP_WARN_You now have every quest for Stratholme that starts outside. If one isn't ticked, go back and get it|r
    .accept 5848,1 >>Of Love and Family
    .accept 84330,1 >>A Wee Bit O' Necromancy << Paladin
    .accept 5212,1 >>The Flesh Does Not Lie
    .accept 5214,1 >>The Great Ezra Grimm
    .accept 5243,1 >>Houses of the Holy
    .accept 5251,1 >>The Archivist
    .accept 5282,1 >>The Restless Souls
    .accept 83934,1 >>Show Me the Money!
    .accept 5463,1 >>Menethil's Gift
    .accept 7642,1 >>Collection of Goods << Dwarf Paladin/Human Paladin
    .accept 98979,1 >>The Weight of the World << Paladin/Rogue/Priest
    .accept 98981,1 >>The Weight of the World << Warrior/Shaman/Warlock
    .accept 99004,1 >>The Weight of the World << Hunter/Mage/Druid
    *Next, outside the instance: Collection of Goods << Dwarf Paladin/Human Paladin
    +I have all the quests for Stratholme
step << Dwarf Paladin/Human Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Bring 6 |cRXP_LOOT_Arcanite Bar|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring 40 |cRXP_LOOT_Runecloth|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring 10 |cRXP_LOOT_Arthas' Tears|r: from the auction house, a vendor or a profession (Collection of Goods)
    *The arrow points to your next stop
    .complete -7642,4
    .complete -7642,3
    .complete -7642,2
    .isOnQuest 7642
step
    .goto Eastern Plaguelands,26.52,10.36
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>The Scarlet Bastion in Stratholme is locked. Somebody in the group needs |cRXP_LOOT_The Scarlet Key|r, from |cRXP_PICK_Doan's Strongbox|r in the Library of the Scarlet Monastery, or a high Lockpicking skill
    .itemcount 7146,<1
    +I have it, or somebody in my group can open it
step
    .goto Eastern Plaguelands,26.52,10.36
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>|cRXP_WARN_Before you enter Stratholme: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5848,1 >>Of Love and Family
    .accept 84330,1 >>A Wee Bit O' Necromancy << Paladin
    .accept 5212,1 >>The Flesh Does Not Lie
    .accept 5214,1 >>The Great Ezra Grimm
    .accept 5243,1 >>Houses of the Holy
    .accept 5251,1 >>The Archivist
    .accept 5282,1 >>The Restless Souls
    .accept 83934,1 >>Show Me the Money!
    .accept 5463,1 >>Menethil's Gift
    .accept 7642,1 >>Collection of Goods << Dwarf Paladin/Human Paladin
    .accept 98979,1 >>The Weight of the World << Paladin/Rogue/Priest
    .accept 98981,1 >>The Weight of the World << Warrior/Shaman/Warlock
    .accept 99004,1 >>The Weight of the World << Hunter/Mage/Druid
    *You get these inside: The Medallion of Faith, Aurius' Reckoning, Menethil's Gift
    +Ready to enter Stratholme
step
    #completewith inside1
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Along the way in Stratholme|r
    >>Open |cRXP_PICK_Unfinished Painting|r. Loot |cRXP_LOOT_Of Love and Family|r (Of Love and Family)
    >>Kill |cRXP_ENEMY_Ravaged Cadaver|r, |cRXP_ENEMY_Mangled Cadaver|r or |cRXP_ENEMY_Plague Ghoul|r. Loot 20 |cRXP_LOOT_Plagued Flesh Sample|r (The Flesh Does Not Lie)
    >>Open |cRXP_PICK_Supply Crate|r or |cRXP_PICK_Stratholme Supply Crate|r. Loot 5 |cRXP_LOOT_Stratholme Holy Water|r (Houses of the Holy)
    >>Go to |cRXP_PICK_Restless Soul|r and do what the quest asks, 15 times (The Restless Souls)
    >>Open |cRXP_PICK_Cannonball Stack|r, |cRXP_PICK_Cache of the Firelord|r or |cRXP_PICK_Remnant|r. Loot |cRXP_LOOT_Tarnished Undermine Real|r (Show Me the Money!)
    .complete -5848,1
    .complete -5212,1
    .complete -5243,1
    .complete -5282,1
    .complete -83934,1
    .use 13289
    .mob Ravaged Cadaver
    .mob Mangled Cadaver
    .mob Plague Ghoul
    .target Restless Soul
    .isOnQuest 5848,5212,5243,5282,83934
step << Dwarf Paladin/Human Paladin
    #completewith inside1
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Along the way in Stratholme|r
    >>Open |cRXP_PICK_Supply Crate|r or |cRXP_PICK_Stratholme Supply Crate|r. Loot 5 |cRXP_LOOT_Stratholme Holy Water|r (Collection of Goods)
    .complete -7642,1
    .isOnQuest 7642
step << Paladin/Priest/Rogue
    #completewith inside1
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Along the way in Stratholme|r
    >>Get |cRXP_LOOT_Corrupted Pauldrons of the Sentinel|r. Check the quest log for where (The Weight of the World)
    .complete -98979,1
    .isOnQuest 98979
step << Shaman/Warlock/Warrior
    #completewith inside1
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Along the way in Stratholme|r
    >>Get |cRXP_LOOT_Corrupted Pauldrons of the Harbinger|r. Check the quest log for where (The Weight of the World)
    .complete -98981,1
    .isOnQuest 98981
step << Druid/Hunter/Mage
    #completewith inside1
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Along the way in Stratholme|r
    >>Get |cRXP_LOOT_Corrupted Pauldrons of the Warden|r. Check the quest log for where (The Weight of the World)
    .complete -99004,1
    .isOnQuest 99004
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Enter Stratholme with a group|r
    >>Kill |cRXP_ENEMY_Ezra Grimm|r. Loot |cRXP_LOOT_Grimm's Premium Tobacco|r (The Great Ezra Grimm)
    .complete -5214,1
    .mob Ezra Grimm
    .isOnQuest 5214
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Talk to |cRXP_FRIENDLY_Aurius|r
    .accept 5122 >>Accept The Medallion of Faith (level 55)
    .target Aurius
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Open |cRXP_PICK_Malor's Strongbox|r. Loot |cRXP_LOOT_Medallion of Faith|r (The Medallion of Faith)
    .complete -5122,1
    .isOnQuest 5122
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Kill |cRXP_ENEMY_Archivist Galford|r (The Archivist)
    +The Archivist: part 1 done
    .mob Archivist Galford
    .isOnQuest 5251
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Go to |cRXP_PICK_Scarlet Archive|r and do what the quest asks (The Archivist)
    .complete -5251,1
    .complete -5251,2
    .isOnQuest 5251
step << Paladin/Priest/Rogue
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Kill |cRXP_ENEMY_Grand Crusader Dathrohan|r or |cRXP_ENEMY_Balnazzar|r. Loot |cRXP_LOOT_Mantle of the Grand Crusader|r (The Weight of the World)
    .complete -98979,2
    .mob Grand Crusader Dathrohan
    .mob Balnazzar
    .isOnQuest 98979
step << Shaman/Warlock/Warrior
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Kill |cRXP_ENEMY_Grand Crusader Dathrohan|r or |cRXP_ENEMY_Balnazzar|r. Loot |cRXP_LOOT_Mantle of the Grand Crusader|r (The Weight of the World)
    .complete -98981,2
    .mob Grand Crusader Dathrohan
    .mob Balnazzar
    .isOnQuest 98981
step << Druid/Hunter/Mage
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Kill |cRXP_ENEMY_Grand Crusader Dathrohan|r or |cRXP_ENEMY_Balnazzar|r. Loot |cRXP_LOOT_Mantle of the Grand Crusader|r (The Weight of the World)
    .complete -99004,2
    .mob Grand Crusader Dathrohan
    .mob Balnazzar
    .isOnQuest 99004
step
    #completewith next
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_On the way in Stratholme|r
    >>|cRXP_ENEMY_Magistrate Barthilas|r drops the |cRXP_LOOT_Key to the City|r. It opens the Service Entrance, a shortcut on later runs
    .itemcount 12382,<1
    .collect 12382,1
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Talk to |cRXP_FRIENDLY_Aurius|r
    .turnin -5122 >>Turn in The Medallion of Faith
    .target Aurius
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Talk to |cRXP_FRIENDLY_Aurius|r
    .accept 5125 >>Accept Aurius' Reckoning (level 55)
    .target Aurius
    .isQuestTurnedIn 5122
step << Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Kill |cRXP_ENEMY_Maleki the Pallid|r. Loot |cRXP_LOOT_Necrotic Runestone|r (A Wee Bit O' Necromancy)
    .complete -84330,1
    .mob Maleki the Pallid
    .isOnQuest 84330
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>The gate to Ramstein and the Baron opens once Baroness Anastari, Nerub'enkan, Maleki the Pallid and the acolytes in their ziggurats are dead
    >>Kill |cRXP_ENEMY_Baron Rivendare|r: Aurius helps you, and gives you his reward after the battle (Aurius' Reckoning)
    +Done
    .isOnQuest 5125
step << Paladin/Priest/Rogue
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Kill |cRXP_ENEMY_Baron Rivendare|r. Loot |cRXP_LOOT_Shattered Pauldron of Rivendare|r (The Weight of the World)
    .complete -98979,3
    .mob Baron Rivendare
    .isOnQuest 98979
step << Shaman/Warlock/Warrior
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Kill |cRXP_ENEMY_Baron Rivendare|r. Loot |cRXP_LOOT_Shattered Pauldron of Rivendare|r (The Weight of the World)
    .complete -98981,3
    .mob Baron Rivendare
    .isOnQuest 98981
step << Druid/Hunter/Mage
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Kill |cRXP_ENEMY_Baron Rivendare|r. Loot |cRXP_LOOT_Shattered Pauldron of Rivendare|r (The Weight of the World)
    .complete -99004,3
    .mob Baron Rivendare
    .isOnQuest 99004
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>Talk to |cRXP_FRIENDLY_Aurius|r
    .turnin -5125 >>Turn in Aurius' Reckoning
    .target Aurius
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>It is the glowing rune on the floor of Baron Rivendare's room
    >>Click |cRXP_PICK_Menethil's Gift|r
    .turnin -5463 >>Turn in Menethil's Gift
step
    #label inside1
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Still inside Stratholme|r
    >>It is the glowing rune on the floor of Baron Rivendare's room
    >>Click |cRXP_PICK_Menethil's Gift|r
    .accept 5464 >>Accept Menethil's Gift (level 57)
    .isQuestTurnedIn 5463
step << Dwarf Paladin/Human Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Before you leave Stratholme: get what is still missing|r
    >>Open |cRXP_PICK_Supply Crate|r or |cRXP_PICK_Stratholme Supply Crate|r. Loot 5 |cRXP_LOOT_Stratholme Holy Water|r (Collection of Goods)
    .complete -7642,1
    .isOnQuest 7642
step << Paladin/Priest/Rogue
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Before you leave Stratholme: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Pauldrons of the Sentinel|r. Check the quest log for where (The Weight of the World)
    .complete -98979,1
    .isOnQuest 98979
step << Shaman/Warlock/Warrior
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Before you leave Stratholme: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Pauldrons of the Harbinger|r. Check the quest log for where (The Weight of the World)
    .complete -98981,1
    .isOnQuest 98981
step << Druid/Hunter/Mage
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Before you leave Stratholme: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Pauldrons of the Warden|r. Check the quest log for where (The Weight of the World)
    .complete -99004,1
    .isOnQuest 99004
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Before you leave Stratholme: get what is still missing|r
    >>Open |cRXP_PICK_Unfinished Painting|r. Loot |cRXP_LOOT_Of Love and Family|r (Of Love and Family)
    >>Kill |cRXP_ENEMY_Ravaged Cadaver|r, |cRXP_ENEMY_Mangled Cadaver|r or |cRXP_ENEMY_Plague Ghoul|r. Loot 20 |cRXP_LOOT_Plagued Flesh Sample|r (The Flesh Does Not Lie)
    >>Open |cRXP_PICK_Supply Crate|r or |cRXP_PICK_Stratholme Supply Crate|r. Loot 5 |cRXP_LOOT_Stratholme Holy Water|r (Houses of the Holy)
    >>Go to |cRXP_PICK_Restless Soul|r and do what the quest asks, 15 times (The Restless Souls)
    >>Open |cRXP_PICK_Cannonball Stack|r, |cRXP_PICK_Cache of the Firelord|r or |cRXP_PICK_Remnant|r. Loot |cRXP_LOOT_Tarnished Undermine Real|r (Show Me the Money!)
    .complete -5848,1
    .complete -5212,1
    .complete -5243,1
    .complete -5282,1
    .complete -83934,1
    .use 13289
    .mob Ravaged Cadaver
    .mob Mangled Cadaver
    .mob Plague Ghoul
    .target Restless Soul
    .isOnQuest 5848,5212,5243,5282,83934
step
    .goto Eastern Plaguelands,70.88,48.43
    >>Talk to |cRXP_FRIENDLY_Smokey LaRue|r at Light's Hope Chapel
    .turnin -5214 >>Turn in The Great Ezra Grimm
    .target Smokey LaRue
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r at Light's Hope Chapel
    .turnin -5243 >>Turn in Houses of the Holy
    .turnin -5464 >>Turn in Menethil's Gift
    .target Leonid Barthalomew the Revered
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r at Light's Hope Chapel
    .turnin -5212 >>Turn in The Flesh Does Not Lie
    .target Betina Bigglezink
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r at Light's Hope Chapel
    .accept 5213 >>Accept The Active Agent (level 55)
    .target Betina Bigglezink
    .isQuestTurnedIn 5212
step
    .goto Eastern Plaguelands,71.63,50.09
    >>Talk to |cRXP_FRIENDLY_Duke Nicholas Zverenhoff|r at Light's Hope Chapel
    .turnin -5251 >>Turn in The Archivist
    .target Duke Nicholas Zverenhoff
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Before you enter Stratholme: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5213,1 >>The Active Agent
    *You get these inside: The Truth Comes Crashing Down
    +Ready to enter Stratholme
step
    #completewith inside2
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Along the way in Stratholme|r
    >>Open |cRXP_PICK_Scourge Data|r. Loot |cRXP_LOOT_Scourge Data|r (The Active Agent)
    .complete -5213,1
    .isOnQuest 5213
step
    #label inside2
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Enter Stratholme with a group|r
    >>Kill |cRXP_ENEMY_Grand Crusader Dathrohan|r until you get |cRXP_LOOT_Head of Balnazzar|r, then use it to start the quest
    .mob Grand Crusader Dathrohan
    .collect 13250,1,5262
    .use 13250
    .accept 5262 >>Accept The Truth Comes Crashing Down (level 55)
    .isQuestTurnedIn 5251
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Before you leave Stratholme: get what is still missing|r
    >>Open |cRXP_PICK_Scourge Data|r. Loot |cRXP_LOOT_Scourge Data|r (The Active Agent)
    .complete -5213,1
    .isOnQuest 5213
step
    .goto Eastern Plaguelands,11.36,26.60
    >>Talk to |cRXP_FRIENDLY_Egan|r in Terrordale
    .turnin -5282 >>Turn in The Restless Souls
    .target Egan
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin -5848 >>Turn in Of Love and Family
    .target Tirion Fordring
step << Paladin
    .goto Eastern Plaguelands,23.05,73.52
    >>Talk to |cRXP_FRIENDLY_Rotting Dwarf Corpse|r
    .turnin -84330 >>Turn in A Wee Bit O' Necromancy << Paladin
    .target Rotting Dwarf Corpse
step
    .goto Eastern Plaguelands,71.63,50.09
    >>Talk to |cRXP_FRIENDLY_Duke Nicholas Zverenhoff|r at Light's Hope Chapel
    .turnin -5262 >>Turn in The Truth Comes Crashing Down
    .target Duke Nicholas Zverenhoff
step
    .goto Eastern Plaguelands,71.63,50.09
    >>Talk to |cRXP_FRIENDLY_Duke Nicholas Zverenhoff|r at Light's Hope Chapel
    .accept 5263 >>Accept Above and Beyond (level 55)
    .target Duke Nicholas Zverenhoff
    .isQuestTurnedIn 5262
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r at Light's Hope Chapel
    .turnin -5213 >>Turn in The Active Agent
    .target Betina Bigglezink
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Before you enter Stratholme: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5263,1 >>Above and Beyond
    +Ready to enter Stratholme
step
    #completewith next
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_On the way in Stratholme|r
    >>|cRXP_ENEMY_Magistrate Barthilas|r drops the |cRXP_LOOT_Key to the City|r. It opens the Service Entrance, a shortcut on later runs
    .itemcount 12382,<1
    .collect 12382,1
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Enter Stratholme with a group|r
    >>The gate to Ramstein and the Baron opens once Baroness Anastari, Nerub'enkan, Maleki the Pallid and the acolytes in their ziggurats are dead
    >>Kill |cRXP_ENEMY_Baron Rivendare|r. Loot |cRXP_LOOT_Head of Baron Rivendare|r (Above and Beyond)
    .complete -5263,1
    .mob Baron Rivendare
    .isOnQuest 5263
step
    .goto Eastern Plaguelands,71.63,50.09
    >>Talk to |cRXP_FRIENDLY_Duke Nicholas Zverenhoff|r at Light's Hope Chapel
    .turnin -5263 >>Turn in Above and Beyond
    .target Duke Nicholas Zverenhoff
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r in the Dwarven District
    .turnin -7642 >>Turn in Collection of Goods << Dwarf Paladin/Human Paladin
    .target Grimand Elmore
step
    #label travel2
    .goto Stranglethorn Vale,28.52,75.86
    >>Next stop: |cRXP_PICK_Stranglethorn Vale|r
    >>Nearest flight point: |cRXP_PICK_Booty Bay, Stranglethorn Vale|r
    >>Talk to |cRXP_FRIENDLY_Pix Xizzix|r in Booty Bay
    .turnin -83934 >>Turn in Show Me the Money!
    .target Pix Xizzix
step
    #completewith travel3
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    #label travel3
    .goto 2482,68.50,47.75
    >>Next stop: |cRXP_PICK_Mount Hyjal|r
    >>Nearest flight point: |cRXP_PICK_Mount Hyjal|r
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .turnin -98979 >>Turn in The Weight of the World << Paladin/Rogue/Priest
    .turnin -98981 >>Turn in The Weight of the World << Warrior/Shaman/Warlock
    .turnin -99004 >>Turn in The Weight of the World << Hunter/Mage/Druid
    .target Loren Ravenlock
]])

-- Source: guides/alliance/dungeons/54_Dire_Maul_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 51-60
<< Alliance
#name 54 Dire Maul quests (A)
#displayname Dire Maul (from level 54)

step
    #completewith travel1
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    #label travel1
    .goto Darnassus,47.81,81.97
    >>Start in: |cRXP_PICK_Darnassus|r
    >>Nearest flight point: |cRXP_PICK_Rut'theran Village, Teldrassil|r
    >>|cRXP_WARN_The quests for Dire Maul, and those before them, open between level 54 and 60. This guide picks them all up before you go in, so at level 60 one trip does the most|r
    *Bring 4 Bolt of Runecloth for The Gordok Ogre Suit
    *Bring 8 Rugged Leather for The Gordok Ogre Suit
    *Bring 2 Rune Thread for The Gordok Ogre Suit
    +Start collecting the quests
step << Dwarf Paladin/Human Paladin
    #completewith travel2
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,50.48,47.49
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Duthorian Rall|r
    .accept 7638 >>Accept Lord Grayson Shadowbreaker (level 60) << Dwarf Paladin/Human Paladin
    .target Duthorian Rall
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7638 >>Turn in Lord Grayson Shadowbreaker << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    #label travel2
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .accept 7637 >>Accept Emphasis on Sacrifice (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
    *Emphasis on Sacrifice: you also need 150 gold
    .isQuestTurnedIn 7638
step << Warlock
    #completewith travel3
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    #label travel3
    .goto Burning Steppes,12.69,31.64
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Mor'zul Bloodbringer|r
    .accept 7563 >>Accept Rage of Blood (level 60) << Warlock
    .target Mor'zul Bloodbringer
step << Dwarf Paladin/Human Paladin
    #completewith travel4
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Ironforge,24.73,8.16
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_High Priest Rohan|r
    .turnin -7637 >>Turn in Emphasis on Sacrifice << Dwarf Paladin/Human Paladin
    .target High Priest Rohan
step << Dwarf Paladin/Human Paladin
    #label travel4
    .goto Ironforge,24.73,8.16
    >>Talk to |cRXP_FRIENDLY_High Priest Rohan|r
    .accept 7639 >>Accept To Show Due Judgment (level 60) << Dwarf Paladin/Human Paladin
    .target High Priest Rohan
    .isQuestTurnedIn 7637
step
    #completewith travel5
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Darnassus,47.81,81.97
    >>Next stop: |cRXP_PICK_Darnassus|r
    >>Nearest flight point: |cRXP_PICK_Rut'theran Village, Teldrassil|r
    >>Talk to |cRXP_FRIENDLY_Herald Moonstalker|r
    .accept 7494 >>Accept Feathermoon Stronghold
    .target Herald Moonstalker
step
    #label travel5
    .goto Moonglade,51.69,45.10
    >>Next stop: |cRXP_PICK_Moonglade|r
    >>Nearest flight point: |cRXP_PICK_Nighthaven, Moonglade|r
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r in Nighthaven
    .accept 5527 >>Accept A Reliquary of Purity (level 56)
    .target Rabine Saturna
step << Warlock
    #completewith travel6
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    #label travel6
    .goto Winterspring,64.77,20.84
    >>Next stop: |cRXP_PICK_Winterspring|r
    >>Nearest flight point: |cRXP_PICK_Everlook, Winterspring|r
    >>Kill |cRXP_ENEMY_Moontouched Owlbeast|r, |cRXP_ENEMY_Berserk Owlbeast|r or |cRXP_ENEMY_Crazed Owlbeast|r. Loot 30 |cRXP_LOOT_Raging Beast's Blood|r (Rage of Blood)
    .complete -7563,1
    .mob Moontouched Owlbeast
    .mob Berserk Owlbeast
    .mob Crazed Owlbeast
    .isOnQuest 7563
step << Dwarf Paladin/Human Paladin
    #completewith travel7
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7639 >>Turn in To Show Due Judgment << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    #label travel7
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .accept 7640 >>Accept Exorcising Terrordale (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
    .isQuestTurnedIn 7639
step << Warlock
    #completewith travel8
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    .goto Burning Steppes,12.69,31.64
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Mor'zul Bloodbringer|r
    .turnin -7563 >>Turn in Rage of Blood << Warlock
    .target Mor'zul Bloodbringer
step << Warlock
    .goto Burning Steppes,12.69,31.64
    >>Talk to |cRXP_FRIENDLY_Mor'zul Bloodbringer|r
    .accept 7564 >>Accept Wildeyes (level 60) << Warlock
    .target Mor'zul Bloodbringer
    .isQuestTurnedIn 7563
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .accept 7623 >>Accept Lord Banehollow (level 60) << Warlock
    .target Gorzeeki Wildeyes
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin -7564 >>Turn in Wildeyes << Warlock
    .target Gorzeeki Wildeyes
step << Warlock
    .goto Burning Steppes,12.69,31.64
    >>Talk to |cRXP_FRIENDLY_Mor'zul Bloodbringer|r
    .accept 7628 >>Accept Doomsday Candle (level 60) << Warlock
    .accept 7626 >>Accept Bell of Dethmoora (level 60) << Warlock
    .accept 7627 >>Accept Wheel of the Black March (level 60) << Warlock
    .target Mor'zul Bloodbringer
    .isQuestTurnedIn 7564
step << Warlock
    .goto Eastern Plaguelands,11.23,21.10
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Bring 25 |cRXP_LOOT_Dark Iron Ore|r: from the auction house, a vendor or a profession (Wheel of the Black March)
    >>Bring 6 |cRXP_LOOT_Large Brilliant Shard|r: from the auction house, a vendor or a profession (Wheel of the Black March)
    *The arrow points to your next stop
    .complete -7627,2
    .complete -7627,1
    .isOnQuest 7627
step << Warlock
    #label travel8
    .goto Eastern Plaguelands,11.23,21.10
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Bring 10 |cRXP_LOOT_Elixir of Shadow Power|r: from the auction house, a vendor or a profession (Bell of Dethmoora)
    *The arrow points to your next stop
    .complete -7626,1
    .isOnQuest 7626
step << Dwarf Paladin/Human Paladin
    #completewith travel9
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    #label travel9
    .goto Eastern Plaguelands,11.23,21.10
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Kill 25 |cRXP_ENEMY_Terrordale Spirit|r. You need |cRXP_LOOT_Exorcism Censer|r for this, which the quest gives you (Exorcising Terrordale)
    .complete -7640,1
    .use 18752
    .mob Terrordale Spirit
    .isOnQuest 7640
step
    #completewith travel10
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Silithus,63.23,55.35
    >>Next stop: |cRXP_PICK_Silithus|r
    >>Nearest flight point: |cRXP_PICK_Cenarion Hold, Silithus|r
    >>In the ruins of Southwind Village: Open |cRXP_PICK_Dusty Reliquary|r. Loot |cRXP_LOOT_Reliquary of Purity|r (A Reliquary of Purity)
    .complete -5527,1
    .isOnQuest 5527
step
    .goto Feralas,76.91,37.35
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Thalanaar, Feralas|r
    >>Talk to |cRXP_FRIENDLY_Azj'Tordin|r at the Lariss Pavilion
    .accept 7441 >>Accept Pusillin and the Elder Azj'Tordin
    .target Azj'Tordin
step
    .goto 2482,68.50,47.75
    >>Next stop: |cRXP_PICK_Mount Hyjal|r
    >>Nearest flight point: |cRXP_PICK_Mount Hyjal|r
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .accept 99008 >>Accept Blood Pact (level 60) << Hunter/Mage/Druid
    .accept 99010 >>Accept Blood Pact (level 60) << Paladin/Rogue/Priest
    .accept 99015 >>Accept Blood Pact (level 60) << Warrior/Shaman/Warlock
    .accept 99027 >>Accept A Kingly Tribute (level 60) << Warrior/Shaman/Warlock
    .accept 99030 >>Accept A Kingly Tribute (level 60) << Paladin/Rogue/Priest
    .accept 99033 >>Accept A Kingly Tribute (level 60) << Hunter/Mage/Druid
    .target Loren Ravenlock
step
    .goto Moonglade,51.69,45.10
    >>Next stop: |cRXP_PICK_Moonglade|r
    >>Nearest flight point: |cRXP_PICK_Nighthaven, Moonglade|r
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r in Nighthaven
    .turnin -5527 >>Turn in A Reliquary of Purity
    .target Rabine Saturna
step
    #label travel10
    .goto Moonglade,51.69,45.10
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r in Nighthaven
    .accept 5526 >>Accept Shards of the Felvine (level 56)
    .target Rabine Saturna
    .isQuestTurnedIn 5527
step << Warlock
    #completewith travel11
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    .goto Felwood,35.93,44.42
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Talonbranch Glade, Felwood|r
    >>Talk to |cRXP_FRIENDLY_Lord Banehollow|r
    .turnin -7623 >>Turn in Lord Banehollow << Warlock
    .target Lord Banehollow
step << Warlock
    .goto Felwood,35.93,44.42
    >>Talk to |cRXP_FRIENDLY_Lord Banehollow|r
    .accept 7624 >>Accept Ulathek the Traitor (level 60) << Warlock
    .target Lord Banehollow
    .isQuestTurnedIn 7623
step << Warlock
    .goto Felwood,40.76,48.42
    >>Kill |cRXP_ENEMY_Ulathek|r. Loot |cRXP_LOOT_The Traitor's Heart|r (Ulathek the Traitor)
    .complete -7624,1
    .mob Ulathek
    .isOnQuest 7624
step << Warlock
    .goto Felwood,35.93,44.42
    >>Talk to |cRXP_FRIENDLY_Lord Banehollow|r
    .turnin -7624 >>Turn in Ulathek the Traitor << Warlock
    .target Lord Banehollow
step << Warlock
    .goto Felwood,35.93,44.42
    >>Talk to |cRXP_FRIENDLY_Lord Banehollow|r
    .accept 7625 >>Accept Xorothian Stardust (level 60) << Warlock
    .target Lord Banehollow
    .isQuestTurnedIn 7624
step << Warlock
    #label travel11
    .goto Felwood,36.18,44.46
    >>Get |cRXP_LOOT_Xorothian Stardust|r from |cRXP_FRIENDLY_Ur'dan|r. You may have to buy it or do something for it (Xorothian Stardust)
    .complete -7625,1
    .target Ur'dan
    .isOnQuest 7625
step << Warlock
    #completewith travel12
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    .goto Blasted Lands,34.13,50.14
    >>Next stop: |cRXP_PICK_Blasted Lands|r
    >>Nearest flight point: |cRXP_PICK_Nethergarde Keep, Blasted Lands|r
    >>Talk to |cRXP_FRIENDLY_Daio the Decrepit|r
    .accept 7581 >>Accept The Prison's Bindings (level 60) << Warlock
    .target Daio the Decrepit
step << Warlock
    .goto Burning Steppes,31.69,66.49
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Kill |cRXP_ENEMY_Flamescale Wyrmkin|r or |cRXP_ENEMY_Flamescale Dragonspawn|r (elite, bring help). Loot 35 |cRXP_LOOT_Black Dragonscale|r (Doomsday Candle)
    .complete -7628,1
    .mob Flamescale Wyrmkin
    .mob Flamescale Dragonspawn
    .isOnQuest 7628
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin -7625 >>Turn in Xorothian Stardust << Warlock
    .turnin -7626 >>Turn in Bell of Dethmoora << Warlock
    .turnin -7627 >>Turn in Wheel of the Black March << Warlock
    .turnin -7628 >>Turn in Doomsday Candle << Warlock
    .target Gorzeeki Wildeyes
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .accept 7629 >>Accept Imp Delivery (level 60) << Warlock
    .target Gorzeeki Wildeyes
    .isQuestTurnedIn 7625
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .accept 7630 >>Accept Arcanite (level 60) << Warlock
    .target Gorzeeki Wildeyes
    .isQuestTurnedIn 7626
    .isQuestTurnedIn 7627
    .isQuestTurnedIn 7628
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Bring 3 |cRXP_LOOT_Arcanite Bar|r: from the auction house, a vendor or a profession (Arcanite)
    *The arrow points to your next stop
    .complete -7630,1
    .isOnQuest 7630
step << Warlock
    #label travel12
    .goto Burning Steppes,12.44,31.63
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin -7630 >>Turn in Arcanite << Warlock
    .target Gorzeeki Wildeyes
step << Dwarf Paladin/Human Paladin
    #completewith travel13
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7640 >>Turn in Exorcising Terrordale << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .accept 7641 >>Accept The Work of Grimand Elmore (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
    .isQuestTurnedIn 7640
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r in the Dwarven District
    .turnin -7641 >>Turn in The Work of Grimand Elmore << Dwarf Paladin/Human Paladin
    .target Grimand Elmore
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r in the Dwarven District
    .accept 7642 >>Accept Collection of Goods (level 60) << Dwarf Paladin/Human Paladin
    .target Grimand Elmore
    *Collection of Goods: you also need 150 gold
    .isQuestTurnedIn 7641
step << Dwarf Paladin/Human Paladin
    #label travel13
    .goto Western Plaguelands,69.70,73.20
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>Bring 6 |cRXP_LOOT_Arcanite Bar|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring 40 |cRXP_LOOT_Runecloth|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring 10 |cRXP_LOOT_Arthas' Tears|r: from the auction house, a vendor or a profession (Collection of Goods)
    *The arrow points to your next stop
    .complete -7642,4
    .complete -7642,3
    .complete -7642,2
    .isOnQuest 7642
step << Warlock
    #completewith travel14
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    .goto Western Plaguelands,69.70,73.20
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>The gate of Scholomance is locked. Somebody in the group needs the |cRXP_LOOT_Skeleton Key|r (The Key to Scholomance), or Lockpicking 280
    .itemcount 13704,<1
    +I have it, or somebody in my group can open it
step << Warlock
    .goto Western Plaguelands,69.70,73.20
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Chillwind Camp, Western Plaguelands|r
    >>|cRXP_WARN_Before you enter Scholomance: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 7629,1 >>Imp Delivery << Warlock
    +Ready to enter Scholomance
step << Warlock
    #label travel14
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Go to |cRXP_PICK_J'eevee|r and do what the quest asks (Imp Delivery)
    .complete -7629,1
    .use 18688
    .target J'eevee
    .isOnQuest 7629
step << Dwarf Paladin/Human Paladin
    #completewith travel15
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>|cRXP_WARN_Before you enter Stratholme: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 7642,1 >>Collection of Goods << Dwarf Paladin/Human Paladin
    +Ready to enter Stratholme
step << Dwarf Paladin/Human Paladin
    #label travel15
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Enter Stratholme with a group|r
    >>Open |cRXP_PICK_Supply Crate|r or |cRXP_PICK_Stratholme Supply Crate|r. Loot 5 |cRXP_LOOT_Stratholme Holy Water|r (Collection of Goods)
    .complete -7642,1
    .isOnQuest 7642
step << Warlock
    #completewith travel16
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Morgan's Vigil, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin -7629 >>Turn in Imp Delivery << Warlock
    .target Gorzeeki Wildeyes
step << Warlock
    .goto Burning Steppes,12.69,31.64
    >>Talk to |cRXP_FRIENDLY_Mor'zul Bloodbringer|r
    .accept 7631 >>Accept Dreadsteed of Xoroth (level 60) << Warlock
    .target Mor'zul Bloodbringer
    .isQuestTurnedIn 7629
    .isQuestTurnedIn 7630
step << Warlock
    #label travel16
    .goto Burning Steppes,12.44,31.63
    >>Buy |cRXP_LOOT_J'eevee's Jar|r, |cRXP_LOOT_Black Lodestone|r and |cRXP_LOOT_Xorothian Glyphs|r from |cRXP_FRIENDLY_Gorzeeki Wildeyes|r, unless another Warlock in the group has them. You need them for the ritual in Dire Maul (Dreadsteed of Xoroth)
    .collect 18663,1
    .collect 18670,1
    .collect 18629,1
    .target Gorzeeki Wildeyes
    .isOnQuest 7631
step << Dwarf Paladin/Human Paladin
    #completewith travel17
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r in the Dwarven District
    .turnin -7642 >>Turn in Collection of Goods << Dwarf Paladin/Human Paladin
    .target Grimand Elmore
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r in the Dwarven District
    .accept 7648 >>Accept Grimand's Finest Work (level 60) << Dwarf Paladin/Human Paladin
    .target Grimand Elmore
    .isQuestTurnedIn 7642
step << Dwarf Paladin/Human Paladin
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7648 >>Turn in Grimand's Finest Work << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
step << Dwarf Paladin/Human Paladin
    #label travel17
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .accept 7643 >>Accept Ancient Equine Spirit (level 60) << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
    .isQuestTurnedIn 7648
step
    #completewith travel18
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Feralas,30.38,46.17
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Feathermoon, Feralas|r
    >>Talk to |cRXP_FRIENDLY_Latronicus Moonspear|r in Feathermoon Stronghold
    .turnin -7494 >>Turn in Feathermoon Stronghold
    .target Latronicus Moonspear
step
    .goto Feralas,30.38,46.17
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Feathermoon, Feralas|r
    >>Talk to |cRXP_FRIENDLY_Latronicus Moonspear|r in Feathermoon Stronghold
    .accept 7488 >>Accept Lethtendris's Web
    .target Latronicus Moonspear
step
    #label travel18
    .goto Feralas,31.65,43.45
    >>Talk to |cRXP_FRIENDLY_Scholar Runethorn|r in Feathermoon Stronghold
    .accept 7482 >>Accept Elven Legends
    .target Scholar Runethorn
step
    >>|cRXP_WARN_You now have every quest for Dire Maul that starts outside. If one isn't ticked, go back and get it|r
    .accept 7488,1 >>Lethtendris's Web
    .accept 7441,1 >>Pusillin and the Elder Azj'Tordin
    .accept 7482,1 >>Elven Legends
    .accept 5526,1 >>Shards of the Felvine
    .accept 7581,1 >>The Prison's Bindings << Warlock
    .accept 7631,1 >>Dreadsteed of Xoroth << Warlock
    .accept 7643,1 >>Ancient Equine Spirit << Dwarf Paladin/Human Paladin
    .accept 99008,1 >>Blood Pact << Hunter/Mage/Druid
    .accept 99010,1 >>Blood Pact << Paladin/Rogue/Priest
    .accept 99015,1 >>Blood Pact << Warrior/Shaman/Warlock
    .accept 99027,1 >>A Kingly Tribute << Warrior/Shaman/Warlock
    .accept 99030,1 >>A Kingly Tribute << Paladin/Rogue/Priest
    .accept 99033,1 >>A Kingly Tribute << Hunter/Mage/Druid
    *Next, outside the instance: Ancient Equine Spirit << Dwarf Paladin/Human Paladin
    +I have all the quests for Dire Maul
step << Dwarf Paladin/Human Paladin
    #completewith travel19
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    #label travel19
    .goto Hillsbrad Foothills,52.19,55.48
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Southshore, Hillsbrad Foothills|r
    >>Get |cRXP_LOOT_Manna-Enriched Horse Feed|r from |cRXP_FRIENDLY_Merideth Carlson|r. In return, bring 20 |cRXP_LOOT_Enriched Manna Biscuit|r: from the auction house, a vendor or a profession (Ancient Equine Spirit)
    .complete -7643,1
    .target Merideth Carlson
    .isOnQuest 7643
step
    #completewith travel20
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Feralas,59.20,45.10
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Feathermoon, Feralas|r
    >>|cRXP_WARN_Before you enter Dire Maul: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 7488,1 >>Lethtendris's Web
    .accept 7441,1 >>Pusillin and the Elder Azj'Tordin
    .accept 7482,1 >>Elven Legends
    .accept 5526,1 >>Shards of the Felvine
    .accept 7581,1 >>The Prison's Bindings << Warlock
    .accept 7631,1 >>Dreadsteed of Xoroth << Warlock
    .accept 7643,1 >>Ancient Equine Spirit << Dwarf Paladin/Human Paladin
    .accept 99008,1 >>Blood Pact << Hunter/Mage/Druid
    .accept 99010,1 >>Blood Pact << Paladin/Rogue/Priest
    .accept 99015,1 >>Blood Pact << Warrior/Shaman/Warlock
    .accept 99027,1 >>A Kingly Tribute << Warrior/Shaman/Warlock
    .accept 99030,1 >>A Kingly Tribute << Paladin/Rogue/Priest
    .accept 99033,1 >>A Kingly Tribute << Hunter/Mage/Druid
    *You get these inside: Garona: A Study on Stealth and Treachery (Rogue only), Codex of Defense (Warrior only), The Arcanist's Cookbook (Mage only), The Light and How To Swing It (Paladin only), Harnessing Shadows (Warlock only), The Greatest Race of Hunters (Hunter only), Holy Bologna: What the Light Won't Tell You (Priest only), Frost Shock and You (Shaman only), The Emerald Dream... (Druid only), The Gordok Ogre Suit, The Madness Within, Unfinished Gordok Business, The Treasure of the Shen'dralar, Free Knot!, The Gordok Taste Test, Arcane Refreshment (Mage only), Nostro's Compendium (Warrior/Paladin only), The Forging of Quel'Serrar (Paladin/Warrior only), Blessed Arcanite Barding (Dwarf Paladin/Human Paladin only)
    +Ready to enter Dire Maul
step
    #completewith inside4
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Along the way in Dire Maul|r
    >>Get |cRXP_LOOT_Sealed Reliquary of Purity|r. Check the quest log for where. You need |cRXP_LOOT_Reliquary of Purity|r for this, which the quest gives you (Shards of the Felvine)
    >>Go to |cRXP_PICK_Skeletal Remains of Telmius Dreamseeker|r and do what the quest asks (Elven Legends)
    .complete -5526,1
    .complete -7482,1
    .use 18539
    .isOnQuest 5526,7482
step << Warlock
    #completewith inside4
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Along the way in Dire Maul|r
    >>Kill |cRXP_ENEMY_Wildspawn Satyr|r, |cRXP_ENEMY_Wildspawn Rogue|r or |cRXP_ENEMY_Wildspawn Trickster|r. Loot 15 |cRXP_LOOT_Satyr Blood|r (The Prison's Bindings)
    .complete -7581,1
    .mob Wildspawn Satyr
    .mob Wildspawn Rogue
    .mob Wildspawn Trickster
    .isOnQuest 7581
step << Druid/Hunter/Mage
    #completewith inside4
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Along the way in Dire Maul|r
    >>Get |cRXP_LOOT_Corrupted Gloves of the Warden|r. Check the quest log for where (Blood Pact)
    .complete -99008,1
    .isOnQuest 99008
step << Paladin/Priest/Rogue
    #completewith inside4
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Along the way in Dire Maul|r
    >>Get |cRXP_LOOT_Corrupted Gloves of the Sentinel|r. Check the quest log for where (Blood Pact)
    .complete -99010,1
    .isOnQuest 99010
step << Shaman/Warlock/Warrior
    #completewith inside4
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Along the way in Dire Maul|r
    >>Get |cRXP_LOOT_Corrupted Gloves of the Harbinger|r. Check the quest log for where (Blood Pact)
    >>Get |cRXP_LOOT_Corrupted Leggings of the Harbinger|r. Check the quest log for where (A Kingly Tribute)
    .complete -99015,1
    .complete -99027,1
    .isOnQuest 99015,99027
step << Paladin/Priest/Rogue
    #completewith inside4
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Along the way in Dire Maul|r
    >>Get |cRXP_LOOT_Corrupted Leggings of the Sentinel|r. Check the quest log for where (A Kingly Tribute)
    .complete -99030,1
    .isOnQuest 99030
step << Druid/Hunter/Mage
    #completewith inside4
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Along the way in Dire Maul|r
    >>Get |cRXP_LOOT_Corrupted Leggings of the Warden|r. Check the quest log for where (A Kingly Tribute)
    .complete -99033,1
    .isOnQuest 99033
step
    #completewith inside1
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_On the way in Dire Maul|r
    >>Chase |cRXP_ENEMY_Pusillin|r through the east wing and kill him. Loot the |cRXP_LOOT_Crescent Key|r: it opens the west and north wings. One in the group is enough
    .itemcount 18249,<1
    .collect 18249,1
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Enter Dire Maul with a group|r
    >>Kill |cRXP_ENEMY_Pusillin|r. Loot |cRXP_LOOT_Book of Incantations|r (Pusillin and the Elder Azj'Tordin)
    .complete -7441,1
    .mob Pusillin
    .isOnQuest 7441
step << Mage
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Lydros|r
    .accept 7463 >>Accept Arcane Refreshment (level 60) << Mage
    .target Lorekeeper Lydros
step << Mage
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Kill |cRXP_ENEMY_Hydrospawn|r. Loot |cRXP_LOOT_Hydrospawn Essence|r (Arcane Refreshment)
    .complete -7463,1
    .mob Hydrospawn
    .isOnQuest 7463
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Kill |cRXP_ENEMY_Lethtendris|r. Loot |cRXP_LOOT_Lethtendris's Web|r (Lethtendris's Web)
    .complete -7488,1
    .mob Lethtendris
    .isOnQuest 7488
step
    #label inside1
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Shen'dralar Ancient|r
    .accept 7461 >>Accept The Madness Within (level 56)
    .target Shen'dralar Ancient
step << Dwarf Paladin/Human Paladin
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Ancient Equine Spirit|r
    .turnin -7643 >>Turn in Ancient Equine Spirit << Dwarf Paladin/Human Paladin
    .target Ancient Equine Spirit
step << Dwarf Paladin/Human Paladin
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Ancient Equine Spirit|r
    .accept 7644 >>Accept Blessed Arcanite Barding (level 60) << Dwarf Paladin/Human Paladin
    .target Ancient Equine Spirit
    .isQuestTurnedIn 7643
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Kill the guardians of all five pylons first: that takes down the force field around him
    >>Kill |cRXP_ENEMY_Immol'thar|r (The Madness Within)
    .complete -7461,1
    .mob Immol'thar
    .isOnQuest 7461
step << Druid/Hunter/Mage
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Kill the guardians of all five pylons first: that takes down the force field around him
    >>Kill |cRXP_ENEMY_Immol'thar|r. Loot |cRXP_LOOT_Blood of Immol'thar|r (Blood Pact)
    .complete -99008,2
    .mob Immol'thar
    .isOnQuest 99008
step << Paladin/Priest/Rogue
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Kill the guardians of all five pylons first: that takes down the force field around him
    >>Kill |cRXP_ENEMY_Immol'thar|r. Loot |cRXP_LOOT_Blood of Immol'thar|r (Blood Pact)
    .complete -99010,2
    .mob Immol'thar
    .isOnQuest 99010
step << Shaman/Warlock/Warrior
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Kill the guardians of all five pylons first: that takes down the force field around him
    >>Kill |cRXP_ENEMY_Immol'thar|r. Loot |cRXP_LOOT_Blood of Immol'thar|r (Blood Pact)
    .complete -99015,2
    .mob Immol'thar
    .isOnQuest 99015
step << Warlock
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Do the ritual where |cRXP_ENEMY_Immol'thar|r was, once he is dead, with the |cRXP_LOOT_J'eevee's Jar|r, the |cRXP_LOOT_Black Lodestone|r and the |cRXP_LOOT_Xorothian Glyphs|r. Bring Soul Shards
    >>Kill |cRXP_ENEMY_Xorothian Dreadsteed|r (Dreadsteed of Xoroth)
    .complete -7631,1
    .mob Xorothian Dreadsteed
    .isOnQuest 7631
step << Warlock
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Dreadsteed Spirit|r
    .turnin -7631 >>Turn in Dreadsteed of Xoroth << Warlock
    .target Dreadsteed Spirit
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Kill |cRXP_ENEMY_Prince Tortheldrin|r (The Madness Within)
    .complete -7461,2
    .mob Prince Tortheldrin
    .isOnQuest 7461
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Shen'dralar Ancient|r
    .turnin -7461 >>Turn in The Madness Within
    .target Shen'dralar Ancient
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Shen'dralar Ancient|r
    .accept 7877 >>Accept The Treasure of the Shen'dralar (level 56)
    .target Shen'dralar Ancient
    .isQuestTurnedIn 7461
step << Mage
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Lydros|r
    .turnin -7463 >>Turn in Arcane Refreshment << Mage
    .target Lorekeeper Lydros
step << Paladin/Warrior
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Open |cRXP_PICK_A Dusty Tome|r until you get |cRXP_LOOT_Nostro's Compendium of Dragon Slaying|r, then use it to start the quest
    .collect 18401,1,7507
    .use 18401
    .accept 7507 >>Accept Nostro's Compendium (level 60) << Warrior/Paladin
step << Paladin/Warrior
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Lydros|r
    .turnin -7507 >>Turn in Nostro's Compendium << Warrior/Paladin
    .target Lorekeeper Lydros
step << Paladin/Warrior
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Use |cRXP_LOOT_A Dull and Flat Elven Blade|r from the quest before to start the next one
    .use 18513
    .accept 7508 >>Accept The Forging of Quel'Serrar (level 60) << Paladin/Warrior
    .isQuestTurnedIn 7507
step << Paladin/Warrior
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Lydros|r
    .turnin -7508 >>Turn in The Forging of Quel'Serrar << Paladin/Warrior
    .target Lorekeeper Lydros
step << Priest
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Open |cRXP_PICK_A Dusty Tome|r until you get |cRXP_LOOT_Holy Bologna: What the Light Won't Tell You|r, then use it to start the quest
    .collect 18362,1,7504
    .use 18362
    .accept 7504 >>Accept Holy Bologna: What the Light Won't Tell You << Priest
step << Priest
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Javon|r
    .turnin -7504 >>Turn in Holy Bologna: What the Light Won't Tell You << Priest
    .target Lorekeeper Javon
step << Shaman
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Open |cRXP_PICK_A Dusty Tome|r until you get |cRXP_LOOT_Frost Shock and You|r, then use it to start the quest
    .collect 18363,1,7505
    .use 18363
    .accept 7505 >>Accept Frost Shock and You << Shaman
step << Shaman
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Javon|r
    .turnin -7505 >>Turn in Frost Shock and You << Shaman
    .target Lorekeeper Javon
step << Druid
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Open |cRXP_PICK_A Dusty Tome|r until you get |cRXP_LOOT_The Emerald Dream|r, then use it to start the quest
    .collect 18364,1,7506
    .use 18364
    .accept 7506 >>Accept The Emerald Dream... << Druid
step << Druid
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Javon|r
    .turnin -7506 >>Turn in The Emerald Dream... << Druid
    .target Lorekeeper Javon
step << Rogue
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Open |cRXP_PICK_A Dusty Tome|r until you get |cRXP_LOOT_Garona: A Study on Stealth and Treachery|r, then use it to start the quest
    .collect 18356,1,7498
    .use 18356
    .accept 7498 >>Accept Garona: A Study on Stealth and Treachery << Rogue
step << Rogue
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Kildrath|r
    .turnin -7498 >>Turn in Garona: A Study on Stealth and Treachery << Rogue
    .target Lorekeeper Kildrath
step << Warrior
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Open |cRXP_PICK_A Dusty Tome|r until you get |cRXP_LOOT_Codex of Defense|r, then use it to start the quest
    .collect 18357,1,7499
    .use 18357
    .accept 7499 >>Accept Codex of Defense << Warrior
step << Warrior
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Kildrath|r
    .turnin -7499 >>Turn in Codex of Defense << Warrior
    .target Lorekeeper Kildrath
step << Mage
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Open |cRXP_PICK_A Dusty Tome|r until you get |cRXP_LOOT_The Arcanist's Cookbook|r, then use it to start the quest
    .collect 18358,1,7500
    .use 18358
    .accept 7500 >>Accept The Arcanist's Cookbook << Mage
step << Mage
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Kildrath|r
    .turnin -7500 >>Turn in The Arcanist's Cookbook << Mage
    .target Lorekeeper Kildrath
step << Paladin
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Open |cRXP_PICK_A Dusty Tome|r until you get |cRXP_LOOT_The Light and How to Swing It|r, then use it to start the quest
    .collect 18359,1,7501
    .use 18359
    .accept 7501 >>Accept The Light and How To Swing It << Paladin
step << Paladin
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Mykos|r
    .turnin -7501 >>Turn in The Light and How To Swing It << Paladin
    .target Lorekeeper Mykos
step << Warlock
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Open |cRXP_PICK_A Dusty Tome|r until you get |cRXP_LOOT_Harnessing Shadows|r, then use it to start the quest
    .collect 18360,1,7502
    .use 18360
    .accept 7502 >>Accept Harnessing Shadows << Warlock
step << Warlock
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Mykos|r
    .turnin -7502 >>Turn in Harnessing Shadows << Warlock
    .target Lorekeeper Mykos
step << Hunter
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Open |cRXP_PICK_A Dusty Tome|r until you get |cRXP_LOOT_The Greatest Race of Hunters|r, then use it to start the quest
    .collect 18361,1,7503
    .use 18361
    .accept 7503 >>Accept The Greatest Race of Hunters << Hunter
step << Hunter
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Mykos|r
    .turnin -7503 >>Turn in The Greatest Race of Hunters << Hunter
    .target Lorekeeper Mykos
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Click |cRXP_PICK_Treasure of the Shen'dralar|r
    .turnin -7877 >>Turn in The Treasure of the Shen'dralar
step
    #completewith inside2
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_On the way in Dire Maul|r
    >>The ogres of the north wing drop the |cRXP_LOOT_Gordok Courtyard Key|r, and it can be in |cRXP_PICK_Fengus's Chest|r: it opens the door to the courtyard
    .itemcount 18266,<1
    .collect 18266,1
step
    #completewith inside3
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_On the way in Dire Maul|r
    >>|cRXP_ENEMY_Guard Mol'dar|r drops the |cRXP_LOOT_Gordok Inner Door Key|r. If you leave the guards alive for the tribute, a Rogue can pick the lock
    .itemcount 18268,<1
    .collect 18268,1
step
    #label inside2
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Knot Thimblejack|r
    .accept 5518 >>Accept The Gordok Ogre Suit (level 56)
    .accept 5525 >>Accept Free Knot! (level 57)
    .target Knot Thimblejack
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Bring 4 |cRXP_LOOT_Bolt of Runecloth|r: from the auction house, a vendor or a profession (The Gordok Ogre Suit)
    >>Bring 8 |cRXP_LOOT_Rugged Leather|r: from the auction house, a vendor or a profession (The Gordok Ogre Suit)
    >>Bring 2 |cRXP_LOOT_Rune Thread|r: from the auction house, a vendor or a profession (The Gordok Ogre Suit)
    >>Open |cRXP_PICK_Ogre Tannin Basket|r. Loot |cRXP_LOOT_Ogre Tannin|r (The Gordok Ogre Suit)
    .complete -5518,1
    .complete -5518,2
    .complete -5518,3
    .complete -5518,4
    .isOnQuest 5518
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Knot Thimblejack|r
    .turnin -5518 >>Turn in The Gordok Ogre Suit
    .target Knot Thimblejack
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Kill |cRXP_ENEMY_Gordok Brute|r, |cRXP_ENEMY_Gordok Mage-Lord|r or |cRXP_ENEMY_Gordok Captain|r. Loot |cRXP_LOOT_Gordok Shackle Key|r (Free Knot!)
    .complete -5525,1
    .mob Gordok Brute
    .mob Gordok Mage-Lord
    .mob Gordok Captain
    .isOnQuest 5525
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Knot Thimblejack|r
    .turnin -5525 >>Turn in Free Knot!
    .target Knot Thimblejack
step
    #label inside3
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Leave him alive. He talks to you once you wear the Gordok Ogre Suit from Knot Thimblejack
    >>Talk to |cRXP_FRIENDLY_Captain Kromcrush|r
    .accept 7703 >>Accept Unfinished Gordok Business (level 56)
    .target Captain Kromcrush
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Open |cRXP_PICK_The Prince's Chest|r. Loot |cRXP_LOOT_Gauntlet of Gordok Might|r (Unfinished Gordok Business)
    .complete -7703,1
    .isOnQuest 7703
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Captain Kromcrush|r
    .turnin -7703 >>Turn in Unfinished Gordok Business
    .target Captain Kromcrush
step << Shaman/Warlock/Warrior
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>The chest appears once King Gordok is dead
    >>Open |cRXP_PICK_Gordok Tribute|r. Loot |cRXP_LOOT_Crown Jewels of Eldre'Thalas|r (A Kingly Tribute)
    .complete -99027,2
    .isOnQuest 99027
step << Paladin/Priest/Rogue
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>The chest appears once King Gordok is dead
    >>Open |cRXP_PICK_Gordok Tribute|r. Loot |cRXP_LOOT_Crown Jewels of Eldre'Thalas|r (A Kingly Tribute)
    .complete -99030,2
    .isOnQuest 99030
step << Druid/Hunter/Mage
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>The chest appears once King Gordok is dead
    >>Open |cRXP_PICK_Gordok Tribute|r. Loot |cRXP_LOOT_Crown Jewels of Eldre'Thalas|r (A Kingly Tribute)
    .complete -99033,2
    .isOnQuest 99033
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Leave him alive. He talks to you once King Gordok is dead and you have become the new king
    >>Talk to |cRXP_FRIENDLY_Stomper Kreeg|r
    .accept 5528 >>Accept The Gordok Taste Test (level 57)
    .target Stomper Kreeg
step
    #label inside4
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Stomper Kreeg|r
    .turnin -5528 >>Turn in The Gordok Taste Test
    .target Stomper Kreeg
step << Warlock
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Before you leave Dire Maul: get what is still missing|r
    >>Kill |cRXP_ENEMY_Wildspawn Satyr|r, |cRXP_ENEMY_Wildspawn Rogue|r or |cRXP_ENEMY_Wildspawn Trickster|r. Loot 15 |cRXP_LOOT_Satyr Blood|r (The Prison's Bindings)
    .complete -7581,1
    .mob Wildspawn Satyr
    .mob Wildspawn Rogue
    .mob Wildspawn Trickster
    .isOnQuest 7581
step << Druid/Hunter/Mage
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Before you leave Dire Maul: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Gloves of the Warden|r. Check the quest log for where (Blood Pact)
    .complete -99008,1
    .isOnQuest 99008
step << Paladin/Priest/Rogue
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Before you leave Dire Maul: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Gloves of the Sentinel|r. Check the quest log for where (Blood Pact)
    .complete -99010,1
    .isOnQuest 99010
step << Shaman/Warlock/Warrior
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Before you leave Dire Maul: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Gloves of the Harbinger|r. Check the quest log for where (Blood Pact)
    >>Get |cRXP_LOOT_Corrupted Leggings of the Harbinger|r. Check the quest log for where (A Kingly Tribute)
    .complete -99015,1
    .complete -99027,1
    .isOnQuest 99015,99027
step << Paladin/Priest/Rogue
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Before you leave Dire Maul: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Leggings of the Sentinel|r. Check the quest log for where (A Kingly Tribute)
    .complete -99030,1
    .isOnQuest 99030
step << Druid/Hunter/Mage
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Before you leave Dire Maul: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Leggings of the Warden|r. Check the quest log for where (A Kingly Tribute)
    .complete -99033,1
    .isOnQuest 99033
step
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Before you leave Dire Maul: get what is still missing|r
    >>Get |cRXP_LOOT_Sealed Reliquary of Purity|r. Check the quest log for where. You need |cRXP_LOOT_Reliquary of Purity|r for this, which the quest gives you (Shards of the Felvine)
    >>Go to |cRXP_PICK_Skeletal Remains of Telmius Dreamseeker|r and do what the quest asks (Elven Legends)
    .complete -5526,1
    .complete -7482,1
    .use 18539
    .isOnQuest 5526,7482
step
    .goto Feralas,31.65,43.45
    >>Talk to |cRXP_FRIENDLY_Scholar Runethorn|r in Feathermoon Stronghold
    .turnin -7482 >>Turn in Elven Legends
    .target Scholar Runethorn
step
    .goto Feralas,30.38,46.17
    >>Talk to |cRXP_FRIENDLY_Latronicus Moonspear|r in Feathermoon Stronghold
    .turnin -7488 >>Turn in Lethtendris's Web
    .target Latronicus Moonspear
step
    .goto Feralas,76.91,37.35
    >>Talk to |cRXP_FRIENDLY_Azj'Tordin|r at the Lariss Pavilion
    .turnin -7441 >>Turn in Pusillin and the Elder Azj'Tordin
    .target Azj'Tordin
step
    .goto 2482,68.50,47.75
    >>Next stop: |cRXP_PICK_Mount Hyjal|r
    >>Nearest flight point: |cRXP_PICK_Mount Hyjal|r
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .turnin -99008 >>Turn in Blood Pact << Hunter/Mage/Druid
    .turnin -99010 >>Turn in Blood Pact << Paladin/Rogue/Priest
    .turnin -99015 >>Turn in Blood Pact << Warrior/Shaman/Warlock
    .turnin -99027 >>Turn in A Kingly Tribute << Warrior/Shaman/Warlock
    .turnin -99030 >>Turn in A Kingly Tribute << Paladin/Rogue/Priest
    .turnin -99033 >>Turn in A Kingly Tribute << Hunter/Mage/Druid
    .target Loren Ravenlock
step
    #label travel20
    .goto Moonglade,51.69,45.10
    >>Next stop: |cRXP_PICK_Moonglade|r
    >>Nearest flight point: |cRXP_PICK_Nighthaven, Moonglade|r
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r in Nighthaven
    .turnin -5526 >>Turn in Shards of the Felvine
    .target Rabine Saturna
step << Warlock
    #completewith travel21
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    #label travel21
    .goto Blasted Lands,34.13,50.14
    >>Next stop: |cRXP_PICK_Blasted Lands|r
    >>Nearest flight point: |cRXP_PICK_Nethergarde Keep, Blasted Lands|r
    >>Talk to |cRXP_FRIENDLY_Daio the Decrepit|r
    .turnin -7581 >>Turn in The Prison's Bindings << Warlock
    .target Daio the Decrepit
step << Dwarf Paladin/Human Paladin
    #completewith travel22
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Dwarf Paladin/Human Paladin
    #label travel22
    .goto Stormwind City,48.43,50.22
    >>Next stop: |cRXP_PICK_Stormwind City|r
    >>Nearest flight point: |cRXP_PICK_Stormwind City|r
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r in the Cathedral of Light
    .turnin -7644 >>Turn in Blessed Arcanite Barding << Dwarf Paladin/Human Paladin
    .target Lord Grayson Shadowbreaker
]])

-- Source: guides/alliance/dungeons/55_The_Shapers_Terrace_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 51-60
<< Alliance
#name 55 The Shaper's Terrace quests (A)
#displayname The Shaper's Terrace (from level 55)

step
    #completewith travel1
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Ironforge,71.50,15.74
    >>Start in: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>|cRXP_WARN_The quests for The Shaper's Terrace, and those before them, open between level 55 and 60. This guide picks them all up before you go in, so at level 60 one trip does the most|r
    +Start collecting the quests
step
    #label travel1
    .goto Ironforge,71.50,15.74
    >>Talk to |cRXP_FRIENDLY_Curator Thorius|r
    .accept 95924 >>Accept Panic at the Digsite
    .accept 95925 >>Accept Mapping the Way Forward
    .target Curator Thorius
step
    #completewith travel2
    .goto Wetlands,4.24,57.21,-1
    .goto Stormwind City,22.61,56.08,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a boat from Menethil Harbor (Wetlands), Stormwind City or Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto 2482,68.50,47.75
    >>Next stop: |cRXP_PICK_Mount Hyjal|r
    >>Nearest flight point: |cRXP_PICK_Mount Hyjal|r
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .accept 99019 >>Accept Heart of Flesh, Heart of Stone (level 60) << Warrior/Shaman/Warlock
    .accept 99020 >>Accept Heart of Flesh, Heart of Stone (level 60) << Hunter/Mage/Druid
    .accept 99025 >>Accept Heart of Flesh, Heart of Stone (level 60) << Paladin/Rogue/Priest
    .target Loren Ravenlock
step
    .goto Un'Goro Crater,48.00,6.03
    >>Next stop: |cRXP_PICK_Un'Goro Crater|r
    >>Nearest flight point: |cRXP_PICK_Marshal's Refuge, Un'Goro Crater|r
    >>|cRXP_WARN_Before you enter The Shaper's Terrace: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 95924,1 >>Panic at the Digsite
    .accept 95925,1 >>Mapping the Way Forward
    .accept 99019,1 >>Heart of Flesh, Heart of Stone << Warrior/Shaman/Warlock
    .accept 99020,1 >>Heart of Flesh, Heart of Stone << Hunter/Mage/Druid
    .accept 99025,1 >>Heart of Flesh, Heart of Stone << Paladin/Rogue/Priest
    *You get these inside: Digestible Research
    +Ready to enter The Shaper's Terrace
step
    #completewith inside1
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Along the way in The Shaper's Terrace|r
    >>Kill 6 |cRXP_ENEMY_Ravasaur Matriarch|r (Panic at the Digsite)
    >>Kill 9 |cRXP_ENEMY_Ironhide Ravasaur|r (Panic at the Digsite)
    >>Do what the quest log asks here (Mapping the Way Forward)
    .complete -95924,2
    .complete -95924,3
    .complete -95925,1
    .complete -95925,2
    .complete -95925,3
    .complete -95925,4
    .complete -95925,5
    .use 271770
    .mob Ravasaur Matriarch
    .mob Ironhide Ravasaur
    .isOnQuest 95924,95925
step << Shaman/Warlock/Warrior
    #completewith inside1
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Along the way in The Shaper's Terrace|r
    >>Get |cRXP_LOOT_Corrupted Chestguard of the Harbinger|r. Check the quest log for where (Heart of Flesh, Heart of Stone)
    .complete -99019,1
    .isOnQuest 99019
step << Druid/Hunter/Mage
    #completewith inside1
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Along the way in The Shaper's Terrace|r
    >>Get |cRXP_LOOT_Corrupted Chestguard of the Warden|r. Check the quest log for where (Heart of Flesh, Heart of Stone)
    .complete -99020,1
    .isOnQuest 99020
step << Paladin/Priest/Rogue
    #completewith inside1
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Along the way in The Shaper's Terrace|r
    >>Get |cRXP_LOOT_Corrupted Chestguard of the Sentinel|r. Check the quest log for where (Heart of Flesh, Heart of Stone)
    .complete -99025,1
    .isOnQuest 99025
step
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Enter The Shaper's Terrace with a group|r
    >>Kill |cRXP_ENEMY_Venomridge|r (Panic at the Digsite)
    .complete -95924,1
    .mob Venomridge
    .isOnQuest 95924
step << Shaman/Warlock/Warrior
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Still inside The Shaper's Terrace|r
    >>Kill |cRXP_ENEMY_Direhorn Matriarch|r. Loot |cRXP_LOOT_Direhorn Matriarch's Heart|r (Heart of Flesh, Heart of Stone)
    .complete -99019,2
    .mob Direhorn Matriarch
    .isOnQuest 99019
step << Druid/Hunter/Mage
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Still inside The Shaper's Terrace|r
    >>Kill |cRXP_ENEMY_Direhorn Matriarch|r. Loot |cRXP_LOOT_Direhorn Matriarch's Heart|r (Heart of Flesh, Heart of Stone)
    .complete -99020,2
    .mob Direhorn Matriarch
    .isOnQuest 99020
step << Paladin/Priest/Rogue
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Still inside The Shaper's Terrace|r
    >>Kill |cRXP_ENEMY_Direhorn Matriarch|r. Loot |cRXP_LOOT_Direhorn Matriarch's Heart|r (Heart of Flesh, Heart of Stone)
    .complete -99025,2
    .mob Direhorn Matriarch
    .isOnQuest 99025
step << Shaman/Warlock/Warrior
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Still inside The Shaper's Terrace|r
    >>The last boss. First summon and kill Cinder, Vitrix, Snowtalon and Bolt: each takes 15 Power Crystals of one color, found in here and in Un'Goro Crater
    >>Kill |cRXP_ENEMY_Nanaya|r. Loot |cRXP_LOOT_Stone Heart of the Watcher|r (Heart of Flesh, Heart of Stone)
    .complete -99019,3
    .mob Nanaya
    .isOnQuest 99019
step << Druid/Hunter/Mage
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Still inside The Shaper's Terrace|r
    >>The last boss. First summon and kill Cinder, Vitrix, Snowtalon and Bolt: each takes 15 Power Crystals of one color, found in here and in Un'Goro Crater
    >>Kill |cRXP_ENEMY_Nanaya|r. Loot |cRXP_LOOT_Stone Heart of the Watcher|r (Heart of Flesh, Heart of Stone)
    .complete -99020,3
    .mob Nanaya
    .isOnQuest 99020
step << Paladin/Priest/Rogue
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Still inside The Shaper's Terrace|r
    >>The last boss. First summon and kill Cinder, Vitrix, Snowtalon and Bolt: each takes 15 Power Crystals of one color, found in here and in Un'Goro Crater
    >>Kill |cRXP_ENEMY_Nanaya|r. Loot |cRXP_LOOT_Stone Heart of the Watcher|r (Heart of Flesh, Heart of Stone)
    .complete -99025,3
    .mob Nanaya
    .isOnQuest 99025
step
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Still inside The Shaper's Terrace|r
    >>Click |cRXP_PICK_Partially Digested Journal|r
    .accept 95790 >>Accept Digestible Research
step
    #label inside1
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Still inside The Shaper's Terrace|r
    >>Kill |cRXP_ENEMY_Ravasaur Hunter|r, |cRXP_ENEMY_Ravasaur Matriarch|r or |cRXP_ENEMY_Ironhide Ravasaur|r. Loot 15 |cRXP_LOOT_Partially Digested Journal Page|r (Digestible Research)
    .complete -95790,1
    .mob Ravasaur Hunter
    .mob Ravasaur Matriarch
    .mob Ironhide Ravasaur
    .isOnQuest 95790
step << Shaman/Warlock/Warrior
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Before you leave The Shaper's Terrace: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Chestguard of the Harbinger|r. Check the quest log for where (Heart of Flesh, Heart of Stone)
    .complete -99019,1
    .isOnQuest 99019
step << Druid/Hunter/Mage
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Before you leave The Shaper's Terrace: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Chestguard of the Warden|r. Check the quest log for where (Heart of Flesh, Heart of Stone)
    .complete -99020,1
    .isOnQuest 99020
step << Paladin/Priest/Rogue
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Before you leave The Shaper's Terrace: get what is still missing|r
    >>Get |cRXP_LOOT_Corrupted Chestguard of the Sentinel|r. Check the quest log for where (Heart of Flesh, Heart of Stone)
    .complete -99025,1
    .isOnQuest 99025
step
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Before you leave The Shaper's Terrace: get what is still missing|r
    >>Kill 6 |cRXP_ENEMY_Ravasaur Matriarch|r (Panic at the Digsite)
    >>Kill 9 |cRXP_ENEMY_Ironhide Ravasaur|r (Panic at the Digsite)
    >>Do what the quest log asks here (Mapping the Way Forward)
    .complete -95924,2
    .complete -95924,3
    .complete -95925,1
    .complete -95925,2
    .complete -95925,3
    .complete -95925,4
    .complete -95925,5
    .use 271770
    .mob Ravasaur Matriarch
    .mob Ironhide Ravasaur
    .isOnQuest 95924,95925
step
    #label travel2
    .goto 2482,68.50,47.75
    >>Next stop: |cRXP_PICK_Mount Hyjal|r
    >>Nearest flight point: |cRXP_PICK_Mount Hyjal|r
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .turnin -99019 >>Turn in Heart of Flesh, Heart of Stone << Warrior/Shaman/Warlock
    .turnin -99020 >>Turn in Heart of Flesh, Heart of Stone << Hunter/Mage/Druid
    .turnin -99025 >>Turn in Heart of Flesh, Heart of Stone << Paladin/Rogue/Priest
    .target Loren Ravenlock
step
    #completewith travel3
    .goto Darkshore,32.43,43.75,-1
    .goto Dustwallow Marsh,71.60,56.30,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a boat from Auberdine (Darkshore), Theramore (Dustwallow Marsh) or Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    #label travel3
    .goto Ironforge,71.50,15.74
    >>Next stop: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Ironforge|r
    >>Talk to |cRXP_FRIENDLY_Curator Thorius|r
    .turnin -95790 >>Turn in Digestible Research
    .turnin -95924 >>Turn in Panic at the Digsite
    .turnin -95925 >>Turn in Mapping the Way Forward
    .target Curator Thorius
]])
