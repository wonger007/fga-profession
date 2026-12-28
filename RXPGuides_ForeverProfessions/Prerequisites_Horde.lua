-- Auto-generated from guides/horde/prerequisites/*.txt by scripts/build_plugin.py
-- Do not edit directly; edit the .txt sources and re-run scripts/build_plugin.py.

if UnitFactionGroup("player") ~= "Horde" then return end
if not RXPGuides or not RXPGuides.RegisterGuide then return end

-- Source: guides/horde/prerequisites/09_Ragefire_Chasm_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 1-10
<< Horde
#name 09 Ragefire Chasm prerequisites (H)
#displayname Before Ragefire Chasm (from level 9)

step
    .goto Undercity,56.25,92.20
    >>Talk to |cRXP_FRIENDLY_Varimathras|r
    .accept 5725 >>Accept The Power to Destroy...
    .target Varimathras
step
    .goto Thunder Bluff,70.14,29.52
    >>Talk to |cRXP_FRIENDLY_Rahauro|r
    .accept 5722 >>Accept Searching for the Lost Satchel
    .accept 5723 >>Accept Testing an Enemy's Strength
    .target Rahauro
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 5726 >>Accept Hidden Enemies
    .target Thrall
step
    .goto Durotar,53.08,9.40
    >>Kill |cRXP_ENEMY_Burning Blade Fanatic|r or |cRXP_ENEMY_Burning Blade Apprentice|r. Loot |cRXP_LOOT_Lieutenant's Insignia|r (Hidden Enemies)
    .complete 5726,1
    .mob Burning Blade Fanatic
    .mob Burning Blade Apprentice
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin 5726 >>Turn in Hidden Enemies
    .accept 5727 >>Accept Hidden Enemies
    .target Thrall
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r
    .accept 5761 >>Accept Slaying the Beast
    .target Neeru Fireblade
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r or do what the quest asks there (Hidden Enemies)
    .complete 5727,1
    .use 14544
    .target Neeru Fireblade
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin 5727 >>Turn in Hidden Enemies
    .accept 5728 >>Accept Hidden Enemies
    .target Thrall
step
    .goto Orgrimmar,52.60,49.00
    >>|cRXP_WARN_You're at Ragefire Chasm. These quests should be in your log:|r
    *Testing an Enemy's Strength
    *Searching for the Lost Satchel
    *The Power to Destroy...
    *Hidden Enemies
    *Slaying the Beast
    *You get these inside: Returning the Lost Satchel
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/12_Wailing_Caverns_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 11-20
<< Horde
#name 12 Wailing Caverns prerequisites (H)
#displayname Before Wailing Caverns (from level 12)

step
    .goto The Barrens,63.09,37.61
    >>|cRXP_WARN_The quests for Wailing Caverns, and those before them, open between level 12 and 18. This guide picks them all up before you go in, so at level 18 one trip does the most|r
    +Start collecting the quests
step
    .goto The Barrens,63.09,37.61
    >>Talk to |cRXP_FRIENDLY_Crane Operator Bigglefuzz|r
    .accept 959 >>Accept Trouble at the Docks (level 14)
    .target Crane Operator Bigglefuzz
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .accept 865 >>Accept Raptor Horns (level 13)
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
    .accept 1491 >>Accept Smart Drinks (level 13)
    .target Mebok Mizzyrix
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r
    .accept 870 >>Accept The Forgotten Pools
    .target Tonga Runetotem
step
    .goto The Barrens,45.06,22.53
    >>Explore the waters of the Forgotten Pools (The Forgotten Pools)
    .complete 870,1
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r
    .turnin 870 >>Turn in The Forgotten Pools
    .accept 877 >>Accept The Stagnant Oasis
    .target Tonga Runetotem
step
    .goto The Barrens,55.61,42.75
    >>Go to |cRXP_PICK_Bubbling Fissure|r and do what the quest asks (The Stagnant Oasis)
    .complete 877,1
    .use 5068
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r
    .turnin 877 >>Turn in The Stagnant Oasis
    .accept 880 >>Accept Altered Beings
    .target Tonga Runetotem
step
    .goto The Barrens,46.78,39.94
    >>Kill |cRXP_ENEMY_Oasis Snapjaw|r or |cRXP_ENEMY_Oasis Snapjaw Hatchling|r. Loot |cRXP_LOOT_Altered Snapjaw Shell|r (Altered Beings)
    .complete 880,1
    .mob Oasis Snapjaw
    .mob Oasis Snapjaw Hatchling
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r
    .turnin 880 >>Turn in Altered Beings
    .accept 1489 >>Accept Hamuul Runetotem
    .target Tonga Runetotem
step
    .goto Thunder Bluff,22.81,20.89
    >>Talk to |cRXP_FRIENDLY_Apothecary Zamah|r
    .accept 962 >>Accept Serpentbloom (level 14)
    .target Apothecary Zamah
step
    .goto Thunder Bluff,78.62,28.56
    >>Talk to |cRXP_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .turnin 1489 >>Turn in Hamuul Runetotem
    .accept 1490 >>Accept Nara Wildmane
    .target Arch Druid Hamuul Runetotem
step
    .goto Thunder Bluff,75.65,31.61
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .turnin 1490 >>Turn in Nara Wildmane
    .accept 914 >>Accept Leaders of the Fang
    .target Nara Wildmane
step
    .goto The Barrens,46.01,35.74
    >>Talk to |cRXP_FRIENDLY_Ebru|r
    .accept 1487 >>Accept Deviate Eradication (level 15)
    .target Ebru
step
    .goto The Barrens,45.99,35.66
    >>Talk to |cRXP_FRIENDLY_Nalpak|r
    .accept 1486 >>Accept Deviate Hides (level 13)
    .target Nalpak
step
    .goto The Barrens,47.49,32.92
    >>Open |cRXP_PICK_Serpentbloom|r. Loot |cRXP_LOOT_Serpentbloom|r (Serpentbloom)
    >>Kill |cRXP_ENEMY_Devouring Ectoplasm|r (elite, bring help). Loot |cRXP_LOOT_Wailing Essence|r (Smart Drinks)
    >>Kill |cRXP_ENEMY_Deviate Creeper|r, |cRXP_ENEMY_Deviate Slayer|r or |cRXP_ENEMY_Deviate Lurker|r (elite, bring help). Loot |cRXP_LOOT_Deviate Hide|r (Deviate Hides)
    *Serpentbloom, Smart Drinks, Deviate Hides: outside the instance, before you go in. There is more of it inside
    .complete 962,1
    .complete 1491,1
    .complete 1486,1
    .mob Devouring Ectoplasm
    .mob Deviate Creeper
    .mob Deviate Slayer
    .mob Deviate Lurker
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
    *Leaders of the Fang
    *Trouble at the Docks: done already, turn it in when you go to Crane Operator Bigglefuzz in The Barrens
    *Serpentbloom: done already, turn it in when you go to Apothecary Zamah in Thunder Bluff
    *Smart Drinks: done already, turn it in when you go to Mebok Mizzyrix in The Barrens
    *You get these inside: The Glowing Shard
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/15_Ruins_of_Lordaeron_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 11-20
<< Horde
#name 15 Ruins of Lordaeron prerequisites (H)
#displayname Before Ruins of Lordaeron (from level 15)

step
    .goto Silverpine Forest,42.80,40.86
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r
    .accept 447 >>Accept A Recipe For Death
    .target Apothecary Renferrel
step
    .goto Silverpine Forest,35.34,10.38
    >>Kill |cRXP_ENEMY_Mist Creeper|r, |cRXP_ENEMY_Moss Stalker|r or |cRXP_ENEMY_Krethis Shadowspinner|r. Loot |cRXP_LOOT_Skittering Blood|r (A Recipe For Death)
    .complete 447,2
    .mob Mist Creeper
    .mob Moss Stalker
    .mob Krethis Shadowspinner
step
    .goto Silverpine Forest,50.41,18.50
    >>Kill |cRXP_ENEMY_Ferocious Grizzled Bear|r or |cRXP_ENEMY_Giant Grizzled Bear|r. Loot |cRXP_LOOT_Grizzled Bear Heart|r (A Recipe For Death)
    .complete 447,1
    .mob Ferocious Grizzled Bear
    .mob Giant Grizzled Bear
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin 447 >>Turn in A Recipe For Death
    .accept 450 >>Accept A Recipe For Death
    .target Master Apothecary Faranell
step
    .goto Tirisfal Glades,65.49,60.25
    >>Talk to |cRXP_FRIENDLY_Deathguard Linnea|r
    .accept 356 >>Accept Rear Guard Patrol
    .target Deathguard Linnea
step
    .goto Tirisfal Glades,75.81,60.48
    >>Kill |cRXP_ENEMY_Wandering Spirit|r (Rear Guard Patrol)
    >>Kill |cRXP_ENEMY_Bleeding Horror|r (Rear Guard Patrol)
    .complete 356,2
    .complete 356,1
    .mob Wandering Spirit
    .mob Bleeding Horror
step
    .goto Tirisfal Glades,65.49,60.25
    >>Talk to |cRXP_FRIENDLY_Deathguard Linnea|r
    .turnin 356 >>Turn in Rear Guard Patrol
    .accept 99156 >>Accept Rear Guard Patrol
    .target Deathguard Linnea
step
    .goto Tirisfal Glades,82.64,44.61
    >>Kill |cRXP_ENEMY_Riptear|r (elite, bring help). Loot |cRXP_LOOT_Riptear's Heart|r (Rear Guard Patrol)
    .complete 99156,1
    .mob Riptear
step
    .goto Tirisfal Glades,65.49,60.25
    >>Talk to |cRXP_FRIENDLY_Deathguard Linnea|r
    .turnin 99156 >>Turn in Rear Guard Patrol
    .target Deathguard Linnea
step
    .goto Tirisfal Glades,65.25,60.20
    >>Talk to |cRXP_FRIENDLY_Deathguard Kristof|r
    .accept 92422 >>Accept The Wrath of Rath'mael
    .target Deathguard Kristof
step
    .goto Silverpine Forest,42.98,73.18
    >>Open |cRXP_PICK_Berard's Bookshelf|r. Loot |cRXP_LOOT_Berard's Journal|r (A Recipe For Death)
    .complete 450,1
step
    .goto Silverpine Forest,42.80,40.86
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r
    .turnin 450 >>Turn in A Recipe For Death
    .accept 451 >>Accept A Recipe For Death
    .target Apothecary Renferrel
step
    .goto Silverpine Forest,44.52,43.02
    >>Talk to |cRXP_FRIENDLY_Tabitha Heartweaver|r
    .accept 92401 >>Accept A Frightened Request
    .target Tabitha Heartweaver
step
    .goto Silverpine Forest,72.00,36.80
    >>Kill |cRXP_ENEMY_Lake Skulker|r or |cRXP_ENEMY_Elder Lake Skulker|r. Loot |cRXP_LOOT_Lake Skulker Moss|r (A Recipe For Death)
    .complete 451,1
    .mob Lake Skulker
    .mob Elder Lake Skulker
step
    .goto Silverpine Forest,78.50,31.08
    >>Kill |cRXP_ENEMY_Vile Fin Tidecaller|r or |cRXP_ENEMY_Vile Fin Shorecreeper|r. Loot |cRXP_LOOT_Hardened Tumor|r (A Recipe For Death)
    .complete 451,3
    .mob Vile Fin Tidecaller
    .mob Vile Fin Shorecreeper
step
    .goto Silverpine Forest,76.96,24.73
    >>Kill |cRXP_ENEMY_Lake Creeper|r or |cRXP_ENEMY_Elder Lake Creeper|r. Loot |cRXP_LOOT_Lake Creeper Moss|r (A Recipe For Death)
    .complete 451,2
    .mob Lake Creeper
    .mob Elder Lake Creeper
step
    .goto Undercity,58.08,89.51
    >>Talk to |cRXP_FRIENDLY_Morbin Lightbane|r
    .accept 92421 >>Accept Light's Justice
    .target Morbin Lightbane
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin 451 >>Turn in A Recipe For Death
    .target Master Apothecary Faranell
step
    .goto Undercity,46.31,71.91
    >>Talk to |cRXP_FRIENDLY_Theodore Griffs|r
    .accept 95216 >>Accept The New Plague
    .target Theodore Griffs
step
    .goto Undercity,72.41,11.37
    >>|cRXP_WARN_You're at Ruins of Lordaeron. These quests should be in your log:|r
    *A Frightened Request
    *Light's Justice
    *The Wrath of Rath'mael
    *The New Plague
    *You get these inside: Unending Torment, Crest of Lordaeron
    *These open after a visit: Unending Torment (next part)
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/15_Shadowfang_Keep_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 11-20
<< Horde
#name 15 Shadowfang Keep prerequisites (H)
#displayname Before Shadowfang Keep (from level 15)

step
    .goto Undercity,53.74,54.46
    >>|cRXP_WARN_The quests for Shadowfang Keep, and those before them, open between level 15 and 19. This guide picks them all up before you go in, so at level 19 one trip does the most|r
    +Start collecting the quests
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78261 >>Accept The Horn of Xelthos << Rogue
step << Rogue
    .goto Stonetalon Mountains,58.22,51.74
    >>Talk to |cRXP_FRIENDLY_Veenix|r or do what the quest asks there (The Horn of Xelthos)
    +The Horn of Xelthos: part 1 done
    .target Veenix
step
    .goto Undercity,53.74,54.46
    >>Talk to |cRXP_FRIENDLY_Keeper Bel'dugur|r
    .accept 1013 >>Accept The Book of Ur (level 16)
    .target Keeper Bel'dugur
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .accept 1014 >>Accept Arugal Must Die (level 18)
    .target Dalar Dawnweaver
step
    .goto Silverpine Forest,43.42,40.86
    >>Talk to |cRXP_FRIENDLY_High Executor Hadrec|r
    .accept 1098 >>Accept Deathstalkers in Shadowfang (level 18)
    .target High Executor Hadrec
step
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_You're at Shadowfang Keep. These quests should be in your log:|r
    *Deathstalkers in Shadowfang
    *The Book of Ur
    *Arugal Must Die
    *The Horn of Xelthos (Rogue only)
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/17_Blackfathom_Deeps_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 11-20
<< Horde
#name 17 Blackfathom Deeps prerequisites (H)
#displayname Before Blackfathom Deeps (from level 17)

step
    .goto Ashenvale,13.55,12.06
    >>|cRXP_WARN_The quests for Blackfathom Deeps, and those before them, open between level 17 and 22. This guide picks them all up before you go in, so at level 22 one trip does the most|r
    +Start collecting the quests
step << Warlock
    .goto The Barrens,49.31,57.21
    >>Talk to |cRXP_FRIENDLY_Doan Karhan|r
    .accept 1740 >>Accept The Orb of Soran'ruk (level 20) << Warlock
    .target Doan Karhan
step << Warlock
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Enter Shadowfang Keep with a group|r
    >>Kill |cRXP_ENEMY_Shadowfang Darksoul|r. Loot |cRXP_LOOT_Large Soran'ruk Fragment|r (The Orb of Soran'ruk)
    .complete 1740,2
    .mob Shadowfang Darksoul
step
    .goto Ashenvale,13.55,12.06
    >>Kill |cRXP_ENEMY_Blackfathom Tide Priestess|r (elite, bring help) until you get |cRXP_LOOT_Damp Note|r, then use it to start the quest
    .mob Blackfathom Tide Priestess
    .collect 16790,1,6564
    .use 16790
    .accept 6564 >>Accept Allegiance to the Old Gods
step
    .goto Ashenvale,11.56,34.29
    >>Talk to |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin 6564 >>Turn in Allegiance to the Old Gods
    .accept 6565 >>Accept Allegiance to the Old Gods
    .accept 6563 >>Accept The Essence of Aku'Mai
    .accept 6921 >>Accept Amongst the Ruins (level 21)
    .target Je'neu Sancrea
step
    .goto Ashenvale,13.45,12.56
    >>Open |cRXP_PICK_Sapphire of Aku'Mai|r. Loot |cRXP_LOOT_Sapphire of Aku'Mai|r (The Essence of Aku'Mai)
    *The Essence of Aku'Mai: outside the instance, before you go in
    .complete 6563,1
step
    .goto Ashenvale,14.50,14.20
    >>|cRXP_WARN_You're at Blackfathom Deeps. These quests should be in your log:|r
    *Allegiance to the Old Gods
    *Amongst the Ruins
    *The Orb of Soran'ruk (Warlock only)
    *The Essence of Aku'Mai: done already, turn it in when you go to Je'neu Sancrea in Ashenvale
    *You get these inside: Blackfathom Villainy, Baron Aquanis
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/20_Razorfen_Kraul_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 11-20
<< Horde
#name 20 Razorfen Kraul prerequisites (H)
#displayname Before Razorfen Kraul (from level 20)

step
    .goto Undercity,48.82,69.28
    >>|cRXP_WARN_The quests for Razorfen Kraul, and those before them, open between level 20 and 30. This guide picks them all up before you go in, so at level 30 one trip does the most|r
    +Start collecting the quests
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 1109 >>Accept Going, Going, Guano! (level 30)
    .target Master Apothecary Faranell
step
    .goto Thunder Bluff,35.97,59.92
    >>Talk to |cRXP_FRIENDLY_Auld Stonespire|r
    .accept 1102 >>Accept A Vengeful Fate (level 29)
    .target Auld Stonespire
step << Warrior
    .goto The Barrens,44.67,59.42
    >>Talk to |cRXP_FRIENDLY_Ruga Ragetotem|r
    .accept 1824 >>Accept Trial at the Field of Giants << Warrior
    .target Ruga Ragetotem
step << Warrior
    .goto The Barrens,43.74,71.06
    >>Kill |cRXP_ENEMY_Silithid Grub|r, |cRXP_ENEMY_Silithid Swarmer|r or |cRXP_ENEMY_Silithid Creeper|r. Loot |cRXP_LOOT_Twitching Antenna|r (Trial at the Field of Giants)
    .complete 1824,1
    .mob Silithid Grub
    .mob Silithid Swarmer
    .mob Silithid Creeper
step << Warrior
    .goto The Barrens,44.67,59.42
    >>Talk to |cRXP_FRIENDLY_Ruga Ragetotem|r
    .turnin 1824 >>Turn in Trial at the Field of Giants << Warrior
    .target Ruga Ragetotem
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
step << Warrior
    .goto The Barrens,57.23,30.34
    >>Talk to |cRXP_FRIENDLY_Thun'grim Firegaze|r
    .accept 1838 >>Accept Brutal Armor << Warrior
    .target Thun'grim Firegaze
step << Warrior
    .goto Orgrimmar,37.96,37.73
    >>Bring |cRXP_LOOT_Iron Bar|r: from the auction house, a vendor or a profession (Brutal Armor)
    *The arrow points to your next stop
    .complete 1838,3
step << Shaman
    .goto Orgrimmar,37.96,37.73
    >>Talk to |cRXP_FRIENDLY_Searn Firewarder|r
    .accept 1531 >>Accept Call of Air (level 30) << Shaman
    .target Searn Firewarder
step << Warrior
    .goto Stonetalon Mountains,73.30,60.53
    >>Kill |cRXP_ENEMY_Windshear Digger|r, |cRXP_ENEMY_Windshear Overlord|r or |cRXP_ENEMY_Windshear Geomancer|r. Loot |cRXP_LOOT_Smoky Iron Ingot|r (Brutal Armor)
    .complete 1838,1
    .mob Windshear Digger
    .mob Windshear Overlord
    .mob Windshear Geomancer
step << Warrior
    .goto Hillsbrad Foothills,29.67,54.99
    >>Kill |cRXP_ENEMY_Hillsbrad Miner|r. Loot |cRXP_LOOT_Powdered Azurite|r (Brutal Armor)
    .complete 1838,2
    .mob Hillsbrad Miner
step << Shaman
    .goto Thousand Needles,53.54,42.65
    >>Talk to |cRXP_FRIENDLY_Prate Cloudseer|r
    .turnin 1531 >>Turn in Call of Air << Shaman
    .accept 79360 >>Accept Elemental Aid (level 30) << Shaman
    .target Prate Cloudseer
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_You're at Razorfen Kraul. These quests should be in your log:|r
    *Blueleaf Tubers
    *Going, Going, Guano!
    *A Vengeful Fate
    *Brutal Armor (Warrior only)
    *Elemental Aid (Shaman only)
    *You get these inside: Willix the Importer
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/20_The_Deadmines_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 11-20
<< Horde Undead Paladin
#name 20 The Deadmines prerequisites (H)
#displayname Before The Deadmines (from level 20)

step << Undead Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r
    .accept 91858 >>Accept Diplomatic Incident << Undead Paladin
    .target Danitha Morr
step << Undead Paladin
    .goto Silverpine Forest,43.40,41.10
    >>Talk to |cRXP_FRIENDLY_Trevan Rol|r
    .turnin 91858 >>Turn in Diplomatic Incident << Undead Paladin
    .accept 91859 >>Accept A Curious Pair << Undead Paladin
    .target Trevan Rol
step << Undead Paladin
    .goto Silverpine Forest,45.81,41.88
    >>Talk to |cRXP_FRIENDLY_Deathguard Baldren|r
    .turnin 91859 >>Turn in A Curious Pair << Undead Paladin
    .accept 91860 >>Accept A Grim Fate << Undead Paladin
    .target Deathguard Baldren
step << Undead Paladin
    .goto Silverpine Forest,65.02,34.10
    >>Go to |cRXP_PICK_Charred Remains|r and do what the quest asks (A Grim Fate)
    .complete 91860,1
step << Undead Paladin
    .goto Silverpine Forest,65.02,34.10
    >>Click |cRXP_PICK_Charred Remains|r
    .turnin 91860 >>Turn in A Grim Fate << Undead Paladin
    .accept 91861 >>Accept Into Fenris Keep << Undead Paladin
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .turnin 91861 >>Turn in Into Fenris Keep << Undead Paladin
    .accept 91862 >>Accept Lumina Windsinger << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,65.71,24.03
    >>Kill |cRXP_ENEMY_Raging Rot Hide|r, |cRXP_ENEMY_Rot Hide Savage|r or |cRXP_ENEMY_Rot Hide Bruiser|r. Loot |cRXP_LOOT_Fenris Isle Key|r (Lumina Windsinger)
    .complete 91862,1
    .mob Raging Rot Hide
    .mob Rot Hide Savage
    .mob Rot Hide Bruiser
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .turnin 91862 >>Turn in Lumina Windsinger << Undead Paladin
    .accept 96204 >>Accept The Windshaper's Wrath << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,65.55,23.27
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r again (The Windshaper's Wrath)
    +The Windshaper's Wrath: part 1 done
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,65.70,29.70
    >>Escort Lumina Windsinger to safety (The Windshaper's Wrath)
    .complete 96204,1
    .complete 96204,2
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .turnin 96204 >>Turn in The Windshaper's Wrath << Undead Paladin
    .accept 95034 >>Accept The Debt << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r again (The Debt)
    .complete 95034,1
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,43.40,40.99
    >>Talk to |cRXP_FRIENDLY_Lumina Windsinger|r
    .turnin 95034 >>Turn in The Debt << Undead Paladin
    .accept 95036 >>Accept A Moon-Kissed Blade << Undead Paladin
    .target Lumina Windsinger
step << Undead Paladin
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Enter Shadowfang Keep with a group|r
    >>Open |cRXP_PICK_Enchanted Silver Ingot|r. Loot |cRXP_LOOT_Enchanted Silver Ingot|r (A Moon-Kissed Blade)
    .complete 95036,3
step << Undead Paladin
    .goto Ashenvale,11.84,34.47
    >>Get |cRXP_LOOT_Purified Kor Gem|r from |cRXP_FRIENDLY_Ulric Frostveil|r. You may have to buy it or do something for it (A Moon-Kissed Blade)
    .complete 95036,4
    .target Ulric Frostveil
step << Undead Paladin
    .goto Westfall,42.50,71.70
    >>|cRXP_WARN_You're at The Deadmines. These quests should be in your log:|r
    *A Moon-Kissed Blade (Undead Paladin only)
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/24_Excavation_Site_Wetlands_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 21-30
<< Horde
#name 24 Excavation Site: Wetlands prerequisites (H)
#displayname Before Excavation Site: Wetlands (from level 24)

step
    .goto Orgrimmar,57.20,53.32
    >>Talk to |cRXP_FRIENDLY_Borstan|r
    .accept 95697 >>Accept Changing Tastes
    .target Borstan
step
    .goto Arathi Highlands,74.54,35.64
    >>Talk to |cRXP_FRIENDLY_Zaruk|r
    .accept 95663 >>Accept Dragonmaw Rumors
    .target Zaruk
step
    .goto Wetlands,51.48,59.30
    >>Talk to |cRXP_FRIENDLY_Deathstalker Agent|r
    .turnin 95663 >>Turn in Dragonmaw Rumors
    .accept 95682 >>Accept Open the Maw
    .target Deathstalker Agent
step
    .goto Wetlands,47.79,56.16
    >>|cRXP_WARN_You're at Excavation Site: Wetlands. These quests should be in your log:|r
    *Open the Maw
    *Changing Tastes
    *You get these inside: Elder Knowledge
    *These open after a visit: Earthen Echo
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/24_Gnomeregan_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 21-30
<< Horde
#name 24 Gnomeregan prerequisites (H)
#displayname Before Gnomeregan (from level 24)

step
    .goto Orgrimmar,75.99,25.41
    >>|cRXP_WARN_The quests for Gnomeregan, and those before them, open between level 24 and 28. This guide picks them all up before you go in, so at level 28 one trip does the most|r
    +Start collecting the quests
step
    .goto Orgrimmar,75.99,25.41
    >>Talk to |cRXP_FRIENDLY_Nogg|r
    .accept 2841 >>Accept Rig Wars (level 25)
    .target Nogg
step
    .goto Orgrimmar,75.49,25.36
    >>Talk to |cRXP_FRIENDLY_Sovik|r
    .accept 2842 >>Accept Chief Engineer Scooty
    .target Sovik
step
    .goto Stranglethorn Vale,27.60,77.48
    >>Talk to |cRXP_FRIENDLY_Scooty|r
    .turnin 2842 >>Turn in Chief Engineer Scooty
    .accept 2843 >>Accept Gnomer-gooooone!
    .target Scooty
step
    .goto Stranglethorn Vale,27.60,77.48
    >>Talk to |cRXP_FRIENDLY_Scooty|r again (Gnomer-gooooone!)
    .complete 2843,1
    .target Scooty
step
    .goto Stranglethorn Vale,27.60,77.48
    >>Talk to |cRXP_FRIENDLY_Scooty|r
    .turnin 2843 >>Turn in Gnomer-gooooone!
    .target Scooty
step
    .goto Dun Morogh,24.30,39.80
    >>|cRXP_WARN_You're at Gnomeregan. These quests should be in your log:|r
    *Rig Wars
    *You get these inside: A Fine Mess, The Sparklematic 5200!, Grime-Encrusted Ring, Return of the Ring
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/25_City_of_Dalaran_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 21-30
<< Horde
#name 25 City of Dalaran prerequisites (H)
#displayname Before City of Dalaran (from level 25)

step
    .goto Hillsbrad Foothills,62.63,20.65
    >>|cRXP_WARN_The quests for City of Dalaran, and those before them, open between level 25 and 30. This guide picks them all up before you go in, so at level 30 one trip does the most|r
    +Start collecting the quests
step
    .goto Hillsbrad Foothills,62.63,20.65
    >>Talk to |cRXP_FRIENDLY_Melisara|r
    .accept 96986 >>Accept The Grave Knight
    .target Melisara
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .accept 544 >>Accept Prison Break In (level 30)
    .accept 93680 >>Accept Key to the City (level 30)
    .target Magus Wordeen Voidglare
step
    .goto Alterac Mountains,20.34,86.40
    >>Kill |cRXP_ENEMY_Alina|r. Loot |cRXP_LOOT_Bloodstone Shard|r (Prison Break In)
    >>Kill |cRXP_ENEMY_Dermot|r. Loot |cRXP_LOOT_Bloodstone Wedge|r (Prison Break In)
    .complete 544,3
    .complete 544,1
    .mob Alina
    .mob Dermot
step
    .goto Alterac Mountains,16.58,89.03
    >>Kill |cRXP_ENEMY_Kegan Darkmar|r. Loot |cRXP_LOOT_Bloodstone Oval|r (Prison Break In)
    >>Open |cRXP_PICK_Warden's Footlocker|r. Loot |cRXP_LOOT_Grimy Key|r (Key to the City)
    .complete 544,4
    .complete 93680,1
    .mob Kegan Darkmar
step
    .goto Alterac Mountains,20.16,84.28
    >>Kill |cRXP_ENEMY_Ricter|r. Loot |cRXP_LOOT_Bloodstone Marble|r (Prison Break In)
    .complete 544,2
    .mob Ricter
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .turnin 544 >>Turn in Prison Break In
    .turnin 93680 >>Turn in Key to the City
    .accept 545 >>Accept Dalaran Patrols (level 30)
    .target Magus Wordeen Voidglare
step
    .goto Alterac Mountains,25.10,57.50
    >>Kill |cRXP_ENEMY_Dalaran Summoner|r (Dalaran Patrols)
    >>Kill |cRXP_ENEMY_Elemental Slave|r (Dalaran Patrols)
    .complete 545,1
    .complete 545,2
    .mob Dalaran Summoner
    .mob Elemental Slave
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .turnin 545 >>Turn in Dalaran Patrols
    .accept 92434 >>Accept Blood in the Streets (level 30)
    .target Magus Wordeen Voidglare
step
    .goto Undercity,46.61,74.09
    >>Talk to |cRXP_FRIENDLY_Doctor Martin Felben|r
    .accept 96988 >>Accept Source of Power
    .target Doctor Martin Felben
step
    .goto Silverpine Forest,68.62,45.13
    >>Talk to |cRXP_FRIENDLY_Image of Archmage Modera|r or do what the quest asks there (Blood in the Streets)
    .complete 92434,1
    .use 279469
    .target Image of Archmage Modera
step
    .goto Silverpine Forest,68.62,45.13
    >>Talk to |cRXP_FRIENDLY_Image of Archmage Modera|r
    .turnin 92434 >>Turn in Blood in the Streets
    .accept 96984 >>Accept Heart of Disruption
    .target Image of Archmage Modera
step
    .goto Alterac Mountains,8.46,59.21
    >>|cRXP_WARN_You're at City of Dalaran. These quests should be in your log:|r
    *Heart of Disruption
    *The Grave Knight
    *Source of Power
    *You get these inside: Opportunistic Education
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/25_Scarlet_Monastery_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 21-30
<< Horde
#name 25 Scarlet Monastery prerequisites (H)
#displayname Before Scarlet Monastery (from level 25)

step
    .goto Undercity,56.25,92.20
    >>|cRXP_WARN_The quests for Scarlet Monastery, and those before them, open between level 25 and 34. This guide picks them all up before you go in, so at level 34 one trip does the most|r
    +Start collecting the quests
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .accept 78261 >>Accept The Horn of Xelthos << Rogue
step
    .goto Undercity,56.25,92.20
    >>Talk to |cRXP_FRIENDLY_Varimathras|r
    .accept 1048 >>Accept Into The Scarlet Monastery (level 33)
    .target Varimathras
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 1109 >>Accept Going, Going, Guano! (level 30)
    .target Master Apothecary Faranell
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .accept 1149 >>Accept Test of Faith
    .turnin 1149 >>Turn in Test of Faith
    .accept 1150 >>Accept Test of Endurance
    .target Dorn Plainstalker
step
    .goto Thousand Needles,26.60,55.80
    >>Kill |cRXP_ENEMY_Grenka Bloodscreech|r. Loot |cRXP_LOOT_Grenka's Claw|r (Test of Endurance)
    .complete 1150,1
    .mob Grenka Bloodscreech
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .turnin 1150 >>Turn in Test of Endurance
    .accept 1151 >>Accept Test of Strength
    .target Dorn Plainstalker
step
    .goto Thousand Needles,17.10,38.10
    >>Kill |cRXP_ENEMY_Rok'Alim the Pounder|r (elite, bring help). Loot |cRXP_LOOT_Fragments of Rok'Alim|r (Test of Strength)
    .complete 1151,1
    .mob Rok'Alim the Pounder
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Enter Razorfen Kraul with a group|r
    >>Kill |cRXP_ENEMY_Kraul Bat|r, |cRXP_ENEMY_Greater Kraul Bat|r or |cRXP_ENEMY_Blind Hunter|r. Loot |cRXP_LOOT_Kraul Guano|r (Going, Going, Guano!)
    .complete 1109,1
    .mob Kraul Bat
    .mob Greater Kraul Bat
    .mob Blind Hunter
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .turnin 1151 >>Turn in Test of Strength
    .accept 1152 >>Accept Test of Lore
    .target Dorn Plainstalker
step << Orc/Skyborne/Tauren/Troll
    .goto Thunder Bluff,34.40,46.87
    >>Talk to |cRXP_FRIENDLY_Sage Truthseeker|r
    .accept 1049 >>Accept Compendium of the Fallen (level 28) << Orc/Tauren/Troll/Skyborne
    .target Sage Truthseeker
step << Mage
    .goto Thunder Bluff,25.70,14.19
    >>Talk to |cRXP_FRIENDLY_Ursyn Ghull|r
    .accept 1947 >>Accept Journey to the Marsh (level 30) << Mage
    .target Ursyn Ghull
step << Rogue
    .goto Stonetalon Mountains,58.22,51.74
    >>Talk to |cRXP_FRIENDLY_Veenix|r or do what the quest asks there (The Horn of Xelthos)
    +The Horn of Xelthos: part 1 done
    .target Veenix
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r
    .turnin 1152 >>Turn in Test of Lore
    .accept 1154 >>Accept Test of Lore
    .target Braug Dimspirit
step
    .goto Ashenvale,75.57,74.37
    >>Open |cRXP_PICK_The Legacy of the Aspects|r. Loot |cRXP_LOOT_Legacy of the Aspects|r (Test of Lore)
    .complete 1154,1
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r
    .turnin 1154 >>Turn in Test of Lore
    .accept 6627 >>Accept Test of Lore
    .target Braug Dimspirit
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r again (Test of Lore)
    .complete 6627,1
    .target Braug Dimspirit
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r
    .turnin 6627 >>Turn in Test of Lore
    .accept 1159 >>Accept Test of Lore
    .target Braug Dimspirit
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
step << Rogue
    .goto Silverpine Forest,44.80,67.80
    >>|cRXP_WARN_Enter Shadowfang Keep with a group|r
    >>Open |cRXP_PICK_Ornamented Chest|r. Loot |cRXP_LOOT_Horn of Xelthos|r (The Horn of Xelthos)
    .complete 78261,1
    .complete 78261,2
step << Rogue
    .goto Silverpine Forest,47.12,70.99
    >>Click |cRXP_PICK_Dead Drop|r
    .turnin 78261 >>Turn in The Horn of Xelthos << Rogue
    .accept 78307 >>Accept The Horn of Xelthos << Rogue
    .turnin 78307 >>Turn in The Horn of Xelthos << Rogue
    .accept 78676 >>Accept The Eye of Bhossca << Rogue
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin 1109 >>Turn in Going, Going, Guano!
    .accept 1113 >>Accept Hearts of Zeal (level 30)
    .target Master Apothecary Faranell
step
    .goto Undercity,57.80,65.42
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r
    .turnin 1159 >>Turn in Test of Lore
    .accept 1160 >>Accept Test of Lore
    .target Parqual Fintallas
step
    .goto Tirisfal Glades,83.81,32.53
    >>Kill |cRXP_ENEMY_Scarlet Scout|r, |cRXP_ENEMY_Scarlet Magician|r or |cRXP_ENEMY_Scarlet Preserver|r (elite, bring help). Loot |cRXP_LOOT_Heart of Zeal|r (Hearts of Zeal)
    *Hearts of Zeal: outside the instance, before you go in. There is more of it inside
    .complete 1113,1
    .mob Scarlet Scout
    .mob Scarlet Magician
    .mob Scarlet Preserver
step
    .goto Tirisfal Glades,82.60,33.80
    >>|cRXP_WARN_You're at Scarlet Monastery. These quests should be in your log:|r
    *Test of Lore
    *Into The Scarlet Monastery
    *The Eye of Bhossca (Rogue only)
    *Compendium of the Fallen (Orc/Tauren/Troll/Skyborne only)
    *Rituals of Power (Mage only)
    *Hearts of Zeal: done already, turn it in when you go to Master Apothecary Faranell in Undercity
    *You get these inside: Vorrel's Revenge
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/28_Razorfen_Downs_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 21-30
<< Horde
#name 28 Razorfen Downs prerequisites (H)
#displayname Before Razorfen Downs (from level 28)

step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_The quests for Razorfen Downs, and those before them, open between level 28 and 37. This guide picks them all up before you go in, so at level 37 one trip does the most|r
    +Start collecting the quests
step
    .goto The Barrens,42.90,90.20
    >>|cRXP_WARN_Enter Razorfen Kraul with a group|r
    >>Kill |cRXP_ENEMY_Charlga Razorflank|r (elite, bring help) until you get |cRXP_LOOT_Small Scroll|r, then use it to start the quest
    .mob Charlga Razorflank
    .collect 17008,1,6522
    .use 17008
    .accept 6522 >>Accept An Unholy Alliance
step
    .goto Mulgore,34.56,23.00
    >>Talk to |cRXP_FRIENDLY_Sutara Plainstalker|r
    .accept 97196 >>Accept The Coldbringer's Eye (level 34)
    .target Sutara Plainstalker
step
    .goto Undercity,74.05,33.31
    >>Talk to |cRXP_FRIENDLY_Andrew Brownell|r
    .accept 3341 >>Accept Bring the End (level 37)
    .target Andrew Brownell
step
    .goto Undercity,56.25,92.20
    >>Talk to |cRXP_FRIENDLY_Varimathras|r
    .turnin 6522 >>Turn in An Unholy Alliance
    .accept 6521 >>Accept An Unholy Alliance
    .target Varimathras
step
    .goto The Barrens,49.01,94.94
    >>Talk to |cRXP_FRIENDLY_Myriam Moonsinger|r
    .accept 6626 >>Accept A Host of Evil
    .target Myriam Moonsinger
step
    .goto The Barrens,48.40,95.40
    >>Kill |cRXP_ENEMY_Ambassador Malcin|r (elite, bring help). Loot |cRXP_LOOT_Ambassador Malcin's Head|r (An Unholy Alliance)
    *An Unholy Alliance: outside the instance, before you go in
    .complete 6521,1
    .mob Ambassador Malcin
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
    *Bring the End
    *An Unholy Alliance: done already, turn it in when you go to Varimathras in Undercity
    *You get these inside: Scourge of the Downs, Extinguishing the Idol
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/30_The_Drowned_City_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 21-30
<< Horde
#name 30 The Drowned City prerequisites (H)
#displayname Before The Drowned City (from level 30)

step
    .goto Mulgore,32.50,20.66
    >>|cRXP_WARN_The quests for The Drowned City, and those before them, open between level 30 and 34. This guide picks them all up before you go in, so at level 34 one trip does the most|r
    +Start collecting the quests
step
    .goto Mulgore,32.50,20.66
    >>Talk to |cRXP_FRIENDLY_Mazu'kon|r
    .accept 96774 >>Accept Ancient Gurubashi Idol
    .target Mazu'kon
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .accept 95789 >>Accept Shady Saltseers (level 34)
    .accept 95791 >>Accept The Saltseer Captain (level 34)
    .target Krazek
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .accept 629 >>Accept The Vile Reef
    .target Kin'weelay
step
    .goto Stranglethorn Vale,24.82,23.03
    >>Open |cRXP_PICK_Gri'lek the Wanderer|r. Loot |cRXP_LOOT_Tablet Shard|r (The Vile Reef)
    .complete 629,1
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 629 >>Turn in The Vile Reef
    .accept 95748 >>Accept The Gurubashi Legends of Old
    .target Kin'weelay
step
    .goto Stranglethorn Vale,22.95,12.02
    >>Open |cRXP_PICK_Fall of Gurubashi|r. Loot |cRXP_LOOT_The Third Troll Legend|r (The Gurubashi Legends of Old)
    .complete 95748,1
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 95748 >>Turn in The Gurubashi Legends of Old
    .accept 95770 >>Accept Locating the Lost City
    .target Kin'weelay
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r
    .accept 95773 >>Accept Enemies in the Water
    .target Commander Aggro'gosh
step
    .goto Stranglethorn Vale,22.07,27.47
    >>Find the Drowned City Entrance (Locating the Lost City)
    .complete 95770,1
step
    .goto Stranglethorn Vale,23.09,25.96
    >>Kill |cRXP_ENEMY_Brinescale Skirmisher|r. Loot |cRXP_LOOT_Brinescale Trident|r (Enemies in the Water)
    .complete 95773,1
    .mob Brinescale Skirmisher
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 95770 >>Turn in Locating the Lost City
    .accept 95775 >>Accept The Drowned City
    .target Kin'weelay
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r
    .turnin 95773 >>Turn in Enemies in the Water
    .accept 95776 >>Accept The Only Good Brinescale...
    .target Commander Aggro'gosh
step
    .goto Stranglethorn Vale,21.24,27.81
    >>|cRXP_WARN_You're at The Drowned City. These quests should be in your log:|r
    *The Only Good Brinescale...
    *The Drowned City
    *Shady Saltseers
    *The Saltseer Captain
    *Ancient Gurubashi Idol
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/30_Uldaman_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 21-30
<< Horde
#name 30 Uldaman prerequisites (H)
#displayname Before Uldaman (from level 30)

step
    .goto Orgrimmar,59.49,36.57
    >>|cRXP_WARN_The quests for Uldaman, and those before them, open between level 30 and 40. This guide picks them all up before you go in, so at level 40 one trip does the most|r
    +Start collecting the quests
step
    .goto Orgrimmar,59.49,36.57
    >>Talk to |cRXP_FRIENDLY_Dran Droffers|r
    .accept 2283 >>Accept Necklace Recovery (level 37)
    .target Dran Droffers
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
    .goto Undercity,62.32,48.61
    >>Talk to |cRXP_FRIENDLY_Patrick Garrett|r
    .accept 2342 >>Accept Reclaimed Treasures (level 33)
    .target Patrick Garrett
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r
    .accept 2258 >>Accept Badlands Reagent Run (level 36)
    .target Jarkal Mossmeld
step
    .goto Badlands,15.04,61.82
    >>Kill |cRXP_ENEMY_Giant Buzzard|r. Loot |cRXP_LOOT_Buzzard Gizzard|r (Badlands Reagent Run)
    .complete 2258,1
    .mob Giant Buzzard
step
    .goto Badlands,51.22,76.78
    >>Talk to |cRXP_FRIENDLY_Theldurin the Lost|r
    .accept 709 >>Accept Solution to Doom
    .target Theldurin the Lost
step
    .goto Badlands,56.66,60.97
    >>Kill |cRXP_ENEMY_Feral Crag Coyote|r. Loot |cRXP_LOOT_Crag Coyote Fang|r (Badlands Reagent Run)
    .complete 2258,2
    .mob Feral Crag Coyote
step
    .goto Badlands,42.39,52.93
    >>Talk to |cRXP_FRIENDLY_Rigglefuzz|r
    .accept 2418 >>Accept Power Stones
    .target Rigglefuzz
step
    .goto Badlands,15.07,37.57
    >>Kill |cRXP_ENEMY_Lesser Rock Elemental|r or |cRXP_ENEMY_Rock Elemental|r. Loot |cRXP_LOOT_Rock Elemental Shard|r (Badlands Reagent Run)
    .complete 2258,3
    .mob Lesser Rock Elemental
    .mob Rock Elemental
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r
    .turnin 2258 >>Turn in Badlands Reagent Run
    .accept 2202 >>Accept Uldaman Reagent Run (level 36)
    .target Jarkal Mossmeld
step
    .goto Badlands,34.19,18.63
    >>Open |cRXP_PICK_Garrett Family Chest|r. Loot |cRXP_LOOT_Garrett Family Treasure|r (Reclaimed Treasures)
    *Reclaimed Treasures: outside the instance, before you go in
    .complete 2342,1
step
    .goto Badlands,37.57,15.26
    >>Open |cRXP_PICK_Magenta Cap Clusters|r. Loot |cRXP_LOOT_Magenta Fungus Cap|r (Uldaman Reagent Run)
    >>Open |cRXP_PICK_Ancient Chest|r. Loot |cRXP_LOOT_Tablet of Ryun'eh|r (Solution to Doom)
    *Solution to Doom: outside the instance, before you go in
    *Uldaman Reagent Run: outside the instance, before you go in. There is more of it inside
    .complete 2202,1
    .complete 709,1
step
    .goto Badlands,47.40,10.80
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help). Loot |cRXP_LOOT_Shattered Necklace|r (Necklace Recovery)
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help). Loot |cRXP_LOOT_Dentrium Power Stone|r (Power Stones)
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help). Loot |cRXP_LOOT_An'Alleum Power Stone|r (Power Stones)
    *Necklace Recovery, Power Stones: outside the instance, before you go in. There is more of it inside
    .complete 2283,1
    .complete 2418,1
    .complete 2418,2
    .mob Shadowforge Digger
    .mob Shadowforge Surveyor
    .mob Shadowforge Ruffian
step
    .goto Orgrimmar,59.49,36.57
    >>Talk to |cRXP_FRIENDLY_Dran Droffers|r
    .turnin 2283 >>Turn in Necklace Recovery
    .accept 2284 >>Accept Necklace Recovery, Take 2 (level 37)
    .target Dran Droffers
step
    .goto Badlands,44.60,12.10
    >>|cRXP_WARN_You're at Uldaman. These quests should be in your log:|r
    *Necklace Recovery, Take 2
    *Power in Uldaman (Mage only)
    *Solution to Doom: done already, turn it in when you go to Theldurin the Lost in Badlands
    *Uldaman Reagent Run: done already, turn it in when you go to Jarkal Mossmeld in Badlands
    *Reclaimed Treasures: done already, turn it in when you go to Patrick Garrett in Undercity
    *Power Stones: done already, turn it in when you go to Rigglefuzz in Badlands
    *You get these inside: Translating the Journal, The Platinum Discs
    *These open after a visit: Translating the Journal (next part), Find the Gems and Power Source, Deliver the Gems, Necklace Recovery, Take 3
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/38_Kroldok_Stronghold_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 31-40
<< Horde
#name 38 Krol'dok Stronghold prerequisites (H)
#displayname Before Krol'dok Stronghold (from level 38)

step
    .goto 2548,59.39,45.63
    >>|cRXP_WARN_The quests for Krol'dok Stronghold, and those before them, open between level 38 and 40. This guide picks them all up before you go in, so at level 40 one trip does the most|r
    +Start collecting the quests
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r
    .accept 93786 >>Accept A Message in Blood
    .accept 93787 >>Accept Food for the Taking
    .target Krom'rosh
step
    .goto 2548,45.89,80.66
    >>Kill |cRXP_ENEMY_Meadowsbrook Farmhand|r (A Message in Blood)
    >>Open |cRXP_PICK_Feed Satchel|r. Loot |cRXP_LOOT_Feed Satchel|r (Food for the Taking)
    .complete 93786,1
    .complete 93787,1
    .mob Meadowsbrook Farmhand
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 93786 >>Turn in A Message in Blood
    .turnin 93787 >>Turn in Food for the Taking
    .accept 94483 >>Accept Show Them How It's Done
    .target Krom'rosh
step
    .goto 2548,47.84,66.53
    >>Kill |cRXP_ENEMY_Farholde Priest|r (Show Them How It's Done)
    >>Kill |cRXP_ENEMY_Farholde Scout|r (Show Them How It's Done)
    .complete 94483,1
    .complete 94483,2
    .mob Farholde Priest
    .mob Farholde Scout
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 94483 >>Turn in Show Them How It's Done
    .target Krom'rosh
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r
    .accept 94672 >>Accept Encroaching Twilight
    .accept 94680 >>Accept Twilight Missives
    .target Tran'gul
step
    .goto 2548,47.93,47.97
    >>Kill |cRXP_ENEMY_Twilight Raider|r (Encroaching Twilight)
    >>Kill |cRXP_ENEMY_Twilight Neophyte|r (Encroaching Twilight)
    >>Kill |cRXP_ENEMY_Twilight Shadowmancer|r (Encroaching Twilight)
    >>Kill |cRXP_ENEMY_Twilight Shadowmancer|r. Loot |cRXP_LOOT_Twilight Missive|r (Twilight Missives)
    .complete 94672,1
    .complete 94672,3
    .complete 94672,2
    .complete 94680,1
    .mob Twilight Raider
    .mob Twilight Neophyte
    .mob Twilight Shadowmancer
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r
    .turnin 94672 >>Turn in Encroaching Twilight
    .turnin 94680 >>Turn in Twilight Missives
    .accept 94727 >>Accept Digging for Answers
    .target Tran'gul
step
    .goto 2548,49.95,46.99
    >>Talk to |cRXP_FRIENDLY_Clubtoe|r or do what the quest asks there (Digging for Answers)
    .complete 94727,1
    .target Clubtoe
step
    .goto 2548,49.95,46.99
    >>Talk to |cRXP_FRIENDLY_Clubtoe|r
    .turnin 94727 >>Turn in Digging for Answers
    .accept 95417 >>Accept The Purple Ones
    .accept 95602 >>Accept Sickening Lights
    .target Clubtoe
step
    .goto 2548,47.95,48.02
    >>Talk to |cRXP_FRIENDLY_Twilight Brute|r
    .turnin 95417 >>Turn in The Purple Ones
    .accept 95601 >>Accept The Purple Ones
    .target Twilight Brute
step
    .goto 2548,47.19,49.20
    >>Kill |cRXP_ENEMY_Twilight Ritual Circle|r (Sickening Lights)
    >>Kill |cRXP_ENEMY_Twilight Ritualist|r (The Purple Ones)
    >>Kill |cRXP_ENEMY_Empowered Brute|r (The Purple Ones)
    .complete 95602,1
    .complete 95601,2
    .complete 95601,1
    .mob Twilight Ritual Circle
    .mob Twilight Ritualist
    .mob Empowered Brute
step
    .goto 2548,49.95,46.99
    >>Talk to |cRXP_FRIENDLY_Clubtoe|r
    .turnin 95602 >>Turn in Sickening Lights
    .turnin 95601 >>Turn in The Purple Ones
    .accept 95427 >>Accept Twilight No More!
    .target Clubtoe
step
    .goto 2548,44.85,51.20
    >>Kill |cRXP_ENEMY_Chogg'Zac|r (elite, bring help). Loot |cRXP_LOOT_Chogg's Head|r (Twilight No More!)
    >>Kill |cRXP_ENEMY_Chogg'Zac|r (elite, bring help). Loot |cRXP_LOOT_Zac's Head|r (Twilight No More!)
    .complete 95427,1
    .complete 95427,2
    .mob Chogg'Zac
step
    .goto 2548,49.95,46.99
    >>Talk to |cRXP_FRIENDLY_Clubtoe|r
    .turnin 95427 >>Turn in Twilight No More!
    .accept 95418 >>Accept Spread the Word
    .target Clubtoe
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r
    .turnin 95418 >>Turn in Spread the Word
    .accept 95420 >>Accept Land of Giants
    .target Tran'gul
step
    .goto 2548,64.50,14.69
    >>Talk to |cRXP_FRIENDLY_Clugfist|r
    .turnin 95420 >>Turn in Land of Giants
    .accept 95424 >>Accept Might Makes Right
    .accept 95425 >>Accept Unworthy Champion
    .target Clugfist
step
    .goto 2548,75.38,27.41
    >>Kill |cRXP_ENEMY_Twilight Firecaller|r (Might Makes Right)
    >>Kill |cRXP_ENEMY_Twilight Mauler|r (Might Makes Right)
    >>Kill |cRXP_ENEMY_Klunk|r. Loot |cRXP_LOOT_Skullbasher|r (Unworthy Champion)
    .complete 95424,2
    .complete 95424,1
    .complete 95425,1
    .mob Twilight Firecaller
    .mob Twilight Mauler
    .mob Klunk
step
    .goto 2548,64.50,14.69
    >>Talk to |cRXP_FRIENDLY_Clugfist|r
    .turnin 95424 >>Turn in Might Makes Right
    .turnin 95425 >>Turn in Unworthy Champion
    .accept 95428 >>Accept Clugfist's Decree
    .target Clugfist
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 95428 >>Turn in Clugfist's Decree
    .accept 94744 >>Accept The Wayward Warrior
    .target Krom'rosh
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .turnin 94744 >>Turn in The Wayward Warrior
    .accept 94745 >>Accept Carving a Path
    .accept 94748 >>Accept Break Their Chains
    .target Da'grosh
step
    .goto 2548,29.53,43.40
    >>Kill |cRXP_ENEMY_Twilight Fanatic|r (Carving a Path)
    >>Kill |cRXP_ENEMY_Twilight Champion|r (Carving a Path)
    >>Kill |cRXP_ENEMY_Twilight Corrupter|r (Carving a Path)
    >>Go to |cRXP_PICK_Rog'mar Scout|r and do what the quest asks (Break Their Chains)
    .complete 94745,1
    .complete 94745,3
    .complete 94745,2
    .complete 94748,1
    .mob Twilight Fanatic
    .mob Twilight Champion
    .mob Twilight Corrupter
    .target Rog'mar Scout
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .turnin 94745 >>Turn in Carving a Path
    .turnin 94748 >>Turn in Break Their Chains
    .accept 94768 >>Accept Bring Me His Head
    .target Da'grosh
step
    .goto 2548,25.95,44.24
    >>Kill |cRXP_ENEMY_Overlord Kilgar|r (elite, bring help). Loot |cRXP_LOOT_Kilgar's Head|r (Bring Me His Head)
    .complete 94768,1
    .mob Overlord Kilgar
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .turnin 94768 >>Turn in Bring Me His Head
    .accept 94975 >>Accept A Token of Vengeance
    .accept 95278 >>Accept It Is Time, Brother...
    .target Da'grosh
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 95278 >>Turn in It Is Time, Brother...
    .accept 94968 >>Accept Eye of Mugg (level 40)
    .target Krom'rosh
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r
    .accept 94972 >>Accept Tome of Twilight (level 39)
    .target Tran'gul
step
    .goto 2548,37.45,37.30
    >>|cRXP_WARN_You're at Krol'dok Stronghold. These quests should be in your log:|r
    *A Token of Vengeance
    *Tome of Twilight
    *Eye of Mugg
    *You get these inside: Krol'dok Moulding
    *These open after a visit: Key Ingredients
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/39_Maraudon_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 31-40
<< Horde
#name 39 Maraudon prerequisites (H)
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
    .goto Orgrimmar,39.16,86.27
    >>Talk to |cRXP_FRIENDLY_Uthel'nay|r
    .accept 7068 >>Accept Shadowshard Fragments
    .target Uthel'nay
step
    .goto Mulgore,32.63,24.20
    >>Talk to |cRXP_FRIENDLY_Olana Brighthoof|r
    .accept 96776 >>Accept An'she's Radiance (level 43)
    .target Olana Brighthoof
step
    .goto Desolace,62.20,39.63
    >>Talk to |cRXP_FRIENDLY_Willow|r
    .accept 7028 >>Accept Twisted Evils (level 41)
    .target Willow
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
step
    .goto Desolace,26.87,77.67
    >>Talk to |cRXP_FRIENDLY_Selendra|r
    .accept 7064 >>Accept Corruption of Earth and Seed (level 45)
    .target Selendra
step
    .goto Desolace,23.22,70.33
    >>Talk to |cRXP_FRIENDLY_Vark Battlescar|r
    .accept 7029 >>Accept Vyletongue Corruption (level 41)
    .target Vark Battlescar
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
    .complete 7068,1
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
    *An'she's Radiance
    *Shadowshard Fragments: done already, turn it in when you go to Uthel'nay in Orgrimmar
    *You get these inside: The Scepter of Celebras, Seed of Life
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/40_ZulFarrak_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 31-40
<< Horde
#name 40 Zul'Farrak prerequisites (H)
#displayname Before Zul'Farrak (from level 40)

step
    .goto The Hinterlands,23.00,57.71
    >>|cRXP_WARN_The quests for Zul'Farrak, and those before them, open between level 40 and 45. This guide picks them all up before you go in, so at level 45 one trip does the most|r
    +Start collecting the quests
step
    .goto The Hinterlands,23.00,57.71
    >>Click |cRXP_PICK_Venom Bottle|r
    .accept 2933 >>Accept Venom Bottles
step << Rogue
    .goto Alterac Mountains,84.45,80.32
    >>Talk to |cRXP_FRIENDLY_Fahrad|r
    .accept 80526 >>Accept Fool Me Twice (level 45) << Rogue
    .turnin 80526 >>Turn in Fool Me Twice << Rogue
    .accept 80411 >>Accept The Talisman of Kazdor (level 45) << Rogue
    .target Fahrad
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .turnin 2933 >>Turn in Venom Bottles
    .accept 2934 >>Accept Undamaged Venom Sac
    .target Apothecary Lydon
step
    .goto The Hinterlands,34.76,68.27
    >>Kill |cRXP_ENEMY_Witherbark Broodguard|r. Loot |cRXP_LOOT_Undamaged Venom Sac|r (Undamaged Venom Sac)
    .complete 2934,1
    .mob Witherbark Broodguard
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .turnin 2934 >>Turn in Undamaged Venom Sac
    .accept 2935 >>Accept Consult Master Gadrin
    .target Apothecary Lydon
step << Mage
    .goto Undercity,73.40,33.00
    >>Talk to |cRXP_FRIENDLY_Owen Thadd|r
    .accept 82084 >>Accept A Lesson in Literacy (level 42) << Mage
    .target Owen Thadd
step
    .goto Undercity,85.14,10.03
    >>Talk to |cRXP_FRIENDLY_Anastasia Hartwell|r
    .accept 2861 >>Accept Tabetha's Task
    .target Anastasia Hartwell
step << Mage
    .goto The Hinterlands,53.60,49.20
    >>Kill |cRXP_ENEMY_Savage Owlbeast|r or |cRXP_ENEMY_Primitive Owlbeast|r. Loot |cRXP_LOOT_Pristine Owlbeast Quill|r (A Lesson in Literacy)
    .complete 82084,1
    .mob Savage Owlbeast
    .mob Primitive Owlbeast
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .accept 3520 >>Accept Screecher Spirits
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
    .goto Mulgore,32.50,20.66
    >>Talk to |cRXP_FRIENDLY_Mazu'kon|r
    .accept 96775 >>Accept Zum'rah's Head (level 42)
    .target Mazu'kon
step
    .goto Durotar,55.95,74.72
    >>Talk to |cRXP_FRIENDLY_Master Gadrin|r
    .turnin 2935 >>Turn in Consult Master Gadrin
    .accept 2936 >>Accept The Spider God
    .target Master Gadrin
step
    .goto Dustwallow Marsh,46.06,57.09
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin 2861 >>Turn in Tabetha's Task
    .accept 2846 >>Accept Tiara of the Deep
    .target Tabetha
step
    .goto Thousand Needles,78.14,77.12
    >>Talk to |cRXP_FRIENDLY_Wizzle Brassbolts|r
    .accept 2770 >>Accept Gahz'rilla
    .target Wizzle Brassbolts
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3520 >>Turn in Screecher Spirits
    .accept 3527 >>Accept The Prophecy of Mosh'aru
    .target Yeh'kinya
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .accept 2768 >>Accept Divino-matic Rod
    .target Chief Engineer Bilgewhizzle
step
    .goto Tanaris,51.41,28.75
    >>Talk to |cRXP_FRIENDLY_Trenton Lighthammer|r
    .accept 3042 >>Accept Troll Temper
    .target Trenton Lighthammer
step
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r
    .accept 2865 >>Accept Scarab Shells
    .target Tran'rek
step
    .goto Tanaris,38.70,20.10
    >>|cRXP_WARN_You're at Zul'Farrak. These quests should be in your log:|r
    *Scarab Shells
    *The Spider God
    *Troll Temper
    *Tiara of the Deep
    *Zum'rah's Head
    *Divino-matic Rod
    *The Prophecy of Mosh'aru
    *Gahz'rilla
    *A Lesson in Literacy (Mage only)
    *The Talisman of Kazdor (Rogue only)
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/42_The_Temple_of_AtalHakkar_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 41-50
<< Horde
#name 42 The Temple of Atal'Hakkar prerequisites (H)
#displayname Before The Temple of Atal'Hakkar (from level 42)

step
    .goto Tanaris,66.99,22.36
    >>|cRXP_WARN_The quests for The Temple of Atal'Hakkar, and those before them, open between level 42 and 50. This guide picks them all up before you go in, so at level 50 one trip does the most|r
    +Start collecting the quests
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .accept 3520 >>Accept Screecher Spirits
    .target Yeh'kinya
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .accept 9052 >>Accept Bloodpetal Poison (level 50) << Druid
    .target Torwa Pathfinder
step << Druid
    .goto Un'Goro Crater,61.93,23.73
    >>Open |cRXP_PICK_Bloodpetal Sprout|r. Loot |cRXP_LOOT_Bloodcap|r (Bloodpetal Poison)
    .complete 9052,2
step
    .goto Un'Goro Crater,45.54,8.72
    >>Talk to |cRXP_FRIENDLY_Larion|r
    .accept 4145 >>Accept Larion and Muigin (level 47)
    .target Larion
step
    .goto Un'Goro Crater,36.38,23.46
    >>Kill |cRXP_ENEMY_Bloodpetal Trapper|r (Larion and Muigin)
    .complete 4145,2
    .mob Bloodpetal Trapper
step
    .goto Un'Goro Crater,44.59,27.01
    >>Kill |cRXP_ENEMY_Bloodpetal Flayer|r (Larion and Muigin)
    .complete 4145,3
    .mob Bloodpetal Flayer
step << Druid
    .goto Un'Goro Crater,48.33,81.52
    >>Kill |cRXP_ENEMY_Gorishi Wasp|r or |cRXP_ENEMY_Gorishi Stinger|r. Loot |cRXP_LOOT_Gorishi Sting|r (Bloodpetal Poison)
    .complete 9052,1
    .mob Gorishi Wasp
    .mob Gorishi Stinger
step << Druid
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 9052 >>Turn in Bloodpetal Poison << Druid
    .accept 9051 >>Accept Toxic Test (level 50) << Druid
    .target Torwa Pathfinder
step
    .goto Un'Goro Crater,59.90,36.61
    >>Kill |cRXP_ENEMY_Bloodpetal Lasher|r (Larion and Muigin)
    >>Kill |cRXP_ENEMY_Bloodpetal Thresher|r (Larion and Muigin)
    .complete 4145,1
    .complete 4145,4
    .mob Bloodpetal Lasher
    .mob Bloodpetal Thresher
step
    .goto Un'Goro Crater,45.54,8.72
    >>Talk to |cRXP_FRIENDLY_Larion|r
    .turnin 4145 >>Turn in Larion and Muigin
    .accept 4147 >>Accept Marvon's Workshop (level 47)
    .target Larion
step << Druid
    .goto Un'Goro Crater,34.60,22.37
    >>Go to |cRXP_PICK_Devilsaur|r and do what the quest asks (Toxic Test)
    .complete 9051,1
    .use 22432
    .target Devilsaur
step
    .goto Feralas,58.19,57.76
    >>Go to |cRXP_PICK_Screecher Spirit|r and do what the quest asks (Screecher Spirits)
    .complete 3520,1
    .use 10699
    .target Screecher Spirit
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .accept 3380 >>Accept The Sunken Temple (level 46)
    .target Witch Doctor Uzer'i
step << Shaman
    .goto Thunder Bluff,21.99,18.80
    >>Talk to |cRXP_FRIENDLY_Beram Skychaser|r
    .accept 8410 >>Accept Elemental Mastery (level 50) << Shaman
    .target Beram Skychaser
step << Hunter
    .goto Thunder Bluff,57.30,89.79
    >>Talk to |cRXP_FRIENDLY_Holt Thunderhorn|r
    .accept 8151 >>Accept The Hunter's Charm (level 50) << Hunter
    .target Holt Thunderhorn
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3520 >>Turn in Screecher Spirits
    .accept 3527 >>Accept The Prophecy of Mosh'aru
    .target Yeh'kinya
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin 3380 >>Turn in The Sunken Temple
    .accept 3444 >>Accept The Stone Circle (level 46)
    .target Marvon Rivetseeker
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
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3527 >>Turn in The Prophecy of Mosh'aru
    .accept 4787 >>Accept The Ancient Egg
    .target Yeh'kinya
step
    .goto The Barrens,62.45,38.73
    >>Talk to |cRXP_FRIENDLY_Liv Rizzlefix|r
    .turnin 4147 >>Turn in Marvon's Workshop
    .accept 4146 >>Accept Zapper Fuel (level 47)
    .target Liv Rizzlefix
step
    .goto The Barrens,62.50,38.54
    >>Open |cRXP_PICK_Marvon's Chest|r. Loot |cRXP_LOOT_Stone Circle|r (The Stone Circle)
    .complete 3444,1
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
step << Warlock
    .goto Orgrimmar,48.47,45.43
    >>Talk to |cRXP_FRIENDLY_Zevrost|r
    .accept 8419 >>Accept An Imp's Request (level 50) << Warlock
    .target Zevrost
step << Shaman
    .goto Ashenvale,49.80,71.10
    >>Kill |cRXP_ENEMY_Befouled Water Elemental|r. Loot |cRXP_LOOT_Elemental Water|r (Elemental Mastery)
    .complete 8410,4
    .mob Befouled Water Elemental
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
step << Shaman
    .goto Felwood,42.46,41.17
    >>Kill |cRXP_ENEMY_Entropic Beast|r or |cRXP_ENEMY_Entropic Horror|r. Loot |cRXP_LOOT_Elemental Fire|r (Elemental Mastery)
    .complete 8410,2
    .mob Entropic Beast
    .mob Entropic Horror
step << Warlock
    .goto Felwood,41.36,45.02
    >>Talk to |cRXP_FRIENDLY_Impsy|r
    .turnin 8421 >>Turn in The Wrong Stuff << Warlock
    .accept 8422 >>Accept Trolls of a Feather (level 50) << Warlock
    .target Impsy
step << Warrior
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .accept 8423 >>Accept Warrior Kinship (level 50) << Warrior
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r
    .accept 1424 >>Accept Pool of Tears
    .target Fel'zerul
step
    .goto Swamp of Sorrows,68.04,52.84
    >>Open |cRXP_PICK_Atal'ai Artifact|r. Loot |cRXP_LOOT_Atal'ai Artifact|r (Pool of Tears)
    .complete 1424,1
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r
    .turnin 1424 >>Turn in Pool of Tears
    .accept 1429 >>Accept The Atal'ai Exile
    .target Fel'zerul
step
    .goto The Hinterlands,57.58,86.79
    >>Open |cRXP_PICK_Ancient Egg|r. Loot |cRXP_LOOT_Ancient Egg|r (The Ancient Egg)
    .complete 4787,1
step
    .goto The Hinterlands,33.75,75.21
    >>Talk to |cRXP_FRIENDLY_Atal'ai Exile|r
    .turnin 1429 >>Turn in The Atal'ai Exile
    .accept 1444 >>Accept Return to Fel'Zerul
    .accept 1446 >>Accept Jammal'an the Prophet
    .target Atal'ai Exile
step << Shaman
    .goto Alterac Mountains,23.31,54.14
    >>Kill |cRXP_ENEMY_Elemental Slave|r. Loot |cRXP_LOOT_Elemental Earth|r (Elemental Mastery)
    .complete 8410,3
    .mob Elemental Slave
step << Shaman
    .goto Alterac Mountains,80.32,62.14
    >>Kill |cRXP_ENEMY_Cyclonian|r (elite, bring help). Loot |cRXP_LOOT_Elemental Air|r (Elemental Mastery)
    .complete 8410,1
    .mob Cyclonian
step << Shaman
    .goto Alterac Mountains,80.50,66.92
    >>Talk to |cRXP_FRIENDLY_Bath'rah the Windwatcher|r
    .turnin 8410 >>Turn in Elemental Mastery << Shaman
    .accept 8412 >>Accept Spirit Totem (level 50) << Shaman
    .target Bath'rah the Windwatcher
step << Shaman
    .goto Western Plaguelands,63.73,49.75
    >>Kill |cRXP_ENEMY_Plague Lurker|r. Loot |cRXP_LOOT_Bloodshot Spider Eye|r (Spirit Totem)
    >>Kill |cRXP_ENEMY_Diseased Grizzly|r. Loot |cRXP_LOOT_Thick Black Claw|r (Spirit Totem)
    .complete 8412,1
    .complete 8412,2
    .mob Plague Lurker
    .mob Diseased Grizzly
step << Shaman
    .goto Alterac Mountains,80.50,66.92
    >>Talk to |cRXP_FRIENDLY_Bath'rah the Windwatcher|r
    .turnin 8412 >>Turn in Spirit Totem << Shaman
    .accept 8413 >>Accept Da Voodoo (level 50) << Shaman
    .target Bath'rah the Windwatcher
step << Rogue
    .goto Alterac Mountains,86.02,78.88
    >>Talk to |cRXP_FRIENDLY_Lord Jorach Ravenholdt|r
    .accept 8234 >>Accept Sealed Azure Bag (level 50) << Rogue
    .target Lord Jorach Ravenholdt
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin 3444 >>Turn in The Stone Circle
    .accept 3446 >>Accept Into the Depths (level 46)
    .accept 3447 >>Accept Secret of the Circle (level 46)
    .target Marvon Rivetseeker
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 4787 >>Turn in The Ancient Egg
    .accept 3528 >>Accept The God Hakkar
    .target Yeh'kinya
step << Mage
    .goto Azshara,58.02,28.18
    >>Kill |cRXP_ENEMY_Blood Elf Reclaimer|r or |cRXP_ENEMY_Blood Elf Surveyor|r. Loot |cRXP_LOOT_Glittering Dust|r (Magic Dust)
    .complete 8251,1
    .mob Blood Elf Reclaimer
    .mob Blood Elf Surveyor
step << Rogue
    .goto Azshara,47.37,29.62
    >>Kill |cRXP_ENEMY_Blackmaw Shaman|r or |cRXP_ENEMY_Timbermaw Shaman|r. Loot |cRXP_LOOT_Sealed Azure Bag|r (Sealed Azure Bag)
    .complete 8234,1
    .mob Blackmaw Shaman
    .mob Timbermaw Shaman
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
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r
    .turnin 1444 >>Turn in Return to Fel'Zerul
    .accept 1445 >>Accept The Temple of Atal'Hakkar
    .target Fel'zerul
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
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_You're at The Temple of Atal'Hakkar. These quests should be in your log:|r
    *The Temple of Atal'Hakkar
    *Into the Depths
    *Secret of the Circle
    *Zapper Fuel
    *Jammal'an the Prophet
    *The God Hakkar
    *The Green Drake (Hunter only)
    *The Azure Key (Rogue only)
    *Destroy Morphaz (Mage only)
    *Blood of Morphaz (Priest only)
    *Da Voodoo (Shaman only)
    *Trolls of a Feather (Warlock only)
    *Voodoo Feathers (Warrior only)
    *A Better Ingredient (Druid only)
    *You get these inside: The Essence of Eranikus
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/47_Blackmaw_Hold_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 41-50
<< Horde
#name 47 Blackmaw Hold prerequisites (H)
#displayname Before Blackmaw Hold (from level 47)

step
    .goto Azshara,42.40,42.62
    >>|cRXP_WARN_The quests for Blackmaw Hold, and those before them, open between level 47 and 55. This guide picks them all up before you go in, so at level 55 one trip does the most|r
    +Start collecting the quests
step << Paladin
    .goto Tirisfal Glades,17.58,67.60
    >>Talk to |cRXP_FRIENDLY_Knight of Mourning|r
    .accept 99187 >>Accept The Reliquary of Tyr (level 50) << Paladin
    .target Knight of Mourning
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
    .goto Azshara,22.56,51.42
    >>Talk to |cRXP_FRIENDLY_Jediga|r
    .accept 92346 >>Accept Beneath Nordrassil
    .target Jediga
step
    .goto Thunder Bluff,75.65,31.61
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .turnin 92346 >>Turn in Beneath Nordrassil
    .accept 92343 >>Accept Get to the Roots of It
    .target Nara Wildmane
step
    .goto Mulgore,33.40,22.58
    >>Talk to |cRXP_FRIENDLY_Muln Earthfury|r
    .accept 97198 >>Accept Blackmaw Magic (level 52)
    .target Muln Earthfury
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
    .goto Azshara,38.58,33.22
    >>|cRXP_WARN_You're at Blackmaw Hold. These quests should be in your log:|r
    *The Twin Bears
    *Get to the Roots of It
    *Claws That Rend, Tusks that Gore
    *Blackmaw Magic
    *Blackmaw Reclamation
    *The Reliquary of Tyr (Paladin only)
    *A Lost Memento: done already, turn it in when you go to Unele in Azshara
    *Blackmaw Pouches: done already, turn it in when you go to Ekkal in Azshara
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/47_Blackrock_Depths_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 41-50
<< Horde
#name 47 Blackrock Depths prerequisites (H)
#displayname Before Blackrock Depths (from level 47)

step
    .goto Mulgore,33.35,22.54
    >>|cRXP_WARN_The quests for Blackrock Depths, and those before them, open between level 47 and 52. This guide picks them all up before you go in, so at level 52 one trip does the most|r
    *Bring Gromsblood for The Love Potion
    +Start collecting the quests
step
    .goto Mulgore,33.35,22.54
    >>Talk to |cRXP_FRIENDLY_Alaana Stormwalker|r
    .accept 97197 >>Accept Fragment of the Firelands
    .target Alaana Stormwalker
step
    .goto Badlands,3.33,48.26
    >>Talk to |cRXP_FRIENDLY_Thunderheart|r
    .accept 3906 >>Accept Disharmony of Flame (level 48)
    .target Thunderheart
step
    .goto Badlands,3.02,47.81
    >>Talk to |cRXP_FRIENDLY_Hierophant Theodora Mulvadania|r
    .accept 4061 >>Accept The Rise of the Machines (level 52)
    .target Hierophant Theodora Mulvadania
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
    .goto Searing Gorge,34.80,85.30
    >>Kill |cRXP_ENEMY_Overmaster Pyron|r (elite, bring help) (Disharmony of Flame)
    .complete 3906,1
    .mob Overmaster Pyron
step
    .goto Burning Steppes,28.96,28.93
    >>Talk to |cRXP_FRIENDLY_Franclorn Forgewright|r
    .accept 3801 >>Accept Dark Iron Legacy (level 48)
    .turnin 3801 >>Turn in Dark Iron Legacy
    .accept 3802 >>Accept Dark Iron Legacy (level 48)
    .target Franclorn Forgewright
step
    .goto Burning Steppes,62.77,34.99
    >>Kill |cRXP_ENEMY_War Reaver|r or |cRXP_ENEMY_Greater Obsidian Elemental|r. Loot |cRXP_LOOT_Fractured Elemental Shard|r (The Rise of the Machines)
    .complete 4061,1
    .mob War Reaver
    .mob Greater Obsidian Elemental
step
    .goto Burning Steppes,65.15,23.91
    >>Talk to |cRXP_FRIENDLY_Maxwort Uberglint|r
    .accept 4123 >>Accept The Heart of the Mountain (level 50)
    .target Maxwort Uberglint
step
    .goto Burning Steppes,66.06,21.95
    >>Talk to |cRXP_FRIENDLY_Yuka Screwspigot|r
    .accept 4136 >>Accept Ribbly Screwspigot (level 48)
    .target Yuka Screwspigot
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
    .goto Badlands,3.33,48.26
    >>Talk to |cRXP_FRIENDLY_Thunderheart|r
    .turnin 3906 >>Turn in Disharmony of Flame
    .accept 3907 >>Accept Disharmony of Fire (level 48)
    .target Thunderheart
step
    .goto Badlands,3.02,47.81
    >>Talk to |cRXP_FRIENDLY_Hierophant Theodora Mulvadania|r
    .turnin 4061 >>Turn in The Rise of the Machines
    .accept 4062 >>Accept The Rise of the Machines (level 52)
    .target Hierophant Theodora Mulvadania
step
    .goto Badlands,2.90,47.76
    >>Talk to |cRXP_FRIENDLY_Shadowmage Vivian Lagrave|r
    .accept 4134 >>Accept Lost Thunderbrew Recipe (level 50)
    .accept 7201 >>Accept The Last Element (level 48)
    .target Shadowmage Vivian Lagrave
step
    .goto Badlands,3.74,47.43
    >>Click |cRXP_PICK_WANTED|r
    .accept 4081 >>Accept KILL ON SIGHT: Dark Iron Dwarves (level 48)
step
    .goto Badlands,5.96,47.73
    >>Talk to |cRXP_FRIENDLY_Galamav the Marksman|r
    .accept 3981 >>Accept Commander Gor'shak (level 48)
    .target Galamav the Marksman
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 4062 >>Turn in The Rise of the Machines
    .accept 4063 >>Accept The Rise of the Machines (level 52)
    .target Lotwil Veriatus
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_You're at Blackrock Depths. These quests should be in your log:|r
    *Dark Iron Legacy
    *Commander Gor'shak
    *KILL ON SIGHT: Dark Iron Dwarves
    *Ribbly Screwspigot
    *The Last Element
    *The Heart of the Mountain
    *Lost Thunderbrew Recipe
    *Fragment of the Firelands
    *Disharmony of Fire
    *A Taste of Flame
    *The Rise of the Machines
    *You get these inside: What Is Going On?, The Love Potion, Ever After
    *These open after a visit: The Eastern Kingdoms, KILL ON SIGHT: High Ranking Dark Iron Officials, Precarious Predicament, Grark Lorkrub, Operation: Death to Angerforge, The Royal Rescue, The Princess Saved?
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/48_Alcaz_Prison_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 41-50
<< Horde
#name 48 Alcaz Prison prerequisites (H)
#displayname Before Alcaz Prison (from level 48)

step
    .goto Dustwallow Marsh,35.21,30.66
    >>Talk to |cRXP_FRIENDLY_Nazeer Bloodpike|r
    .accept 95284 >>Accept The Elite of the Elite
    .target Nazeer Bloodpike
step
    .goto Dustwallow Marsh,70.30,18.85
    >>Talk to |cRXP_FRIENDLY_Sergeant Ulka|r
    .turnin 95284 >>Turn in The Elite of the Elite
    .accept 95285 >>Accept Right Place, Wrong Time
    .target Sergeant Ulka
step
    .goto Dustwallow Marsh,70.30,18.85
    >>Talk to |cRXP_FRIENDLY_Sergeant Ulka|r again (Right Place, Wrong Time)
    .complete 95285,1
    .target Sergeant Ulka
step
    .goto Dustwallow Marsh,70.30,18.85
    >>Talk to |cRXP_FRIENDLY_Sergeant Ulka|r
    .turnin 95285 >>Turn in Right Place, Wrong Time
    .accept 95309 >>Accept No Orc Left Behind
    .accept 96332 >>Accept A Little Payback
    .accept 96334 >>Accept Blood Red Bandanas
    .target Sergeant Ulka
step
    .goto Dustwallow Marsh,75.27,14.09
    >>|cRXP_WARN_You're at Alcaz Prison. These quests should be in your log:|r
    *No Orc Left Behind
    *A Little Payback
    *Blood Red Bandanas
    *You get these inside: The Honor of the Kor'kron, The Man in the Iron Chains, More Valuable Than Gold, Bad News for Folkar
    *These open after a visit: Thrall Needs to Know, State Secrets
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/50_Blackrock_Spire_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 41-50
<< Horde
#name 50 Blackrock Spire prerequisites (H)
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
    .goto Swamp of Sorrows,69.90,53.50
    >>|cRXP_WARN_Enter The Temple of Atal'Hakkar with a group|r
    >>Get |cRXP_LOOT_Filled Egg of Hakkar|r. Check the quest log for where. You need |cRXP_LOOT_Egg of Hakkar|r for this, which the quest gives you (The God Hakkar)
    .complete 3528,1
    .use 10465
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
    .goto Eastern Plaguelands,63.43,7.84
    >>Open |cRXP_PICK_Third Mosh'aru Tablet|r. Loot |cRXP_LOOT_Third Mosh'aru Tablet|r (The Lost Tablets of Mosh'aru)
    >>Open |cRXP_PICK_Fourth Mosh'aru Tablet|r. Loot |cRXP_LOOT_Fourth Mosh'aru Tablet|r (The Lost Tablets of Mosh'aru)
    .complete 5065,1
    .complete 5065,2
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
    .goto Badlands,5.96,47.73
    >>Talk to |cRXP_FRIENDLY_Galamav the Marksman|r
    .accept 4724 >>Accept The Pack Mistress (level 55)
    .target Galamav the Marksman
step
    .goto Badlands,5.88,47.63
    >>Talk to |cRXP_FRIENDLY_Lexlort|r
    .accept 4981 >>Accept Operative Bijou (level 55)
    .target Lexlort
step
    .goto Badlands,5.81,47.52
    >>Talk to |cRXP_FRIENDLY_Warlord Goretooth|r
    .accept 4903 >>Accept Warlord's Command (level 55)
    .target Warlord Goretooth
step
    .goto Badlands,2.90,47.76
    >>Talk to |cRXP_FRIENDLY_Shadowmage Vivian Lagrave|r
    .accept 4768 >>Accept The Darkstone Tablet (level 57)
    .target Shadowmage Vivian Lagrave
step
    .goto Burning Steppes,65.89,21.92
    >>Talk to |cRXP_FRIENDLY_Kibler|r
    .accept 4862 >>Accept En-Ay-Es-Tee-Why (level 55)
    .accept 4729 >>Accept Kibler's Exotic Pets (level 55)
    .target Kibler
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4810 >>Turn in Return to Tinkee
    .accept 4734 >>Accept Egg Freezing (level 57)
    .target Tinkee Steamboil
step
    .goto Burning Steppes,65.01,23.76
    >>Talk to |cRXP_FRIENDLY_Ragged John|r
    .accept 4866 >>Accept Mother's Milk (level 55)
    .target Ragged John
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_You're at Blackrock Spire. These quests should be in your log:|r
    *The Final Tablets
    *The Pack Mistress
    *Kibler's Exotic Pets
    *En-Ay-Es-Tee-Why
    *Operative Bijou
    *Egg Freezing
    *The Darkstone Tablet
    *Mother's Milk
    *Warlord's Command
    *The Eyes of the Spire (Warrior/Shaman/Warlock only)
    *The Eyes of the Spire (Hunter/Mage/Druid only)
    *The Eyes of the Spire (Paladin/Rogue/Priest only)
    *You get these inside: Bijou's Belongings, Bijou's Reconnaissance Report, Seal of Ascension, Urok Doomhowl, Pip Quickwit, At Your Service!, The Matron Protectorate
    *These open after a visit: Egg Collection, For The Horde!, Breastplate of the Chromatic Flight, Legplates of the Chromatic Defier, Oculus Illusions, Blood of the Black Dragon Champion
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/52_Scholomance_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 51-60
<< Horde
#name 52 Scholomance prerequisites (H)
#displayname Before Scholomance (from level 52)

step
    .goto Tirisfal Glades,83.13,68.94
    >>|cRXP_WARN_The quests for Scholomance, and those before them, open between level 52 and 60. This guide picks them all up before you go in, so at level 60 one trip does the most|r
    +Start collecting the quests
step
    .goto Tirisfal Glades,83.13,68.94
    >>Talk to |cRXP_FRIENDLY_High Executor Derrington|r
    .accept 5096 >>Accept Scarlet Diversions
    .target High Executor Derrington
step
    .goto Western Plaguelands,40.71,52.73
    >>Go to |cRXP_PICK_Command Tent|r and do what the quest asks (Scarlet Diversions)
    .complete 5096,1
    .use 12807
step
    .goto Tirisfal Glades,83.13,68.94
    >>Talk to |cRXP_FRIENDLY_High Executor Derrington|r
    .turnin 5096 >>Turn in Scarlet Diversions
    .accept 5098 >>Accept All Along the Watchtowers
    .target High Executor Derrington
step
    .goto Western Plaguelands,42.33,66.24
    >>Go to |cRXP_PICK_Andorhal Tower Two|r and do what the quest asks (All Along the Watchtowers)
    .complete 5098,2
    .use 12815
    .target Andorhal Tower Two
step
    .goto Western Plaguelands,44.30,63.25
    >>Go to |cRXP_PICK_Andorhal Tower Three|r and do what the quest asks (All Along the Watchtowers)
    .complete 5098,3
    .use 12815
    .target Andorhal Tower Three
step
    .goto Western Plaguelands,46.62,71.05
    >>Go to |cRXP_PICK_Andorhal Tower Four|r and do what the quest asks (All Along the Watchtowers)
    .complete 5098,4
    .use 12815
    .target Andorhal Tower Four
step
    .goto Western Plaguelands,40.05,71.60
    >>Go to |cRXP_PICK_Andorhal Tower One|r and do what the quest asks (All Along the Watchtowers)
    .complete 5098,1
    .use 12815
    .target Andorhal Tower One
step
    .goto Tirisfal Glades,83.06,71.60
    >>Talk to |cRXP_FRIENDLY_Alexi Barov|r
    .accept 5341 >>Accept Barov Family Fortune
    .target Alexi Barov
step
    .goto Tirisfal Glades,83.13,68.94
    >>Talk to |cRXP_FRIENDLY_High Executor Derrington|r
    .turnin 5098 >>Turn in All Along the Watchtowers
    .accept 838 >>Accept Scholomance (level 55)
    .target High Executor Derrington
step
    .goto Tirisfal Glades,83.28,69.23
    >>Talk to |cRXP_FRIENDLY_Apothecary Dithers|r
    .turnin 838 >>Turn in Scholomance
    .accept 964 >>Accept Skeletal Fragments (level 55)
    .target Apothecary Dithers
step
    .goto Western Plaguelands,37.36,56.33
    >>Kill |cRXP_ENEMY_Skeletal Flayer|r or |cRXP_ENEMY_Skeletal Sorcerer|r. Loot |cRXP_LOOT_Skeletal Fragments|r (Skeletal Fragments)
    .complete 964,1
    .mob Skeletal Flayer
    .mob Skeletal Sorcerer
step
    .goto Tirisfal Glades,83.28,69.23
    >>Talk to |cRXP_FRIENDLY_Apothecary Dithers|r
    .turnin 964 >>Turn in Skeletal Fragments
    .accept 5514 >>Accept Mold Rhymes With... (level 55)
    .target Apothecary Dithers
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
step << Shaman
    .goto Orgrimmar,38.66,35.92
    >>Talk to |cRXP_FRIENDLY_Sagorne Creststrider|r
    .accept 7667 >>Accept Material Assistance (level 58) << Shaman
    .target Sagorne Creststrider
step << Shaman
    .goto Tanaris,51.46,28.81
    >>Bring |cRXP_LOOT_Azerothian Diamond|r: from the auction house, a vendor or a profession (Material Assistance)
    *The arrow points to your next stop
    .complete 7667,1
step
    .goto Tanaris,51.46,28.81
    >>Talk to |cRXP_FRIENDLY_Krinkle Goodsteel|r
    .turnin 5514 >>Turn in Mold Rhymes With...
    .accept 5802 >>Accept Fire Plume Forged (level 55)
    .target Krinkle Goodsteel
step
    .goto Un'Goro Crater,48.86,47.01
    >>Open |cRXP_PICK_Fire Plume Ridge Lava Lake|r. Loot |cRXP_LOOT_Unfinished Skeleton Key|r. You need |cRXP_LOOT_Skeleton Key Mold|r for this, which the quest gives you (Fire Plume Forged)
    .complete 5802,1
    .use 14644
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
    .accept 7629 >>Accept Imp Delivery (level 60) << Warlock
    .target Gorzeeki Wildeyes
step
    .goto Tirisfal Glades,83.28,69.23
    >>Talk to |cRXP_FRIENDLY_Apothecary Dithers|r
    .turnin 5802 >>Turn in Fire Plume Forged
    .accept 5804 >>Accept Araj's Scarab (level 55)
    .target Apothecary Dithers
step
    .goto Western Plaguelands,45.27,69.21
    >>Open |cRXP_PICK_Araj's Phylactery|r. Loot |cRXP_LOOT_Araj's Scarab|r (Araj's Scarab)
    .complete 5804,1
step << Shaman
    .goto Western Plaguelands,44.60,68.54
    >>Kill |cRXP_ENEMY_Fallen Hero|r, |cRXP_ENEMY_Skeletal Warlord|r or |cRXP_ENEMY_Flesh Golem|r (elite, bring help). Loot |cRXP_LOOT_Pristine Black Diamond|r (Material Assistance)
    .complete 7667,2
    .mob Fallen Hero
    .mob Skeletal Warlord
    .mob Flesh Golem
step
    .goto Tirisfal Glades,83.28,69.23
    >>Talk to |cRXP_FRIENDLY_Apothecary Dithers|r
    .turnin 5804 >>Turn in Araj's Scarab
    .accept 5511 >>Accept The Key to Scholomance (level 55)
    .turnin 5511 >>Turn in The Key to Scholomance
    .target Apothecary Dithers
step << Shaman
    .goto Orgrimmar,38.66,35.92
    >>Talk to |cRXP_FRIENDLY_Sagorne Creststrider|r
    .turnin 7667 >>Turn in Material Assistance << Shaman
    .accept 7668 >>Accept The Darkreaver Menace (level 58) << Shaman
    .target Sagorne Creststrider
step << Paladin/Priest/Rogue
    .goto 2482,68.50,47.75
    >>Talk to |cRXP_FRIENDLY_Loren Ravenlock|r
    .accept 99039 >>Accept The Path of Frost (level 60) << Paladin/Rogue/Priest
    .target Loren Ravenlock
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
    *The Path of Frost (Paladin/Rogue/Priest only)
    *These open after a visit: Kirtonos the Herald, The Lich, Ras Frostwhisper, Krastinov's Bag of Horrors
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/52_Stratholme_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 51-60
<< Horde
#name 52 Stratholme prerequisites (H)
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
step << Paladin
    .goto Tirisfal Glades,22.09,44.66
    >>Talk to |cRXP_FRIENDLY_Danitha Morr|r
    .accept 97178 >>Accept Ott of Tarren Mill (level 60) << Paladin
    .target Danitha Morr
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5542 >>Accept Demon Dogs
    .accept 5543 >>Accept Blood Tinged Skies
    .accept 5544 >>Accept Carrion Grubbage
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,17.81,56.01
    >>Kill |cRXP_ENEMY_Plaguehound Runt|r (Demon Dogs)
    .complete 5542,1
    .mob Plaguehound Runt
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6042 >>Accept Un-Life's Little Annoyances (level 54)
    .accept 6022 >>Accept To Kill With Purpose (level 54)
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Get |cRXP_LOOT_Coagulated Rot|r. Check the quest log for where. You need |cRXP_LOOT_Mortar and Pestle|r for this, which the quest gives you (To Kill With Purpose)
    *The arrow points to your next stop
    .complete 6022,1
    .use 15454
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6022 >>Turn in To Kill With Purpose
    .accept 6133 >>Accept The Ranger Lord's Behest (level 54)
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,24.71,57.47
    >>Kill |cRXP_ENEMY_Plaguebat|r (Blood Tinged Skies)
    .complete 5543,1
    .mob Plaguebat
step
    .goto Eastern Plaguelands,43.46,51.71
    >>Kill |cRXP_ENEMY_Noxious Plaguebat|r (Un-Life's Little Annoyances)
    .complete 6042,1
    .mob Noxious Plaguebat
step
    .goto Eastern Plaguelands,48.06,49.08
    >>Kill |cRXP_ENEMY_Plaguehound|r (Demon Dogs)
    .complete 5542,2
    .mob Plaguehound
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
    .goto Eastern Plaguelands,69.93,53.72
    >>Talk to |cRXP_FRIENDLY_Caretaker Alen|r
    .accept 5281 >>Accept The Restless Souls (level 55)
    .target Caretaker Alen
step
    .goto Eastern Plaguelands,58.57,24.59
    >>Kill |cRXP_ENEMY_Carrion Devourer|r. Loot |cRXP_LOOT_Slab of Carrion Worm Meat|r (Carrion Grubbage)
    .complete 5544,1
    .mob Carrion Devourer
step
    .goto Eastern Plaguelands,46.74,13.01
    >>Kill |cRXP_ENEMY_Pathstrider|r (The Ranger Lord's Behest)
    >>Kill |cRXP_ENEMY_Woodsman|r (The Ranger Lord's Behest)
    >>Kill |cRXP_ENEMY_Ranger|r (The Ranger Lord's Behest)
    >>Open |cRXP_PICK_Quel'Thalas Registry|r. Loot |cRXP_LOOT_Quel'Thalas Registry|r (The Ranger Lord's Behest)
    .complete 6133,1
    .complete 6133,2
    .complete 6133,3
    .complete 6133,4
    .mob Pathstrider
    .mob Woodsman
    .mob Ranger
step
    .goto Eastern Plaguelands,44.66,18.62
    >>Kill |cRXP_ENEMY_Monstrous Plaguebat|r (Un-Life's Little Annoyances)
    .complete 6042,2
    .mob Monstrous Plaguebat
step
    .goto Eastern Plaguelands,44.45,28.28
    >>Kill |cRXP_ENEMY_Frenzied Plaguehound|r (Demon Dogs)
    .complete 5542,3
    .mob Frenzied Plaguehound
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5542 >>Turn in Demon Dogs
    .turnin 5543 >>Turn in Blood Tinged Skies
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
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6042 >>Turn in Un-Life's Little Annoyances
    .turnin 6133 >>Turn in The Ranger Lord's Behest
    .accept 6135 >>Accept Duskwing, Oh How I Hate Thee... (level 56)
    .accept 6136 >>Accept The Corpulent One (level 56)
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,26.08,59.03
    >>Kill |cRXP_ENEMY_Duskwing|r (elite, bring help). Loot |cRXP_LOOT_Patch of Duskwing's Fur|r (Duskwing, Oh How I Hate Thee...)
    .complete 6135,1
    .mob Duskwing
step
    .goto Eastern Plaguelands,23.85,74.22
    >>Kill |cRXP_ENEMY_Mercutio Filthgorger|r. Loot |cRXP_LOOT_Taelan's Hammer|r (Of Forgotten Memories)
    .complete 5781,1
    .mob Mercutio Filthgorger
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5382 >>Accept Doctor Theolen Krastinov, the Butcher (level 55)
    .target Eva Sarkhoff
step
    .goto Western Plaguelands,69.70,73.20
    >>|cRXP_WARN_Enter Scholomance with a group|r
    >>Kill |cRXP_ENEMY_Doctor Theolen Krastinov|r (Doctor Theolen Krastinov, the Butcher)
    >>Go to |cRXP_PICK_Remains of Eva Sarkhoff|r and do what the quest asks (Doctor Theolen Krastinov, the Butcher)
    >>Go to |cRXP_PICK_Remains of Lucien Sarkhoff|r and do what the quest asks (Doctor Theolen Krastinov, the Butcher)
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
    .turnin 5781 >>Turn in Of Forgotten Memories
    .accept 5845 >>Accept Of Lost Honor
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,11.36,26.60
    >>Talk to |cRXP_FRIENDLY_Egan|r
    .turnin 5281 >>Turn in The Restless Souls
    .accept 5282 >>Accept The Restless Souls (level 55)
    .target Egan
step << Paladin
    .goto Eastern Plaguelands,27.47,23.15
    >>Kill |cRXP_ENEMY_Stitched Horror|r. Loot |cRXP_LOOT_Partially-Digested Plate Armor|r (Oh No Ye Don't!)
    .complete 84319,1
    .mob Stitched Horror
step
    .goto Eastern Plaguelands,47.69,24.87
    >>Kill |cRXP_ENEMY_Borelgore|r (elite, bring help) (The Corpulent One)
    .complete 6136,1
    .mob Borelgore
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
step
    .goto Arathi Highlands,29.30,64.90
    >>Open |cRXP_PICK_Keepsake of Remembrance|r. Loot |cRXP_LOOT_Keepsake of Remembrance|r (The Human, Ras Frostwhisper)
    .complete 5461,1
step << Paladin
    .goto Hillsbrad Foothills,60.43,26.18
    >>Talk to |cRXP_FRIENDLY_Ott|r
    .turnin 97178 >>Turn in Ott of Tarren Mill << Paladin
    .accept 97179 >>Accept Collection of Goods (level 60) << Paladin
    .target Ott
step << Paladin
    .goto Western Plaguelands,65.77,75.37
    >>Bring |cRXP_LOOT_Arcanite Bar|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring |cRXP_LOOT_Runecloth|r: from the auction house, a vendor or a profession (Collection of Goods)
    >>Bring |cRXP_LOOT_Arthas' Tears|r: from the auction house, a vendor or a profession (Collection of Goods)
    *The arrow points to your next stop
    .complete 97179,4
    .complete 97179,3
    .complete 97179,2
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
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6135 >>Turn in Duskwing, Oh How I Hate Thee...
    .turnin 6136 >>Turn in The Corpulent One
    .accept 6163 >>Accept Ramstein (level 56)
    .target Nathanos Blightcaller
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
    *Ramstein
    *Show Me the Money!
    *A Wee Bit O' Necromancy (Paladin only)
    *Collection of Goods (Paladin only)
    *The Weight of the World (Paladin/Rogue/Priest only)
    *The Weight of the World (Warrior/Shaman/Warlock only)
    *The Weight of the World (Hunter/Mage/Druid only)
    *You get these inside: The Medallion of Faith, Aurius' Reckoning
    *These open after a visit: The Active Agent, The Truth Comes Crashing Down, Above and Beyond
    +Ready to go in
]])

-- Source: guides/horde/prerequisites/54_Dire_Maul_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 51-60
<< Horde
#name 54 Dire Maul prerequisites (H)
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
    .goto Feralas,76.18,43.83
    >>Talk to |cRXP_FRIENDLY_Talo Thornhoof|r
    .accept 7489 >>Accept Lethtendris's Web
    .target Talo Thornhoof
step
    .goto Feralas,74.40,44.00
    >>Talk to |cRXP_FRIENDLY_Sage Korolusk|r
    .accept 7481 >>Accept Elven Legends
    .target Sage Korolusk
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

-- Source: guides/horde/prerequisites/55_The_Shapers_Terrace_prerequisites.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Dungeon Prerequisites
#subgroup Level 51-60
<< Horde
#name 55 The Shaper's Terrace prerequisites (H)
#displayname Before The Shaper's Terrace (from level 55)

step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 95926 >>Accept The Dark Crystal
    .target Master Apothecary Faranell
step
    .goto Undercity,47.45,73.35
    >>Talk to |cRXP_FRIENDLY_Chemist Fuely|r
    .accept 97049 >>Accept Essence of Seeping Slimes
    .target Chemist Fuely
step
    .goto Mulgore,34.97,22.08
    >>Talk to |cRXP_FRIENDLY_Mayena Earthseeker|r
    .accept 95928 >>Accept Crystalline Elements
    .target Mayena Earthseeker
step
    .goto Un'Goro Crater,48.00,6.03
    >>|cRXP_WARN_You're at The Shaper's Terrace. These quests should be in your log:|r
    *The Dark Crystal
    *Crystalline Elements
    *Essence of Seeping Slimes
    +Ready to go in
]])
