-- Auto-generated from guides/horde/dungeons/*.txt by scripts/build_plugin.py
-- Do not edit directly; edit the .txt sources and re-run scripts/build_plugin.py.

if UnitFactionGroup("player") ~= "Horde" then return end
if not RXPGuides or not RXPGuides.RegisterGuide then return end

-- Source: guides/horde/dungeons/09_Ragefire_Chasm_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 1-10
<< Horde
#name 09 Ragefire Chasm quests (H)
#displayname Ragefire Chasm (from level 9)

step
    #completewith travel1
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    #label travel1
    .goto Undercity,56.25,92.20
    >>Start in: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Varimathras|r in the Hall of the Dark Lady
    .accept 5725 >>Accept The Power to Destroy...
    .target Varimathras
step
    #completewith travel2
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Thunder Bluff,70.14,29.52
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Rahauro|r
    .accept 5722 >>Accept Searching for the Lost Satchel
    .accept 5723 >>Accept Testing an Enemy's Strength
    .target Rahauro
step
    .goto Orgrimmar,31.73,37.82
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 5726 >>Accept Hidden Enemies
    .target Thrall
step
    .goto Durotar,53.08,9.40
    >>Next stop: |cRXP_PICK_Durotar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Kill |cRXP_ENEMY_Burning Blade Fanatic|r or |cRXP_ENEMY_Burning Blade Apprentice|r. Loot |cRXP_LOOT_Lieutenant's Insignia|r (Hidden Enemies)
    .complete -5726,1
    .mob Burning Blade Fanatic
    .mob Burning Blade Apprentice
    .isOnQuest 5726
step
    .goto Orgrimmar,31.73,37.82
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -5726 >>Turn in Hidden Enemies
    .target Thrall
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 5727 >>Accept Hidden Enemies
    .target Thrall
    .isQuestTurnedIn 5726
step
    .goto Orgrimmar,49.47,50.59
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r
    .accept 5761 >>Accept Slaying the Beast
    .target Neeru Fireblade
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r or do what the quest asks there (Hidden Enemies)
    .complete -5727,1
    .use 14544
    .target Neeru Fireblade
    .isOnQuest 5727
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -5727 >>Turn in Hidden Enemies
    .target Thrall
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 5728 >>Accept Hidden Enemies
    .target Thrall
    .isQuestTurnedIn 5727
step
    .goto Orgrimmar,52.60,49.00
    >>|cRXP_WARN_Before you enter Ragefire Chasm: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 5723,1 >>Testing an Enemy's Strength
    .accept 5722,1 >>Searching for the Lost Satchel
    .accept 5725,1 >>The Power to Destroy...
    .accept 5728,1 >>Hidden Enemies
    .accept 5761,1 >>Slaying the Beast
    *You get these inside: Returning the Lost Satchel
    +Ready to enter Ragefire Chasm
step
    #completewith inside1
    .goto Orgrimmar,52.60,49.00
    >>|cRXP_WARN_Along the way in Ragefire Chasm|r
    >>Kill 8 |cRXP_ENEMY_Ragefire Trogg|r (Testing an Enemy's Strength)
    >>Kill 8 |cRXP_ENEMY_Ragefire Shaman|r (Testing an Enemy's Strength)
    >>Kill |cRXP_ENEMY_Searing Blade Cultist|r or |cRXP_ENEMY_Searing Blade Warlock|r. Loot |cRXP_LOOT_Spells of Shadow|r (The Power to Destroy...) and |cRXP_LOOT_Incantations from the Nether|r (The Power to Destroy...)
    .complete -5723,1
    .complete -5723,2
    .complete -5725,1
    .complete -5725,2
    .mob Ragefire Trogg
    .mob Ragefire Shaman
    .mob Searing Blade Cultist
    .mob Searing Blade Warlock
    .isOnQuest 5723,5725
step
    .goto Orgrimmar,52.60,49.00
    >>|cRXP_WARN_Enter Ragefire Chasm with a group|r
    >>Kill |cRXP_ENEMY_Taragaman the Hungerer|r. Loot |cRXP_LOOT_Taragaman the Hungerer's Heart|r (Slaying the Beast)
    .complete -5761,1
    .mob Taragaman the Hungerer
    .isOnQuest 5761
step
    .goto Orgrimmar,52.60,49.00
    >>|cRXP_WARN_Still inside Ragefire Chasm|r
    >>Kill |cRXP_ENEMY_Jergosh the Invoker|r (Hidden Enemies)
    .complete -5728,2
    .mob Jergosh the Invoker
    .isOnQuest 5728
step
    .goto Orgrimmar,52.60,49.00
    >>|cRXP_WARN_Still inside Ragefire Chasm|r
    >>Kill |cRXP_ENEMY_Bazzalan|r (Hidden Enemies)
    .complete -5728,1
    .mob Bazzalan
    .isOnQuest 5728
step
    .goto Orgrimmar,52.60,49.00
    >>|cRXP_WARN_Still inside Ragefire Chasm|r
    >>Talk to |cRXP_FRIENDLY_Maur Grimtotem|r
    .turnin -5722 >>Turn in Searching for the Lost Satchel
    .target Maur Grimtotem
step
    #label inside1
    .goto Orgrimmar,52.60,49.00
    >>|cRXP_WARN_Still inside Ragefire Chasm|r
    >>Talk to |cRXP_FRIENDLY_Maur Grimtotem|r
    .accept 5724 >>Accept Returning the Lost Satchel
    .target Maur Grimtotem
    .isQuestTurnedIn 5722
step
    .goto Orgrimmar,52.60,49.00
    >>|cRXP_WARN_Before you leave Ragefire Chasm: get what is still missing|r
    >>Kill 8 |cRXP_ENEMY_Ragefire Trogg|r (Testing an Enemy's Strength)
    >>Kill 8 |cRXP_ENEMY_Ragefire Shaman|r (Testing an Enemy's Strength)
    >>Kill |cRXP_ENEMY_Searing Blade Cultist|r or |cRXP_ENEMY_Searing Blade Warlock|r. Loot |cRXP_LOOT_Spells of Shadow|r (The Power to Destroy...) and |cRXP_LOOT_Incantations from the Nether|r (The Power to Destroy...)
    .complete -5723,1
    .complete -5723,2
    .complete -5725,1
    .complete -5725,2
    .mob Ragefire Trogg
    .mob Ragefire Shaman
    .mob Searing Blade Cultist
    .mob Searing Blade Warlock
    .isOnQuest 5723,5725
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -5728 >>Turn in Hidden Enemies
    .target Thrall
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r
    .turnin -5761 >>Turn in Slaying the Beast
    .target Neeru Fireblade
step
    #label travel2
    .goto Thunder Bluff,70.14,29.52
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Rahauro|r
    .turnin -5723 >>Turn in Testing an Enemy's Strength
    .turnin -5724 >>Turn in Returning the Lost Satchel
    .target Rahauro
step
    #completewith travel3
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    #label travel3
    .goto Undercity,56.25,92.20
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Varimathras|r in the Hall of the Dark Lady
    .turnin -5725 >>Turn in The Power to Destroy...
    .target Varimathras
]])

-- Source: guides/horde/dungeons/10_The_Hall_of_Thanes_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 1-10
<< Horde
#name 10 The Hall of Thanes quests (H)
#displayname The Hall of Thanes (from level 10)

step
    #completewith travel1
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Ironforge,27.63,47.83
    >>Start in: |cRXP_PICK_Ironforge|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>|cRXP_WARN_Before you enter The Hall of Thanes: get your group together|r
    *You get these inside: An Ancient Grudge
    +Ready to enter The Hall of Thanes
step
    .goto Ironforge,27.63,47.83
    >>|cRXP_WARN_Enter The Hall of Thanes with a group|r
    >>Talk to |cRXP_FRIENDLY_Ghostly Attendant|r
    .accept 96395 >>Accept An Ancient Grudge
    .target Ghostly Attendant
step
    .goto Ironforge,27.63,47.83
    >>|cRXP_WARN_Still inside The Hall of Thanes|r
    >>Kill |cRXP_ENEMY_Faldrim Anvilmar|r (An Ancient Grudge)
    .complete -96395,1
    .mob Faldrim Anvilmar
    .isOnQuest 96395
step
    #label travel1
    .goto Ironforge,27.63,47.83
    >>|cRXP_WARN_Still inside The Hall of Thanes|r
    >>Talk to |cRXP_FRIENDLY_Ghostly Attendant|r
    .turnin -96395 >>Turn in An Ancient Grudge
    .target Ghostly Attendant
]])

-- Source: guides/horde/dungeons/12_Wailing_Caverns_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 11-20
<< Horde
#name 12 Wailing Caverns quests (H)
#displayname Wailing Caverns (from level 12)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto The Barrens,62.37,37.62
    >>Start in: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>|cRXP_WARN_The quests for Wailing Caverns, and those before them, open between level 12 and 18. This guide picks them all up before you go in, so at level 18 one trip does the most|r
    +Start collecting the quests
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r in Ratchet
    .accept 865 >>Accept Raptor Horns (level 13)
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
    .accept 1491 >>Accept Smart Drinks (level 13)
    .target Mebok Mizzyrix
    .isQuestTurnedIn 865
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r at the Crossroads
    .accept 870 >>Accept The Forgotten Pools
    .target Tonga Runetotem
step
    .goto The Barrens,45.06,22.53
    >>Explore the waters of the Forgotten Pools (The Forgotten Pools)
    .complete -870,1
    .isOnQuest 870
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r at the Crossroads
    .turnin -870 >>Turn in The Forgotten Pools
    .target Tonga Runetotem
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r at the Crossroads
    .accept 877 >>Accept The Stagnant Oasis
    .target Tonga Runetotem
    .isQuestTurnedIn 870
step
    .goto The Barrens,55.61,42.75
    >>Go to |cRXP_PICK_Bubbling Fissure|r and do what the quest asks (The Stagnant Oasis)
    .complete -877,1
    .use 5068
    .isOnQuest 877
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r at the Crossroads
    .turnin -877 >>Turn in The Stagnant Oasis
    .target Tonga Runetotem
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r at the Crossroads
    .accept 880 >>Accept Altered Beings
    .target Tonga Runetotem
    .isQuestTurnedIn 877
step
    .goto The Barrens,46.78,39.94
    >>Kill |cRXP_ENEMY_Oasis Snapjaw|r or |cRXP_ENEMY_Oasis Snapjaw Hatchling|r. Loot 8 |cRXP_LOOT_Altered Snapjaw Shell|r (Altered Beings)
    .complete -880,1
    .mob Oasis Snapjaw
    .mob Oasis Snapjaw Hatchling
    .isOnQuest 880
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r at the Crossroads
    .turnin -880 >>Turn in Altered Beings
    .target Tonga Runetotem
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r at the Crossroads
    .accept 1489 >>Accept Hamuul Runetotem
    .target Tonga Runetotem
    .isQuestTurnedIn 880
step
    .goto Thunder Bluff,22.81,20.89
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Apothecary Zamah|r
    .accept 962 >>Accept Serpentbloom (level 14)
    .target Apothecary Zamah
step
    .goto Thunder Bluff,78.62,28.56
    >>Talk to |cRXP_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .turnin -1489 >>Turn in Hamuul Runetotem
    .target Arch Druid Hamuul Runetotem
step
    .goto Thunder Bluff,78.62,28.56
    >>Talk to |cRXP_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .accept 1490 >>Accept Nara Wildmane
    .target Arch Druid Hamuul Runetotem
    .isQuestTurnedIn 1489
step
    .goto Thunder Bluff,75.65,31.61
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .turnin -1490 >>Turn in Nara Wildmane
    .target Nara Wildmane
step
    .goto Thunder Bluff,75.65,31.61
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .accept 914 >>Accept Leaders of the Fang
    .target Nara Wildmane
    .isQuestTurnedIn 1490
step
    .goto The Barrens,45.99,35.66
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_The Crossroads, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Nalpak|r in the cave above the entrance
    .accept 1486 >>Accept Deviate Hides (level 13)
    .target Nalpak
step
    .goto The Barrens,46.01,35.74
    >>Talk to |cRXP_FRIENDLY_Ebru|r in the cave above the entrance
    .accept 1487 >>Accept Deviate Eradication (level 15)
    .target Ebru
step
    .goto The Barrens,46.83,34.66
    >>|cRXP_WARN_You now have every quest for Wailing Caverns that starts outside. If one isn't ticked, go back and get it|r
    .accept 914,1 >>Leaders of the Fang
    .accept 1486,1 >>Deviate Hides
    .accept 1491,1 >>Smart Drinks
    .accept 959,1 >>Trouble at the Docks
    .accept 962,1 >>Serpentbloom
    .accept 1487,1 >>Deviate Eradication
    *Next, outside the instance: Trouble at the Docks, Deviate Hides, Smart Drinks, Serpentbloom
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
    >>Open |cRXP_PICK_Serpentbloom|r. Loot 10 |cRXP_LOOT_Serpentbloom|r (Serpentbloom)
    *Smart Drinks, Serpentbloom: outside the instance, before you go in. There is more of it inside
    .complete -1491,1
    .complete -962,1
    .mob Devouring Ectoplasm
    .isOnQuest 1491,962
step
    .goto The Barrens,46.00,36.50
    >>|cRXP_WARN_Before you enter Wailing Caverns: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 914,1 >>Leaders of the Fang
    .accept 1486,1 >>Deviate Hides
    .accept 1491,1 >>Smart Drinks
    .accept 959,1 >>Trouble at the Docks
    .accept 962,1 >>Serpentbloom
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
    .goto The Barrens,46.00,36.50
    >>|cRXP_WARN_Enter Wailing Caverns with a group|r
    >>Kill |cRXP_ENEMY_Lord Cobrahn|r or |cRXP_ENEMY_Cobrahn Snake Form|r. Loot |cRXP_LOOT_Gem of Cobrahn|r (Leaders of the Fang)
    .complete -914,1
    .mob Lord Cobrahn
    .mob Cobrahn Snake Form
    .isOnQuest 914
step
    .goto The Barrens,46.00,36.50
    >>|cRXP_WARN_Still inside Wailing Caverns|r
    >>Get |cRXP_LOOT_Gem of Anacondra|r. Check the quest log for where (Leaders of the Fang)
    .complete -914,2
    .isOnQuest 914
step
    .goto The Barrens,46.00,36.50
    >>|cRXP_WARN_Still inside Wailing Caverns|r
    >>Kill |cRXP_ENEMY_Lord Pythas|r. Loot |cRXP_LOOT_Gem of Pythas|r (Leaders of the Fang)
    .complete -914,3
    .mob Lord Pythas
    .isOnQuest 914
step
    .goto The Barrens,46.00,36.50
    >>|cRXP_WARN_Still inside Wailing Caverns|r
    >>Kill |cRXP_ENEMY_Lord Serpentis|r. Loot |cRXP_LOOT_Gem of Serpentis|r (Leaders of the Fang)
    .complete -914,4
    .mob Lord Serpentis
    .isOnQuest 914
step
    #label inside1
    .goto The Barrens,46.00,36.50
    >>|cRXP_WARN_Still inside Wailing Caverns|r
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
    .goto The Barrens,48.18,32.78
    >>Talk to |cRXP_FRIENDLY_Falla Sagewind|r on top of the mountain
    .turnin -6981 >>Turn in The Glowing Shard
    .target Falla Sagewind
step
    .goto Thunder Bluff,75.65,31.61
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .turnin -914 >>Turn in Leaders of the Fang
    .target Nara Wildmane
step
    #label travel1
    .goto Thunder Bluff,22.81,20.89
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Apothecary Zamah|r
    .turnin -962 >>Turn in Serpentbloom
    .target Apothecary Zamah
]])

-- Source: guides/horde/dungeons/15_Ruins_of_Lordaeron_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 11-20
<< Horde
#name 15 Ruins of Lordaeron quests (H)
#displayname Ruins of Lordaeron (from level 15)

step
    #completewith travel1
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Silverpine Forest,42.80,40.86
    >>Start in: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r at the Sepulcher, in or next to the inn
    .accept 447 >>Accept A Recipe For Death
    .target Apothecary Renferrel
step
    .goto Silverpine Forest,35.34,10.38
    >>Kill |cRXP_ENEMY_Mist Creeper|r, |cRXP_ENEMY_Moss Stalker|r or |cRXP_ENEMY_Krethis Shadowspinner|r. Loot 6 |cRXP_LOOT_Skittering Blood|r (A Recipe For Death)
    .complete -447,2
    .mob Mist Creeper
    .mob Moss Stalker
    .mob Krethis Shadowspinner
    .isOnQuest 447
step
    .goto Silverpine Forest,50.41,18.50
    >>Kill |cRXP_ENEMY_Ferocious Grizzled Bear|r or |cRXP_ENEMY_Giant Grizzled Bear|r. Loot 6 |cRXP_LOOT_Grizzled Bear Heart|r (A Recipe For Death)
    .complete -447,1
    .mob Ferocious Grizzled Bear
    .mob Giant Grizzled Bear
    .isOnQuest 447
step
    .goto Undercity,48.82,69.28
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -447 >>Turn in A Recipe For Death
    .target Master Apothecary Faranell
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 450 >>Accept A Recipe For Death
    .target Master Apothecary Faranell
    .isQuestTurnedIn 447
step
    .goto Tirisfal Glades,65.49,60.25
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Deathguard Linnea|r
    .accept 356 >>Accept Rear Guard Patrol
    .target Deathguard Linnea
step
    .goto Tirisfal Glades,75.81,60.48
    >>Kill 8 |cRXP_ENEMY_Wandering Spirit|r (Rear Guard Patrol)
    >>Kill 8 |cRXP_ENEMY_Bleeding Horror|r (Rear Guard Patrol)
    .complete -356,2
    .complete -356,1
    .mob Wandering Spirit
    .mob Bleeding Horror
    .isOnQuest 356
step
    .goto Tirisfal Glades,65.49,60.25
    >>Talk to |cRXP_FRIENDLY_Deathguard Linnea|r
    .turnin -356 >>Turn in Rear Guard Patrol
    .target Deathguard Linnea
step
    .goto Tirisfal Glades,65.49,60.25
    >>Talk to |cRXP_FRIENDLY_Deathguard Linnea|r
    .accept 99156 >>Accept Rear Guard Patrol
    .target Deathguard Linnea
    .isQuestTurnedIn 356
step
    .goto Tirisfal Glades,82.67,44.69
    >>Kill |cRXP_ENEMY_Riptear|r (elite, bring help). Loot |cRXP_LOOT_Riptear's Heart|r (Rear Guard Patrol)
    .complete -99156,1
    .mob Riptear
    .isOnQuest 99156
step
    .goto Tirisfal Glades,65.49,60.25
    >>Talk to |cRXP_FRIENDLY_Deathguard Linnea|r
    .turnin -99156 >>Turn in Rear Guard Patrol
    .target Deathguard Linnea
step
    .goto Tirisfal Glades,65.25,60.20
    >>Talk to |cRXP_FRIENDLY_Deathguard Kristof|r
    .accept 92422 >>Accept The Wrath of Rath'mael
    .target Deathguard Kristof
    .isQuestTurnedIn 99156
step
    .goto Silverpine Forest,42.98,73.18
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>In Pyrewood Village: Open |cRXP_PICK_Berard's Bookshelf|r. Loot |cRXP_LOOT_Berard's Journal|r (A Recipe For Death)
    .complete -450,1
    .isOnQuest 450
step
    .goto Silverpine Forest,42.80,40.86
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r at the Sepulcher, in or next to the inn
    .turnin -450 >>Turn in A Recipe For Death
    .target Apothecary Renferrel
step
    .goto Silverpine Forest,42.80,40.86
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r at the Sepulcher, in or next to the inn
    .accept 451 >>Accept A Recipe For Death
    .target Apothecary Renferrel
    .isQuestTurnedIn 450
step
    .goto Silverpine Forest,44.52,43.02
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Talk to |cRXP_FRIENDLY_Tabitha Heartweaver|r at the Sepulcher
    .accept 92401 >>Accept A Frightened Request
    .target Tabitha Heartweaver
step
    .goto Silverpine Forest,72.00,36.80
    >>Kill |cRXP_ENEMY_Lake Skulker|r or |cRXP_ENEMY_Elder Lake Skulker|r. Loot 6 |cRXP_LOOT_Lake Skulker Moss|r (A Recipe For Death)
    .complete -451,1
    .mob Lake Skulker
    .mob Elder Lake Skulker
    .isOnQuest 451
step
    .goto Silverpine Forest,78.50,31.08
    >>Kill |cRXP_ENEMY_Vile Fin Tidecaller|r or |cRXP_ENEMY_Vile Fin Shorecreeper|r. Loot |cRXP_LOOT_Hardened Tumor|r (A Recipe For Death)
    .complete -451,3
    .mob Vile Fin Tidecaller
    .mob Vile Fin Shorecreeper
    .isOnQuest 451
step
    .goto Silverpine Forest,76.96,24.73
    >>Kill |cRXP_ENEMY_Lake Creeper|r or |cRXP_ENEMY_Elder Lake Creeper|r. Loot 6 |cRXP_LOOT_Lake Creeper Moss|r (A Recipe For Death)
    .complete -451,2
    .mob Lake Creeper
    .mob Elder Lake Creeper
    .isOnQuest 451
step
    .goto Undercity,58.08,89.51
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Morbin Lightbane|r
    .accept 92421 >>Accept Light's Justice
    .target Morbin Lightbane
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -451 >>Turn in A Recipe For Death
    .target Master Apothecary Faranell
step
    .goto Undercity,46.31,71.91
    >>Talk to |cRXP_FRIENDLY_Theodore Griffs|r
    .accept 95216 >>Accept The New Plague
    .target Theodore Griffs
    .isQuestTurnedIn 451
step
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_Before you enter Ruins of Lordaeron: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 92401,1 >>A Frightened Request
    .accept 92421,1 >>Light's Justice
    .accept 92422,1 >>The Wrath of Rath'mael
    .accept 95216,1 >>The New Plague
    *You get these inside: Unending Torment, Crest of Lordaeron
    +Ready to enter Ruins of Lordaeron
step
    #completewith inside1
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_Along the way in Ruins of Lordaeron|r
    >>Investigate the disappearance of Edward Heartweaver in the Ruins of Lordaeron. (A Frightened Request)
    >>Kill |cRXP_ENEMY_Skeleton|r, |cRXP_ENEMY_Cadaver|r or |cRXP_ENEMY_Ragged Ghoul|r. Loot 25 |cRXP_LOOT_Intact Limbs|r (Light's Justice)
    .complete -92401,1
    .complete -92421,1
    .mob Skeleton
    .mob Cadaver
    .mob Ragged Ghoul
    .isOnQuest 92401,92421
step
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_Enter Ruins of Lordaeron with a group|r
    >>Kill |cRXP_ENEMY_The Baron|r (elite, bring help) until you get |cRXP_LOOT_Abominable Head|r, then use it to start the quest
    .mob The Baron
    .collect 280438,1,97288
    .use 280438
    .accept 97288 >>Accept Unending Torment
step
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_Still inside Ruins of Lordaeron|r
    >>Kill |cRXP_ENEMY_Witherfang|r. Loot |cRXP_LOOT_Highly Toxic Strain|r (The New Plague)
    .complete -95216,1
    .mob Witherfang
    .isOnQuest 95216
step
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_Still inside Ruins of Lordaeron|r
    >>Kill |cRXP_ENEMY_Rath'mael|r (The Wrath of Rath'mael)
    .complete -92422,1
    .mob Rath'mael
    .isOnQuest 92422
step
    #label inside1
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_Still inside Ruins of Lordaeron|r
    >>Open |cRXP_PICK_Crest of Lordaeron|r until you get |cRXP_LOOT_Crest of Lordaeron|r, then use it to start the quest
    .collect 275521,1,95204
    .use 275521
    .accept 95204 >>Accept Crest of Lordaeron
step
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_Before you leave Ruins of Lordaeron: get what is still missing|r
    >>Investigate the disappearance of Edward Heartweaver in the Ruins of Lordaeron. (A Frightened Request)
    >>Kill |cRXP_ENEMY_Skeleton|r, |cRXP_ENEMY_Cadaver|r or |cRXP_ENEMY_Ragged Ghoul|r. Loot 25 |cRXP_LOOT_Intact Limbs|r (Light's Justice)
    .complete -92401,1
    .complete -92421,1
    .mob Skeleton
    .mob Cadaver
    .mob Ragged Ghoul
    .isOnQuest 92401,92421
step
    .goto Tirisfal Glades,65.25,60.20
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Deathguard Kristof|r
    .turnin -92422 >>Turn in The Wrath of Rath'mael
    .target Deathguard Kristof
step
    .goto Undercity,73.06,32.85
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Oran Snakewrithe|r
    .turnin -95204 >>Turn in Crest of Lordaeron
    .target Oran Snakewrithe
step
    .goto Undercity,48.82,69.28
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -97288 >>Turn in Unending Torment
    .target Master Apothecary Faranell
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 97289 >>Accept Unending Torment
    .target Master Apothecary Faranell
    .isQuestTurnedIn 97288
step
    .goto Undercity,45.88,61.70
    >>Talk to |cRXP_FRIENDLY_Unfinished Abomination|r
    .turnin -97289 >>Turn in Unending Torment
    .target Unfinished Abomination
step
    .goto Undercity,45.88,61.70
    >>Talk to |cRXP_FRIENDLY_Unfinished Abomination|r
    .accept 97290 >>Accept Unending Torment
    .target Unfinished Abomination
    .isQuestTurnedIn 97289
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -97290 >>Turn in Unending Torment
    .target Master Apothecary Faranell
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 97291 >>Accept Unending Torment
    .target Master Apothecary Faranell
    .isQuestTurnedIn 97290
step
    .goto Undercity,58.08,89.51
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Morbin Lightbane|r
    .turnin -92421 >>Turn in Light's Justice
    .target Morbin Lightbane
step
    .goto Undercity,75.20,51.18
    >>Buy |cRXP_LOOT_Essence of Agony|r from |cRXP_FRIENDLY_Ezekiel Graves|r (Unending Torment)
    .complete -97291,3
    .target Ezekiel Graves
    .isOnQuest 97291
step
    .goto Undercity,65.19,49.84
    >>Get |cRXP_LOOT_Toxic Skullcap|r from |cRXP_FRIENDLY_Tawny Grisette|r. You may have to buy it or do something for it (Unending Torment)
    .complete -97291,1
    .target Tawny Grisette
    .isOnQuest 97291
step
    .goto Undercity,54.00,49.33
    >>Open |cRXP_PICK_Blisterweed|r. Loot |cRXP_LOOT_Blisterweed|r (Unending Torment)
    .complete -97291,2
    .isOnQuest 97291
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -97291 >>Turn in Unending Torment
    .target Master Apothecary Faranell
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 97292 >>Accept Unending Torment
    .target Master Apothecary Faranell
    .isQuestTurnedIn 97291
step
    .goto Undercity,45.98,61.92
    >>Go to |cRXP_PICK_Othmar's Head|r and do what the quest asks (Unending Torment)
    .complete -97292,1
    .use 281327
    .isOnQuest 97292
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -97292 >>Turn in Unending Torment
    .target Master Apothecary Faranell
step
    .goto Undercity,46.31,71.91
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Theodore Griffs|r
    .turnin -95216 >>Turn in The New Plague
    .target Theodore Griffs
step
    #label travel1
    .goto Silverpine Forest,44.52,43.02
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Talk to |cRXP_FRIENDLY_Tabitha Heartweaver|r at the Sepulcher
    .turnin -92401 >>Turn in A Frightened Request
    .target Tabitha Heartweaver
]])

-- Source: guides/horde/dungeons/15_Shadowfang_Keep_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 11-20
<< Horde
#name 15 Shadowfang Keep quests (H)
#displayname Shadowfang Keep (from level 15)

step
    #completewith travel1
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,53.74,54.46
    >>Start in: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>|cRXP_WARN_The quests for Shadowfang Keep, and those before them, open between level 15 and 19. This guide picks them all up before you go in, so at level 19 one trip does the most|r
    +Start collecting the quests
step << Undead Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 91858 >>Accept Diplomatic Incident (level 18) << Undead Paladin
    .target Danitha Morr
step
    .goto Undercity,53.74,54.46
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Keeper Bel'dugur|r in the Apothecarium
    .accept 1013 >>Accept The Book of Ur (level 16)
    .target Keeper Bel'dugur
step
    .goto Silverpine Forest,44.20,39.81
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r at the Sepulcher
    .accept 1014 >>Accept Arugal Must Die (level 18)
    .target Dalar Dawnweaver
step
    #label travel1
    .goto Silverpine Forest,43.42,40.86
    >>Talk to |cRXP_FRIENDLY_High Executor Hadrec|r at the Sepulcher, down in the crypt
    .accept 1098 >>Accept Deathstalkers in Shadowfang (level 18)
    .target High Executor Hadrec
step << Undead Paladin
    #completewith travel2
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .turnin -91858 >>Turn in Diplomatic Incident << Undead Paladin
    .target Trevan Rol
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .accept 91859 >>Accept A Curious Pair (level 18) << Undead Paladin
    .target Trevan Rol
    .isQuestTurnedIn 91858
step << Undead Paladin
    .goto Silverpine Forest,45.81,41.88
    >>Talk to |cRXP_FRIENDLY_Deathguard Baldren|r at the Sepulcher
    .turnin -91859 >>Turn in A Curious Pair << Undead Paladin
    .target Deathguard Baldren
step << Undead Paladin
    .goto Silverpine Forest,45.81,41.88
    >>Talk to |cRXP_FRIENDLY_Deathguard Baldren|r at the Sepulcher
    .accept 91860 >>Accept A Grim Fate (level 18) << Undead Paladin
    .target Deathguard Baldren
    .isQuestTurnedIn 91859
step << Undead Paladin
    .goto Silverpine Forest,65.02,34.10
    >>Go to |cRXP_PICK_Charred Remains|r and do what the quest asks (A Grim Fate)
    .complete -91860,1
    .isOnQuest 91860
step << Undead Paladin
    .goto Silverpine Forest,65.02,34.10
    >>Click |cRXP_PICK_Charred Remains|r
    .turnin -91860 >>Turn in A Grim Fate << Undead Paladin
step << Undead Paladin
    .goto Silverpine Forest,65.02,34.10
    >>Click |cRXP_PICK_Charred Remains|r
    .accept 91861 >>Accept Into Fenris Keep (level 18) << Undead Paladin
    .isQuestTurnedIn 91860
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .turnin -91861 >>Turn in Into Fenris Keep << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .accept 91862 >>Accept Lumina Windsinger (level 18) << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 91861
step << Undead Paladin
    .goto Silverpine Forest,65.71,24.03
    >>Kill |cRXP_ENEMY_Raging Rot Hide|r, |cRXP_ENEMY_Rot Hide Savage|r or |cRXP_ENEMY_Rot Hide Bruiser|r. Loot |cRXP_LOOT_Fenris Isle Key|r (Lumina Windsinger)
    .complete -91862,1
    .mob Raging Rot Hide
    .mob Rot Hide Savage
    .mob Rot Hide Bruiser
    .isOnQuest 91862
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .turnin -91862 >>Turn in Lumina Windsinger << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .accept 96204 >>Accept The Windshaper's Wrath (level 18) << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 91862
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r again (The Windshaper's Wrath)
    +The Windshaper's Wrath: part 1 done
    .target Lumina Windsinger
    .isOnQuest 96204
step << Undead Paladin
    .goto Silverpine Forest,65.70,29.70
    >>Escort Lumina Windsinger to safety (The Windshaper's Wrath)
    .complete -96204,1
    .complete -96204,2
    .isOnQuest 96204
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .turnin -96204 >>Turn in The Windshaper's Wrath << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .accept 95034 >>Accept The Debt (level 18) << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 96204
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r again (The Debt)
    .complete -95034,1
    .target Lumina Windsinger
    .isOnQuest 95034
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .turnin -95034 >>Turn in The Debt << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    #label travel2
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .accept 95036 >>Accept A Moon-Kissed Blade (level 20) << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 95034
step << Rogue
    #completewith travel3
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Rogue
    #label travel3
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78261 >>Accept The Horn of Xelthos << Rogue
step << Warlock
    #completewith travel4
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    #label travel4
    .goto The Barrens,49.31,57.21
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Camp Taurajo, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Doan Karhan|r
    .accept 1740 >>Accept The Orb of Soran'ruk (level 20) << Warlock
    .target Doan Karhan
step
    >>|cRXP_WARN_You now have every quest for Shadowfang Keep that starts outside. If one isn't ticked, go back and get it|r
    .accept 78261,1 >>The Horn of Xelthos << Rogue
    .accept 1013,1 >>The Book of Ur
    .accept 1098,1 >>Deathstalkers in Shadowfang
    .accept 1014,1 >>Arugal Must Die
    .accept 1740,1 >>The Orb of Soran'ruk << Warlock
    .accept 95036,1 >>A Moon-Kissed Blade << Undead Paladin
    *Next, outside the instance: The Horn of Xelthos << Rogue
    *Next, outside the instance: A Moon-Kissed Blade << Undead Paladin
    +I have all the quests for Shadowfang Keep
step << Undead Paladin
    #completewith travel5
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Undead Paladin
    #label travel5
    .goto Stonetalon Mountains,58.22,51.74
    >>Next stop: |cRXP_PICK_Stonetalon Mountains|r
    >>Nearest flight point: |cRXP_PICK_Sun Rock Retreat, Stonetalon Mountains|r
    >>Get |cRXP_LOOT_Trevan's Weapon Notes|r. Check the quest log for where (A Moon-Kissed Blade)
    *The arrow points to your next stop
    .complete -95036,1
    .isOnQuest 95036
step << Rogue
    #completewith travel6
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Rogue
    #label travel6
    .goto Stonetalon Mountains,58.22,51.74
    >>Next stop: |cRXP_PICK_Stonetalon Mountains|r
    >>Nearest flight point: |cRXP_PICK_Sun Rock Retreat, Stonetalon Mountains|r
    >>Talk to |cRXP_FRIENDLY_Veenix|r or do what the quest asks there (The Horn of Xelthos)
    +The Horn of Xelthos: part 1 done
    .target Veenix
    .isOnQuest 78261
step
    #completewith travel7
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Silverpine Forest,44.80,67.80
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>|cRXP_WARN_Before you enter Shadowfang Keep: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 78261,1 >>The Horn of Xelthos << Rogue
    .accept 1013,1 >>The Book of Ur
    .accept 1098,1 >>Deathstalkers in Shadowfang
    .accept 1014,1 >>Arugal Must Die
    .accept 1740,1 >>The Orb of Soran'ruk << Warlock
    .accept 95036,1 >>A Moon-Kissed Blade << Undead Paladin
    +Ready to enter Shadowfang Keep
step << Warlock
    #completewith inside2
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Along the way in Shadowfang Keep|r
    >>Kill |cRXP_ENEMY_Shadowfang Darksoul|r. Loot |cRXP_LOOT_Large Soran'ruk Fragment|r (The Orb of Soran'ruk)
    .complete -1740,2
    .mob Shadowfang Darksoul
    .isOnQuest 1740
step << Rogue
    #completewith inside2
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Along the way in Shadowfang Keep|r
    >>Open |cRXP_PICK_Ornamented Chest|r. Loot |cRXP_LOOT_Horn of Xelthos|r (The Horn of Xelthos)
    .complete -78261,1
    .complete -78261,2
    .isOnQuest 78261
step
    #completewith inside1
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_On the way in Shadowfang Keep|r
    >>After |cRXP_ENEMY_Rethilgore|r, free the prisoner in the cell beside him: he opens the door to the courtyard
    +Done
step
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Enter Shadowfang Keep with a group|r
    >>Talk to |cRXP_FRIENDLY_Deathstalker Vincent|r
    .turnin -1098 >>Turn in Deathstalkers in Shadowfang
    .target Deathstalker Vincent
step
    #label inside1
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Still inside Shadowfang Keep|r
    >>Open |cRXP_PICK_The Book of Ur|r. Loot |cRXP_LOOT_The Book of Ur|r (The Book of Ur)
    .complete -1013,1
    .isOnQuest 1013
step
    #label inside2
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Still inside Shadowfang Keep|r
    >>Kill |cRXP_ENEMY_Archmage Arugal|r or |cRXP_ENEMY_Arugal|r. Loot |cRXP_LOOT_Head of Arugal|r (Arugal Must Die)
    .complete -1014,1
    .mob Archmage Arugal
    .mob Arugal
    .isOnQuest 1014
step << Undead Paladin
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Still inside Shadowfang Keep|r
    >>Open |cRXP_PICK_Enchanted Silver Ingot|r. Loot |cRXP_LOOT_Enchanted Silver Ingot|r (A Moon-Kissed Blade)
    .complete -95036,3
    .isOnQuest 95036
step << Warlock
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Before you leave Shadowfang Keep: get what is still missing|r
    >>Kill |cRXP_ENEMY_Shadowfang Darksoul|r. Loot |cRXP_LOOT_Large Soran'ruk Fragment|r (The Orb of Soran'ruk)
    .complete -1740,2
    .mob Shadowfang Darksoul
    .isOnQuest 1740
step << Rogue
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Before you leave Shadowfang Keep: get what is still missing|r
    >>Open |cRXP_PICK_Ornamented Chest|r. Loot |cRXP_LOOT_Horn of Xelthos|r (The Horn of Xelthos)
    .complete -78261,1
    .complete -78261,2
    .isOnQuest 78261
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r at the Sepulcher
    .turnin -1014 >>Turn in Arugal Must Die
    .target Dalar Dawnweaver
step
    #label travel7
    .goto Undercity,53.74,54.46
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Keeper Bel'dugur|r in the Apothecarium
    .turnin -1013 >>Turn in The Book of Ur
    .target Keeper Bel'dugur
step << Undead Paladin
    #completewith travel8
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Undead Paladin
    .goto Ashenvale,11.84,34.47
    >>Next stop: |cRXP_PICK_Ashenvale|r
    >>Nearest flight point: |cRXP_PICK_Zoram'gar Outpost, Ashenvale|r
    >>Talk to |cRXP_FRIENDLY_Ulric Frostveil|r at Zoram'gar Outpost
    .accept 95042 >>Accept Seeking the Kor Gem (level 20) << Undead Paladin
    .target Ulric Frostveil
    .isOnQuest 95036
step << Undead Paladin
    #label travel8
    .goto Ashenvale,13.55,12.06
    >>Kill |cRXP_ENEMY_Blackfathom Tide Priestess|r (elite, bring help). Loot |cRXP_LOOT_Corrupted Kor Gem|r (Seeking the Kor Gem)
    .complete -95042,1
    .mob Blackfathom Tide Priestess
    .isOnQuest 95042
step << Warlock
    #completewith travel9
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    .goto Ashenvale,14.50,14.20
    >>Next stop: |cRXP_PICK_Ashenvale|r
    >>Nearest flight point: |cRXP_PICK_Zoram'gar Outpost, Ashenvale|r
    >>|cRXP_WARN_Before you enter Blackfathom Deeps: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 1740,1 >>The Orb of Soran'ruk << Warlock
    +Ready to enter Blackfathom Deeps
step << Warlock
    #label travel9
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Enter Blackfathom Deeps with a group|r
    >>Kill |cRXP_ENEMY_Twilight Acolyte|r. Loot 3 |cRXP_LOOT_Soran'ruk Fragment|r (The Orb of Soran'ruk)
    .complete -1740,1
    .mob Twilight Acolyte
    .isOnQuest 1740
step << Undead Paladin
    #completewith travel10
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Undead Paladin
    .goto Ashenvale,11.84,34.47
    >>Talk to |cRXP_FRIENDLY_Ulric Frostveil|r at Zoram'gar Outpost
    .turnin -95042 >>Turn in Seeking the Kor Gem << Undead Paladin
    .target Ulric Frostveil
step << Undead Paladin
    #label travel10
    .goto The Barrens,49.31,57.21
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Camp Taurajo, The Barrens|r
    >>You got |cRXP_LOOT_Purified Kor Gem|r for turning in Seeking the Kor Gem (A Moon-Kissed Blade)
    *The arrow points to your next stop
    .complete -95036,4
    .isOnQuest 95036
step << Warlock
    #completewith travel11
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    #label travel11
    .goto The Barrens,49.31,57.21
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Camp Taurajo, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Doan Karhan|r
    .turnin -1740 >>Turn in The Orb of Soran'ruk << Warlock
    .target Doan Karhan
step << Undead Paladin
    #completewith travel12
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Undead Paladin
    .goto Westfall,42.50,71.70
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Grom'gol, Stranglethorn Vale|r
    >>|cRXP_WARN_Before you enter The Deadmines: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 95036,1 >>A Moon-Kissed Blade << Undead Paladin
    +Ready to enter The Deadmines
step << Undead Paladin
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_Enter The Deadmines with a group|r
    >>Kill |cRXP_ENEMY_Goblin Woodcarver|r. Loot |cRXP_LOOT_Whitestone Oak Lumber|r (A Moon-Kissed Blade)
    .complete -95036,2
    .mob Goblin Woodcarver
    .isOnQuest 95036
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .turnin -95036 >>Turn in A Moon-Kissed Blade << Undead Paladin
    .target Trevan Rol
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .accept 95111 >>Accept An Underrated Talent (level 20) << Undead Paladin
    .target Trevan Rol
    .isQuestTurnedIn 95036
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .turnin -95111 >>Turn in An Underrated Talent << Undead Paladin
    .target Ott
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .accept 95125 >>Accept Ott's Masterwork (level 20) << Undead Paladin
    .target Ott
    .isQuestTurnedIn 95111
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r again (Ott's Masterwork)
    .complete -95125,1
    .target Ott
    .isOnQuest 95125
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .turnin -95125 >>Turn in Ott's Masterwork << Undead Paladin
    .target Ott
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .accept 95126 >>Accept The Moonsilver Blade (level 20) << Undead Paladin
    .target Ott
    .isQuestTurnedIn 95125
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .turnin -95126 >>Turn in The Moonsilver Blade << Undead Paladin
    .target Trevan Rol
step << Undead Paladin
    #label travel12
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .accept 95140 >>Accept Old Fire-Eye (level 20) << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 95126
step << Rogue
    #completewith travel13
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Click |cRXP_PICK_Dead Drop|r
    .turnin -78261 >>Turn in The Horn of Xelthos << Rogue
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78307 >>Accept The Horn of Xelthos << Rogue
    .isQuestTurnedIn 78261
step << Rogue
    #label travel13
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .turnin -78307 >>Turn in The Horn of Xelthos << Rogue
step << Undead Paladin
    #completewith travel14
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Undead Paladin
    .goto Silverpine Forest,49.22,86.54
    >>Kill |cRXP_ENEMY_Old Fire-Eye|r (elite, bring help) (Old Fire-Eye)
    .complete -95140,1
    .complete -95140,2
    .mob Old Fire-Eye
    .isOnQuest 95140
step << Undead Paladin
    #label travel14
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .turnin -95140 >>Turn in Old Fire-Eye << Undead Paladin
    .target Lumina Windsinger
]])

-- Source: guides/horde/dungeons/17_Blackfathom_Deeps_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 11-20
<< Horde
#name 17 Blackfathom Deeps quests (H)
#displayname Blackfathom Deeps (from level 17)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    #label travel1
    .goto Ashenvale,11.56,34.29
    >>Start in: |cRXP_PICK_Ashenvale|r
    >>Nearest flight point: |cRXP_PICK_Zoram'gar Outpost, Ashenvale|r
    >>|cRXP_WARN_The quests for Blackfathom Deeps, and those before them, open between level 17 and 22. This guide picks them all up before you go in, so at level 22 one trip does the most|r
    +Start collecting the quests
step << Undead Paladin
    #completewith travel2
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Undead Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 91858 >>Accept Diplomatic Incident (level 18) << Undead Paladin
    .target Danitha Morr
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .turnin -91858 >>Turn in Diplomatic Incident << Undead Paladin
    .target Trevan Rol
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .accept 91859 >>Accept A Curious Pair (level 18) << Undead Paladin
    .target Trevan Rol
    .isQuestTurnedIn 91858
step << Undead Paladin
    .goto Silverpine Forest,45.81,41.88
    >>Talk to |cRXP_FRIENDLY_Deathguard Baldren|r at the Sepulcher
    .turnin -91859 >>Turn in A Curious Pair << Undead Paladin
    .target Deathguard Baldren
step << Undead Paladin
    .goto Silverpine Forest,45.81,41.88
    >>Talk to |cRXP_FRIENDLY_Deathguard Baldren|r at the Sepulcher
    .accept 91860 >>Accept A Grim Fate (level 18) << Undead Paladin
    .target Deathguard Baldren
    .isQuestTurnedIn 91859
step << Undead Paladin
    .goto Silverpine Forest,65.02,34.10
    >>Go to |cRXP_PICK_Charred Remains|r and do what the quest asks (A Grim Fate)
    .complete -91860,1
    .isOnQuest 91860
step << Undead Paladin
    .goto Silverpine Forest,65.02,34.10
    >>Click |cRXP_PICK_Charred Remains|r
    .turnin -91860 >>Turn in A Grim Fate << Undead Paladin
step << Undead Paladin
    .goto Silverpine Forest,65.02,34.10
    >>Click |cRXP_PICK_Charred Remains|r
    .accept 91861 >>Accept Into Fenris Keep (level 18) << Undead Paladin
    .isQuestTurnedIn 91860
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .turnin -91861 >>Turn in Into Fenris Keep << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .accept 91862 >>Accept Lumina Windsinger (level 18) << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 91861
step << Undead Paladin
    .goto Silverpine Forest,65.71,24.03
    >>Kill |cRXP_ENEMY_Raging Rot Hide|r, |cRXP_ENEMY_Rot Hide Savage|r or |cRXP_ENEMY_Rot Hide Bruiser|r. Loot |cRXP_LOOT_Fenris Isle Key|r (Lumina Windsinger)
    .complete -91862,1
    .mob Raging Rot Hide
    .mob Rot Hide Savage
    .mob Rot Hide Bruiser
    .isOnQuest 91862
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .turnin -91862 >>Turn in Lumina Windsinger << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .accept 96204 >>Accept The Windshaper's Wrath (level 18) << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 91862
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r again (The Windshaper's Wrath)
    +The Windshaper's Wrath: part 1 done
    .target Lumina Windsinger
    .isOnQuest 96204
step << Undead Paladin
    .goto Silverpine Forest,65.70,29.70
    >>Escort Lumina Windsinger to safety (The Windshaper's Wrath)
    .complete -96204,1
    .complete -96204,2
    .isOnQuest 96204
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .turnin -96204 >>Turn in The Windshaper's Wrath << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .accept 95034 >>Accept The Debt (level 18) << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 96204
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r again (The Debt)
    .complete -95034,1
    .target Lumina Windsinger
    .isOnQuest 95034
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .turnin -95034 >>Turn in The Debt << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    #label travel2
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .accept 95036 >>Accept A Moon-Kissed Blade (level 20) << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 95034
step
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    .goto The Barrens,49.31,57.21
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Camp Taurajo, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Doan Karhan|r
    .accept 1740 >>Accept The Orb of Soran'ruk (level 20) << Warlock
    .target Doan Karhan
step
    .goto Ashenvale,11.56,34.29
    >>Next stop: |cRXP_PICK_Ashenvale|r
    >>Nearest flight point: |cRXP_PICK_Zoram'gar Outpost, Ashenvale|r
    >>Talk to |cRXP_FRIENDLY_Je'neu Sancrea|r at Zoram'gar Outpost
    .accept 6563 >>Accept The Essence of Aku'Mai
    .accept 6921 >>Accept Amongst the Ruins (level 21)
    .target Je'neu Sancrea
step << Undead Paladin
    .goto Ashenvale,11.84,34.47
    >>Talk to |cRXP_FRIENDLY_Ulric Frostveil|r at Zoram'gar Outpost
    .accept 95042 >>Accept Seeking the Kor Gem (level 20) << Undead Paladin
    .target Ulric Frostveil
    .isOnQuest 95036
step
    .goto Ashenvale,13.55,12.06
    >>Kill |cRXP_ENEMY_Blackfathom Tide Priestess|r (elite, bring help) until you get |cRXP_LOOT_Damp Note|r, then use it to start the quest
    .mob Blackfathom Tide Priestess
    .collect 16790,1,6564
    .use 16790
    .accept 6564 >>Accept Allegiance to the Old Gods
step << Undead Paladin
    .goto Ashenvale,13.55,12.06
    >>Kill |cRXP_ENEMY_Blackfathom Tide Priestess|r (elite, bring help). Loot |cRXP_LOOT_Corrupted Kor Gem|r (Seeking the Kor Gem)
    *Seeking the Kor Gem: outside the instance, before you go in. There is more of it inside
    .complete -95042,1
    .mob Blackfathom Tide Priestess
    .isOnQuest 95042
step
    .goto Ashenvale,13.45,12.56
    >>Open |cRXP_PICK_Sapphire of Aku'Mai|r. Loot 20 |cRXP_LOOT_Sapphire of Aku'Mai|r (The Essence of Aku'Mai)
    *The Essence of Aku'Mai: outside the instance, before you go in
    .complete -6563,1
    .isOnQuest 6563
step << Undead Paladin
    .goto Ashenvale,11.84,34.47
    >>Talk to |cRXP_FRIENDLY_Ulric Frostveil|r at Zoram'gar Outpost
    .turnin -95042 >>Turn in Seeking the Kor Gem << Undead Paladin
    .target Ulric Frostveil
step
    .goto Ashenvale,11.56,34.29
    >>Talk to |cRXP_FRIENDLY_Je'neu Sancrea|r at Zoram'gar Outpost
    .turnin -6563 >>Turn in The Essence of Aku'Mai
    .turnin -6564 >>Turn in Allegiance to the Old Gods
    .target Je'neu Sancrea
step
    .goto Ashenvale,11.56,34.29
    >>Talk to |cRXP_FRIENDLY_Je'neu Sancrea|r at Zoram'gar Outpost
    .accept 6565 >>Accept Allegiance to the Old Gods
    .target Je'neu Sancrea
    .isQuestTurnedIn 6564
step
    >>|cRXP_WARN_You now have every quest for Blackfathom Deeps that starts outside. If one isn't ticked, go back and get it|r
    .accept 6565,1 >>Allegiance to the Old Gods
    .accept 1740,1 >>The Orb of Soran'ruk << Warlock
    .accept 95036,1 >>A Moon-Kissed Blade << Undead Paladin
    .accept 6921,1 >>Amongst the Ruins
    *Next, outside the instance: A Moon-Kissed Blade << Undead Paladin
    +I have all the quests for Blackfathom Deeps
step << Undead Paladin
    .goto Ashenvale,14.50,14.20
    >>You got |cRXP_LOOT_Purified Kor Gem|r for turning in Seeking the Kor Gem (A Moon-Kissed Blade)
    >>Get |cRXP_LOOT_Trevan's Weapon Notes|r. Check the quest log for where (A Moon-Kissed Blade)
    *The arrow points to your next stop
    .complete -95036,4
    .complete -95036,1
    .isOnQuest 95036
step
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Before you enter Blackfathom Deeps: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 6565,1 >>Allegiance to the Old Gods
    .accept 1740,1 >>The Orb of Soran'ruk << Warlock
    .accept 6921,1 >>Amongst the Ruins
    *You get these inside: Blackfathom Villainy, Baron Aquanis
    +Ready to enter Blackfathom Deeps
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
    >>Talk to |cRXP_FRIENDLY_Argent Guard Thaelrid|r
    .accept 6561 >>Accept Blackfathom Villainy (level 18)
    .target Argent Guard Thaelrid
step
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Still inside Blackfathom Deeps|r
    >>Kill |cRXP_ENEMY_Lorgus Jett|r (Allegiance to the Old Gods)
    .complete -6565,1
    .mob Lorgus Jett
    .isOnQuest 6565
step
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Still inside Blackfathom Deeps|r
    >>Open |cRXP_PICK_Fathom Stone|r. Loot |cRXP_LOOT_Fathom Core|r (Amongst the Ruins)
    .complete -6921,1
    .isOnQuest 6921
step
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Still inside Blackfathom Deeps|r
    >>Click the |cRXP_PICK_Fathom Stone|r under water: he shows up when you do
    >>Kill |cRXP_ENEMY_Baron Aquanis|r until you get |cRXP_LOOT_Strange Water Globe|r, then use it to start the quest
    .mob Baron Aquanis
    .collect 16782,1,6922
    .use 16782
    .accept 6922 >>Accept Baron Aquanis (level 21)
step
    #label inside1
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Still inside Blackfathom Deeps|r
    >>Kill |cRXP_ENEMY_Twilight Lord Kelris|r. Loot |cRXP_LOOT_Head of Kelris|r (Blackfathom Villainy)
    .complete -6561,1
    .mob Twilight Lord Kelris
    .isOnQuest 6561
step << Warlock
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_Before you leave Blackfathom Deeps: get what is still missing|r
    >>Kill |cRXP_ENEMY_Twilight Acolyte|r. Loot 3 |cRXP_LOOT_Soran'ruk Fragment|r (The Orb of Soran'ruk)
    .complete -1740,1
    .mob Twilight Acolyte
    .isOnQuest 1740
step
    .goto Ashenvale,11.56,34.29
    >>Talk to |cRXP_FRIENDLY_Je'neu Sancrea|r at Zoram'gar Outpost
    .turnin -6565 >>Turn in Allegiance to the Old Gods
    .turnin -6921 >>Turn in Amongst the Ruins
    .turnin -6922 >>Turn in Baron Aquanis
    .target Je'neu Sancrea
step
    #label travel3
    .goto Thunder Bluff,71.06,34.19
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Bashana Runetotem|r
    .turnin -6561 >>Turn in Blackfathom Villainy
    .target Bashana Runetotem
step << Undead Paladin
    #completewith travel4
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Undead Paladin
    .goto Westfall,42.50,71.70
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Grom'gol, Stranglethorn Vale|r
    >>|cRXP_WARN_Before you enter The Deadmines: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 95036,1 >>A Moon-Kissed Blade << Undead Paladin
    +Ready to enter The Deadmines
step << Undead Paladin
    #label travel4
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_Enter The Deadmines with a group|r
    >>Kill |cRXP_ENEMY_Goblin Woodcarver|r. Loot |cRXP_LOOT_Whitestone Oak Lumber|r (A Moon-Kissed Blade)
    .complete -95036,2
    .mob Goblin Woodcarver
    .isOnQuest 95036
step << Undead Paladin/Warlock
    #completewith travel5
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Undead Paladin/Warlock
    #label travel5
    .goto Silverpine Forest,44.80,67.80
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>|cRXP_WARN_Before you enter Shadowfang Keep: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 1740,1 >>The Orb of Soran'ruk << Warlock
    .accept 95036,1 >>A Moon-Kissed Blade << Undead Paladin
    +Ready to enter Shadowfang Keep
step << Undead Paladin
    #completewith inside2
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Undead Paladin
    #completewith inside2
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_On the way in Shadowfang Keep|r
    >>After |cRXP_ENEMY_Rethilgore|r, free the prisoner in the cell beside him: he opens the door to the courtyard
    +Done
step << Undead Paladin
    #label inside2
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Enter Shadowfang Keep with a group|r
    >>Open |cRXP_PICK_Enchanted Silver Ingot|r. Loot |cRXP_LOOT_Enchanted Silver Ingot|r (A Moon-Kissed Blade)
    .complete -95036,3
    .isOnQuest 95036
step << Warlock
    #completewith travel7
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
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
step << Undead Paladin
    #completewith travel8
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .turnin -95036 >>Turn in A Moon-Kissed Blade << Undead Paladin
    .target Trevan Rol
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .accept 95111 >>Accept An Underrated Talent (level 20) << Undead Paladin
    .target Trevan Rol
    .isQuestTurnedIn 95036
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .turnin -95111 >>Turn in An Underrated Talent << Undead Paladin
    .target Ott
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .accept 95125 >>Accept Ott's Masterwork (level 20) << Undead Paladin
    .target Ott
    .isQuestTurnedIn 95111
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r again (Ott's Masterwork)
    .complete -95125,1
    .target Ott
    .isOnQuest 95125
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .turnin -95125 >>Turn in Ott's Masterwork << Undead Paladin
    .target Ott
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .accept 95126 >>Accept The Moonsilver Blade (level 20) << Undead Paladin
    .target Ott
    .isQuestTurnedIn 95125
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .turnin -95126 >>Turn in The Moonsilver Blade << Undead Paladin
    .target Trevan Rol
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .accept 95140 >>Accept Old Fire-Eye (level 20) << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 95126
step << Undead Paladin
    .goto Silverpine Forest,49.22,86.54
    >>Kill |cRXP_ENEMY_Old Fire-Eye|r (elite, bring help) (Old Fire-Eye)
    .complete -95140,1
    .complete -95140,2
    .mob Old Fire-Eye
    .isOnQuest 95140
step << Undead Paladin
    #label travel8
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .turnin -95140 >>Turn in Old Fire-Eye << Undead Paladin
    .target Lumina Windsinger
step << Warlock
    #completewith travel9
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    #label travel9
    .goto The Barrens,49.31,57.21
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Camp Taurajo, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Doan Karhan|r
    .turnin -1740 >>Turn in The Orb of Soran'ruk << Warlock
    .target Doan Karhan
]])

-- Source: guides/horde/dungeons/20_Razorfen_Kraul_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 11-20
<< Horde
#name 20 Razorfen Kraul quests (H)
#displayname Razorfen Kraul (from level 20)

step
    #completewith travel1
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,48.82,69.28
    >>Start in: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>|cRXP_WARN_The quests for Razorfen Kraul, and those before them, open between level 20 and 30. This guide picks them all up before you go in, so at level 30 one trip does the most|r
    +Start collecting the quests
step
    #label travel1
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 1109 >>Accept Going, Going, Guano! (level 30)
    .target Master Apothecary Faranell
step
    #completewith travel2
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Shaman
    .goto Orgrimmar,37.96,37.73
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Searn Firewarder|r
    .accept 1531 >>Accept Call of Air (level 30) << Shaman
    .target Searn Firewarder
step
    .goto Thunder Bluff,35.97,59.92
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Auld Stonespire|r
    .accept 1102 >>Accept A Vengeful Fate (level 29)
    .target Auld Stonespire
step << Shaman
    .goto Thousand Needles,53.54,42.65
    >>Next stop: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Freewind Post, Thousand Needles|r
    >>Talk to |cRXP_FRIENDLY_Prate Cloudseer|r
    .turnin -1531 >>Turn in Call of Air << Shaman
    .target Prate Cloudseer
step << Shaman
    .goto Thousand Needles,53.54,42.65
    >>Next stop: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Freewind Post, Thousand Needles|r
    >>Talk to |cRXP_FRIENDLY_Prate Cloudseer|r
    .accept 79360 >>Accept Elemental Aid (level 30) << Shaman
    .target Prate Cloudseer
    .isQuestTurnedIn 1531,1532,96136
step << Warrior
    .goto The Barrens,44.67,59.42
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Camp Taurajo, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Ruga Ragetotem|r at Camp Taurajo
    .accept 1824 >>Accept Trial at the Field of Giants << Warrior
    .target Ruga Ragetotem
step << Warrior
    .goto The Barrens,43.74,71.06
    >>Kill |cRXP_ENEMY_Silithid Grub|r, |cRXP_ENEMY_Silithid Swarmer|r or |cRXP_ENEMY_Silithid Creeper|r. Loot 5 |cRXP_LOOT_Twitching Antenna|r (Trial at the Field of Giants)
    .complete -1824,1
    .mob Silithid Grub
    .mob Silithid Swarmer
    .mob Silithid Creeper
    .isOnQuest 1824
step << Warrior
    .goto The Barrens,44.67,59.42
    >>Talk to |cRXP_FRIENDLY_Ruga Ragetotem|r at Camp Taurajo
    .turnin -1824 >>Turn in Trial at the Field of Giants << Warrior
    .target Ruga Ragetotem
step << Warrior
    .goto The Barrens,57.23,30.34
    >>Talk to |cRXP_FRIENDLY_Thun'grim Firegaze|r
    .accept 1838 >>Accept Brutal Armor << Warrior
    .target Thun'grim Firegaze
    .isQuestTurnedIn 1824
step
    .goto The Barrens,62.37,37.62
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r in Ratchet
    .accept 1221 >>Accept Blueleaf Tubers
    .target Mebok Mizzyrix
step
    >>|cRXP_WARN_You now have every quest for Razorfen Kraul that starts outside. If one isn't ticked, go back and get it|r
    .accept 1221,1 >>Blueleaf Tubers
    .accept 1838,1 >>Brutal Armor << Warrior
    .accept 1102,1 >>A Vengeful Fate
    .accept 1109,1 >>Going, Going, Guano!
    .accept 79360,1 >>Elemental Aid << Shaman
    *Next, outside the instance: Blueleaf Tubers
    *Next, outside the instance: Brutal Armor << Warrior
    +I have all the quests for Razorfen Kraul
step << Warrior
    .goto The Barrens,62.33,37.62
    >>Bring 10 |cRXP_LOOT_Iron Bar|r: from the auction house, a vendor or a profession (Brutal Armor)
    *The arrow points to your next stop
    .complete -1838,3
    .isOnQuest 1838
step
    #label travel2
    .goto The Barrens,62.33,37.62
    >>Open |cRXP_PICK_Snufflenose Owner's Manual|r. Loot |cRXP_LOOT_Snufflenose Owner's Manual|r (Blueleaf Tubers)
    >>Open |cRXP_PICK_Crate with Holes|r. Loot |cRXP_LOOT_Crate With Holes|r (Blueleaf Tubers)
    .complete -1221,3
    .complete -1221,2
    .isOnQuest 1221
step << Warrior
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warrior
    #label travel3
    .goto Stonetalon Mountains,73.30,60.53
    >>Next stop: |cRXP_PICK_Stonetalon Mountains|r
    >>Nearest flight point: |cRXP_PICK_Sun Rock Retreat, Stonetalon Mountains|r
    >>Kill |cRXP_ENEMY_Windshear Digger|r, |cRXP_ENEMY_Windshear Overlord|r or |cRXP_ENEMY_Windshear Geomancer|r. Loot 15 |cRXP_LOOT_Smoky Iron Ingot|r (Brutal Armor)
    .complete -1838,1
    .mob Windshear Digger
    .mob Windshear Overlord
    .mob Windshear Geomancer
    .isOnQuest 1838
step << Warrior
    #completewith travel4
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warrior
    #label travel4
    .goto Hillsbrad Foothills,29.67,54.99
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Kill |cRXP_ENEMY_Hillsbrad Miner|r. Loot 10 |cRXP_LOOT_Powdered Azurite|r (Brutal Armor)
    .complete -1838,2
    .mob Hillsbrad Miner
    .isOnQuest 1838
step
    #completewith travel5
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto The Barrens,42.90,90.20
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Freewind Post, Thousand Needles|r
    >>|cRXP_WARN_Before you enter Razorfen Kraul: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 1221,1 >>Blueleaf Tubers
    .accept 1838,1 >>Brutal Armor << Warrior
    .accept 1102,1 >>A Vengeful Fate
    .accept 1109,1 >>Going, Going, Guano!
    .accept 79360,1 >>Elemental Aid << Shaman
    *You get these inside: Willix the Importer, An Unholy Alliance
    +Ready to enter Razorfen Kraul
step
    #completewith inside1
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Along the way in Razorfen Kraul|r
    >>Kill |cRXP_ENEMY_Kraul Bat|r, |cRXP_ENEMY_Greater Kraul Bat|r or |cRXP_ENEMY_Blind Hunter|r. Loot |cRXP_LOOT_Kraul Guano|r (Going, Going, Guano!)
    >>Open |cRXP_PICK_Blueleaf Tuber|r. Loot 6 |cRXP_LOOT_Blueleaf Tuber|r. You need |cRXP_LOOT_Snufflenose Command Stick|r for this, which the quest gives you (Blueleaf Tubers)
    .complete -1109,1
    .complete -1221,1
    .use 6684
    .mob Kraul Bat
    .mob Greater Kraul Bat
    .mob Blind Hunter
    .isOnQuest 1109,1221
step << Warrior
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Enter Razorfen Kraul with a group|r
    >>Kill |cRXP_ENEMY_Roogug|r. Loot |cRXP_LOOT_Vial of Phlogiston|r (Brutal Armor)
    .complete -1838,4
    .mob Roogug
    .isOnQuest 1838
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Enter Razorfen Kraul with a group|r
    >>Kill |cRXP_ENEMY_Charlga Razorflank|r (elite, bring help) until you get |cRXP_LOOT_Small Scroll|r, then use it to start the quest
    .mob Charlga Razorflank
    .collect 17008,1,6522
    .use 17008
    .accept 6522 >>Accept An Unholy Alliance (level 28)
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Still inside Razorfen Kraul|r
    >>Kill |cRXP_ENEMY_Charlga Razorflank|r. Loot |cRXP_LOOT_Razorflank's Heart|r (A Vengeful Fate)
    .complete -1102,1
    .mob Charlga Razorflank
    .isOnQuest 1102
step << Shaman
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Still inside Razorfen Kraul|r
    >>Kill |cRXP_ENEMY_Charlga Razorflank|r. Loot |cRXP_LOOT_Tattered Note|r (Elemental Aid)
    .complete -79360,1
    .mob Charlga Razorflank
    .isOnQuest 79360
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
    >>Kill |cRXP_ENEMY_Kraul Bat|r, |cRXP_ENEMY_Greater Kraul Bat|r or |cRXP_ENEMY_Blind Hunter|r. Loot |cRXP_LOOT_Kraul Guano|r (Going, Going, Guano!)
    >>Open |cRXP_PICK_Blueleaf Tuber|r. Loot 6 |cRXP_LOOT_Blueleaf Tuber|r. You need |cRXP_LOOT_Snufflenose Command Stick|r for this, which the quest gives you (Blueleaf Tubers)
    .complete -1109,1
    .complete -1221,1
    .use 6684
    .mob Kraul Bat
    .mob Greater Kraul Bat
    .mob Blind Hunter
    .isOnQuest 1109,1221
step << Shaman
    .goto Thousand Needles,46.14,51.71
    >>Next stop: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Freewind Post, Thousand Needles|r
    >>Talk to |cRXP_FRIENDLY_Rau Cliffrunner|r at Freewind Post, in the inn
    .turnin -79360 >>Turn in Elemental Aid << Shaman
    .target Rau Cliffrunner
step << Shaman
    .goto Thousand Needles,46.14,51.71
    >>Talk to |cRXP_FRIENDLY_Rau Cliffrunner|r at Freewind Post, in the inn
    .accept 79364 >>Accept Eyes on the Sky (level 30) << Shaman
    .target Rau Cliffrunner
    .isQuestTurnedIn 79360
step << Shaman
    .goto Thousand Needles,53.54,42.65
    >>Talk to |cRXP_FRIENDLY_Prate Cloudseer|r
    .turnin -79364 >>Turn in Eyes on the Sky << Shaman
    .target Prate Cloudseer
step << Shaman
    .goto Thousand Needles,53.54,42.65
    >>Talk to |cRXP_FRIENDLY_Prate Cloudseer|r
    .accept 79361 >>Accept Storm, Earth, and Fire (level 30) << Shaman
    .target Prate Cloudseer
    .isQuestTurnedIn 79364
step << Shaman
    .goto Desolace,32.17,55.50
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Shadowprey Village, Desolace|r
    >>Kill |cRXP_ENEMY_Maraudine Mauler|r, |cRXP_ENEMY_Maraudine Windchaser|r or |cRXP_ENEMY_Maraudine Wrangler|r. Loot 5 |cRXP_LOOT_Twisted Air Totem|r (Storm, Earth, and Fire)
    .complete -79361,4
    .mob Maraudine Mauler
    .mob Maraudine Windchaser
    .mob Maraudine Wrangler
    .isOnQuest 79361
step
    .goto Thunder Bluff,35.97,59.92
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Auld Stonespire|r
    .turnin -1102 >>Turn in A Vengeful Fate
    .target Auld Stonespire
step << Warrior
    .goto The Barrens,57.23,30.34
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_The Crossroads, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Thun'grim Firegaze|r
    .turnin -1838 >>Turn in Brutal Armor << Warrior
    .target Thun'grim Firegaze
step << Warrior
    .goto The Barrens,57.23,30.34
    >>Talk to |cRXP_FRIENDLY_Thun'grim Firegaze|r
    .accept 1848 >>Accept Brutal Hauberk << Warrior
    .target Thun'grim Firegaze
    .isQuestTurnedIn 1838
step << Warrior
    .goto The Barrens,57.23,30.34
    >>Talk to |cRXP_FRIENDLY_Thun'grim Firegaze|r
    .turnin -1848 >>Turn in Brutal Hauberk << Warrior
    .target Thun'grim Firegaze
step
    #label travel5
    .goto The Barrens,62.37,37.62
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r in Ratchet
    .turnin -1221 >>Turn in Blueleaf Tubers
    .target Mebok Mizzyrix
step << Shaman
    #completewith travel6
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Shaman
    #label travel6
    .goto Dustwallow Marsh,57.80,11.60
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
    >>Kill |cRXP_ENEMY_Mirefin Warrior|r, |cRXP_ENEMY_Mirefin Murloc|r or |cRXP_ENEMY_Mirefin Muckdweller|r. Loot 5 |cRXP_LOOT_Twisted Water Totem|r (Storm, Earth, and Fire)
    .complete -79361,1
    .mob Mirefin Warrior
    .mob Mirefin Murloc
    .mob Mirefin Muckdweller
    .isOnQuest 79361
step
    #completewith travel7
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,48.82,69.28
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -1109 >>Turn in Going, Going, Guano!
    .target Master Apothecary Faranell
step
    #label travel7
    .goto Undercity,56.25,92.20
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Varimathras|r in the Hall of the Dark Lady
    .turnin -6522 >>Turn in An Unholy Alliance
    .target Varimathras
step << Shaman
    #completewith travel8
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Shaman
    .goto Badlands,10.74,75.86
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Kill |cRXP_ENEMY_Dustbelcher Mauler|r, |cRXP_ENEMY_Dustbelcher Wyrmhunter|r or |cRXP_ENEMY_Dustbelcher Shaman|r. Loot 5 |cRXP_LOOT_Twisted Fire Totem|r (Storm, Earth, and Fire)
    .complete -79361,3
    .mob Dustbelcher Mauler
    .mob Dustbelcher Wyrmhunter
    .mob Dustbelcher Shaman
    .isOnQuest 79361
step << Shaman
    #label travel8
    .goto Swamp of Sorrows,60.93,24.28
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Stonard, Swamp of Sorrows|r
    >>Kill |cRXP_ENEMY_Lost One Hunter|r, |cRXP_ENEMY_Lost One Muckdweller|r or |cRXP_ENEMY_Lost One Cook|r. Loot 5 |cRXP_LOOT_Twisted Earth Totem|r (Storm, Earth, and Fire)
    .complete -79361,2
    .mob Lost One Hunter
    .mob Lost One Muckdweller
    .mob Lost One Cook
    .isOnQuest 79361
step << Shaman
    #completewith travel9
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Shaman
    .goto Thousand Needles,53.54,42.65
    >>Next stop: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Freewind Post, Thousand Needles|r
    >>Talk to |cRXP_FRIENDLY_Prate Cloudseer|r
    .turnin -79361 >>Turn in Storm, Earth, and Fire << Shaman
    .target Prate Cloudseer
step << Shaman
    .goto Thousand Needles,53.54,42.65
    >>Talk to |cRXP_FRIENDLY_Prate Cloudseer|r
    .accept 79366 >>Accept Heed My Call (level 30) << Shaman
    .target Prate Cloudseer
    .isQuestTurnedIn 79361
step << Shaman
    .goto Thousand Needles,36.71,39.17
    >>Kill |cRXP_ENEMY_Ravaging Tempest|r (elite, bring help). Loot |cRXP_LOOT_Eye of the Tempest|r (Heed My Call)
    .complete -79366,1
    .mob Ravaging Tempest
    .isOnQuest 79366
step << Shaman
    .goto Thousand Needles,46.14,51.71
    >>Talk to |cRXP_FRIENDLY_Rau Cliffrunner|r at Freewind Post, in the inn
    .turnin -79366 >>Turn in Heed My Call << Shaman
    .target Rau Cliffrunner
step << Shaman
    #label travel9
    .goto Thousand Needles,46.14,51.71
    >>Talk to |cRXP_FRIENDLY_Rau Cliffrunner|r at Freewind Post, in the inn
    .accept 79442 >>Accept The Tempest's Weapons (level 30) << Shaman
    .target Rau Cliffrunner
    .isQuestTurnedIn 79366
step << Shaman
    #completewith travel10
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Shaman
    #label travel10
    .goto Alterac Mountains,80.50,66.92
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Bath'rah the Windwatcher|r
    .turnin -79442 >>Turn in The Tempest's Weapons << Shaman
    .target Bath'rah the Windwatcher
]])

-- Source: guides/horde/dungeons/20_The_Deadmines_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 11-20
<< Horde Undead Paladin
#name 20 The Deadmines quests (H)
#displayname The Deadmines (from level 20)

step << Undead Paladin
    #completewith travel1
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Undead Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Start in: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 91858 >>Accept Diplomatic Incident << Undead Paladin
    .target Danitha Morr
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .turnin -91858 >>Turn in Diplomatic Incident << Undead Paladin
    .target Trevan Rol
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .accept 91859 >>Accept A Curious Pair << Undead Paladin
    .target Trevan Rol
    .isQuestTurnedIn 91858
step << Undead Paladin
    .goto Silverpine Forest,45.81,41.88
    >>Talk to |cRXP_FRIENDLY_Deathguard Baldren|r at the Sepulcher
    .turnin -91859 >>Turn in A Curious Pair << Undead Paladin
    .target Deathguard Baldren
step << Undead Paladin
    .goto Silverpine Forest,45.81,41.88
    >>Talk to |cRXP_FRIENDLY_Deathguard Baldren|r at the Sepulcher
    .accept 91860 >>Accept A Grim Fate << Undead Paladin
    .target Deathguard Baldren
    .isQuestTurnedIn 91859
step << Undead Paladin
    .goto Silverpine Forest,65.02,34.10
    >>Go to |cRXP_PICK_Charred Remains|r and do what the quest asks (A Grim Fate)
    .complete -91860,1
    .isOnQuest 91860
step << Undead Paladin
    .goto Silverpine Forest,65.02,34.10
    >>Click |cRXP_PICK_Charred Remains|r
    .turnin -91860 >>Turn in A Grim Fate << Undead Paladin
step << Undead Paladin
    .goto Silverpine Forest,65.02,34.10
    >>Click |cRXP_PICK_Charred Remains|r
    .accept 91861 >>Accept Into Fenris Keep << Undead Paladin
    .isQuestTurnedIn 91860
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .turnin -91861 >>Turn in Into Fenris Keep << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .accept 91862 >>Accept Lumina Windsinger << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 91861
step << Undead Paladin
    .goto Silverpine Forest,65.71,24.03
    >>Kill |cRXP_ENEMY_Raging Rot Hide|r, |cRXP_ENEMY_Rot Hide Savage|r or |cRXP_ENEMY_Rot Hide Bruiser|r. Loot |cRXP_LOOT_Fenris Isle Key|r (Lumina Windsinger)
    .complete -91862,1
    .mob Raging Rot Hide
    .mob Rot Hide Savage
    .mob Rot Hide Bruiser
    .isOnQuest 91862
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .turnin -91862 >>Turn in Lumina Windsinger << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .accept 96204 >>Accept The Windshaper's Wrath << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 91862
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r again (The Windshaper's Wrath)
    +The Windshaper's Wrath: part 1 done
    .target Lumina Windsinger
    .isOnQuest 96204
step << Undead Paladin
    .goto Silverpine Forest,65.70,29.70
    >>Escort Lumina Windsinger to safety (The Windshaper's Wrath)
    .complete -96204,1
    .complete -96204,2
    .isOnQuest 96204
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .turnin -96204 >>Turn in The Windshaper's Wrath << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .accept 95034 >>Accept The Debt << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 96204
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r again (The Debt)
    .complete -95034,1
    .target Lumina Windsinger
    .isOnQuest 95034
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .turnin -95034 >>Turn in The Debt << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .accept 95036 >>Accept A Moon-Kissed Blade << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 95034
step << Undead Paladin
    >>|cRXP_WARN_You now have every quest for The Deadmines that starts outside. If one isn't ticked, go back and get it|r
    .accept 95036,1 >>A Moon-Kissed Blade << Undead Paladin
    *Next, outside the instance: A Moon-Kissed Blade << Undead Paladin
    +I have all the quests for The Deadmines
step << Undead Paladin
    .goto Westfall,42.50,71.70
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Grom'gol, Stranglethorn Vale|r
    >>Get |cRXP_LOOT_Trevan's Weapon Notes|r. Check the quest log for where (A Moon-Kissed Blade)
    *The arrow points to your next stop
    .complete -95036,1
    .isOnQuest 95036
step << Undead Paladin
    .goto Westfall,42.50,71.70
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Grom'gol, Stranglethorn Vale|r
    >>|cRXP_WARN_Before you enter The Deadmines: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 95036,1 >>A Moon-Kissed Blade << Undead Paladin
    +Ready to enter The Deadmines
step << Undead Paladin
    #label travel1
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_Enter The Deadmines with a group|r
    >>Kill |cRXP_ENEMY_Goblin Woodcarver|r. Loot |cRXP_LOOT_Whitestone Oak Lumber|r (A Moon-Kissed Blade)
    .complete -95036,2
    .mob Goblin Woodcarver
    .isOnQuest 95036
step << Undead Paladin
    #completewith travel2
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Undead Paladin
    .goto Ashenvale,11.84,34.47
    >>Next stop: |cRXP_PICK_Ashenvale|r
    >>Nearest flight point: |cRXP_PICK_Zoram'gar Outpost, Ashenvale|r
    >>Talk to |cRXP_FRIENDLY_Ulric Frostveil|r at Zoram'gar Outpost
    .accept 95042 >>Accept Seeking the Kor Gem << Undead Paladin
    .target Ulric Frostveil
    .isOnQuest 95036
step << Undead Paladin
    .goto Ashenvale,13.55,12.06
    >>Kill |cRXP_ENEMY_Blackfathom Tide Priestess|r (elite, bring help). Loot |cRXP_LOOT_Corrupted Kor Gem|r (Seeking the Kor Gem)
    .complete -95042,1
    .mob Blackfathom Tide Priestess
    .isOnQuest 95042
step << Undead Paladin
    #label travel2
    .goto Ashenvale,11.84,34.47
    >>Talk to |cRXP_FRIENDLY_Ulric Frostveil|r at Zoram'gar Outpost
    .turnin -95042 >>Turn in Seeking the Kor Gem << Undead Paladin
    .target Ulric Frostveil
step << Undead Paladin
    #completewith travel3
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Undead Paladin
    .goto Silverpine Forest,44.80,67.80
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>You got |cRXP_LOOT_Purified Kor Gem|r for turning in Seeking the Kor Gem (A Moon-Kissed Blade)
    *The arrow points to your next stop
    .complete -95036,4
    .isOnQuest 95036
step << Undead Paladin
    .goto Silverpine Forest,44.80,67.80
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>|cRXP_WARN_Before you enter Shadowfang Keep: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 95036,1 >>A Moon-Kissed Blade << Undead Paladin
    +Ready to enter Shadowfang Keep
step << Undead Paladin
    #completewith inside1
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_On the way in Shadowfang Keep|r
    >>After |cRXP_ENEMY_Rethilgore|r, free the prisoner in the cell beside him: he opens the door to the courtyard
    +Done
step << Undead Paladin
    #label inside1
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Enter Shadowfang Keep with a group|r
    >>Open |cRXP_PICK_Enchanted Silver Ingot|r. Loot |cRXP_LOOT_Enchanted Silver Ingot|r (A Moon-Kissed Blade)
    .complete -95036,3
    .isOnQuest 95036
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .turnin -95036 >>Turn in A Moon-Kissed Blade << Undead Paladin
    .target Trevan Rol
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .accept 95111 >>Accept An Underrated Talent << Undead Paladin
    .target Trevan Rol
    .isQuestTurnedIn 95036
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .turnin -95111 >>Turn in An Underrated Talent << Undead Paladin
    .target Ott
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .accept 95125 >>Accept Ott's Masterwork << Undead Paladin
    .target Ott
    .isQuestTurnedIn 95111
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r again (Ott's Masterwork)
    .complete -95125,1
    .target Ott
    .isOnQuest 95125
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .turnin -95125 >>Turn in Ott's Masterwork << Undead Paladin
    .target Ott
step << Undead Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .accept 95126 >>Accept The Moonsilver Blade << Undead Paladin
    .target Ott
    .isQuestTurnedIn 95125
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r at the Sepulcher, in the inn
    .turnin -95126 >>Turn in The Moonsilver Blade << Undead Paladin
    .target Trevan Rol
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .accept 95140 >>Accept Old Fire-Eye << Undead Paladin
    .target Lumina Windsinger
    .isQuestTurnedIn 95126
step << Undead Paladin
    .goto Silverpine Forest,49.22,86.54
    >>Kill |cRXP_ENEMY_Old Fire-Eye|r (elite, bring help) (Old Fire-Eye)
    .complete -95140,1
    .complete -95140,2
    .mob Old Fire-Eye
    .isOnQuest 95140
step << Undead Paladin
    #label travel3
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r at the Sepulcher, in or next to the inn
    .turnin -95140 >>Turn in Old Fire-Eye << Undead Paladin
    .target Lumina Windsinger
]])

-- Source: guides/horde/dungeons/24_Excavation_Site_Wetlands_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 21-30
<< Horde
#name 24 Excavation Site: Wetlands quests (H)
#displayname Excavation Site: Wetlands (from level 24)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    #label travel1
    .goto Orgrimmar,57.20,53.32
    >>Start in: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Borstan|r
    .accept 95697 >>Accept Changing Tastes
    .target Borstan
step
    #completewith travel2
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Arathi Highlands,74.54,35.64
    >>Next stop: |cRXP_PICK_Arathi Highlands|r
    >>Nearest flight point: |cRXP_PICK_Hammerfall, Arathi Highlands|r
    >>Talk to |cRXP_FRIENDLY_Zaruk|r in Hammerfall
    .accept 95663 >>Accept Dragonmaw Rumors
    .target Zaruk
step
    .goto Wetlands,51.48,59.30
    >>Next stop: |cRXP_PICK_Wetlands|r
    >>Nearest flight point: |cRXP_PICK_Hammerfall, Arathi Highlands|r
    >>Talk to |cRXP_FRIENDLY_Deathstalker Agent|r
    .turnin -95663 >>Turn in Dragonmaw Rumors
    .target Deathstalker Agent
step
    .goto Wetlands,51.48,59.30
    >>Talk to |cRXP_FRIENDLY_Deathstalker Agent|r
    .accept 95682 >>Accept Open the Maw
    .target Deathstalker Agent
    .isQuestTurnedIn 95663
step
    .goto Wetlands,47.79,56.16
    >>Nearest flight point: |cRXP_PICK_Hammerfall, Arathi Highlands|r
    >>|cRXP_WARN_Before you enter Excavation Site: Wetlands: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 95682,1 >>Open the Maw
    .accept 95697,1 >>Changing Tastes
    *You get these inside: Elder Knowledge
    +Ready to enter Excavation Site: Wetlands
step
    #completewith inside1
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_Along the way in Excavation Site: Wetlands|r
    >>Kill |cRXP_ENEMY_Dragonmaw Saboteur|r (Open the Maw)
    >>Kill |cRXP_ENEMY_Dragonmaw Warder|r (Open the Maw)
    >>Kill |cRXP_ENEMY_Dragonmaw Thaumaturgist|r. Loot |cRXP_LOOT_Dragonmaw Dispatch|r (Open the Maw)
    >>Kill |cRXP_ENEMY_Shadetooth|r, |cRXP_ENEMY_Thicket Lurker|r or |cRXP_ENEMY_Thicket Hunter|r. Loot |cRXP_LOOT_Thicket Raptor Meat|r (Changing Tastes)
    .complete -95682,1
    .complete -95682,2
    .complete -95682,3
    .complete -95697,1
    .mob Dragonmaw Saboteur
    .mob Dragonmaw Warder
    .mob Dragonmaw Thaumaturgist
    .mob Shadetooth
    .mob Thicket Lurker
    .mob Thicket Hunter
    .isOnQuest 95682,95697
step
    #label inside1
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_Enter Excavation Site: Wetlands with a group|r
    >>Kill |cRXP_ENEMY_Relic Guardian|r (elite, bring help) until you get |cRXP_LOOT_Titan Relic|r, then use it to start the quest
    .mob Relic Guardian
    .collect 270866,1,95664
    .use 270866
    .accept 95664 >>Accept Elder Knowledge
step
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_Before you leave Excavation Site: Wetlands: get what is still missing|r
    >>Kill |cRXP_ENEMY_Dragonmaw Saboteur|r (Open the Maw)
    >>Kill |cRXP_ENEMY_Dragonmaw Warder|r (Open the Maw)
    >>Kill |cRXP_ENEMY_Dragonmaw Thaumaturgist|r. Loot |cRXP_LOOT_Dragonmaw Dispatch|r (Open the Maw)
    >>Kill |cRXP_ENEMY_Shadetooth|r, |cRXP_ENEMY_Thicket Lurker|r or |cRXP_ENEMY_Thicket Hunter|r. Loot |cRXP_LOOT_Thicket Raptor Meat|r (Changing Tastes)
    .complete -95682,1
    .complete -95682,2
    .complete -95682,3
    .complete -95697,1
    .mob Dragonmaw Saboteur
    .mob Dragonmaw Warder
    .mob Dragonmaw Thaumaturgist
    .mob Shadetooth
    .mob Thicket Lurker
    .mob Thicket Hunter
    .isOnQuest 95682,95697
step
    .goto Wetlands,51.48,59.30
    >>You already carry |cRXP_LOOT_Titan Relic|r (Elder Knowledge)
    *The arrow points to your next stop
    .complete -95664,1
    .isOnQuest 95664
step
    #label travel2
    .goto Wetlands,51.48,59.30
    >>Talk to |cRXP_FRIENDLY_Deathstalker Agent|r
    .turnin -95682 >>Turn in Open the Maw
    .target Deathstalker Agent
step
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Orgrimmar,57.20,53.32
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Borstan|r
    .turnin -95697 >>Turn in Changing Tastes
    .target Borstan
step
    .goto Thunder Bluff,71.06,34.19
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Bashana Runetotem|r
    .turnin -95664 >>Turn in Elder Knowledge
    .target Bashana Runetotem
step
    .goto Thunder Bluff,71.06,34.19
    >>Talk to |cRXP_FRIENDLY_Bashana Runetotem|r
    .accept 98823 >>Accept Earthen Echo
    .target Bashana Runetotem
    .isQuestTurnedIn 95664
step
    #label travel3
    .goto Mulgore,33.40,22.58
    >>Next stop: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Muln Earthfury|r on Skywatcher Plateau
    .turnin -98823 >>Turn in Earthen Echo
    .target Muln Earthfury
]])

-- Source: guides/horde/dungeons/24_Gnomeregan_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 21-30
<< Horde
#name 24 Gnomeregan quests (H)
#displayname Gnomeregan (from level 24)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Orgrimmar,75.49,25.36
    >>Start in: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>|cRXP_WARN_The quests for Gnomeregan, and those before them, open between level 24 and 28. This guide picks them all up before you go in, so at level 28 one trip does the most|r
    *Bring Silver Bar for Nogg's Ring Redo
    *Bring Moss Agate for Nogg's Ring Redo
    *Bring 30 silver for Nogg's Ring Redo
    *Bring 3 silver for The Sparklematic 5200!
    +Start collecting the quests
step
    .goto Orgrimmar,75.49,25.36
    >>Talk to |cRXP_FRIENDLY_Sovik|r
    .accept 2842 >>Accept Chief Engineer Scooty
    .target Sovik
step
    #label travel1
    .goto Orgrimmar,75.99,25.41
    >>Talk to |cRXP_FRIENDLY_Nogg|r
    .accept 2841 >>Accept Rig Wars (level 25)
    .target Nogg
step
    #completewith travel2
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,27.60,77.48
    >>Next stop: |cRXP_PICK_Stranglethorn Vale|r
    >>Nearest flight point: |cRXP_PICK_Booty Bay, Stranglethorn Vale|r
    >>Talk to |cRXP_FRIENDLY_Scooty|r in Booty Bay
    .turnin -2842 >>Turn in Chief Engineer Scooty
    .target Scooty
step
    .goto Stranglethorn Vale,27.60,77.48
    >>Talk to |cRXP_FRIENDLY_Scooty|r in Booty Bay
    .accept 2843 >>Accept Gnomer-gooooone!
    .target Scooty
    .isQuestTurnedIn 2842
step
    .goto Stranglethorn Vale,27.60,77.48
    >>Next stop: |cRXP_PICK_Stranglethorn Vale|r
    >>Nearest flight point: |cRXP_PICK_Booty Bay, Stranglethorn Vale|r
    >>|cRXP_WARN_You now have every quest for Gnomeregan that starts outside. If one isn't ticked, go back and get it|r
    .accept 2843,1 >>Gnomer-gooooone!
    .accept 2841,1 >>Rig Wars
    *Next, outside the instance: Gnomer-gooooone!
    +I have all the quests for Gnomeregan
step
    .goto Stranglethorn Vale,27.60,77.48
    >>Talk to |cRXP_FRIENDLY_Scooty|r again (Gnomer-gooooone!)
    .complete -2843,1
    .target Scooty
    .isOnQuest 2843
step
    .goto Stranglethorn Vale,27.60,77.48
    >>Talk to |cRXP_FRIENDLY_Scooty|r in Booty Bay
    .turnin -2843 >>Turn in Gnomer-gooooone!
    .target Scooty
step
    .goto Dun Morogh,24.30,39.80
    >>Next stop: |cRXP_PICK_Dun Morogh|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>|cRXP_WARN_Before you enter Gnomeregan: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 2841,1 >>Rig Wars
    *You get these inside: A Fine Mess, The Sparklematic 5200!, Grime-Encrusted Ring, Return of the Ring
    +Ready to enter Gnomeregan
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
    .accept 2949 >>Accept Return of the Ring (level 28)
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
    .accept 2904 >>Accept A Fine Mess
    .target Kernobee
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Kernobee Rescue (A Fine Mess)
    .complete -2904,1
    .isOnQuest 2904
step
    #completewith next
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_On the way in Gnomeregan|r
    >>|cRXP_ENEMY_Electrocutioner 6000|r drops the |cRXP_LOOT_Workshop Key|r. It opens the back door, a shortcut on later runs
    .itemcount 6893,<1
    .collect 6893,1
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Kill |cRXP_ENEMY_Mekgineer Thermaplugg|r. Loot |cRXP_LOOT_Thermaplugg's Safe Combination|r (Rig Wars)
    .complete -2841,2
    .mob Mekgineer Thermaplugg
    .isOnQuest 2841
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_Still inside Gnomeregan|r
    >>Open |cRXP_PICK_Thermaplugg's Safe|r. Loot |cRXP_LOOT_Rig Blueprints|r (Rig Wars)
    .complete -2841,1
    .isOnQuest 2841
step
    #label travel2
    .goto Stranglethorn Vale,27.60,77.48
    >>Next stop: |cRXP_PICK_Stranglethorn Vale|r
    >>Nearest flight point: |cRXP_PICK_Booty Bay, Stranglethorn Vale|r
    >>Talk to |cRXP_FRIENDLY_Scooty|r in Booty Bay
    .turnin -2904 >>Turn in A Fine Mess
    .target Scooty
step
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Orgrimmar,75.99,25.41
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Nogg|r
    .turnin -2841 >>Turn in Rig Wars
    .turnin -2949 >>Turn in Return of the Ring
    .target Nogg
step
    .goto Orgrimmar,75.99,25.41
    >>Talk to |cRXP_FRIENDLY_Nogg|r
    .accept 2950 >>Accept Nogg's Ring Redo (level 28)
    .target Nogg
    *Nogg's Ring Redo: you also need 30 silver
    .isQuestTurnedIn 2949
step
    .goto Orgrimmar,75.99,25.41
    >>Bring |cRXP_LOOT_Moss Agate|r: from the auction house, a vendor or a profession (Nogg's Ring Redo)
    >>Bring |cRXP_LOOT_Silver Bar|r: from the auction house, a vendor or a profession (Nogg's Ring Redo)
    *The arrow points to your next stop
    .complete -2950,2
    .complete -2950,1
    .isOnQuest 2950
step
    #label travel3
    .goto Orgrimmar,75.99,25.41
    >>Talk to |cRXP_FRIENDLY_Nogg|r
    .turnin -2950 >>Turn in Nogg's Ring Redo
    .target Nogg
]])

-- Source: guides/horde/dungeons/25_City_of_Dalaran_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 21-30
<< Horde
#name 25 City of Dalaran quests (H)
#displayname City of Dalaran (from level 25)

step
    #completewith travel1
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Hillsbrad Foothills,62.63,20.65
    >>Start in: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>|cRXP_WARN_The quests for City of Dalaran, and those before them, open between level 25 and 30. This guide picks them all up before you go in, so at level 30 one trip does the most|r
    +Start collecting the quests
step
    .goto Hillsbrad Foothills,62.63,20.65
    >>Talk to |cRXP_FRIENDLY_Melisara|r in Tarren Mill
    .accept 96986 >>Accept The Grave Knight
    .target Melisara
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r in Tarren Mill
    .accept 544 >>Accept Prison Break In (level 30)
    .accept 93680 >>Accept Key to the City (level 30)
    .target Magus Wordeen Voidglare
step
    .goto Alterac Mountains,20.34,86.40
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Kill |cRXP_ENEMY_Alina|r. Loot |cRXP_LOOT_Bloodstone Shard|r (Prison Break In)
    >>Kill |cRXP_ENEMY_Dermot|r. Loot |cRXP_LOOT_Bloodstone Wedge|r (Prison Break In)
    .complete -544,3
    .complete -544,1
    .mob Alina
    .mob Dermot
    .isOnQuest 544
step
    .goto Alterac Mountains,16.58,89.03
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Kill |cRXP_ENEMY_Kegan Darkmar|r. Loot |cRXP_LOOT_Bloodstone Oval|r (Prison Break In)
    >>Open |cRXP_PICK_Warden's Footlocker|r. Loot |cRXP_LOOT_Grimy Key|r (Key to the City)
    .complete -544,4
    .complete -93680,1
    .mob Kegan Darkmar
    .isOnQuest 544,93680
step
    .goto Alterac Mountains,20.16,84.28
    >>Kill |cRXP_ENEMY_Ricter|r. Loot |cRXP_LOOT_Bloodstone Marble|r (Prison Break In)
    .complete -544,2
    .mob Ricter
    .isOnQuest 544
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r in Tarren Mill
    .turnin -544 >>Turn in Prison Break In
    .turnin -93680 >>Turn in Key to the City
    .target Magus Wordeen Voidglare
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r in Tarren Mill
    .accept 545 >>Accept Dalaran Patrols (level 30)
    .target Magus Wordeen Voidglare
    .isQuestTurnedIn 544
    .isQuestTurnedIn 93680
step
    .goto Alterac Mountains,25.10,57.50
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Kill 6 |cRXP_ENEMY_Dalaran Summoner|r (Dalaran Patrols)
    >>Kill 8 |cRXP_ENEMY_Elemental Slave|r (Dalaran Patrols)
    .complete -545,1
    .complete -545,2
    .mob Dalaran Summoner
    .mob Elemental Slave
    .isOnQuest 545
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r in Tarren Mill
    .turnin -545 >>Turn in Dalaran Patrols
    .target Magus Wordeen Voidglare
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r in Tarren Mill
    .accept 92434 >>Accept Blood in the Streets (level 30)
    .target Magus Wordeen Voidglare
    .isQuestTurnedIn 545
step
    .goto Undercity,46.61,74.09
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Doctor Martin Felben|r in the Apothecarium
    .accept 96988 >>Accept Source of Power
    .target Doctor Martin Felben
step
    .goto Silverpine Forest,68.62,45.13
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Talk to |cRXP_FRIENDLY_Image of Archmage Modera|r or do what the quest asks there (Blood in the Streets)
    .complete -92434,1
    .use 279469
    .target Image of Archmage Modera
    .isOnQuest 92434
step
    .goto Silverpine Forest,68.62,45.13
    >>Talk to |cRXP_FRIENDLY_Image of Archmage Modera|r
    .turnin -92434 >>Turn in Blood in the Streets
    .target Image of Archmage Modera
step
    .goto Silverpine Forest,68.62,45.13
    >>Talk to |cRXP_FRIENDLY_Image of Archmage Modera|r
    .accept 96984 >>Accept Heart of Disruption
    .target Image of Archmage Modera
    .isQuestTurnedIn 92434
step
    .goto Alterac Mountains,8.46,59.21
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>|cRXP_WARN_Before you enter City of Dalaran: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 96984,1 >>Heart of Disruption
    .accept 96986,1 >>The Grave Knight
    .accept 96988,1 >>Source of Power
    *You get these inside: Opportunistic Education
    +Ready to enter City of Dalaran
step
    #completewith inside1
    .goto Alterac Mountains,8.46,59.21
    >>|cRXP_WARN_Along the way in City of Dalaran|r
    >>Open |cRXP_PICK_Fragmented Sentry|r. Loot 6 |cRXP_LOOT_Cracked Sentry Core|r (Source of Power)
    .complete -96988,1
    .isOnQuest 96988
step
    .goto Alterac Mountains,8.46,59.21
    >>|cRXP_WARN_Enter City of Dalaran with a group|r
    >>Kill |cRXP_ENEMY_Atrexis the Grave Knight|r (The Grave Knight)
    .complete -96986,1
    .mob Atrexis the Grave Knight
    .isOnQuest 96986
step
    .goto Alterac Mountains,8.46,59.21
    >>|cRXP_WARN_Still inside City of Dalaran|r
    >>Kill |cRXP_ENEMY_Shade of the Archmage|r. Loot |cRXP_LOOT_Arcane Mote|r (Heart of Disruption)
    .complete -96984,1
    .mob Shade of the Archmage
    .isOnQuest 96984
step
    .goto Alterac Mountains,8.46,59.21
    >>|cRXP_WARN_Still inside City of Dalaran|r
    >>Talk to |cRXP_FRIENDLY_Rexxie Copperclutch|r
    .accept 96987 >>Accept Opportunistic Education
    .target Rexxie Copperclutch
step
    .goto Alterac Mountains,8.46,59.21
    >>|cRXP_WARN_Still inside City of Dalaran|r
    >>Open |cRXP_PICK_Dalaran Tome|r. Loot |cRXP_LOOT_The Founding of Dalaran|r (Opportunistic Education)
    .complete -96987,1
    .isOnQuest 96987
step
    #label inside1
    .goto Alterac Mountains,8.46,59.21
    >>|cRXP_WARN_Still inside City of Dalaran|r
    >>Talk to |cRXP_FRIENDLY_Rexxie Copperclutch|r
    .turnin -96987 >>Turn in Opportunistic Education
    .target Rexxie Copperclutch
step
    .goto Alterac Mountains,8.46,59.21
    >>|cRXP_WARN_Before you leave City of Dalaran: get what is still missing|r
    >>Open |cRXP_PICK_Fragmented Sentry|r. Loot 6 |cRXP_LOOT_Cracked Sentry Core|r (Source of Power)
    .complete -96988,1
    .isOnQuest 96988
step
    .goto Undercity,46.61,74.09
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Doctor Martin Felben|r in the Apothecarium
    .turnin -96988 >>Turn in Source of Power
    .target Doctor Martin Felben
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r in Tarren Mill
    .turnin -96984 >>Turn in Heart of Disruption
    .target Magus Wordeen Voidglare
step
    #label travel1
    .goto Hillsbrad Foothills,62.63,20.65
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Melisara|r in Tarren Mill
    .turnin -96986 >>Turn in The Grave Knight
    .target Melisara
]])

-- Source: guides/horde/dungeons/25_Scarlet_Monastery_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 21-30
<< Horde
#name 25 Scarlet Monastery quests (H)
#displayname Scarlet Monastery (from level 25)

step
    #completewith travel1
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,48.82,69.28
    >>Start in: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>|cRXP_WARN_The quests for Scarlet Monastery, and those before them, open between level 25 and 34. This guide picks them all up before you go in, so at level 34 one trip does the most|r
    +Start collecting the quests
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78261 >>Accept The Horn of Xelthos << Rogue
step
    .goto Undercity,48.82,69.28
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 1109 >>Accept Going, Going, Guano! (level 30)
    .target Master Apothecary Faranell
step
    #label travel1
    .goto Undercity,56.25,92.20
    >>Talk to |cRXP_FRIENDLY_Varimathras|r in the Hall of the Dark Lady
    .accept 1048 >>Accept Into The Scarlet Monastery (level 33)
    .target Varimathras
step
    #completewith travel2
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Thousand Needles,53.95,41.49
    >>Next stop: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Freewind Post, Thousand Needles|r
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .accept 1149 >>Accept Test of Faith
    .target Dorn Plainstalker
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .turnin -1149 >>Turn in Test of Faith
    .target Dorn Plainstalker
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .accept 1150 >>Accept Test of Endurance
    .target Dorn Plainstalker
    .isQuestTurnedIn 1149
step
    .goto Thousand Needles,26.60,55.80
    >>Kill |cRXP_ENEMY_Grenka Bloodscreech|r. Loot |cRXP_LOOT_Grenka's Claw|r (Test of Endurance)
    .complete -1150,1
    .mob Grenka Bloodscreech
    .isOnQuest 1150
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .turnin -1150 >>Turn in Test of Endurance
    .target Dorn Plainstalker
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .accept 1151 >>Accept Test of Strength
    .target Dorn Plainstalker
    .isQuestTurnedIn 1150
step
    .goto Thousand Needles,17.10,38.10
    >>Kill |cRXP_ENEMY_Rok'Alim the Pounder|r (elite, bring help). Loot |cRXP_LOOT_Fragments of Rok'Alim|r (Test of Strength)
    .complete -1151,1
    .mob Rok'Alim the Pounder
    .isOnQuest 1151
step
    .goto The Barrens,42.90,90.20
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Freewind Post, Thousand Needles|r
    >>|cRXP_WARN_Before you enter Razorfen Kraul: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 1109,1 >>Going, Going, Guano!
    +Ready to enter Razorfen Kraul
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Enter Razorfen Kraul with a group|r
    >>Kill |cRXP_ENEMY_Kraul Bat|r, |cRXP_ENEMY_Greater Kraul Bat|r or |cRXP_ENEMY_Blind Hunter|r. Loot |cRXP_LOOT_Kraul Guano|r (Going, Going, Guano!)
    .complete -1109,1
    .mob Kraul Bat
    .mob Greater Kraul Bat
    .mob Blind Hunter
    .isOnQuest 1109
step
    .goto Thousand Needles,53.95,41.49
    >>Next stop: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Freewind Post, Thousand Needles|r
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .turnin -1151 >>Turn in Test of Strength
    .target Dorn Plainstalker
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .accept 1152 >>Accept Test of Lore
    .target Dorn Plainstalker
    .isQuestTurnedIn 1151
step << Orc/Skyborne/Tauren/Troll
    .goto Thunder Bluff,34.40,46.87
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Sage Truthseeker|r
    .accept 1049 >>Accept Compendium of the Fallen (level 28) << Orc/Tauren/Troll/Skyborne
    .target Sage Truthseeker
step << Mage
    .goto Thunder Bluff,25.70,14.19
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Ursyn Ghull|r
    .accept 1947 >>Accept Journey to the Marsh (level 30) << Mage
    .target Ursyn Ghull
step << Rogue
    .goto Stonetalon Mountains,58.22,51.74
    >>Next stop: |cRXP_PICK_Stonetalon Mountains|r
    >>Nearest flight point: |cRXP_PICK_Sun Rock Retreat, Stonetalon Mountains|r
    >>Talk to |cRXP_FRIENDLY_Veenix|r or do what the quest asks there (The Horn of Xelthos)
    +The Horn of Xelthos: part 1 done
    .target Veenix
    .isOnQuest 78261
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Next stop: |cRXP_PICK_Stonetalon Mountains|r
    >>Nearest flight point: |cRXP_PICK_Sun Rock Retreat, Stonetalon Mountains|r
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r
    .turnin -1152 >>Turn in Test of Lore
    .target Braug Dimspirit
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r
    .accept 1154 >>Accept Test of Lore
    .target Braug Dimspirit
    .isQuestTurnedIn 1152
step
    .goto Ashenvale,75.57,74.37
    >>Next stop: |cRXP_PICK_Ashenvale|r
    >>Nearest flight point: |cRXP_PICK_Splintertree Post, Ashenvale|r
    >>Open |cRXP_PICK_The Legacy of the Aspects|r. Loot |cRXP_LOOT_Legacy of the Aspects|r (Test of Lore)
    .complete -1154,1
    .isOnQuest 1154
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Next stop: |cRXP_PICK_Stonetalon Mountains|r
    >>Nearest flight point: |cRXP_PICK_Sun Rock Retreat, Stonetalon Mountains|r
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r
    .turnin -1154 >>Turn in Test of Lore
    .target Braug Dimspirit
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r
    .accept 6627 >>Accept Test of Lore
    .target Braug Dimspirit
    .isQuestTurnedIn 1154
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r again (Test of Lore)
    .complete -6627,1
    .target Braug Dimspirit
    .isOnQuest 6627
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r
    .turnin -6627 >>Turn in Test of Lore
    .target Braug Dimspirit
step
    #label travel2
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r
    .accept 1159 >>Accept Test of Lore
    .target Braug Dimspirit
    .isQuestTurnedIn 6627
step << Mage
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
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
    #label travel3
    .goto Thousand Needles,78.29,75.70
    >>Talk to |cRXP_FRIENDLY_Magus Tirth|r in the Shimmering Flats
    .accept 1951 >>Accept Rituals of Power (level 30) << Mage
    .target Magus Tirth
    .isQuestTurnedIn 1950
step
    #completewith travel4
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Rogue
    .goto Silverpine Forest,44.80,67.80
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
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
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .turnin -78307 >>Turn in The Horn of Xelthos << Rogue
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78676 >>Accept The Eye of Bhossca << Rogue
    .isQuestTurnedIn 78307
step
    .goto Undercity,48.82,69.28
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -1109 >>Turn in Going, Going, Guano!
    .target Master Apothecary Faranell
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 1113 >>Accept Hearts of Zeal (level 30)
    .target Master Apothecary Faranell
    .isQuestTurnedIn 1109
step
    .goto Undercity,57.80,65.42
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r
    .turnin -1159 >>Turn in Test of Lore
    .target Parqual Fintallas
step
    .goto Undercity,57.80,65.42
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r
    .accept 1160 >>Accept Test of Lore
    .target Parqual Fintallas
    .isQuestTurnedIn 1159
step
    .goto Tirisfal Glades,83.81,32.53
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>|cRXP_WARN_You now have every quest for Scarlet Monastery that starts outside. If one isn't ticked, go back and get it|r
    .accept 78676,1 >>The Eye of Bhossca << Rogue
    .accept 1160,1 >>Test of Lore
    .accept 1049,1 >>Compendium of the Fallen << Orc/Tauren/Troll/Skyborne
    .accept 1113,1 >>Hearts of Zeal
    .accept 1951,1 >>Rituals of Power << Mage
    .accept 1048,1 >>Into The Scarlet Monastery
    *Next, outside the instance: Hearts of Zeal
    +I have all the quests for Scarlet Monastery
step
    .goto Tirisfal Glades,83.81,32.53
    >>Kill |cRXP_ENEMY_Scarlet Scout|r, |cRXP_ENEMY_Scarlet Magician|r or |cRXP_ENEMY_Scarlet Preserver|r (elite, bring help). Loot 20 |cRXP_LOOT_Heart of Zeal|r (Hearts of Zeal)
    *Hearts of Zeal: outside the instance, before you go in. There is more of it inside
    .complete -1113,1
    .mob Scarlet Scout
    .mob Scarlet Magician
    .mob Scarlet Preserver
    .isOnQuest 1113
step
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Before you enter Scarlet Monastery: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 78676,1 >>The Eye of Bhossca << Rogue
    .accept 1160,1 >>Test of Lore
    .accept 1049,1 >>Compendium of the Fallen << Orc/Tauren/Troll/Skyborne
    .accept 1113,1 >>Hearts of Zeal
    .accept 1951,1 >>Rituals of Power << Mage
    .accept 1048,1 >>Into The Scarlet Monastery
    *You get these inside: Vorrel's Revenge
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
    >>Talk to |cRXP_FRIENDLY_Vorrel Sengutz|r
    .accept 1051 >>Accept Vorrel's Revenge
    .target Vorrel Sengutz
step
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Kill |cRXP_ENEMY_Houndmaster Loksey|r (Into The Scarlet Monastery)
    .complete -1048,4
    .mob Houndmaster Loksey
    .isOnQuest 1048
step
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Open |cRXP_PICK_Beginnings of the Undead Threat|r. Loot |cRXP_LOOT_Beginnings of the Undead Threat|r (Test of Lore)
    .complete -1160,1
    .isOnQuest 1160
step << Orc/Skyborne/Tauren/Troll
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Open |cRXP_PICK_Compendium of the Fallen|r. Loot |cRXP_LOOT_Compendium of the Fallen|r (Compendium of the Fallen)
    .complete -1049,1
    .isOnQuest 1049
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
    >>Kill |cRXP_ENEMY_Herod|r (Into The Scarlet Monastery)
    .complete -1048,3
    .mob Herod
    .isOnQuest 1048
step
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Kill |cRXP_ENEMY_Scarlet Commander Mograine|r (Into The Scarlet Monastery)
    .complete -1048,2
    .mob Scarlet Commander Mograine
    .isOnQuest 1048
step
    #label inside3
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Still inside Scarlet Monastery|r
    >>Kill |cRXP_ENEMY_High Inquisitor Whitemane|r (Into The Scarlet Monastery)
    .complete -1048,1
    .mob High Inquisitor Whitemane
    .isOnQuest 1048
step << Rogue
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_Before you leave Scarlet Monastery: get what is still missing|r
    >>Open |cRXP_PICK_Padlocked Reliquary|r. Loot |cRXP_LOOT_Eye of Bhossca|r (The Eye of Bhossca)
    .complete -78676,1
    .isOnQuest 78676
step
    .goto Undercity,57.80,65.42
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r
    .turnin -1160 >>Turn in Test of Lore
    .target Parqual Fintallas
step
    .goto Undercity,57.80,65.42
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r
    .accept 6628 >>Accept Test of Lore
    .target Parqual Fintallas
    .isQuestTurnedIn 1160
step
    .goto Undercity,57.80,65.42
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r again (Test of Lore)
    .complete -6628,1
    .target Parqual Fintallas
    .isOnQuest 6628
step
    .goto Undercity,57.80,65.42
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r
    .turnin -6628 >>Turn in Test of Lore
    .target Parqual Fintallas
step
    .goto Undercity,57.80,65.42
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r
    .accept 1394 >>Accept Final Passage
    .target Parqual Fintallas
    .isQuestTurnedIn 6628
step
    .goto Undercity,48.82,69.28
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -1113 >>Turn in Hearts of Zeal
    .target Master Apothecary Faranell
step
    .goto Undercity,56.25,92.20
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Varimathras|r in the Hall of the Dark Lady
    .turnin -1048 >>Turn in Into The Scarlet Monastery
    .target Varimathras
step
    .goto Alterac Mountains,32.33,32.78
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Kill |cRXP_ENEMY_Nancy Vishas|r (elite, bring help). Loot |cRXP_LOOT_Vorrel's Wedding Ring|r (Vorrel's Revenge)
    .complete -1051,1
    .mob Nancy Vishas
    .isOnQuest 1051
step
    #label travel4
    .goto Hillsbrad Foothills,62.67,18.88
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Monika Sengutz|r in Tarren Mill, in the inn
    .turnin -1051 >>Turn in Vorrel's Revenge
    .target Monika Sengutz
step << Rogue
    #completewith travel5
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Next stop: |cRXP_PICK_Silverpine Forest|r
    >>Nearest flight point: |cRXP_PICK_The Sepulcher, Silverpine Forest|r
    >>Click |cRXP_PICK_Dead Drop|r
    .turnin -78676 >>Turn in The Eye of Bhossca << Rogue
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78699 >>Accept The Eye of Bhossca << Rogue
    .isQuestTurnedIn 78676
step << Rogue
    #label travel5
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .turnin -78699 >>Turn in The Eye of Bhossca << Rogue
step
    #completewith travel6
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    #label travel6
    .goto Thousand Needles,53.95,41.49
    >>Next stop: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Freewind Post, Thousand Needles|r
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .turnin -1394 >>Turn in Final Passage
    .target Dorn Plainstalker
step << Mage
    #completewith travel7
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    #label travel7
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin -1951 >>Turn in Rituals of Power << Mage
    .target Tabetha
step << Orc/Skyborne/Tauren/Troll
    #completewith travel8
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Orc/Skyborne/Tauren/Troll
    #label travel8
    .goto Thunder Bluff,34.40,46.87
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Sage Truthseeker|r
    .turnin -1049 >>Turn in Compendium of the Fallen << Orc/Tauren/Troll/Skyborne
    .target Sage Truthseeker
]])

-- Source: guides/horde/dungeons/28_Razorfen_Downs_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 21-30
<< Horde
#name 28 Razorfen Downs quests (H)
#displayname Razorfen Downs (from level 28)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto The Barrens,42.90,90.20
    >>Start in: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Freewind Post, Thousand Needles|r
    >>|cRXP_WARN_The quests for Razorfen Downs, and those before them, open between level 28 and 37. This guide picks them all up before you go in, so at level 37 one trip does the most|r
    +Start collecting the quests
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Before you enter Razorfen Kraul: get your group together|r
    *You get these inside: An Unholy Alliance
    +Ready to enter Razorfen Kraul
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Enter Razorfen Kraul with a group|r
    >>Kill |cRXP_ENEMY_Charlga Razorflank|r (elite, bring help) until you get |cRXP_LOOT_Small Scroll|r, then use it to start the quest
    .mob Charlga Razorflank
    .collect 17008,1,6522
    .use 17008
    .accept 6522 >>Accept An Unholy Alliance
step
    #label travel1
    .goto Mulgore,34.56,23.00
    >>Next stop: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Sutara Plainstalker|r
    .accept 97196 >>Accept The Coldbringer's Eye (level 34)
    .target Sutara Plainstalker
step
    #completewith travel2
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,56.25,92.20
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Varimathras|r in the Hall of the Dark Lady
    .turnin -6522 >>Turn in An Unholy Alliance
    .target Varimathras
step
    .goto Undercity,56.25,92.20
    >>Talk to |cRXP_FRIENDLY_Varimathras|r in the Hall of the Dark Lady
    .accept 6521 >>Accept An Unholy Alliance
    .target Varimathras
    .isQuestTurnedIn 6522
step
    #label travel2
    .goto Undercity,74.05,33.31
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Andrew Brownell|r
    .accept 3341 >>Accept Bring the End (level 37)
    .target Andrew Brownell
step
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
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
    >>Nearest flight point: |cRXP_PICK_Freewind Post, Thousand Needles|r
    >>Talk to |cRXP_FRIENDLY_Myriam Moonsinger|r
    .accept 6626 >>Accept A Host of Evil
    .target Myriam Moonsinger
step
    .goto The Barrens,47.05,91.74
    >>|cRXP_WARN_You now have every quest for Razorfen Downs that starts outside. If one isn't ticked, go back and get it|r
    .accept 6626,1 >>A Host of Evil
    .accept 6521,1 >>An Unholy Alliance
    .accept 97196,1 >>The Coldbringer's Eye
    .accept 3341,1 >>Bring the End
    *Also Agamaggan's Blood, if you have done Passing the Blame (93601, starts in Shen'dralas)
    *Next, outside the instance: A Host of Evil, Agamaggan's Blood, An Unholy Alliance
    +I have all the quests for Razorfen Downs
step
    .goto The Barrens,47.05,91.74
    >>Kill 8 |cRXP_ENEMY_Razorfen Thornweaver|r (elite, bring help) (A Host of Evil)
    *A Host of Evil: outside the instance, before you go in
    .complete -6626,2
    .mob Razorfen Thornweaver
    .isOnQuest 6626
step
    .goto The Barrens,47.30,89.89
    >>Kill 8 |cRXP_ENEMY_Razorfen Battleguard|r (elite, bring help) (A Host of Evil)
    >>Kill 8 |cRXP_ENEMY_Death's Head Cultist|r (A Host of Evil)
    *A Host of Evil: outside the instance, before you go in
    .complete -6626,1
    .complete -6626,3
    .mob Razorfen Battleguard
    .mob Death's Head Cultist
    .isOnQuest 6626
step
    .goto The Barrens,49.12,93.47
    >>Kill |cRXP_ENEMY_Virulent Blood of Agamaggan|r (elite, bring help). Loot |cRXP_LOOT_Virulent Blood of Agamaggan|r (Agamaggan's Blood)
    .complete -93604,1
    .mob Virulent Blood of Agamaggan
    .isOnQuest 93604
step
    .goto The Barrens,49.01,94.94
    >>Talk to |cRXP_FRIENDLY_Myriam Moonsinger|r
    .turnin -6626 >>Turn in A Host of Evil
    .target Myriam Moonsinger
step
    .goto The Barrens,48.40,95.40
    >>Kill |cRXP_ENEMY_Ambassador Malcin|r (elite, bring help). Loot |cRXP_LOOT_Ambassador Malcin's Head|r (An Unholy Alliance)
    *An Unholy Alliance: outside the instance, before you go in
    .complete -6521,1
    .mob Ambassador Malcin
    .isOnQuest 6521
step
    .goto The Barrens,49.00,93.90
    >>|cRXP_WARN_Before you enter Razorfen Downs: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 6521,1 >>An Unholy Alliance
    .accept 97196,1 >>The Coldbringer's Eye
    .accept 3341,1 >>Bring the End
    *You get these inside: Scourge of the Downs, Extinguishing the Idol
    +Ready to enter Razorfen Downs
step
    #completewith inside1
    .goto The Barrens,49.00,93.90
    >>|cRXP_WARN_Along the way in Razorfen Downs|r
    >>Open |cRXP_PICK_The Coldbringer's Eye|r. Loot |cRXP_LOOT_The Coldbringer's Eye|r (The Coldbringer's Eye)
    .complete -97196,1
    .isOnQuest 97196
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
    >>Kill |cRXP_ENEMY_Amnennar the Coldbringer|r. Loot |cRXP_LOOT_Skull of the Coldbringer|r (Bring the End)
    .complete -3341,1
    .mob Amnennar the Coldbringer
    .isOnQuest 3341
step
    .goto The Barrens,49.00,93.90
    >>|cRXP_WARN_Before you leave Razorfen Downs: get what is still missing|r
    >>Open |cRXP_PICK_The Coldbringer's Eye|r. Loot |cRXP_LOOT_The Coldbringer's Eye|r (The Coldbringer's Eye)
    .complete -97196,1
    .isOnQuest 97196
step
    #label travel3
    .goto Mulgore,34.56,23.00
    >>Next stop: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Sutara Plainstalker|r
    .turnin -97196 >>Turn in The Coldbringer's Eye
    .target Sutara Plainstalker
step
    #completewith travel4
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,74.05,33.31
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Andrew Brownell|r
    .turnin -3341 >>Turn in Bring the End
    .target Andrew Brownell
step
    #label travel4
    .goto Undercity,56.25,92.20
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Varimathras|r in the Hall of the Dark Lady
    .turnin -6521 >>Turn in An Unholy Alliance
    .target Varimathras
step
    #completewith travel5
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    #label travel5
    .goto 2652,72.73,31.17
    >>Next stop: |cRXP_PICK_Shen'dralas|r
    >>Talk to |cRXP_FRIENDLY_Kog'thug the Brave|r at Bristleback Retreat
    .turnin -93604 >>Turn in Agamaggan's Blood
    .target Kog'thug the Brave
    .isOnQuest 93604
]])

-- Source: guides/horde/dungeons/30_The_Drowned_City_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 21-30
<< Horde
#name 30 The Drowned City quests (H)
#displayname The Drowned City (from level 30)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Mulgore,32.50,20.66
    >>Start in: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>|cRXP_WARN_The quests for The Drowned City, and those before them, open between level 30 and 34. This guide picks them all up before you go in, so at level 34 one trip does the most|r
    +Start collecting the quests
step
    #label travel1
    .goto Mulgore,32.50,20.66
    >>Talk to |cRXP_FRIENDLY_Mazu'kon|r
    .accept 96774 >>Accept Ancient Gurubashi Idol
    .target Mazu'kon
step
    #completewith travel2
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Next stop: |cRXP_PICK_Stranglethorn Vale|r
    >>Nearest flight point: |cRXP_PICK_Booty Bay, Stranglethorn Vale|r
    >>Talk to |cRXP_FRIENDLY_Krazek|r in Booty Bay, upstairs in the inn
    .accept 95789 >>Accept Shady Saltseers (level 34)
    .accept 95791 >>Accept The Saltseer Captain (level 34)
    .target Krazek
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r at Grom'gol Base Camp
    .accept 629 >>Accept The Vile Reef
    .target Kin'weelay
step
    .goto Stranglethorn Vale,24.82,23.03
    >>Open |cRXP_PICK_Gri'lek the Wanderer|r. Loot |cRXP_LOOT_Tablet Shard|r (The Vile Reef)
    .complete -629,1
    .isOnQuest 629
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r at Grom'gol Base Camp
    .turnin -629 >>Turn in The Vile Reef
    .target Kin'weelay
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r at Grom'gol Base Camp
    .accept 95748 >>Accept The Gurubashi Legends of Old
    .target Kin'weelay
    .isQuestTurnedIn 629
step
    .goto Stranglethorn Vale,22.95,12.02
    >>Open |cRXP_PICK_Fall of Gurubashi|r. Loot |cRXP_LOOT_The Third Troll Legend|r (The Gurubashi Legends of Old)
    .complete -95748,1
    .isOnQuest 95748
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r at Grom'gol Base Camp
    .turnin -95748 >>Turn in The Gurubashi Legends of Old
    .target Kin'weelay
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r at Grom'gol Base Camp
    .accept 95770 >>Accept Locating the Lost City
    .target Kin'weelay
    .isQuestTurnedIn 95748
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r at Grom'gol Base Camp
    .accept 95773 >>Accept Enemies in the Water
    .target Commander Aggro'gosh
    .isQuestTurnedIn 95748
step
    .goto Stranglethorn Vale,22.07,27.47
    >>Find the Drowned City Entrance (Locating the Lost City)
    .complete -95770,1
    .isOnQuest 95770
step
    .goto Stranglethorn Vale,23.09,25.97
    >>Kill |cRXP_ENEMY_Brinescale Skirmisher|r. Loot 10 |cRXP_LOOT_Brinescale Trident|r (Enemies in the Water)
    .complete -95773,1
    .mob Brinescale Skirmisher
    .isOnQuest 95773
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r at Grom'gol Base Camp
    .turnin -95770 >>Turn in Locating the Lost City
    .target Kin'weelay
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r at Grom'gol Base Camp
    .accept 95775 >>Accept The Drowned City
    .target Kin'weelay
    .isQuestTurnedIn 95770
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r at Grom'gol Base Camp
    .turnin -95773 >>Turn in Enemies in the Water
    .target Commander Aggro'gosh
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r at Grom'gol Base Camp
    .accept 95776 >>Accept The Only Good Brinescale...
    .target Commander Aggro'gosh
    .isQuestTurnedIn 95770
    .isQuestTurnedIn 95773
step
    .goto Stranglethorn Vale,21.24,27.81
    >>|cRXP_WARN_Before you enter The Drowned City: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 95776,1 >>The Only Good Brinescale...
    .accept 95775,1 >>The Drowned City
    .accept 96774,1 >>Ancient Gurubashi Idol
    .accept 95789,1 >>Shady Saltseers
    .accept 95791,1 >>The Saltseer Captain
    +Ready to enter The Drowned City
step
    #completewith inside1
    .goto Stranglethorn Vale,21.24,27.81
    >>|cRXP_WARN_Along the way in The Drowned City|r
    >>Open |cRXP_PICK_The First Tablet of I'lalai|r. Loot |cRXP_LOOT_The First Tablet of I'lalai|r (The Drowned City)
    >>Open |cRXP_PICK_The Second Tablet of I'lalai|r. Loot |cRXP_LOOT_The Second Tablet of I'lalai|r (The Drowned City)
    >>Open |cRXP_PICK_The Third Tablet of I'lalai|r. Loot |cRXP_LOOT_The Third Tablet of I'lalai|r (The Drowned City)
    >>Open |cRXP_PICK_The Fourth Tablet of I'lalai|r. Loot |cRXP_LOOT_The Fourth Tablet of I'lalai|r (The Drowned City)
    >>Kill |cRXP_ENEMY_Saltseer Manhunter|r, |cRXP_ENEMY_Saltseer Murderer|r or |cRXP_ENEMY_Saltseer Cultist|r. Loot 10 |cRXP_LOOT_Voodoo-Infused Artifact|r (Shady Saltseers)
    >>Kill 3 |cRXP_ENEMY_Saltseer Coroner|r (The Saltseer Captain)
    .complete -95775,1
    .complete -95775,2
    .complete -95775,3
    .complete -95775,4
    .complete -95789,1
    .complete -95791,2
    .mob Saltseer Manhunter
    .mob Saltseer Murderer
    .mob Saltseer Cultist
    .mob Saltseer Coroner
    .isOnQuest 95775,95789,95791
step
    .goto Stranglethorn Vale,21.24,27.81
    >>|cRXP_WARN_Enter The Drowned City with a group|r
    >>Kill |cRXP_ENEMY_Var'Taka|r (The Only Good Brinescale...)
    .complete -95776,1
    .mob Var'Taka
    .isOnQuest 95776
step
    .goto Stranglethorn Vale,21.24,27.81
    >>|cRXP_WARN_Still inside The Drowned City|r
    >>Kill |cRXP_ENEMY_Captain Dreadrise|r (The Saltseer Captain)
    .complete -95791,1
    .mob Captain Dreadrise
    .isOnQuest 95791
step
    #label inside1
    .goto Stranglethorn Vale,21.24,27.81
    >>|cRXP_WARN_Still inside The Drowned City|r
    >>Kill |cRXP_ENEMY_Deathless Marrow|r. Loot |cRXP_LOOT_Ancient Gurubashi Idol|r (Ancient Gurubashi Idol)
    .complete -96774,1
    .mob Deathless Marrow
    .isOnQuest 96774
step
    .goto Stranglethorn Vale,21.24,27.81
    >>|cRXP_WARN_Before you leave The Drowned City: get what is still missing|r
    >>Open |cRXP_PICK_The First Tablet of I'lalai|r. Loot |cRXP_LOOT_The First Tablet of I'lalai|r (The Drowned City)
    >>Open |cRXP_PICK_The Second Tablet of I'lalai|r. Loot |cRXP_LOOT_The Second Tablet of I'lalai|r (The Drowned City)
    >>Open |cRXP_PICK_The Third Tablet of I'lalai|r. Loot |cRXP_LOOT_The Third Tablet of I'lalai|r (The Drowned City)
    >>Open |cRXP_PICK_The Fourth Tablet of I'lalai|r. Loot |cRXP_LOOT_The Fourth Tablet of I'lalai|r (The Drowned City)
    >>Kill |cRXP_ENEMY_Saltseer Manhunter|r, |cRXP_ENEMY_Saltseer Murderer|r or |cRXP_ENEMY_Saltseer Cultist|r. Loot 10 |cRXP_LOOT_Voodoo-Infused Artifact|r (Shady Saltseers)
    >>Kill 3 |cRXP_ENEMY_Saltseer Coroner|r (The Saltseer Captain)
    .complete -95775,1
    .complete -95775,2
    .complete -95775,3
    .complete -95775,4
    .complete -95789,1
    .complete -95791,2
    .mob Saltseer Manhunter
    .mob Saltseer Murderer
    .mob Saltseer Cultist
    .mob Saltseer Coroner
    .isOnQuest 95775,95789,95791
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r at Grom'gol Base Camp
    .turnin -95775 >>Turn in The Drowned City
    .target Kin'weelay
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r at Grom'gol Base Camp
    .accept 96078 >>Accept A Tale Spun Around the Fire
    .target Kin'weelay
    .isQuestTurnedIn 95775
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r at Grom'gol Base Camp
    .turnin -95776 >>Turn in The Only Good Brinescale...
    .target Commander Aggro'gosh
step
    #label travel2
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r in Booty Bay, upstairs in the inn
    .turnin -95789 >>Turn in Shady Saltseers
    .turnin -95791 >>Turn in The Saltseer Captain
    .target Krazek
step
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Durotar,55.95,74.72
    >>Next stop: |cRXP_PICK_Durotar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Master Gadrin|r in Sen'jin Village
    .turnin -96078 >>Turn in A Tale Spun Around the Fire
    .target Master Gadrin
step
    #label travel3
    .goto Mulgore,32.50,20.66
    >>Next stop: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Mazu'kon|r
    .turnin -96774 >>Turn in Ancient Gurubashi Idol
    .target Mazu'kon
]])

-- Source: guides/horde/dungeons/30_Uldaman_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 21-30
<< Horde
#name 30 Uldaman quests (H)
#displayname Uldaman (from level 30)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Orgrimmar,59.49,36.57
    >>Start in: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>|cRXP_WARN_The quests for Uldaman, and those before them, open between level 30 and 40. This guide picks them all up before you go in, so at level 40 one trip does the most|r
    +Start collecting the quests
step
    #label travel1
    .goto Orgrimmar,59.49,36.57
    >>Talk to |cRXP_FRIENDLY_Dran Droffers|r
    .accept 2283 >>Accept Necklace Recovery (level 37)
    .target Dran Droffers
step << Mage
    #completewith travel2
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .accept 1954 >>Accept The Infernal Orb (level 35) << Mage
    .target Tabetha
step << Mage
    .goto Desolace,80.47,77.84
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Shadowprey Village, Desolace|r
    >>Kill |cRXP_ENEMY_Burning Blade Summoner|r. Loot |cRXP_LOOT_Infernal Orb|r (The Infernal Orb)
    .complete -1954,1
    .mob Burning Blade Summoner
    .isOnQuest 1954
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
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
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,62.32,48.61
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Patrick Garrett|r
    .accept 2342 >>Accept Reclaimed Treasures (level 33)
    .target Patrick Garrett
step
    .goto Badlands,2.42,46.06
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r in Kargath, upstairs in the inn
    .accept 2258 >>Accept Badlands Reagent Run (level 36)
    .target Jarkal Mossmeld
step
    .goto Badlands,15.04,61.82
    >>Kill |cRXP_ENEMY_Giant Buzzard|r. Loot 5 |cRXP_LOOT_Buzzard Gizzard|r (Badlands Reagent Run)
    .complete -2258,1
    .mob Giant Buzzard
    .isOnQuest 2258
step
    .goto Badlands,42.92,82.01
    >>Kill |cRXP_ENEMY_Rock Elemental|r. Loot 5 |cRXP_LOOT_Rock Elemental Shard|r (Badlands Reagent Run)
    .complete -2258,3
    .mob Rock Elemental
    .isOnQuest 2258
step
    .goto Badlands,51.22,76.78
    >>Talk to |cRXP_FRIENDLY_Theldurin the Lost|r
    .accept 709 >>Accept Solution to Doom
    .target Theldurin the Lost
step
    .goto Badlands,56.66,60.97
    >>Kill |cRXP_ENEMY_Feral Crag Coyote|r. Loot 10 |cRXP_LOOT_Crag Coyote Fang|r (Badlands Reagent Run)
    .complete -2258,2
    .mob Feral Crag Coyote
    .isOnQuest 2258
step
    .goto Badlands,42.39,52.93
    >>Talk to |cRXP_FRIENDLY_Rigglefuzz|r
    .accept 2418 >>Accept Power Stones
    .target Rigglefuzz
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r in Kargath, upstairs in the inn
    .turnin -2258 >>Turn in Badlands Reagent Run
    .target Jarkal Mossmeld
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r in Kargath, upstairs in the inn
    .accept 2202 >>Accept Uldaman Reagent Run (level 36)
    .target Jarkal Mossmeld
    .isQuestTurnedIn 2258
step
    .goto Badlands,34.19,18.63
    >>Open |cRXP_PICK_Garrett Family Chest|r. Loot |cRXP_LOOT_Garrett Family Treasure|r (Reclaimed Treasures)
    *Reclaimed Treasures: outside the instance, before you go in
    .complete -2342,1
    .isOnQuest 2342
step
    .goto Badlands,37.57,15.26
    >>Open |cRXP_PICK_Magenta Cap Clusters|r. Loot 12 |cRXP_LOOT_Magenta Fungus Cap|r (Uldaman Reagent Run)
    >>Open |cRXP_PICK_Ancient Chest|r. Loot |cRXP_LOOT_Tablet of Ryun'eh|r (Solution to Doom)
    *Solution to Doom: outside the instance, before you go in
    *Uldaman Reagent Run: outside the instance, before you go in. There is more of it inside
    .complete -2202,1
    .complete -709,1
    .isOnQuest 2202,709
step
    .goto Badlands,47.40,10.80
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help). Loot |cRXP_LOOT_Shattered Necklace|r (Necklace Recovery)
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help). Loot 8 |cRXP_LOOT_Dentrium Power Stone|r (Power Stones)
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help). Loot 8 |cRXP_LOOT_An'Alleum Power Stone|r (Power Stones)
    *Necklace Recovery, Power Stones: outside the instance, before you go in. There is more of it inside
    .complete -2283,1
    .complete -2418,1
    .complete -2418,2
    .mob Shadowforge Digger
    .mob Shadowforge Surveyor
    .mob Shadowforge Ruffian
    .isOnQuest 2283,2418
step
    .goto Badlands,42.39,52.93
    >>Talk to |cRXP_FRIENDLY_Rigglefuzz|r
    .turnin -2418 >>Turn in Power Stones
    .target Rigglefuzz
step
    #label travel3
    .goto Badlands,51.22,76.78
    >>Talk to |cRXP_FRIENDLY_Theldurin the Lost|r
    .turnin -709 >>Turn in Solution to Doom
    .target Theldurin the Lost
step
    #completewith travel4
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Orgrimmar,59.49,36.57
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Dran Droffers|r
    .turnin -2283 >>Turn in Necklace Recovery
    .target Dran Droffers
step
    #label travel4
    .goto Orgrimmar,59.49,36.57
    >>Talk to |cRXP_FRIENDLY_Dran Droffers|r
    .accept 2284 >>Accept Necklace Recovery, Take 2 (level 37)
    .target Dran Droffers
    .isQuestTurnedIn 2283
step
    #completewith travel5
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,62.32,48.61
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Patrick Garrett|r
    .turnin -2342 >>Turn in Reclaimed Treasures
    .target Patrick Garrett
step
    .goto Badlands,44.60,12.10
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>|cRXP_WARN_Before you enter Uldaman: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 1956,1 >>Power in Uldaman << Mage
    .accept 2202,1 >>Uldaman Reagent Run
    .accept 2284,1 >>Necklace Recovery, Take 2
    *You get these inside: Translating the Journal, The Platinum Discs
    +Ready to enter Uldaman
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Enter Uldaman with a group|r
    >>Talk to |cRXP_FRIENDLY_Remains of a Paladin|r
    .turnin -2284 >>Turn in Necklace Recovery, Take 2
    .target Remains of a Paladin
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Talk to |cRXP_FRIENDLY_Remains of a Paladin|r
    .accept 2318 >>Accept Translating the Journal (level 37)
    .target Remains of a Paladin
    .isQuestTurnedIn 2284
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
    .accept 2280 >>Accept The Platinum Discs (level 40)
    .isQuestTurnedIn 2278
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r in Kargath, upstairs in the inn
    .turnin -2202 >>Turn in Uldaman Reagent Run
    .turnin -2318 >>Turn in Translating the Journal
    .target Jarkal Mossmeld
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r in Kargath, upstairs in the inn
    .accept 2338 >>Accept Translating the Journal (level 37)
    .target Jarkal Mossmeld
    .isQuestTurnedIn 2318
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r in Kargath, upstairs in the inn
    .turnin -2338 >>Turn in Translating the Journal
    .target Jarkal Mossmeld
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r in Kargath, upstairs in the inn
    .accept 2339 >>Accept Find the Gems and Power Source (level 37)
    .target Jarkal Mossmeld
    .isQuestTurnedIn 2338
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Before you enter Uldaman: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 2339,1 >>Find the Gems and Power Source
    +Ready to enter Uldaman
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Enter Uldaman with a group|r
    >>Open |cRXP_PICK_Conspicuous Urn|r. Loot |cRXP_LOOT_Shattered Necklace Topaz|r (Find the Gems and Power Source)
    .complete -2339,3
    .isOnQuest 2339
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Open |cRXP_PICK_Shadowforge Cache|r. Loot |cRXP_LOOT_Shattered Necklace Ruby|r (Find the Gems and Power Source)
    .complete -2339,1
    .isOnQuest 2339
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Kill |cRXP_ENEMY_Grimlok|r. Loot |cRXP_LOOT_Shattered Necklace Sapphire|r (Find the Gems and Power Source)
    .complete -2339,2
    .mob Grimlok
    .isOnQuest 2339
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_Still inside Uldaman|r
    >>Kill |cRXP_ENEMY_Archaedas|r. Loot |cRXP_LOOT_Shattered Necklace Power Source|r (Find the Gems and Power Source)
    .complete -2339,4
    .mob Archaedas
    .isOnQuest 2339
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r in Kargath, upstairs in the inn
    .turnin -2339 >>Turn in Find the Gems and Power Source
    .target Jarkal Mossmeld
step
    #label travel5
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r in Kargath, upstairs in the inn
    .accept 2340 >>Accept Deliver the Gems (level 37)
    .target Jarkal Mossmeld
    .isQuestTurnedIn 2339
step
    #completewith travel6
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin -1956 >>Turn in Power in Uldaman << Mage
    .target Tabetha
step
    .goto Thunder Bluff,34.40,46.87
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Sage Truthseeker|r
    .turnin -2280 >>Turn in The Platinum Discs
    .target Sage Truthseeker
step
    .goto Thunder Bluff,34.40,46.87
    >>Talk to |cRXP_FRIENDLY_Sage Truthseeker|r
    .accept 2440 >>Accept The Platinum Discs (level 40)
    .target Sage Truthseeker
    .isQuestTurnedIn 2280
step
    .goto Thunder Bluff,46.62,33.17
    >>Talk to |cRXP_FRIENDLY_Bena Winterhoof|r
    .turnin -2440 >>Turn in The Platinum Discs
    .target Bena Winterhoof
step
    .goto Orgrimmar,59.49,36.57
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Dran Droffers|r
    .turnin -2340 >>Turn in Deliver the Gems
    .target Dran Droffers
step
    #label travel6
    .goto Orgrimmar,59.49,36.57
    >>Talk to |cRXP_FRIENDLY_Dran Droffers|r
    .accept 2341 >>Accept Necklace Recovery, Take 3 (level 40)
    .target Dran Droffers
    .isQuestTurnedIn 2340
step
    #completewith travel7
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    #label travel7
    .goto Badlands,2.42,46.06
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r in Kargath, upstairs in the inn
    .turnin -2341 >>Turn in Necklace Recovery, Take 3
    .target Jarkal Mossmeld
]])

-- Source: guides/horde/dungeons/38_Kroldok_Stronghold_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 31-40
<< Horde
#name 38 Krol'dok Stronghold quests (H)
#displayname Krol'dok Stronghold (from level 38)

step
    #completewith travel1
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto 2548,59.39,45.63
    >>Start in: |cRXP_PICK_Riverglades|r
    >>Nearest flight point: |cRXP_PICK_Rog'mar, Riverglades|r
    >>|cRXP_WARN_The quests for Krol'dok Stronghold, and those before them, open between level 38 and 40. This guide picks them all up before you go in, so at level 40 one trip does the most|r
    *Bring 4 Thick Leather for Key Ingredients
    *Bring 12 Iron Bar for Key Ingredients
    +Start collecting the quests
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r in Rog'mar
    .accept 93786 >>Accept A Message in Blood
    .accept 93787 >>Accept Food for the Taking
    .target Krom'rosh
step
    .goto 2548,46.26,81.77
    >>At the Alliance farm in Meadowsbrook: Open |cRXP_PICK_Feed Satchel|r. Loot 6 |cRXP_LOOT_Feed Satchel|r (Food for the Taking)
    >>Kill 12 |cRXP_ENEMY_Meadowsbrook Farmhand|r (A Message in Blood)
    .complete -93787,1
    .complete -93786,1
    .mob Meadowsbrook Farmhand
    .isOnQuest 93787,93786
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r in Rog'mar
    .turnin -93786 >>Turn in A Message in Blood
    .turnin -93787 >>Turn in Food for the Taking
    .target Krom'rosh
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r in Rog'mar
    .accept 94483 >>Accept Show Them How It's Done
    .target Krom'rosh
    .isQuestTurnedIn 93786
    .isQuestTurnedIn 93787
step
    .goto 2548,47.84,66.53
    >>South of the river: Kill 8 |cRXP_ENEMY_Farholde Priest|r (Show Them How It's Done)
    >>South of the river: Kill 12 |cRXP_ENEMY_Farholde Scout|r (Show Them How It's Done)
    .complete -94483,1
    .complete -94483,2
    .mob Farholde Priest
    .mob Farholde Scout
    .isOnQuest 94483
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r in Rog'mar
    .turnin -94483 >>Turn in Show Them How It's Done
    .target Krom'rosh
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r in Rog'mar
    .accept 94672 >>Accept Encroaching Twilight
    .accept 94680 >>Accept Twilight Missives
    .target Tran'gul
    .isQuestTurnedIn 94483
step
    .goto 2548,47.77,47.62
    >>In Sunnyglade: Kill 8 |cRXP_ENEMY_Twilight Neophyte|r (Encroaching Twilight)
    >>In Sunnyglade: Kill |cRXP_ENEMY_Twilight Shadowmancer|r (Encroaching Twilight)
    >>In Sunnyglade: Kill |cRXP_ENEMY_Twilight Shadowmancer|r. Loot 3 |cRXP_LOOT_Twilight Missive|r (Twilight Missives)
    >>In Sunnyglade: Kill 8 |cRXP_ENEMY_Twilight Raider|r (Encroaching Twilight)
    .complete -94672,3
    .complete -94672,2
    .complete -94680,1
    .complete -94672,1
    .mob Twilight Neophyte
    .mob Twilight Shadowmancer
    .mob Twilight Raider
    .isOnQuest 94672,94680
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r in Rog'mar
    .turnin -94672 >>Turn in Encroaching Twilight
    .turnin -94680 >>Turn in Twilight Missives
    .target Tran'gul
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r in Rog'mar
    .accept 94727 >>Accept Digging for Answers
    .target Tran'gul
    .isQuestTurnedIn 94672
    .isQuestTurnedIn 94680
step
    .goto 2548,49.95,46.99
    >>In Sunnyglade: Talk to |cRXP_FRIENDLY_Clubtoe|r or do what the quest asks there (Digging for Answers)
    .complete -94727,1
    .target Clubtoe
    .isOnQuest 94727
step
    .goto 2548,49.95,46.99
    >>Talk to |cRXP_FRIENDLY_Clubtoe|r in Sunnyglade
    .turnin -94727 >>Turn in Digging for Answers
    .target Clubtoe
step
    .goto 2548,49.95,46.99
    >>Talk to |cRXP_FRIENDLY_Clubtoe|r in Sunnyglade
    .accept 95417 >>Accept The Purple Ones
    .accept 95602 >>Accept Sickening Lights
    .target Clubtoe
    .isQuestTurnedIn 94727
step
    .goto 2548,47.95,48.02
    >>Talk to |cRXP_FRIENDLY_Twilight Brute|r
    .turnin -95417 >>Turn in The Purple Ones
    .target Twilight Brute
step
    .goto 2548,47.95,48.02
    >>Talk to |cRXP_FRIENDLY_Twilight Brute|r
    .accept 95601 >>Accept The Purple Ones
    .target Twilight Brute
    .isQuestTurnedIn 95417
step
    .goto 2548,47.19,49.20
    >>In the caves underneath Sunnyglade: Kill 5 |cRXP_ENEMY_Twilight Ritual Circle|r (Sickening Lights)
    >>Kill 5 |cRXP_ENEMY_Empowered Brute|r (The Purple Ones)
    >>Kill 10 |cRXP_ENEMY_Twilight Ritualist|r (The Purple Ones)
    .complete -95602,1
    .complete -95601,1
    .complete -95601,2
    .mob Twilight Ritual Circle
    .mob Empowered Brute
    .mob Twilight Ritualist
    .isOnQuest 95602,95601
step
    .goto 2548,49.95,46.99
    >>Talk to |cRXP_FRIENDLY_Clubtoe|r in Sunnyglade
    .turnin -95602 >>Turn in Sickening Lights
    .turnin -95601 >>Turn in The Purple Ones
    .target Clubtoe
step
    .goto 2548,49.95,46.99
    >>Talk to |cRXP_FRIENDLY_Clubtoe|r in Sunnyglade
    .accept 95427 >>Accept Twilight No More!
    .target Clubtoe
    .isQuestTurnedIn 95601
    .isQuestTurnedIn 95602
step
    .goto 2548,44.85,51.20
    >>In the Sunnyglade cave: Kill |cRXP_ENEMY_Chogg'Zac|r (elite, bring help). Loot |cRXP_LOOT_Chogg's Head|r (Twilight No More!)
    >>In the Sunnyglade cave: Kill |cRXP_ENEMY_Chogg'Zac|r (elite, bring help). Loot |cRXP_LOOT_Zac's Head|r (Twilight No More!)
    .complete -95427,1
    .complete -95427,2
    .mob Chogg'Zac
    .isOnQuest 95427
step
    .goto 2548,49.95,46.99
    >>Talk to |cRXP_FRIENDLY_Clubtoe|r in Sunnyglade
    .turnin -95427 >>Turn in Twilight No More!
    .target Clubtoe
step
    .goto 2548,49.95,46.99
    >>Talk to |cRXP_FRIENDLY_Clubtoe|r in Sunnyglade
    .accept 95418 >>Accept Spread the Word
    .target Clubtoe
    .isQuestTurnedIn 95427
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r in Rog'mar
    .turnin -95418 >>Turn in Spread the Word
    .target Tran'gul
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r in Rog'mar
    .accept 95420 >>Accept Land of Giants
    .target Tran'gul
    .isQuestTurnedIn 95418
step
    .goto 2548,64.50,14.69
    >>Talk to |cRXP_FRIENDLY_Clugfist|r in Bolder'ok
    .turnin -95420 >>Turn in Land of Giants
    .target Clugfist
step
    .goto 2548,64.50,14.69
    >>Talk to |cRXP_FRIENDLY_Clugfist|r in Bolder'ok
    .accept 95424 >>Accept Might Makes Right
    .accept 95425 >>Accept Unworthy Champion
    .target Clugfist
    .isQuestTurnedIn 95420
step
    .goto 2548,75.38,27.41
    >>Kill 7 |cRXP_ENEMY_Twilight Firecaller|r (Might Makes Right)
    >>Kill 7 |cRXP_ENEMY_Twilight Mauler|r (Might Makes Right)
    >>Kill |cRXP_ENEMY_Klunk|r. Loot |cRXP_LOOT_Skullbasher|r (Unworthy Champion)
    .complete -95424,2
    .complete -95424,1
    .complete -95425,1
    .mob Twilight Firecaller
    .mob Twilight Mauler
    .mob Klunk
    .isOnQuest 95424,95425
step
    .goto 2548,64.50,14.69
    >>Talk to |cRXP_FRIENDLY_Clugfist|r in Bolder'ok
    .turnin -95424 >>Turn in Might Makes Right
    .turnin -95425 >>Turn in Unworthy Champion
    .target Clugfist
step
    .goto 2548,64.50,14.69
    >>Talk to |cRXP_FRIENDLY_Clugfist|r in Bolder'ok
    .accept 95428 >>Accept Clugfist's Decree
    .target Clugfist
    .isQuestTurnedIn 95424
    .isQuestTurnedIn 95425
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r in Rog'mar
    .turnin -95428 >>Turn in Clugfist's Decree
    .target Krom'rosh
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r in Rog'mar
    .accept 94744 >>Accept The Wayward Warrior
    .target Krom'rosh
    .isQuestTurnedIn 95428
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .turnin -94744 >>Turn in The Wayward Warrior
    .target Da'grosh
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .accept 94745 >>Accept Carving a Path
    .accept 94748 >>Accept Break Their Chains
    .target Da'grosh
    .isQuestTurnedIn 94744
step
    .goto 2548,28.05,43.30
    >>In the Twilight's Shroud: Kill 8 |cRXP_ENEMY_Twilight Champion|r (Carving a Path)
    >>In the Twilight's Shroud: Go to |cRXP_PICK_Rog'mar Scout|r and do what the quest asks, 5 times (Break Their Chains)
    >>In the Twilight's Shroud: Kill 8 |cRXP_ENEMY_Twilight Corrupter|r (Carving a Path)
    >>In the Twilight's Shroud: Kill 8 |cRXP_ENEMY_Twilight Fanatic|r (Carving a Path)
    .complete -94745,3
    .complete -94748,1
    .complete -94745,2
    .complete -94745,1
    .mob Twilight Champion
    .mob Twilight Corrupter
    .mob Twilight Fanatic
    .target Rog'mar Scout
    .isOnQuest 94745,94748
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .turnin -94745 >>Turn in Carving a Path
    .turnin -94748 >>Turn in Break Their Chains
    .target Da'grosh
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .accept 94768 >>Accept Bring Me His Head
    .target Da'grosh
    .isQuestTurnedIn 94745
    .isQuestTurnedIn 94748
step
    .goto 2548,25.95,44.24
    >>In the Twilight's Shroud: Kill |cRXP_ENEMY_Overlord Kilgar|r (elite, bring help). Loot |cRXP_LOOT_Kilgar's Head|r (Bring Me His Head)
    .complete -94768,1
    .mob Overlord Kilgar
    .isOnQuest 94768
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .turnin -94768 >>Turn in Bring Me His Head
    .target Da'grosh
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .accept 94975 >>Accept A Token of Vengeance
    .accept 95278 >>Accept It Is Time, Brother...
    .target Da'grosh
    .isQuestTurnedIn 94768
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r in Rog'mar
    .turnin -95278 >>Turn in It Is Time, Brother...
    .target Krom'rosh
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r in Rog'mar
    .accept 94968 >>Accept Eye of Mugg (level 40)
    .target Krom'rosh
    .isQuestTurnedIn 95278
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r in Rog'mar
    .accept 94972 >>Accept Tome of Twilight (level 39)
    .target Tran'gul
    .isQuestTurnedIn 95278
step
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_Before you enter Krol'dok Stronghold: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 94975,1 >>A Token of Vengeance
    .accept 94972,1 >>Tome of Twilight
    .accept 94968,1 >>Eye of Mugg
    *You get these inside: Krol'dok Moulding
    +Ready to enter Krol'dok Stronghold
step
    #completewith inside1
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_Along the way in Krol'dok Stronghold|r
    >>Kill |cRXP_ENEMY_Twilight Grunt|r, |cRXP_ENEMY_Twilight Warlock|r or |cRXP_ENEMY_Twilight Outrider|r. Loot 15 |cRXP_LOOT_Cultist Ear|r (A Token of Vengeance)
    .complete -94975,1
    .mob Twilight Grunt
    .mob Twilight Warlock
    .mob Twilight Outrider
    .isOnQuest 94975
step
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_Enter Krol'dok Stronghold with a group|r
    >>Kill |cRXP_ENEMY_Nar'gurk|r. Loot |cRXP_LOOT_Tome of Twilight|r (Tome of Twilight)
    .complete -94972,1
    .mob Nar'gurk
    .isOnQuest 94972
step
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_Still inside Krol'dok Stronghold|r
    >>Kill |cRXP_ENEMY_Overlord Mugg|r. Loot |cRXP_LOOT_Eye of Mugg|r (Eye of Mugg)
    .complete -94968,1
    .mob Overlord Mugg
    .isOnQuest 94968
step
    #label inside1
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_Still inside Krol'dok Stronghold|r
    >>Kill |cRXP_ENEMY_Tunk|r (elite, bring help) until you get |cRXP_LOOT_Krol'dok Moulding|r, then use it to start the quest
    .mob Tunk
    .collect 267137,1,94973
    .use 267137
    .accept 94973 >>Accept Krol'dok Moulding
step
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_Before you leave Krol'dok Stronghold: get what is still missing|r
    >>Kill |cRXP_ENEMY_Twilight Grunt|r, |cRXP_ENEMY_Twilight Warlock|r or |cRXP_ENEMY_Twilight Outrider|r. Loot 15 |cRXP_LOOT_Cultist Ear|r (A Token of Vengeance)
    .complete -94975,1
    .mob Twilight Grunt
    .mob Twilight Warlock
    .mob Twilight Outrider
    .isOnQuest 94975
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .turnin -94975 >>Turn in A Token of Vengeance
    .target Da'grosh
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r in Rog'mar
    .turnin -94972 >>Turn in Tome of Twilight
    .target Tran'gul
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r in Rog'mar
    .turnin -94968 >>Turn in Eye of Mugg
    .target Krom'rosh
step
    .goto 2548,59.92,45.97
    >>Talk to |cRXP_FRIENDLY_Kreza Darkthorn|r in Rog'mar
    .turnin -94973 >>Turn in Krol'dok Moulding
    .target Kreza Darkthorn
step
    .goto 2548,59.92,45.97
    >>Talk to |cRXP_FRIENDLY_Kreza Darkthorn|r in Rog'mar
    .accept 94974 >>Accept Key Ingredients
    .target Kreza Darkthorn
    .isQuestTurnedIn 94973
step
    .goto 2548,59.92,45.97
    >>Bring 12 |cRXP_LOOT_Iron Bar|r: from the auction house, a vendor or a profession (Key Ingredients)
    >>Bring 4 |cRXP_LOOT_Thick Leather|r: from the auction house, a vendor or a profession (Key Ingredients)
    *The arrow points to your next stop
    .complete -94974,2
    .complete -94974,1
    .isOnQuest 94974
step
    #label travel1
    .goto 2548,59.92,45.97
    >>Talk to |cRXP_FRIENDLY_Kreza Darkthorn|r in Rog'mar
    .turnin -94974 >>Turn in Key Ingredients
    .target Kreza Darkthorn
]])

-- Source: guides/horde/dungeons/39_Maraudon_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 31-40
<< Horde
#name 39 Maraudon quests (H)
#displayname Maraudon (from level 39)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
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
step
    .goto Orgrimmar,39.16,86.27
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Uthel'nay|r in the Darkbriar Lodge
    .accept 7068 >>Accept Shadowshard Fragments
    .target Uthel'nay
step
    .goto Mulgore,32.63,24.20
    >>Next stop: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Olana Brighthoof|r
    .accept 96776 >>Accept An'she's Radiance (level 43)
    .target Olana Brighthoof
step
    .goto Desolace,62.20,39.63
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Shadowprey Village, Desolace|r
    >>Talk to |cRXP_FRIENDLY_Willow|r
    .accept 7028 >>Accept Twisted Evils (level 41)
    .target Willow
step
    .goto Desolace,68.07,79.04
    >>At the Magram and Gelkis villages: Open |cRXP_PICK_Pylon Shard|r. Loot |cRXP_LOOT_Pylon Fragment|r (Fragments of the Pylons)
    .complete -96010,1
    .isOnQuest 96010
step
    .goto Desolace,50.42,86.65
    >>Talk to |cRXP_FRIENDLY_Centaur Pariah|r
    .accept 7067 >>Accept The Pariah's Instructions
    .target Centaur Pariah
step
    .goto Desolace,36.38,85.69
    >>At the Magram and Gelkis villages: Open |cRXP_PICK_Pylon Shard|r. Loot |cRXP_LOOT_Pylon Shard|r (Fragments of the Pylons)
    .complete -96010,2
    .isOnQuest 96010
step
    .goto Desolace,26.87,77.67
    >>Talk to |cRXP_FRIENDLY_Selendra|r
    .accept 7064 >>Accept Corruption of Earth and Seed (level 45)
    .target Selendra
step
    .goto Desolace,23.22,70.33
    >>Talk to |cRXP_FRIENDLY_Vark Battlescar|r in Shadowprey Village
    .accept 7029 >>Accept Vyletongue Corruption (level 41)
    .target Vark Battlescar
step
    .goto Desolace,31.90,63.80
    >>Talk to |cRXP_FRIENDLY_Cavindra|r
    .accept 7044 >>Accept Legends of Maraudon (level 41)
    .target Cavindra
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
    .accept 7068,1 >>Shadowshard Fragments
    .accept 7067,1 >>The Pariah's Instructions
    .accept 7028,1 >>Twisted Evils
    .accept 7029,1 >>Vyletongue Corruption
    .accept 7044,1 >>Legends of Maraudon
    .accept 96776,1 >>An'she's Radiance
    .accept 7064,1 >>Corruption of Earth and Seed
    *Next, outside the instance: Rot and Regret, Vyletongue Corruption, Shadowshard Fragments
    +I have all the quests for Maraudon
step
    .goto 2652,69.66,71.78
    >>Talk to |cRXP_FRIENDLY_Woodwyrd|r again (Rot and Regret)
    +Rot and Regret: part 2 done
    .target Woodwyrd
    .isOnQuest 93404
step
    .goto Desolace,33.22,65.67
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Shadowprey Village, Desolace|r
    >>Open |cRXP_PICK_Maraudon Orange Crystal Pool|r. Loot |cRXP_LOOT_Filled Cerulean Vial|r. You need |cRXP_LOOT_Coated Cerulean Vial|r for this, which the quest gives you (Vyletongue Corruption)
    +Vyletongue Corruption: part 2 done
    *Vyletongue Corruption: outside the instance, before you go in
    .use 17693
    .isOnQuest 7029
step
    .goto Desolace,28.13,55.59
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Shadowprey Village, Desolace|r
    >>Kill |cRXP_ENEMY_Shadowshard Smasher|r or |cRXP_ENEMY_Shadowshard Rumbler|r (elite, bring help). Loot 10 |cRXP_LOOT_Shadowshard Fragment|r (Shadowshard Fragments)
    *Shadowshard Fragments: outside the instance, before you go in
    .complete -7068,1
    .mob Shadowshard Smasher
    .mob Shadowshard Rumbler
    .isOnQuest 7068
step
    .goto Desolace,28.15,62.39
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Shadowprey Village, Desolace|r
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
    >>Nearest flight point: |cRXP_PICK_Shadowprey Village, Desolace|r
    >>|cRXP_WARN_Before you enter Maraudon: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 93404,1 >>Rot and Regret
    .accept 7068,1 >>Shadowshard Fragments
    .accept 7067,1 >>The Pariah's Instructions
    .accept 7028,1 >>Twisted Evils
    .accept 7029,1 >>Vyletongue Corruption
    .accept 7044,1 >>Legends of Maraudon
    .accept 96776,1 >>An'she's Radiance
    .accept 7064,1 >>Corruption of Earth and Seed
    *You get these inside: The Scepter of Celebras, Seed of Life
    +Ready to enter Maraudon
step
    #completewith inside1
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Along the way in Maraudon|r
    >>Open |cRXP_PICK_Earth Song Splash|r. Loot |cRXP_LOOT_Vial of Earth Song Water|r (Rot and Regret)
    >>Kill |cRXP_ENEMY_Cursed Centaur|r, |cRXP_ENEMY_Putridus Satyr|r or |cRXP_ENEMY_Putridus Trickster|r. Loot 25 |cRXP_LOOT_Theradric Crystal Carving|r (Twisted Evils)
    >>Go to |cRXP_PICK_Noxxious Scion|r and do what the quest asks, 8 times (Vyletongue Corruption)
    >>Use the |cRXP_LOOT_Amulet of Spirits|r on |cRXP_ENEMY_Spirit of Maraudos|r and |cRXP_ENEMY_Spirit of Veng|r in here and kill them too. Combine the five gems with it to get the |cRXP_LOOT_Amulet of Union|r (The Pariah's Instructions)
    >>Open |cRXP_PICK_Shard of Pure Light|r. Loot |cRXP_LOOT_An'she's Radiance|r (An'she's Radiance)
    .complete -93404,1
    .complete -93404,2
    .complete -7028,1
    .complete -7029,1
    .complete -7029,2
    .complete -7067,1
    .complete -96776,1
    .use 17693
    .use 17757
    .mob Cursed Centaur
    .mob Putridus Satyr
    .mob Putridus Trickster
    .target Noxxious Scion
    .isOnQuest 93404,7028,7029,7067,96776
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
    .complete -7064,1
    .mob Princess Theradras
    .isOnQuest 7064
step
    #label inside1
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Still inside Maraudon|r
    >>Talk to |cRXP_FRIENDLY_Zaetar's Spirit|r
    .accept 7066 >>Accept Seed of Life (level 45)
    .target Zaetar's Spirit
step
    .goto Desolace,29.10,62.50
    >>|cRXP_WARN_Before you leave Maraudon: get what is still missing|r
    >>Open |cRXP_PICK_Earth Song Splash|r. Loot |cRXP_LOOT_Vial of Earth Song Water|r (Rot and Regret)
    >>Kill |cRXP_ENEMY_Cursed Centaur|r, |cRXP_ENEMY_Putridus Satyr|r or |cRXP_ENEMY_Putridus Trickster|r. Loot 25 |cRXP_LOOT_Theradric Crystal Carving|r (Twisted Evils)
    >>Go to |cRXP_PICK_Noxxious Scion|r and do what the quest asks, 8 times (Vyletongue Corruption)
    >>Use the |cRXP_LOOT_Amulet of Spirits|r on |cRXP_ENEMY_Spirit of Maraudos|r and |cRXP_ENEMY_Spirit of Veng|r in here and kill them too. Combine the five gems with it to get the |cRXP_LOOT_Amulet of Union|r (The Pariah's Instructions)
    >>Open |cRXP_PICK_Shard of Pure Light|r. Loot |cRXP_LOOT_An'she's Radiance|r (An'she's Radiance)
    .complete -93404,1
    .complete -93404,2
    .complete -7028,1
    .complete -7029,1
    .complete -7029,2
    .complete -7067,1
    .complete -96776,1
    .use 17693
    .use 17757
    .mob Cursed Centaur
    .mob Putridus Satyr
    .mob Putridus Trickster
    .target Noxxious Scion
    .isOnQuest 93404,7028,7029,7067,96776
step
    .goto Desolace,23.22,70.33
    >>Talk to |cRXP_FRIENDLY_Vark Battlescar|r in Shadowprey Village
    .turnin -7029 >>Turn in Vyletongue Corruption
    .target Vark Battlescar
step
    .goto Desolace,26.87,77.67
    >>Talk to |cRXP_FRIENDLY_Selendra|r
    .turnin -7064 >>Turn in Corruption of Earth and Seed
    .target Selendra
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
    .goto Mulgore,32.63,24.20
    >>Next stop: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Olana Brighthoof|r
    .turnin -96776 >>Turn in An'she's Radiance
    .target Olana Brighthoof
step
    .goto Orgrimmar,39.16,86.27
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Uthel'nay|r in the Darkbriar Lodge
    .turnin -7068 >>Turn in Shadowshard Fragments
    .target Uthel'nay
step
    .goto Moonglade,36.18,41.79
    >>Next stop: |cRXP_PICK_Moonglade|r
    >>Nearest flight point: |cRXP_PICK_Nighthaven, Moonglade|r
    >>Talk to |cRXP_FRIENDLY_Keeper Remulos|r
    .turnin -7066 >>Turn in Seed of Life
    .target Keeper Remulos
step
    #label travel1
    .goto 2652,69.66,71.78
    >>Next stop: |cRXP_PICK_Shen'dralas|r
    >>Talk to |cRXP_FRIENDLY_Woodwyrd|r in the Forlorn Gardens
    .turnin -93404 >>Turn in Rot and Regret
    .target Woodwyrd
]])

-- Source: guides/horde/dungeons/40_ZulFarrak_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 31-40
<< Horde
#name 40 Zul'Farrak quests (H)
#displayname Zul'Farrak (from level 40)

step
    #completewith travel1
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto The Hinterlands,23.00,57.71
    >>Start in: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Revantusk Village, The Hinterlands|r
    >>|cRXP_WARN_The quests for Zul'Farrak, and those before them, open between level 40 and 45. This guide picks them all up before you go in, so at level 45 one trip does the most|r
    +Start collecting the quests
step
    .goto The Hinterlands,23.00,57.71
    >>Click |cRXP_PICK_Venom Bottle|r
    .accept 2933 >>Accept Venom Bottles
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r in Tarren Mill
    .turnin -2933 >>Turn in Venom Bottles
    .target Apothecary Lydon
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r in Tarren Mill
    .accept 2934 >>Accept Undamaged Venom Sac
    .target Apothecary Lydon
    .isQuestTurnedIn 2933
step << Rogue
    .goto Alterac Mountains,84.45,80.32
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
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
    .goto The Hinterlands,34.76,68.27
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Revantusk Village, The Hinterlands|r
    >>Kill |cRXP_ENEMY_Witherbark Broodguard|r. Loot |cRXP_LOOT_Undamaged Venom Sac|r (Undamaged Venom Sac)
    .complete -2934,1
    .mob Witherbark Broodguard
    .isOnQuest 2934
step
    .goto The Hinterlands,48.64,68.24
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Revantusk Village, The Hinterlands|r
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
    .goto Hillsbrad Foothills,61.44,19.06
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r in Tarren Mill
    .turnin -2934 >>Turn in Undamaged Venom Sac
    .target Apothecary Lydon
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r in Tarren Mill
    .accept 2935 >>Accept Consult Master Gadrin
    .target Apothecary Lydon
    .isQuestTurnedIn 2934
step
    #label travel1
    .goto Undercity,85.14,10.03
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Anastasia Hartwell|r
    .accept 2861 >>Accept Tabetha's Task
    .target Anastasia Hartwell
step << Mage
    #completewith travel2
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Mage
    #label travel2
    .goto Undercity,73.40,33.00
    >>Talk to |cRXP_FRIENDLY_Owen Thadd|r
    .accept 82084 >>Accept A Lesson in Literacy (level 42) << Mage
    .target Owen Thadd
step
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Tanaris,66.99,22.36
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .accept 3520 >>Accept Screecher Spirits
    .target Yeh'kinya
step
    .goto Feralas,58.19,57.76
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Camp Mojache, Feralas|r
    >>Go to |cRXP_PICK_Screecher Spirit|r and do what the quest asks, 3 times (Screecher Spirits)
    .complete -3520,1
    .use 10699
    .target Screecher Spirit
    .isOnQuest 3520
step
    .goto Mulgore,32.50,20.66
    >>Next stop: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Mazu'kon|r
    .accept 96775 >>Accept Zum'rah's Head (level 42)
    .target Mazu'kon
step
    .goto Durotar,55.95,74.72
    >>Next stop: |cRXP_PICK_Durotar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Master Gadrin|r in Sen'jin Village
    .turnin -2935 >>Turn in Consult Master Gadrin
    .target Master Gadrin
step
    .goto Durotar,55.95,74.72
    >>Talk to |cRXP_FRIENDLY_Master Gadrin|r in Sen'jin Village
    .accept 2936 >>Accept The Spider God
    .target Master Gadrin
    .isQuestTurnedIn 2935
step
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin -2861 >>Turn in Tabetha's Task
    .target Tabetha
step
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .accept 2846 >>Accept Tiara of the Deep
    .target Tabetha
step
    .goto Thousand Needles,78.14,77.12
    >>Next stop: |cRXP_PICK_Thousand Needles|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Wizzle Brassbolts|r in the Shimmering Flats
    .accept 2770 >>Accept Gahz'rilla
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
    .accept 3527 >>Accept The Prophecy of Mosh'aru
    .target Yeh'kinya
    .isQuestTurnedIn 3520
step
    .goto Tanaris,52.46,28.51
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r in Gadgetzan
    .accept 2768 >>Accept Divino-matic Rod
    .target Chief Engineer Bilgewhizzle
step
    .goto Tanaris,51.41,28.75
    >>Talk to |cRXP_FRIENDLY_Trenton Lighthammer|r in Gadgetzan
    .accept 3042 >>Accept Troll Temper
    .target Trenton Lighthammer
step
    #label travel3
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r in Gadgetzan
    .accept 2865 >>Accept Scarab Shells
    .target Tran'rek
step
    >>|cRXP_WARN_You now have every quest for Zul'Farrak that starts outside. If one isn't ticked, go back and get it|r
    .accept 2865,1 >>Scarab Shells
    .accept 2936,1 >>The Spider God
    .accept 3042,1 >>Troll Temper
    .accept 2846,1 >>Tiara of the Deep
    .accept 2768,1 >>Divino-matic Rod
    .accept 3527,1 >>The Prophecy of Mosh'aru
    .accept 2770,1 >>Gahz'rilla
    .accept 82084,1 >>A Lesson in Literacy << Mage
    .accept 96775,1 >>Zum'rah's Head
    .accept 80411,1 >>The Talisman of Kazdor << Rogue
    *Next, outside the instance: A Lesson in Literacy << Mage
    +I have all the quests for Zul'Farrak
step << Mage
    #completewith travel4
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Mage
    #label travel4
    .goto The Hinterlands,53.60,49.20
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Revantusk Village, The Hinterlands|r
    >>Kill |cRXP_ENEMY_Savage Owlbeast|r or |cRXP_ENEMY_Primitive Owlbeast|r. Loot |cRXP_LOOT_Pristine Owlbeast Quill|r (A Lesson in Literacy)
    .complete -82084,1
    .mob Savage Owlbeast
    .mob Primitive Owlbeast
    .isOnQuest 82084
step
    #completewith travel5
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    .goto Feralas,75.90,61.59
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Camp Mojache, Feralas|r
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
    .accept 2865,1 >>Scarab Shells
    .accept 2936,1 >>The Spider God
    .accept 3042,1 >>Troll Temper
    .accept 2846,1 >>Tiara of the Deep
    .accept 2768,1 >>Divino-matic Rod
    .accept 3527,1 >>The Prophecy of Mosh'aru
    .accept 2770,1 >>Gahz'rilla
    .accept 82084,1 >>A Lesson in Literacy << Mage
    .accept 96775,1 >>Zum'rah's Head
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
    >>Go to |cRXP_PICK_Tablet of Theka|r and do what the quest asks (The Spider God)
    >>Kill |cRXP_ENEMY_Theka the Martyr|r or |cRXP_ENEMY_Theka the Martyr Shapeshift|r. Loot |cRXP_LOOT_First Mosh'aru Tablet|r (The Prophecy of Mosh'aru)
    .complete -2936,1
    .complete -3527,1
    .mob Theka the Martyr
    .mob Theka the Martyr Shapeshift
    .isOnQuest 2936,3527
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Still inside Zul'Farrak|r
    >>Kill |cRXP_ENEMY_Witch Doctor Zum'rah|r. Loot |cRXP_LOOT_Zum'rah's Head|r (Zum'rah's Head)
    .complete -96775,1
    .mob Witch Doctor Zum'rah
    .isOnQuest 96775
step << Mage
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_Still inside Zul'Farrak|r
    >>Open |cRXP_PICK_Shallow Grave|r. Loot |cRXP_LOOT_Farraki Papyrus|r (A Lesson in Literacy)
    .complete -82084,3
    .isOnQuest 82084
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
    .goto Dustwallow Marsh,46.06,57.09
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin -2846 >>Turn in Tiara of the Deep
    .target Tabetha
step
    .goto Durotar,55.95,74.72
    >>Next stop: |cRXP_PICK_Durotar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Master Gadrin|r in Sen'jin Village
    .turnin -2936 >>Turn in The Spider God
    .target Master Gadrin
step
    #label travel5
    .goto Mulgore,32.50,20.66
    >>Next stop: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Mazu'kon|r
    .turnin -96775 >>Turn in Zum'rah's Head
    .target Mazu'kon
step << Rogue
    #completewith travel6
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Rogue
    #label travel6
    .goto Alterac Mountains,84.45,80.32
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Fahrad|r at Ravenholdt Manor, upstairs
    .turnin -80411 >>Turn in The Talisman of Kazdor << Rogue
    .target Fahrad
step << Mage
    #completewith travel7
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Mage
    #label travel7
    .goto Undercity,73.40,33.00
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Owen Thadd|r
    .turnin -82084 >>Turn in A Lesson in Literacy << Mage
    .target Owen Thadd
]])

-- Source: guides/horde/dungeons/42_The_Temple_of_AtalHakkar_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 41-50
<< Horde
#name 42 The Temple of Atal'Hakkar quests (H)
#displayname The Temple of Atal'Hakkar (from level 42)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Tanaris,66.99,22.36
    >>Start in: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>|cRXP_WARN_The quests for The Temple of Atal'Hakkar, and those before them, open between level 42 and 50. This guide picks them all up before you go in, so at level 50 one trip does the most|r
    +Start collecting the quests
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .accept 3520 >>Accept Screecher Spirits
    .target Yeh'kinya
step << Hunter
    .goto Thunder Bluff,57.30,89.79
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Holt Thunderhorn|r
    .accept 8151 >>Accept The Hunter's Charm (level 50) << Hunter
    .target Holt Thunderhorn
step << Shaman
    .goto Thunder Bluff,21.99,18.80
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Beram Skychaser|r
    .accept 8410 >>Accept Elemental Mastery (level 50) << Shaman
    .target Beram Skychaser
step
    .goto Feralas,74.42,43.36
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Camp Mojache, Feralas|r
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r at Camp Mojache
    .accept 3380 >>Accept The Sunken Temple (level 46)
    .target Witch Doctor Uzer'i
step
    .goto Feralas,58.19,57.76
    >>Go to |cRXP_PICK_Screecher Spirit|r and do what the quest asks, 3 times (Screecher Spirits)
    .complete -3520,1
    .use 10699
    .target Screecher Spirit
    .isOnQuest 3520
step
    .goto Un'Goro Crater,45.54,8.72
    >>Next stop: |cRXP_PICK_Un'Goro Crater|r
    >>Nearest flight point: |cRXP_PICK_Marshal's Refuge, Un'Goro Crater|r
    >>Talk to |cRXP_FRIENDLY_Larion|r at Marshal's Refuge
    .accept 4145 >>Accept Larion and Muigin (level 47)
    .target Larion
step
    .goto Un'Goro Crater,36.38,23.46
    >>Kill 5 |cRXP_ENEMY_Bloodpetal Trapper|r (Larion and Muigin)
    .complete -4145,2
    .mob Bloodpetal Trapper
    .isOnQuest 4145
step
    .goto Un'Goro Crater,44.59,27.01
    >>Kill 5 |cRXP_ENEMY_Bloodpetal Flayer|r (Larion and Muigin)
    .complete -4145,3
    .mob Bloodpetal Flayer
    .isOnQuest 4145
step << Druid
    .goto Un'Goro Crater,71.64,75.96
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
step << Druid
    .goto Un'Goro Crater,44.59,73.76
    >>Open |cRXP_PICK_Bloodpetal Sprout|r. Loot 8 |cRXP_LOOT_Bloodcap|r (Bloodpetal Poison)
    .complete -9052,2
    .isOnQuest 9052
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
step
    .goto Un'Goro Crater,59.90,36.61
    >>Kill 5 |cRXP_ENEMY_Bloodpetal Lasher|r (Larion and Muigin)
    >>Kill 5 |cRXP_ENEMY_Bloodpetal Thresher|r (Larion and Muigin)
    .complete -4145,1
    .complete -4145,4
    .mob Bloodpetal Lasher
    .mob Bloodpetal Thresher
    .isOnQuest 4145
step << Druid
    .goto Un'Goro Crater,57.26,23.68
    >>Go to |cRXP_PICK_Devilsaur|r and do what the quest asks (Toxic Test)
    .complete -9051,1
    .use 22432
    .target Devilsaur
    .isOnQuest 9051
step
    .goto Un'Goro Crater,45.54,8.72
    >>Talk to |cRXP_FRIENDLY_Larion|r at Marshal's Refuge
    .turnin -4145 >>Turn in Larion and Muigin
    .target Larion
step
    .goto Un'Goro Crater,45.54,8.72
    >>Talk to |cRXP_FRIENDLY_Larion|r at Marshal's Refuge
    .accept 4147 >>Accept Marvon's Workshop (level 47)
    .target Larion
    .isQuestTurnedIn 4145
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
    .turnin -3380 >>Turn in The Sunken Temple
    .target Marvon Rivetseeker
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .accept 3444 >>Accept The Stone Circle (level 46)
    .target Marvon Rivetseeker
    .isQuestTurnedIn 3380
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
    .goto Tanaris,66.99,22.36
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
    .goto The Barrens,62.45,38.73
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>Talk to |cRXP_FRIENDLY_Liv Rizzlefix|r in Ratchet
    .turnin -4147 >>Turn in Marvon's Workshop
    .target Liv Rizzlefix
step
    .goto The Barrens,62.45,38.73
    >>Talk to |cRXP_FRIENDLY_Liv Rizzlefix|r in Ratchet
    .accept 4146 >>Accept Zapper Fuel (level 47)
    .target Liv Rizzlefix
    .isQuestTurnedIn 4147
step
    #label travel1
    .goto The Barrens,62.50,38.54
    >>Next stop: |cRXP_PICK_The Barrens|r
    >>Nearest flight point: |cRXP_PICK_Ratchet, The Barrens|r
    >>In Marvon Rivetseeker's workshop in Ratchet: Open |cRXP_PICK_Marvon's Chest|r. Loot |cRXP_LOOT_Stone Circle|r (The Stone Circle)
    .complete -3444,1
    .isOnQuest 3444
step << Mage
    #completewith travel2
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    #label travel2
    .goto Azshara,29.25,40.21
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .accept 8251 >>Accept Magic Dust (level 50) << Mage
    .target Archmage Xylem
step << Hunter
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter
    .goto Azshara,42.40,42.62
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .turnin -8151 >>Turn in The Hunter's Charm << Hunter
    .target Ogtinc
step << Hunter
    #label travel3
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 8153 >>Accept Courser Antlers (level 50) << Hunter
    .target Ogtinc
    .isQuestTurnedIn 8151
step << Priest
    #completewith travel4
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Priest
    #label travel4
    .goto Azshara,42.40,42.62
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 8255 >>Accept Of Coursers We Know (level 50) << Priest
    .target Ogtinc
step << Hunter
    #completewith travel5
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter
    #label travel5
    .goto Azshara,48.04,82.53
    >>Kill |cRXP_ENEMY_Mosshoof Courser|r. Loot |cRXP_LOOT_Perfect Courser Antler|r (Courser Antlers)
    .complete -8153,1
    .mob Mosshoof Courser
    .isOnQuest 8153
step << Priest
    #completewith travel6
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Priest
    #label travel6
    .goto Azshara,48.04,82.53
    >>Kill |cRXP_ENEMY_Mosshoof Courser|r. Loot 4 |cRXP_LOOT_Healthy Courser Gland|r (Of Coursers We Know)
    .complete -8255,1
    .mob Mosshoof Courser
    .isOnQuest 8255
step << Warlock
    #completewith travel7
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    #label travel7
    .goto Orgrimmar,48.47,45.43
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Zevrost|r
    .accept 8419 >>Accept An Imp's Request (level 50) << Warlock
    .target Zevrost
step << Shaman
    #completewith travel8
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Shaman
    #label travel8
    .goto Ashenvale,49.80,71.10
    >>Next stop: |cRXP_PICK_Ashenvale|r
    >>Nearest flight point: |cRXP_PICK_Splintertree Post, Ashenvale|r
    >>Kill |cRXP_ENEMY_Befouled Water Elemental|r. Loot |cRXP_LOOT_Elemental Water|r (Elemental Mastery)
    .complete -8410,4
    .mob Befouled Water Elemental
    .isOnQuest 8410
step << Warlock
    #completewith travel9
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    .goto Felwood,36.90,66.85
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Bloodvenom Post, Felwood|r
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
    >>Nearest flight point: |cRXP_PICK_Bloodvenom Post, Felwood|r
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
    #label travel9
    .goto Felwood,47.84,26.45
    >>Kill |cRXP_ENEMY_Irontree Stomper|r or |cRXP_ENEMY_Irontree Wanderer|r. Loot 10 |cRXP_LOOT_Rotting Wood|r (The Wrong Stuff)
    .complete -8421,1
    .mob Irontree Stomper
    .mob Irontree Wanderer
    .isOnQuest 8421
step << Shaman
    #completewith travel10
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Shaman
    #label travel10
    .goto Felwood,42.46,41.17
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Bloodvenom Post, Felwood|r
    >>Kill |cRXP_ENEMY_Entropic Beast|r or |cRXP_ENEMY_Entropic Horror|r. Loot |cRXP_LOOT_Elemental Fire|r (Elemental Mastery)
    .complete -8410,2
    .mob Entropic Beast
    .mob Entropic Horror
    .isOnQuest 8410
step << Warlock
    #completewith travel11
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    .goto Felwood,41.36,45.02
    >>Talk to |cRXP_FRIENDLY_Impsy|r
    .turnin -8421 >>Turn in The Wrong Stuff << Warlock
    .target Impsy
step << Warlock
    #label travel11
    .goto Felwood,41.36,45.02
    >>Talk to |cRXP_FRIENDLY_Impsy|r
    .accept 8422 >>Accept Trolls of a Feather (level 50) << Warlock
    .target Impsy
    .isQuestTurnedIn 8421
step
    #completewith travel12
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Stonard, Swamp of Sorrows|r
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .accept 8423 >>Accept Warrior Kinship (level 50) << Warrior
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Stonard, Swamp of Sorrows|r
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r in Stonard, upstairs
    .accept 1424 >>Accept Pool of Tears
    .target Fel'zerul
step
    .goto Swamp of Sorrows,68.04,52.84
    >>Open |cRXP_PICK_Atal'ai Artifact|r. Loot 10 |cRXP_LOOT_Atal'ai Artifact|r (Pool of Tears)
    .complete -1424,1
    .isOnQuest 1424
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r in Stonard, upstairs
    .turnin -1424 >>Turn in Pool of Tears
    .target Fel'zerul
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r in Stonard, upstairs
    .accept 1429 >>Accept The Atal'ai Exile
    .target Fel'zerul
    .isQuestTurnedIn 1424
step
    .goto The Hinterlands,57.58,86.79
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Revantusk Village, The Hinterlands|r
    >>Open |cRXP_PICK_Ancient Egg|r. Loot |cRXP_LOOT_Ancient Egg|r (The Ancient Egg)
    .complete -4787,1
    .isOnQuest 4787
step
    .goto The Hinterlands,33.75,75.21
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Revantusk Village, The Hinterlands|r
    >>Talk to |cRXP_FRIENDLY_Atal'ai Exile|r
    .turnin -1429 >>Turn in The Atal'ai Exile
    .target Atal'ai Exile
step
    .goto The Hinterlands,33.75,75.21
    >>Talk to |cRXP_FRIENDLY_Atal'ai Exile|r
    .accept 1444 >>Accept Return to Fel'Zerul
    .target Atal'ai Exile
    .isQuestTurnedIn 1429
step
    #label travel12
    .goto The Hinterlands,33.75,75.21
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Revantusk Village, The Hinterlands|r
    >>Talk to |cRXP_FRIENDLY_Atal'ai Exile|r
    .accept 1446 >>Accept Jammal'an the Prophet
    .target Atal'ai Exile
step << Shaman
    #completewith travel13
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Shaman
    .goto Alterac Mountains,23.31,54.14
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Kill |cRXP_ENEMY_Elemental Slave|r. Loot |cRXP_LOOT_Elemental Earth|r (Elemental Mastery)
    .complete -8410,3
    .mob Elemental Slave
    .isOnQuest 8410
step << Shaman
    .goto Alterac Mountains,80.32,62.14
    >>Kill |cRXP_ENEMY_Cyclonian|r (elite, bring help). Loot |cRXP_LOOT_Elemental Air|r (Elemental Mastery)
    .complete -8410,1
    .mob Cyclonian
    .isOnQuest 8410
step << Shaman
    .goto Alterac Mountains,80.50,66.92
    >>Talk to |cRXP_FRIENDLY_Bath'rah the Windwatcher|r
    .turnin -8410 >>Turn in Elemental Mastery << Shaman
    .target Bath'rah the Windwatcher
step << Shaman
    .goto Alterac Mountains,80.50,66.92
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Bath'rah the Windwatcher|r
    .accept 8412 >>Accept Spirit Totem (level 50) << Shaman
    .target Bath'rah the Windwatcher
    .isQuestTurnedIn 8410,8411
step << Shaman
    .goto Western Plaguelands,63.73,49.75
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Kill |cRXP_ENEMY_Plague Lurker|r. Loot |cRXP_LOOT_Bloodshot Spider Eye|r (Spirit Totem)
    >>Kill |cRXP_ENEMY_Diseased Grizzly|r. Loot |cRXP_LOOT_Thick Black Claw|r (Spirit Totem)
    .complete -8412,1
    .complete -8412,2
    .mob Plague Lurker
    .mob Diseased Grizzly
    .isOnQuest 8412
step << Shaman
    .goto Alterac Mountains,80.50,66.92
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Bath'rah the Windwatcher|r
    .turnin -8412 >>Turn in Spirit Totem << Shaman
    .target Bath'rah the Windwatcher
step << Shaman
    #label travel13
    .goto Alterac Mountains,80.50,66.92
    >>Talk to |cRXP_FRIENDLY_Bath'rah the Windwatcher|r
    .accept 8413 >>Accept Da Voodoo (level 50) << Shaman
    .target Bath'rah the Windwatcher
    .isQuestTurnedIn 8412
step << Rogue
    #completewith travel14
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Rogue
    #label travel14
    .goto Alterac Mountains,86.02,78.88
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Lord Jorach Ravenholdt|r at Ravenholdt Manor, upstairs
    .accept 8234 >>Accept Sealed Azure Bag (level 50) << Rogue
    .target Lord Jorach Ravenholdt
step
    #completewith travel15
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Tanaris,52.71,45.92
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin -3444 >>Turn in The Stone Circle
    .target Marvon Rivetseeker
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .accept 3446 >>Accept Into the Depths (level 46)
    .accept 3447 >>Accept Secret of the Circle (level 46)
    .target Marvon Rivetseeker
    .isQuestTurnedIn 3444
step
    .goto Tanaris,66.99,22.36
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .turnin -4787 >>Turn in The Ancient Egg
    .target Yeh'kinya
step
    #label travel15
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r in Steamwheedle Port
    .accept 3528 >>Accept The God Hakkar
    .target Yeh'kinya
    .isQuestTurnedIn 4787
step << Mage
    #completewith travel16
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    #label travel16
    .goto Azshara,58.02,28.18
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
    >>Kill |cRXP_ENEMY_Blood Elf Reclaimer|r or |cRXP_ENEMY_Blood Elf Surveyor|r. Loot 10 |cRXP_LOOT_Glittering Dust|r (Magic Dust)
    .complete -8251,1
    .mob Blood Elf Reclaimer
    .mob Blood Elf Surveyor
    .isOnQuest 8251
step << Rogue
    #completewith travel17
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Rogue
    #label travel17
    .goto Azshara,47.58,30.33
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
    >>Kill |cRXP_ENEMY_Blackmaw Shaman|r or |cRXP_ENEMY_Timbermaw Shaman|r. Loot |cRXP_LOOT_Sealed Azure Bag|r (Sealed Azure Bag)
    .complete -8234,1
    .mob Blackmaw Shaman
    .mob Timbermaw Shaman
    .isOnQuest 8234
step << Hunter/Priest
    #completewith travel18
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter/Priest
    #label travel18
    .goto Azshara,42.40,42.62
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .turnin -8153 >>Turn in Courser Antlers << Hunter
    .turnin -8255 >>Turn in Of Coursers We Know << Priest
    .target Ogtinc
step << Hunter
    #completewith travel19
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter
    #label travel19
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 8231 >>Accept Wavethrashing (level 50) << Hunter
    .target Ogtinc
    .isQuestTurnedIn 8153
step << Priest
    #completewith travel20
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Priest
    #label travel20
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 8256 >>Accept The Ichor of Undeath (level 50) << Priest
    .target Ogtinc
    .isQuestTurnedIn 8255
step << Mage/Rogue
    #completewith travel21
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage/Rogue
    #label travel21
    .goto Azshara,29.25,40.21
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .turnin -8234 >>Turn in Sealed Azure Bag << Rogue
    .turnin -8251 >>Turn in Magic Dust << Mage
    .target Archmage Xylem
step << Rogue
    #completewith travel22
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Rogue
    #label travel22
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .accept 8235 >>Accept Encoded Fragments (level 50) << Rogue
    .target Archmage Xylem
    .isQuestTurnedIn 8234
step << Mage
    #completewith travel23
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    #label travel23
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .accept 8252 >>Accept The Siren's Coral (level 50) << Mage
    .target Archmage Xylem
    .isQuestTurnedIn 8251
step << Priest
    #completewith travel24
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Priest
    #label travel24
    .goto Azshara,16.57,69.40
    >>Kill |cRXP_ENEMY_Highborne Apparition|r or |cRXP_ENEMY_Highborne Lichling|r. Loot |cRXP_LOOT_Ichor of Undeath|r (The Ichor of Undeath)
    .complete -8256,1
    .mob Highborne Apparition
    .mob Highborne Lichling
    .isOnQuest 8256
step << Hunter
    #completewith travel25
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter
    #label travel25
    .goto Azshara,85.54,11.69
    >>Kill |cRXP_ENEMY_Young Wavethrasher|r. Loot 6 |cRXP_LOOT_Wavethrasher Scales|r (Wavethrashing)
    .complete -8231,1
    .mob Young Wavethrasher
    .isOnQuest 8231
step << Rogue
    #completewith travel26
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Rogue
    #label travel26
    .goto Azshara,69.16,27.22
    >>Kill |cRXP_ENEMY_Forest Ooze|r. Loot 10 |cRXP_LOOT_Encoded Fragment|r (Encoded Fragments)
    .complete -8235,1
    .mob Forest Ooze
    .isOnQuest 8235
step << Hunter/Priest
    #completewith travel27
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter/Priest
    #label travel27
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .turnin -8231 >>Turn in Wavethrashing << Hunter
    .turnin -8256 >>Turn in The Ichor of Undeath << Priest
    .target Ogtinc
step << Hunter
    #completewith travel28
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Hunter
    #label travel28
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 8232 >>Accept The Green Drake (level 50) << Hunter
    .target Ogtinc
    .isQuestTurnedIn 8231
step << Priest
    #completewith travel29
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Priest
    #label travel29
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 8257 >>Accept Blood of Morphaz (level 50) << Priest
    .target Ogtinc
    .isQuestTurnedIn 8256
step << Mage
    #completewith travel30
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    #label travel30
    .goto Azshara,38.12,53.04
    >>Kill |cRXP_ENEMY_Spitelash Siren|r. Loot 6 |cRXP_LOOT_Enchanted Coral|r (The Siren's Coral)
    .complete -8252,1
    .mob Spitelash Siren
    .isOnQuest 8252
step << Mage/Rogue
    #completewith travel31
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage/Rogue
    #label travel31
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .turnin -8235 >>Turn in Encoded Fragments << Rogue
    .turnin -8252 >>Turn in The Siren's Coral << Mage
    .target Archmage Xylem
step << Rogue
    #completewith travel32
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Rogue
    #label travel32
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .accept 8236 >>Accept The Azure Key (level 50) << Rogue
    .target Archmage Xylem
    .isQuestTurnedIn 8235
step << Mage
    #completewith travel33
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Mage
    #label travel33
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .accept 8253 >>Accept Destroy Morphaz (level 50) << Mage
    .target Archmage Xylem
    .isQuestTurnedIn 8252
step
    #completewith travel34
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warrior
    .goto Blasted Lands,51.40,38.60
    >>Next stop: |cRXP_PICK_Blasted Lands|r
    >>Nearest flight point: |cRXP_PICK_Stonard, Swamp of Sorrows|r
    >>Kill 7 |cRXP_ENEMY_Helboar|r (Warrior Kinship)
    .complete -8423,1
    .mob Helboar
    .isOnQuest 8423
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Stonard, Swamp of Sorrows|r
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
    >>Nearest flight point: |cRXP_PICK_Stonard, Swamp of Sorrows|r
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
    >>Nearest flight point: |cRXP_PICK_Stonard, Swamp of Sorrows|r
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
    .goto Swamp of Sorrows,47.93,54.78
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Stonard, Swamp of Sorrows|r
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r in Stonard, upstairs
    .turnin -1444 >>Turn in Return to Fel'Zerul
    .target Fel'zerul
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r in Stonard, upstairs
    .accept 1445 >>Accept The Temple of Atal'Hakkar
    .target Fel'zerul
    .isQuestTurnedIn 1444
step
    .goto Swamp of Sorrows,69.90,53.50
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Stonard, Swamp of Sorrows|r
    >>|cRXP_WARN_Before you enter The Temple of Atal'Hakkar: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 1445,1 >>The Temple of Atal'Hakkar
    .accept 1446,1 >>Jammal'an the Prophet
    .accept 3528,1 >>The God Hakkar
    .accept 3446,1 >>Into the Depths
    .accept 3447,1 >>Secret of the Circle
    .accept 4146,1 >>Zapper Fuel
    .accept 8232,1 >>The Green Drake << Hunter
    .accept 8236,1 >>The Azure Key << Rogue
    .accept 8253,1 >>Destroy Morphaz << Mage
    .accept 8257,1 >>Blood of Morphaz << Priest
    .accept 8413,1 >>Da Voodoo << Shaman
    .accept 8422,1 >>Trolls of a Feather << Warlock
    .accept 8425,1 >>Voodoo Feathers << Warrior
    .accept 9053,1 >>A Better Ingredient << Druid
    *You get these inside: The Essence of Eranikus
    +Ready to enter The Temple of Atal'Hakkar
step
    #completewith inside1
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Along the way in The Temple of Atal'Hakkar|r
    >>Kill |cRXP_ENEMY_Cursed Atal'ai|r, |cRXP_ENEMY_Atal'ai Warrior|r or |cRXP_ENEMY_Atal'ai Witch Doctor|r. Loot 20 |cRXP_LOOT_Fetish of Hakkar|r (The Temple of Atal'Hakkar)
    >>Kill |cRXP_ENEMY_Murk Worm|r, |cRXP_ENEMY_Saturated Ooze|r or |cRXP_ENEMY_Deep Lurker|r. Loot 5 |cRXP_LOOT_Atal'ai Haze|r (Zapper Fuel)
    .complete -1445,1
    .complete -4146,1
    .mob Cursed Atal'ai
    .mob Atal'ai Warrior
    .mob Atal'ai Witch Doctor
    .mob Murk Worm
    .mob Saturated Ooze
    .mob Deep Lurker
    .isOnQuest 1445,4146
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
step << Shaman
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Still inside The Temple of Atal'Hakkar|r
    >>Kill |cRXP_ENEMY_Gasher|r or |cRXP_ENEMY_Zul'Lor|r. Loot |cRXP_LOOT_Amber Voodoo Feather|r (Da Voodoo)
    >>Kill |cRXP_ENEMY_Hukku|r or |cRXP_ENEMY_Mijan|r. Loot |cRXP_LOOT_Blue Voodoo Feather|r (Da Voodoo)
    >>Kill |cRXP_ENEMY_Zolo|r or |cRXP_ENEMY_Loro|r. Loot |cRXP_LOOT_Green Voodoo Feather|r (Da Voodoo)
    .complete -8413,1
    .complete -8413,2
    .complete -8413,3
    .mob Gasher
    .mob Zul'Lor
    .mob Hukku
    .mob Mijan
    .mob Zolo
    .mob Loro
    .isOnQuest 8413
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
    >>Kill |cRXP_ENEMY_Cursed Atal'ai|r, |cRXP_ENEMY_Atal'ai Warrior|r or |cRXP_ENEMY_Atal'ai Witch Doctor|r. Loot 20 |cRXP_LOOT_Fetish of Hakkar|r (The Temple of Atal'Hakkar)
    >>Kill |cRXP_ENEMY_Murk Worm|r, |cRXP_ENEMY_Saturated Ooze|r or |cRXP_ENEMY_Deep Lurker|r. Loot 5 |cRXP_LOOT_Atal'ai Haze|r (Zapper Fuel)
    .complete -1445,1
    .complete -4146,1
    .mob Cursed Atal'ai
    .mob Atal'ai Warrior
    .mob Atal'ai Witch Doctor
    .mob Murk Worm
    .mob Saturated Ooze
    .mob Deep Lurker
    .isOnQuest 1445,4146
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r in Stonard, upstairs
    .turnin -1445 >>Turn in The Temple of Atal'Hakkar
    .target Fel'zerul
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin -8425 >>Turn in Voodoo Feathers << Warrior
    .target Fallen Hero of the Horde
step
    #label travel34
    .goto The Hinterlands,33.75,75.21
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Revantusk Village, The Hinterlands|r
    >>Talk to |cRXP_FRIENDLY_Atal'ai Exile|r
    .turnin -1446 >>Turn in Jammal'an the Prophet
    .target Atal'ai Exile
step << Rogue
    #completewith travel35
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Rogue
    #label travel35
    .goto Alterac Mountains,86.02,78.88
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Lord Jorach Ravenholdt|r at Ravenholdt Manor, upstairs
    .turnin -8236 >>Turn in The Azure Key << Rogue
    .target Lord Jorach Ravenholdt
step << Shaman
    #completewith travel36
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Shaman
    #label travel36
    .goto Alterac Mountains,80.50,66.92
    >>Next stop: |cRXP_PICK_Alterac Mountains|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Bath'rah the Windwatcher|r
    .turnin -8413 >>Turn in Da Voodoo << Shaman
    .target Bath'rah the Windwatcher
step
    #completewith travel37
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    .goto Felwood,41.36,45.02
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Bloodvenom Post, Felwood|r
    >>Talk to |cRXP_FRIENDLY_Impsy|r
    .turnin -8422 >>Turn in Trolls of a Feather << Warlock
    .target Impsy
step << Priest
    .goto Felwood,51.21,82.11
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Bloodvenom Post, Felwood|r
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r in the Emerald Sanctuary
    .turnin -8257 >>Turn in Blood of Morphaz << Priest
    .target Greta Mosshoof
step << Mage
    .goto Azshara,29.25,40.21
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .turnin -8253 >>Turn in Destroy Morphaz << Mage
    .target Archmage Xylem
step << Hunter
    .goto Azshara,42.40,42.62
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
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
    #label travel37
    .goto Un'Goro Crater,45.54,8.72
    >>Next stop: |cRXP_PICK_Un'Goro Crater|r
    >>Nearest flight point: |cRXP_PICK_Marshal's Refuge, Un'Goro Crater|r
    >>Talk to |cRXP_FRIENDLY_Larion|r at Marshal's Refuge
    .turnin -4146 >>Turn in Zapper Fuel
    .target Larion
]])

-- Source: guides/horde/dungeons/47_Blackmaw_Hold_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 41-50
<< Horde
#name 47 Blackmaw Hold quests (H)
#displayname Blackmaw Hold (from level 47)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    #label travel1
    .goto Azshara,42.40,42.62
    >>Start in: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
    >>|cRXP_WARN_The quests for Blackmaw Hold, and those before them, open between level 47 and 55. This guide picks them all up before you go in, so at level 55 one trip does the most|r
    +Start collecting the quests
step << Paladin
    #completewith travel2
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    #label travel2
    .goto Tirisfal Glades,17.58,67.60
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Knight of Mourning|r
    .accept 99187 >>Accept The Reliquary of Tyr (level 50) << Paladin
    .target Knight of Mourning
step
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Azshara,42.40,42.62
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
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
    .goto Azshara,22.56,51.42
    >>Talk to |cRXP_FRIENDLY_Jediga|r in Valormok
    .accept 92346 >>Accept Beneath Nordrassil
    .target Jediga
step
    .goto Thunder Bluff,75.65,31.61
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .turnin -92346 >>Turn in Beneath Nordrassil
    .target Nara Wildmane
step
    .goto Thunder Bluff,75.65,31.61
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .accept 92343 >>Accept Get to the Roots of It
    .target Nara Wildmane
    .isQuestTurnedIn 92346
step
    .goto Mulgore,33.40,22.58
    >>Next stop: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Muln Earthfury|r on Skywatcher Plateau
    .accept 97198 >>Accept Blackmaw Magic (level 52)
    .target Muln Earthfury
step
    .goto Felwood,65.18,2.68
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Bloodvenom Post, Felwood|r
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
    .goto Azshara,66.75,18.80
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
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
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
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
    .accept 92343,1 >>Get to the Roots of It
    .accept 92069,1 >>Claws That Rend, Tusks that Gore
    .accept 92066,1 >>The Twin Bears
    .accept 92070,1 >>A Lost Memento
    .accept 92065,1 >>Blackmaw Reclamation
    .accept 99187,1 >>The Reliquary of Tyr << Paladin
    .accept 97198,1 >>Blackmaw Magic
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
    .accept 92343,1 >>Get to the Roots of It
    .accept 92069,1 >>Claws That Rend, Tusks that Gore
    .accept 92066,1 >>The Twin Bears
    .accept 92070,1 >>A Lost Memento
    .accept 92065,1 >>Blackmaw Reclamation
    .accept 99187,1 >>The Reliquary of Tyr << Paladin
    .accept 97198,1 >>Blackmaw Magic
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
    .complete -92343,1
    .isOnQuest 92066,92343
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
    .complete -97198,1
    .mob Elder Shaman Bloodmane
    .isOnQuest 97198
step << Paladin
    .goto Azshara,38.58,33.22
    >>|cRXP_WARN_Still inside Blackmaw Hold|r
    >>Kill |cRXP_ENEMY_Elder Shaman Bloodmane|r. Loot |cRXP_LOOT_Reliquary of Tyr|r (The Reliquary of Tyr)
    .complete -99187,1
    .mob Elder Shaman Bloodmane
    .isOnQuest 99187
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
    .complete -92343,1
    .isOnQuest 92066,92343
step
    .goto Azshara,41.31,20.10
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Nok|r at Ursolan
    .turnin -92066 >>Turn in The Twin Bears
    .target Lorekeeper Nok
step
    .goto Azshara,43.17,18.09
    >>Talk to |cRXP_FRIENDLY_Unele|r
    .turnin -92070 >>Turn in A Lost Memento
    .target Unele
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r at Ursolan
    .turnin -92065 >>Turn in Blackmaw Reclamation
    .target Gatekeeper Rageroar
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r at the Ruins of Eldarath
    .turnin -97327 >>Turn in Blackmaw Pouches
    .target Ekkal
step
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .turnin -92069 >>Turn in Claws That Rend, Tusks that Gore
    .target Ogtinc
step
    .goto Thunder Bluff,75.65,31.61
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .turnin -92343 >>Turn in Get to the Roots of It
    .target Nara Wildmane
step
    #label travel3
    .goto Mulgore,33.40,22.58
    >>Next stop: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Muln Earthfury|r on Skywatcher Plateau
    .turnin -97198 >>Turn in Blackmaw Magic
    .target Muln Earthfury
step << Paladin
    #completewith travel4
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    #label travel4
    .goto Tirisfal Glades,17.58,67.60
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Knight of Mourning|r
    .turnin -99187 >>Turn in The Reliquary of Tyr << Paladin
    .target Knight of Mourning
]])

-- Source: guides/horde/dungeons/47_Blackrock_Depths_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 41-50
<< Horde
#name 47 Blackrock Depths quests (H)
#displayname Blackrock Depths (from level 47)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Mulgore,33.35,22.54
    >>Start in: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>|cRXP_WARN_The quests for Blackrock Depths, and those before them, open between level 47 and 52. This guide picks them all up before you go in, so at level 52 one trip does the most|r
    *Bring 4 Gromsblood for The Love Potion
    +Start collecting the quests
step
    #label travel1
    .goto Mulgore,33.35,22.54
    >>Talk to |cRXP_FRIENDLY_Alaana Stormwalker|r on Skywatcher Plateau
    .accept 97197 >>Accept Fragment of the Firelands
    .target Alaana Stormwalker
step
    #completewith travel2
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Badlands,3.33,48.26
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Thunderheart|r in Kargath
    .accept 3906 >>Accept Disharmony of Flame (level 48)
    .target Thunderheart
step
    .goto Badlands,3.02,47.81
    >>Talk to |cRXP_FRIENDLY_Hierophant Theodora Mulvadania|r in Kargath
    .accept 4061 >>Accept The Rise of the Machines (level 52)
    .target Hierophant Theodora Mulvadania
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
    .goto Searing Gorge,34.80,85.30
    >>At the quarry in Blackrock Mountain: Kill |cRXP_ENEMY_Overmaster Pyron|r (elite, bring help) (Disharmony of Flame)
    .complete -3906,1
    .mob Overmaster Pyron
    .isOnQuest 3906
step
    .goto Burning Steppes,28.96,28.93
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>He is a ghost: you only see him while you are dead. Die close by and talk to him before you go back to your body
    >>Talk to |cRXP_FRIENDLY_Franclorn Forgewright|r
    .accept 3801 >>Accept Dark Iron Legacy (level 48)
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
    .accept 3802 >>Accept Dark Iron Legacy (level 48)
    .target Franclorn Forgewright
    .isQuestTurnedIn 3801
step
    .goto Burning Steppes,62.77,34.99
    >>Kill |cRXP_ENEMY_War Reaver|r or |cRXP_ENEMY_Greater Obsidian Elemental|r. Loot 10 |cRXP_LOOT_Fractured Elemental Shard|r (The Rise of the Machines)
    .complete -4061,1
    .mob War Reaver
    .mob Greater Obsidian Elemental
    .isOnQuest 4061
step
    .goto Burning Steppes,66.06,21.95
    >>Talk to |cRXP_FRIENDLY_Yuka Screwspigot|r
    .accept 4136 >>Accept Ribbly Screwspigot (level 48)
    .target Yuka Screwspigot
step
    .goto Burning Steppes,65.15,23.91
    >>Talk to |cRXP_FRIENDLY_Maxwort Uberglint|r at Flame Crest
    .accept 4123 >>Accept The Heart of the Mountain (level 50)
    .target Maxwort Uberglint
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
    .goto Badlands,3.33,48.26
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Thunderheart|r in Kargath
    .turnin -3906 >>Turn in Disharmony of Flame
    .target Thunderheart
step
    .goto Badlands,3.33,48.26
    >>Talk to |cRXP_FRIENDLY_Thunderheart|r in Kargath
    .accept 3907 >>Accept Disharmony of Fire (level 48)
    .target Thunderheart
    .isQuestTurnedIn 3906
step
    .goto Badlands,2.90,47.76
    >>Talk to |cRXP_FRIENDLY_Shadowmage Vivian Lagrave|r in Kargath
    .accept 7201 >>Accept The Last Element (level 48)
    .target Shadowmage Vivian Lagrave
    .isQuestTurnedIn 3906
step
    .goto Badlands,2.90,47.76
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Shadowmage Vivian Lagrave|r in Kargath
    .accept 4134 >>Accept Lost Thunderbrew Recipe (level 50)
    .target Shadowmage Vivian Lagrave
step
    .goto Badlands,3.02,47.81
    >>Talk to |cRXP_FRIENDLY_Hierophant Theodora Mulvadania|r in Kargath
    .turnin -4061 >>Turn in The Rise of the Machines
    .target Hierophant Theodora Mulvadania
step
    .goto Badlands,3.02,47.81
    >>Talk to |cRXP_FRIENDLY_Hierophant Theodora Mulvadania|r in Kargath
    .accept 4062 >>Accept The Rise of the Machines (level 52)
    .target Hierophant Theodora Mulvadania
    .isQuestTurnedIn 4061
step
    .goto Badlands,3.74,47.43
    >>Click |cRXP_PICK_WANTED|r
    .accept 4081 >>Accept KILL ON SIGHT: Dark Iron Dwarves (level 48)
step
    .goto Badlands,5.96,47.73
    >>Talk to |cRXP_FRIENDLY_Galamav the Marksman|r in Kargath, at the top of the tower
    .accept 3981 >>Accept Commander Gor'shak (level 48)
    .target Galamav the Marksman
    .isQuestTurnedIn 3906
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin -4062 >>Turn in The Rise of the Machines
    .target Lotwil Veriatus
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .accept 4063 >>Accept The Rise of the Machines (level 52)
    .target Lotwil Veriatus
    .isQuestTurnedIn 4062
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Depths: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 97197,1 >>Fragment of the Firelands
    .accept 3802,1 >>Dark Iron Legacy
    .accept 3981,1 >>Commander Gor'shak
    .accept 4081,1 >>KILL ON SIGHT: Dark Iron Dwarves
    .accept 4136,1 >>Ribbly Screwspigot
    .accept 7201,1 >>The Last Element
    .accept 3907,1 >>Disharmony of Fire
    .accept 4123,1 >>The Heart of the Mountain
    .accept 4134,1 >>Lost Thunderbrew Recipe
    .accept 4024,1 >>A Taste of Flame
    .accept 4063,1 >>The Rise of the Machines
    *You get these inside: What Is Going On?, Ever After, The Love Potion
    +Ready to enter Blackrock Depths
step
    #completewith inside5
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Along the way in Blackrock Depths|r
    >>Kill |cRXP_ENEMY_Warbringer Construct|r, |cRXP_ENEMY_Ragereaver Golem|r or |cRXP_ENEMY_Wrath Hammer Construct|r. Loot 10 |cRXP_LOOT_Intact Elemental Core|r (The Rise of the Machines)
    >>Kill 15 |cRXP_ENEMY_Anvilrage Guardsman|r (KILL ON SIGHT: Dark Iron Dwarves)
    >>Kill 10 |cRXP_ENEMY_Anvilrage Warden|r (KILL ON SIGHT: Dark Iron Dwarves)
    >>Kill 5 |cRXP_ENEMY_Anvilrage Footman|r (KILL ON SIGHT: Dark Iron Dwarves)
    >>Kill |cRXP_ENEMY_Molten War Golem|r, |cRXP_ENEMY_Ragereaver Golem|r or |cRXP_ENEMY_Warbringer Construct|r. Loot 10 |cRXP_LOOT_Essence of the Elements|r (The Last Element)
    .complete -4063,2
    .complete -4081,1
    .complete -4081,2
    .complete -4081,3
    .complete -7201,1
    .mob Warbringer Construct
    .mob Ragereaver Golem
    .mob Wrath Hammer Construct
    .mob Anvilrage Guardsman
    .mob Anvilrage Warden
    .mob Anvilrage Footman
    .mob Molten War Golem
    .isOnQuest 4063,4081,7201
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
    >>Talk to |cRXP_FRIENDLY_Commander Gor'shak|r
    .turnin -3981 >>Turn in Commander Gor'shak
    .target Commander Gor'shak
step
    #label inside1
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Commander Gor'shak|r
    .accept 3982 >>Accept What Is Going On? (level 48)
    .target Commander Gor'shak
    .isQuestTurnedIn 3981
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Commander Gor'shak|r again (What Is Going On?)
    .complete -3982,1
    .target Commander Gor'shak
    .isOnQuest 3982
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Commander Gor'shak|r
    .turnin -3982 >>Turn in What Is Going On?
    .target Commander Gor'shak
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Commander Gor'shak|r
    .accept 4001 >>Accept What Is Going On? (level 48)
    .target Commander Gor'shak
    .isQuestTurnedIn 3982
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Kharan Mighthammer|r or do what the quest asks there (What Is Going On?)
    .complete -4001,1
    .target Kharan Mighthammer
    .isOnQuest 4001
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
    >>Kill |cRXP_ENEMY_Lord Incendius|r (Disharmony of Fire)
    >>Kill |cRXP_ENEMY_Lord Incendius|r. Loot |cRXP_LOOT_Tablet of Kurniya|r (Disharmony of Fire)
    .complete -3907,1
    .complete -3907,2
    .mob Lord Incendius
    .isOnQuest 3907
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
    >>Kill |cRXP_ENEMY_Golem Lord Argelmach|r. Loot |cRXP_LOOT_Head of Argelmach|r (The Rise of the Machines)
    .complete -4063,1
    .mob Golem Lord Argelmach
    .isOnQuest 4063
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_Hurley Blackbreath|r or |cRXP_ENEMY_Blackbreath Crony|r. Loot |cRXP_LOOT_Lost Thunderbrew Recipe|r (Lost Thunderbrew Recipe)
    .complete -4134,1
    .mob Hurley Blackbreath
    .mob Blackbreath Crony
    .isOnQuest 4134
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Mistress Nagmara|r
    .accept 4201 >>Accept The Love Potion (level 50)
    .target Mistress Nagmara
step
    #completewith inside4
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>To leave the Grim Guzzler by the back door, buy |cRXP_LOOT_Dark Iron Ale Mugs|r at the bar and give them to Private Rocknot until |cRXP_ENEMY_Phalanx|r breaks it open, or do Mistress Nagmara's quest for a love potion and she opens it
    +Done
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_Ribbly Screwspigot|r. Loot |cRXP_LOOT_Ribbly's Head|r (Ribbly Screwspigot)
    .complete -4136,1
    .mob Ribbly Screwspigot
    .isOnQuest 4136
step
    #completewith inside4
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>In the Lyceum, kill the two |cRXP_ENEMY_Shadowforge Flame Keepers|r, loot a |cRXP_LOOT_Shadowforge Torch|r from each and light both braziers: that opens the way to |cRXP_ENEMY_Magmus|r and the Emperor
    .itemcount 11885,<1
    .collect 11885,1
step
    #label inside4
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Kill |cRXP_ENEMY_Magmus|r. Loot |cRXP_LOOT_Fragment of the Firelands|r (Fragment of the Firelands)
    .complete -97197,1
    .mob Magmus
    .isOnQuest 97197
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Rugged Traveler|r
    .accept 82062 >>Accept Ever After (level 48)
    .target Rugged Traveler
step
    #label inside5
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Rugged Traveler|r
    .turnin -82062 >>Turn in Ever After
    .target Rugged Traveler
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Before you leave Blackrock Depths: get what is still missing|r
    >>Kill |cRXP_ENEMY_Warbringer Construct|r, |cRXP_ENEMY_Ragereaver Golem|r or |cRXP_ENEMY_Wrath Hammer Construct|r. Loot 10 |cRXP_LOOT_Intact Elemental Core|r (The Rise of the Machines)
    >>Kill 15 |cRXP_ENEMY_Anvilrage Guardsman|r (KILL ON SIGHT: Dark Iron Dwarves)
    >>Kill 10 |cRXP_ENEMY_Anvilrage Warden|r (KILL ON SIGHT: Dark Iron Dwarves)
    >>Kill 5 |cRXP_ENEMY_Anvilrage Footman|r (KILL ON SIGHT: Dark Iron Dwarves)
    >>Kill |cRXP_ENEMY_Molten War Golem|r, |cRXP_ENEMY_Ragereaver Golem|r or |cRXP_ENEMY_Warbringer Construct|r. Loot 10 |cRXP_LOOT_Essence of the Elements|r (The Last Element)
    .complete -4063,2
    .complete -4081,1
    .complete -4081,2
    .complete -4081,3
    .complete -7201,1
    .mob Warbringer Construct
    .mob Ragereaver Golem
    .mob Wrath Hammer Construct
    .mob Anvilrage Guardsman
    .mob Anvilrage Warden
    .mob Anvilrage Footman
    .mob Molten War Golem
    .isOnQuest 4063,4081,7201
step
    .goto Badlands,2.90,47.76
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Bring 4 |cRXP_LOOT_Gromsblood|r: from the auction house, a vendor or a profession (The Love Potion)
    *The arrow points to your next stop
    .complete -4201,1
    .isOnQuest 4201
step
    .goto Badlands,2.90,47.76
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Shadowmage Vivian Lagrave|r in Kargath
    .turnin -7201 >>Turn in The Last Element
    .turnin -4134 >>Turn in Lost Thunderbrew Recipe
    .target Shadowmage Vivian Lagrave
step
    .goto Badlands,5.81,47.52
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Warlord Goretooth|r in Kargath, at the top of the tower
    .turnin -4081 >>Turn in KILL ON SIGHT: Dark Iron Dwarves
    .target Warlord Goretooth
step
    #label travel2
    .goto Badlands,3.94,46.73
    >>Click |cRXP_PICK_KILL ON SIGHT|r
    .accept 4082 >>Accept KILL ON SIGHT: High Ranking Dark Iron Officials (level 50)
    .isQuestTurnedIn 4081
step
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Azshara,50.04,81.70
    >>Next stop: |cRXP_PICK_Azshara|r
    >>Nearest flight point: |cRXP_PICK_Valormok, Azshara|r
    >>Kill |cRXP_ENEMY_Cliff Thunderer|r, |cRXP_ENEMY_Cliff Breaker|r or |cRXP_ENEMY_Cliff Walker|r (elite, bring help). Loot 10 |cRXP_LOOT_Giant Silver Vein|r (The Love Potion)
    .complete -4201,2
    .mob Cliff Thunderer
    .mob Cliff Breaker
    .mob Cliff Walker
    .isOnQuest 4201
step
    .goto Orgrimmar,31.73,37.82
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -4001 >>Turn in What Is Going On?
    .target Thrall
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 4002 >>Accept The Eastern Kingdoms (level 48)
    .target Thrall
    .isQuestTurnedIn 4001
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -4002 >>Turn in The Eastern Kingdoms
    .target Thrall
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 4003 >>Accept The Royal Rescue (level 48)
    .target Thrall
    .isQuestTurnedIn 4002
step
    .goto Mulgore,33.35,22.54
    >>Next stop: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Alaana Stormwalker|r on Skywatcher Plateau
    .turnin -97197 >>Turn in Fragment of the Firelands
    .target Alaana Stormwalker
step
    #label travel3
    .goto Un'Goro Crater,31.96,49.63
    >>Next stop: |cRXP_PICK_Un'Goro Crater|r
    >>Nearest flight point: |cRXP_PICK_Marshal's Refuge, Un'Goro Crater|r
    >>Open |cRXP_PICK_Golakka Crater|r. Loot |cRXP_LOOT_Nagmara's Filled Vial|r. You need |cRXP_LOOT_Nagmara's Vial|r for this, which the quest gives you (The Love Potion)
    .complete -4201,3
    .use 11412
    .isOnQuest 4201
step
    #completewith travel4
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Depths: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 4003,1 >>The Royal Rescue
    .accept 4082,1 >>KILL ON SIGHT: High Ranking Dark Iron Officials
    .accept 4201,1 >>The Love Potion
    *You get these inside: The Princess Saved?
    +Ready to enter Blackrock Depths
step
    #completewith inside8
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Along the way in Blackrock Depths|r
    >>Kill 10 |cRXP_ENEMY_Anvilrage Medic|r (KILL ON SIGHT: High Ranking Dark Iron Officials)
    >>Kill 10 |cRXP_ENEMY_Anvilrage Soldier|r (KILL ON SIGHT: High Ranking Dark Iron Officials)
    >>Kill 10 |cRXP_ENEMY_Anvilrage Officer|r (KILL ON SIGHT: High Ranking Dark Iron Officials)
    .complete -4082,1
    .complete -4082,2
    .complete -4082,3
    .mob Anvilrage Medic
    .mob Anvilrage Soldier
    .mob Anvilrage Officer
    .isOnQuest 4082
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
    >>|cRXP_WARN_Enter Blackrock Depths with a group|r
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
    >>Kill |cRXP_ENEMY_Emperor Dagran Thaurissan|r (The Royal Rescue)
    .complete -4003,1
    .mob Emperor Dagran Thaurissan
    .isOnQuest 4003
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Princess Moira Bronzebeard|r
    .turnin -4003 >>Turn in The Royal Rescue
    .target Princess Moira Bronzebeard
step
    #label inside8
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Depths|r
    >>Talk to |cRXP_FRIENDLY_Princess Moira Bronzebeard|r
    .accept 4004 >>Accept The Princess Saved? (level 48)
    .target Princess Moira Bronzebeard
    .isQuestTurnedIn 4003
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Before you leave Blackrock Depths: get what is still missing|r
    >>Kill 10 |cRXP_ENEMY_Anvilrage Medic|r (KILL ON SIGHT: High Ranking Dark Iron Officials)
    >>Kill 10 |cRXP_ENEMY_Anvilrage Soldier|r (KILL ON SIGHT: High Ranking Dark Iron Officials)
    >>Kill 10 |cRXP_ENEMY_Anvilrage Officer|r (KILL ON SIGHT: High Ranking Dark Iron Officials)
    .complete -4082,1
    .complete -4082,2
    .complete -4082,3
    .mob Anvilrage Medic
    .mob Anvilrage Soldier
    .mob Anvilrage Officer
    .isOnQuest 4082
step
    .goto Badlands,3.33,48.26
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Thunderheart|r in Kargath
    .turnin -3907 >>Turn in Disharmony of Fire
    .target Thunderheart
step
    .goto Badlands,5.81,47.52
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Warlord Goretooth|r in Kargath, at the top of the tower
    .turnin -4082 >>Turn in KILL ON SIGHT: High Ranking Dark Iron Officials
    .target Warlord Goretooth
step
    .goto Badlands,5.88,47.63
    >>Talk to |cRXP_FRIENDLY_Lexlort|r in Kargath, at the top of the tower
    .accept 4122 >>Accept Grark Lorkrub (level 52)
    .target Lexlort
    .isQuestTurnedIn 4082
step
    .goto Badlands,25.95,44.87
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin -4063 >>Turn in The Rise of the Machines
    .target Lotwil Veriatus
step
    .goto Burning Steppes,95.09,31.56
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Cyrus Therepentous|r
    .turnin -4024 >>Turn in A Taste of Flame
    .target Cyrus Therepentous
step
    .goto Burning Steppes,66.06,21.95
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Yuka Screwspigot|r
    .turnin -4136 >>Turn in Ribbly Screwspigot
    .target Yuka Screwspigot
step
    .goto Burning Steppes,65.15,23.91
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Maxwort Uberglint|r at Flame Crest
    .turnin -4123 >>Turn in The Heart of the Mountain
    .target Maxwort Uberglint
step
    .goto Burning Steppes,40.20,34.24
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Grark Lorkrub|r
    .turnin -4122 >>Turn in Grark Lorkrub
    .target Grark Lorkrub
step
    .goto Burning Steppes,40.20,34.24
    >>Talk to |cRXP_FRIENDLY_Grark Lorkrub|r
    .accept 4121 >>Accept Precarious Predicament (level 52)
    .target Grark Lorkrub
    .isQuestTurnedIn 4122
step
    .goto Burning Steppes,25.73,27.10
    >>Prisoner Transport (Precarious Predicament)
    .complete -4121,1
    .complete -4121,2
    .isOnQuest 4121
step
    .goto Badlands,5.88,47.63
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Lexlort|r in Kargath, at the top of the tower
    .turnin -4121 >>Turn in Precarious Predicament
    .target Lexlort
step
    .goto Badlands,5.81,47.52
    >>Talk to |cRXP_FRIENDLY_Warlord Goretooth|r in Kargath, at the top of the tower
    .accept 4132 >>Accept Operation: Death to Angerforge (level 52)
    .target Warlord Goretooth
    .isQuestTurnedIn 4121
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Depths: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 4132,1 >>Operation: Death to Angerforge
    +Ready to enter Blackrock Depths
step
    #completewith inside9
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Depths|r
    >>The gates to the inner city open with the |cRXP_LOOT_Shadowforge Key|r (Dark Iron Legacy), or with a high Lockpicking skill. One in the group is enough
    .itemcount 11000,<1
    .collect 11000,1
step
    #label inside9
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Depths with a group|r
    >>Kill |cRXP_ENEMY_General Angerforge|r (Operation: Death to Angerforge)
    .complete -4132,1
    .mob General Angerforge
    .isOnQuest 4132
step
    #label travel4
    .goto Badlands,5.81,47.52
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Warlord Goretooth|r in Kargath, at the top of the tower
    .turnin -4132 >>Turn in Operation: Death to Angerforge
    .target Warlord Goretooth
step
    #completewith travel5
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    #label travel5
    .goto Orgrimmar,31.73,37.82
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -4004 >>Turn in The Princess Saved?
    .target Thrall
]])

-- Source: guides/horde/dungeons/48_Alcaz_Prison_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 41-50
<< Horde
#name 48 Alcaz Prison quests (H)
#displayname Alcaz Prison (from level 48)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Dustwallow Marsh,35.21,30.66
    >>Start in: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Nazeer Bloodpike|r in Brackenwall Village
    .accept 95284 >>Accept The Elite of the Elite
    .target Nazeer Bloodpike
step
    .goto Dustwallow Marsh,70.30,18.85
    >>Talk to |cRXP_FRIENDLY_Sergeant Ulka|r
    .turnin -95284 >>Turn in The Elite of the Elite
    .target Sergeant Ulka
step
    .goto Dustwallow Marsh,70.30,18.85
    >>Talk to |cRXP_FRIENDLY_Sergeant Ulka|r
    .accept 95285 >>Accept Right Place, Wrong Time
    .target Sergeant Ulka
    .isQuestTurnedIn 95284
step
    .goto Dustwallow Marsh,70.30,18.85
    >>Talk to |cRXP_FRIENDLY_Sergeant Ulka|r again (Right Place, Wrong Time)
    .complete -95285,1
    .target Sergeant Ulka
    .isOnQuest 95285
step
    .goto Dustwallow Marsh,70.30,18.85
    >>Talk to |cRXP_FRIENDLY_Sergeant Ulka|r
    .turnin -95285 >>Turn in Right Place, Wrong Time
    .target Sergeant Ulka
step
    .goto Dustwallow Marsh,70.30,18.85
    >>Talk to |cRXP_FRIENDLY_Sergeant Ulka|r
    .accept 95309 >>Accept No Orc Left Behind
    .accept 96332 >>Accept A Little Payback
    .accept 96334 >>Accept Blood Red Bandanas
    .target Sergeant Ulka
    .isQuestTurnedIn 95285
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Before you enter Alcaz Prison: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 95309,1 >>No Orc Left Behind
    .accept 96332,1 >>A Little Payback
    .accept 96334,1 >>Blood Red Bandanas
    *You get these inside: The Honor of the Kor'kron, Thrall Needs to Know, The Man in the Iron Chains, More Valuable Than Gold, Bad News for Folkar
    +Ready to enter Alcaz Prison
step
    #completewith inside2
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Along the way in Alcaz Prison|r
    >>Kill 15 |cRXP_ENEMY_Strashaz Soldier|r (A Little Payback)
    >>Kill 8 |cRXP_ENEMY_Strashaz Enchantress|r (A Little Payback)
    >>Kill |cRXP_ENEMY_Alcaz Chaplain|r, |cRXP_ENEMY_Defias Truthfinder|r or |cRXP_ENEMY_Defias Mercenary|r. Loot 8 |cRXP_LOOT_Blood Red Bandana|r (Blood Red Bandanas)
    *A Little Payback has more parts after this
    .complete -96334,1
    .mob Strashaz Soldier
    .mob Strashaz Enchantress
    .mob Alcaz Chaplain
    .mob Defias Truthfinder
    .mob Defias Mercenary
    .isOnQuest 96332,96334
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
    .accept 96335 >>Accept The Man in the Iron Chains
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
    >>Kill |cRXP_ENEMY_Tidemistress Ca'zass|r. Loot |cRXP_LOOT_Ca'zass's Head|r (A Little Payback)
    +A Little Payback: part 3 done
    .mob Tidemistress Ca'zass
    .isOnQuest 96332
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Kill |cRXP_ENEMY_Katerina the Cleaner|r (No Orc Left Behind)
    .complete -95309,1
    .mob Katerina the Cleaner
    .isOnQuest 95309
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Talk to |cRXP_FRIENDLY_Commander Folkar|r
    .turnin -95309 >>Turn in No Orc Left Behind
    .target Commander Folkar
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Talk to |cRXP_FRIENDLY_Commander Folkar|r
    .accept 95454 >>Accept The Honor of the Kor'kron
    .target Commander Folkar
    .isQuestTurnedIn 95309
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Kill |cRXP_ENEMY_Blazeroar|r (The Honor of the Kor'kron)
    +The Honor of the Kor'kron: part 1 done
    .mob Blazeroar
    .isOnQuest 95454
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Go to |cRXP_PICK_Perfumed Note|r and do what the quest asks (The Honor of the Kor'kron)
    .complete -95454,1
    .complete -95454,2
    .isOnQuest 95454
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Click |cRXP_PICK_Perfumed Note|r
    .turnin -95454 >>Turn in The Honor of the Kor'kron
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Click |cRXP_PICK_Perfumed Note|r
    .accept 96369 >>Accept Bad News for Folkar
    .isQuestTurnedIn 95454
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Talk to |cRXP_FRIENDLY_Commander Folkar|r
    .turnin -96369 >>Turn in Bad News for Folkar
    .target Commander Folkar
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Talk to |cRXP_FRIENDLY_Mason Connery|r
    .turnin -96335 >>Turn in The Man in the Iron Chains
    .target Mason Connery
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Talk to |cRXP_FRIENDLY_Mason Connery|r
    .accept 96337 >>Accept More Valuable Than Gold
    .target Mason Connery
    .isQuestTurnedIn 96335
step
    #label inside2
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Still inside Alcaz Prison|r
    >>Talk to |cRXP_FRIENDLY_Commander Folkar|r
    .accept 95483 >>Accept Thrall Needs to Know
    .target Commander Folkar
    .isQuestTurnedIn 96369
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_Before you leave Alcaz Prison: get what is still missing|r
    >>Kill 15 |cRXP_ENEMY_Strashaz Soldier|r (A Little Payback)
    >>Kill 8 |cRXP_ENEMY_Strashaz Enchantress|r (A Little Payback)
    >>Kill |cRXP_ENEMY_Alcaz Chaplain|r, |cRXP_ENEMY_Defias Truthfinder|r or |cRXP_ENEMY_Defias Mercenary|r. Loot 8 |cRXP_LOOT_Blood Red Bandana|r (Blood Red Bandanas)
    *A Little Payback also needs Tidemistress Ca'zass
    .complete -96332,1
    .complete -96332,2
    .complete -96332,3
    .complete -96334,1
    .mob Strashaz Soldier
    .mob Strashaz Enchantress
    .mob Alcaz Chaplain
    .mob Defias Truthfinder
    .mob Defias Mercenary
    .isOnQuest 96332,96334
step
    #label travel1
    .goto Dustwallow Marsh,70.30,18.85
    >>Talk to |cRXP_FRIENDLY_Sergeant Ulka|r
    .turnin -96332 >>Turn in A Little Payback
    .target Sergeant Ulka
step
    #completewith travel2
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Westfall,43.37,67.83
    >>Next stop: |cRXP_PICK_Westfall|r
    >>Nearest flight point: |cRXP_PICK_Grom'gol, Stranglethorn Vale|r
    >>Go to |cRXP_PICK_Loose Floorboard|r and do what the quest asks (More Valuable Than Gold)
    .complete -96337,1
    .use 274077
    .isOnQuest 96337
step
    #label travel2
    .goto Westfall,43.42,67.88
    >>Click |cRXP_PICK_Connery's Trunk|r
    .turnin -96337 >>Turn in More Valuable Than Gold
step
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Orgrimmar,34.28,39.35
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Eitrigg|r
    .turnin -96334 >>Turn in Blood Red Bandanas
    .target Eitrigg
step
    .goto Orgrimmar,31.73,37.82
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -95483 >>Turn in Thrall Needs to Know
    .target Thrall
step
    .goto Orgrimmar,32.30,35.75
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Nazgrel|r
    .accept 96376 >>Accept State Secrets
    .target Nazgrel
    .isQuestTurnedIn 96337
step
    .goto Orgrimmar,32.30,35.75
    >>You already carry |cRXP_LOOT_Document Box|r (State Secrets)
    *The arrow points to your next stop
    .complete -96376,1
    .isOnQuest 96376
step
    #label travel3
    .goto Orgrimmar,32.30,35.75
    >>Talk to |cRXP_FRIENDLY_Nazgrel|r
    .turnin -96376 >>Turn in State Secrets
    .target Nazgrel
]])

-- Source: guides/horde/dungeons/50_Blackrock_Spire_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 41-50
<< Horde
#name 50 Blackrock Spire quests (H)
#displayname Blackrock Spire (from level 50)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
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
    >>Nearest flight point: |cRXP_PICK_Camp Mojache, Feralas|r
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
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    #label travel2
    .goto The Hinterlands,57.58,86.79
    >>Next stop: |cRXP_PICK_The Hinterlands|r
    >>Nearest flight point: |cRXP_PICK_Revantusk Village, The Hinterlands|r
    >>Open |cRXP_PICK_Ancient Egg|r. Loot |cRXP_LOOT_Ancient Egg|r (The Ancient Egg)
    .complete -4787,1
    .isOnQuest 4787
step
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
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
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Burning Steppes,65.24,24.00
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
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
    .goto Swamp of Sorrows,69.90,53.50
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Stonard, Swamp of Sorrows|r
    >>|cRXP_WARN_Before you enter The Temple of Atal'Hakkar: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 3528,1 >>The God Hakkar
    +Ready to enter The Temple of Atal'Hakkar
step
    #label travel4
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Enter The Temple of Atal'Hakkar with a group|r
    >>Use the |cRXP_LOOT_Egg of Hakkar|r in the Sanctum of the Fallen God. Kill the |cRXP_ENEMY_Hakkari Bloodkeepers|r and put out the four Eternal Flames with their |cRXP_LOOT_Hakkari Blood|r. Then kill the |cRXP_ENEMY_Avatar of Hakkar|r and use his |cRXP_LOOT_Essence of Hakkar|r on the egg (The God Hakkar)
    .complete -3528,1
    .use 10465
    .isOnQuest 3528
step
    #completewith travel5
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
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
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    #label travel6
    .goto Eastern Plaguelands,63.43,7.84
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Open |cRXP_PICK_Third Mosh'aru Tablet|r. Loot |cRXP_LOOT_Third Mosh'aru Tablet|r (The Lost Tablets of Mosh'aru)
    >>Open |cRXP_PICK_Fourth Mosh'aru Tablet|r. Loot |cRXP_LOOT_Fourth Mosh'aru Tablet|r (The Lost Tablets of Mosh'aru)
    .complete -5065,1
    .complete -5065,2
    .isOnQuest 5065
step
    #completewith travel7
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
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
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Badlands,5.96,47.73
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Galamav the Marksman|r in Kargath, at the top of the tower
    .accept 4724 >>Accept The Pack Mistress (level 55)
    .target Galamav the Marksman
step
    .goto Badlands,5.88,47.63
    >>Talk to |cRXP_FRIENDLY_Lexlort|r in Kargath, at the top of the tower
    .accept 4981 >>Accept Operative Bijou (level 55)
    .target Lexlort
step
    .goto Badlands,5.81,47.52
    >>Talk to |cRXP_FRIENDLY_Warlord Goretooth|r in Kargath, at the top of the tower
    .accept 4903 >>Accept Warlord's Command (level 55)
    .target Warlord Goretooth
step
    .goto Badlands,2.90,47.76
    >>Talk to |cRXP_FRIENDLY_Shadowmage Vivian Lagrave|r in Kargath
    .accept 4768 >>Accept The Darkstone Tablet (level 57)
    .target Shadowmage Vivian Lagrave
step
    .goto Burning Steppes,65.89,21.92
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Kibler|r
    .accept 4862 >>Accept En-Ay-Es-Tee-Why (level 55)
    .accept 4729 >>Accept Kibler's Exotic Pets (level 55)
    .target Kibler
step
    .goto Burning Steppes,65.01,23.76
    >>Talk to |cRXP_FRIENDLY_Ragged John|r at Flame Crest
    .accept 4866 >>Accept Mother's Milk (level 55)
    .target Ragged John
step
    .goto Burning Steppes,65.24,24.00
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
    .accept 4724,1 >>The Pack Mistress
    .accept 4729,1 >>Kibler's Exotic Pets
    .accept 4862,1 >>En-Ay-Es-Tee-Why
    .accept 4981,1 >>Operative Bijou
    .accept 4866,1 >>Mother's Milk
    .accept 4903,1 >>Warlord's Command
    .accept 4734,1 >>Egg Freezing
    .accept 4768,1 >>The Darkstone Tablet
    .accept 98969,1 >>The Eyes of the Spire << Warrior/Shaman/Warlock
    .accept 98970,1 >>The Eyes of the Spire << Hunter/Mage/Druid
    .accept 98974,1 >>The Eyes of the Spire << Paladin/Rogue/Priest
    *You get these inside: Bijou's Belongings, Bijou's Reconnaissance Report, Urok Doomhowl, Pip Quickwit, At Your Service!, Seal of Ascension, The Matron Protectorate
    +Ready to enter Blackrock Spire
step
    #completewith inside3
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Along the way in Blackrock Spire|r
    >>Go to |cRXP_PICK_Rookery Egg|r and do what the quest asks (Egg Freezing)
    >>Use |cRXP_LOOT_Empty Worg Pup Cage|r on |cRXP_ENEMY_Bloodaxe Worg Pup|r to get |cRXP_LOOT_Caged Worg Pup|r (Kibler's Exotic Pets)
    >>Open |cRXP_PICK_Spire Spider Egg|r. Loot 15 |cRXP_LOOT_Spire Spider Egg|r (En-Ay-Es-Tee-Why)
    >>Open |cRXP_PICK_Inconspicuous Documents|r. Loot |cRXP_LOOT_Important Blackrock Documents|r (Warlord's Command)
    *Warlord's Command has more parts after this
    .complete -4734,1
    .complete -4729,1
    .complete -4862,1
    .use 12286
    .use 12262
    .target Bloodaxe Worg Pup
    .isOnQuest 4734,4729,4862,4903
step << Shaman/Warlock/Warrior
    #completewith inside4
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Along the way in Blackrock Spire|r
    >>Get |cRXP_LOOT_Corrupted Helm of the Harbinger|r. Check the quest log for where (The Eyes of the Spire)
    .complete -98969,1
    .isOnQuest 98969
step << Druid/Hunter/Mage
    #completewith inside5
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Along the way in Blackrock Spire|r
    >>Get |cRXP_LOOT_Corrupted Helm of the Warden|r. Check the quest log for where (The Eyes of the Spire)
    .complete -98970,3
    .isOnQuest 98970
step << Paladin/Priest/Rogue
    #completewith inside6
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Along the way in Blackrock Spire|r
    >>Get |cRXP_LOOT_Corrupted Helm of the Sentinel|r. Check the quest log for where (The Eyes of the Spire)
    .complete -98974,1
    .isOnQuest 98974
step
    #completewith inside1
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
    #completewith inside1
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
    >>Kill |cRXP_ENEMY_Highlord Omokk|r (Warlord's Command)
    +Warlord's Command: part 2 done
    .mob Highlord Omokk
    .isOnQuest 4903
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
    .turnin -4981 >>Turn in Operative Bijou
    .target Bijou
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Talk to |cRXP_FRIENDLY_Bijou|r
    .accept 4982 >>Accept Bijou's Belongings (level 55)
    .target Bijou
    .isQuestTurnedIn 4981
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
    >>Kill |cRXP_ENEMY_War Master Voone|r (Warlord's Command)
    +Warlord's Command: part 3 done
    .mob War Master Voone
    .isOnQuest 4903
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
    .complete -4982,1
    .isOnQuest 4982
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Talk to |cRXP_FRIENDLY_Bijou|r
    .turnin -4982 >>Turn in Bijou's Belongings
    .target Bijou
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Talk to |cRXP_FRIENDLY_Bijou|r
    .accept 4983 >>Accept Bijou's Reconnaissance Report (level 55)
    .target Bijou
    .isQuestTurnedIn 4982
step
    #label inside1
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
    >>Kill |cRXP_ENEMY_Halycon|r (The Pack Mistress)
    .complete -4724,1
    .mob Halycon
    .isOnQuest 4724
step
    #completewith inside2
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Spire|r
    >>The door to the upper part opens with a |cRXP_LOOT_Seal of Ascension|r, from the quests of the same name. One in the group is enough
    .itemcount 12344,<1
    .collect 12344,1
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
    >>Kill |cRXP_ENEMY_Overlord Wyrmthalak|r (Warlord's Command)
    +Warlord's Command: part 1 done
    .mob Overlord Wyrmthalak
    .isOnQuest 4903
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
    #label inside2
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Open |cRXP_PICK_Darkstone Tablet|r. Loot |cRXP_LOOT_Darkstone Tablet|r (The Darkstone Tablet)
    .complete -4768,1
    .isOnQuest 4768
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
    #label inside3
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Talk to |cRXP_FRIENDLY_Pip Quickwit|r
    .accept 5047 >>Accept Pip Quickwit, At Your Service! (level 55)
    .target Pip Quickwit
step << Shaman/Warlock/Warrior
    #label inside4
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_General Drakkisath|r. Loot |cRXP_LOOT_Eye of Drakkisath|r (The Eyes of the Spire)
    .complete -98969,3
    .mob General Drakkisath
    .isOnQuest 98969
step << Druid/Hunter/Mage
    #label inside5
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_General Drakkisath|r. Loot |cRXP_LOOT_Eye of Drakkisath|r (The Eyes of the Spire)
    .complete -98970,2
    .mob General Drakkisath
    .isOnQuest 98970
step << Paladin/Priest/Rogue
    #label inside6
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
    >>Go to |cRXP_PICK_Rookery Egg|r and do what the quest asks (Egg Freezing)
    >>Use |cRXP_LOOT_Empty Worg Pup Cage|r on |cRXP_ENEMY_Bloodaxe Worg Pup|r to get |cRXP_LOOT_Caged Worg Pup|r (Kibler's Exotic Pets)
    >>Open |cRXP_PICK_Spire Spider Egg|r. Loot 15 |cRXP_LOOT_Spire Spider Egg|r (En-Ay-Es-Tee-Why)
    >>Open |cRXP_PICK_Inconspicuous Documents|r. Loot |cRXP_LOOT_Important Blackrock Documents|r (Warlord's Command)
    *Warlord's Command also needs Highlord Omokk, War Master Voone, Overlord Wyrmthalak
    .complete -4734,1
    .complete -4729,1
    .complete -4862,1
    .complete -4903,1
    .complete -4903,2
    .complete -4903,3
    .complete -4903,4
    .use 12286
    .use 12262
    .target Bloodaxe Worg Pup
    .isOnQuest 4734,4729,4862,4903
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Let Mother Smolderweb poison you, then go straight to Ragged John while the poison lasts (Mother's Milk)
    +Done, going there now
    .isOnQuest 4866
step
    .goto Burning Steppes,65.01,23.76
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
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
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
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
    .goto Burning Steppes,65.89,21.92
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Kibler|r
    .turnin -4862 >>Turn in En-Ay-Es-Tee-Why
    .turnin -4729 >>Turn in Kibler's Exotic Pets
    .target Kibler
step
    .goto Badlands,5.96,47.73
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Galamav the Marksman|r in Kargath, at the top of the tower
    .turnin -4724 >>Turn in The Pack Mistress
    .target Galamav the Marksman
step
    .goto Badlands,5.88,47.63
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Lexlort|r in Kargath, at the top of the tower
    .turnin -4983 >>Turn in Bijou's Reconnaissance Report
    .target Lexlort
step
    .goto Badlands,5.81,47.52
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Warlord Goretooth|r in Kargath, at the top of the tower
    .turnin -4903 >>Turn in Warlord's Command
    .target Warlord Goretooth
step
    .goto Badlands,5.81,47.52
    >>Talk to |cRXP_FRIENDLY_Warlord Goretooth|r in Kargath, at the top of the tower
    .accept 4941 >>Accept Eitrigg's Wisdom (level 55)
    .target Warlord Goretooth
    .isQuestTurnedIn 4903
step
    #label travel8
    .goto Badlands,2.90,47.76
    >>Next stop: |cRXP_PICK_Badlands|r
    >>Nearest flight point: |cRXP_PICK_Kargath, Badlands|r
    >>Talk to |cRXP_FRIENDLY_Shadowmage Vivian Lagrave|r in Kargath
    .turnin -4768 >>Turn in The Darkstone Tablet
    .target Shadowmage Vivian Lagrave
step
    #completewith travel9
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Dustwallow Marsh,56.37,87.83
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
    >>Open |cRXP_PICK_Forged Seal of Ascension|r. Loot |cRXP_LOOT_Forged Seal of Ascension|r (Seal of Ascension)
    .complete -4743,1
    .isOnQuest 4743
step
    .goto Orgrimmar,34.28,39.35
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Eitrigg|r or do what the quest asks there (Eitrigg's Wisdom)
    .complete -4941,1
    .target Eitrigg
    .isOnQuest 4941
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -4941 >>Turn in Eitrigg's Wisdom
    .target Thrall
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 4974 >>Accept For The Horde! (level 55)
    .target Thrall
    .isQuestTurnedIn 4941
step
    .goto Winterspring,54.55,51.20
    >>Next stop: |cRXP_PICK_Winterspring|r
    >>Nearest flight point: |cRXP_PICK_Everlook, Winterspring|r
    >>Talk to |cRXP_FRIENDLY_Haleh|r at the top of the mountain of Mazthoril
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
    #label travel9
    .goto Winterspring,60.99,38.78
    >>Next stop: |cRXP_PICK_Winterspring|r
    >>Nearest flight point: |cRXP_PICK_Everlook, Winterspring|r
    >>Talk to |cRXP_FRIENDLY_Malyfous Darkhammer|r in Everlook, in or next to the inn
    .turnin -5047 >>Turn in Pip Quickwit, At Your Service!
    .target Malyfous Darkhammer
step
    #completewith travel10
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Western Plaguelands,39.37,66.78
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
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
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Spire: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 4974,1 >>For The Horde!
    .accept 4735,1 >>Egg Collection
    .accept 4743,1 >>Seal of Ascension
    .accept 5166,1 >>Breastplate of the Chromatic Flight
    .accept 5167,1 >>Legplates of the Chromatic Defier
    +Ready to enter Blackrock Spire
step
    #completewith inside8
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
    #completewith inside7
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Spire|r
    >>The door to the upper part opens with a |cRXP_LOOT_Seal of Ascension|r, from the quests of the same name. One in the group is enough
    .itemcount 12344,<1
    .collect 12344,1
step
    #label inside7
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Gyth|r. Loot |cRXP_LOOT_Chromatic Carapace|r (Breastplate of the Chromatic Flight, Legplates of the Chromatic Defier)
    .complete -5166,1
    .complete -5167,1
    .mob Gyth
    .isOnQuest 5166,5167
step
    #label inside8
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Still inside Blackrock Spire|r
    >>Kill |cRXP_ENEMY_Warchief Rend Blackhand|r. Loot |cRXP_LOOT_Head of Rend Blackhand|r (For The Horde!)
    .complete -4974,1
    .mob Warchief Rend Blackhand
    .isOnQuest 4974
step
    #label travel10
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
    #completewith travel11
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Orgrimmar,31.73,37.82
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -4974 >>Turn in For The Horde!
    .target Thrall
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 6566 >>Accept What the Wind Carries (level 55)
    .target Thrall
    .isQuestTurnedIn 4974
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r again (What the Wind Carries)
    .complete -6566,1
    .target Thrall
    .isOnQuest 6566
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -6566 >>Turn in What the Wind Carries
    .target Thrall
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 6567 >>Accept The Champion of the Horde (level 55)
    .target Thrall
    .isQuestTurnedIn 6566
step
    .goto Desolace,55.31,68.51
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Shadowprey Village, Desolace|r
    >>Talk to |cRXP_FRIENDLY_Rexxar|r
    .turnin -6567 >>Turn in The Champion of the Horde
    .target Rexxar
step
    #label travel11
    .goto Desolace,55.31,68.51
    >>Talk to |cRXP_FRIENDLY_Rexxar|r
    .accept 6568 >>Accept The Testament of Rexxar (level 55)
    .target Rexxar
    .isQuestTurnedIn 6567
step
    #completewith travel12
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Western Plaguelands,50.79,77.85
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Myranda the Hag|r
    .turnin -6568 >>Turn in The Testament of Rexxar
    .target Myranda the Hag
step
    .goto Western Plaguelands,50.79,77.85
    >>Talk to |cRXP_FRIENDLY_Myranda the Hag|r
    .accept 6569 >>Accept Oculus Illusions (level 55)
    .target Myranda the Hag
    .isQuestTurnedIn 6568
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Spire: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 6569,1 >>Oculus Illusions
    +Ready to enter Blackrock Spire
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Spire with a group|r
    >>Kill |cRXP_ENEMY_Rage Talon Dragonspawn|r, |cRXP_ENEMY_Overlord Wyrmthalak|r or |cRXP_ENEMY_Rage Talon Flamescale|r. Loot 20 |cRXP_LOOT_Black Dragonspawn Eye|r (Oculus Illusions)
    .complete -6569,1
    .mob Rage Talon Dragonspawn
    .mob Overlord Wyrmthalak
    .mob Rage Talon Flamescale
    .isOnQuest 6569
step
    .goto Western Plaguelands,50.79,77.85
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Myranda the Hag|r
    .turnin -6569 >>Turn in Oculus Illusions
    .target Myranda the Hag
step
    #label travel12
    .goto Western Plaguelands,50.79,77.85
    >>Talk to |cRXP_FRIENDLY_Myranda the Hag|r
    .accept 6570 >>Accept Emberstrife (level 55)
    .target Myranda the Hag
    .isQuestTurnedIn 6569
step
    #completewith travel13
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Dustwallow Marsh,56.66,87.72
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Emberstrife|r
    .turnin -6570 >>Turn in Emberstrife
    .target Emberstrife
step
    .goto Dustwallow Marsh,56.66,87.72
    >>Talk to |cRXP_FRIENDLY_Emberstrife|r
    .accept 6582 >>Accept The Test of Skulls, Scryer (level 55)
    .accept 6583 >>Accept The Test of Skulls, Somnus (level 55)
    .accept 6584 >>Accept The Test of Skulls, Chronalis (level 55)
    .target Emberstrife
    .isQuestTurnedIn 6570
step
    .goto Tanaris,66.89,24.03
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Prospector Ironboot|r in Steamwheedle Port
    .turnin -4788 >>Turn in The Final Tablets
    .target Prospector Ironboot
step
    #label travel13
    .goto Tanaris,64.16,48.49
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Kill |cRXP_ENEMY_Chronalis|r (elite, bring help). Loot |cRXP_LOOT_The Skull of Chronalis|r (The Test of Skulls, Chronalis)
    .complete -6584,1
    .mob Chronalis
    .isOnQuest 6584
step
    #completewith travel14
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    #label travel14
    .goto Swamp of Sorrows,76.00,66.60
    >>Next stop: |cRXP_PICK_Swamp of Sorrows|r
    >>Nearest flight point: |cRXP_PICK_Stonard, Swamp of Sorrows|r
    >>Kill |cRXP_ENEMY_Somnus|r (elite, bring help). Loot |cRXP_LOOT_The Skull of Somnus|r (The Test of Skulls, Somnus)
    .complete -6583,1
    .mob Somnus
    .isOnQuest 6583
step
    #completewith travel15
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Winterspring,52.71,55.89
    >>Next stop: |cRXP_PICK_Winterspring|r
    >>Nearest flight point: |cRXP_PICK_Everlook, Winterspring|r
    >>Kill |cRXP_ENEMY_Scryer|r (elite, bring help). Loot |cRXP_LOOT_The Skull of Scryer|r (The Test of Skulls, Scryer)
    .complete -6582,1
    .mob Scryer
    .isOnQuest 6582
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
    .goto Dustwallow Marsh,56.66,87.72
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Emberstrife|r
    .turnin -6584 >>Turn in The Test of Skulls, Chronalis
    .turnin -6582 >>Turn in The Test of Skulls, Scryer
    .turnin -6583 >>Turn in The Test of Skulls, Somnus
    .target Emberstrife
step
    #label travel15
    .goto Dustwallow Marsh,56.66,87.72
    >>Talk to |cRXP_FRIENDLY_Emberstrife|r
    .accept 6585 >>Accept The Test of Skulls, Axtroz (level 55)
    .target Emberstrife
    .isQuestTurnedIn 6582
    .isQuestTurnedIn 6583
    .isQuestTurnedIn 6584
step
    #completewith travel16
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    #label travel16
    .goto Wetlands,81.82,48.24
    >>Next stop: |cRXP_PICK_Wetlands|r
    >>Nearest flight point: |cRXP_PICK_Hammerfall, Arathi Highlands|r
    >>Kill |cRXP_ENEMY_Axtroz|r (elite, bring help). Loot |cRXP_LOOT_The Skull of Axtroz|r (The Test of Skulls, Axtroz)
    .complete -6585,1
    .mob Axtroz
    .isOnQuest 6585
step
    #completewith travel17
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Dustwallow Marsh,56.66,87.72
    >>Next stop: |cRXP_PICK_Dustwallow Marsh|r
    >>Nearest flight point: |cRXP_PICK_Brackenwall Village, Dustwallow Marsh|r
    >>Talk to |cRXP_FRIENDLY_Emberstrife|r
    .turnin -6585 >>Turn in The Test of Skulls, Axtroz
    .target Emberstrife
step
    .goto Dustwallow Marsh,56.66,87.72
    >>Talk to |cRXP_FRIENDLY_Emberstrife|r
    .accept 6601 >>Accept Ascension... (level 55)
    .target Emberstrife
    .isQuestTurnedIn 6585
step
    .goto Desolace,55.31,68.51
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Shadowprey Village, Desolace|r
    >>Talk to |cRXP_FRIENDLY_Rexxar|r
    .turnin -6601 >>Turn in Ascension...
    .target Rexxar
step
    #label travel17
    .goto Desolace,55.31,68.51
    >>Talk to |cRXP_FRIENDLY_Rexxar|r
    .accept 6602 >>Accept Blood of the Black Dragon Champion (level 55)
    .target Rexxar
    .isQuestTurnedIn 6601
step
    #completewith travel18
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Searing Gorge,34.80,85.30
    >>Next stop: |cRXP_PICK_Searing Gorge|r
    >>Nearest flight point: |cRXP_PICK_Thorium Point, Searing Gorge|r
    >>|cRXP_WARN_Before you enter Blackrock Spire: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 6602,1 >>Blood of the Black Dragon Champion
    +Ready to enter Blackrock Spire
step
    #completewith inside9
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_On the way in Blackrock Spire|r
    >>The door to the upper part opens with a |cRXP_LOOT_Seal of Ascension|r, from the quests of the same name. One in the group is enough
    .itemcount 12344,<1
    .collect 12344,1
step
    #label inside9
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Spire with a group|r
    >>Kill |cRXP_ENEMY_General Drakkisath|r. Loot |cRXP_LOOT_Blood of the Black Dragon Champion|r (Blood of the Black Dragon Champion)
    .complete -6602,1
    .mob General Drakkisath
    .isOnQuest 6602
step
    .goto Burning Steppes,65.24,24.00
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .turnin -4735 >>Turn in Egg Collection
    .target Tinkee Steamboil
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
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>The gate of Scholomance is locked. Somebody in the group needs the |cRXP_LOOT_Skeleton Key|r (The Key to Scholomance), or Lockpicking 280
    .itemcount 13704,<1
    +I have it, or somebody in my group can open it
step
    .goto Western Plaguelands,69.70,73.20
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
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
    >>Open |cRXP_PICK_Blood of Heroes|r. Loot 10 |cRXP_LOOT_Blood of Heroes|r (Breastplate of the Chromatic Flight, Legplates of the Chromatic Defier, for each)
    .complete -5166,3
    .complete -5167,3
    .isOnQuest 5166,5167
step
    #label travel18
    .goto Western Plaguelands,39.37,66.78
    >>Talk to |cRXP_FRIENDLY_Jeziba|r
    .turnin -5167 >>Turn in Legplates of the Chromatic Defier
    .turnin -5166 >>Turn in Breastplate of the Chromatic Flight
    .target Jeziba
step
    #completewith travel19
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    #label travel19
    .goto Desolace,55.31,68.51
    >>Next stop: |cRXP_PICK_Desolace|r
    >>Nearest flight point: |cRXP_PICK_Shadowprey Village, Desolace|r
    >>Talk to |cRXP_FRIENDLY_Rexxar|r
    .turnin -6602 >>Turn in Blood of the Black Dragon Champion
    .target Rexxar
]])

-- Source: guides/horde/dungeons/52_Scholomance_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 51-60
<< Horde
#name 52 Scholomance quests (H)
#displayname Scholomance (from level 52)

step
    #completewith travel1
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Tirisfal Glades,83.13,68.94
    >>Start in: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>|cRXP_WARN_The quests for Scholomance, and those before them, open between level 52 and 60. This guide picks them all up before you go in, so at level 60 one trip does the most|r
    *Bring 15 gold for Mold Rhymes With...
    *Bring 2 Thorium Bar for Fire Plume Forged
    +Start collecting the quests
step
    .goto Tirisfal Glades,83.13,68.94
    >>Talk to |cRXP_FRIENDLY_High Executor Derrington|r at the Bulwark
    .accept 5096 >>Accept Scarlet Diversions
    .target High Executor Derrington
step
    .goto Western Plaguelands,40.71,52.73
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>At the base camp between Felstone Field and Dalson's Tears: Go to |cRXP_PICK_Command Tent|r and do what the quest asks (Scarlet Diversions)
    .complete -5096,1
    .use 12807
    .isOnQuest 5096
step
    .goto Tirisfal Glades,83.13,68.94
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_High Executor Derrington|r at the Bulwark
    .turnin -5096 >>Turn in Scarlet Diversions
    .target High Executor Derrington
step
    .goto Tirisfal Glades,83.13,68.94
    >>Talk to |cRXP_FRIENDLY_High Executor Derrington|r at the Bulwark
    .accept 5098 >>Accept All Along the Watchtowers
    .target High Executor Derrington
    .isQuestTurnedIn 5096
step
    .goto Western Plaguelands,42.33,66.24
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>In the doorway of the tower: Go to |cRXP_PICK_Andorhal Tower Two|r and do what the quest asks (All Along the Watchtowers)
    .complete -5098,2
    .use 12815
    .target Andorhal Tower Two
    .isOnQuest 5098
step
    .goto Western Plaguelands,44.30,63.25
    >>In the doorway of the tower: Go to |cRXP_PICK_Andorhal Tower Three|r and do what the quest asks (All Along the Watchtowers)
    .complete -5098,3
    .use 12815
    .target Andorhal Tower Three
    .isOnQuest 5098
step
    .goto Western Plaguelands,46.62,71.05
    >>In the doorway of the tower: Go to |cRXP_PICK_Andorhal Tower Four|r and do what the quest asks (All Along the Watchtowers)
    .complete -5098,4
    .use 12815
    .target Andorhal Tower Four
    .isOnQuest 5098
step
    .goto Western Plaguelands,40.05,71.60
    >>In the doorway of the tower: Go to |cRXP_PICK_Andorhal Tower One|r and do what the quest asks (All Along the Watchtowers)
    .complete -5098,1
    .use 12815
    .target Andorhal Tower One
    .isOnQuest 5098
step
    .goto Tirisfal Glades,83.06,71.60
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Alexi Barov|r at the Bulwark
    .accept 5341 >>Accept Barov Family Fortune
    .target Alexi Barov
step
    .goto Tirisfal Glades,83.13,68.94
    >>Talk to |cRXP_FRIENDLY_High Executor Derrington|r at the Bulwark
    .turnin -5098 >>Turn in All Along the Watchtowers
    .target High Executor Derrington
step
    .goto Tirisfal Glades,83.13,68.94
    >>Talk to |cRXP_FRIENDLY_High Executor Derrington|r at the Bulwark
    .accept 838 >>Accept Scholomance (level 55)
    .target High Executor Derrington
    .isQuestTurnedIn 5098
step
    .goto Tirisfal Glades,83.28,69.23
    >>Talk to |cRXP_FRIENDLY_Apothecary Dithers|r at the Bulwark
    .turnin -838 >>Turn in Scholomance
    .target Apothecary Dithers
step
    .goto Tirisfal Glades,83.28,69.23
    >>Talk to |cRXP_FRIENDLY_Apothecary Dithers|r at the Bulwark
    .accept 964 >>Accept Skeletal Fragments (level 55)
    .target Apothecary Dithers
    .isQuestTurnedIn 838
step
    .goto Western Plaguelands,37.36,56.33
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Kill |cRXP_ENEMY_Skeletal Flayer|r or |cRXP_ENEMY_Skeletal Sorcerer|r. Loot 15 |cRXP_LOOT_Skeletal Fragments|r (Skeletal Fragments)
    .complete -964,1
    .mob Skeletal Flayer
    .mob Skeletal Sorcerer
    .isOnQuest 964
step
    .goto Tirisfal Glades,83.28,69.23
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Apothecary Dithers|r at the Bulwark
    .turnin -964 >>Turn in Skeletal Fragments
    .target Apothecary Dithers
step
    .goto Tirisfal Glades,83.28,69.23
    >>Talk to |cRXP_FRIENDLY_Apothecary Dithers|r at the Bulwark
    .accept 5514 >>Accept Mold Rhymes With... (level 55)
    .target Apothecary Dithers
    *Mold Rhymes With...: you also need 15 gold
    .isQuestTurnedIn 964
step
    .goto Burning Steppes,65.24,24.00
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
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
    #label travel1
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .accept 4808 >>Accept Felnok Steelspring
    .target Tinkee Steamboil
    .isQuestTurnedIn 4726
step
    #completewith travel2
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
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
step << Paladin
    .goto Thunder Bluff,25.37,14.66
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Alodan the Hopeful|r
    .accept 97174 >>Accept A Worthy Endeavor (level 60) << Paladin
    .target Alodan the Hopeful
step
    .goto Tanaris,51.46,28.81
    >>Next stop: |cRXP_PICK_Tanaris|r
    >>Nearest flight point: |cRXP_PICK_Gadgetzan, Tanaris|r
    >>Talk to |cRXP_FRIENDLY_Krinkle Goodsteel|r in Gadgetzan
    .turnin -5514 >>Turn in Mold Rhymes With...
    .target Krinkle Goodsteel
step
    .goto Tanaris,51.46,28.81
    >>Talk to |cRXP_FRIENDLY_Krinkle Goodsteel|r in Gadgetzan
    .accept 5802 >>Accept Fire Plume Forged (level 55)
    .target Krinkle Goodsteel
    *Fire Plume Forged: you also need 2 Thorium Bar
    .isQuestTurnedIn 5514
step
    #label travel2
    .goto Un'Goro Crater,48.86,47.01
    >>Next stop: |cRXP_PICK_Un'Goro Crater|r
    >>Nearest flight point: |cRXP_PICK_Marshal's Refuge, Un'Goro Crater|r
    >>Open |cRXP_PICK_Fire Plume Ridge Lava Lake|r. Loot |cRXP_LOOT_Unfinished Skeleton Key|r. You need |cRXP_LOOT_Skeleton Key Mold|r for this, which the quest gives you (Fire Plume Forged)
    .complete -5802,1
    .use 14644
    .isOnQuest 5802
step
    #completewith travel3
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Burning Steppes,65.24,24.00
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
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
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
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
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .accept 7623 >>Accept Lord Banehollow (level 60) << Warlock
    .target Gorzeeki Wildeyes
step
    .goto Burning Steppes,65.24,24.00
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .turnin -4735 >>Turn in Egg Collection
    .target Tinkee Steamboil
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r at Flame Crest
    .accept 5522 >>Accept Leonid Barthalomew (level 57)
    .target Tinkee Steamboil
    .isQuestTurnedIn 4735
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
    #label travel3
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r at Light's Hope Chapel
    .accept 4771 >>Accept Dawn's Gambit (level 57)
    .target Betina Bigglezink
    .isQuestTurnedIn 5522
step << Paladin
    #completewith travel4
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .turnin -97174 >>Turn in A Worthy Endeavor << Paladin
    .target Danitha Morr
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 97175 >>Accept Due Sacrifice (level 60) << Paladin
    .target Danitha Morr
    .isQuestTurnedIn 97174
step << Paladin
    #label travel4
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 97178 >>Accept Ott of Tarren Mill (level 60) << Paladin
    .target Danitha Morr
step << Paladin
    #completewith travel5
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Paladin
    .goto Orgrimmar,35.72,86.90
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Zayus|r
    .turnin -97175 >>Turn in Due Sacrifice << Paladin
    .target Zayus
step << Paladin
    #label travel5
    .goto Orgrimmar,35.72,86.90
    >>Talk to |cRXP_FRIENDLY_Zayus|r
    .accept 97177 >>Accept Acts of Mercy (level 60) << Paladin
    .target Zayus
    .isQuestTurnedIn 97175
step << Shaman
    #completewith travel6
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Shaman
    .goto Orgrimmar,38.66,35.92
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Sagorne Creststrider|r
    .accept 7667 >>Accept Material Assistance (level 58) << Shaman
    .target Sagorne Creststrider
step << Shaman
    #label travel6
    .goto Felwood,35.93,44.42
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Bloodvenom Post, Felwood|r
    >>Bring |cRXP_LOOT_Azerothian Diamond|r: from the auction house, a vendor or a profession (Material Assistance)
    *The arrow points to your next stop
    .complete -7667,1
    .isOnQuest 7667
step << Warlock
    #completewith travel7
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Warlock
    .goto Felwood,35.93,44.42
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Bloodvenom Post, Felwood|r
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
    #label travel7
    .goto Felwood,36.18,44.46
    >>Get |cRXP_LOOT_Xorothian Stardust|r from |cRXP_FRIENDLY_Ur'dan|r. You may have to buy it or do something for it (Xorothian Stardust)
    .complete -7625,1
    .target Ur'dan
    .isOnQuest 7625
step
    #completewith travel8
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .turnin -97177 >>Turn in Acts of Mercy << Paladin
    .target Danitha Morr
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 97176 >>Accept Exorcising Terrordale (level 60) << Paladin
    .target Danitha Morr
    .isQuestTurnedIn 97177
step
    .goto Tirisfal Glades,83.28,69.23
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Apothecary Dithers|r at the Bulwark
    .turnin -5802 >>Turn in Fire Plume Forged
    .target Apothecary Dithers
step
    .goto Tirisfal Glades,83.28,69.23
    >>Talk to |cRXP_FRIENDLY_Apothecary Dithers|r at the Bulwark
    .accept 5804 >>Accept Araj's Scarab (level 55)
    .target Apothecary Dithers
    .isQuestTurnedIn 5802
step
    .goto Western Plaguelands,45.27,69.21
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Open |cRXP_PICK_Araj's Phylactery|r. Loot |cRXP_LOOT_Araj's Scarab|r (Araj's Scarab)
    .complete -5804,1
    .isOnQuest 5804
step << Shaman
    .goto Western Plaguelands,44.60,68.54
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Kill |cRXP_ENEMY_Fallen Hero|r, |cRXP_ENEMY_Skeletal Warlord|r or |cRXP_ENEMY_Flesh Golem|r (elite, bring help). Loot |cRXP_LOOT_Pristine Black Diamond|r (Material Assistance)
    .complete -7667,2
    .mob Fallen Hero
    .mob Skeletal Warlord
    .mob Flesh Golem
    .isOnQuest 7667
step
    .goto Tirisfal Glades,83.28,69.23
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Apothecary Dithers|r at the Bulwark
    .turnin -5804 >>Turn in Araj's Scarab
    .target Apothecary Dithers
step
    .goto Tirisfal Glades,83.28,69.23
    >>Talk to |cRXP_FRIENDLY_Apothecary Dithers|r at the Bulwark
    .accept 5511 >>Accept The Key to Scholomance (level 55)
    .target Apothecary Dithers
    .isQuestTurnedIn 5804
step
    #label travel8
    .goto Tirisfal Glades,83.28,69.23
    >>Talk to |cRXP_FRIENDLY_Apothecary Dithers|r at the Bulwark
    *The Skeleton Key opens the gate of Scholomance
    .turnin -5511 >>Turn in The Key to Scholomance
    .target Apothecary Dithers
step << Paladin
    #completewith travel9
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .turnin -97178 >>Turn in Ott of Tarren Mill << Paladin
    .target Ott
step << Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .accept 97179 >>Accept Collection of Goods (level 60) << Paladin
    .target Ott
    *Collection of Goods: you also need 150 gold
    .isQuestTurnedIn 97178
step << Paladin
    .goto Eastern Plaguelands,11.23,21.10
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Bring 6 |cRXP_LOOT_Arcanite Bar|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring 40 |cRXP_LOOT_Runecloth|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring 10 |cRXP_LOOT_Arthas' Tears|r: from the auction house, a vendor or a profession (Collection of Goods)
    *The arrow points to your next stop
    .complete -97179,4
    .complete -97179,3
    .complete -97179,2
    .isOnQuest 97179
step << Paladin
    .goto Eastern Plaguelands,11.23,21.10
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Kill 25 |cRXP_ENEMY_Terrordale Spirit|r. You need |cRXP_LOOT_Exorcism Censer|r for this, which the quest gives you (Exorcising Terrordale)
    .complete -97176,1
    .use 18752
    .mob Terrordale Spirit
    .isOnQuest 97176
step << Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>|cRXP_WARN_Before you enter Stratholme: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 97179,1 >>Collection of Goods << Paladin
    +Ready to enter Stratholme
step << Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Enter Stratholme with a group|r
    >>Open |cRXP_PICK_Supply Crate|r or |cRXP_PICK_Stratholme Supply Crate|r. Loot 5 |cRXP_LOOT_Stratholme Holy Water|r (Collection of Goods)
    .complete -97179,1
    .isOnQuest 97179
step << Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .turnin -97179 >>Turn in Collection of Goods << Paladin
    .target Ott
step << Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .accept 97180 >>Accept Ott's Finest Work (level 60) << Paladin
    .target Ott
    .isQuestTurnedIn 97179
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .turnin -97176 >>Turn in Exorcising Terrordale << Paladin
    .turnin -97180 >>Turn in Ott's Finest Work << Paladin
    .target Danitha Morr
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 97182 >>Accept An Offering of Vengeance (level 60) << Paladin
    .target Danitha Morr
    .isQuestTurnedIn 97176
    .isQuestTurnedIn 97180
step << Paladin
    #label travel9
    .goto Eastern Plaguelands,22.23,63.51
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Get |cRXP_LOOT_Manna-Enriched Horse Feed|r from |cRXP_FRIENDLY_Nathanos Blightcaller|r. In return, bring 20 |cRXP_LOOT_Enriched Manna Biscuit|r: from the auction house, a vendor or a profession (An Offering of Vengeance)
    .complete -97182,1
    .target Nathanos Blightcaller
    .isOnQuest 97182
step << Warlock
    #completewith travel10
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin -7625 >>Turn in Xorothian Stardust << Warlock
    .target Gorzeeki Wildeyes
step << Warlock
    #label travel10
    .goto Burning Steppes,12.44,31.63
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .accept 7629 >>Accept Imp Delivery (level 60) << Warlock
    .target Gorzeeki Wildeyes
    .isQuestTurnedIn 7625
step << Shaman
    #completewith travel11
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Shaman
    .goto Orgrimmar,38.66,35.92
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Sagorne Creststrider|r
    .turnin -7667 >>Turn in Material Assistance << Shaman
    .target Sagorne Creststrider
step << Shaman
    #label travel11
    .goto Orgrimmar,38.66,35.92
    >>Talk to |cRXP_FRIENDLY_Sagorne Creststrider|r
    .accept 7668 >>Accept The Darkreaver Menace (level 58) << Shaman
    .target Sagorne Creststrider
    .isQuestTurnedIn 7667
step << Paladin
    #completewith inside1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Paladin
    .goto Feralas,59.20,45.10
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Camp Mojache, Feralas|r
    >>|cRXP_WARN_Before you enter Dire Maul: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 97182,1 >>An Offering of Vengeance << Paladin
    *You get these inside: Blessed Arcanite Barding (Paladin only)
    +Ready to enter Dire Maul
step << Paladin
    #completewith inside1
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_On the way in Dire Maul|r
    >>Chase |cRXP_ENEMY_Pusillin|r through the east wing and kill him. Loot the |cRXP_LOOT_Crescent Key|r: it opens the west and north wings. One in the group is enough
    .itemcount 18249,<1
    .collect 18249,1
step << Paladin
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Enter Dire Maul with a group|r
    >>Talk to |cRXP_FRIENDLY_Ancient Equine Spirit|r
    .turnin -97182 >>Turn in An Offering of Vengeance << Paladin
    .target Ancient Equine Spirit
step << Paladin
    #label inside1
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Ancient Equine Spirit|r
    .accept 97183 >>Accept Blessed Arcanite Barding (level 60) << Paladin
    .target Ancient Equine Spirit
    .isQuestTurnedIn 97182
step
    #completewith travel13
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .turnin -97183 >>Turn in Blessed Arcanite Barding << Paladin
    .target Danitha Morr
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 97184 >>Accept The Divination Scryer (level 60) << Paladin
    .target Danitha Morr
    .isQuestTurnedIn 97183
step << Paladin
    .goto Western Plaguelands,44.84,15.25
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Bring |cRXP_LOOT_Azerothian Diamond|r: from the auction house, a vendor or a profession (The Divination Scryer)
    *The arrow points to your next stop
    .complete -97184,1
    .isOnQuest 97184
step << Paladin
    .goto Western Plaguelands,44.84,15.25
    >>Kill |cRXP_ENEMY_Scarlet Magus|r, |cRXP_ENEMY_Scarlet Cavalier|r or |cRXP_ENEMY_High Protector Lorik|r (elite, bring help). Loot |cRXP_LOOT_Pristine Black Diamond|r (The Divination Scryer)
    .complete -97184,2
    .mob Scarlet Magus
    .mob Scarlet Cavalier
    .mob High Protector Lorik
    .isOnQuest 97184
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .turnin -97184 >>Turn in The Divination Scryer << Paladin
    .target Danitha Morr
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 97185 >>Accept Justice and Retribution (level 60) << Paladin
    .target Danitha Morr
    .isQuestTurnedIn 97184
step
    .goto Western Plaguelands,70.22,73.71
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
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
    .accept 5341,1 >>Barov Family Fortune
    .accept 5529,1 >>Plagued Hatchlings
    .accept 5382,1 >>Doctor Theolen Krastinov, the Butcher
    .accept 4771,1 >>Dawn's Gambit
    .accept 7668,1 >>The Darkreaver Menace << Shaman
    .accept 7629,1 >>Imp Delivery << Warlock
    .accept 97185,1 >>Justice and Retribution << Paladin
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
step << Paladin
    #completewith inside7
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Along the way in Scholomance|r
    >>Get |cRXP_LOOT_Spirit of Retribution|r. Check the quest log for where (Justice and Retribution)
    >>Kill |cRXP_ENEMY_Risen Construct|r or |cRXP_ENEMY_Petrified Treant|r. Loot |cRXP_LOOT_Blessed Arcanite Barding|r (Justice and Retribution)
    .complete -97185,1
    .complete -97185,2
    .mob Risen Construct
    .mob Petrified Treant
    .isOnQuest 97185
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Open |cRXP_PICK_The Deed to Southshore|r. Loot |cRXP_LOOT_The Deed to Southshore|r (Barov Family Fortune)
    .complete -5341,3
    .isOnQuest 5341
step
    #label inside7
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Open |cRXP_PICK_The Deed to Tarren Mill|r. Loot |cRXP_LOOT_The Deed to Tarren Mill|r (Barov Family Fortune)
    .complete -5341,4
    .isOnQuest 5341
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
    >>Kill |cRXP_ENEMY_Death Knight Darkreaver|r. Loot |cRXP_LOOT_Darkreaver's Head|r. You need |cRXP_LOOT_Divination Scryer|r for this, which the quest gives you (The Darkreaver Menace)
    .complete -7668,1
    .use 18746
    .mob Death Knight Darkreaver
    .isOnQuest 7668
step << Paladin
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Get |cRXP_LOOT_Spirit of Retribution|r. Check the quest log for where (Justice and Retribution)
    >>Kill |cRXP_ENEMY_Risen Construct|r or |cRXP_ENEMY_Petrified Treant|r. Loot |cRXP_LOOT_Blessed Arcanite Barding|r (Justice and Retribution)
    .complete -97185,1
    .complete -97185,2
    .mob Risen Construct
    .mob Petrified Treant
    .isOnQuest 97185
step << Paladin
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Still inside Scholomance|r
    >>Talk to |cRXP_FRIENDLY_Darkreaver's Fallen Charger|r
    .turnin -97185 >>Turn in Justice and Retribution << Paladin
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
    .complete -5341,1
    .isOnQuest 5341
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
    .complete -5341,2
    .isOnQuest 5341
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
    .goto Arathi Highlands,29.30,64.90
    >>Next stop: |cRXP_PICK_Arathi Highlands|r
    >>Nearest flight point: |cRXP_PICK_Hammerfall, Arathi Highlands|r
    >>Open |cRXP_PICK_Keepsake of Remembrance|r. Loot |cRXP_LOOT_Keepsake of Remembrance|r (The Human, Ras Frostwhisper)
    .complete -5461,1
    .isOnQuest 5461
step
    .goto Western Plaguelands,70.57,74.11
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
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
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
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
    >>Nearest flight point: |cRXP_PICK_Undercity|r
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
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r in Caer Darrow
    .turnin -5466 >>Turn in The Lich, Ras Frostwhisper
    .target Magistrate Marduke
step
    #label travel13
    .goto Tirisfal Glades,83.06,71.60
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Alexi Barov|r at the Bulwark
    .turnin -5341 >>Turn in Barov Family Fortune
    .target Alexi Barov
step << Warlock
    #completewith travel14
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    #label travel14
    .goto Burning Steppes,12.44,31.63
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin -7629 >>Turn in Imp Delivery << Warlock
    .target Gorzeeki Wildeyes
step
    #completewith travel15
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Shaman
    .goto Orgrimmar,38.66,35.92
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Sagorne Creststrider|r
    .turnin -7668 >>Turn in The Darkreaver Menace << Shaman
    .target Sagorne Creststrider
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

-- Source: guides/horde/dungeons/52_Stratholme_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 51-60
<< Horde
#name 52 Stratholme quests (H)
#displayname Stratholme (from level 52)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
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
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,28.52,75.86
    >>Next stop: |cRXP_PICK_Stranglethorn Vale|r
    >>Nearest flight point: |cRXP_PICK_Booty Bay, Stranglethorn Vale|r
    >>Talk to |cRXP_FRIENDLY_Pix Xizzix|r in Booty Bay
    .accept 83934 >>Accept Show Me the Money! (level 55)
    .target Pix Xizzix
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 97178 >>Accept Ott of Tarren Mill (level 60) << Paladin
    .target Danitha Morr
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5542 >>Accept Demon Dogs
    .accept 5543 >>Accept Blood Tinged Skies
    .accept 5544 >>Accept Carrion Grubbage
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,17.81,56.01
    >>Kill 20 |cRXP_ENEMY_Plaguehound Runt|r (Demon Dogs)
    .complete -5542,1
    .mob Plaguehound Runt
    .isOnQuest 5542
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6133 >>Accept The Ranger Lord's Behest (level 54)
    .accept 6022 >>Accept To Kill With Purpose (level 54)
    .target Nathanos Blightcaller
    *To Kill With Purpose: you also need 7 Living Rot
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Get |cRXP_LOOT_Coagulated Rot|r. Check the quest log for where. You need |cRXP_LOOT_Mortar and Pestle|r for this, which the quest gives you (To Kill With Purpose)
    *The arrow points to your next stop
    .complete -6022,1
    .use 15454
    .isOnQuest 6022
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin -6022 >>Turn in To Kill With Purpose
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6042 >>Accept Un-Life's Little Annoyances (level 54)
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,44.45,28.28
    >>Kill 5 |cRXP_ENEMY_Frenzied Plaguehound|r (Demon Dogs)
    .complete -5542,3
    .mob Frenzied Plaguehound
    .isOnQuest 5542
step
    .goto Eastern Plaguelands,44.66,18.62
    >>Kill 10 |cRXP_ENEMY_Monstrous Plaguebat|r (Un-Life's Little Annoyances)
    .complete -6042,2
    .mob Monstrous Plaguebat
    .isOnQuest 6042
step
    .goto Eastern Plaguelands,45.27,12.70
    >>Open |cRXP_PICK_Quel'Thalas Registry|r. Loot |cRXP_LOOT_Quel'Thalas Registry|r (The Ranger Lord's Behest)
    >>Kill 8 |cRXP_ENEMY_Ranger|r (The Ranger Lord's Behest)
    >>Kill 8 |cRXP_ENEMY_Woodsman|r (The Ranger Lord's Behest)
    >>Kill 8 |cRXP_ENEMY_Pathstrider|r (The Ranger Lord's Behest)
    .complete -6133,1
    .complete -6133,2
    .complete -6133,3
    .complete -6133,4
    .mob Ranger
    .mob Woodsman
    .mob Pathstrider
    .isOnQuest 6133
step
    .goto Eastern Plaguelands,50.97,45.73
    >>Kill |cRXP_ENEMY_Carrion Grub|r. Loot 15 |cRXP_LOOT_Slab of Carrion Worm Meat|r (Carrion Grubbage)
    .complete -5544,1
    .mob Carrion Grub
    .isOnQuest 5544
step
    .goto Eastern Plaguelands,48.06,49.08
    >>Kill 5 |cRXP_ENEMY_Plaguehound|r (Demon Dogs)
    .complete -5542,2
    .mob Plaguehound
    .isOnQuest 5542
step
    .goto Eastern Plaguelands,43.46,51.71
    >>Kill 20 |cRXP_ENEMY_Noxious Plaguebat|r (Un-Life's Little Annoyances)
    .complete -6042,1
    .mob Noxious Plaguebat
    .isOnQuest 6042
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin -6042 >>Turn in Un-Life's Little Annoyances
    .turnin -6133 >>Turn in The Ranger Lord's Behest
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6135 >>Accept Duskwing, Oh How I Hate Thee... (level 56)
    .accept 6136 >>Accept The Corpulent One (level 56)
    .target Nathanos Blightcaller
    .isQuestTurnedIn 6022
    .isQuestTurnedIn 6042
    .isQuestTurnedIn 6133
step
    .goto Eastern Plaguelands,26.08,59.03
    >>To the north of Marris Stead: Kill |cRXP_ENEMY_Duskwing|r (elite, bring help). Loot |cRXP_LOOT_Patch of Duskwing's Fur|r (Duskwing, Oh How I Hate Thee...)
    >>Kill 30 |cRXP_ENEMY_Plaguebat|r (Blood Tinged Skies)
    .complete -6135,1
    .complete -5543,1
    .mob Duskwing
    .mob Plaguebat
    .isOnQuest 6135,5543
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
    >>Nearest flight point: |cRXP_PICK_Undercity|r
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
    >>Nearest flight point: |cRXP_PICK_Hammerfall, Arathi Highlands|r
    >>Open |cRXP_PICK_Keepsake of Remembrance|r. Loot |cRXP_LOOT_Keepsake of Remembrance|r (The Human, Ras Frostwhisper)
    .complete -5461,1
    .isOnQuest 5461
step << Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .turnin -97178 >>Turn in Ott of Tarren Mill << Paladin
    .target Ott
step << Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .accept 97179 >>Accept Collection of Goods (level 60) << Paladin
    .target Ott
    *Collection of Goods: you also need 150 gold
    .isQuestTurnedIn 97178
step
    .goto Western Plaguelands,70.57,74.11
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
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
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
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
step << Paladin
    .goto Eastern Plaguelands,53.44,58.54
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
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
step
    .goto Eastern Plaguelands,47.69,24.87
    >>Kill |cRXP_ENEMY_Borelgore|r (elite, bring help) (The Corpulent One)
    .complete -6136,1
    .mob Borelgore
    .isOnQuest 6136
step << Paladin
    .goto Eastern Plaguelands,27.47,23.15
    >>In Plaguewood: Kill |cRXP_ENEMY_Stitched Horror|r. Loot |cRXP_LOOT_Partially-Digested Plate Armor|r (Oh No Ye Don't!)
    .complete -84319,1
    .mob Stitched Horror
    .isOnQuest 84319
step
    .goto Eastern Plaguelands,11.36,26.60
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
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Artist Renfray|r
    .turnin -5846 >>Turn in Of Love and Family
    .target Artist Renfray
step
    .goto Western Plaguelands,65.77,75.37
    >>Talk to |cRXP_FRIENDLY_Artist Renfray|r
    .accept 5848 >>Accept Of Love and Family
    .target Artist Renfray
    .isQuestTurnedIn 5846
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin -6135 >>Turn in Duskwing, Oh How I Hate Thee...
    .turnin -6136 >>Turn in The Corpulent One
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6163 >>Accept Ramstein (level 56)
    .target Nathanos Blightcaller
    .isQuestTurnedIn 6135
    .isQuestTurnedIn 6136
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
    >>|cRXP_WARN_You now have every quest for Stratholme that starts outside. If one isn't ticked, go back and get it|r
    .accept 5848,1 >>Of Love and Family
    .accept 84330,1 >>A Wee Bit O' Necromancy << Paladin
    .accept 5212,1 >>The Flesh Does Not Lie
    .accept 5214,1 >>The Great Ezra Grimm
    .accept 5243,1 >>Houses of the Holy
    .accept 5251,1 >>The Archivist
    .accept 5282,1 >>The Restless Souls
    .accept 83934,1 >>Show Me the Money!
    .accept 6163,1 >>Ramstein
    .accept 5463,1 >>Menethil's Gift
    .accept 97179,1 >>Collection of Goods << Paladin
    .accept 98979,1 >>The Weight of the World << Paladin/Rogue/Priest
    .accept 98981,1 >>The Weight of the World << Warrior/Shaman/Warlock
    .accept 99004,1 >>The Weight of the World << Hunter/Mage/Druid
    *Next, outside the instance: Collection of Goods << Paladin
    +I have all the quests for Stratholme
step << Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Bring 6 |cRXP_LOOT_Arcanite Bar|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring 40 |cRXP_LOOT_Runecloth|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring 10 |cRXP_LOOT_Arthas' Tears|r: from the auction house, a vendor or a profession (Collection of Goods)
    *The arrow points to your next stop
    .complete -97179,4
    .complete -97179,3
    .complete -97179,2
    .isOnQuest 97179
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
    .accept 6163,1 >>Ramstein
    .accept 5463,1 >>Menethil's Gift
    .accept 97179,1 >>Collection of Goods << Paladin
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
step << Paladin
    #completewith inside1
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Along the way in Stratholme|r
    >>Open |cRXP_PICK_Supply Crate|r or |cRXP_PICK_Stratholme Supply Crate|r. Loot 5 |cRXP_LOOT_Stratholme Holy Water|r (Collection of Goods)
    .complete -97179,1
    .isOnQuest 97179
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
    >>Kill |cRXP_ENEMY_Ramstein the Gorger|r. Loot |cRXP_LOOT_Head of Ramstein the Gorger|r (Ramstein)
    .complete -6163,1
    .mob Ramstein the Gorger
    .isOnQuest 6163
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
step << Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Before you leave Stratholme: get what is still missing|r
    >>Open |cRXP_PICK_Supply Crate|r or |cRXP_PICK_Stratholme Supply Crate|r. Loot 5 |cRXP_LOOT_Stratholme Holy Water|r (Collection of Goods)
    .complete -97179,1
    .isOnQuest 97179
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
    .goto Eastern Plaguelands,11.36,26.60
    >>Talk to |cRXP_FRIENDLY_Egan|r in Terrordale
    .turnin -5282 >>Turn in The Restless Souls
    .target Egan
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin -5848 >>Turn in Of Love and Family
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin -6163 >>Turn in Ramstein
    .target Nathanos Blightcaller
step << Paladin
    .goto Eastern Plaguelands,23.05,73.52
    >>Talk to |cRXP_FRIENDLY_Rotting Dwarf Corpse|r
    .turnin -84330 >>Turn in A Wee Bit O' Necromancy << Paladin
    .target Rotting Dwarf Corpse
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
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r at Light's Hope Chapel
    .turnin -5213 >>Turn in The Active Agent
    .target Betina Bigglezink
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
step << Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .turnin -97179 >>Turn in Collection of Goods << Paladin
    .target Ott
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
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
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

-- Source: guides/horde/dungeons/54_Dire_Maul_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 51-60
<< Horde
#name 54 Dire Maul quests (H)
#displayname Dire Maul (from level 54)

step
    #completewith travel1
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    #label travel1
    .goto Moonglade,51.69,45.10
    >>Start in: |cRXP_PICK_Moonglade|r
    >>Nearest flight point: |cRXP_PICK_Nighthaven, Moonglade|r
    >>|cRXP_WARN_The quests for Dire Maul, and those before them, open between level 54 and 60. This guide picks them all up before you go in, so at level 60 one trip does the most|r
    *Bring 4 Bolt of Runecloth for The Gordok Ogre Suit
    *Bring 8 Rugged Leather for The Gordok Ogre Suit
    *Bring 2 Rune Thread for The Gordok Ogre Suit
    +Start collecting the quests
step << Warlock
    #completewith travel2
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    #label travel2
    .goto Burning Steppes,12.69,31.64
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>Talk to |cRXP_FRIENDLY_Mor'zul Bloodbringer|r
    .accept 7563 >>Accept Rage of Blood (level 60) << Warlock
    .target Mor'zul Bloodbringer
step
    #completewith travel3
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Moonglade,51.69,45.10
    >>Next stop: |cRXP_PICK_Moonglade|r
    >>Nearest flight point: |cRXP_PICK_Nighthaven, Moonglade|r
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r in Nighthaven
    .accept 5527 >>Accept A Reliquary of Purity (level 56)
    .target Rabine Saturna
step << Warlock
    .goto Winterspring,64.99,61.09
    >>Next stop: |cRXP_PICK_Winterspring|r
    >>Nearest flight point: |cRXP_PICK_Everlook, Winterspring|r
    >>Kill |cRXP_ENEMY_Moontouched Owlbeast|r, |cRXP_ENEMY_Crazed Owlbeast|r or |cRXP_ENEMY_Berserk Owlbeast|r. Loot 30 |cRXP_LOOT_Raging Beast's Blood|r (Rage of Blood)
    .complete -7563,1
    .mob Moontouched Owlbeast
    .mob Crazed Owlbeast
    .mob Berserk Owlbeast
    .isOnQuest 7563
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
    #label travel3
    .goto Silithus,63.23,55.35
    >>Next stop: |cRXP_PICK_Silithus|r
    >>Nearest flight point: |cRXP_PICK_Cenarion Hold, Silithus|r
    >>In the ruins of Southwind Village: Open |cRXP_PICK_Dusty Reliquary|r. Loot |cRXP_LOOT_Reliquary of Purity|r (A Reliquary of Purity)
    .complete -5527,1
    .isOnQuest 5527
step << Warlock
    #completewith travel4
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    .goto Burning Steppes,12.69,31.64
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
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
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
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
    .goto Burning Steppes,31.69,66.49
    >>Bring 25 |cRXP_LOOT_Dark Iron Ore|r: from the auction house, a vendor or a profession (Wheel of the Black March)
    >>Bring 6 |cRXP_LOOT_Large Brilliant Shard|r: from the auction house, a vendor or a profession (Wheel of the Black March)
    *The arrow points to your next stop
    .complete -7627,2
    .complete -7627,1
    .isOnQuest 7627
step << Warlock
    .goto Burning Steppes,31.69,66.49
    >>Bring 10 |cRXP_LOOT_Elixir of Shadow Power|r: from the auction house, a vendor or a profession (Bell of Dethmoora)
    *The arrow points to your next stop
    .complete -7626,1
    .isOnQuest 7626
step << Warlock
    .goto Burning Steppes,31.69,66.49
    >>Kill |cRXP_ENEMY_Flamescale Wyrmkin|r or |cRXP_ENEMY_Flamescale Dragonspawn|r (elite, bring help). Loot 35 |cRXP_LOOT_Black Dragonscale|r (Doomsday Candle)
    .complete -7628,1
    .mob Flamescale Wyrmkin
    .mob Flamescale Dragonspawn
    .isOnQuest 7628
step << Warlock
    #label travel4
    .goto Blasted Lands,34.13,50.14
    >>Next stop: |cRXP_PICK_Blasted Lands|r
    >>Nearest flight point: |cRXP_PICK_Stonard, Swamp of Sorrows|r
    >>Talk to |cRXP_FRIENDLY_Daio the Decrepit|r
    .accept 7581 >>Accept The Prison's Bindings (level 60) << Warlock
    .target Daio the Decrepit
step
    #completewith travel5
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Moonglade,51.69,45.10
    >>Next stop: |cRXP_PICK_Moonglade|r
    >>Nearest flight point: |cRXP_PICK_Nighthaven, Moonglade|r
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r in Nighthaven
    .turnin -5527 >>Turn in A Reliquary of Purity
    .target Rabine Saturna
step
    .goto Moonglade,51.69,45.10
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r in Nighthaven
    .accept 5526 >>Accept Shards of the Felvine (level 56)
    .target Rabine Saturna
    .isQuestTurnedIn 5527
step << Warlock
    .goto Felwood,35.93,44.42
    >>Next stop: |cRXP_PICK_Felwood|r
    >>Nearest flight point: |cRXP_PICK_Bloodvenom Post, Felwood|r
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
    .goto Felwood,36.18,44.46
    >>Get |cRXP_LOOT_Xorothian Stardust|r from |cRXP_FRIENDLY_Ur'dan|r. You may have to buy it or do something for it (Xorothian Stardust)
    .complete -7625,1
    .target Ur'dan
    .isOnQuest 7625
step << Paladin
    .goto Thunder Bluff,25.37,14.66
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Alodan the Hopeful|r
    .accept 97174 >>Accept A Worthy Endeavor (level 60) << Paladin
    .target Alodan the Hopeful
step
    #label travel5
    .goto Thunder Bluff,44.33,58.76
    >>Next stop: |cRXP_PICK_Thunder Bluff|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Bluff Runner Windstrider|r
    .accept 7492 >>Accept Camp Mojache
    .target Bluff Runner Windstrider
step << Paladin
    #completewith travel6
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .turnin -97174 >>Turn in A Worthy Endeavor << Paladin
    .target Danitha Morr
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 97175 >>Accept Due Sacrifice (level 60) << Paladin
    .target Danitha Morr
    .isQuestTurnedIn 97174
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 97178 >>Accept Ott of Tarren Mill (level 60) << Paladin
    .target Danitha Morr
step << Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .turnin -97178 >>Turn in Ott of Tarren Mill << Paladin
    .target Ott
step << Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .accept 97179 >>Accept Collection of Goods (level 60) << Paladin
    .target Ott
    *Collection of Goods: you also need 150 gold
    .isQuestTurnedIn 97178
step << Paladin
    #label travel6
    .goto Burning Steppes,12.44,31.63
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
    >>Bring 6 |cRXP_LOOT_Arcanite Bar|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring 40 |cRXP_LOOT_Runecloth|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring 10 |cRXP_LOOT_Arthas' Tears|r: from the auction house, a vendor or a profession (Collection of Goods)
    *The arrow points to your next stop
    .complete -97179,4
    .complete -97179,3
    .complete -97179,2
    .isOnQuest 97179
step << Warlock
    #completewith travel7
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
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
    #label travel7
    .goto Burning Steppes,12.44,31.63
    >>Talk to |cRXP_FRIENDLY_Gorzeeki Wildeyes|r
    .turnin -7630 >>Turn in Arcanite << Warlock
    .target Gorzeeki Wildeyes
step << Paladin
    #completewith travel8
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step << Paladin
    .goto Orgrimmar,35.72,86.90
    >>Next stop: |cRXP_PICK_Orgrimmar|r
    >>Nearest flight point: |cRXP_PICK_Orgrimmar|r
    >>Talk to |cRXP_FRIENDLY_Zayus|r
    .turnin -97175 >>Turn in Due Sacrifice << Paladin
    .target Zayus
step << Paladin
    #label travel8
    .goto Orgrimmar,35.72,86.90
    >>Talk to |cRXP_FRIENDLY_Zayus|r
    .accept 97177 >>Accept Acts of Mercy (level 60) << Paladin
    .target Zayus
    .isQuestTurnedIn 97175
step << Paladin
    #completewith travel9
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .turnin -97177 >>Turn in Acts of Mercy << Paladin
    .target Danitha Morr
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 97176 >>Accept Exorcising Terrordale (level 60) << Paladin
    .target Danitha Morr
    .isQuestTurnedIn 97177
step << Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>|cRXP_WARN_Before you enter Stratholme: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 97179,1 >>Collection of Goods << Paladin
    +Ready to enter Stratholme
step << Paladin
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Enter Stratholme with a group|r
    >>Open |cRXP_PICK_Supply Crate|r or |cRXP_PICK_Stratholme Supply Crate|r. Loot 5 |cRXP_LOOT_Stratholme Holy Water|r (Collection of Goods)
    .complete -97179,1
    .isOnQuest 97179
step << Paladin
    #label travel9
    .goto Eastern Plaguelands,11.23,21.10
    >>Kill 25 |cRXP_ENEMY_Terrordale Spirit|r. You need |cRXP_LOOT_Exorcism Censer|r for this, which the quest gives you (Exorcising Terrordale)
    .complete -97176,1
    .use 18752
    .mob Terrordale Spirit
    .isOnQuest 97176
step << Warlock
    #completewith travel10
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    .goto Western Plaguelands,69.70,73.20
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>The gate of Scholomance is locked. Somebody in the group needs the |cRXP_LOOT_Skeleton Key|r (The Key to Scholomance), or Lockpicking 280
    .itemcount 13704,<1
    +I have it, or somebody in my group can open it
step << Warlock
    .goto Western Plaguelands,69.70,73.20
    >>Next stop: |cRXP_PICK_Western Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>|cRXP_WARN_Before you enter Scholomance: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 7629,1 >>Imp Delivery << Warlock
    +Ready to enter Scholomance
step << Warlock
    #label travel10
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Go to |cRXP_PICK_J'eevee|r and do what the quest asks (Imp Delivery)
    .complete -7629,1
    .use 18688
    .target J'eevee
    .isOnQuest 7629
step << Paladin
    #completewith travel11
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Next stop: |cRXP_PICK_Hillsbrad Foothills|r
    >>Nearest flight point: |cRXP_PICK_Tarren Mill, Hillsbrad Foothills|r
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .turnin -97179 >>Turn in Collection of Goods << Paladin
    .target Ott
step << Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .accept 97180 >>Accept Ott's Finest Work (level 60) << Paladin
    .target Ott
    .isQuestTurnedIn 97179
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .turnin -97176 >>Turn in Exorcising Terrordale << Paladin
    .turnin -97180 >>Turn in Ott's Finest Work << Paladin
    .target Danitha Morr
step << Paladin
    #label travel11
    .goto Tirisfal Glades,22.09,44.66
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .accept 97182 >>Accept An Offering of Vengeance (level 60) << Paladin
    .target Danitha Morr
    .isQuestTurnedIn 97176
    .isQuestTurnedIn 97180
step
    #completewith travel12
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Feralas,76.91,37.35
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Camp Mojache, Feralas|r
    >>Talk to |cRXP_FRIENDLY_Azj'Tordin|r at the Lariss Pavilion
    .accept 7441 >>Accept Pusillin and the Elder Azj'Tordin
    .target Azj'Tordin
step
    .goto Feralas,76.18,43.83
    >>Talk to |cRXP_FRIENDLY_Talo Thornhoof|r at Camp Mojache
    .turnin -7492 >>Turn in Camp Mojache
    .target Talo Thornhoof
step
    .goto Feralas,76.18,43.83
    >>Talk to |cRXP_FRIENDLY_Talo Thornhoof|r at Camp Mojache
    .accept 7489 >>Accept Lethtendris's Web
    .target Talo Thornhoof
step
    #label travel12
    .goto Feralas,74.40,44.00
    >>Talk to |cRXP_FRIENDLY_Sage Korolusk|r at Camp Mojache
    .accept 7481 >>Accept Elven Legends
    .target Sage Korolusk
step << Warlock
    #completewith travel13
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    .goto Burning Steppes,12.44,31.63
    >>Next stop: |cRXP_PICK_Burning Steppes|r
    >>Nearest flight point: |cRXP_PICK_Flame Crest, Burning Steppes|r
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
    #label travel13
    .goto Burning Steppes,12.44,31.63
    >>Buy |cRXP_LOOT_J'eevee's Jar|r, |cRXP_LOOT_Black Lodestone|r and |cRXP_LOOT_Xorothian Glyphs|r from |cRXP_FRIENDLY_Gorzeeki Wildeyes|r, unless another Warlock in the group has them. You need them for the ritual in Dire Maul (Dreadsteed of Xoroth)
    .collect 18663,1
    .collect 18670,1
    .collect 18629,1
    .target Gorzeeki Wildeyes
    .isOnQuest 7631
step
    >>|cRXP_WARN_You now have every quest for Dire Maul that starts outside. If one isn't ticked, go back and get it|r
    .accept 7489,1 >>Lethtendris's Web
    .accept 7441,1 >>Pusillin and the Elder Azj'Tordin
    .accept 7481,1 >>Elven Legends
    .accept 5526,1 >>Shards of the Felvine
    .accept 7581,1 >>The Prison's Bindings << Warlock
    .accept 7631,1 >>Dreadsteed of Xoroth << Warlock
    .accept 97182,1 >>An Offering of Vengeance << Paladin
    .accept 99008,1 >>Blood Pact << Hunter/Mage/Druid
    .accept 99010,1 >>Blood Pact << Paladin/Rogue/Priest
    .accept 99015,1 >>Blood Pact << Warrior/Shaman/Warlock
    .accept 99027,1 >>A Kingly Tribute << Warrior/Shaman/Warlock
    .accept 99030,1 >>A Kingly Tribute << Paladin/Rogue/Priest
    .accept 99033,1 >>A Kingly Tribute << Hunter/Mage/Druid
    *Next, outside the instance: An Offering of Vengeance << Paladin
    +I have all the quests for Dire Maul
step << Paladin
    #completewith travel14
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    #label travel14
    .goto Eastern Plaguelands,22.23,63.51
    >>Next stop: |cRXP_PICK_Eastern Plaguelands|r
    >>Nearest flight point: |cRXP_PICK_Light's Hope Chapel, Eastern Plaguelands|r
    >>Get |cRXP_LOOT_Manna-Enriched Horse Feed|r from |cRXP_FRIENDLY_Nathanos Blightcaller|r. In return, bring 20 |cRXP_LOOT_Enriched Manna Biscuit|r: from the auction house, a vendor or a profession (An Offering of Vengeance)
    .complete -97182,1
    .target Nathanos Blightcaller
    .isOnQuest 97182
step
    #completewith travel15
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring/2482/2652/1414
    +I'm in Kalimdor
step
    .goto Feralas,59.20,45.10
    >>Next stop: |cRXP_PICK_Feralas|r
    >>Nearest flight point: |cRXP_PICK_Camp Mojache, Feralas|r
    >>|cRXP_WARN_Before you enter Dire Maul: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 7489,1 >>Lethtendris's Web
    .accept 7441,1 >>Pusillin and the Elder Azj'Tordin
    .accept 7481,1 >>Elven Legends
    .accept 5526,1 >>Shards of the Felvine
    .accept 7581,1 >>The Prison's Bindings << Warlock
    .accept 7631,1 >>Dreadsteed of Xoroth << Warlock
    .accept 97182,1 >>An Offering of Vengeance << Paladin
    .accept 99008,1 >>Blood Pact << Hunter/Mage/Druid
    .accept 99010,1 >>Blood Pact << Paladin/Rogue/Priest
    .accept 99015,1 >>Blood Pact << Warrior/Shaman/Warlock
    .accept 99027,1 >>A Kingly Tribute << Warrior/Shaman/Warlock
    .accept 99030,1 >>A Kingly Tribute << Paladin/Rogue/Priest
    .accept 99033,1 >>A Kingly Tribute << Hunter/Mage/Druid
    *You get these inside: Garona: A Study on Stealth and Treachery (Rogue only), Codex of Defense (Warrior only), The Arcanist's Cookbook (Mage only), The Light and How To Swing It (Paladin only), Harnessing Shadows (Warlock only), The Greatest Race of Hunters (Hunter only), Holy Bologna: What the Light Won't Tell You (Priest only), Frost Shock and You (Shaman only), The Emerald Dream... (Druid only), The Gordok Ogre Suit, The Madness Within, Unfinished Gordok Business, The Treasure of the Shen'dralar, Free Knot!, The Gordok Taste Test, Arcane Refreshment (Mage only), Nostro's Compendium (Warrior/Paladin only), The Forging of Quel'Serrar (Paladin/Warrior only), Blessed Arcanite Barding (Paladin only)
    +Ready to enter Dire Maul
step
    #completewith inside4
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Along the way in Dire Maul|r
    >>Get |cRXP_LOOT_Sealed Reliquary of Purity|r. Check the quest log for where. You need |cRXP_LOOT_Reliquary of Purity|r for this, which the quest gives you (Shards of the Felvine)
    >>Go to |cRXP_PICK_Skeletal Remains of Telmius Dreamseeker|r and do what the quest asks (Elven Legends)
    .complete -5526,1
    .complete -7481,1
    .use 18539
    .isOnQuest 5526,7481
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
    .complete -7489,1
    .mob Lethtendris
    .isOnQuest 7489
step
    #label inside1
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Shen'dralar Ancient|r
    .accept 7461 >>Accept The Madness Within (level 56)
    .target Shen'dralar Ancient
step << Paladin
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Ancient Equine Spirit|r
    .turnin -97182 >>Turn in An Offering of Vengeance << Paladin
    .target Ancient Equine Spirit
step << Paladin
    .goto Feralas,59.20,45.10
    >>|cRXP_WARN_Still inside Dire Maul|r
    >>Talk to |cRXP_FRIENDLY_Ancient Equine Spirit|r
    .accept 97183 >>Accept Blessed Arcanite Barding (level 60) << Paladin
    .target Ancient Equine Spirit
    .isQuestTurnedIn 97182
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
    .complete -7481,1
    .use 18539
    .isOnQuest 5526,7481
step
    .goto Feralas,74.40,44.00
    >>Talk to |cRXP_FRIENDLY_Sage Korolusk|r at Camp Mojache
    .turnin -7481 >>Turn in Elven Legends
    .target Sage Korolusk
step
    .goto Feralas,76.18,43.83
    >>Talk to |cRXP_FRIENDLY_Talo Thornhoof|r at Camp Mojache
    .turnin -7489 >>Turn in Lethtendris's Web
    .target Talo Thornhoof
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
    #label travel15
    .goto Moonglade,51.69,45.10
    >>Next stop: |cRXP_PICK_Moonglade|r
    >>Nearest flight point: |cRXP_PICK_Nighthaven, Moonglade|r
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r in Nighthaven
    .turnin -5526 >>Turn in Shards of the Felvine
    .target Rabine Saturna
step << Warlock
    #completewith travel16
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Warlock
    #label travel16
    .goto Blasted Lands,34.13,50.14
    >>Next stop: |cRXP_PICK_Blasted Lands|r
    >>Nearest flight point: |cRXP_PICK_Stonard, Swamp of Sorrows|r
    >>Talk to |cRXP_FRIENDLY_Daio the Decrepit|r
    .turnin -7581 >>Turn in The Prison's Bindings << Warlock
    .target Daio the Decrepit
step << Paladin
    #completewith travel17
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step << Paladin
    #label travel17
    .goto Tirisfal Glades,22.09,44.66
    >>Next stop: |cRXP_PICK_Tirisfal Glades|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r at Bandarion Keep, upstairs in the council room
    .turnin -97183 >>Turn in Blessed Arcanite Barding << Paladin
    .target Danitha Morr
]])

-- Source: guides/horde/dungeons/55_The_Shapers_Terrace_quests.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group FGA Dungeon Quests
#subgroup Level 51-60
<< Horde
#name 55 The Shaper's Terrace quests (H)
#displayname The Shaper's Terrace (from level 55)

step
    #completewith travel1
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,48.82,69.28
    >>Start in: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>|cRXP_WARN_The quests for The Shaper's Terrace, and those before them, open between level 55 and 60. This guide picks them all up before you go in, so at level 60 one trip does the most|r
    +Start collecting the quests
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 95926 >>Accept The Dark Crystal
    .target Master Apothecary Faranell
step
    #label travel1
    .goto Undercity,47.45,73.35
    >>Talk to |cRXP_FRIENDLY_Chemist Fuely|r
    .accept 97049 >>Accept Essence of Seeping Slimes
    .target Chemist Fuely
step
    #completewith travel2
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next steps are in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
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
    .goto Mulgore,34.97,22.08
    >>Next stop: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Mayena Earthseeker|r
    .accept 95928 >>Accept Crystalline Elements
    .target Mayena Earthseeker
step
    .goto Un'Goro Crater,48.00,6.03
    >>Next stop: |cRXP_PICK_Un'Goro Crater|r
    >>Nearest flight point: |cRXP_PICK_Marshal's Refuge, Un'Goro Crater|r
    >>|cRXP_WARN_Before you enter The Shaper's Terrace: you need all of these quests in your log. If one isn't ticked, go back and get it|r
    .accept 95926,1 >>The Dark Crystal
    .accept 95928,1 >>Crystalline Elements
    .accept 97049,1 >>Essence of Seeping Slimes
    .accept 99019,1 >>Heart of Flesh, Heart of Stone << Warrior/Shaman/Warlock
    .accept 99020,1 >>Heart of Flesh, Heart of Stone << Hunter/Mage/Druid
    .accept 99025,1 >>Heart of Flesh, Heart of Stone << Paladin/Rogue/Priest
    +Ready to enter The Shaper's Terrace
step
    #completewith inside1
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Along the way in The Shaper's Terrace|r
    >>Open |cRXP_PICK_Drained Crystal Fragment|r. Loot |cRXP_LOOT_Drained Crystal Fragment|r (The Dark Crystal)
    >>Open |cRXP_PICK_Fiery Crystal Fragment|r. Loot |cRXP_LOOT_Fiery Crystal|r (Crystalline Elements)
    >>Open |cRXP_PICK_Charged Crystal Fragment|r. Loot |cRXP_LOOT_Charged Crystal|r (Crystalline Elements)
    >>Open |cRXP_PICK_Noxious Crystal Fragment|r. Loot |cRXP_LOOT_Noxious Crystal|r (Crystalline Elements)
    >>Open |cRXP_PICK_Moist Crystal Fragment|r. Loot |cRXP_LOOT_Moist Crystal|r (Crystalline Elements)
    >>Kill |cRXP_ENEMY_Seeping Slime|r. Loot 8 |cRXP_LOOT_Seeping Slime Essence|r (Essence of Seeping Slimes)
    .complete -95926,1
    .complete -95928,1
    .complete -95928,2
    .complete -95928,3
    .complete -95928,4
    .complete -97049,1
    .mob Seeping Slime
    .isOnQuest 95926,95928,97049
step << Shaman/Warlock/Warrior
    #completewith inside2
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Along the way in The Shaper's Terrace|r
    >>Get |cRXP_LOOT_Corrupted Chestguard of the Harbinger|r. Check the quest log for where (Heart of Flesh, Heart of Stone)
    .complete -99019,1
    .isOnQuest 99019
step << Druid/Hunter/Mage
    #completewith inside3
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Along the way in The Shaper's Terrace|r
    >>Get |cRXP_LOOT_Corrupted Chestguard of the Warden|r. Check the quest log for where (Heart of Flesh, Heart of Stone)
    .complete -99020,1
    .isOnQuest 99020
step << Paladin/Priest/Rogue
    #completewith inside4
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Along the way in The Shaper's Terrace|r
    >>Get |cRXP_LOOT_Corrupted Chestguard of the Sentinel|r. Check the quest log for where (Heart of Flesh, Heart of Stone)
    .complete -99025,1
    .isOnQuest 99025
step << Shaman/Warlock/Warrior
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Enter The Shaper's Terrace with a group|r
    >>Kill |cRXP_ENEMY_Direhorn Matriarch|r. Loot |cRXP_LOOT_Direhorn Matriarch's Heart|r (Heart of Flesh, Heart of Stone)
    .complete -99019,2
    .mob Direhorn Matriarch
    .isOnQuest 99019
step << Druid/Hunter/Mage
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Enter The Shaper's Terrace with a group|r
    >>Kill |cRXP_ENEMY_Direhorn Matriarch|r. Loot |cRXP_LOOT_Direhorn Matriarch's Heart|r (Heart of Flesh, Heart of Stone)
    .complete -99020,2
    .mob Direhorn Matriarch
    .isOnQuest 99020
step << Paladin/Priest/Rogue
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Enter The Shaper's Terrace with a group|r
    >>Kill |cRXP_ENEMY_Direhorn Matriarch|r. Loot |cRXP_LOOT_Direhorn Matriarch's Heart|r (Heart of Flesh, Heart of Stone)
    .complete -99025,2
    .mob Direhorn Matriarch
    .isOnQuest 99025
step << Shaman/Warlock/Warrior
    #label inside2
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Still inside The Shaper's Terrace|r
    >>The last boss. First summon and kill Cinder, Vitrix, Snowtalon and Bolt: each takes 15 Power Crystals of one color, found in here and in Un'Goro Crater
    >>Kill |cRXP_ENEMY_Nanaya|r. Loot |cRXP_LOOT_Stone Heart of the Watcher|r (Heart of Flesh, Heart of Stone)
    .complete -99019,3
    .mob Nanaya
    .isOnQuest 99019
step << Druid/Hunter/Mage
    #label inside3
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Still inside The Shaper's Terrace|r
    >>The last boss. First summon and kill Cinder, Vitrix, Snowtalon and Bolt: each takes 15 Power Crystals of one color, found in here and in Un'Goro Crater
    >>Kill |cRXP_ENEMY_Nanaya|r. Loot |cRXP_LOOT_Stone Heart of the Watcher|r (Heart of Flesh, Heart of Stone)
    .complete -99020,3
    .mob Nanaya
    .isOnQuest 99020
step << Paladin/Priest/Rogue
    #label inside4
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Still inside The Shaper's Terrace|r
    >>The last boss. First summon and kill Cinder, Vitrix, Snowtalon and Bolt: each takes 15 Power Crystals of one color, found in here and in Un'Goro Crater
    >>Kill |cRXP_ENEMY_Nanaya|r. Loot |cRXP_LOOT_Stone Heart of the Watcher|r (Heart of Flesh, Heart of Stone)
    .complete -99025,3
    .mob Nanaya
    .isOnQuest 99025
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
    #label inside1
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_Before you leave The Shaper's Terrace: get what is still missing|r
    >>Open |cRXP_PICK_Drained Crystal Fragment|r. Loot |cRXP_LOOT_Drained Crystal Fragment|r (The Dark Crystal)
    >>Open |cRXP_PICK_Fiery Crystal Fragment|r. Loot |cRXP_LOOT_Fiery Crystal|r (Crystalline Elements)
    >>Open |cRXP_PICK_Charged Crystal Fragment|r. Loot |cRXP_LOOT_Charged Crystal|r (Crystalline Elements)
    >>Open |cRXP_PICK_Noxious Crystal Fragment|r. Loot |cRXP_LOOT_Noxious Crystal|r (Crystalline Elements)
    >>Open |cRXP_PICK_Moist Crystal Fragment|r. Loot |cRXP_LOOT_Moist Crystal|r (Crystalline Elements)
    >>Kill |cRXP_ENEMY_Seeping Slime|r. Loot 8 |cRXP_LOOT_Seeping Slime Essence|r (Essence of Seeping Slimes)
    .complete -95926,1
    .complete -95928,1
    .complete -95928,2
    .complete -95928,3
    .complete -95928,4
    .complete -97049,1
    .mob Seeping Slime
    .isOnQuest 95926,95928,97049
step
    .goto Mulgore,34.97,22.08
    >>Next stop: |cRXP_PICK_Mulgore|r
    >>Nearest flight point: |cRXP_PICK_Thunder Bluff|r
    >>Talk to |cRXP_FRIENDLY_Mayena Earthseeker|r
    .turnin -95928 >>Turn in Crystalline Elements
    .target Mayena Earthseeker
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
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next steps are in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands/2548/1415
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,48.82,69.28
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -95926 >>Turn in The Dark Crystal
    .target Master Apothecary Faranell
step
    #label travel3
    .goto Undercity,47.45,73.35
    >>Next stop: |cRXP_PICK_Undercity|r
    >>Nearest flight point: |cRXP_PICK_Undercity|r
    >>Talk to |cRXP_FRIENDLY_Chemist Fuely|r
    .turnin -97049 >>Turn in Essence of Seeping Slimes
    .target Chemist Fuely
]])
