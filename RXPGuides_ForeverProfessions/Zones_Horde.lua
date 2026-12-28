-- Auto-generated from guides/horde/zones/*.txt by scripts/build_plugin.py
-- Do not edit directly; edit the .txt sources and re-run scripts/build_plugin.py.

if UnitFactionGroup("player") ~= "Horde" then return end
if not RXPGuides or not RXPGuides.RegisterGuide then return end

-- Source: guides/horde/zones/01_05_Durotar.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 01-05
<< Horde
#name 01-05 Durotar (H)
#displayname 1-5 Durotar
#next 06-10 Durotar (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Durotar,43.29,68.53
    >>Talk to |cRXP_FRIENDLY_Kaltunk|r
    .accept 4641 >>Accept Your Place in the World
    .target Kaltunk
step << Warlock
    .goto Durotar,42.59,69.00
    >>Talk to |cRXP_FRIENDLY_Ruzan|r
    .accept 1485 >>Accept Vile Familiars << Warlock
    .target Ruzan
step
    .goto Durotar,42.06,68.33
    >>Talk to |cRXP_FRIENDLY_Gornek|r
    .turnin 4641 >>Turn in Your Place in the World
    .accept 788 >>Accept Cutting Teeth
    .accept 97279 >>Accept Wayward Weapons
    .target Gornek
step
    .goto Durotar,43.81,65.13
    >>Open |cRXP_PICK_Abandoned Training Weapon|r. Loot |cRXP_LOOT_Abandoned Training Weapon|r (Wayward Weapons)
    >>Kill |cRXP_ENEMY_Mottled Boar|r (Cutting Teeth)
    .complete 97279,1
    .complete 788,1
    .mob Mottled Boar
step
    .goto Durotar,42.06,68.33
    >>Talk to |cRXP_FRIENDLY_Gornek|r
    .turnin 788 >>Turn in Cutting Teeth
    .accept 789 >>Accept Sting of the Scorpid
    .target Gornek
step
    .goto Durotar,42.73,67.23
    >>Talk to |cRXP_FRIENDLY_Galgar|r
    .accept 4402 >>Accept Galgar's Cactus Apple Surprise
    .target Galgar
step
    .goto Durotar,42.04,63.43
    >>Open |cRXP_PICK_Cactus Apple|r. Loot |cRXP_LOOT_Cactus Apple|r (Galgar's Cactus Apple Surprise)
    .complete 4402,1
step << Warlock
    .goto Durotar,44.24,55.26
    >>Kill |cRXP_ENEMY_Vile Familiar|r. Loot |cRXP_LOOT_Vile Familiar Head|r (Vile Familiars)
    .complete 1485,1
    .mob Vile Familiar
step
    .goto Durotar,40.82,62.94
    >>Kill |cRXP_ENEMY_Scorpid Worker|r. Loot |cRXP_LOOT_Scorpid Worker Tail|r (Sting of the Scorpid)
    .complete 789,1
    .mob Scorpid Worker
step
    .goto Durotar,40.47,68.00
    >>Talk to |cRXP_FRIENDLY_Kzan Thornslash|r
    .turnin 97279 >>Turn in Wayward Weapons
    .target Kzan Thornslash
step
    .goto Durotar,42.06,68.33
    >>Talk to |cRXP_FRIENDLY_Gornek|r
    .turnin 789 >>Turn in Sting of the Scorpid
    .target Gornek
step
    .goto Durotar,42.73,67.23
    >>Talk to |cRXP_FRIENDLY_Galgar|r
    .turnin 4402 >>Turn in Galgar's Cactus Apple Surprise
    .target Galgar
step << Warlock
    .goto Durotar,42.59,69.00
    >>Talk to |cRXP_FRIENDLY_Ruzan|r
    .turnin 1485 >>Turn in Vile Familiars << Warlock
    .accept 1499 >>Accept Vile Familiars << Warlock
    .target Ruzan
step << Warlock
    .goto Durotar,42.85,69.15
    >>Talk to |cRXP_FRIENDLY_Zureetha Fargaze|r
    .turnin 1499 >>Turn in Vile Familiars << Warlock
    .target Zureetha Fargaze
step
    .goto Durotar,42.85,69.15
    >>|cRXP_WARN_The next quests are for level 2 and up. If you're lower, do another zone of your level first|r
    .xp 2
step << Druid/Hunter/Mage/Paladin/Priest/Rogue/Shaman/Warrior
    .goto Durotar,42.85,69.15
    >>Talk to |cRXP_FRIENDLY_Zureetha Fargaze|r
    .accept 792 >>Accept Vile Familiars << Warrior/Paladin/Hunter/Rogue/Priest/Shaman/Mage/Druid
    .target Zureetha Fargaze
step
    .goto Durotar,44.63,68.65
    >>Talk to |cRXP_FRIENDLY_Foreman Thazz'ril|r
    .accept 5441 >>Accept Lazy Peons (level 3)
    .target Foreman Thazz'ril
step << Druid/Hunter/Mage/Paladin/Priest/Rogue/Shaman/Warrior
    .goto Durotar,44.24,55.26
    >>Kill |cRXP_ENEMY_Vile Familiar|r (Vile Familiars)
    .complete 792,1
    .mob Vile Familiar
step
    .goto Durotar,41.27,58.94
    >>Go to |cRXP_PICK_Lazy Peon|r and do what the quest asks (Lazy Peons)
    .complete 5441,1
    .use 16114
    .target Lazy Peon
step
    .goto Durotar,40.60,62.58
    >>Talk to |cRXP_FRIENDLY_Hana'zua|r
    .accept 790 >>Accept Sarkoth
    .target Hana'zua
step
    .goto Durotar,40.50,66.83
    >>Kill |cRXP_ENEMY_Sarkoth|r. Loot |cRXP_LOOT_Sarkoth's Mangled Claw|r (Sarkoth)
    .complete 790,1
    .mob Sarkoth
step
    .goto Durotar,42.85,69.15
    >>Talk to |cRXP_FRIENDLY_Zureetha Fargaze|r
    .turnin 792 >>Turn in Vile Familiars << Warrior/Paladin/Hunter/Rogue/Priest/Shaman/Mage/Druid
    .accept 794 >>Accept Burning Blade Medallion
    .target Zureetha Fargaze
step
    .goto Durotar,44.63,68.65
    >>Talk to |cRXP_FRIENDLY_Foreman Thazz'ril|r
    .turnin 5441 >>Turn in Lazy Peons
    .accept 6394 >>Accept Thazz'ril's Pick (level 3)
    .target Foreman Thazz'ril
step
    .goto Durotar,43.73,53.79
    >>Open |cRXP_PICK_Thazz'ril's Pick|r. Loot |cRXP_LOOT_Thazz'ril's Pick|r (Thazz'ril's Pick)
    >>Kill |cRXP_ENEMY_Yarrog Baneshadow|r. Loot |cRXP_LOOT_Burning Blade Medallion|r (Burning Blade Medallion)
    .complete 6394,1
    .complete 794,1
    .mob Yarrog Baneshadow
step
    .goto Durotar,40.60,62.58
    >>Talk to |cRXP_FRIENDLY_Hana'zua|r
    .turnin 790 >>Turn in Sarkoth
    .accept 804 >>Accept Sarkoth
    .target Hana'zua
step
    .goto Durotar,42.06,68.33
    >>Talk to |cRXP_FRIENDLY_Gornek|r
    .turnin 804 >>Turn in Sarkoth
    .target Gornek
step
    .goto Durotar,42.85,69.15
    >>Talk to |cRXP_FRIENDLY_Zureetha Fargaze|r
    .turnin 794 >>Turn in Burning Blade Medallion
    .accept 805 >>Accept Report to Sen'jin Village
    .target Zureetha Fargaze
step
    .goto Durotar,44.63,68.65
    >>Talk to |cRXP_FRIENDLY_Foreman Thazz'ril|r
    .turnin 6394 >>Turn in Thazz'ril's Pick
    .target Foreman Thazz'ril
step
    .goto Durotar,55.95,74.72
    >>Talk to |cRXP_FRIENDLY_Master Gadrin|r
    .turnin 805 >>Turn in Report to Sen'jin Village
    .target Master Gadrin
step
    .goto Durotar,55.96,73.93
    >>Talk to |cRXP_FRIENDLY_Vel'rin Fang|r
    .accept 96821 >>Accept Legging It
    .target Vel'rin Fang
step
    .goto Durotar,52.06,68.31
    >>Talk to |cRXP_FRIENDLY_Ukor|r
    .accept 2161 >>Accept A Peon's Burden
    .target Ukor
step
    .goto Durotar,52.08,59.63
    >>Kill |cRXP_ENEMY_Ridgeshade Lurker|r (Legging It)
    >>Kill |cRXP_ENEMY_Ridgeshade Creeper|r (Legging It)
    .complete 96821,2
    .complete 96821,1
    .mob Ridgeshade Lurker
    .mob Ridgeshade Creeper
step
    .goto Durotar,51.11,42.45
    >>Talk to |cRXP_FRIENDLY_Cook Torka|r
    .accept 96825 >>Accept This Fruit Could Bite Back (level 3)
    .target Cook Torka
step
    .goto Durotar,46.92,49.58
    >>Open |cRXP_PICK_Prickly Pear Fruit|r. Loot |cRXP_LOOT_Prickly Pear Fruit|r (This Fruit Could Bite Back)
    .complete 96825,1
step
    .goto Durotar,51.11,42.45
    >>Talk to |cRXP_FRIENDLY_Cook Torka|r
    .turnin 96825 >>Turn in This Fruit Could Bite Back
    .target Cook Torka
step
    .goto Durotar,51.51,41.64
    >>Talk to |cRXP_FRIENDLY_Innkeeper Grosk|r
    .turnin 2161 >>Turn in A Peon's Burden
    .target Innkeeper Grosk
step
    .goto Durotar,51.95,43.50
    >>Talk to |cRXP_FRIENDLY_Gar'Thok|r
    .turnin 96821 >>Turn in Legging It
    .target Gar'Thok
step
    .goto Durotar,51.95,43.50
    >>|cRXP_WARN_The next quests are for level 4 and up. If you're lower, do another zone of your level first|r
    .xp 4
step
    .goto Durotar,51.95,43.50
    >>Talk to |cRXP_FRIENDLY_Gar'Thok|r
    .accept 784 >>Accept Vanquish the Betrayers
    .target Gar'Thok
step
    .goto Durotar,49.88,40.39
    >>Talk to |cRXP_FRIENDLY_Furl Scornbrow|r
    .accept 791 >>Accept Carry Your Weight
    .target Furl Scornbrow
step
    .goto Durotar,53.95,42.59
    >>Talk to |cRXP_FRIENDLY_Turroc|r
    .accept 96822 >>Accept For Honor
    .target Turroc
step
    .goto Durotar,51.05,56.33
    >>Kill |cRXP_ENEMY_Ukorsbane|r (elite, bring help) until you get |cRXP_LOOT_Ukor's Lost Pack|r, then use it to start the quest
    .mob Ukorsbane
    .collect 275722,1,96876
    .use 275722
    .accept 96876 >>Accept Ukor's Lost Pack (level 5)
step
    .goto Durotar,52.06,68.31
    >>Talk to |cRXP_FRIENDLY_Ukor|r
    .turnin 96876 >>Turn in Ukor's Lost Pack
    .target Ukor
step
    .goto Durotar,54.44,74.35
    >>Talk to |cRXP_FRIENDLY_Lar Prowltusk|r
    .accept 786 >>Accept Thwarting Kolkar Aggression (level 5)
    .target Lar Prowltusk
step
    .goto Durotar,55.94,74.39
    >>Talk to |cRXP_FRIENDLY_Master Vornal|r
    .accept 818 >>Accept A Solvent Spirit (level 5)
    .target Master Vornal
step
    .goto Durotar,55.96,73.93
    >>Talk to |cRXP_FRIENDLY_Vel'rin Fang|r
    .accept 817 >>Accept Practical Prey (level 5)
    .target Vel'rin Fang
step
    .goto Durotar,59.72,58.27
    >>Kill |cRXP_ENEMY_Lieutenant Benedict|r (Vanquish the Betrayers)
    .complete 784,3
    .mob Lieutenant Benedict
step
    .goto Durotar,59.26,57.65
    >>Open |cRXP_PICK_Benedict's Chest|r until you get |cRXP_LOOT_Aged Envelope|r, then use it to start the quest
    .collect 4881,1,830
    .use 4881
    .accept 830 >>Accept The Admiral's Orders
step
    .goto Durotar,59.20,56.74
    >>Kill |cRXP_ENEMY_Kul Tiras Marine|r (Vanquish the Betrayers)
    >>Open |cRXP_PICK_Raider's Bow|r. Loot |cRXP_LOOT_Raider's Bow|r (For Honor)
    .complete 784,2
    .complete 96822,1
    .mob Kul Tiras Marine
step
    .goto Durotar,64.01,55.43
    >>Kill |cRXP_ENEMY_Makrura Clacker|r or |cRXP_ENEMY_Makrura Shellhide|r. Loot |cRXP_LOOT_Intact Makrura Eye|r (A Solvent Spirit)
    .complete 818,1
    .mob Makrura Clacker
    .mob Makrura Shellhide
step
    .goto Durotar,68.93,71.71
    >>Kill |cRXP_ENEMY_Shal'ma|r or |cRXP_ENEMY_Durotar Tiger|r. Loot |cRXP_LOOT_Durotar Tiger Fur|r (Practical Prey)
    .complete 817,1
    .mob Shal'ma
    .mob Durotar Tiger
step
    .goto Durotar,55.84,80.27
    >>Kill |cRXP_ENEMY_Pygmy Surf Crawler|r. Loot |cRXP_LOOT_Crawler Mucus|r (A Solvent Spirit)
    .complete 818,2
    .mob Pygmy Surf Crawler
step
    .goto Durotar,49.81,81.29
    >>Go to |cRXP_PICK_Attack Plan: Valley of Trials|r and do what the quest asks (Thwarting Kolkar Aggression)
    .complete 786,1
step
    .goto Durotar,47.66,77.34
    >>Go to |cRXP_PICK_Attack Plan: Sen'jin Village|r and do what the quest asks (Thwarting Kolkar Aggression)
    .complete 786,2
step
    .goto Durotar,46.23,78.94
    >>Go to |cRXP_PICK_Attack Plan: Orgrimmar|r and do what the quest asks (Thwarting Kolkar Aggression)
    .complete 786,3
step
    .goto Durotar,46.30,78.64
    >>Talk to |cRXP_FRIENDLY_Pal'juh|r
    .accept 99123 >>Accept Lost in the Shadows
    .target Pal'juh
step
    .goto Durotar,51.41,79.29
    >>Escort Pal'juh out of Kolkar Crag. (Lost in the Shadows)
    .complete 99123,1
step
    .goto Durotar,54.44,74.35
    >>Talk to |cRXP_FRIENDLY_Lar Prowltusk|r
    .turnin 786 >>Turn in Thwarting Kolkar Aggression
    .target Lar Prowltusk
step
    .goto Durotar,55.95,74.72
    >>Talk to |cRXP_FRIENDLY_Master Gadrin|r
    .accept 823 >>Accept Report to Orgnil
    .target Master Gadrin
step
    .goto Durotar,55.94,74.39
    >>Talk to |cRXP_FRIENDLY_Master Vornal|r
    .turnin 99123 >>Turn in Lost in the Shadows
    .turnin 818 >>Turn in A Solvent Spirit
    .target Master Vornal
step
    .goto Durotar,55.96,73.93
    >>Talk to |cRXP_FRIENDLY_Vel'rin Fang|r
    .turnin 817 >>Turn in Practical Prey
    .target Vel'rin Fang
step
    .goto Durotar,57.37,56.43
    >>Open |cRXP_PICK_Raider's Battleaxe|r. Loot |cRXP_LOOT_Raider's Battleaxe|r (For Honor)
    >>Kill |cRXP_ENEMY_Kul Tiras Sailor|r (Vanquish the Betrayers)
    >>Kill |cRXP_ENEMY_Kul Tiras Sailor|r or |cRXP_ENEMY_Kul Tiras Marine|r. Loot |cRXP_LOOT_Canvas Scraps|r (Carry Your Weight)
    .complete 96822,2
    .complete 784,1
    .complete 791,1
    .mob Kul Tiras Sailor
    .mob Kul Tiras Marine
step
    .goto Durotar,56.54,53.00
    >>Open |cRXP_PICK_Raider's Shield|r. Loot |cRXP_LOOT_Raider's Shield|r (For Honor)
    .complete 96822,3
step
    .goto Durotar,51.95,43.50
    >>Talk to |cRXP_FRIENDLY_Gar'Thok|r
    .turnin 830 >>Turn in The Admiral's Orders
    .turnin 784 >>Turn in Vanquish the Betrayers
    .accept 825 >>Accept From The Wreckage....
    .accept 831 >>Accept The Admiral's Orders
    .target Gar'Thok
step
    .goto Durotar,62.17,42.54
    >>Open |cRXP_PICK_Gnomish Toolbox|r. Loot |cRXP_LOOT_Gnomish Tools|r (From The Wreckage....)
    .complete 825,1
step
    .goto Durotar,53.95,42.59
    >>Talk to |cRXP_FRIENDLY_Turroc|r
    .turnin 96822 >>Turn in For Honor
    .target Turroc
step
    .goto Durotar,52.24,43.15
    >>Talk to |cRXP_FRIENDLY_Orgnil Soulscar|r
    .turnin 823 >>Turn in Report to Orgnil
    .target Orgnil Soulscar
step
    .goto Durotar,51.95,43.50
    >>Talk to |cRXP_FRIENDLY_Gar'Thok|r
    .turnin 825 >>Turn in From The Wreckage....
    .target Gar'Thok
step
    .goto Durotar,49.88,40.39
    >>Talk to |cRXP_FRIENDLY_Furl Scornbrow|r
    .turnin 791 >>Turn in Carry Your Weight
    .target Furl Scornbrow
step
    .goto Orgrimmar,32.30,35.75
    >>Talk to |cRXP_FRIENDLY_Nazgrel|r
    .turnin 831 >>Turn in The Admiral's Orders
    .target Nazgrel
]])

-- Source: guides/horde/zones/01_05_Mulgore.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 01-05
<< Horde
#name 01-05 Mulgore (H)
#displayname 1-5 Mulgore
#next 06-10 Mulgore (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Mulgore,44.47,77.50
    >>Talk to |cRXP_FRIENDLY_Grull Hawkwind|r
    .accept 747 >>Accept The Hunt Begins
    .target Grull Hawkwind
step
    .goto Mulgore,43.89,76.66
    >>Talk to |cRXP_FRIENDLY_Chief Hawkwind|r
    .accept 752 >>Accept A Humble Task
    .target Chief Hawkwind
step
    .goto Mulgore,48.77,80.92
    >>Talk to |cRXP_FRIENDLY_Greatmother Hawkwind|r
    .turnin 752 >>Turn in A Humble Task
    .accept 753 >>Accept A Humble Task
    .target Greatmother Hawkwind
step
    .goto Mulgore,48.93,81.10
    >>Open |cRXP_PICK_Water Pitcher|r. Loot |cRXP_LOOT_Water Pitcher|r (A Humble Task)
    >>Kill |cRXP_ENEMY_Plainstrider|r. Loot |cRXP_LOOT_Plainstrider Feather|r (The Hunt Begins)
    >>Kill |cRXP_ENEMY_Plainstrider|r. Loot |cRXP_LOOT_Plainstrider Meat|r (The Hunt Begins)
    .complete 753,1
    .complete 747,2
    .complete 747,1
    .mob Plainstrider
step
    .goto Mulgore,44.47,77.50
    >>Talk to |cRXP_FRIENDLY_Grull Hawkwind|r
    .turnin 747 >>Turn in The Hunt Begins
    .accept 750 >>Accept The Hunt Continues
    .target Grull Hawkwind
step
    .goto Mulgore,43.89,76.66
    >>Talk to |cRXP_FRIENDLY_Chief Hawkwind|r
    .turnin 753 >>Turn in A Humble Task
    .accept 755 >>Accept Rites of the Earthmother
    .target Chief Hawkwind
step
    .goto Mulgore,39.16,81.24
    >>Talk to |cRXP_FRIENDLY_Antur Fallow|r
    .accept 1656 >>Accept A Task Unfinished
    .target Antur Fallow
step
    .goto Mulgore,42.54,90.13
    >>Talk to |cRXP_FRIENDLY_Seer Graytongue|r
    .turnin 755 >>Turn in Rites of the Earthmother
    .accept 757 >>Accept Rite of Strength
    .accept 95805 >>Accept Grace of An'she and Mu'sha
    .target Seer Graytongue
step
    .goto Mulgore,44.41,89.56
    >>Kill |cRXP_ENEMY_Mountain Cougar|r. Loot |cRXP_LOOT_Mountain Cougar Pelt|r (The Hunt Continues)
    .complete 750,1
    .mob Mountain Cougar
step
    .goto Mulgore,44.47,77.50
    >>Talk to |cRXP_FRIENDLY_Grull Hawkwind|r
    .turnin 750 >>Turn in The Hunt Continues
    .accept 780 >>Accept The Battleboars
    .target Grull Hawkwind
step
    .goto Mulgore,51.49,79.36
    >>Kill |cRXP_ENEMY_Battleboar|r. Loot |cRXP_LOOT_Battleboar Snout|r (The Battleboars)
    >>Kill |cRXP_ENEMY_Battleboar|r. Loot |cRXP_LOOT_Battleboar Flank|r (The Battleboars)
    .complete 780,1
    .complete 780,2
    .mob Battleboar
step
    .goto Mulgore,58.40,80.88
    >>Kill |cRXP_ENEMY_Bristleback Quilboar|r or |cRXP_ENEMY_Bristleback Shaman|r. Loot |cRXP_LOOT_Bristleback Belt|r (Rite of Strength)
    .complete 757,1
    .mob Bristleback Quilboar
    .mob Bristleback Shaman
step
    .goto Mulgore,59.80,82.20
    >>Open |cRXP_PICK_Dirt-stained Map|r until you get |cRXP_LOOT_Dirt-stained Map|r, then use it to start the quest
    .collect 4851,1,781
    .use 4851
    .accept 781 >>Accept Attack on Camp Narache
step
    .goto Mulgore,56.61,88.70
    >>Click |cRXP_PICK_Ritual Fire|r
    .turnin 95805 >>Turn in Grace of An'she and Mu'sha
step
    .goto Mulgore,44.47,77.50
    >>Talk to |cRXP_FRIENDLY_Grull Hawkwind|r
    .turnin 780 >>Turn in The Battleboars
    .target Grull Hawkwind
step
    .goto Mulgore,43.89,76.66
    >>Talk to |cRXP_FRIENDLY_Chief Hawkwind|r
    .turnin 757 >>Turn in Rite of Strength
    .turnin 781 >>Turn in Attack on Camp Narache
    .accept 763 >>Accept Rites of the Earthmother
    .target Chief Hawkwind
step
    .goto Mulgore,45.93,64.16
    >>Talk to |cRXP_FRIENDLY_Innkeeper Kauth|r
    .turnin 1656 >>Turn in A Task Unfinished
    .target Innkeeper Kauth
step
    .goto Mulgore,46.67,63.38
    >>Talk to |cRXP_FRIENDLY_Baine Bloodhoof|r
    .turnin 763 >>Turn in Rites of the Earthmother
    .target Baine Bloodhoof
step
    .goto Mulgore,46.67,63.38
    >>|cRXP_WARN_The next quests are for level 3 and up. If you're lower, do another zone of your level first|r
    .xp 3
step
    .goto Mulgore,46.67,63.38
    >>Talk to |cRXP_FRIENDLY_Baine Bloodhoof|r
    .accept 767 >>Accept Rite of Vision
    .target Baine Bloodhoof
step << Tauren
    .goto Mulgore,47.52,63.58
    >>Talk to |cRXP_FRIENDLY_Mull Thunderhorn|r
    .accept 748 >>Accept Poison Water (level 4) << Tauren
    .target Mull Thunderhorn
step
    .goto Mulgore,47.67,62.68
    >>Talk to |cRXP_FRIENDLY_Harken Windtotem|r
    .accept 761 >>Accept Swoop Hunting (level 4)
    .target Harken Windtotem
step
    .goto Mulgore,46.88,61.19
    >>Talk to |cRXP_FRIENDLY_Zarlman Two-Moons|r
    .turnin 767 >>Turn in Rite of Vision
    .accept 771 >>Accept Rite of Vision
    .target Zarlman Two-Moons
step
    .goto Mulgore,46.93,59.65
    >>Talk to |cRXP_FRIENDLY_Yaw Sharpmane|r
    .accept 96130 >>Accept Chakuyak (level 4)
    .target Yaw Sharpmane
step
    .goto Mulgore,43.81,50.80
    >>Open |cRXP_PICK_Well Stone|r. Loot |cRXP_LOOT_Well Stone|r (Rite of Vision)
    .complete 771,1
step
    .goto Mulgore,38.69,68.60
    >>Kill |cRXP_ENEMY_Wiry Swoop|r. Loot |cRXP_LOOT_Trophy Swoop Quill|r (Swoop Hunting)
    .complete 761,1
    .mob Wiry Swoop
step << Tauren
    .goto Mulgore,39.99,69.50
    >>Kill |cRXP_ENEMY_Prairie Wolf|r or |cRXP_ENEMY_Chakuyak|r. Loot |cRXP_LOOT_Prairie Wolf Paw|r (Poison Water)
    .complete 748,1
    .mob Prairie Wolf
    .mob Chakuyak
step
    .goto Mulgore,39.99,69.50
    >>Kill |cRXP_ENEMY_Chakuyak|r. Loot |cRXP_LOOT_Chakuyak's Pelt|r (Chakuyak)
    .complete 96130,1
    .mob Chakuyak
step
    .goto Mulgore,44.18,77.03
    >>Talk to |cRXP_FRIENDLY_Brave Windfeather|r
    .accept 3376 >>Accept Break Sharptusk!
    .target Brave Windfeather
step << Tauren
    .goto Mulgore,48.42,81.40
    >>Kill |cRXP_ENEMY_Plainstrider|r. Loot |cRXP_LOOT_Plainstrider Talon|r (Poison Water)
    .complete 748,2
    .mob Plainstrider
step
    .goto Mulgore,61.02,78.00
    >>Kill |cRXP_ENEMY_Chief Sharptusk Thornmantle|r. Loot |cRXP_LOOT_Chief Sharptusk Thornmantle's Head|r (Break Sharptusk!)
    .complete 3376,1
    .mob Chief Sharptusk Thornmantle
step
    .goto Mulgore,44.18,77.03
    >>Talk to |cRXP_FRIENDLY_Brave Windfeather|r
    .turnin 3376 >>Turn in Break Sharptusk!
    .target Brave Windfeather
step
    .goto Mulgore,48.74,68.60
    >>Open |cRXP_PICK_Ambercorn|r. Loot |cRXP_LOOT_Ambercorn|r (Rite of Vision)
    .complete 771,2
step << Tauren
    .goto Mulgore,47.52,63.58
    >>Talk to |cRXP_FRIENDLY_Mull Thunderhorn|r
    .turnin 748 >>Turn in Poison Water << Tauren
    .accept 754 >>Accept Winterhoof Cleansing (level 4) << Tauren
    .target Mull Thunderhorn
step
    .goto Mulgore,48.35,63.74
    >>Talk to |cRXP_FRIENDLY_Krang Stonehoof|r
    .accept 99108 >>Accept Sparring Match (level 4)
    .target Krang Stonehoof
step << Tauren
    .goto Mulgore,51.76,68.43
    >>Cleanse the Winterhoof Water Well (Winterhoof Cleansing)
    .complete 754,1
    .use 5411
step
    .goto Mulgore,48.78,63.43
    >>Go to |cRXP_PICK_Novice Warrior|r and do what the quest asks (Sparring Match)
    .complete 99108,1
    .target Novice Warrior
step
    .goto Mulgore,48.35,63.74
    >>Talk to |cRXP_FRIENDLY_Krang Stonehoof|r
    .turnin 99108 >>Turn in Sparring Match
    .target Krang Stonehoof
step << Tauren
    .goto Mulgore,47.52,63.58
    >>Talk to |cRXP_FRIENDLY_Mull Thunderhorn|r
    .turnin 754 >>Turn in Winterhoof Cleansing << Tauren
    .accept 756 >>Accept Thunderhorn Totem (level 4) << Tauren
    .target Mull Thunderhorn
step
    .goto Mulgore,47.67,62.68
    >>Talk to |cRXP_FRIENDLY_Harken Windtotem|r
    .turnin 761 >>Turn in Swoop Hunting
    .target Harken Windtotem
step
    .goto Mulgore,46.88,61.19
    >>Talk to |cRXP_FRIENDLY_Zarlman Two-Moons|r
    .turnin 771 >>Turn in Rite of Vision
    .accept 772 >>Accept Rite of Vision
    .target Zarlman Two-Moons
step
    .goto Mulgore,46.93,59.65
    >>Talk to |cRXP_FRIENDLY_Yaw Sharpmane|r
    .turnin 96130 >>Turn in Chakuyak
    .target Yaw Sharpmane
step
    .goto Mulgore,34.31,43.29
    >>Talk to |cRXP_FRIENDLY_Seer Wiserunner|r
    .turnin 772 >>Turn in Rite of Vision
    .target Seer Wiserunner
step << Tauren
    .goto Mulgore,51.06,44.92
    >>Kill |cRXP_ENEMY_Flatland Cougar|r. Loot |cRXP_LOOT_Cougar Claws|r (Thunderhorn Totem)
    .complete 756,2
    .mob Flatland Cougar
step << Tauren
    .goto Mulgore,50.93,49.24
    >>Kill |cRXP_ENEMY_Prairie Stalker|r. Loot |cRXP_LOOT_Stalker Claws|r (Thunderhorn Totem)
    .complete 756,1
    .mob Prairie Stalker
step << Tauren
    .goto Mulgore,47.52,63.58
    >>Talk to |cRXP_FRIENDLY_Mull Thunderhorn|r
    .turnin 756 >>Turn in Thunderhorn Totem << Tauren
    .target Mull Thunderhorn
step
    .goto Mulgore,47.52,63.58
    >>|cRXP_WARN_The next quests are for level 5 and up. If you're lower, do another zone of your level first|r
    .xp 5
step << Tauren
    .goto Mulgore,47.52,63.58
    >>Talk to |cRXP_FRIENDLY_Mull Thunderhorn|r
    .accept 758 >>Accept Thunderhorn Cleansing << Tauren
    .target Mull Thunderhorn
step
    .goto Mulgore,47.28,57.63
    >>Talk to |cRXP_FRIENDLY_Ahab Wheathoof|r
    .accept 99411 >>Accept Kyle's Gone Missing!
    .target Ahab Wheathoof
step
    .goto Mulgore,46.23,60.80
    >>Talk to |cRXP_FRIENDLY_Maur Raincaller|r
    .accept 766 >>Accept Mazzranache
    .target Maur Raincaller
step
    .goto Mulgore,46.28,62.34
    >>Go to |cRXP_PICK_Kyle the Frenzied|r and do what the quest asks (Kyle's Gone Missing!)
    .complete 99411,1
    .target Kyle the Frenzied
step
    .goto Mulgore,46.67,63.38
    >>Talk to |cRXP_FRIENDLY_Baine Bloodhoof|r
    .accept 745 >>Accept Sharing the Land
    .target Baine Bloodhoof
step
    .goto Mulgore,46.54,64.94
    >>Talk to |cRXP_FRIENDLY_Ruul Eagletalon|r
    .accept 743 >>Accept Dangers of the Windfury
    .target Ruul Eagletalon
step
    .goto Mulgore,54.76,64.27
    >>Talk to |cRXP_FRIENDLY_Morin Cloudstalker|r
    .accept 749 >>Accept The Ravaged Caravan
    .target Morin Cloudstalker
step
    .goto Mulgore,51.87,53.37
    >>Click |cRXP_PICK_Sealed Supply Crate|r
    .turnin 749 >>Turn in The Ravaged Caravan
    .accept 751 >>Accept The Ravaged Caravan
step
    .goto Mulgore,51.06,44.92
    >>Kill |cRXP_ENEMY_Flatland Cougar|r. Loot |cRXP_LOOT_Flatland Cougar Femur|r (Mazzranache)
    .complete 766,2
    .mob Flatland Cougar
step << Tauren
    .goto Mulgore,44.17,51.11
    >>Cleanse the Thunderhorn Water Well (Thunderhorn Cleansing)
    .complete 758,1
    .use 5415
step
    .goto Mulgore,54.76,64.27
    >>Talk to |cRXP_FRIENDLY_Morin Cloudstalker|r
    .turnin 751 >>Turn in The Ravaged Caravan
    .target Morin Cloudstalker
step
    .goto Mulgore,61.73,71.98
    >>Kill |cRXP_ENEMY_Windfury Harpy|r or |cRXP_ENEMY_Windfury Wind Witch|r. Loot |cRXP_LOOT_Windfury Talon|r (Dangers of the Windfury)
    .complete 743,1
    .mob Windfury Harpy
    .mob Windfury Wind Witch
step
    .goto Mulgore,39.99,69.50
    >>Kill |cRXP_ENEMY_Prairie Wolf|r or |cRXP_ENEMY_Chakuyak|r. Loot |cRXP_LOOT_Prairie Wolf Heart|r (Mazzranache)
    >>Kill |cRXP_ENEMY_Wiry Swoop|r. Loot |cRXP_LOOT_Swoop Gizzard|r (Mazzranache)
    .complete 766,1
    .complete 766,4
    .mob Prairie Wolf
    .mob Chakuyak
    .mob Wiry Swoop
step
    .goto Mulgore,36.21,65.50
    >>Kill |cRXP_ENEMY_Palemane Tanner|r (Sharing the Land)
    .complete 745,1
    .mob Palemane Tanner
step
    .goto Mulgore,34.06,64.19
    >>Kill |cRXP_ENEMY_Palemane Skinner|r (Sharing the Land)
    >>Kill |cRXP_ENEMY_Palemane Poacher|r (Sharing the Land)
    .complete 745,2
    .complete 745,3
    .mob Palemane Skinner
    .mob Palemane Poacher
step
    .goto Mulgore,33.12,65.92
    >>Talk to |cRXP_FRIENDLY_Perith Stormhoof|r
    .accept 98430 >>Accept The Longwalkers
    .target Perith Stormhoof
step
    .goto Mulgore,37.19,64.62
    >>Escort Perith Stormhoof out of Palemane Rock (The Longwalkers)
    .complete 98430,1
step
    .goto Mulgore,38.91,66.14
    >>Kill |cRXP_ENEMY_Adult Plainstrider|r. Loot |cRXP_LOOT_Plainstrider Scale|r (Mazzranache)
    .complete 766,3
    .mob Adult Plainstrider
step
    .goto Mulgore,46.54,64.94
    >>Talk to |cRXP_FRIENDLY_Ruul Eagletalon|r
    .turnin 743 >>Turn in Dangers of the Windfury
    .target Ruul Eagletalon
step << Tauren
    .goto Mulgore,47.52,63.58
    >>Talk to |cRXP_FRIENDLY_Mull Thunderhorn|r
    .turnin 758 >>Turn in Thunderhorn Cleansing << Tauren
    .target Mull Thunderhorn
step
    .goto Mulgore,46.67,63.38
    >>Talk to |cRXP_FRIENDLY_Baine Bloodhoof|r
    .turnin 745 >>Turn in Sharing the Land
    .target Baine Bloodhoof
step
    .goto Mulgore,46.23,60.80
    >>Talk to |cRXP_FRIENDLY_Maur Raincaller|r
    .turnin 766 >>Turn in Mazzranache
    .target Maur Raincaller
step
    .goto Mulgore,47.28,57.63
    >>Talk to |cRXP_FRIENDLY_Ahab Wheathoof|r
    .turnin 99411 >>Turn in Kyle's Gone Missing!
    .target Ahab Wheathoof
step
    .goto Thunder Bluff,60.30,51.68
    >>Talk to |cRXP_FRIENDLY_Cairne Bloodhoof|r
    .turnin 98430 >>Turn in The Longwalkers
    .target Cairne Bloodhoof
]])

-- Source: guides/horde/zones/01_05_Tirisfal_Glades.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 01-05
<< Horde
#name 01-05 Tirisfal Glades (H)
#displayname 1-5 Tirisfal Glades
#next 06-10 Tirisfal Glades (H)

step << Undead
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step << Undead
    .goto Tirisfal Glades,30.22,71.65
    >>Talk to |cRXP_FRIENDLY_Undertaker Mordo|r
    .accept 363 >>Accept Rude Awakening << Undead
    .target Undertaker Mordo
step
    .goto Tirisfal Glades,30.84,66.20
    >>Talk to |cRXP_FRIENDLY_Shadow Priest Sarvis|r
    .turnin 363 >>Turn in Rude Awakening << Undead
    .accept 364 >>Accept The Mindless Ones
    .target Shadow Priest Sarvis
step
    .goto Tirisfal Glades,32.87,63.55
    >>Kill |cRXP_ENEMY_Wretched Zombie|r (The Mindless Ones)
    >>Kill |cRXP_ENEMY_Mindless Zombie|r (The Mindless Ones)
    .complete 364,2
    .complete 364,1
    .mob Wretched Zombie
    .mob Mindless Zombie
step
    .goto Tirisfal Glades,30.84,66.20
    >>Talk to |cRXP_FRIENDLY_Shadow Priest Sarvis|r
    .turnin 364 >>Turn in The Mindless Ones
    .accept 3901 >>Accept Rattling the Rattlecages
    .target Shadow Priest Sarvis
step
    .goto Tirisfal Glades,33.29,61.66
    >>Kill |cRXP_ENEMY_Rattlecage Skeleton|r (Rattling the Rattlecages)
    .complete 3901,1
    .mob Rattlecage Skeleton
step
    .goto Tirisfal Glades,30.84,66.20
    >>Talk to |cRXP_FRIENDLY_Shadow Priest Sarvis|r
    .turnin 3901 >>Turn in Rattling the Rattlecages
    .target Shadow Priest Sarvis
step
    .goto Tirisfal Glades,30.86,66.05
    >>|cRXP_WARN_The next quests are for level 2 and up. If you're lower, do another zone of your level first|r
    .xp 2
step
    .goto Tirisfal Glades,30.86,66.05
    >>Talk to |cRXP_FRIENDLY_Novice Elreth|r
    .accept 376 >>Accept The Damned
    .target Novice Elreth
step
    .goto Tirisfal Glades,34.03,58.23
    >>Kill |cRXP_ENEMY_Mangy Duskbat|r or |cRXP_ENEMY_Duskbat|r. Loot |cRXP_LOOT_Duskbat Wing|r (The Damned)
    >>Kill |cRXP_ENEMY_Ragged Scavenger|r or |cRXP_ENEMY_Young Scavenger|r. Loot |cRXP_LOOT_Scavenger Paw|r (The Damned)
    .complete 376,2
    .complete 376,1
    .mob Mangy Duskbat
    .mob Duskbat
    .mob Ragged Scavenger
    .mob Young Scavenger
step
    .goto Tirisfal Glades,30.86,66.05
    >>Talk to |cRXP_FRIENDLY_Novice Elreth|r
    .turnin 376 >>Turn in The Damned
    .accept 6395 >>Accept Marla's Last Wish (level 3)
    .target Novice Elreth
step
    .goto Tirisfal Glades,31.10,66.41
    >>Talk to |cRXP_FRIENDLY_Aramis Hammerhand|r
    .accept 98389 >>Accept A Light in the Darkness
    .target Aramis Hammerhand
step
    .goto Tirisfal Glades,31.61,65.60
    >>Talk to |cRXP_FRIENDLY_Deathguard Saltain|r
    .accept 3902 >>Accept Scavenging Deathknell
    .target Deathguard Saltain
step
    .goto Tirisfal Glades,32.15,66.01
    >>Talk to |cRXP_FRIENDLY_Executor Arren|r
    .accept 380 >>Accept Night Web's Hollow
    .target Executor Arren
step
    .goto Tirisfal Glades,32.87,64.60
    >>Open |cRXP_PICK_Equipment Boxes|r. Loot |cRXP_LOOT_Scavenged Goods|r (Scavenging Deathknell)
    .complete 3902,1
step
    .goto Tirisfal Glades,28.32,57.43
    >>Kill |cRXP_ENEMY_Young Night Web Spider|r (Night Web's Hollow)
    .complete 380,1
    .mob Young Night Web Spider
step
    .goto Tirisfal Glades,24.71,59.37
    >>Go to |cRXP_PICK_Webbed Forsaken|r or |cRXP_PICK_Forsaken Adventurer|r and do what the quest asks (A Light in the Darkness)
    >>Kill |cRXP_ENEMY_Night Web Spider|r (Night Web's Hollow)
    .complete 98389,1
    .complete 380,2
    .mob Night Web Spider
    .target Webbed Forsaken
    .target Forsaken Adventurer
step
    .goto Tirisfal Glades,31.17,65.08
    >>Go to |cRXP_PICK_Marla's Grave|r and do what the quest asks (Marla's Last Wish)
    .complete 6395,1
step
    .goto Tirisfal Glades,30.86,66.05
    >>Talk to |cRXP_FRIENDLY_Novice Elreth|r
    .turnin 6395 >>Turn in Marla's Last Wish
    .target Novice Elreth
step
    .goto Tirisfal Glades,31.10,66.41
    >>Talk to |cRXP_FRIENDLY_Aramis Hammerhand|r
    .turnin 98389 >>Turn in A Light in the Darkness
    .target Aramis Hammerhand
step
    .goto Tirisfal Glades,31.61,65.60
    >>Talk to |cRXP_FRIENDLY_Deathguard Saltain|r
    .turnin 3902 >>Turn in Scavenging Deathknell
    .target Deathguard Saltain
step
    .goto Tirisfal Glades,32.15,66.01
    >>Talk to |cRXP_FRIENDLY_Executor Arren|r
    .turnin 380 >>Turn in Night Web's Hollow
    .accept 381 >>Accept The Scarlet Crusade
    .target Executor Arren
step
    .goto Tirisfal Glades,37.62,67.49
    >>Kill |cRXP_ENEMY_Scarlet Convert|r, |cRXP_ENEMY_Scarlet Initiate|r or |cRXP_ENEMY_Meven Korgal|r. Loot |cRXP_LOOT_Scarlet Armband|r (The Scarlet Crusade)
    .complete 381,1
    .mob Scarlet Convert
    .mob Scarlet Initiate
    .mob Meven Korgal
step
    .goto Tirisfal Glades,32.15,66.01
    >>Talk to |cRXP_FRIENDLY_Executor Arren|r
    .turnin 381 >>Turn in The Scarlet Crusade
    .accept 382 >>Accept The Red Messenger
    .target Executor Arren
step
    .goto Tirisfal Glades,37.62,67.49
    >>Kill |cRXP_ENEMY_Meven Korgal|r. Loot |cRXP_LOOT_Scarlet Crusade Documents|r (The Red Messenger)
    .complete 382,1
    .mob Meven Korgal
step
    .goto Tirisfal Glades,32.15,66.01
    >>Talk to |cRXP_FRIENDLY_Executor Arren|r
    .turnin 382 >>Turn in The Red Messenger
    .accept 383 >>Accept Vital Intelligence
    .target Executor Arren
step
    .goto Tirisfal Glades,38.23,56.79
    >>Talk to |cRXP_FRIENDLY_Calvin Montague|r
    .accept 8 >>Accept A Rogue's Deal
    .target Calvin Montague
step
    .goto Tirisfal Glades,60.59,51.76
    >>Talk to |cRXP_FRIENDLY_Executor Zygand|r
    .turnin 383 >>Turn in Vital Intelligence
    .target Executor Zygand
step
    .goto Tirisfal Glades,61.72,52.05
    >>Talk to |cRXP_FRIENDLY_Innkeeper Renee|r
    .turnin 8 >>Turn in A Rogue's Deal
    .target Innkeeper Renee
step
    .goto Tirisfal Glades,38.23,56.79
    >>Talk to |cRXP_FRIENDLY_Calvin Montague|r
    .accept 590 >>Accept A Rogue's Deal
    .target Calvin Montague
step
    .goto Tirisfal Glades,38.23,56.79
    >>Talk to |cRXP_FRIENDLY_Calvin Montague|r again (A Rogue's Deal)
    .complete 590,1
    .target Calvin Montague
step
    .goto Tirisfal Glades,38.23,56.79
    >>Talk to |cRXP_FRIENDLY_Calvin Montague|r
    .turnin 590 >>Turn in A Rogue's Deal
    .target Calvin Montague
step
    .goto Tirisfal Glades,43.06,54.69
    >>|cRXP_WARN_The next quests are for level 4 and up. If you're lower, do another zone of your level first|r
    .xp 4
step
    .goto Tirisfal Glades,43.06,54.69
    >>Talk to |cRXP_FRIENDLY_Gordo|r
    .accept 5481 >>Accept Gordo's Task (level 5)
    .target Gordo
step
    .goto Tirisfal Glades,43.38,55.03
    >>Open |cRXP_PICK_Gloom Weed|r. Loot |cRXP_LOOT_Gloom Weed|r (Gordo's Task)
    .complete 5481,1
step
    .goto Tirisfal Glades,57.44,48.85
    >>Talk to |cRXP_FRIENDLY_Junior Apothecary Holland|r
    .turnin 5481 >>Turn in Gordo's Task
    .accept 5482 >>Accept Doom Weed (level 5)
    .target Junior Apothecary Holland
step
    .goto Tirisfal Glades,61.26,50.84
    >>Talk to |cRXP_FRIENDLY_Magistrate Sevren|r
    .accept 358 >>Accept Graverobbers
    .target Magistrate Sevren
step
    .goto Tirisfal Glades,60.59,51.76
    >>Talk to |cRXP_FRIENDLY_Executor Zygand|r
    .accept 427 >>Accept At War With The Scarlet Crusade (level 5)
    .accept 99134 >>Accept Discipline
    .accept 99141 >>Accept Patience
    .target Executor Zygand
step
    .goto Tirisfal Glades,58.47,51.39
    >>Talk to |cRXP_FRIENDLY_Deathguard Bartholomew|r
    .accept 86784 >>Accept Sticks and Bones
    .target Deathguard Bartholomew
step
    .goto Tirisfal Glades,58.20,51.45
    >>Talk to |cRXP_FRIENDLY_Deathguard Dillinger|r
    .accept 404 >>Accept A Putrid Task
    .target Deathguard Dillinger
step
    .goto Tirisfal Glades,58.20,51.45
    >>Get |cRXP_LOOT_Dillinger's Report|r from |cRXP_FRIENDLY_Deathguard Dillinger|r. You may have to buy it or do something for it (Patience)
    .complete 99141,1
    .target Deathguard Dillinger
step
    .goto Tirisfal Glades,55.20,53.58
    >>Open |cRXP_PICK_Dry Branch|r. Loot |cRXP_LOOT_Dry Branch|r (Sticks and Bones)
    >>Kill |cRXP_ENEMY_Rotting Dead|r or |cRXP_ENEMY_Ravaged Corpse|r. Loot |cRXP_LOOT_Putrid Claw|r (A Putrid Task)
    .complete 86784,1
    .complete 404,1
    .mob Rotting Dead
    .mob Ravaged Corpse
step
    .goto Tirisfal Glades,43.06,54.69
    >>Get |cRXP_LOOT_Gordo's Report|r from |cRXP_FRIENDLY_Gordo|r. You may have to buy it or do something for it (Patience)
    .complete 99141,3
    .target Gordo
step
    .goto Tirisfal Glades,40.91,54.17
    >>Talk to |cRXP_FRIENDLY_Deathguard Simmer|r
    .accept 365 >>Accept Fields of Grief
    .target Deathguard Simmer
step
    .goto Tirisfal Glades,39.43,55.28
    >>Go to |cRXP_PICK_Deathguard Veteran|r or |cRXP_PICK_Deathguard Simmer|r and do what the quest asks (Discipline)
    .complete 99134,1
    .use 286176
    .target Deathguard Veteran
    .target Deathguard Simmer
step
    .goto Tirisfal Glades,35.86,50.49
    >>Open |cRXP_PICK_Tirisfal Pumpkin|r. Loot |cRXP_LOOT_Tirisfal Pumpkin|r (Fields of Grief)
    .complete 365,1
step
    .goto Tirisfal Glades,32.08,47.40
    >>Kill |cRXP_ENEMY_Scarlet Warrior|r (At War With The Scarlet Crusade)
    .complete 427,1
    .mob Scarlet Warrior
step
    .goto Tirisfal Glades,31.97,46.33
    >>Talk to |cRXP_FRIENDLY_Bareth Dawnstone|r
    .accept 99144 >>Accept Seeking Refuge (level 5)
    .target Bareth Dawnstone
step
    .goto Tirisfal Glades,39.00,48.75
    >>Escort Bareth Dawnstone out of Crusader's Outpost (Seeking Refuge)
    .complete 99144,1
step
    .goto Tirisfal Glades,46.87,33.38
    >>Kill |cRXP_ENEMY_Darkeye Bonecaster|r, |cRXP_ENEMY_Cracked Skull Soldier|r or |cRXP_ENEMY_Rattlecage Soldier|r until you get |cRXP_LOOT_A Letter to Yvette|r, then use it to start the quest
    .mob Darkeye Bonecaster
    .mob Cracked Skull Soldier
    .mob Rattlecage Soldier
    .collect 2839,1,361
    .use 2839
    .accept 361 >>Accept A Letter Undelivered
step
    .goto Tirisfal Glades,59.35,33.69
    >>Kill |cRXP_ENEMY_Rot Hide Mongrel|r (Graverobbers)
    +Graverobbers: part 2 done
    .mob Rot Hide Mongrel
step
    .goto Tirisfal Glades,57.04,37.86
    >>Open |cRXP_PICK_Doom Weed|r. Loot |cRXP_LOOT_Doom Weed|r (Doom Weed)
    .complete 5482,1
step
    .goto Tirisfal Glades,55.78,42.27
    >>Kill |cRXP_ENEMY_Rot Hide Graverobber|r (Graverobbers)
    >>Kill |cRXP_ENEMY_Rot Hide Graverobber|r, |cRXP_ENEMY_Rot Hide Gnoll|r or |cRXP_ENEMY_Rot Hide Mongrel|r. Loot |cRXP_LOOT_Embalming Ichor|r (Graverobbers)
    .complete 358,1
    .complete 358,2
    .complete 358,3
    .mob Rot Hide Graverobber
    .mob Rot Hide Gnoll
    .mob Rot Hide Mongrel
step
    .goto Tirisfal Glades,57.44,48.85
    >>Talk to |cRXP_FRIENDLY_Junior Apothecary Holland|r
    .turnin 5482 >>Turn in Doom Weed
    .target Junior Apothecary Holland
step
    .goto Tirisfal Glades,58.20,51.45
    >>Talk to |cRXP_FRIENDLY_Deathguard Dillinger|r
    .turnin 404 >>Turn in A Putrid Task
    .target Deathguard Dillinger
step
    .goto Tirisfal Glades,60.59,51.76
    >>Talk to |cRXP_FRIENDLY_Executor Zygand|r
    .turnin 427 >>Turn in At War With The Scarlet Crusade
    .turnin 99134 >>Turn in Discipline
    .target Executor Zygand
step
    .goto Tirisfal Glades,61.26,50.84
    >>Talk to |cRXP_FRIENDLY_Magistrate Sevren|r
    .turnin 358 >>Turn in Graverobbers
    .accept 405 >>Accept The Prodigal Lich (level 5)
    .target Magistrate Sevren
step
    .goto Tirisfal Glades,61.58,52.60
    >>Talk to |cRXP_FRIENDLY_Yvette Farthing|r
    .turnin 361 >>Turn in A Letter Undelivered
    .target Yvette Farthing
step
    .goto Tirisfal Glades,65.25,60.20
    >>Get |cRXP_LOOT_Kristof's Report|r from |cRXP_FRIENDLY_Deathguard Kristof|r. You may have to buy it or do something for it (Patience)
    .complete 99141,2
    .target Deathguard Kristof
step
    .goto Undercity,84.07,17.45
    >>Talk to |cRXP_FRIENDLY_Bethor Iceshard|r
    .turnin 405 >>Turn in The Prodigal Lich
    .accept 357 >>Accept The Lich's Identity (level 5)
    .target Bethor Iceshard
step
    .goto Tirisfal Glades,60.93,52.01
    >>Talk to |cRXP_FRIENDLY_Deathguard Burgess|r
    .accept 374 >>Accept Proof of Demise (level 5)
    .target Deathguard Burgess
step
    .goto Tirisfal Glades,60.59,51.76
    >>Talk to |cRXP_FRIENDLY_Executor Zygand|r
    .turnin 99141 >>Turn in Patience
    .target Executor Zygand
step
    .goto Tirisfal Glades,59.45,52.40
    >>Talk to |cRXP_FRIENDLY_Apothecary Johaan|r
    .turnin 365 >>Turn in Fields of Grief
    .accept 407 >>Accept Fields of Grief
    .target Apothecary Johaan
step
    .goto Tirisfal Glades,57.28,55.49
    >>Talk to |cRXP_FRIENDLY_Eleanor Shackleton|r
    .turnin 86784 >>Turn in Sticks and Bones
    .target Eleanor Shackleton
step
    .goto Tirisfal Glades,51.19,67.60
    >>Kill |cRXP_ENEMY_Scarlet Zealot|r, |cRXP_ENEMY_Scarlet Missionary|r or |cRXP_ENEMY_Captain Perrine|r. Loot |cRXP_LOOT_Scarlet Insignia Ring|r (Proof of Demise)
    .complete 374,1
    .mob Scarlet Zealot
    .mob Scarlet Missionary
    .mob Captain Perrine
step
    .goto Tirisfal Glades,60.22,52.66
    >>Talk to |cRXP_FRIENDLY_Shari Stilwell|r
    .turnin 99144 >>Turn in Seeking Refuge
    .target Shari Stilwell
step
    .goto Tirisfal Glades,60.93,52.01
    >>Talk to |cRXP_FRIENDLY_Deathguard Burgess|r
    .turnin 374 >>Turn in Proof of Demise
    .target Deathguard Burgess
step
    .goto Tirisfal Glades,61.97,51.29
    >>Talk to |cRXP_FRIENDLY_Captured Scarlet Zealot|r
    .turnin 407 >>Turn in Fields of Grief
    .target Captured Scarlet Zealot
step
    .goto Tirisfal Glades,67.96,42.09
    >>Open |cRXP_PICK_Gunther's Books|r. Loot |cRXP_LOOT_The Lich's Spellbook|r (The Lich's Identity)
    .complete 357,1
step
    .goto Undercity,84.07,17.45
    >>Talk to |cRXP_FRIENDLY_Bethor Iceshard|r
    .turnin 357 >>Turn in The Lich's Identity
    .target Bethor Iceshard
]])

-- Source: guides/horde/zones/01_05_Zephras_Isle.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 01-05
<< Horde
#name 01-05 Zephras Isle (H)
#displayname 1-5 Zephras Isle
#next 06-10 Zephras Isle (H)

step
    .goto 2521,42.82,23.35
    >>Talk to |cRXP_FRIENDLY_Ailee Farheart|r
    .accept 92460 >>Accept Coming of Age
    .target Ailee Farheart
step
    .goto 2521,42.05,23.49
    >>Talk to |cRXP_FRIENDLY_Rorian the Dayseeker|r
    .turnin 92460 >>Turn in Coming of Age
    .accept 92461 >>Accept Harmony in Balance
    .target Rorian the Dayseeker
step
    .goto 2521,43.44,24.79
    >>Talk to |cRXP_FRIENDLY_Elatrell Featherlight|r
    .accept 92462 >>Accept Infestation Investigation
    .target Elatrell Featherlight
step
    .goto 2521,44.58,25.55
    >>Go to |cRXP_PICK_Juvenile Vuldren|r and do what the quest asks (Harmony in Balance)
    >>Kill |cRXP_ENEMY_Pesky Cirrusfly|r (Infestation Investigation)
    .complete 92461,1
    .complete 92462,1
    .mob Pesky Cirrusfly
    .target Juvenile Vuldren
step
    .goto 2521,42.05,23.49
    >>Talk to |cRXP_FRIENDLY_Rorian the Dayseeker|r
    .turnin 92461 >>Turn in Harmony in Balance
    .target Rorian the Dayseeker
step
    .goto 2521,43.44,24.79
    >>Talk to |cRXP_FRIENDLY_Elatrell Featherlight|r
    .turnin 92462 >>Turn in Infestation Investigation
    .target Elatrell Featherlight
step
    .goto 2521,43.44,24.79
    >>|cRXP_WARN_The next quests are for level 2 and up. If you're lower, do another zone of your level first|r
    .xp 2
step
    .goto 2521,43.44,24.79
    >>Talk to |cRXP_FRIENDLY_Elatrell Featherlight|r
    .accept 92463 >>Accept The Cirrusfly Queen
    .target Elatrell Featherlight
step << Skyborne
    .goto 2521,42.61,24.38
    >>Talk to |cRXP_FRIENDLY_Ventaari Brightwish|r
    .accept 92598 >>Accept The Gift of Skysight << Skyborne
    .target Ventaari Brightwish
step
    .goto 2521,42.05,23.49
    >>Talk to |cRXP_FRIENDLY_Rorian the Dayseeker|r
    .accept 92464 >>Accept Elemental Unrest
    .target Rorian the Dayseeker
step
    .goto 2521,43.37,23.98
    >>Talk to |cRXP_FRIENDLY_Dalia the Collector|r
    .accept 93552 >>Accept Harvesting Windstones
    .target Dalia the Collector
step << Skyborne
    .goto 2521,43.68,24.10
    >>Talk to |cRXP_FRIENDLY_Myriaal Mistwake|r
    .accept 92474 >>Accept Falling With Style << Skyborne
    .target Myriaal Mistwake
step << Skyborne
    .goto 2521,43.76,24.06
    >>Do what the quest log asks (Falling With Style)
    *The arrow points to your next stop
    .complete 92474,1
step
    .goto 2521,43.76,24.06
    >>Talk to |cRXP_FRIENDLY_Halaan Hawk-Eye|r
    .accept 94414 >>Accept The Anchors of Zephras
    .target Halaan Hawk-Eye
step
    .goto 2521,43.76,24.06
    >>Talk to |cRXP_FRIENDLY_Halaan Hawk-Eye|r again (The Anchors of Zephras)
    .complete 94414,1
    .target Halaan Hawk-Eye
step
    .goto 2521,43.76,24.06
    >>Talk to |cRXP_FRIENDLY_Halaan Hawk-Eye|r
    .turnin 94414 >>Turn in The Anchors of Zephras
    .target Halaan Hawk-Eye
step
    .goto 2521,47.25,21.98
    >>Talk to |cRXP_FRIENDLY_Yala Windwatcher|r
    .turnin 92464 >>Turn in Elemental Unrest
    .accept 92465 >>Accept Agitators
    .target Yala Windwatcher
step
    .goto 2521,47.01,20.27
    >>Kill |cRXP_ENEMY_Roiling Winds|r (Agitators)
    >>Kill |cRXP_ENEMY_Al'Aketh Convert|r (Agitators)
    .complete 92465,2
    .complete 92465,1
    .mob Roiling Winds
    .mob Al'Aketh Convert
step << Skyborne
    .goto 2521,48.28,20.62
    >>Go to |cRXP_PICK_Elemental Convergence|r and do what the quest asks (The Gift of Skysight)
    .complete 92598,1
step
    .goto 2521,47.25,21.98
    >>Talk to |cRXP_FRIENDLY_Yala Windwatcher|r
    .turnin 92465 >>Turn in Agitators
    .accept 92469 >>Accept Return to Rorian (level 3)
    .target Yala Windwatcher
step
    .goto 2521,46.61,24.60
    >>Open |cRXP_PICK_Raw Windstone|r. Loot |cRXP_LOOT_Windstone Cluster|r (Harvesting Windstones)
    .complete 93552,1
step
    .goto 2521,48.41,28.53
    >>Kill |cRXP_ENEMY_Cirrusfly Queen|r (The Cirrusfly Queen)
    .complete 92463,1
    .mob Cirrusfly Queen
step
    .goto 2521,38.31,30.18
    >>Talk to |cRXP_FRIENDLY_Hanaa Nightwind|r
    .accept 92544 >>Accept Al'Aketh Thugs
    .target Hanaa Nightwind
step
    .goto 2521,36.81,33.09
    >>Kill |cRXP_ENEMY_Al'Aketh Neophyte|r (Al'Aketh Thugs)
    >>Kill |cRXP_ENEMY_Al'Aketh Brute|r (Al'Aketh Thugs)
    >>Go to |cRXP_PICK_Malduko Cloudcrush|r and do what the quest asks (Al'Aketh Thugs)
    .complete 92544,2
    .complete 92544,1
    .complete 92544,3
    .mob Al'Aketh Neophyte
    .mob Al'Aketh Brute
    .target Malduko Cloudcrush
step
    .goto 2521,38.31,30.18
    >>Talk to |cRXP_FRIENDLY_Hanaa Nightwind|r
    .turnin 92544 >>Turn in Al'Aketh Thugs
    .target Hanaa Nightwind
step
    .goto 2521,43.44,24.79
    >>Talk to |cRXP_FRIENDLY_Elatrell Featherlight|r
    .turnin 92463 >>Turn in The Cirrusfly Queen
    .target Elatrell Featherlight
step
    .goto 2521,43.37,23.98
    >>Talk to |cRXP_FRIENDLY_Dalia the Collector|r
    .turnin 93552 >>Turn in Harvesting Windstones
    .target Dalia the Collector
step << Skyborne
    .goto 2521,42.61,24.38
    >>Talk to |cRXP_FRIENDLY_Ventaari Brightwish|r
    .turnin 92598 >>Turn in The Gift of Skysight << Skyborne
    .target Ventaari Brightwish
step
    .goto 2521,42.05,23.49
    >>Talk to |cRXP_FRIENDLY_Rorian the Dayseeker|r
    .turnin 92469 >>Turn in Return to Rorian
    .turnin 92474 >>Turn in Falling With Style << Skyborne
    .target Rorian the Dayseeker
step
    .goto 2521,42.05,23.49
    >>|cRXP_WARN_The next quests are for level 4 and up. If you're lower, do another zone of your level first|r
    .xp 4
step
    .goto 2521,42.05,23.49
    >>Talk to |cRXP_FRIENDLY_Rorian the Dayseeker|r
    .accept 92471 >>Accept Aetheen of the Gales
    .target Rorian the Dayseeker
step
    .goto 2521,42.76,23.66
    >>Talk to |cRXP_FRIENDLY_Aetheen of the Gales|r
    .turnin 92471 >>Turn in Aetheen of the Gales
    .accept 92470 >>Accept Foul Matriarch
    .target Aetheen of the Gales
step
    .goto 2521,42.41,25.17
    >>Talk to |cRXP_FRIENDLY_Valreaa Valewind|r
    .accept 92473 >>Accept Aggressive Encroachment
    .target Valreaa Valewind
step
    .goto 2521,39.85,27.76
    >>Kill |cRXP_ENEMY_Scrawny Ursera|r. Loot |cRXP_LOOT_Scrawny Ursera Claw|r (Aggressive Encroachment)
    .complete 92473,1
    .mob Scrawny Ursera
step
    .goto 2521,35.65,26.07
    >>Kill |cRXP_ENEMY_Urs'anah|r. Loot |cRXP_LOOT_Head of Urs'anah|r (Foul Matriarch)
    >>Kill |cRXP_ENEMY_Ursera Scavenger|r (Foul Matriarch)
    .complete 92470,1
    .complete 92470,2
    .mob Urs'anah
    .mob Ursera Scavenger
step
    .goto 2521,42.76,23.66
    >>Talk to |cRXP_FRIENDLY_Aetheen of the Gales|r
    .turnin 92470 >>Turn in Foul Matriarch
    .accept 92472 >>Accept The Next Step
    .target Aetheen of the Gales
step
    .goto 2521,42.41,25.17
    >>Talk to |cRXP_FRIENDLY_Valreaa Valewind|r
    .turnin 92473 >>Turn in Aggressive Encroachment
    .target Valreaa Valewind
step
    .goto 2521,45.67,45.50
    >>Talk to |cRXP_FRIENDLY_Constable Aonda|r
    .turnin 92472 >>Turn in The Next Step
    .accept 92514 >>Accept Welcome to Shen'dar Village
    .target Constable Aonda
step
    .goto 2521,43.51,44.77
    >>Talk to |cRXP_FRIENDLY_Illaya Amberwind|r
    .accept 92595 >>Accept The Windshapers
    .target Illaya Amberwind
step
    .goto 2521,43.51,44.77
    >>Talk to |cRXP_FRIENDLY_Illaya Amberwind|r or do what the quest asks there (Welcome to Shen'dar Village)
    >>Talk to |cRXP_FRIENDLY_Illaya Amberwind|r again (The Windshapers)
    .complete 92514,1
    .complete 92595,1
    .target Illaya Amberwind
step
    .goto 2521,43.51,44.77
    >>Talk to |cRXP_FRIENDLY_Illaya Amberwind|r
    .turnin 92595 >>Turn in The Windshapers
    .accept 94411 >>Accept Meddlesome Mages
    .target Illaya Amberwind
step
    .goto 2521,43.01,43.23
    >>Go to |cRXP_PICK_Coriella Calmbreeze|r and do what the quest asks (Welcome to Shen'dar Village)
    .complete 92514,2
    .target Coriella Calmbreeze
step
    .goto 2521,45.67,45.50
    >>Talk to |cRXP_FRIENDLY_Constable Aonda|r
    .turnin 92514 >>Turn in Welcome to Shen'dar Village
    .accept 92517 >>Accept The Criminal Element
    .target Constable Aonda
step
    .goto 2521,44.46,44.96
    >>Talk to |cRXP_FRIENDLY_Teeri Wellwind|r
    .accept 92516 >>Accept Hippogryph Harassment
    .accept 93319 >>Accept Pilfered Windstones
    .target Teeri Wellwind
step
    .goto 2521,44.68,44.52
    >>Talk to |cRXP_FRIENDLY_Indari Sunseam|r
    .accept 92515 >>Accept The Problem With Prideclaws
    .target Indari Sunseam
step
    .goto 2521,44.88,44.18
    >>Talk to |cRXP_FRIENDLY_Taleen Shimmerthread|r
    .accept 93951 >>Accept A Little Beauty
    .target Taleen Shimmerthread
step
    .goto 2521,43.85,43.84
    >>Talk to |cRXP_FRIENDLY_Zerril Softbreeze|r
    .accept 92553 >>Accept Restocking the Larders
    .target Zerril Softbreeze
step
    .goto 2521,42.54,40.08
    >>Kill |cRXP_ENEMY_Galestrider|r. Loot |cRXP_LOOT_Strider Meat|r (Restocking the Larders)
    .complete 92553,2
    .mob Galestrider
step
    .goto 2521,46.10,39.39
    >>Kill |cRXP_ENEMY_High Order Apprentice|r (Meddlesome Mages)
    .complete 94411,1
    .mob High Order Apprentice
step
    .goto 2521,50.62,34.27
    >>Kill |cRXP_ENEMY_"Badwind" Bennic|r (The Criminal Element)
    .complete 92517,2
    .mob "Badwind" Bennic
step
    .goto 2521,48.82,37.33
    >>Kill |cRXP_ENEMY_Highlands Bandit|r or |cRXP_ENEMY_"Badwind" Bennic|r. Loot |cRXP_LOOT_Pilfered Windstone|r (Pilfered Windstones)
    >>Kill |cRXP_ENEMY_Highlands Bandit|r (The Criminal Element)
    .complete 93319,1
    .complete 92517,1
    .mob Highlands Bandit
    .mob "Badwind" Bennic
step
    .goto 2521,45.67,45.50
    >>Talk to |cRXP_FRIENDLY_Constable Aonda|r
    .turnin 92517 >>Turn in The Criminal Element
    .accept 93036 >>Accept Infiltrating the Cult (level 5)
    .target Constable Aonda
step
    .goto 2521,44.88,45.53
    >>Talk to |cRXP_FRIENDLY_Sania Silverstream|r
    .turnin 93036 >>Turn in Infiltrating the Cult
    .accept 92529 >>Accept Falaath Village (level 5)
    .target Sania Silverstream
step
    .goto 2521,46.89,56.23
    >>Talk to |cRXP_FRIENDLY_Missionary Jasaan|r
    .turnin 92529 >>Turn in Falaath Village
    .accept 92528 >>Accept Among the Faithful (level 5)
    .target Missionary Jasaan
step
    .goto 2521,48.84,53.93
    >>Go to |cRXP_PICK_Wardrobe|r and do what the quest asks (Among the Faithful)
    .complete 92528,1
    .target Wardrobe
step
    .goto 2521,45.67,45.50
    >>Talk to |cRXP_FRIENDLY_Constable Aonda|r
    .turnin 92528 >>Turn in Among the Faithful
    .accept 92550 >>Accept Havoc in the Highlands (level 5)
    .accept 93926 >>Accept The Western Watch (level 5)
    .target Constable Aonda
step
    .goto 2521,45.24,45.18
    >>Talk to |cRXP_FRIENDLY_Danarii Bellowveil|r
    .accept 92551 >>Accept Stolen Supplies (level 5)
    .target Danarii Bellowveil
step
    .goto 2521,49.02,53.82
    >>Kill |cRXP_ENEMY_Al'Aketh Stormcaller|r (Havoc in the Highlands)
    >>Go to |cRXP_PICK_Living Lightning|r and do what the quest asks (Havoc in the Highlands)
    >>Open |cRXP_PICK_Supply Cache|r. Loot |cRXP_LOOT_Stolen Shen'dar Supplies|r (Stolen Supplies)
    *Havoc in the Highlands has more parts after this
    .complete 92551,1
    .mob Al'Aketh Stormcaller
    .target Living Lightning
step
    .goto 2521,50.39,56.96
    >>Kill |cRXP_ENEMY_Commander Cyclas|r. Loot |cRXP_LOOT_Commander Cyclas's Head|r (Havoc in the Highlands)
    .complete 92550,1
    .complete 92550,2
    .complete 92550,3
    .mob Commander Cyclas
step
    .goto 2521,42.34,61.98
    >>Talk to |cRXP_FRIENDLY_Peacekeeper Vaaniel|r or do what the quest asks there (The Western Watch)
    .complete 93926,1
    .target Peacekeeper Vaaniel
step
    .goto 2521,42.34,61.98
    >>Talk to |cRXP_FRIENDLY_Peacekeeper Vaaniel|r
    .turnin 93926 >>Turn in The Western Watch
    .accept 93927 >>Accept A Last Request (level 5)
    .target Peacekeeper Vaaniel
step
    .goto 2521,42.37,62.07
    >>Open |cRXP_PICK_Bloody Note|r. Loot |cRXP_LOOT_Bloody Note|r (A Last Request)
    >>Open |cRXP_PICK_Raani Windgazer|r. Loot |cRXP_LOOT_Raani's Lucky Feather|r (A Last Request)
    >>Go to |cRXP_PICK_Skypriest Aanders|r and do what the quest asks (A Last Request)
    >>Open |cRXP_PICK_Arvensus Shadowsong|r. Loot |cRXP_LOOT_Shadowsong Family Signet|r (A Last Request)
    .complete 93927,1
    .complete 93927,2
    .complete 93927,3
    .complete 93927,4
    .target Skypriest Aanders
step
    .goto 2521,33.04,54.63
    >>Kill |cRXP_ENEMY_Hippogryph Matriarch|r (Hippogryph Harassment)
    .complete 92516,3
    .mob Hippogryph Matriarch
step
    .goto 2521,35.62,53.65
    >>Kill |cRXP_ENEMY_Hippogryph Protector|r (Hippogryph Harassment)
    >>Open |cRXP_PICK_Hippogryph Down|r. Loot |cRXP_LOOT_Hippogryph Down|r (A Little Beauty)
    .complete 92516,2
    .complete 93951,1
    .mob Hippogryph Protector
step
    .goto 2521,38.27,52.51
    >>Kill |cRXP_ENEMY_Hippogryph Youth|r, |cRXP_ENEMY_Hippogryph Protector|r or |cRXP_ENEMY_Galestrider|r. Loot |cRXP_LOOT_Small Egg|r (Restocking the Larders)
    >>Kill |cRXP_ENEMY_Hippogryph Youth|r (Hippogryph Harassment)
    .complete 92553,1
    .complete 92516,1
    .mob Hippogryph Youth
    .mob Hippogryph Protector
    .mob Galestrider
step
    .goto 2521,39.96,44.69
    >>Kill |cRXP_ENEMY_Prideclaw|r. Loot |cRXP_LOOT_Prideclaw Pelt|r (The Problem With Prideclaws)
    .complete 92515,1
    .mob Prideclaw
step
    .goto 2521,43.51,44.77
    >>Talk to |cRXP_FRIENDLY_Illaya Amberwind|r
    .turnin 94411 >>Turn in Meddlesome Mages
    .target Illaya Amberwind
step
    .goto 2521,43.85,43.84
    >>Talk to |cRXP_FRIENDLY_Zerril Softbreeze|r
    .turnin 92553 >>Turn in Restocking the Larders
    .target Zerril Softbreeze
step
    .goto 2521,44.88,44.18
    >>Talk to |cRXP_FRIENDLY_Taleen Shimmerthread|r
    .turnin 93951 >>Turn in A Little Beauty
    .target Taleen Shimmerthread
step
    .goto 2521,44.68,44.52
    >>Talk to |cRXP_FRIENDLY_Indari Sunseam|r
    .turnin 92515 >>Turn in The Problem With Prideclaws
    .target Indari Sunseam
step
    .goto 2521,44.46,44.96
    >>Talk to |cRXP_FRIENDLY_Teeri Wellwind|r
    .turnin 93319 >>Turn in Pilfered Windstones
    .turnin 92516 >>Turn in Hippogryph Harassment
    .target Teeri Wellwind
step
    .goto 2521,45.24,45.18
    >>Talk to |cRXP_FRIENDLY_Danarii Bellowveil|r
    .turnin 92551 >>Turn in Stolen Supplies
    .target Danarii Bellowveil
step
    .goto 2521,45.67,45.50
    >>Talk to |cRXP_FRIENDLY_Constable Aonda|r
    .turnin 93927 >>Turn in A Last Request
    .turnin 92550 >>Turn in Havoc in the Highlands
    .target Constable Aonda
]])

-- Source: guides/horde/zones/06_10_Durotar.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 06-10
<< Horde
#name 06-10 Durotar (H)
#displayname 6-10 Durotar
#next 09-10 The Barrens (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Durotar,55.28,75.49
    >>|cRXP_WARN_The quests in this guide are for level 6 and up. If you're lower, do another zone of your level first|r
    .xp 6
step
    .goto Durotar,55.28,75.49
    >>Talk to |cRXP_FRIENDLY_Xar'Ti|r
    .accept 97223 >>Accept Bloodtalon Matriarch
    .target Xar'Ti
step
    .goto Durotar,55.94,74.39
    >>Talk to |cRXP_FRIENDLY_Master Vornal|r
    .accept 97225 >>Accept Forgotten Loa Idols
    .target Master Vornal
step
    .goto Durotar,55.95,74.72
    >>Talk to |cRXP_FRIENDLY_Master Gadrin|r
    .accept 808 >>Accept Minshina's Skull
    .accept 826 >>Accept Zalazane
    .target Master Gadrin
step
    .goto Durotar,65.56,84.74
    >>Open |cRXP_PICK_Forgotten Loa Idol|r. Loot |cRXP_LOOT_Forgotten Loa Idol|r (Forgotten Loa Idols)
    .complete 97225,1
step
    .goto Durotar,67.44,87.82
    >>Open |cRXP_PICK_Imprisoned Darkspear|r. Loot |cRXP_LOOT_Minshina's Skull|r (Minshina's Skull)
    >>Kill |cRXP_ENEMY_Zalazane|r. Loot |cRXP_LOOT_Zalazane's Head|r (Zalazane)
    >>Kill |cRXP_ENEMY_Voodoo Troll|r (Zalazane)
    *Zalazane has more parts after this
    .complete 808,1
    .mob Zalazane
    .mob Voodoo Troll
step
    .goto Durotar,67.14,84.99
    >>Kill |cRXP_ENEMY_Hexed Troll|r (Zalazane)
    .complete 826,1
    .complete 826,2
    .complete 826,3
    .mob Hexed Troll
step
    .goto Durotar,52.24,43.15
    >>Talk to |cRXP_FRIENDLY_Orgnil Soulscar|r
    .accept 99048 >>Accept A Missing Hand (level 8)
    .target Orgnil Soulscar
step
    .goto Durotar,58.60,45.60
    >>Talk to |cRXP_FRIENDLY_Heglan Shadeeye|r
    .turnin 99048 >>Turn in A Missing Hand
    .accept 99049 >>Accept Threat from Below (level 8)
    .target Heglan Shadeeye
step
    .goto Durotar,58.85,44.35
    >>Open |cRXP_PICK_Abandoned Dagger|r. Loot |cRXP_LOOT_Orcish Dagger|r (Threat from Below)
    >>Open |cRXP_PICK_Weapon Piece|r. Loot |cRXP_LOOT_Broken Bone Trident|r (Threat from Below)
    .complete 99049,1
    .complete 99049,3
step
    .goto Durotar,60.08,42.45
    >>Open |cRXP_PICK_Strange Debris|r. Loot |cRXP_LOOT_Banner Scrap|r (Threat from Below)
    .complete 99049,2
step
    .goto Durotar,52.24,43.15
    >>Talk to |cRXP_FRIENDLY_Orgnil Soulscar|r
    .turnin 99049 >>Turn in Threat from Below
    .accept 99051 >>Accept Threat from Below (level 8)
    .target Orgnil Soulscar
step
    .goto Durotar,51.95,43.50
    >>Talk to |cRXP_FRIENDLY_Gar'Thok|r
    .accept 837 >>Accept Encroachment
    .target Gar'Thok
step
    .goto Durotar,51.11,42.45
    >>Talk to |cRXP_FRIENDLY_Cook Torka|r
    .accept 815 >>Accept Break a Few Eggs
    .target Cook Torka
step
    .goto Durotar,58.38,26.21
    >>Kill |cRXP_ENEMY_Spitelash Scout|r or |cRXP_ENEMY_Spitelash Attendant|r. Loot |cRXP_LOOT_Naga Spinefin|r (Threat from Below)
    .complete 99051,1
    .mob Spitelash Scout
    .mob Spitelash Attendant
step
    .goto Durotar,52.24,43.15
    >>Talk to |cRXP_FRIENDLY_Orgnil Soulscar|r
    .turnin 99051 >>Turn in Threat from Below
    .accept 99052 >>Accept Threat from Below (level 8)
    .target Orgnil Soulscar
step
    .goto Durotar,68.81,71.78
    >>Kill |cRXP_ENEMY_Bloodtalon Matriarch|r. Loot |cRXP_LOOT_Bloodtalon Matriarch Eggs|r (Bloodtalon Matriarch)
    >>Open |cRXP_PICK_Taillasher Eggs|r. Loot |cRXP_LOOT_Taillasher Egg|r (Break a Few Eggs)
    .complete 97223,1
    .complete 815,1
    .mob Bloodtalon Matriarch
step
    .goto Durotar,55.95,74.72
    >>Talk to |cRXP_FRIENDLY_Master Gadrin|r
    .turnin 97225 >>Turn in Forgotten Loa Idols
    .turnin 808 >>Turn in Minshina's Skull
    .turnin 826 >>Turn in Zalazane
    .target Master Gadrin
step
    .goto Durotar,55.28,75.49
    >>Talk to |cRXP_FRIENDLY_Xar'Ti|r
    .turnin 97223 >>Turn in Bloodtalon Matriarch
    .target Xar'Ti
step
    .goto Durotar,46.40,49.00
    >>Kill |cRXP_ENEMY_Razormane Scout|r (Encroachment)
    >>Kill |cRXP_ENEMY_Razormane Quilboar|r (Encroachment)
    .complete 837,2
    .complete 837,1
    .mob Razormane Scout
    .mob Razormane Quilboar
step
    .goto Durotar,43.20,39.40
    >>Kill |cRXP_ENEMY_Razormane Battleguard|r (Encroachment)
    >>Kill |cRXP_ENEMY_Razormane Dustrunner|r (Encroachment)
    .complete 837,4
    .complete 837,3
    .mob Razormane Battleguard
    .mob Razormane Dustrunner
step
    .goto Durotar,43.10,30.24
    >>Talk to |cRXP_FRIENDLY_Misha Tor'kren|r
    .accept 816 >>Accept Lost But Not Forgotten (level 8)
    .target Misha Tor'kren
step
    .goto Durotar,46.37,22.94
    >>Talk to |cRXP_FRIENDLY_Rezlak|r
    .accept 834 >>Accept Winds in the Desert (level 7)
    .target Rezlak
step
    .goto Durotar,52.24,21.77
    >>Kill |cRXP_ENEMY_Dustwind Storm Witch|r or |cRXP_ENEMY_Dustwind Eggtender|r until you get |cRXP_LOOT_Dull Storm Orb|r, then use it to start the quest
    .mob Dustwind Storm Witch
    .mob Dustwind Eggtender
    .collect 277661,1,97281
    .use 277661
    .accept 97281 >>Accept A Simmering Storm (level 7)
step
    .goto Durotar,50.09,25.75
    >>Open |cRXP_PICK_Stolen Supply Sack|r. Loot |cRXP_LOOT_Sack of Supplies|r (Winds in the Desert)
    .complete 834,1
step
    .goto Durotar,46.37,22.94
    >>Talk to |cRXP_FRIENDLY_Rezlak|r
    .turnin 834 >>Turn in Winds in the Desert
    .turnin 97281 >>Turn in A Simmering Storm
    .accept 835 >>Accept Securing the Lines (level 7)
    .accept 97282 >>Accept Stormy Potential
    .target Rezlak
step
    .goto Durotar,41.54,18.60
    >>Talk to |cRXP_FRIENDLY_Rhinag|r
    .accept 812 >>Accept Need for a Cure (level 7)
    .target Rhinag
step
    .goto Durotar,34.98,26.13
    >>Kill |cRXP_ENEMY_Dreadmaw Crocolisk|r. Loot |cRXP_LOOT_Kron's Amulet|r (Lost But Not Forgotten)
    .complete 816,1
    .mob Dreadmaw Crocolisk
step
    .goto Durotar,39.63,28.11
    >>Kill |cRXP_ENEMY_Thunder Lizard|r, |cRXP_ENEMY_Lightning Hide|r or |cRXP_ENEMY_Halikor|r (elite, bring help). Loot |cRXP_LOOT_Charged Thunder Lizard Organ|r (Stormy Potential)
    .complete 97282,1
    .mob Thunder Lizard
    .mob Lightning Hide
    .mob Halikor
step
    .goto Durotar,43.10,30.24
    >>Talk to |cRXP_FRIENDLY_Misha Tor'kren|r
    .turnin 816 >>Turn in Lost But Not Forgotten
    .target Misha Tor'kren
step
    .goto Durotar,52.81,24.29
    >>Kill |cRXP_ENEMY_Dustwind Savage|r (Securing the Lines)
    .complete 835,1
    .mob Dustwind Savage
step
    .goto Durotar,59.22,17.60
    >>Kill |cRXP_ENEMY_Aggor the Young|r (elite, bring help). Loot |cRXP_LOOT_Aggor's Belt|r (Threat from Below)
    .complete 99052,1
    .mob Aggor the Young
step
    .goto Durotar,52.01,21.41
    >>Kill |cRXP_ENEMY_Dustwind Storm Witch|r (Securing the Lines)
    .complete 835,2
    .mob Dustwind Storm Witch
step
    .goto Durotar,46.37,22.94
    >>Talk to |cRXP_FRIENDLY_Rezlak|r
    .turnin 97282 >>Turn in Stormy Potential
    .turnin 835 >>Turn in Securing the Lines
    .target Rezlak
step
    .goto Durotar,51.11,42.45
    >>Talk to |cRXP_FRIENDLY_Cook Torka|r
    .turnin 815 >>Turn in Break a Few Eggs
    .target Cook Torka
step
    .goto Durotar,51.95,43.50
    >>Talk to |cRXP_FRIENDLY_Gar'Thok|r
    .turnin 837 >>Turn in Encroachment
    .target Gar'Thok
step
    .goto Durotar,52.24,43.15
    >>Talk to |cRXP_FRIENDLY_Orgnil Soulscar|r
    .turnin 99052 >>Turn in Threat from Below
    .target Orgnil Soulscar
step
    .goto Durotar,52.24,43.15
    >>|cRXP_WARN_The next quests are for level 9 and up. If you're lower, do another zone of your level first|r
    .xp 9
step
    .goto Durotar,52.24,43.15
    >>Talk to |cRXP_FRIENDLY_Orgnil Soulscar|r
    .accept 806 >>Accept Dark Storms
    .target Orgnil Soulscar
    *Only if you have done Report to Orgnil (823, in the 1-5 guide)
    .isQuestTurnedIn 823
step
    .goto Durotar,50.84,43.59
    >>Talk to |cRXP_FRIENDLY_Takrin Pathseeker|r
    .accept 840 >>Accept Conscript of the Horde (level 10)
    .target Takrin Pathseeker
    *Conscript of the Horde: keep it, you turn it in when you go to Kargal Battlescar in The Barrens
step
    .goto Durotar,40.68,30.13
    >>Kill |cRXP_ENEMY_Halikor|r (elite, bring help) until you get |cRXP_LOOT_Halikor's Hoof|r, then use it to start the quest
    .mob Halikor
    .collect 275723,1,96877
    .use 275723
    .accept 96877 >>Accept Halikor's Hoof
step
    .goto Durotar,42.12,26.66
    >>Kill |cRXP_ENEMY_Fizzle Darkstorm|r. Loot |cRXP_LOOT_Fizzle's Claw|r (Dark Storms)
    .complete 806,1
    .mob Fizzle Darkstorm
    .isOnQuest 806
step
    .goto Durotar,52.24,43.15
    >>Talk to |cRXP_FRIENDLY_Orgnil Soulscar|r
    .turnin 806 >>Turn in Dark Storms
    .target Orgnil Soulscar
    .isOnQuest 806
step
    .goto Durotar,52.24,43.15
    >>Talk to |cRXP_FRIENDLY_Orgnil Soulscar|r
    .accept 828 >>Accept Margoz
    .target Orgnil Soulscar
    .isQuestTurnedIn 806
step
    .goto Durotar,56.41,20.04
    >>Talk to |cRXP_FRIENDLY_Margoz|r
    .turnin 828 >>Turn in Margoz
    .target Margoz
    .isOnQuest 828
step
    .goto Durotar,56.41,20.04
    >>Talk to |cRXP_FRIENDLY_Margoz|r
    .accept 827 >>Accept Skull Rock
    .target Margoz
    .isQuestTurnedIn 828
step
    .goto Durotar,52.41,26.80
    >>Kill |cRXP_ENEMY_Burning Blade Thug|r, |cRXP_ENEMY_Burning Blade Neophyte|r or |cRXP_ENEMY_Burning Blade Cultist|r. Loot |cRXP_LOOT_Searing Collar|r (Skull Rock)
    .complete 827,1
    .mob Burning Blade Thug
    .mob Burning Blade Neophyte
    .mob Burning Blade Cultist
    .isOnQuest 827
step
    .goto Durotar,56.41,20.04
    >>Talk to |cRXP_FRIENDLY_Margoz|r
    .turnin 827 >>Turn in Skull Rock
    .target Margoz
    .isOnQuest 827
step
    .goto Durotar,56.41,20.04
    >>Talk to |cRXP_FRIENDLY_Margoz|r
    .accept 829 >>Accept Neeru Fireblade
    .target Margoz
    .isQuestTurnedIn 827
step
    .goto Orgrimmar,47.24,53.58
    >>Get |cRXP_LOOT_Venomtail Antidote|r from |cRXP_FRIENDLY_Kor'ghan|r. You may have to buy it or do something for it (Need for a Cure)
    .complete 812,1
    .target Kor'ghan
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 5726 >>Accept Hidden Enemies
    .target Thrall
    *Hidden Enemies: needed for quests in Ragefire Chasm
step
    .goto Orgrimmar,63.28,44.75
    >>Talk to |cRXP_FRIENDLY_Kamari|r
    .turnin 96877 >>Turn in Halikor's Hoof
    .target Kamari
step
    .goto Durotar,52.61,8.82
    >>Kill |cRXP_ENEMY_Gazz'uz|r until you get |cRXP_LOOT_Eye of Burning Shadow|r, then use it to start the quest
    .mob Gazz'uz
    .collect 4903,1,832
    .use 4903
    .accept 832 >>Accept Burning Shadows
step
    .goto Durotar,53.08,9.40
    >>Kill |cRXP_ENEMY_Burning Blade Fanatic|r or |cRXP_ENEMY_Burning Blade Apprentice|r. Loot |cRXP_LOOT_Lieutenant's Insignia|r (Hidden Enemies)
    .complete 5726,1
    .mob Burning Blade Fanatic
    .mob Burning Blade Apprentice
step
    .goto Durotar,41.54,18.60
    >>Talk to |cRXP_FRIENDLY_Rhinag|r
    .turnin 812 >>Turn in Need for a Cure
    .target Rhinag
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r
    .turnin 829 >>Turn in Neeru Fireblade
    .target Neeru Fireblade
    .isOnQuest 829
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r
    .turnin 832 >>Turn in Burning Shadows
    .target Neeru Fireblade
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin 5726 >>Turn in Hidden Enemies
    .target Thrall
step << Skyborne
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -95350,1 >>Turn in Welcome to Azeroth if you have it << Skyborne
    .target Thrall
    .isOnQuest 95350
]])

-- Source: guides/horde/zones/06_10_Mulgore.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 06-10
<< Horde
#name 06-10 Mulgore (H)
#displayname 6-10 Mulgore
#next 09-10 The Barrens (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Mulgore,46.68,63.83
    >>|cRXP_WARN_The quests in this guide are for level 6 and up. If you're lower, do another zone of your level first|r
    .xp 6
step
    .goto Mulgore,46.68,63.83
    >>Talk to |cRXP_FRIENDLY_Brave Wildrunner|r
    .accept 99079 >>Accept Longwalker Malah
    .target Brave Wildrunner
step
    .goto Mulgore,54.76,64.27
    >>Talk to |cRXP_FRIENDLY_Morin Cloudstalker|r
    .accept 764 >>Accept The Venture Co.
    .target Morin Cloudstalker
    *Only if you have done The Ravaged Caravan (751, in the 1-5 guide)
    .isQuestTurnedIn 751
step
    .goto Mulgore,57.62,63.18
    >>Talk to |cRXP_FRIENDLY_Malah Longwind|r
    .turnin 99079 >>Turn in Longwalker Malah
    .accept 99081 >>Accept Grim Tidings
    .target Malah Longwind
step << Tauren
    .goto Mulgore,47.52,63.58
    >>Talk to |cRXP_FRIENDLY_Mull Thunderhorn|r
    .accept 759 >>Accept Wildmane Totem << Tauren
    .target Mull Thunderhorn
    *Only if you have done Thunderhorn Cleansing (758, in the 1-5 guide)
    .isQuestTurnedIn 758
step
    .goto Mulgore,46.68,63.83
    >>Talk to |cRXP_FRIENDLY_Brave Wildrunner|r
    .turnin 99081 >>Turn in Grim Tidings
    .accept 99101 >>Accept Our Ancient Enemy
    .target Brave Wildrunner
step
    .goto Mulgore,46.67,63.38
    >>Talk to |cRXP_FRIENDLY_Baine Bloodhoof|r
    .turnin 99101 >>Turn in Our Ancient Enemy
    .accept 746 >>Accept Dwarven Digging
    .accept 99080 >>Accept Drive Them Out
    .target Baine Bloodhoof
step
    .goto Mulgore,33.10,54.80
    >>Open |cRXP_PICK_Forge|r. Loot |cRXP_LOOT_Broken Tools|r (Dwarven Digging)
    .complete 746,1
step
    .goto Mulgore,34.31,43.29
    >>Talk to |cRXP_FRIENDLY_Seer Wiserunner|r
    .accept 773 >>Accept Rite of Wisdom
    .target Seer Wiserunner
    *Only if you have done Rite of Vision (772, in the 1-5 guide)
    .isQuestTurnedIn 772
step
    .goto Mulgore,56.98,34.55
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Raintotem|r
    .accept 833 >>Accept A Sacred Burial (level 7)
    .target Lorekeeper Raintotem
step
    .goto Mulgore,58.31,30.70
    >>Talk to |cRXP_FRIENDLY_Ancestral Spirit|r
    .turnin 773 >>Turn in Rite of Wisdom
    .target Ancestral Spirit
    .isOnQuest 773
step
    .goto Mulgore,58.31,30.70
    >>Talk to |cRXP_FRIENDLY_Ancestral Spirit|r
    .accept 775 >>Accept Journey into Thunder Bluff
    .target Ancestral Spirit
    .isQuestTurnedIn 773
step
    .goto Mulgore,57.96,30.92
    >>Kill |cRXP_ENEMY_Bristleback Interloper|r (A Sacred Burial)
    .complete 833,1
    .mob Bristleback Interloper
step
    .goto Mulgore,56.98,34.55
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Raintotem|r
    .turnin 833 >>Turn in A Sacred Burial
    .target Lorekeeper Raintotem
step
    .goto Mulgore,60.63,48.47
    >>Kill |cRXP_ENEMY_Venture Co. Worker|r (The Venture Co.)
    .complete 764,1
    .mob Venture Co. Worker
    .isOnQuest 764
step
    .goto Mulgore,61.19,49.32
    >>Kill |cRXP_ENEMY_Supervisor Fizsprocket|r until you get |cRXP_LOOT_Mulgore Expansion Plans|r, then use it to start the quest
    .mob Supervisor Fizsprocket
    .collect 281031,1,98424
    .use 281031
    .accept 98424 >>Accept Fizsprocket's Notes
step
    .goto Mulgore,61.67,47.31
    >>Open |cRXP_PICK_Barrens Operations Best Practices|r. Loot |cRXP_LOOT_Barrens Operations Best Practices|r (Fizsprocket's Notes)
    .complete 98424,2
step
    .goto Mulgore,59.31,47.14
    >>Kill |cRXP_ENEMY_Venture Co. Supervisor|r (The Venture Co.)
    .complete 764,2
    .mob Venture Co. Supervisor
    .isOnQuest 764
step
    .goto Mulgore,59.02,46.41
    >>Open |cRXP_PICK_One "Gerenzo", of Stonetalon|r. Loot |cRXP_LOOT_One "Gerenzo", of Stonetalon|r (Fizsprocket's Notes)
    >>Open |cRXP_PICK_Shredder Operation Instructions|r. Loot |cRXP_LOOT_Shredder Operation Instructions|r (Fizsprocket's Notes)
    .complete 98424,3
    .complete 98424,1
step
    .goto Mulgore,62.92,60.80
    >>Kill |cRXP_ENEMY_Galak Outrunner|r (Drive Them Out)
    >>Kill |cRXP_ENEMY_Galak Centaur|r (Drive Them Out)
    *Drive Them Out has more parts after this
    +Done here
    .mob Galak Outrunner
    .mob Galak Centaur
step << Tauren
    .goto Mulgore,60.88,62.45
    >>Kill |cRXP_ENEMY_Prairie Wolf Alpha|r. Loot |cRXP_LOOT_Prairie Alpha Tooth|r (Wildmane Totem)
    .complete 759,1
    .mob Prairie Wolf Alpha
    .isOnQuest 759
step
    .goto Mulgore,60.33,60.49
    >>Kill |cRXP_ENEMY_Herak the Pillager|r. Loot |cRXP_LOOT_Herak's Head|r (Drive Them Out)
    .complete 99080,1
    .complete 99080,2
    .complete 99080,3
    .mob Herak the Pillager
step
    .goto Mulgore,54.76,64.27
    >>Talk to |cRXP_FRIENDLY_Morin Cloudstalker|r
    .turnin 764 >>Turn in The Venture Co.
    .target Morin Cloudstalker
    .isOnQuest 764
step
    .goto Mulgore,54.76,64.27
    >>Talk to |cRXP_FRIENDLY_Morin Cloudstalker|r
    .turnin 98424 >>Turn in Fizsprocket's Notes
    .target Morin Cloudstalker
step << Tauren
    .goto Mulgore,47.52,63.58
    >>Talk to |cRXP_FRIENDLY_Mull Thunderhorn|r
    .turnin 759 >>Turn in Wildmane Totem << Tauren
    .target Mull Thunderhorn
    .isOnQuest 759
step << Tauren
    .goto Mulgore,47.52,63.58
    >>Talk to |cRXP_FRIENDLY_Mull Thunderhorn|r
    .accept 760 >>Accept Wildmane Cleansing << Tauren
    .target Mull Thunderhorn
    .isQuestTurnedIn 759
step << Tauren
    .goto Mulgore,42.70,24.98
    >>Cleanse the Wildmane Well (Wildmane Cleansing)
    .complete 760,1
    .use 5416
    .isOnQuest 760
step << Tauren
    .goto Mulgore,47.52,63.58
    >>Talk to |cRXP_FRIENDLY_Mull Thunderhorn|r
    .turnin 760 >>Turn in Wildmane Cleansing << Tauren
    .target Mull Thunderhorn
    .isOnQuest 760
step << Tauren
    .goto Mulgore,47.52,63.58
    >>Talk to |cRXP_FRIENDLY_Mull Thunderhorn|r
    .accept 98435 >>Accept Thunderhorn's Report << Tauren
    .target Mull Thunderhorn
    .isQuestTurnedIn 760
step
    .goto Mulgore,46.67,63.38
    >>Talk to |cRXP_FRIENDLY_Baine Bloodhoof|r
    .turnin 746 >>Turn in Dwarven Digging
    .turnin 99080 >>Turn in Drive Them Out
    .accept 99082 >>Accept The High Chieftain
    .target Baine Bloodhoof
step
    .goto Mulgore,46.03,63.44
    >>|cRXP_WARN_The next quests are for level 9 and up. If you're lower, do another zone of your level first|r
    .xp 9
step
    .goto Mulgore,46.03,63.44
    >>Talk to |cRXP_FRIENDLY_Skorn Whitecloud|r
    .accept 861 >>Accept The Hunter's Way (level 10)
    .target Skorn Whitecloud
step
    .goto Mulgore,54.76,64.27
    >>Talk to |cRXP_FRIENDLY_Morin Cloudstalker|r
    .accept 765 >>Accept Supervisor Fizsprocket
    .target Morin Cloudstalker
    *Only if you have done The Ravaged Caravan (751, in the 1-5 guide)
    .isQuestTurnedIn 751
step
    .goto Mulgore,54.76,64.27
    >>Talk to |cRXP_FRIENDLY_Morin Cloudstalker|r
    .accept 98427 >>Accept Ceasing Operations
    .target Morin Cloudstalker
step
    .goto Mulgore,61.19,49.32
    >>Kill |cRXP_ENEMY_Supervisor Fizsprocket|r. Loot |cRXP_LOOT_Fizsprocket's Clipboard|r (Supervisor Fizsprocket)
    .complete 765,1
    .mob Supervisor Fizsprocket
    .isOnQuest 765
step
    .goto Mulgore,56.76,42.75
    >>Kill |cRXP_ENEMY_Venture Co. Clearclutter|r (elite, bring help). Loot |cRXP_LOOT_Clearcutter Key|r (Ceasing Operations)
    .complete 98427,1
    .mob Venture Co. Clearclutter
step
    .goto Mulgore,51.08,33.13
    >>Kill |cRXP_ENEMY_Flatland Prowler|r. Loot |cRXP_LOOT_Flatland Prowler Claw|r (The Hunter's Way)
    .complete 861,1
    .mob Flatland Prowler
step
    .goto Thunder Bluff,60.30,51.68
    >>Talk to |cRXP_FRIENDLY_Cairne Bloodhoof|r
    .turnin 775 >>Turn in Journey into Thunder Bluff
    .target Cairne Bloodhoof
    .isOnQuest 775
step
    .goto Thunder Bluff,60.30,51.68
    >>Talk to |cRXP_FRIENDLY_Cairne Bloodhoof|r
    .accept 776 >>Accept Rites of the Earthmother
    .target Cairne Bloodhoof
    .isQuestTurnedIn 775
step
    .goto Thunder Bluff,60.30,51.68
    >>Talk to |cRXP_FRIENDLY_Cairne Bloodhoof|r
    .turnin 99082 >>Turn in The High Chieftain
    .target Cairne Bloodhoof
step
    .goto Thunder Bluff,37.75,59.57
    >>Talk to |cRXP_FRIENDLY_Eyahn Eagletalon|r
    .accept 744 >>Accept Preparation for Ceremony
    .target Eyahn Eagletalon
step
    .goto Mulgore,34.70,34.23
    >>Kill |cRXP_ENEMY_Ghost Howl|r until you get |cRXP_LOOT_Demon Scarred Cloak|r, then use it to start the quest
    .mob Ghost Howl
    .collect 4854,1,770
    .use 4854
    .accept 770 >>Accept The Demon Scarred Cloak
step
    .goto Mulgore,32.83,33.63
    >>Kill |cRXP_ENEMY_Windfury Matriarch|r. Loot |cRXP_LOOT_Bronze Feather|r (Preparation for Ceremony)
    >>Kill |cRXP_ENEMY_Windfury Sorceress|r. Loot |cRXP_LOOT_Azure Feather|r (Preparation for Ceremony)
    .complete 744,2
    .complete 744,1
    .mob Windfury Matriarch
    .mob Windfury Sorceress
step
    .goto Mulgore,33.35,22.54
    >>Talk to |cRXP_FRIENDLY_Alaana Stormwalker|r
    .turnin -95349,1 >>Turn in The Earthen Ring if you have it
    .target Alaana Stormwalker
    .isOnQuest 95349
step << Skyborne
    .goto Mulgore,33.35,22.54
    >>Talk to |cRXP_FRIENDLY_Alaana Stormwalker|r
    .accept 95350 >>Accept Welcome to Azeroth << Skyborne
    .target Alaana Stormwalker
    *Welcome to Azeroth: keep it, you turn it in when you go to Thrall in Orgrimmar
step
    .goto Mulgore,51.25,24.82
    >>Kill |cRXP_ENEMY_Arra'chea|r. Loot |cRXP_LOOT_Horn of Arra'chea|r (Rites of the Earthmother)
    .complete 776,1
    .mob Arra'chea
    .isOnQuest 776
step
    .goto Thunder Bluff,78.62,28.56
    >>Talk to |cRXP_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .turnin -1489,1 >>Turn in Hamuul Runetotem if you have it
    .target Arch Druid Hamuul Runetotem
    .isOnQuest 1489
step << Tauren
    .goto Thunder Bluff,78.62,28.56
    >>Talk to |cRXP_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .turnin 98435 >>Turn in Thunderhorn's Report << Tauren
    .target Arch Druid Hamuul Runetotem
    .isOnQuest 98435
step
    .goto Thunder Bluff,60.30,51.68
    >>Talk to |cRXP_FRIENDLY_Cairne Bloodhoof|r
    .turnin 776 >>Turn in Rites of the Earthmother
    .target Cairne Bloodhoof
    .isOnQuest 776
step
    .goto Thunder Bluff,37.75,59.57
    >>Talk to |cRXP_FRIENDLY_Eyahn Eagletalon|r
    .turnin 744 >>Turn in Preparation for Ceremony
    .target Eyahn Eagletalon
step
    .goto Thunder Bluff,61.54,80.92
    >>Talk to |cRXP_FRIENDLY_Melor Stonehoof|r
    .turnin 861 >>Turn in The Hunter's Way
    .target Melor Stonehoof
step
    .goto Mulgore,46.03,63.44
    >>Talk to |cRXP_FRIENDLY_Skorn Whitecloud|r
    .turnin 770 >>Turn in The Demon Scarred Cloak
    .target Skorn Whitecloud
step
    .goto Mulgore,54.76,64.27
    >>Talk to |cRXP_FRIENDLY_Morin Cloudstalker|r
    .turnin 765 >>Turn in Supervisor Fizsprocket
    .target Morin Cloudstalker
    .isOnQuest 765
step
    .goto Mulgore,54.76,64.27
    >>Talk to |cRXP_FRIENDLY_Morin Cloudstalker|r
    .turnin 98427 >>Turn in Ceasing Operations
    .target Morin Cloudstalker
]])

-- Source: guides/horde/zones/06_10_Tirisfal_Glades.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 06-10
<< Horde
#name 06-10 Tirisfal Glades (H)
#displayname 6-10 Tirisfal Glades
#next 09-10 Silverpine Forest (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Tirisfal Glades,57.44,48.85
    >>|cRXP_WARN_The quests in this guide are for level 6 and up. If you're lower, do another zone of your level first|r
    .xp 6
step
    .goto Tirisfal Glades,57.44,48.85
    >>Talk to |cRXP_FRIENDLY_Junior Apothecary Holland|r
    .accept 99142 >>Accept Tomb Weed
    .target Junior Apothecary Holland
    *Only if you have done Doom Weed (5482, in the 1-5 guide)
    .isQuestTurnedIn 5482
step
    .goto Tirisfal Glades,58.20,51.45
    >>Talk to |cRXP_FRIENDLY_Deathguard Dillinger|r
    .accept 426 >>Accept The Mills Overrun
    .target Deathguard Dillinger
    *Only if you have done A Putrid Task (404, in the 1-5 guide)
    .isQuestTurnedIn 404
step
    .goto Tirisfal Glades,59.45,52.40
    >>Talk to |cRXP_FRIENDLY_Apothecary Johaan|r
    .accept 367 >>Accept A New Plague
    .target Apothecary Johaan
step
    .goto Tirisfal Glades,60.59,51.76
    >>Talk to |cRXP_FRIENDLY_Executor Zygand|r
    .accept 370 >>Accept At War With The Scarlet Crusade
    .target Executor Zygand
    *Only if you have done At War With The Scarlet Crusade (427, in the 1-5 guide)
    .isQuestTurnedIn 427
step
    .goto Tirisfal Glades,60.74,51.50
    >>Click |cRXP_PICK_Wanted!|r
    .accept 398 >>Accept WANTED: Maggot Eye
step
    .goto Tirisfal Glades,61.26,50.84
    >>Talk to |cRXP_FRIENDLY_Magistrate Sevren|r
    .accept 359 >>Accept Forsaken Duties
    .target Magistrate Sevren
    *Only if you have done Graverobbers (358, in the 1-5 guide)
    .isQuestTurnedIn 358
step
    .goto Tirisfal Glades,61.72,52.29
    >>Talk to |cRXP_FRIENDLY_Coleman Farthing|r
    .accept 354 >>Accept Deaths in the Family (level 7)
    .accept 362 >>Accept The Haunted Mills (level 7)
    .target Coleman Farthing
step
    .goto Tirisfal Glades,61.89,52.73
    >>Talk to |cRXP_FRIENDLY_Gretchen Dedmar|r
    .accept 375 >>Accept The Chill of Death (level 7)
    .target Gretchen Dedmar
step
    .goto Tirisfal Glades,65.43,60.12
    >>Talk to |cRXP_FRIENDLY_Shelene Rhobart|r
    .accept 97558 >>Accept Hides for the Forsaken
    .target Shelene Rhobart
step
    .goto Tirisfal Glades,65.49,60.25
    >>Talk to |cRXP_FRIENDLY_Deathguard Linnea|r
    .turnin 359 >>Turn in Forsaken Duties
    .target Deathguard Linnea
    .isOnQuest 359
step
    .goto Tirisfal Glades,65.49,60.25
    >>Talk to |cRXP_FRIENDLY_Deathguard Linnea|r
    .accept 356 >>Accept Rear Guard Patrol
    .target Deathguard Linnea
    *Rear Guard Patrol: needed for quests in Ruins of Lordaeron
step
    .goto Tirisfal Glades,65.49,60.25
    >>Talk to |cRXP_FRIENDLY_Deathguard Linnea|r
    .accept 360 >>Accept Return to the Magistrate
    .target Deathguard Linnea
    .isQuestTurnedIn 359
step
    .goto Tirisfal Glades,75.78,61.10
    >>Open |cRXP_PICK_Tomb Weed|r. Loot |cRXP_LOOT_Tomb Weed|r (Tomb Weed)
    .complete 99142,1
    .isOnQuest 99142
step
    .goto Tirisfal Glades,76.14,61.08
    >>Kill |cRXP_ENEMY_Bleeding Horror|r (Rear Guard Patrol)
    >>Kill |cRXP_ENEMY_Wandering Spirit|r (Rear Guard Patrol)
    .complete 356,1
    .complete 356,2
    .mob Bleeding Horror
    .mob Wandering Spirit
step
    .goto Tirisfal Glades,66.72,28.12
    >>Kill |cRXP_ENEMY_Vile Fin Muckdweller|r or |cRXP_ENEMY_Vile Fin Minor Oracle|r. Loot |cRXP_LOOT_Vile Fin Murloc Skin|r (Hides for the Forsaken)
    .complete 97558,3
    .mob Vile Fin Muckdweller
    .mob Vile Fin Minor Oracle
step
    .goto Tirisfal Glades,58.66,30.77
    >>Kill |cRXP_ENEMY_Maggot Eye|r. Loot |cRXP_LOOT_Maggot Eye's Paw|r (WANTED: Maggot Eye)
    .complete 398,1
    .mob Maggot Eye
step
    .goto Tirisfal Glades,49.74,36.34
    >>Kill |cRXP_ENEMY_Nissa Agamand|r. Loot |cRXP_LOOT_Nissa's Remains|r (Deaths in the Family)
    .complete 354,2
    .mob Nissa Agamand
step
    .goto Tirisfal Glades,46.11,34.26
    >>Kill |cRXP_ENEMY_Cracked Skull Soldier|r or |cRXP_ENEMY_Rattlecage Soldier|r. Loot |cRXP_LOOT_Notched Rib|r (The Mills Overrun)
    >>Kill |cRXP_ENEMY_Darkeye Bonecaster|r. Loot |cRXP_LOOT_Blackened Skull|r (The Mills Overrun)
    .complete 426,1
    .complete 426,2
    .mob Cracked Skull Soldier
    .mob Rattlecage Soldier
    .mob Darkeye Bonecaster
    .isOnQuest 426
step
    .goto Tirisfal Glades,45.79,29.39
    >>Kill |cRXP_ENEMY_Gregor Agamand|r. Loot |cRXP_LOOT_Gregor's Remains|r (Deaths in the Family)
    .complete 354,1
    .mob Gregor Agamand
step
    .goto Tirisfal Glades,42.84,32.54
    >>Kill |cRXP_ENEMY_Thurman Agamand|r. Loot |cRXP_LOOT_Thurman's Remains|r (Deaths in the Family)
    .complete 354,3
    .mob Thurman Agamand
step
    .goto Tirisfal Glades,40.75,44.96
    >>Kill |cRXP_ENEMY_Decrepit Darkhound|r or |cRXP_ENEMY_Cursed Darkhound|r. Loot |cRXP_LOOT_Darkhound Blood|r (A New Plague)
    >>Kill |cRXP_ENEMY_Decrepit Darkhound|r or |cRXP_ENEMY_Cursed Darkhound|r. Loot |cRXP_LOOT_Darkhound Hide|r (Hides for the Forsaken)
    .complete 367,1
    .complete 97558,2
    .mob Decrepit Darkhound
    .mob Cursed Darkhound
step
    .goto Tirisfal Glades,47.23,40.02
    >>Kill |cRXP_ENEMY_Devlin Agamand|r. Loot |cRXP_LOOT_Devlin's Remains|r (The Haunted Mills)
    .complete 362,1
    .mob Devlin Agamand
step
    .goto Tirisfal Glades,57.44,48.85
    >>Talk to |cRXP_FRIENDLY_Junior Apothecary Holland|r
    .turnin 99142 >>Turn in Tomb Weed
    .target Junior Apothecary Holland
    .isOnQuest 99142
step
    .goto Tirisfal Glades,58.20,51.45
    >>Talk to |cRXP_FRIENDLY_Deathguard Dillinger|r
    .turnin 426 >>Turn in The Mills Overrun
    .target Deathguard Dillinger
    .isOnQuest 426
step
    .goto Tirisfal Glades,59.43,52.19
    >>Talk to |cRXP_FRIENDLY_Carolai Anise|r
    .accept 95314 >>Accept That Shadowvale Green Elixir (level 7)
    .target Carolai Anise
step
    .goto Tirisfal Glades,59.45,52.40
    >>Talk to |cRXP_FRIENDLY_Apothecary Johaan|r
    .turnin 367 >>Turn in A New Plague
    .accept 368 >>Accept A New Plague
    .target Apothecary Johaan
step
    .goto Tirisfal Glades,46.67,60.16
    >>Kill |cRXP_ENEMY_Vampiric Duskbat|r or |cRXP_ENEMY_Greater Duskbat|r. Loot |cRXP_LOOT_Duskbat Pelt|r (The Chill of Death)
    >>Kill |cRXP_ENEMY_Vampiric Duskbat|r or |cRXP_ENEMY_Greater Duskbat|r. Loot |cRXP_LOOT_Duskbat Wing Membrane|r (Hides for the Forsaken)
    .complete 375,1
    .complete 97558,1
    .mob Vampiric Duskbat
    .mob Greater Duskbat
step
    .goto Tirisfal Glades,16.25,55.86
    >>Kill |cRXP_ENEMY_Vile Fin Seer|r or |cRXP_ENEMY_Vile Fin Attacker|r. Loot |cRXP_LOOT_Vile Fin Scale|r (A New Plague)
    .complete 368,1
    .mob Vile Fin Seer
    .mob Vile Fin Attacker
step
    .goto Tirisfal Glades,9.60,63.00
    >>Open |cRXP_PICK_Bottle|r. Loot |cRXP_LOOT_Bottle of Whispering Elixir|r (That Shadowvale Green Elixir)
    .complete 95314,1
step
    .goto Tirisfal Glades,32.60,65.81
    >>Buy |cRXP_LOOT_Coarse Thread|r from |cRXP_FRIENDLY_Margaret Weaver|r (The Chill of Death)
    .complete 375,2
    .target Margaret Weaver
step
    .goto Tirisfal Glades,48.85,66.77
    >>Kill |cRXP_ENEMY_Scarlet Missionary|r (At War With The Scarlet Crusade)
    .complete 370,3
    .mob Scarlet Missionary
    .isOnQuest 370
step
    .goto Tirisfal Glades,51.14,67.80
    >>Kill |cRXP_ENEMY_Captain Perrine|r (At War With The Scarlet Crusade)
    >>Kill |cRXP_ENEMY_Scarlet Zealot|r (At War With The Scarlet Crusade)
    .complete 370,1
    .complete 370,2
    .mob Captain Perrine
    .mob Scarlet Zealot
    .isOnQuest 370
step
    .goto Tirisfal Glades,59.45,52.40
    >>Talk to |cRXP_FRIENDLY_Apothecary Johaan|r
    .turnin 368 >>Turn in A New Plague
    .accept 369 >>Accept A New Plague
    .target Apothecary Johaan
step
    .goto Tirisfal Glades,60.59,51.76
    >>Talk to |cRXP_FRIENDLY_Executor Zygand|r
    .turnin 398 >>Turn in WANTED: Maggot Eye
    .target Executor Zygand
step
    .goto Tirisfal Glades,60.59,51.76
    >>Talk to |cRXP_FRIENDLY_Executor Zygand|r
    .turnin 370 >>Turn in At War With The Scarlet Crusade
    .target Executor Zygand
    .isOnQuest 370
step
    .goto Tirisfal Glades,60.59,51.76
    >>Talk to |cRXP_FRIENDLY_Executor Zygand|r
    .accept 371 >>Accept At War With The Scarlet Crusade
    .target Executor Zygand
    .isQuestTurnedIn 370
step
    .goto Tirisfal Glades,61.72,52.29
    >>Talk to |cRXP_FRIENDLY_Coleman Farthing|r
    .turnin 354 >>Turn in Deaths in the Family
    .turnin 362 >>Turn in The Haunted Mills
    .accept 355 >>Accept Speak with Sevren (level 7)
    .target Coleman Farthing
step
    .goto Tirisfal Glades,61.89,52.73
    >>Talk to |cRXP_FRIENDLY_Gretchen Dedmar|r
    .turnin 375 >>Turn in The Chill of Death
    .target Gretchen Dedmar
step
    .goto Tirisfal Glades,86.74,53.20
    >>Kill |cRXP_ENEMY_Vicious Night Web Spider|r. Loot |cRXP_LOOT_Vicious Night Web Spider Venom|r (A New Plague)
    .complete 369,1
    .mob Vicious Night Web Spider
step
    .goto Tirisfal Glades,78.82,56.13
    >>Kill |cRXP_ENEMY_Captain Vachon|r (At War With The Scarlet Crusade)
    >>Kill |cRXP_ENEMY_Scarlet Friar|r (At War With The Scarlet Crusade)
    .complete 371,1
    .complete 371,2
    .mob Captain Vachon
    .mob Scarlet Friar
    .isOnQuest 371
step
    .goto Tirisfal Glades,65.49,60.25
    >>Talk to |cRXP_FRIENDLY_Deathguard Linnea|r
    .turnin 356 >>Turn in Rear Guard Patrol
    .target Deathguard Linnea
step
    .goto Tirisfal Glades,65.43,60.12
    >>Talk to |cRXP_FRIENDLY_Shelene Rhobart|r
    .turnin 97558 >>Turn in Hides for the Forsaken
    .target Shelene Rhobart
step
    .goto Tirisfal Glades,59.45,52.40
    >>Talk to |cRXP_FRIENDLY_Apothecary Johaan|r
    .turnin 369 >>Turn in A New Plague
    .accept 492 >>Accept A New Plague
    .target Apothecary Johaan
step
    .goto Tirisfal Glades,59.43,52.19
    >>Talk to |cRXP_FRIENDLY_Carolai Anise|r
    .turnin 95314 >>Turn in That Shadowvale Green Elixir
    .target Carolai Anise
step
    .goto Tirisfal Glades,60.59,51.76
    >>Talk to |cRXP_FRIENDLY_Executor Zygand|r
    .turnin 371 >>Turn in At War With The Scarlet Crusade
    .target Executor Zygand
    .isOnQuest 371
step
    .goto Tirisfal Glades,61.94,51.40
    >>Talk to |cRXP_FRIENDLY_Captured Mountaineer|r
    .turnin 492 >>Turn in A New Plague
    .target Captured Mountaineer
step
    .goto Tirisfal Glades,61.26,50.84
    >>Talk to |cRXP_FRIENDLY_Magistrate Sevren|r
    .turnin 360 >>Turn in Return to the Magistrate
    .target Magistrate Sevren
    .isOnQuest 360
step
    .goto Tirisfal Glades,61.26,50.84
    >>Talk to |cRXP_FRIENDLY_Magistrate Sevren|r
    .turnin 355 >>Turn in Speak with Sevren
    .target Magistrate Sevren
step
    .goto Tirisfal Glades,61.26,50.84
    >>|cRXP_WARN_The next quests are for level 9 and up. If you're lower, do another zone of your level first|r
    .xp 9
step
    .goto Tirisfal Glades,61.26,50.84
    >>Talk to |cRXP_FRIENDLY_Magistrate Sevren|r
    .accept 408 >>Accept The Family Crypt
    .target Magistrate Sevren
step
    .goto Tirisfal Glades,60.59,51.76
    >>Talk to |cRXP_FRIENDLY_Executor Zygand|r
    .accept 372 >>Accept At War With The Scarlet Crusade
    .target Executor Zygand
    .isQuestTurnedIn 371
step
    .goto Tirisfal Glades,61.50,53.50
    >>Talk to |cRXP_FRIENDLY_Deathguard Terrence|r
    .accept 96895 >>Accept The Argent Emissary (level 10)
    .target Deathguard Terrence
step
    .goto Tirisfal Glades,65.49,60.25
    >>Talk to |cRXP_FRIENDLY_Deathguard Linnea|r
    .accept 99156 >>Accept Rear Guard Patrol
    .target Deathguard Linnea
    *Rear Guard Patrol: needed for quests in Ruins of Lordaeron
step
    .goto Tirisfal Glades,65.93,61.13
    >>Talk to |cRXP_FRIENDLY_Hadric Harlson|r
    .turnin 96895 >>Turn in The Argent Emissary
    .accept 96897 >>Accept The Cult of the Damned (level 10)
    .accept 96898 >>Accept Remnants of War (level 10)
    .target Hadric Harlson
step
    .goto Tirisfal Glades,67.59,64.01
    >>Kill |cRXP_ENEMY_Dark Neophyte|r (The Cult of the Damned)
    >>Kill |cRXP_ENEMY_Dark Enforcer|r (The Cult of the Damned)
    >>Open |cRXP_PICK_Naxxramas Crystal Fragment|r. Loot |cRXP_LOOT_Necrotic Crystal Fragment|r (Remnants of War)
    .complete 96897,1
    .complete 96897,2
    .complete 96898,1
    .mob Dark Neophyte
    .mob Dark Enforcer
step
    .goto Tirisfal Glades,65.93,61.13
    >>Talk to |cRXP_FRIENDLY_Hadric Harlson|r
    .turnin 96898 >>Turn in Remnants of War
    .turnin 96897 >>Turn in The Cult of the Damned
    .accept 96899 >>Accept Bandarion Keep (level 10)
    .target Hadric Harlson
step
    .goto Tirisfal Glades,68.20,41.92
    >>Talk to |cRXP_FRIENDLY_Gunther Arcanus|r
    .turnin -366,1 >>Turn in Return the Book if you have it
    .target Gunther Arcanus
    .isOnQuest 366
step
    .goto Tirisfal Glades,68.20,41.92
    >>Talk to |cRXP_FRIENDLY_Gunther Arcanus|r
    .accept 409 >>Accept Proving Allegiance
    .target Gunther Arcanus
    *Only if you have done Return the Book (366, starts in Undercity)
    .isQuestTurnedIn 366
step
    .goto Tirisfal Glades,66.67,44.97
    >>Kill |cRXP_ENEMY_Lillith Nefara|r (Proving Allegiance)
    .complete 409,1
    .mob Lillith Nefara
    .isOnQuest 409
step
    .goto Tirisfal Glades,68.20,41.92
    >>Talk to |cRXP_FRIENDLY_Gunther Arcanus|r
    .turnin 409 >>Turn in Proving Allegiance
    .target Gunther Arcanus
    .isOnQuest 409
step
    .goto Tirisfal Glades,68.20,41.92
    >>Talk to |cRXP_FRIENDLY_Gunther Arcanus|r
    .accept 411 >>Accept The Prodigal Lich Returns
    .target Gunther Arcanus
    .isQuestTurnedIn 409
step
    .goto Tirisfal Glades,82.64,44.61
    >>Kill |cRXP_ENEMY_Riptear|r (elite, bring help). Loot |cRXP_LOOT_Riptear's Heart|r (Rear Guard Patrol)
    .complete 99156,1
    .mob Riptear
step
    .goto Tirisfal Glades,79.52,25.15
    >>Kill |cRXP_ENEMY_Captain Melrache|r (At War With The Scarlet Crusade)
    >>Kill |cRXP_ENEMY_Scarlet Bodyguard|r (At War With The Scarlet Crusade)
    .complete 372,1
    .complete 372,2
    .mob Captain Melrache
    .mob Scarlet Bodyguard
    .isOnQuest 372
step
    .goto Tirisfal Glades,52.81,26.35
    >>Kill |cRXP_ENEMY_Captain Dargol|r. Loot |cRXP_LOOT_Dargol's Skull|r (The Family Crypt)
    >>Kill |cRXP_ENEMY_Wailing Ancestor|r (The Family Crypt)
    >>Kill |cRXP_ENEMY_Rotting Ancestor|r (The Family Crypt)
    .complete 408,1
    .complete 408,2
    .complete 408,3
    .mob Captain Dargol
    .mob Wailing Ancestor
    .mob Rotting Ancestor
step
    .goto Tirisfal Glades,22.03,44.73
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    .turnin 96899 >>Turn in Bandarion Keep
    .accept 96896 >>Accept A Righteous Cause (level 10)
    .turnin 96896 >>Turn in A Righteous Cause
    .accept 98545 >>Accept Leonid's Letter (level 10)
    .target Leonid Barthalomew the Revered
step
    .goto Tirisfal Glades,21.96,47.25
    >>Talk to |cRXP_FRIENDLY_Hilda the Breaker|r
    .accept 99152 >>Accept As Above, So Below (level 10)
    .target Hilda the Breaker
step
    .goto Tirisfal Glades,20.17,46.49
    >>Talk to |cRXP_FRIENDLY_Ephram Barbaro|r
    .accept 99153 >>Accept The One That Got Away (level 10)
    .target Ephram Barbaro
step
    .goto Tirisfal Glades,8.69,60.07
    >>Kill |cRXP_ENEMY_Whispering Horror|r (elite, bring help) until you get |cRXP_LOOT_Whispering Horror Residue|r, then use it to start the quest
    .mob Whispering Horror
    .collect 268812,1,95328
    .use 268812
    .accept 95328 >>Accept Whispering Horror Residue
step
    .goto Tirisfal Glades,9.38,61.99
    >>You already carry |cRXP_LOOT_Whispering Horror Residue|r (Whispering Horror Residue)
    *The arrow points to your next stop
    .complete 95328,1
step
    .goto Tirisfal Glades,9.38,61.99
    >>Kill |cRXP_ENEMY_Shadowvale Mystic|r or |cRXP_ENEMY_Shadowvale Lurcher|r. Loot |cRXP_LOOT_Faintly Glowing Bone|r (As Above, So Below)
    .complete 99152,1
    .mob Shadowvale Mystic
    .mob Shadowvale Lurcher
step
    .goto Tirisfal Glades,9.74,69.43
    >>Open |cRXP_PICK_Glowing Crystal Fragment|r. Loot |cRXP_LOOT_Glowing Crystal Fragment|r (The One That Got Away)
    .complete 99153,1
step
    .goto Tirisfal Glades,20.17,46.49
    >>Talk to |cRXP_FRIENDLY_Ephram Barbaro|r
    .turnin 99153 >>Turn in The One That Got Away
    .target Ephram Barbaro
step
    .goto Tirisfal Glades,21.96,47.25
    >>Talk to |cRXP_FRIENDLY_Hilda the Breaker|r
    .turnin 99152 >>Turn in As Above, So Below
    .target Hilda the Breaker
step
    .goto Tirisfal Glades,59.45,52.40
    >>Talk to |cRXP_FRIENDLY_Apothecary Johaan|r
    .accept 445 >>Accept Delivery to Silverpine Forest
    .target Apothecary Johaan
    *Delivery to Silverpine Forest: keep it, you turn it in when you go to Apothecary Renferrel in Silverpine Forest
step
    .goto Tirisfal Glades,60.59,51.76
    >>Talk to |cRXP_FRIENDLY_Executor Zygand|r
    .turnin 372 >>Turn in At War With The Scarlet Crusade
    .target Executor Zygand
    .isOnQuest 372
step
    .goto Tirisfal Glades,61.26,50.84
    >>Talk to |cRXP_FRIENDLY_Magistrate Sevren|r
    .turnin 408 >>Turn in The Family Crypt
    .target Magistrate Sevren
step
    .goto Tirisfal Glades,65.49,60.25
    >>Talk to |cRXP_FRIENDLY_Deathguard Linnea|r
    .turnin 99156 >>Turn in Rear Guard Patrol
    .target Deathguard Linnea
step
    .goto Undercity,84.07,17.45
    >>Talk to |cRXP_FRIENDLY_Bethor Iceshard|r
    .turnin -491,1 >>Turn in Wand to Bethor if you have it
    .turnin -444,1 >>Turn in Rot Hide Origins if you have it
    .target Bethor Iceshard
    .isOnQuest 491,444
step
    .goto Undercity,84.07,17.45
    >>Talk to |cRXP_FRIENDLY_Bethor Iceshard|r
    .turnin 411 >>Turn in The Prodigal Lich Returns
    .target Bethor Iceshard
    .isOnQuest 411
step
    .goto Undercity,70.03,47.31
    >>Talk to |cRXP_FRIENDLY_Glix Xizzix|r
    .turnin 98545 >>Turn in Leonid's Letter
    .target Glix Xizzix
step
    .goto Undercity,49.37,15.88
    >>Talk to |cRXP_FRIENDLY_Father Lankester|r
    .turnin 95328 >>Turn in Whispering Horror Residue
    .target Father Lankester
]])

-- Source: guides/horde/zones/06_10_Zephras_Isle.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 06-10
<< Horde
#name 06-10 Zephras Isle (H)
#displayname 6-10 Zephras Isle
#next 09-10 The Barrens (H)

step
    .goto 2521,43.38,45.81
    >>|cRXP_WARN_The quests in this guide are for level 6 and up. If you're lower, do another zone of your level first|r
    .xp 6
step
    .goto 2521,43.38,45.81
    >>Click |cRXP_PICK_Bounty Available: Vulgara the Insatiable!|r
    .accept 93318 >>Accept WANTED: Vulgara the Insatiable
    *Only if you have done Welcome to Shen'dar Village (92514, in the 1-5 guide)
    .isQuestTurnedIn 92514
step
    .goto 2521,42.66,52.80
    >>Kill |cRXP_ENEMY_Vulgara the Insatiable|r (elite, bring help). Loot |cRXP_LOOT_Vulgara's Head|r (WANTED: Vulgara the Insatiable)
    .complete 93318,1
    .mob Vulgara the Insatiable
    .isOnQuest 93318
step
    .goto 2521,45.24,45.18
    >>Talk to |cRXP_FRIENDLY_Danarii Bellowveil|r
    .turnin 93318 >>Turn in WANTED: Vulgara the Insatiable
    .target Danarii Bellowveil
    .isOnQuest 93318
step
    .goto 2521,45.67,45.50
    >>Talk to |cRXP_FRIENDLY_Constable Aonda|r
    .accept 92579 >>Accept To Valanaar
    .target Constable Aonda
    *Only if you have done Havoc in the Highlands (92550, in the 1-5 guide); A Last Request (93927, in the 1-5 guide)
    .isQuestTurnedIn 92550
    .isQuestTurnedIn 93927
step
    .goto 2521,45.67,45.50
    >>Talk to |cRXP_FRIENDLY_Constable Aonda|r
    .accept 93948 >>Accept Deliver the Signet
    .target Constable Aonda
    *Only if you have done Havoc in the Highlands (92550, in the 1-5 guide); A Last Request (93927, in the 1-5 guide)
    .isQuestTurnedIn 92550
    .isQuestTurnedIn 93927
step
    .goto 2521,60.64,72.66
    >>Talk to |cRXP_FRIENDLY_Nyalah Brightfire|r
    .accept 93317 >>Accept Crab Season
    .target Nyalah Brightfire
step
    .goto 2521,62.10,73.34
    >>Talk to |cRXP_FRIENDLY_Alvarion Windfield|r
    .accept 92679 >>Accept Blood Tithe
    .target Alvarion Windfield
step
    .goto 2521,62.10,73.34
    >>Talk to |cRXP_FRIENDLY_Alvarion Windfield|r again (Blood Tithe)
    .complete 92679,2
    .target Alvarion Windfield
step
    .goto 2521,63.99,75.08
    >>Talk to |cRXP_FRIENDLY_Lotheluum Starbreeze|r
    .accept 94484 >>Accept Unnerving Silence (level 8)
    .target Lotheluum Starbreeze
step
    .goto 2521,65.96,74.31
    >>Talk to |cRXP_FRIENDLY_Ealaane Nimbuswalker|r
    .accept 94896 >>Accept Aid For The Refugees (level 8)
    .accept 94897 >>Accept The Fate of a Loved One (level 8)
    .target Ealaane Nimbuswalker
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .turnin 93948 >>Turn in Deliver the Signet
    .target Talaanis Shadowsong
    .isOnQuest 93948
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 92579 >>Turn in To Valanaar
    .target Valennia Stormfist
    .isOnQuest 92579
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .accept 92700 >>Accept The Grand Skyseer
    .target Valennia Stormfist
    .isQuestTurnedIn 92579
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .accept 93949 >>Accept Bugged
    .target Valennia Stormfist
    .isQuestTurnedIn 93948
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .turnin 92700 >>Turn in The Grand Skyseer
    .target Ayessa Dawnsinger
    .isOnQuest 92700
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .accept 93735 >>Accept The Broken Construct
    .target Ayessa Dawnsinger
    .isQuestTurnedIn 92700
step
    .goto 2521,58.13,78.30
    >>Talk to |cRXP_FRIENDLY_Endaria Mistgaze|r
    .accept 93736 >>Accept Unwelcome Spirits
    .target Endaria Mistgaze
    .isQuestTurnedIn 92700
step
    .goto 2521,59.06,72.98
    >>Talk to |cRXP_FRIENDLY_Riaani Nightwind|r
    .turnin 93735 >>Turn in The Broken Construct
    .target Riaani Nightwind
    .isOnQuest 93735
step
    .goto 2521,59.06,72.98
    >>Talk to |cRXP_FRIENDLY_Riaani Nightwind|r
    .accept 93737 >>Accept The Broken Construct
    .target Riaani Nightwind
    .isQuestTurnedIn 93735
step
    .goto 2521,59.06,72.98
    >>Talk to |cRXP_FRIENDLY_Riaani Nightwind|r again (The Broken Construct)
    +The Broken Construct: part 1 done
    .target Riaani Nightwind
    .isOnQuest 93737
step
    .goto 2521,46.70,81.95
    >>Talk to |cRXP_FRIENDLY_Aamelia Windfield|r or do what the quest asks there (Blood Tithe)
    .complete 92679,1
    .target Aamelia Windfield
step
    .goto 2521,46.70,81.95
    >>Talk to |cRXP_FRIENDLY_Aamelia Windfield|r
    .turnin 92679 >>Turn in Blood Tithe
    .accept 92682 >>Accept Make Yourself Useful
    .accept 92683 >>Accept Flutterfly Dust
    .accept 92684 >>Accept Ornery Ornery Galestriders
    .target Aamelia Windfield
step
    .goto 2521,46.60,80.70
    >>Open |cRXP_PICK_Ripe Stormapple|r. Loot |cRXP_LOOT_Ripe Stormapple|r (Make Yourself Useful)
    +Make Yourself Useful: part 1 done
step
    .goto 2521,48.87,78.25
    >>Talk to |cRXP_FRIENDLY_Malfunctioning Cyclone Construct|r
    .accept 92698 >>Accept What Is My Purpose?
    .target Malfunctioning Cyclone Construct
step
    .goto 2521,50.40,77.60
    >>Open |cRXP_PICK_Flutterfly Dust|r. Loot |cRXP_LOOT_Flutterfly Dust|r (Flutterfly Dust)
    >>Kill |cRXP_ENEMY_Ornery Galestrider|r. Loot |cRXP_LOOT_Lowlands Galestrider Tenderloin|r (Ornery Ornery Galestriders)
    .complete 92683,1
    .complete 92684,1
    .mob Ornery Galestrider
step
    .goto 2521,47.68,80.95
    >>Kill |cRXP_ENEMY_Hungry Bandit|r (Make Yourself Useful)
    .complete 92682,1
    .complete 92682,2
    .mob Hungry Bandit
step
    .goto 2521,46.70,81.95
    >>Talk to |cRXP_FRIENDLY_Aamelia Windfield|r
    .turnin 92698 >>Turn in What Is My Purpose?
    .turnin 92682 >>Turn in Make Yourself Useful
    .turnin 92684 >>Turn in Ornery Ornery Galestriders
    .turnin 92683 >>Turn in Flutterfly Dust
    .accept 92685 >>Accept The Hills Have Eyes
    .target Aamelia Windfield
step
    .goto 2521,47.89,74.95
    >>Kill |cRXP_ENEMY_Bandit Highwayman|r. Loot |cRXP_LOOT_Blood-Stained Bandit Mask|r (The Hills Have Eyes)
    .complete 92685,1
    .mob Bandit Highwayman
step
    .goto 2521,46.70,81.95
    >>Talk to |cRXP_FRIENDLY_Aamelia Windfield|r
    .turnin 92685 >>Turn in The Hills Have Eyes
    .accept 92693 >>Accept Standing Our Ground
    .target Aamelia Windfield
step
    .goto 2521,46.70,81.95
    >>Talk to |cRXP_FRIENDLY_Aamelia Windfield|r again (Standing Our Ground)
    .complete 92693,1
    .target Aamelia Windfield
step
    .goto 2521,47.82,77.81
    >>Kill |cRXP_ENEMY_Ferauu the Bludgeon|r (Standing Our Ground)
    .complete 92693,2
    .mob Ferauu the Bludgeon
step
    .goto 2521,46.70,81.95
    >>Talk to |cRXP_FRIENDLY_Aamelia Windfield|r
    .turnin 92693 >>Turn in Standing Our Ground
    .accept 92703 >>Accept Deliver the News
    .target Aamelia Windfield
step
    .goto 2521,43.90,75.40
    >>Open |cRXP_PICK_Construct Parts|r. Loot |cRXP_LOOT_Air Construct Core|r (The Broken Construct)
    +The Broken Construct: part 4 done
    .isOnQuest 93737
step
    .goto 2521,51.90,67.10
    >>Open |cRXP_PICK_Construct Parts|r. Loot |cRXP_LOOT_Crystallized Lightning|r (The Broken Construct)
    +The Broken Construct: part 2 done
    .isOnQuest 93737
step
    .goto 2521,51.99,58.21
    >>Kill |cRXP_ENEMY_Windsong Crawler|r. Loot |cRXP_LOOT_Windsong Crawler Meat|r (Crab Season)
    .complete 93317,1
    .mob Windsong Crawler
step
    .goto 2521,51.60,46.60
    >>Open |cRXP_PICK_Construct Parts|r. Loot |cRXP_LOOT_Enchanted Gyrozephyr|r (The Broken Construct)
    .complete 93737,1
    .complete 93737,2
    .complete 93737,3
    .complete 93737,4
    .isOnQuest 93737
step
    .goto 2521,61.76,39.13
    >>Talk to |cRXP_FRIENDLY_Elegael Thornpaw|r
    .turnin -94493,1 >>Turn in A Sacrifice in Vain if you have it
    .turnin 94484 >>Turn in Unnerving Silence
    .accept 94486 >>Accept Feathers for Binding (level 8)
    .accept 94487 >>Accept Unwanted and Unworthy (level 8)
    .target Elegael Thornpaw
step
    .goto 2521,63.00,37.30
    >>Kill |cRXP_ENEMY_Al'Aketh Stormchaser|r or |cRXP_ENEMY_Al'Aketh Footsoldier|r. Loot |cRXP_LOOT_Bloody Heirloom|r (Unwanted and Unworthy)
    .complete 94487,1
    .mob Al'Aketh Stormchaser
    .mob Al'Aketh Footsoldier
step
    .goto 2521,58.36,32.70
    >>Open |cRXP_PICK_Abandoned Belongings|r. Loot |cRXP_LOOT_Abandoned Belongings|r (Aid For The Refugees)
    .complete 94896,1
step
    .goto 2521,57.95,32.19
    >>Kill |cRXP_ENEMY_Wind Hollow|r. Loot |cRXP_LOOT_Wind Hollow Essence|r (Unwelcome Spirits)
    .complete 93736,1
    .mob Wind Hollow
    .isOnQuest 93736
step
    .goto 2521,57.05,29.35
    >>Kill |cRXP_ENEMY_Resaan Nimbuswalker|r. Loot |cRXP_LOOT_Resaan's Heirloom|r (The Fate of a Loved One)
    .complete 94897,1
    .mob Resaan Nimbuswalker
step
    .goto 2521,57.08,39.59
    >>Kill |cRXP_ENEMY_Shadowgale Shriekling|r. Loot |cRXP_LOOT_Pristine Shriekling Feather|r (Feathers for Binding)
    .complete 94486,1
    .mob Shadowgale Shriekling
step
    .goto 2521,61.76,39.13
    >>Talk to |cRXP_FRIENDLY_Elegael Thornpaw|r
    .turnin 94487 >>Turn in Unwanted and Unworthy
    .turnin 94486 >>Turn in Feathers for Binding
    .target Elegael Thornpaw
step
    .goto 2521,59.06,72.98
    >>Talk to |cRXP_FRIENDLY_Riaani Nightwind|r
    .turnin 93737 >>Turn in The Broken Construct
    .target Riaani Nightwind
    .isOnQuest 93737
step
    .goto 2521,59.06,72.98
    >>Talk to |cRXP_FRIENDLY_Riaani Nightwind|r
    .accept 93738 >>Accept The Broken Construct
    .target Riaani Nightwind
    .isQuestTurnedIn 93737
step
    .goto 2521,58.13,78.30
    >>Talk to |cRXP_FRIENDLY_Endaria Mistgaze|r
    .turnin 93736 >>Turn in Unwelcome Spirits
    .target Endaria Mistgaze
    .isOnQuest 93736
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .turnin 93738 >>Turn in The Broken Construct
    .target Ayessa Dawnsinger
    .isOnQuest 93738
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .accept 93746 >>Accept A Firm Response
    .target Ayessa Dawnsinger
    .isQuestTurnedIn 93738
step
    .goto 2521,60.64,72.66
    >>Talk to |cRXP_FRIENDLY_Nyalah Brightfire|r
    .turnin 93317 >>Turn in Crab Season
    .target Nyalah Brightfire
step
    .goto 2521,59.94,56.93
    >>Kill |cRXP_ENEMY_Belathaan Brightwish|r (A Firm Response)
    .complete 93746,1
    .mob Belathaan Brightwish
    .isOnQuest 93746
step
    .goto 2521,62.10,73.34
    >>Talk to |cRXP_FRIENDLY_Alvarion Windfield|r
    .turnin 92703 >>Turn in Deliver the News
    .target Alvarion Windfield
step
    .goto 2521,61.98,75.82
    >>Go to |cRXP_PICK_Skyhopper|r and do what the quest asks (Bugged)
    .complete 93949,1
    .target Skyhopper
    .isOnQuest 93949
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .turnin 93746 >>Turn in A Firm Response
    .target Ayessa Dawnsinger
    .isOnQuest 93746
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .accept 92871 >>Accept In Service of Zephras
    .target Ayessa Dawnsinger
    .isQuestTurnedIn 93746
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .accept 93740 >>Accept Blood for Blood
    .target Ayessa Dawnsinger
    .isQuestTurnedIn 93746
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 93949 >>Turn in Bugged
    .target Valennia Stormfist
    .isOnQuest 93949
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 92871 >>Turn in In Service of Zephras
    .target Valennia Stormfist
    .isOnQuest 92871
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .accept 93320 >>Accept Tower Defense
    .target Valennia Stormfist
    .isQuestTurnedIn 92871
step
    .goto 2521,69.65,67.07
    >>Talk to |cRXP_FRIENDLY_Yorana Windyreed|r
    .turnin 93320 >>Turn in Tower Defense
    .target Yorana Windyreed
    .isOnQuest 93320
step
    .goto 2521,69.65,67.07
    >>Talk to |cRXP_FRIENDLY_Yorana Windyreed|r
    .accept 92642 >>Accept Disrupting Logistics
    .target Yorana Windyreed
    .isQuestTurnedIn 93320
step
    .goto 2521,69.65,67.07
    >>Talk to |cRXP_FRIENDLY_Yorana Windyreed|r
    .accept 92645 >>Accept Breaking the Breaker
    .target Yorana Windyreed
    .isQuestTurnedIn 93320
step
    .goto 2521,65.49,67.52
    >>Kill |cRXP_ENEMY_Al'Aketh Pillager|r, |cRXP_ENEMY_Al'Aketh Preacher|r or |cRXP_ENEMY_Al'Aketh Brawler|r. Loot |cRXP_LOOT_Al'Aketh Windstone Charm|r (Blood for Blood)
    .complete 93740,1
    .mob Al'Aketh Pillager
    .mob Al'Aketh Preacher
    .mob Al'Aketh Brawler
    .isOnQuest 93740
step
    .goto 2521,65.49,67.52
    >>Kill |cRXP_ENEMY_Al'Aketh Brawler|r (Disrupting Logistics)
    >>Kill |cRXP_ENEMY_Al'Aketh Healer|r (Disrupting Logistics)
    .complete 92642,2
    .complete 92642,1
    .mob Al'Aketh Brawler
    .mob Al'Aketh Healer
    .isOnQuest 92642
step
    .goto 2521,65.75,66.93
    >>Kill |cRXP_ENEMY_Al'Aketh Brawler|r, |cRXP_ENEMY_Al'Aketh Healer|r or |cRXP_ENEMY_Commander Belguilos|r (Breaking the Breaker)
    .complete 92645,1
    .mob Al'Aketh Brawler
    .mob Al'Aketh Healer
    .mob Commander Belguilos
    .isOnQuest 92645
step
    .goto 2521,69.65,67.07
    >>Talk to |cRXP_FRIENDLY_Yorana Windyreed|r
    .turnin 92645 >>Turn in Breaking the Breaker
    .target Yorana Windyreed
    .isOnQuest 92645
step
    .goto 2521,69.65,67.07
    >>Talk to |cRXP_FRIENDLY_Yorana Windyreed|r
    .turnin 92642 >>Turn in Disrupting Logistics
    .target Yorana Windyreed
    .isOnQuest 92642
step
    .goto 2521,69.65,67.07
    >>Talk to |cRXP_FRIENDLY_Yorana Windyreed|r
    .accept 92880 >>Accept Return to Valanaar
    .target Yorana Windyreed
    .isQuestTurnedIn 92642
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 92880 >>Turn in Return to Valanaar
    .target Valennia Stormfist
    .isOnQuest 92880
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .accept 92881 >>Accept The High Elder's Request
    .target Valennia Stormfist
    .isQuestTurnedIn 92880
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .turnin 92881 >>Turn in The High Elder's Request
    .target Talaanis Shadowsong
    .isOnQuest 92881
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .accept 92643 >>Accept The Turncoat
    .target Talaanis Shadowsong
    .isQuestTurnedIn 92881
step
    .goto 2521,56.81,61.11
    >>Talk to |cRXP_FRIENDLY_Fendaal Windstone|r
    .accept 98512 >>Accept Al'Aketh Assassins
    .target Fendaal Windstone
step
    .goto 2521,56.16,60.59
    >>Do what the quest log asks here (The Turncoat)
    .complete 92643,1
    .isOnQuest 92643
step
    .goto 2521,55.54,60.22
    >>Kill |cRXP_ENEMY_Al'Aketh Assassin|r (Al'Aketh Assassins)
    .complete 98512,1
    .mob Al'Aketh Assassin
step
    .goto 2521,56.29,59.20
    >>Talk to |cRXP_FRIENDLY_Dead Cultist|r or do what the quest asks there (The Turncoat)
    .complete 92643,2
    .target Dead Cultist
    .isOnQuest 92643
step
    .goto 2521,56.29,59.20
    >>Talk to |cRXP_FRIENDLY_Dead Cultist|r
    .turnin 92643 >>Turn in The Turncoat
    .target Dead Cultist
    .isOnQuest 92643
step
    .goto 2521,56.29,59.20
    >>Talk to |cRXP_FRIENDLY_Dead Cultist|r
    .accept 92644 >>Accept Unfortunate News
    .target Dead Cultist
    .isQuestTurnedIn 92643
step
    .goto 2521,56.81,61.11
    >>Talk to |cRXP_FRIENDLY_Fendaal Windstone|r
    .turnin 98512 >>Turn in Al'Aketh Assassins
    .target Fendaal Windstone
step
    .goto 2521,65.96,74.31
    >>Talk to |cRXP_FRIENDLY_Ealaane Nimbuswalker|r
    .turnin 94896 >>Turn in Aid For The Refugees
    .turnin 94897 >>Turn in The Fate of a Loved One
    .target Ealaane Nimbuswalker
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .turnin 92644 >>Turn in Unfortunate News
    .target Talaanis Shadowsong
    .isOnQuest 92644
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .accept 94568 >>Accept The Cult's True Plans
    .target Talaanis Shadowsong
    .isQuestTurnedIn 92644
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r again (The Cult's True Plans)
    .complete 94568,1
    .target Talaanis Shadowsong
    .isOnQuest 94568
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .turnin 94568 >>Turn in The Cult's True Plans
    .target Talaanis Shadowsong
    .isOnQuest 94568
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .accept 92640 >>Accept Desperate Times
    .target Talaanis Shadowsong
    .isQuestTurnedIn 94568
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .turnin 93740 >>Turn in Blood for Blood
    .target Ayessa Dawnsinger
    .isOnQuest 93740
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r or do what the quest asks there (Desperate Times)
    .complete 92640,2
    .target Ayessa Dawnsinger
    .isOnQuest 92640
step
    .goto 2521,66.63,79.94
    >>Talk to |cRXP_FRIENDLY_Elaadrin Evengale|r or do what the quest asks there (Desperate Times)
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r or do what the quest asks there (Desperate Times)
    .complete 92640,3
    .complete 92640,1
    .target Elaadrin Evengale
    .target Valennia Stormfist
    .isOnQuest 92640
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 92640 >>Turn in Desperate Times
    .target Valennia Stormfist
    .isOnQuest 92640
step
    .goto 2521,66.14,76.67
    >>|cRXP_WARN_The next quests are for level 9 and up. If you're lower, do another zone of your level first|r
    .xp 9
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .accept 93065 >>Accept Prepare for Battle
    .target Valennia Stormfist
    .isQuestTurnedIn 92640
step
    .goto 2521,61.15,70.93
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r again (Prepare for Battle)
    .complete 93065,1
    .target Valennia Stormfist
    .isOnQuest 93065
step
    .goto 2521,61.15,70.93
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 93065 >>Turn in Prepare for Battle
    .target Valennia Stormfist
    .isOnQuest 93065
step
    .goto 2521,61.15,70.93
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .accept 92947 >>Accept Making Our Move
    .target Valennia Stormfist
    .isQuestTurnedIn 93065
step
    .goto 2521,61.70,50.05
    >>Kill |cRXP_ENEMY_Al'Aketh Spiritcaller|r (Making Our Move)
    >>Kill |cRXP_ENEMY_Al'Aketh Guardian|r (Making Our Move)
    >>Kill |cRXP_ENEMY_Al'Aketh Blademaster|r (Making Our Move)
    >>Talk to |cRXP_FRIENDLY_Hyusaa Quickbreeze|r or do what the quest asks there (Making Our Move)
    .complete 92947,2
    .complete 92947,1
    .complete 92947,3
    .complete 92947,4
    .mob Al'Aketh Spiritcaller
    .mob Al'Aketh Guardian
    .mob Al'Aketh Blademaster
    .target Hyusaa Quickbreeze
    .isOnQuest 92947
step
    .goto 2521,63.79,50.54
    >>Talk to |cRXP_FRIENDLY_Hyusaa Quickbreeze|r
    .turnin 92947 >>Turn in Making Our Move
    .target Hyusaa Quickbreeze
    .isOnQuest 92947
step
    .goto 2521,63.79,50.54
    >>Talk to |cRXP_FRIENDLY_Hyusaa Quickbreeze|r
    .accept 93958 >>Accept The Inner Sanctum
    .target Hyusaa Quickbreeze
    .isQuestTurnedIn 92947
step
    .goto 2521,65.19,50.35
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 93958 >>Turn in The Inner Sanctum
    .target Valennia Stormfist
    .isOnQuest 93958
step
    .goto 2521,65.19,50.35
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .accept 92646 >>Accept Confront Lorthuna
    .target Valennia Stormfist
    .isQuestTurnedIn 93958
step
    .goto 2521,61.76,39.13
    >>Talk to |cRXP_FRIENDLY_Elegael Thornpaw|r
    .accept 94485 >>Accept Tears of the Lady
    .target Elegael Thornpaw
step
    .goto 2521,60.72,38.73
    >>Open |cRXP_PICK_Lady's Tear Moss|r. Loot |cRXP_LOOT_Lady's Tear Moss|r (Tears of the Lady)
    .complete 94485,1
step
    .goto 2521,61.76,39.13
    >>Talk to |cRXP_FRIENDLY_Elegael Thornpaw|r
    .turnin 94485 >>Turn in Tears of the Lady
    .accept 94488 >>Accept The Ties That Bind
    .accept 94489 >>Accept The Wounds of Betrayal
    .target Elegael Thornpaw
step
    .goto 2521,65.53,36.32
    >>Kill |cRXP_ENEMY_Commander Haalien|r until you get |cRXP_LOOT_Ripped Missive|r, then use it to start the quest
    .mob Commander Haalien
    .collect 265476,1,94490
    .use 265476
    .accept 94490 >>Accept Ripped Missive
step
    .goto 2521,65.53,36.32
    >>Kill |cRXP_ENEMY_Commander Haalien|r. Loot |cRXP_LOOT_Commander Haalien's Severed Head|r (The Ties That Bind)
    >>Kill |cRXP_ENEMY_Naaleos Leafwhisper|r, |cRXP_ENEMY_Telenos Leafwhisper|r or |cRXP_ENEMY_Nayeela Snarlfang|r (The Wounds of Betrayal)
    >>Go to |cRXP_PICK_Jorel Windsinger|r and do what the quest asks (The Wounds of Betrayal)
    .complete 94488,1
    .complete 94489,1
    .complete 94489,2
    .mob Commander Haalien
    .mob Naaleos Leafwhisper
    .mob Telenos Leafwhisper
    .mob Nayeela Snarlfang
    .target Jorel Windsinger
step
    .goto 2521,63.81,36.01
    >>Talk to |cRXP_FRIENDLY_Vayn Moongaze|r
    .accept 93165 >>Accept Mercy Falls on Deaf Ears
    .target Vayn Moongaze
step
    .goto 2521,53.96,38.90
    >>Talk to |cRXP_FRIENDLY_Strange Hermit|r
    .accept 93159 >>Accept The Strange Hermit
    .target Strange Hermit
step
    .goto 2521,53.96,38.90
    >>Talk to |cRXP_FRIENDLY_Strange Hermit|r again (The Strange Hermit)
    .complete 93159,1
    .target Strange Hermit
step
    .goto 2521,53.96,38.90
    >>Talk to |cRXP_FRIENDLY_Strange Hermit|r
    .turnin 93159 >>Turn in The Strange Hermit
    .accept 93160 >>Accept The Forest's Bounty
    .accept 93172 >>Accept Free the Hollows
    .target Strange Hermit
step
    .goto 2521,58.85,38.67
    >>Open |cRXP_PICK_Zephyrseed Cone|r. Loot |cRXP_LOOT_Zephyrseed|r (The Forest's Bounty)
    .complete 93160,1
step
    .goto 2521,57.95,32.19
    >>Kill |cRXP_ENEMY_Wind Hollow|r (Free the Hollows)
    .complete 93172,1
    .mob Wind Hollow
step
    .goto 2521,53.96,38.90
    >>Talk to |cRXP_FRIENDLY_Strange Hermit|r
    .turnin 93160 >>Turn in The Forest's Bounty
    .turnin 93172 >>Turn in Free the Hollows
    .target Strange Hermit
step
    .goto 2521,61.85,49.58
    >>Kill |cRXP_ENEMY_Al'Aketh Guardian|r, |cRXP_ENEMY_Al'Aketh Spiritcaller|r or |cRXP_ENEMY_Al'Aketh Blademaster|r. Loot |cRXP_LOOT_Al'Aketh Cultist's Ear|r (Mercy Falls on Deaf Ears)
    .complete 93165,1
    .mob Al'Aketh Guardian
    .mob Al'Aketh Spiritcaller
    .mob Al'Aketh Blademaster
step
    .goto 2521,61.76,39.13
    >>Talk to |cRXP_FRIENDLY_Elegael Thornpaw|r
    .turnin 94489 >>Turn in The Wounds of Betrayal
    .turnin 94488 >>Turn in The Ties That Bind
    .turnin 94490 >>Turn in Ripped Missive
    .accept 94491 >>Accept The Fate of the Den
    .target Elegael Thornpaw
step
    .goto 2521,63.81,36.01
    >>Talk to |cRXP_FRIENDLY_Vayn Moongaze|r
    .turnin 93165 >>Turn in Mercy Falls on Deaf Ears
    .target Vayn Moongaze
step
    .goto 2521,74.87,53.02
    >>Confront Lorthuna (Confront Lorthuna)
    .complete 92646,1
    .isOnQuest 92646
step
    .goto 2521,63.99,75.08
    >>Talk to |cRXP_FRIENDLY_Lotheluum Starbreeze|r
    .turnin 94491 >>Turn in The Fate of the Den
    .target Lotheluum Starbreeze
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .accept 92708 >>Accept A Grand Adventure
    .target Ayessa Dawnsinger
    .isQuestTurnedIn 92700
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r again (A Grand Adventure)
    .complete 92708,1
    .target Ayessa Dawnsinger
    .isOnQuest 92708
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .turnin 92708 >>Turn in A Grand Adventure
    .target Ayessa Dawnsinger
    .isOnQuest 92708
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .turnin 92646 >>Turn in Confront Lorthuna
    .target Ayessa Dawnsinger
    .isOnQuest 92646
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .accept 93836 >>Accept The Fate of Zephras
    .target Ayessa Dawnsinger
    .isQuestTurnedIn 92646
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r or do what the quest asks there (The Fate of Zephras)
    .complete 93836,1
    .target Talaanis Shadowsong
    .isOnQuest 93836
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .turnin 93836 >>Turn in The Fate of Zephras
    .target Talaanis Shadowsong
    .isOnQuest 93836
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .accept 93090 >>Accept What Comes Next
    .target Talaanis Shadowsong
    .isQuestTurnedIn 93836
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .turnin 93090 >>Turn in What Comes Next
    .target Ayessa Dawnsinger
    .isOnQuest 93090
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r
    .accept 95349 >>Accept The Earthen Ring
    .target Ayessa Dawnsinger
    *The Earthen Ring: keep it, you turn it in when you go to Alaana Stormwalker in Mulgore
    .isQuestTurnedIn 93090
]])

-- Source: guides/horde/zones/07_10_Thunder_Bluff.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 06-10
<< Horde
#name 07-10 Thunder Bluff (H)
#displayname 7-10 Thunder Bluff
#next 12-20 Thunder Bluff (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Thunder Bluff,38.00,55.90
    >>Talk to |cRXP_FRIENDLY_Eylah Sunhorn|r
    .accept 97485 >>Accept Traditions of the Bluff
    .target Eylah Sunhorn
step
    .goto Thunder Bluff,53.02,87.84
    >>Get |cRXP_LOOT_Prepared Incense|r. Check the quest log for where (Traditions of the Bluff)
    *The arrow points to your next stop
    +Traditions of the Bluff: part 1 done
step
    .goto Thunder Bluff,53.02,87.84
    >>Go to |cRXP_PICK_Incense Burner|r and do what the quest asks (Traditions of the Bluff)
    .complete 97485,1
    .complete 97485,2
step
    .goto Thunder Bluff,38.00,55.90
    >>Talk to |cRXP_FRIENDLY_Eylah Sunhorn|r
    .turnin 97485 >>Turn in Traditions of the Bluff
    .target Eylah Sunhorn
step
    .goto Thunder Bluff,45.77,55.84
    >>|cRXP_WARN_The next quests are for level 10 and up. If you're lower, do another zone of your level first|r
    .xp 10
step << Tauren
    .goto Thunder Bluff,45.77,55.84
    >>Talk to |cRXP_FRIENDLY_Ahanu|r
    .turnin -6362,1 >>Turn in Ride to Thunder Bluff if you have it << Tauren
    .target Ahanu
    .isOnQuest 6362
step << Tauren
    .goto Thunder Bluff,45.77,55.84
    >>Talk to |cRXP_FRIENDLY_Ahanu|r
    .accept 6363 >>Accept Tal the Wind Rider Master << Tauren
    .target Ahanu
    *Only if you have done Ride to Thunder Bluff (6362, starts in The Barrens)
    .isQuestTurnedIn 6362
step << Tauren
    .goto Thunder Bluff,47.00,49.83
    >>Talk to |cRXP_FRIENDLY_Tal|r
    .turnin 6363 >>Turn in Tal the Wind Rider Master << Tauren
    .target Tal
    .isOnQuest 6363
step << Tauren
    .goto Thunder Bluff,47.00,49.83
    >>Talk to |cRXP_FRIENDLY_Tal|r
    .accept 6364 >>Accept Return to Jahan << Tauren
    .target Tal
    *Return to Jahan: keep it, you turn it in when you go to Jahan Hawkwing in The Barrens
    .isQuestTurnedIn 6363
step
    .goto Thunder Bluff,61.54,80.92
    >>Talk to |cRXP_FRIENDLY_Melor Stonehoof|r
    .turnin -861,1 >>Turn in The Hunter's Way if you have it
    .target Melor Stonehoof
    .isOnQuest 861
step
    .goto Thunder Bluff,61.54,80.92
    >>Talk to |cRXP_FRIENDLY_Melor Stonehoof|r
    .accept 860 >>Accept Sergra Darkthorn
    .target Melor Stonehoof
    *Sergra Darkthorn: keep it, you turn it in when you go to Sergra Darkthorn in The Barrens
    *Only if you have done The Hunter's Way (861, starts in Mulgore)
    .isQuestTurnedIn 861
step
    .goto Thunder Bluff,78.62,28.56
    >>Talk to |cRXP_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .accept 886 >>Accept The Barrens Oases
    .target Arch Druid Hamuul Runetotem
    *The Barrens Oases: keep it, you turn it in when you go to Tonga Runetotem in The Barrens
]])

-- Source: guides/horde/zones/09_10_Orgrimmar.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 06-10
<< Horde
#name 09-10 Orgrimmar (H)
#displayname 9-10 Orgrimmar
#next 12-20 Orgrimmar (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -5726,1 >>Turn in Hidden Enemies if you have it
    .target Thrall
    .isOnQuest 5726
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 5727 >>Accept Hidden Enemies
    .target Thrall
    *Hidden Enemies: needed for quests in Ragefire Chasm
    *Only if you have done Hidden Enemies (5726, done in Durotar)
    .isQuestTurnedIn 5726
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r
    .turnin -829,1 >>Turn in Neeru Fireblade if you have it
    .target Neeru Fireblade
    .isOnQuest 829
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r
    .accept 809 >>Accept Ak'Zeloth
    .target Neeru Fireblade
    *Ak'Zeloth: keep it, you turn it in when you go to Ak'Zeloth in The Barrens
    *Only if you have done Neeru Fireblade (829, starts in Durotar)
    .isQuestTurnedIn 829
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r or do what the quest asks there (Hidden Enemies)
    .complete 5727,1
    .use 14544
    .target Neeru Fireblade
    .isOnQuest 5727
step << Orc/Troll
    .goto Orgrimmar,54.10,68.41
    >>Talk to |cRXP_FRIENDLY_Innkeeper Gryshka|r
    .turnin -6384,1 >>Turn in Ride to Orgrimmar if you have it << Orc/Troll
    .target Innkeeper Gryshka
    .isOnQuest 6384
step << Orc/Troll
    .goto Orgrimmar,54.10,68.41
    >>Talk to |cRXP_FRIENDLY_Innkeeper Gryshka|r
    .accept 6385 >>Accept Doras the Wind Rider Master (level 10) << Orc/Troll
    .target Innkeeper Gryshka
    *Only if you have done Ride to Orgrimmar (6384, starts in The Barrens)
    .isQuestTurnedIn 6384
step << Orc/Troll
    .goto Orgrimmar,45.12,63.89
    >>Talk to |cRXP_FRIENDLY_Doras|r
    .turnin 6385 >>Turn in Doras the Wind Rider Master << Orc/Troll
    .target Doras
    .isOnQuest 6385
step << Orc/Troll
    .goto Orgrimmar,45.12,63.89
    >>Talk to |cRXP_FRIENDLY_Doras|r
    .accept 6386 >>Accept Return to the Crossroads (level 10) << Orc/Troll
    .target Doras
    *Return to the Crossroads: keep it, you turn it in when you go to Zargh in The Barrens
    .isQuestTurnedIn 6385
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin 5727 >>Turn in Hidden Enemies
    .target Thrall
    .isOnQuest 5727
step << Skyborne
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -95350,1 >>Turn in Welcome to Azeroth if you have it << Skyborne
    .target Thrall
    .isOnQuest 95350
step << Skyborne
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 98024 >>Accept Journey to the Crossroads << Skyborne
    .target Thrall
    *Journey to the Crossroads: keep it, you turn it in when you go to Thork in The Barrens
    *Only if you have done Welcome to Azeroth (95350, starts in Mulgore)
    .isQuestTurnedIn 95350
step << Skyborne
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 93739 >>Accept Exploring the Horde << Skyborne
    .target Thrall
    *Only if you have done Welcome to Azeroth (95350, starts in Mulgore)
    .isQuestTurnedIn 95350
step << Skyborne
    .goto Orgrimmar,32.30,35.75
    >>Talk to |cRXP_FRIENDLY_Nazgrel|r or do what the quest asks there (Exploring the Horde)
    >>Talk to |cRXP_FRIENDLY_Vol'jin|r or do what the quest asks there (Exploring the Horde)
    .complete 93739,1
    .complete 93739,2
    .target Nazgrel
    .target Vol'jin
    .isOnQuest 93739
step << Skyborne
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step << Skyborne
    .goto Undercity,58.05,91.79
    >>Talk to |cRXP_FRIENDLY_Lady Sylvanas Windrunner|r or do what the quest asks there (Exploring the Horde)
    .complete 93739,4
    .target Lady Sylvanas Windrunner
    .isOnQuest 93739
step << Skyborne
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step << Skyborne
    .goto Thunder Bluff,60.30,51.68
    >>Talk to |cRXP_FRIENDLY_Cairne Bloodhoof|r or do what the quest asks there (Exploring the Horde)
    .complete 93739,3
    .target Cairne Bloodhoof
    .isOnQuest 93739
step << Skyborne
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin 93739 >>Turn in Exploring the Horde << Skyborne
    .target Thrall
    .isOnQuest 93739
]])

-- Source: guides/horde/zones/09_10_Silverpine_Forest.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 06-10
<< Horde
#name 09-10 Silverpine Forest (H)
#displayname 9-10 Silverpine Forest
#next 11-15 Silverpine Forest (H)

step << Undead
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step << Undead
    .goto Silverpine Forest,43.42,41.68
    >>Talk to |cRXP_FRIENDLY_Deathguard Podrig|r
    .turnin -6324,1 >>Turn in Return to Podrig if you have it << Undead
    .accept 6321 >>Accept Supplying the Sepulcher (level 10) << Undead
    .target Deathguard Podrig
step
    .goto Silverpine Forest,43.42,40.86
    >>Talk to |cRXP_FRIENDLY_High Executor Hadrec|r
    .accept 428 >>Accept Lost Deathstalkers (level 10)
    .target High Executor Hadrec
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .accept 421 >>Accept Prove Your Worth
    .target Dalar Dawnweaver
step
    .goto Silverpine Forest,54.53,23.78
    >>Kill |cRXP_ENEMY_Moonrage Whitescalp|r (Prove Your Worth)
    .complete 421,1
    .mob Moonrage Whitescalp
step
    .goto Silverpine Forest,53.46,13.43
    >>Talk to |cRXP_FRIENDLY_Rane Yorick|r
    .turnin 428 >>Turn in Lost Deathstalkers
    .accept 429 >>Accept Wild Hearts (level 10)
    .target Rane Yorick
step
    .goto Silverpine Forest,61.01,9.04
    >>Kill |cRXP_ENEMY_Mottled Worg|r, |cRXP_ENEMY_Worg|r or |cRXP_ENEMY_Gorefang|r. Loot |cRXP_LOOT_Discolored Worg Heart|r (Wild Hearts)
    .complete 429,1
    .mob Mottled Worg
    .mob Worg
    .mob Gorefang
step
    .goto Silverpine Forest,56.18,9.18
    >>Talk to |cRXP_FRIENDLY_Deathstalker Erland|r
    .accept 435 >>Accept Escorting Erland (level 10)
    .target Deathstalker Erland
step
    .goto Silverpine Forest,54.37,13.38
    >>Erland must reach Rane Yorick (Escorting Erland)
    .complete 435,1
step
    .goto Silverpine Forest,53.46,13.43
    >>Talk to |cRXP_FRIENDLY_Rane Yorick|r
    .turnin 435 >>Turn in Escorting Erland
    .accept 449 >>Accept The Deathstalkers' Report (level 10)
    .target Rane Yorick
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .turnin 421 >>Turn in Prove Your Worth
    .accept 422 >>Accept Arugal's Folly
    .target Dalar Dawnweaver
step
    .goto Silverpine Forest,43.42,40.86
    >>Talk to |cRXP_FRIENDLY_High Executor Hadrec|r
    .turnin 449 >>Turn in The Deathstalkers' Report
    .accept 3221 >>Accept Speak with Renferrel (level 10)
    .target High Executor Hadrec
step
    .goto Silverpine Forest,42.80,40.86
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r
    .turnin -445,1 >>Turn in Delivery to Silverpine Forest if you have it
    .turnin 429 >>Turn in Wild Hearts
    .turnin 3221 >>Turn in Speak with Renferrel
    .accept 447 >>Accept A Recipe For Death
    .accept 430 >>Accept Return to Quinn (level 10)
    .target Apothecary Renferrel
    *A Recipe For Death: needed for quests in Ruins of Lordaeron
step
    .goto Silverpine Forest,50.41,18.50
    >>Kill |cRXP_ENEMY_Ferocious Grizzled Bear|r or |cRXP_ENEMY_Giant Grizzled Bear|r. Loot |cRXP_LOOT_Grizzled Bear Heart|r (A Recipe For Death)
    .complete 447,1
    .mob Ferocious Grizzled Bear
    .mob Giant Grizzled Bear
step
    .goto Silverpine Forest,53.43,12.59
    >>Talk to |cRXP_FRIENDLY_Quinn Yorick|r
    .turnin 430 >>Turn in Return to Quinn
    .accept 91920 >>Accept Wild Eyes (level 10)
    .target Quinn Yorick
step
    .goto Silverpine Forest,58.94,18.02
    >>Kill |cRXP_ENEMY_Vile Fin Shredder|r. Loot |cRXP_LOOT_Murloc Eye|r (Wild Eyes)
    .complete 91920,1
    .mob Vile Fin Shredder
step
    .goto Silverpine Forest,52.83,28.58
    >>Open |cRXP_PICK_Dusty Spellbooks|r. Loot |cRXP_LOOT_Remedy of Arugal|r (Arugal's Folly)
    .complete 422,1
step << Undead
    .goto Silverpine Forest,45.62,42.60
    >>Talk to |cRXP_FRIENDLY_Karos Razok|r
    .turnin 6321 >>Turn in Supplying the Sepulcher << Undead
    .accept 6323 >>Accept Ride to the Undercity (level 10) << Undead
    .target Karos Razok
    *Ride to the Undercity: keep it, you turn it in when you go to Gordon Wendham in Undercity
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .turnin 422 >>Turn in Arugal's Folly
    .target Dalar Dawnweaver
step
    .goto Silverpine Forest,42.80,40.86
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r
    .turnin 91920 >>Turn in Wild Eyes
    .accept 91921 >>Accept Return to Quinn (Again) (level 10)
    .target Apothecary Renferrel
step
    .goto Silverpine Forest,35.34,10.38
    >>Kill |cRXP_ENEMY_Mist Creeper|r, |cRXP_ENEMY_Moss Stalker|r or |cRXP_ENEMY_Krethis Shadowspinner|r. Loot |cRXP_LOOT_Skittering Blood|r (A Recipe For Death)
    *A Recipe For Death: keep it, you turn it in when you go to Master Apothecary Faranell in Undercity
    .complete 447,2
    .mob Mist Creeper
    .mob Moss Stalker
    .mob Krethis Shadowspinner
step
    .goto Silverpine Forest,53.43,12.59
    >>Talk to |cRXP_FRIENDLY_Quinn Yorick|r
    .turnin 91921 >>Turn in Return to Quinn (Again)
    .target Quinn Yorick
step
    .goto Silverpine Forest,53.46,13.43
    >>Talk to |cRXP_FRIENDLY_Rane Yorick|r
    .accept 425 >>Accept Ivar the Foul (level 10)
    .target Rane Yorick
step
    .goto Silverpine Forest,51.52,13.90
    >>Kill |cRXP_ENEMY_Ivar the Foul|r. Loot |cRXP_LOOT_Ivar's Head|r (Ivar the Foul)
    .complete 425,1
    .mob Ivar the Foul
step
    .goto Silverpine Forest,53.46,13.43
    >>Talk to |cRXP_FRIENDLY_Rane Yorick|r
    .turnin 425 >>Turn in Ivar the Foul
    .target Rane Yorick
]])

-- Source: guides/horde/zones/09_10_The_Barrens.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 06-10
<< Horde
#name 09-10 The Barrens (H)
#displayname 9-10 The Barrens
#next 11-15 The Barrens (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto The Barrens,52.26,31.93
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Conscript of the Horde: from Takrin Pathseeker in Durotar
    *Sergra Darkthorn: from Melor Stonehoof in Thunder Bluff
    *The Barrens Oases: from Arch Druid Hamuul Runetotem in Thunder Bluff
    +On my way
step << Tauren
    .goto The Barrens,44.88,58.61
    >>Talk to |cRXP_FRIENDLY_Kirge Sternhorn|r
    .accept 854 >>Accept Journey to the Crossroads << Tauren
    .target Kirge Sternhorn
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r
    .turnin -886,1 >>Turn in The Barrens Oases if you have it
    .accept 870 >>Accept The Forgotten Pools (level 10)
    .target Tonga Runetotem
    *The Forgotten Pools: needed for quests in Wailing Caverns
step << Tauren
    .goto The Barrens,51.50,30.87
    >>Talk to |cRXP_FRIENDLY_Thork|r
    .turnin 854 >>Turn in Journey to the Crossroads << Tauren
    .target Thork
step
    .goto The Barrens,52.23,31.01
    >>Talk to |cRXP_FRIENDLY_Sergra Darkthorn|r
    .turnin -860,1 >>Turn in Sergra Darkthorn if you have it
    .accept 844 >>Accept Plainstrider Menace (level 10)
    .target Sergra Darkthorn
step << Orc/Troll
    .goto The Barrens,52.62,29.84
    >>Talk to |cRXP_FRIENDLY_Zargh|r
    .turnin -6386,1 >>Turn in Return to the Crossroads if you have it << Orc/Troll
    .accept 6365 >>Accept Meats to Orgrimmar (level 10) << Orc/Troll
    .target Zargh
step
    .goto The Barrens,52.76,28.20
    >>Kill |cRXP_ENEMY_Greater Plainstrider|r. Loot |cRXP_LOOT_Plainstrider Beak|r (Plainstrider Menace)
    .complete 844,1
    .mob Greater Plainstrider
step
    .goto The Barrens,51.93,30.32
    >>Talk to |cRXP_FRIENDLY_Gazrog|r
    .accept 869 >>Accept Raptor Thieves
    .target Gazrog
step
    .goto The Barrens,52.23,31.01
    >>Talk to |cRXP_FRIENDLY_Sergra Darkthorn|r
    .turnin 844 >>Turn in Plainstrider Menace
    .accept 845 >>Accept The Zhevra (level 10)
    .target Sergra Darkthorn
step
    .goto The Barrens,51.50,30.87
    >>Talk to |cRXP_FRIENDLY_Thork|r
    .accept 871 >>Accept Disrupt the Attacks
    .target Thork
step
    .goto The Barrens,51.44,30.15
    >>Talk to |cRXP_FRIENDLY_Apothecary Helbrim|r
    .accept 1492 >>Accept Wharfmaster Dizzywig
    .target Apothecary Helbrim
step << Tauren
    .goto The Barrens,51.21,29.05
    >>Talk to |cRXP_FRIENDLY_Jahan Hawkwing|r
    .turnin -6364,1 >>Turn in Return to Jahan if you have it << Tauren
    .accept 6361 >>Accept A Bundle of Hides (level 10) << Tauren
    .target Jahan Hawkwing
step
    .goto The Barrens,45.06,22.53
    >>Explore the waters of the Forgotten Pools (The Forgotten Pools)
    .complete 870,1
step
    .goto The Barrens,54.38,25.90
    >>Kill |cRXP_ENEMY_Razormane Water Seeker|r (Disrupt the Attacks)
    >>Kill |cRXP_ENEMY_Razormane Thornweaver|r (Disrupt the Attacks)
    >>Kill |cRXP_ENEMY_Razormane Hunter|r (Disrupt the Attacks)
    .complete 871,1
    .complete 871,2
    .complete 871,3
    .mob Razormane Water Seeker
    .mob Razormane Thornweaver
    .mob Razormane Hunter
step
    .goto The Barrens,62.26,19.38
    >>Talk to |cRXP_FRIENDLY_Kargal Battlescar|r
    .turnin -840,1 >>Turn in Conscript of the Horde if you have it
    .target Kargal Battlescar
    .isOnQuest 840
step
    .goto The Barrens,62.26,19.38
    >>Talk to |cRXP_FRIENDLY_Kargal Battlescar|r
    .accept 842 >>Accept Crossroads Conscription (level 10)
    .target Kargal Battlescar
    *Only if you have done Conscript of the Horde (840, starts in Durotar)
    .isQuestTurnedIn 840
step
    .goto The Barrens,63.35,38.45
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Dizzywig|r
    .turnin 1492 >>Turn in Wharfmaster Dizzywig
    .target Wharfmaster Dizzywig
step
    .goto The Barrens,59.27,44.30
    >>Kill |cRXP_ENEMY_Sunscale Screecher|r. Loot |cRXP_LOOT_Raptor Head|r (Raptor Thieves)
    .complete 869,1
    .mob Sunscale Screecher
step
    .goto The Barrens,53.35,36.78
    >>Kill |cRXP_ENEMY_Zhevra Runner|r. Loot |cRXP_LOOT_Zhevra Hooves|r (The Zhevra)
    .complete 845,1
    .mob Zhevra Runner
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r
    .turnin 870 >>Turn in The Forgotten Pools
    .target Tonga Runetotem
step
    .goto The Barrens,52.23,31.01
    >>Talk to |cRXP_FRIENDLY_Sergra Darkthorn|r
    .turnin 845 >>Turn in The Zhevra
    .target Sergra Darkthorn
step
    .goto The Barrens,52.23,31.01
    >>Talk to |cRXP_FRIENDLY_Sergra Darkthorn|r
    .turnin 842 >>Turn in Crossroads Conscription
    .target Sergra Darkthorn
    .isOnQuest 842
step
    .goto The Barrens,51.93,30.32
    >>Talk to |cRXP_FRIENDLY_Gazrog|r
    .turnin 869 >>Turn in Raptor Thieves
    .target Gazrog
step << Orc/Tauren/Troll
    .goto The Barrens,51.50,30.34
    >>Talk to |cRXP_FRIENDLY_Devrak|r
    .turnin 6361 >>Turn in A Bundle of Hides << Tauren
    .turnin 6365 >>Turn in Meats to Orgrimmar << Orc/Troll
    .accept 6362 >>Accept Ride to Thunder Bluff (level 10) << Tauren
    .accept 6384 >>Accept Ride to Orgrimmar (level 10) << Orc/Troll
    .target Devrak
    *Ride to Thunder Bluff: keep it, you turn it in when you go to Ahanu in Thunder Bluff
    *Ride to Orgrimmar: keep it, you turn it in when you go to Innkeeper Gryshka in Orgrimmar
step
    .goto The Barrens,51.50,30.87
    >>Talk to |cRXP_FRIENDLY_Thork|r
    .turnin 871 >>Turn in Disrupt the Attacks
    .target Thork
step << Skyborne
    .goto The Barrens,51.50,30.87
    >>Talk to |cRXP_FRIENDLY_Thork|r
    .turnin -98024,1 >>Turn in Journey to the Crossroads if you have it << Skyborne
    .target Thork
    .isOnQuest 98024
]])

-- Source: guides/horde/zones/10_15_Undercity.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 06-10
<< Horde
#name 10-15 Undercity (H)
#displayname 10-15 Undercity
#next 17-20 Undercity (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,84.07,17.45
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Zinge's Delivery: from Apothecary Renferrel in Silverpine Forest
    *Rot Hide Origins: from Apothecary Renferrel in Silverpine Forest
    +On my way
step
    .goto Undercity,84.07,17.45
    >>Talk to |cRXP_FRIENDLY_Bethor Iceshard|r
    .turnin -357,1 >>Turn in The Lich's Identity if you have it
    .target Bethor Iceshard
    .isOnQuest 357
step
    .goto Undercity,84.07,17.45
    >>Talk to |cRXP_FRIENDLY_Bethor Iceshard|r
    .accept 366 >>Accept Return the Book
    .target Bethor Iceshard
    *Only if you have done The Lich's Identity (357, done in Tirisfal Glades)
    .isQuestTurnedIn 357
step
    .goto Tirisfal Glades,68.20,41.92
    >>Talk to |cRXP_FRIENDLY_Gunther Arcanus|r
    .turnin 366 >>Turn in Return the Book
    .target Gunther Arcanus
    .isOnQuest 366
step
    .goto Undercity,84.07,17.45
    >>|cRXP_WARN_The next quests are for level 10 and up. If you're lower, do another zone of your level first|r
    .xp 10
step
    .goto Undercity,84.07,17.45
    >>Talk to |cRXP_FRIENDLY_Bethor Iceshard|r
    .turnin -444,1 >>Turn in Rot Hide Origins if you have it
    .target Bethor Iceshard
    .isOnQuest 444
step
    .goto Undercity,84.07,17.45
    >>Talk to |cRXP_FRIENDLY_Bethor Iceshard|r
    .accept 446 >>Accept Thule Ravenclaw
    .target Bethor Iceshard
    *Thule Ravenclaw: keep it, you turn it in when you go to Apothecary Renferrel in Silverpine Forest
    *Only if you have done Rot Hide Origins (444, starts in Silverpine Forest)
    .isQuestTurnedIn 444
step
    .goto Undercity,84.07,17.45
    >>Talk to |cRXP_FRIENDLY_Bethor Iceshard|r
    .turnin -491,1 >>Turn in Wand to Bethor if you have it
    .target Bethor Iceshard
    .isOnQuest 491
step << Undead
    .goto Undercity,61.49,41.79
    >>Talk to |cRXP_FRIENDLY_Gordon Wendham|r
    .turnin -6323,1 >>Turn in Ride to the Undercity if you have it << Undead
    .target Gordon Wendham
    .isOnQuest 6323
step << Undead
    .goto Undercity,61.49,41.79
    >>Talk to |cRXP_FRIENDLY_Gordon Wendham|r
    .accept 6322 >>Accept Michael Garrett << Undead
    .target Gordon Wendham
    *Only if you have done Ride to the Undercity (6323, starts in Silverpine Forest)
    .isQuestTurnedIn 6323
step << Undead
    .goto Undercity,63.25,48.56
    >>Talk to |cRXP_FRIENDLY_Michael Garrett|r
    .turnin 6322 >>Turn in Michael Garrett << Undead
    .target Michael Garrett
    .isOnQuest 6322
step << Undead
    .goto Undercity,63.25,48.56
    >>Talk to |cRXP_FRIENDLY_Michael Garrett|r
    .accept 6324 >>Accept Return to Podrig << Undead
    .target Michael Garrett
    *Return to Podrig: keep it, you turn it in when you go to Deathguard Podrig in Silverpine Forest
    .isQuestTurnedIn 6322
step
    .goto Undercity,58.61,54.68
    >>Talk to |cRXP_FRIENDLY_Alessandro Luca|r
    .accept 97891 >>Accept Prompt Potion Runner
    .target Alessandro Luca
step
    .goto Undercity,50.14,67.97
    >>Talk to |cRXP_FRIENDLY_Apothecary Zinge|r
    .turnin -1359,1 >>Turn in Zinge's Delivery if you have it
    .target Apothecary Zinge
    .isOnQuest 1359
step
    .goto Undercity,50.14,67.97
    >>Talk to |cRXP_FRIENDLY_Apothecary Zinge|r
    .accept 1358 >>Accept Sample for Helbrim
    .target Apothecary Zinge
    *Sample for Helbrim: keep it, you turn it in when you go to Apothecary Helbrim in The Barrens
    *Only if you have done Zinge's Delivery (1359, starts in Silverpine Forest)
    .isQuestTurnedIn 1359
step
    .goto Undercity,46.61,74.09
    >>Talk to |cRXP_FRIENDLY_Doctor Martin Felben|r or do what the quest asks there (Prompt Potion Runner)
    .complete 97891,1
    .use 279020
    .target Doctor Martin Felben
step
    .goto Undercity,46.61,74.09
    >>Talk to |cRXP_FRIENDLY_Doctor Martin Felben|r
    .turnin 97891 >>Turn in Prompt Potion Runner
    .target Doctor Martin Felben
step
    .goto Undercity,56.25,92.20
    >>Talk to |cRXP_FRIENDLY_Varimathras|r
    .accept 5725 >>Accept The Power to Destroy...
    .target Varimathras
    *The Power to Destroy...: done inside Ragefire Chasm. Pick it up now, finish it with a group
]])

-- Source: guides/horde/zones/11_15_Silverpine_Forest.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-15
<< Horde
#name 11-15 Silverpine Forest (H)
#displayname 11-15 Silverpine Forest
#next 17-25 Silverpine Forest (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Silverpine Forest,44.20,39.81
    >>|cRXP_WARN_The quests in this guide are for level 11 and up. If you're lower, do another zone of your level first|r
    .xp 11
step
    .goto Silverpine Forest,44.20,39.81
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Thule Ravenclaw: from Bethor Iceshard in Undercity
    +On my way
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -447,1 >>Turn in A Recipe For Death if you have it
    .target Master Apothecary Faranell
    .isOnQuest 447
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 450 >>Accept A Recipe For Death
    .target Master Apothecary Faranell
    *A Recipe For Death: needed for quests in Ruins of Lordaeron
    *Only if you have done A Recipe For Death (447, in the 9-10 guide)
    .isQuestTurnedIn 447
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .accept 423 >>Accept Arugal's Folly
    .target Dalar Dawnweaver
    *Only if you have done Arugal's Folly (422, in the 9-10 guide)
    .isQuestTurnedIn 422
step
    .goto Silverpine Forest,43.42,40.86
    >>Talk to |cRXP_FRIENDLY_High Executor Hadrec|r
    .accept 437 >>Accept The Dead Fields
    .target High Executor Hadrec
step
    .goto Silverpine Forest,42.80,40.86
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r
    .turnin -446,1 >>Turn in Thule Ravenclaw if you have it
    .target Apothecary Renferrel
    .isOnQuest 446
step
    .goto Silverpine Forest,42.80,40.86
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r
    .accept 448 >>Accept Report to Hadrec
    .target Apothecary Renferrel
    *Only if you have done Thule Ravenclaw (446, starts in Undercity)
    .isQuestTurnedIn 446
step
    .goto Silverpine Forest,42.80,40.86
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r
    .accept 1359 >>Accept Zinge's Delivery
    .target Apothecary Renferrel
    *Zinge's Delivery: keep it, you turn it in when you go to Apothecary Zinge in Undercity
    *Only if you have done Speak with Renferrel (3221, in the 9-10 guide)
    .isQuestTurnedIn 3221
step
    .goto Silverpine Forest,38.32,27.13
    >>Kill |cRXP_ENEMY_Moonrage Darksoul|r. Loot |cRXP_LOOT_Darksoul Shackle|r (Arugal's Folly)
    >>Kill |cRXP_ENEMY_Moonrage Glutton|r. Loot |cRXP_LOOT_Glutton Shackle|r (Arugal's Folly)
    .complete 423,2
    .complete 423,1
    .mob Moonrage Darksoul
    .mob Moonrage Glutton
    .isOnQuest 423
step
    .goto Silverpine Forest,45.34,21.18
    >>Kill |cRXP_ENEMY_Nightlash|r. Loot |cRXP_LOOT_Essence of Nightlash|r (The Dead Fields)
    >>Enter the Dead Fields (The Dead Fields)
    .complete 437,1
    .complete 437,2
    .mob Nightlash
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .turnin 423 >>Turn in Arugal's Folly
    .target Dalar Dawnweaver
    .isOnQuest 423
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .accept 424 >>Accept Arugal's Folly
    .target Dalar Dawnweaver
    .isQuestTurnedIn 423
step
    .goto Silverpine Forest,58.58,44.86
    >>Kill |cRXP_ENEMY_Grimson the Pale|r. Loot |cRXP_LOOT_Head of Grimson|r (Arugal's Folly)
    .complete 424,1
    .mob Grimson the Pale
    .isOnQuest 424
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .turnin 424 >>Turn in Arugal's Folly
    .target Dalar Dawnweaver
    .isOnQuest 424
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .accept 99 >>Accept Arugal's Folly
    .target Dalar Dawnweaver
    .isQuestTurnedIn 424
step
    .goto Silverpine Forest,43.98,40.93
    >>Talk to |cRXP_FRIENDLY_Shadow Priest Allister|r
    .accept 477 >>Accept Border Crossings
    .target Shadow Priest Allister
step
    .goto Silverpine Forest,49.89,60.33
    >>Click |cRXP_PICK_Dalaran Crate|r
    .turnin 477 >>Turn in Border Crossings
    .accept 478 >>Accept Maps and Runes
step
    .goto Silverpine Forest,46.50,74.39
    >>Talk to |cRXP_FRIENDLY_Deathstalker Faerleia|r
    .accept 452 >>Accept Pyrewood Ambush (level 12)
    .target Deathstalker Faerleia
step
    .goto Silverpine Forest,46.50,74.03
    >>Kill |cRXP_ENEMY_Councilman Smithers|r, |cRXP_ENEMY_Councilman Thatcher|r or |cRXP_ENEMY_Councilman Hendricks|r (elite, bring help) (Pyrewood Ambush)
    .complete 452,1
    .mob Councilman Smithers
    .mob Councilman Thatcher
    .mob Councilman Hendricks
step
    .goto Silverpine Forest,46.50,74.39
    >>Talk to |cRXP_FRIENDLY_Deathstalker Faerleia|r
    .turnin 452 >>Turn in Pyrewood Ambush
    .target Deathstalker Faerleia
step
    .goto Silverpine Forest,45.35,73.06
    >>Kill |cRXP_ENEMY_Pyrewood Sentry|r, |cRXP_ENEMY_Pyrewood Watcher|r or |cRXP_ENEMY_Pyrewood Elder|r (elite, bring help). Loot |cRXP_LOOT_Pyrewood Shackle|r (Arugal's Folly)
    .complete 99,1
    .mob Pyrewood Sentry
    .mob Pyrewood Watcher
    .mob Pyrewood Elder
    .isOnQuest 99
step
    .goto Silverpine Forest,42.98,73.18
    >>Open |cRXP_PICK_Berard's Bookshelf|r. Loot |cRXP_LOOT_Berard's Journal|r (A Recipe For Death)
    .complete 450,1
    .isOnQuest 450
step
    .goto Silverpine Forest,43.42,40.86
    >>Talk to |cRXP_FRIENDLY_High Executor Hadrec|r
    .turnin 448 >>Turn in Report to Hadrec
    .target High Executor Hadrec
    .isOnQuest 448
step
    .goto Silverpine Forest,43.42,40.86
    >>Talk to |cRXP_FRIENDLY_High Executor Hadrec|r
    .turnin 437 >>Turn in The Dead Fields
    .accept 438 >>Accept The Decrepit Ferry
    .target High Executor Hadrec
step
    .goto Silverpine Forest,43.98,40.93
    >>Talk to |cRXP_FRIENDLY_Shadow Priest Allister|r
    .turnin 478 >>Turn in Maps and Runes
    .accept 481 >>Accept Dalar's Analysis
    .target Shadow Priest Allister
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .turnin 99 >>Turn in Arugal's Folly
    .target Dalar Dawnweaver
    .isOnQuest 99
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .turnin 481 >>Turn in Dalar's Analysis
    .accept 482 >>Accept Dalaran's Intentions
    .target Dalar Dawnweaver
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .accept 98298 >>Accept Arugal's Folly
    .target Dalar Dawnweaver
    .isQuestTurnedIn 99
step
    .goto Silverpine Forest,43.98,40.93
    >>Talk to |cRXP_FRIENDLY_Shadow Priest Allister|r
    .turnin 482 >>Turn in Dalaran's Intentions
    .accept 479 >>Accept Ambermill Investigations
    .target Shadow Priest Allister
step
    .goto Silverpine Forest,60.18,65.25
    >>Kill |cRXP_ENEMY_Dalaran Protector|r, |cRXP_ENEMY_Dalaran Mage|r or |cRXP_ENEMY_Dalaran Conjuror|r. Loot |cRXP_LOOT_Dalaran Pendant|r (Ambermill Investigations)
    .complete 479,1
    .mob Dalaran Protector
    .mob Dalaran Mage
    .mob Dalaran Conjuror
step
    .goto Silverpine Forest,59.58,40.99
    >>Kill |cRXP_ENEMY_Moonrage Bloodhowler|r. Loot |cRXP_LOOT_Worgen Bits|r (Arugal's Folly)
    .complete 98298,1
    .mob Moonrage Bloodhowler
    .isOnQuest 98298
step
    .goto Silverpine Forest,58.44,34.90
    >>Click |cRXP_PICK_Corpse Laden Boat|r
    .turnin 438 >>Turn in The Decrepit Ferry
    .accept 439 >>Accept Rot Hide Clues
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .turnin 98298 >>Turn in Arugal's Folly
    .target Dalar Dawnweaver
    .isOnQuest 98298
step
    .goto Silverpine Forest,43.98,40.93
    >>Talk to |cRXP_FRIENDLY_Shadow Priest Allister|r
    .turnin 479 >>Turn in Ambermill Investigations
    .target Shadow Priest Allister
step
    .goto Silverpine Forest,43.42,40.86
    >>Talk to |cRXP_FRIENDLY_High Executor Hadrec|r
    .turnin 439 >>Turn in Rot Hide Clues
    .accept 440 >>Accept The Engraved Ring
    .target High Executor Hadrec
    *The Engraved Ring: keep it, you turn it in when you go to Magistrate Sevren in Tirisfal Glades
step
    .goto Silverpine Forest,42.80,40.86
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r
    .turnin 450 >>Turn in A Recipe For Death
    .target Apothecary Renferrel
    .isOnQuest 450
step
    .goto Silverpine Forest,42.80,40.86
    >>|cRXP_WARN_The next quests are for level 14 and up. If you're lower, do another zone of your level first|r
    .xp 14
step
    .goto Silverpine Forest,42.80,40.86
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r
    .accept 451 >>Accept A Recipe For Death
    .target Apothecary Renferrel
    *A Recipe For Death: needed for quests in Ruins of Lordaeron
    .isQuestTurnedIn 450
step
    .goto Silverpine Forest,43.42,40.86
    >>Talk to |cRXP_FRIENDLY_High Executor Hadrec|r
    .accept 443 >>Accept Rot Hide Ichor
    .target High Executor Hadrec
step
    .goto Silverpine Forest,65.71,24.03
    >>Kill |cRXP_ENEMY_Raging Rot Hide|r, |cRXP_ENEMY_Rot Hide Savage|r or |cRXP_ENEMY_Rot Hide Plague Weaver|r until you get |cRXP_LOOT_A Talking Head|r, then use it to start the quest
    .mob Raging Rot Hide
    .mob Rot Hide Savage
    .mob Rot Hide Plague Weaver
    .collect 3317,1,460
    .use 3317
    .accept 460 >>Accept Resting in Pieces
step
    .goto Silverpine Forest,65.71,24.03
    >>Kill |cRXP_ENEMY_Raging Rot Hide|r, |cRXP_ENEMY_Rot Hide Savage|r or |cRXP_ENEMY_Rot Hide Plague Weaver|r. Loot |cRXP_LOOT_Rot Hide Ichor|r (Rot Hide Ichor)
    .complete 443,1
    .mob Raging Rot Hide
    .mob Rot Hide Savage
    .mob Rot Hide Plague Weaver
step
    .goto Silverpine Forest,67.87,24.85
    >>Click |cRXP_PICK_Shallow Grave|r
    .turnin 460 >>Turn in Resting in Pieces
    .accept 461 >>Accept The Hidden Niche
step
    .goto Silverpine Forest,65.36,24.81
    >>Click |cRXP_PICK_Dusty Shelf|r
    .turnin 461 >>Turn in The Hidden Niche
    .accept 491 >>Accept Wand to Bethor
    *Wand to Bethor: keep it, you turn it in when you go to Bethor Iceshard in Undercity
step
    .goto Silverpine Forest,76.96,24.73
    >>Kill |cRXP_ENEMY_Lake Creeper|r or |cRXP_ENEMY_Elder Lake Creeper|r. Loot |cRXP_LOOT_Lake Creeper Moss|r (A Recipe For Death)
    .complete 451,2
    .mob Lake Creeper
    .mob Elder Lake Creeper
    .isOnQuest 451
step
    .goto Silverpine Forest,78.50,31.08
    >>Kill |cRXP_ENEMY_Vile Fin Tidecaller|r or |cRXP_ENEMY_Vile Fin Shorecreeper|r. Loot |cRXP_LOOT_Hardened Tumor|r (A Recipe For Death)
    .complete 451,3
    .mob Vile Fin Tidecaller
    .mob Vile Fin Shorecreeper
    .isOnQuest 451
step
    .goto Silverpine Forest,72.00,36.80
    >>Kill |cRXP_ENEMY_Lake Skulker|r or |cRXP_ENEMY_Elder Lake Skulker|r. Loot |cRXP_LOOT_Lake Skulker Moss|r (A Recipe For Death)
    *A Recipe For Death: keep it, you turn it in when you go to Master Apothecary Faranell in Undercity
    .complete 451,1
    .mob Lake Skulker
    .mob Elder Lake Skulker
    .isOnQuest 451
step
    .goto Silverpine Forest,42.80,40.86
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r
    .turnin 443 >>Turn in Rot Hide Ichor
    .accept 444 >>Accept Rot Hide Origins
    .target Apothecary Renferrel
    *Rot Hide Origins: keep it, you turn it in when you go to Bethor Iceshard in Undercity
]])

-- Source: guides/horde/zones/11_15_The_Barrens.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-15
<< Horde
#name 11-15 The Barrens (H)
#displayname 11-15 The Barrens
#next 16-20 The Barrens (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto The Barrens,51.50,30.87
    >>|cRXP_WARN_The quests in this guide are for level 11 and up. If you're lower, do another zone of your level first|r
    .xp 11
step
    .goto The Barrens,51.50,30.87
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Serpentbloom: level 15, from Apothecary Zamah in Thunder Bluff
    *Ak'Zeloth: from Neeru Fireblade in Orgrimmar
    *Protect Kaya: from Kaya Flathoof in Stonetalon Mountains
    +On my way
step
    .goto The Barrens,51.50,30.87
    >>Talk to |cRXP_FRIENDLY_Thork|r
    .accept 872 >>Accept The Disruption Ends
    .target Thork
    *Only if you have done Disrupt the Attacks (871, in the 9-10 guide)
    .isQuestTurnedIn 871
step
    .goto The Barrens,51.50,30.87
    >>Talk to |cRXP_FRIENDLY_Thork|r
    .accept 5041 >>Accept Supplies for the Crossroads
    .target Thork
step
    .goto The Barrens,51.62,30.90
    >>Talk to |cRXP_FRIENDLY_Darsok Swiftdagger|r
    .accept 867 >>Accept Harpy Raiders (level 12)
    .target Darsok Swiftdagger
step
    .goto The Barrens,52.23,31.01
    >>Talk to |cRXP_FRIENDLY_Sergra Darkthorn|r
    .accept 903 >>Accept Prowlers of the Barrens
    .target Sergra Darkthorn
    *Only if you have done The Zhevra (845, in the 9-10 guide)
    .isQuestTurnedIn 845
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r
    .accept 877 >>Accept The Stagnant Oasis
    .target Tonga Runetotem
    *The Stagnant Oasis: needed for quests in Wailing Caverns
    *Only if you have done The Forgotten Pools (870, in the 9-10 guide)
    .isQuestTurnedIn 870
step
    .goto The Barrens,54.71,37.20
    >>Open |cRXP_PICK_Chen's Empty Keg|r until you get |cRXP_LOOT_Chen's Empty Keg|r, then use it to start the quest
    .collect 4926,1,819
    .use 4926
    .accept 819 >>Accept Chen's Empty Keg
step
    .goto The Barrens,55.61,42.75
    >>Go to |cRXP_PICK_Bubbling Fissure|r and do what the quest asks (The Stagnant Oasis)
    .complete 877,1
    .use 5068
    .isOnQuest 877
step
    .goto The Barrens,62.68,36.23
    >>Talk to |cRXP_FRIENDLY_Gazlowe|r
    .accept 887 >>Accept Southsea Freebooters
    .target Gazlowe
step
    .goto The Barrens,63.07,36.32
    >>Talk to |cRXP_FRIENDLY_Wrenix the Wretched|r
    .accept 97253 >>Accept Parts and Pieces
    .target Wrenix the Wretched
step
    .goto The Barrens,62.98,37.22
    >>Talk to |cRXP_FRIENDLY_Sputtervalve|r
    .accept 894 >>Accept Samophlange
    .target Sputtervalve
step
    .goto The Barrens,62.59,37.47
    >>Click |cRXP_PICK_WANTED|r
    .accept 895 >>Accept WANTED: Baron Longshore
step
    .goto The Barrens,63.83,45.85
    >>Kill |cRXP_ENEMY_Southsea Brigand|r (Southsea Freebooters)
    >>Kill |cRXP_ENEMY_Southsea Cannoneer|r (Southsea Freebooters)
    .complete 887,1
    .complete 887,2
    .mob Southsea Brigand
    .mob Southsea Cannoneer
step
    .goto The Barrens,63.30,49.00
    >>Kill |cRXP_ENEMY_Baron Longshore|r. Loot |cRXP_LOOT_Baron Longshore's Head|r (WANTED: Baron Longshore)
    .complete 895,1
    .mob Baron Longshore
step
    .goto The Barrens,61.97,45.15
    >>Open |cRXP_PICK_Pile of Complicated Parts|r. Loot |cRXP_LOOT_Handful of Complicated Parts|r (Parts and Pieces)
    .complete 97253,1
step
    .goto The Barrens,62.26,38.39
    >>Talk to |cRXP_FRIENDLY_Brewmaster Drohn|r
    .turnin 819 >>Turn in Chen's Empty Keg
    .accept 821 >>Accept Chen's Empty Keg
    .target Brewmaster Drohn
step
    .goto The Barrens,62.68,36.23
    >>Talk to |cRXP_FRIENDLY_Gazlowe|r
    .turnin 895 >>Turn in WANTED: Baron Longshore
    .turnin 887 >>Turn in Southsea Freebooters
    .accept 890 >>Accept The Missing Shipment
    .target Gazlowe
step
    .goto The Barrens,56.95,30.47
    >>Kill |cRXP_ENEMY_Fleeting Plainstrider|r. Loot |cRXP_LOOT_Plainstrider Kidney|r (Chen's Empty Keg)
    .complete 821,2
    .mob Fleeting Plainstrider
step
    .goto The Barrens,58.37,27.01
    >>Open |cRXP_PICK_Crossroads' Supply Crates|r. Loot |cRXP_LOOT_Crossroads' Supply Crates|r (Supplies for the Crossroads)
    .complete 5041,1
step
    .goto The Barrens,58.52,27.04
    >>Kill |cRXP_ENEMY_Kreenig Snarlsnout|r. Loot |cRXP_LOOT_Kreenig Snarlsnout's Tusk|r (The Disruption Ends)
    >>Kill |cRXP_ENEMY_Razormane Defender|r (The Disruption Ends)
    *The Disruption Ends has more parts after this
    +Done here
    .mob Kreenig Snarlsnout
    .mob Razormane Defender
    .isOnQuest 872
step
    .goto The Barrens,56.91,25.08
    >>Kill |cRXP_ENEMY_Razormane Geomancer|r (The Disruption Ends)
    .complete 872,1
    .complete 872,2
    .complete 872,3
    .mob Razormane Geomancer
    .isOnQuest 872
step
    .goto The Barrens,62.34,20.07
    >>Talk to |cRXP_FRIENDLY_Ak'Zeloth|r
    .turnin -809,1 >>Turn in Ak'Zeloth if you have it
    .target Ak'Zeloth
    .isOnQuest 809
step
    .goto The Barrens,62.34,20.07
    >>Talk to |cRXP_FRIENDLY_Ak'Zeloth|r
    .accept 924 >>Accept The Demon Seed
    .target Ak'Zeloth
    *Only if you have done Ak'Zeloth (809, starts in Orgrimmar)
    .isQuestTurnedIn 809
step
    .goto The Barrens,54.20,15.08
    >>Kill |cRXP_ENEMY_Savannah Prowler|r. Loot |cRXP_LOOT_Prowler Claws|r (Prowlers of the Barrens)
    .complete 903,1
    .mob Savannah Prowler
    .isOnQuest 903
step
    .goto The Barrens,54.20,15.08
    >>Kill |cRXP_ENEMY_Savannah Prowler|r. Loot |cRXP_LOOT_Savannah Lion Tusk|r (Chen's Empty Keg)
    .complete 821,1
    .mob Savannah Prowler
step
    .goto The Barrens,52.40,11.65
    >>Click |cRXP_PICK_Control Console|r
    .turnin 894 >>Turn in Samophlange
    .accept 900 >>Accept Samophlange
step
    .goto The Barrens,52.33,11.56
    >>Go to |cRXP_PICK_Main Control Valve|r and do what the quest asks (Samophlange)
    >>Go to |cRXP_PICK_Regulator Valve|r and do what the quest asks (Samophlange)
    >>Go to |cRXP_PICK_Fuel Control Valve|r and do what the quest asks (Samophlange)
    .complete 900,1
    .complete 900,3
    .complete 900,2
step
    .goto The Barrens,52.40,11.65
    >>Click |cRXP_PICK_Control Console|r
    .turnin 900 >>Turn in Samophlange
    .accept 901 >>Accept Samophlange
step
    .goto The Barrens,52.84,10.39
    >>Kill |cRXP_ENEMY_Tinkerer Sniggles|r. Loot |cRXP_LOOT_Console Key|r (Samophlange)
    .complete 901,1
    .mob Tinkerer Sniggles
step
    .goto The Barrens,52.40,11.65
    >>Click |cRXP_PICK_Control Console|r
    .turnin 901 >>Turn in Samophlange
    .accept 902 >>Accept Samophlange
step
    .goto The Barrens,47.98,19.07
    >>Go to |cRXP_PICK_The Altar of Fire|r and do what the quest asks (The Demon Seed)
    .complete 924,1
    .isOnQuest 924
step
    .goto The Barrens,45.34,28.41
    >>Talk to |cRXP_FRIENDLY_Regthar Deathgate|r
    .accept 855 >>Accept Centaur Bracers
    .accept 850 >>Accept Kolkar Leaders
    .target Regthar Deathgate
step
    .goto The Barrens,42.80,23.52
    >>Kill |cRXP_ENEMY_Barak Kodobane|r. Loot |cRXP_LOOT_Kodobane's Head|r (Kolkar Leaders)
    >>Kill |cRXP_ENEMY_Kolkar Wrangler|r, |cRXP_ENEMY_Kolkar Stormer|r or |cRXP_ENEMY_Barak Kodobane|r. Loot |cRXP_LOOT_Centaur Bracers|r (Centaur Bracers)
    .complete 850,1
    .complete 855,1
    .mob Barak Kodobane
    .mob Kolkar Wrangler
    .mob Kolkar Stormer
step
    .goto The Barrens,40.38,18.17
    >>Kill |cRXP_ENEMY_Witchwing Roguefeather|r, |cRXP_ENEMY_Witchwing Harpy|r or |cRXP_ENEMY_Witchwing Slayer|r. Loot |cRXP_LOOT_Witchwing Talon|r (Harpy Raiders)
    .complete 867,1
    .mob Witchwing Roguefeather
    .mob Witchwing Harpy
    .mob Witchwing Slayer
step
    .goto The Barrens,45.34,28.41
    >>Talk to |cRXP_FRIENDLY_Regthar Deathgate|r
    .turnin 850 >>Turn in Kolkar Leaders
    .turnin 855 >>Turn in Centaur Bracers
    .target Regthar Deathgate
step
    .goto The Barrens,51.44,30.15
    >>Talk to |cRXP_FRIENDLY_Apothecary Helbrim|r
    .turnin -1358,1 >>Turn in Sample for Helbrim if you have it
    .accept 848 >>Accept Fungal Spores
    .target Apothecary Helbrim
step
    .goto The Barrens,51.62,30.90
    >>Talk to |cRXP_FRIENDLY_Darsok Swiftdagger|r
    .turnin 867 >>Turn in Harpy Raiders
    .accept 875 >>Accept Harpy Lieutenants (level 12)
    .target Darsok Swiftdagger
step
    .goto The Barrens,52.23,31.01
    >>Talk to |cRXP_FRIENDLY_Sergra Darkthorn|r
    .turnin 903 >>Turn in Prowlers of the Barrens
    .target Sergra Darkthorn
    .isOnQuest 903
step
    .goto The Barrens,52.23,31.01
    >>Talk to |cRXP_FRIENDLY_Sergra Darkthorn|r
    .accept 881 >>Accept Echeyakee
    .target Sergra Darkthorn
    .isQuestTurnedIn 903
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r
    .turnin 877 >>Turn in The Stagnant Oasis
    .target Tonga Runetotem
    .isOnQuest 877
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r
    .accept 880 >>Accept Altered Beings
    .target Tonga Runetotem
    *Altered Beings: needed for quests in Wailing Caverns
    .isQuestTurnedIn 877
step
    .goto The Barrens,46.68,38.76
    >>Open |cRXP_PICK_Laden Mushroom|r. Loot |cRXP_LOOT_Fungal Spores|r (Fungal Spores)
    .complete 848,1
step
    .goto The Barrens,46.78,39.94
    >>Kill |cRXP_ENEMY_Oasis Snapjaw|r or |cRXP_ENEMY_Oasis Snapjaw Hatchling|r. Loot |cRXP_LOOT_Altered Snapjaw Shell|r (Altered Beings)
    .complete 880,1
    .mob Oasis Snapjaw
    .mob Oasis Snapjaw Hatchling
    .isOnQuest 880
step
    .goto The Barrens,46.44,48.48
    >>Kill |cRXP_ENEMY_Stormsnout|r. Loot |cRXP_LOOT_Thunder Lizard Horn|r (Chen's Empty Keg)
    .complete 821,3
    .mob Stormsnout
step
    .goto The Barrens,63.35,38.45
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Dizzywig|r
    .turnin 890 >>Turn in The Missing Shipment
    .accept 892 >>Accept The Missing Shipment
    .target Wharfmaster Dizzywig
step
    .goto The Barrens,63.07,36.32
    >>Talk to |cRXP_FRIENDLY_Wrenix the Wretched|r
    .turnin 97253 >>Turn in Parts and Pieces
    .target Wrenix the Wretched
step
    .goto The Barrens,62.68,36.23
    >>Talk to |cRXP_FRIENDLY_Gazlowe|r
    .turnin 892 >>Turn in The Missing Shipment
    .accept 888 >>Accept Stolen Booty
    .target Gazlowe
step
    .goto The Barrens,62.98,37.22
    >>Talk to |cRXP_FRIENDLY_Sputtervalve|r
    .turnin 902 >>Turn in Samophlange
    .accept 3921 >>Accept Wenikee Boltbucket
    .target Sputtervalve
step
    .goto The Barrens,63.58,49.25
    >>Open |cRXP_PICK_Fragile - Do Not Drop|r. Loot |cRXP_LOOT_Telescopic Lens|r (Stolen Booty)
    .complete 888,2
step
    .goto The Barrens,62.63,49.63
    >>Open |cRXP_PICK_Drizzlik's Emporium|r. Loot |cRXP_LOOT_Shipment of Boots|r (Stolen Booty)
    .complete 888,1
step
    .goto The Barrens,62.26,38.39
    >>Talk to |cRXP_FRIENDLY_Brewmaster Drohn|r
    .turnin 821 >>Turn in Chen's Empty Keg
    .target Brewmaster Drohn
step
    .goto The Barrens,62.68,36.23
    >>Talk to |cRXP_FRIENDLY_Gazlowe|r
    .turnin 888 >>Turn in Stolen Booty
    .target Gazlowe
step
    .goto The Barrens,62.34,20.07
    >>Talk to |cRXP_FRIENDLY_Ak'Zeloth|r
    .turnin 924 >>Turn in The Demon Seed
    .target Ak'Zeloth
    .isOnQuest 924
step
    .goto The Barrens,55.86,17.19
    >>Kill |cRXP_ENEMY_Echeyakee|r. Loot |cRXP_LOOT_Echeyakee's Hide|r. You need |cRXP_LOOT_Horn of Echeyakee|r for this, which the quest gives you (Echeyakee)
    .complete 881,1
    .use 10327
    .mob Echeyakee
    .isOnQuest 881
step
    .goto The Barrens,49.05,11.17
    >>Talk to |cRXP_FRIENDLY_Wenikee Boltbucket|r
    .turnin 3921 >>Turn in Wenikee Boltbucket
    .accept 3922 >>Accept Nugget Slugs
    .target Wenikee Boltbucket
step
    .goto The Barrens,56.21,8.54
    >>Open |cRXP_PICK_Tool Bucket|r. Loot |cRXP_LOOT_Nugget Slug|r (Nugget Slugs)
    .complete 3922,1
step
    .goto The Barrens,49.05,11.17
    >>Talk to |cRXP_FRIENDLY_Wenikee Boltbucket|r
    .turnin 3922 >>Turn in Nugget Slugs
    .target Wenikee Boltbucket
step
    .goto The Barrens,39.48,14.67
    >>Kill |cRXP_ENEMY_Witchwing Slayer|r. Loot |cRXP_LOOT_Harpy Lieutenant Ring|r (Harpy Lieutenants)
    .complete 875,1
    .mob Witchwing Slayer
step
    .goto The Barrens,51.44,30.15
    >>Talk to |cRXP_FRIENDLY_Apothecary Helbrim|r
    .turnin 848 >>Turn in Fungal Spores
    .accept 853 >>Accept Apothecary Zamah
    .target Apothecary Helbrim
    *Apothecary Zamah: keep it, you turn it in when you go to Apothecary Zamah in Thunder Bluff
step
    .goto The Barrens,51.50,30.87
    >>Talk to |cRXP_FRIENDLY_Thork|r
    .turnin 872 >>Turn in The Disruption Ends
    .target Thork
    .isOnQuest 872
step
    .goto The Barrens,51.50,30.87
    >>Talk to |cRXP_FRIENDLY_Thork|r
    .turnin 5041 >>Turn in Supplies for the Crossroads
    .target Thork
step
    .goto The Barrens,51.62,30.90
    >>Talk to |cRXP_FRIENDLY_Darsok Swiftdagger|r
    .turnin 875 >>Turn in Harpy Lieutenants
    .target Darsok Swiftdagger
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r
    .turnin 880 >>Turn in Altered Beings
    .target Tonga Runetotem
    .isOnQuest 880
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r
    .accept 1489 >>Accept Hamuul Runetotem (level 12)
    .target Tonga Runetotem
    *Hamuul Runetotem: keep it, you turn it in when you go to Arch Druid Hamuul Runetotem in Thunder Bluff
    *Hamuul Runetotem: needed for quests in Wailing Caverns
    .isQuestTurnedIn 880
step
    .goto The Barrens,52.26,31.93
    >>Talk to |cRXP_FRIENDLY_Tonga Runetotem|r
    .accept 3301 >>Accept Mura Runetotem
    .target Tonga Runetotem
    *Mura Runetotem: keep it, you turn it in when you go to Mura Runetotem in Silverpine Forest
    .isQuestTurnedIn 880
step
    .goto The Barrens,52.23,31.01
    >>Talk to |cRXP_FRIENDLY_Sergra Darkthorn|r
    .turnin 881 >>Turn in Echeyakee
    .target Sergra Darkthorn
    .isOnQuest 881
step
    .goto The Barrens,52.23,31.01
    >>|cRXP_WARN_The next quests are for level 14 and up. If you're lower, do another zone of your level first|r
    .xp 14
step
    .goto The Barrens,52.23,31.01
    >>Talk to |cRXP_FRIENDLY_Sergra Darkthorn|r
    .accept 905 >>Accept The Angry Scytheclaws
    .target Sergra Darkthorn
    .isQuestTurnedIn 881
step
    .goto The Barrens,51.93,30.32
    >>Talk to |cRXP_FRIENDLY_Gazrog|r
    .accept 3281 >>Accept Stolen Silver
    .target Gazrog
    *Only if you have done Raptor Thieves (869, in the 9-10 guide)
    .isQuestTurnedIn 869
step
    .goto The Barrens,45.34,28.41
    >>Talk to |cRXP_FRIENDLY_Regthar Deathgate|r
    .accept 851 >>Accept Verog the Dervish
    .target Regthar Deathgate
step
    .goto The Barrens,35.26,27.88
    >>Talk to |cRXP_FRIENDLY_Seereth Stonebreak|r
    .turnin -1062,1 >>Turn in Goblin Invaders if you have it
    .target Seereth Stonebreak
    .isOnQuest 1062
step
    .goto The Barrens,35.26,27.88
    >>Talk to |cRXP_FRIENDLY_Seereth Stonebreak|r
    .accept 1063 >>Accept The Elder Crone
    .target Seereth Stonebreak
    *The Elder Crone: keep it, you turn it in when you go to Magatha Grimtotem in Thunder Bluff
    *Only if you have done Goblin Invaders (1062, done in Stonetalon Mountains)
    .isQuestTurnedIn 1062
step
    .goto The Barrens,35.26,27.88
    >>Talk to |cRXP_FRIENDLY_Seereth Stonebreak|r
    .turnin -1061,1 >>Turn in The Spirits of Stonetalon if you have it
    .target Seereth Stonebreak
    .isOnQuest 1061
step
    .goto The Barrens,35.19,27.76
    >>Talk to |cRXP_FRIENDLY_Makaba Flathoof|r
    .turnin -6523,1 >>Turn in Protect Kaya if you have it
    .target Makaba Flathoof
    .isOnQuest 6523
step
    .goto The Barrens,35.19,27.76
    >>Talk to |cRXP_FRIENDLY_Makaba Flathoof|r
    .accept 6401 >>Accept Kaya's Alive
    .target Makaba Flathoof
    *Kaya's Alive: keep it, you turn it in when you go to Tammra Windfield in Stonetalon Mountains
    *Only if you have done Protect Kaya (6523, starts in Stonetalon Mountains)
    .isQuestTurnedIn 6523
step
    .goto The Barrens,43.77,12.17
    >>Talk to |cRXP_FRIENDLY_Vrang Wildgore|r
    .accept 95507 >>Accept Vrang's Game
    .accept 95494 >>Accept Bruised Pride and Lion Hides
    .target Vrang Wildgore
step
    .goto The Barrens,49.05,11.17
    >>Talk to |cRXP_FRIENDLY_Wenikee Boltbucket|r
    .accept 3923 >>Accept Rilli Greasygob
    .target Wenikee Boltbucket
    *Rilli Greasygob: keep it, you turn it in when you go to Rilli Greasygob in Orgrimmar
step
    .goto The Barrens,56.52,7.45
    >>Talk to |cRXP_FRIENDLY_Wizzlecrank's Shredder|r
    .accept 858 >>Accept Ignition
    .target Wizzlecrank's Shredder
step
    .goto The Barrens,56.27,8.58
    >>Kill |cRXP_ENEMY_Supervisor Lugwizzle|r. Loot |cRXP_LOOT_Ignition Key|r (Ignition)
    .complete 858,1
    .mob Supervisor Lugwizzle
step
    .goto The Barrens,56.52,7.45
    >>Talk to |cRXP_FRIENDLY_Wizzlecrank's Shredder|r
    .turnin 858 >>Turn in Ignition
    .accept 863 >>Accept The Escape
    .target Wizzlecrank's Shredder
step
    .goto The Barrens,55.36,7.68
    >>Escort Wizzlecrank out of the Venture Co. drill site (The Escape)
    .complete 863,1
step
    .goto The Barrens,61.72,33.07
    >>Kill |cRXP_ENEMY_Savannah Matriarch|r or |cRXP_ENEMY_Savannah Patriarch|r. Loot |cRXP_LOOT_Savannah Lion Hide|r (Bruised Pride and Lion Hides)
    .complete 95494,1
    .mob Savannah Matriarch
    .mob Savannah Patriarch
step
    .goto The Barrens,62.98,37.22
    >>Talk to |cRXP_FRIENDLY_Sputtervalve|r
    .turnin 863 >>Turn in The Escape
    .target Sputtervalve
step
    .goto The Barrens,63.09,37.61
    >>Talk to |cRXP_FRIENDLY_Crane Operator Bigglefuzz|r
    .accept 959 >>Accept Trouble at the Docks
    .target Crane Operator Bigglefuzz
    *Trouble at the Docks: a quest of Wailing Caverns, done there or close by
step
    .goto The Barrens,63.35,38.45
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Dizzywig|r
    .accept 896 >>Accept Miner's Fortune
    .target Wharfmaster Dizzywig
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .accept 865 >>Accept Raptor Horns
    .target Mebok Mizzyrix
    *Raptor Horns: needed for quests in Wailing Caverns
step
    .goto The Barrens,53.06,41.74
    >>Kill |cRXP_ENEMY_Verog the Dervish|r. Loot |cRXP_LOOT_Verog's Head|r (Verog the Dervish)
    .complete 851,1
    .mob Verog the Dervish
step
    .goto The Barrens,52.60,46.11
    >>Go to |cRXP_PICK_Blue Raptor Nest|r and do what the quest asks (The Angry Scytheclaws)
    >>Go to |cRXP_PICK_Yellow Raptor Nest|r and do what the quest asks (The Angry Scytheclaws)
    >>Go to |cRXP_PICK_Red Raptor Nest|r and do what the quest asks (The Angry Scytheclaws)
    .complete 905,1
    .complete 905,2
    .complete 905,3
    .isOnQuest 905
step
    .goto The Barrens,57.28,53.67
    >>Kill |cRXP_ENEMY_Sunscale Scytheclaw|r. Loot |cRXP_LOOT_Intact Raptor Horn|r (Raptor Horns)
    .complete 865,1
    .mob Sunscale Scytheclaw
step
    .goto The Barrens,58.04,53.87
    >>Open |cRXP_PICK_Stolen Silver|r. Loot |cRXP_LOOT_Stolen Silver|r (Stolen Silver)
    .complete 3281,1
    .isOnQuest 3281
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .turnin 865 >>Turn in Raptor Horns
    .accept 1491 >>Accept Smart Drinks
    .target Mebok Mizzyrix
    *Smart Drinks: a quest of Wailing Caverns, done there or close by
step
    .goto The Barrens,52.23,31.01
    >>Talk to |cRXP_FRIENDLY_Sergra Darkthorn|r
    .turnin 905 >>Turn in The Angry Scytheclaws
    .target Sergra Darkthorn
    .isOnQuest 905
step
    .goto The Barrens,52.23,31.01
    >>Talk to |cRXP_FRIENDLY_Sergra Darkthorn|r
    .accept 3261 >>Accept Jorn Skyseer
    .target Sergra Darkthorn
    .isQuestTurnedIn 905
step
    .goto The Barrens,51.93,30.32
    >>Talk to |cRXP_FRIENDLY_Gazrog|r
    .turnin 3281 >>Turn in Stolen Silver
    .target Gazrog
    .isOnQuest 3281
step
    .goto The Barrens,48.25,32.24
    >>Kill |cRXP_ENEMY_Devouring Ectoplasm|r (elite, bring help). Loot |cRXP_LOOT_Wailing Essence|r (Smart Drinks)
    .complete 1491,1
    .mob Devouring Ectoplasm
step
    .goto The Barrens,47.49,32.92
    >>Open |cRXP_PICK_Serpentbloom|r. Loot |cRXP_LOOT_Serpentbloom|r (Serpentbloom)
    *Serpentbloom: keep it, you turn it in when you go to Apothecary Zamah in Thunder Bluff
    .complete 962,1
    .isOnQuest 962
step
    .goto The Barrens,45.99,35.66
    >>Talk to |cRXP_FRIENDLY_Nalpak|r
    .accept 1486 >>Accept Deviate Hides
    .target Nalpak
    *Deviate Hides: a quest of Wailing Caverns, done there or close by
step
    .goto The Barrens,47.41,33.39
    >>Kill |cRXP_ENEMY_Deviate Creeper|r, |cRXP_ENEMY_Deviate Slayer|r or |cRXP_ENEMY_Deviate Lurker|r (elite, bring help). Loot |cRXP_LOOT_Deviate Hide|r (Deviate Hides)
    .complete 1486,1
    .mob Deviate Creeper
    .mob Deviate Slayer
    .mob Deviate Lurker
step
    .goto The Barrens,46.83,34.66
    >>Kill |cRXP_ENEMY_Mad Magglish|r (elite, bring help). Loot |cRXP_LOOT_99-Year-Old Port|r (Trouble at the Docks)
    .complete 959,1
    .mob Mad Magglish
step
    .goto The Barrens,45.99,35.66
    >>Talk to |cRXP_FRIENDLY_Nalpak|r
    .turnin 1486 >>Turn in Deviate Hides
    .target Nalpak
step
    .goto The Barrens,45.34,28.41
    >>Talk to |cRXP_FRIENDLY_Regthar Deathgate|r
    .turnin 851 >>Turn in Verog the Dervish
    .target Regthar Deathgate
step
    .goto The Barrens,43.36,14.27
    >>Open |cRXP_PICK_Sprung Trap|r. Loot |cRXP_LOOT_Trapped Game|r (Vrang's Game)
    .complete 95507,1
step
    .goto The Barrens,43.77,12.17
    >>Talk to |cRXP_FRIENDLY_Vrang Wildgore|r
    .turnin 95507 >>Turn in Vrang's Game
    .turnin 95494 >>Turn in Bruised Pride and Lion Hides
    .accept 95495 >>Accept The Hermit Tanner
    .target Vrang Wildgore
step
    .goto The Barrens,42.02,11.45
    >>Talk to |cRXP_FRIENDLY_Walton|r
    .turnin 95495 >>Turn in The Hermit Tanner
    .accept 95621 >>Accept Trouble in the Valley
    .target Walton
step
    .goto The Barrens,41.80,15.76
    >>Kill |cRXP_ENEMY_Corporal Adamore|r. Loot |cRXP_LOOT_Benedict's Orders|r (Trouble in the Valley)
    .complete 95621,1
    .mob Corporal Adamore
step
    .goto The Barrens,42.02,11.45
    >>Talk to |cRXP_FRIENDLY_Walton|r
    .turnin 95621 >>Turn in Trouble in the Valley
    .accept 95508 >>Accept Unwelcome Guests
    .target Walton
step
    .goto The Barrens,41.89,11.40
    >>Kill |cRXP_ENEMY_Terry Longdrink|r (Unwelcome Guests)
    .complete 95508,1
    .mob Terry Longdrink
step
    .goto The Barrens,42.02,11.45
    >>Talk to |cRXP_FRIENDLY_Walton|r
    .turnin 95508 >>Turn in Unwelcome Guests
    .target Walton
step
    .goto The Barrens,61.06,3.95
    >>Kill |cRXP_ENEMY_Venture Co. Enforcer|r, |cRXP_ENEMY_Venture Co. Overseer|r or |cRXP_ENEMY_Boss Copperplug|r. Loot |cRXP_LOOT_Cats Eye Emerald|r (Miner's Fortune)
    .complete 896,1
    .mob Venture Co. Enforcer
    .mob Venture Co. Overseer
    .mob Boss Copperplug
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .turnin 1491 >>Turn in Smart Drinks
    .target Mebok Mizzyrix
step
    .goto The Barrens,63.09,37.61
    >>Talk to |cRXP_FRIENDLY_Crane Operator Bigglefuzz|r
    .turnin 959 >>Turn in Trouble at the Docks
    .target Crane Operator Bigglefuzz
step
    .goto The Barrens,63.35,38.45
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Dizzywig|r
    .turnin 896 >>Turn in Miner's Fortune
    .target Wharfmaster Dizzywig
step
    .goto The Barrens,44.86,59.14
    >>Talk to |cRXP_FRIENDLY_Jorn Skyseer|r
    .turnin 3261 >>Turn in Jorn Skyseer
    .target Jorn Skyseer
    .isOnQuest 3261
]])

-- Source: guides/horde/zones/12_20_Orgrimmar.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-15
<< Horde
#name 12-20 Orgrimmar (H)
#displayname 12-20 Orgrimmar
#next 21-30 Ashenvale (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Orgrimmar,31.73,37.82
    >>|cRXP_WARN_The quests in this guide are for level 12 and up. If you're lower, do another zone of your level first|r
    .xp 12
step
    .goto Orgrimmar,31.73,37.82
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Rilli Greasygob: from Wenikee Boltbucket in The Barrens
    +On my way
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 5728 >>Accept Hidden Enemies
    .target Thrall
    *Hidden Enemies: done inside Ragefire Chasm. Pick it up now, finish it with a group
    *Only if you have done Hidden Enemies (5727, in the 9-10 guide)
    .isQuestTurnedIn 5727
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 5729 >>Accept Hidden Enemies
    .target Thrall
    .isQuestTurnedIn 5728
step
    .goto Orgrimmar,38.93,38.40
    >>Talk to |cRXP_FRIENDLY_Zor Lonetree|r
    .accept 1061 >>Accept The Spirits of Stonetalon (level 13)
    .target Zor Lonetree
    *The Spirits of Stonetalon: keep it, you turn it in when you go to Seereth Stonebreak in The Barrens
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r
    .accept 5761 >>Accept Slaying the Beast
    .target Neeru Fireblade
    *Slaying the Beast: done inside Ragefire Chasm. Pick it up now, finish it with a group
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r
    .turnin 5729 >>Turn in Hidden Enemies
    .target Neeru Fireblade
    .isOnQuest 5729
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r
    .accept 5730 >>Accept Hidden Enemies
    .target Neeru Fireblade
    .isQuestTurnedIn 5729
step
    .goto Orgrimmar,55.66,72.14
    >>Talk to |cRXP_FRIENDLY_Thatog|r
    .accept 97246 >>Accept Meal Appeal
    .target Thatog
step
    .goto Orgrimmar,57.20,53.32
    >>Talk to |cRXP_FRIENDLY_Borstan|r
    .turnin 97246 >>Turn in Meal Appeal
    .accept 97249 >>Accept Favorite Food
    .target Borstan
step
    .goto Orgrimmar,56.05,34.12
    >>Talk to |cRXP_FRIENDLY_Kor'geld|r
    .accept 97242 >>Accept Yelmak's Medley
    .target Kor'geld
step
    .goto Orgrimmar,76.52,24.41
    >>Talk to |cRXP_FRIENDLY_Rilli Greasygob|r
    .turnin -3923,1 >>Turn in Rilli Greasygob if you have it
    .target Rilli Greasygob
    .isOnQuest 3923
step
    .goto Orgrimmar,76.52,24.41
    >>Talk to |cRXP_FRIENDLY_Rilli Greasygob|r
    .accept 3924 >>Accept Samophlange Manual
    .target Rilli Greasygob
    *Only if you have done Rilli Greasygob (3923, starts in The Barrens)
    .isQuestTurnedIn 3923
step
    .goto Orgrimmar,76.52,24.41
    >>Get |cRXP_LOOT_Samophlange Manual|r. Check the quest log for where (Samophlange Manual)
    *The arrow points to your next stop
    .complete 3924,1
    .isOnQuest 3924
step
    .goto Orgrimmar,76.52,24.41
    >>Talk to |cRXP_FRIENDLY_Rilli Greasygob|r
    .turnin 3924 >>Turn in Samophlange Manual
    .target Rilli Greasygob
    .isOnQuest 3924
step
    .goto Orgrimmar,70.44,29.91
    >>Open |cRXP_PICK_Speargrass|r. Loot |cRXP_LOOT_Speargrass Cuttings|r (Yelmak's Medley)
    >>Open |cRXP_PICK_Cattail|r. Loot |cRXP_LOOT_Handful of Cattails|r (Yelmak's Medley)
    .complete 97242,2
    .complete 97242,1
step
    .goto Orgrimmar,56.05,34.12
    >>Talk to |cRXP_FRIENDLY_Kor'geld|r
    .turnin 97242 >>Turn in Yelmak's Medley
    .target Kor'geld
step
    .goto Orgrimmar,56.84,33.03
    >>Talk to |cRXP_FRIENDLY_Yelmak|r
    .accept 97275 >>Accept Whuut's the Rush
    .target Yelmak
step
    .goto Orgrimmar,55.79,32.90
    >>Talk to |cRXP_FRIENDLY_Whuut|r
    .turnin 97275 >>Turn in Whuut's the Rush
    .target Whuut
step
    .goto Orgrimmar,36.54,29.09
    >>Talk to |cRXP_FRIENDLY_Migi|r
    .turnin 97249 >>Turn in Favorite Food
    .target Migi
step
    .goto Orgrimmar,36.54,28.49
    >>Talk to |cRXP_FRIENDLY_Thra|r
    .accept 97326 >>Accept Rocks to Rests
    .target Thra
step
    .goto Orgrimmar,43.57,32.11
    >>Open |cRXP_PICK_Smooth Boulder|r. Loot |cRXP_LOOT_Smooth Boulder|r (Rocks to Rests)
    .complete 97326,1
step
    .goto Orgrimmar,36.54,28.49
    >>Talk to |cRXP_FRIENDLY_Thra|r
    .turnin 97326 >>Turn in Rocks to Rests
    .target Thra
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin 5730 >>Turn in Hidden Enemies
    .target Thrall
    .isOnQuest 5730
step
    .goto Orgrimmar,37.68,75.16
    >>|cRXP_WARN_The next quests are for level 20 and up. If you're lower, do another zone of your level first|r
    .xp 20
step
    .goto Orgrimmar,37.68,75.16
    >>Talk to |cRXP_FRIENDLY_Warcaller Gorlach|r
    .accept 235 >>Accept The Ashenvale Hunt
    .target Warcaller Gorlach
    *The Ashenvale Hunt: keep it, you turn it in when you go to Senani Thunderheart in Ashenvale
]])

-- Source: guides/horde/zones/12_20_Thunder_Bluff.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-15
<< Horde
#name 12-20 Thunder Bluff (H)
#displayname 12-20 Thunder Bluff
#next 21-25 The Barrens (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Thunder Bluff,78.62,28.56
    >>|cRXP_WARN_The quests in this guide are for level 12 and up. If you're lower, do another zone of your level first|r
    .xp 12
step
    .goto Thunder Bluff,78.62,28.56
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Elder Crone: from Seereth Stonebreak in The Barrens
    +On my way
step
    .goto Thunder Bluff,78.62,28.56
    >>Talk to |cRXP_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .turnin -1489,1 >>Turn in Hamuul Runetotem if you have it
    .target Arch Druid Hamuul Runetotem
    .isOnQuest 1489
step
    .goto Thunder Bluff,78.62,28.56
    >>Talk to |cRXP_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .accept 1490 >>Accept Nara Wildmane
    .target Arch Druid Hamuul Runetotem
    *Nara Wildmane: needed for quests in Wailing Caverns
    *Only if you have done Hamuul Runetotem (1489, starts in The Barrens)
    .isQuestTurnedIn 1489
step
    .goto Thunder Bluff,75.65,31.61
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .turnin 1490 >>Turn in Nara Wildmane
    .target Nara Wildmane
    .isOnQuest 1490
step
    .goto Thunder Bluff,75.65,31.61
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .accept 914 >>Accept Leaders of the Fang
    .target Nara Wildmane
    *Leaders of the Fang: done inside Wailing Caverns. Pick it up now, finish it with a group
    .isQuestTurnedIn 1490
step
    .goto Thunder Bluff,70.14,29.52
    >>Talk to |cRXP_FRIENDLY_Rahauro|r
    .turnin -5724,1 >>Turn in Returning the Lost Satchel if you have it
    .accept 5722 >>Accept Searching for the Lost Satchel
    .accept 5723 >>Accept Testing an Enemy's Strength
    .target Rahauro
    *Searching for the Lost Satchel: keep it, you turn it in when you go to Maur Grimtotem in Ragefire Chasm
    *Searching for the Lost Satchel: done inside Ragefire Chasm. Pick it up now, finish it with a group
    *Testing an Enemy's Strength: done inside Ragefire Chasm. Pick it up now, finish it with a group
step
    .goto Thunder Bluff,69.85,30.91
    >>Talk to |cRXP_FRIENDLY_Magatha Grimtotem|r
    .turnin -1063,1 >>Turn in The Elder Crone if you have it
    .target Magatha Grimtotem
    .isOnQuest 1063
step
    .goto Thunder Bluff,69.85,30.91
    >>Talk to |cRXP_FRIENDLY_Magatha Grimtotem|r
    .accept 1064 >>Accept Forsaken Aid (level 13)
    .target Magatha Grimtotem
    *Only if you have done The Elder Crone (1063, starts in The Barrens)
    .isQuestTurnedIn 1063
step
    .goto Thunder Bluff,27.20,24.40
    >>Talk to |cRXP_FRIENDLY_Clarice Foster|r
    .accept 264 >>Accept Until Death Do Us Part
    .target Clarice Foster
    *Until Death Do Us Part: keep it, you turn it in when you go to Yuriv's Tombstone in Silverpine Forest
step
    .goto Thunder Bluff,22.81,20.89
    >>Talk to |cRXP_FRIENDLY_Apothecary Zamah|r
    .turnin 1064 >>Turn in Forsaken Aid
    .target Apothecary Zamah
    .isOnQuest 1064
step
    .goto Thunder Bluff,22.81,20.89
    >>Talk to |cRXP_FRIENDLY_Apothecary Zamah|r
    .turnin -853,1 >>Turn in Apothecary Zamah if you have it
    .target Apothecary Zamah
    .isOnQuest 853
step
    .goto Thunder Bluff,22.81,20.89
    >>Talk to |cRXP_FRIENDLY_Apothecary Zamah|r
    .accept 1065 >>Accept Journey to Tarren Mill (level 13)
    .target Apothecary Zamah
    *Journey to Tarren Mill: keep it, you turn it in when you go to Apothecary Lydon in Hillsbrad Foothills
    .isQuestTurnedIn 1064
step
    .goto Thunder Bluff,22.81,20.89
    >>|cRXP_WARN_The next quests are for level 20 and up. If you're lower, do another zone of your level first|r
    .xp 20
step
    .goto Thunder Bluff,22.81,20.89
    >>Talk to |cRXP_FRIENDLY_Apothecary Zamah|r
    .turnin -1067,1 >>Turn in Return to Thunder Bluff if you have it
    .target Apothecary Zamah
    .isOnQuest 1067
step
    .goto Thunder Bluff,44.33,58.76
    >>Talk to |cRXP_FRIENDLY_Bluff Runner Windstrider|r
    .accept 742 >>Accept The Ashenvale Hunt
    .target Bluff Runner Windstrider
    *The Ashenvale Hunt: keep it, you turn it in when you go to Senani Thunderheart in Ashenvale
step
    .goto Thunder Bluff,69.85,30.91
    >>Talk to |cRXP_FRIENDLY_Magatha Grimtotem|r
    .turnin -5062,1 >>Turn in Sacred Fire if you have it
    .target Magatha Grimtotem
    .isOnQuest 5062
]])

-- Source: guides/horde/zones/13_15_Westfall.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-15
<< Horde
#name 13-15 Westfall (H)
#displayname 13-15 Westfall
#next 16-25 Westfall (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Westfall,30.01,86.02
    >>Talk to |cRXP_FRIENDLY_Captain Grayson|r
    .accept 103 >>Accept Keeper of the Flame
    .target Captain Grayson
step
    .goto Westfall,25.91,50.07
    >>Kill |cRXP_ENEMY_Murloc Hunter|r, |cRXP_ENEMY_Murloc Warrior|r or |cRXP_ENEMY_Murloc Oracle|r until you get |cRXP_LOOT_Captain Sander's Treasure Map|r, then use it to start the quest
    .mob Murloc Hunter
    .mob Murloc Warrior
    .mob Murloc Oracle
    .collect 1357,1,136
    .use 1357
    .accept 136 >>Accept Captain Sander's Hidden Treasure
step
    .goto Westfall,25.91,47.75
    >>Click |cRXP_PICK_Captain's Footlocker|r
    .turnin 136 >>Turn in Captain Sander's Hidden Treasure
    .accept 138 >>Accept Captain Sander's Hidden Treasure
step
    .goto Westfall,38.14,50.79
    >>Kill |cRXP_ENEMY_Harvest Watcher|r, |cRXP_ENEMY_Foe Reaper 4000|r or |cRXP_ENEMY_Harvest Golem|r. Loot |cRXP_LOOT_Flask of Oil|r (Keeper of the Flame)
    .complete 103,1
    .mob Harvest Watcher
    .mob Foe Reaper 4000
    .mob Harvest Golem
step
    .goto Westfall,40.52,47.79
    >>Click |cRXP_PICK_Broken Barrel|r
    .turnin 138 >>Turn in Captain Sander's Hidden Treasure
    .accept 139 >>Accept Captain Sander's Hidden Treasure
step
    .goto Westfall,40.63,17.03
    >>Click |cRXP_PICK_Old Jug|r
    .turnin 139 >>Turn in Captain Sander's Hidden Treasure
    .accept 140 >>Accept Captain Sander's Hidden Treasure
step
    .goto Westfall,25.97,16.91
    >>Click |cRXP_PICK_Locked Chest|r
    .turnin 140 >>Turn in Captain Sander's Hidden Treasure
step
    .goto Westfall,30.01,86.02
    >>Talk to |cRXP_FRIENDLY_Captain Grayson|r
    .turnin 103 >>Turn in Keeper of the Flame
    .target Captain Grayson
]])

-- Source: guides/horde/zones/13_20_Tirisfal_Glades.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-15
<< Horde
#name 13-20 Tirisfal Glades (H)
#displayname 13-20 Tirisfal Glades
#next 19-20 Hillsbrad Foothills (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Tirisfal Glades,59.41,52.30
    >>|cRXP_WARN_The quests in this guide are for level 13 and up. If you're lower, do another zone of your level first|r
    .xp 13
step
    .goto Tirisfal Glades,59.41,52.30
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Engraved Ring: from High Executor Hadrec in Silverpine Forest
    +On my way
step
    .goto Tirisfal Glades,59.41,52.30
    >>Click |cRXP_PICK_Apothecary Society Primer|r
    .accept 79095 >>Accept The Apothecary's Metaphysical Primer
step
    .goto Tirisfal Glades,59.41,52.30
    >>Open |cRXP_PICK_Apothecary Society Primer|r. Loot |cRXP_LOOT_The Apothecary's Metaphysical Primer|r (The Apothecary's Metaphysical Primer)
    .complete 79095,1
step
    .goto Tirisfal Glades,61.26,50.84
    >>Talk to |cRXP_FRIENDLY_Magistrate Sevren|r
    .turnin -440,1 >>Turn in The Engraved Ring if you have it
    .target Magistrate Sevren
    .isOnQuest 440
step
    .goto Tirisfal Glades,61.26,50.84
    >>Talk to |cRXP_FRIENDLY_Magistrate Sevren|r
    .accept 441 >>Accept Raleigh and the Undercity
    .target Magistrate Sevren
    *Only if you have done The Engraved Ring (440, starts in Silverpine Forest)
    .isQuestTurnedIn 440
step
    .goto Tirisfal Glades,65.25,60.20
    >>Talk to |cRXP_FRIENDLY_Deathguard Kristof|r
    .accept 92422 >>Accept The Wrath of Rath'mael (level 15)
    .target Deathguard Kristof
    *The Wrath of Rath'mael: done inside Ruins of Lordaeron. Pick it up now, finish it with a group
    *Only if you have done Rear Guard Patrol (99156, in the 6-10 guide)
    .isQuestTurnedIn 99156
step
    .goto Undercity,73.40,33.00
    >>Talk to |cRXP_FRIENDLY_Owen Thadd|r
    .turnin 79095 >>Turn in The Apothecary's Metaphysical Primer
    .target Owen Thadd
step
    .goto Undercity,62.01,42.75
    >>Talk to |cRXP_FRIENDLY_Raleigh Andrean|r
    .turnin 441 >>Turn in Raleigh and the Undercity
    .target Raleigh Andrean
    .isOnQuest 441
]])

-- Source: guides/horde/zones/15_20_Stonetalon_Mountains.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-15
<< Horde
#name 15-20 Stonetalon Mountains (H)
#displayname 15-20 Stonetalon Mountains
#next 21-25 Stonetalon Mountains (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Stonetalon Mountains,47.22,64.04
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Avenge My Village: level 15, from Makaba Flathoof in The Barrens
    *Goblin Invaders: level 16, from Seereth Stonebreak in The Barrens
    *The Flying Machine Airport: level 20, from Apothecary Zamah in Thunder Bluff
    *Ziz Fizziks: from Sputtervalve in The Barrens
    +On my way
step
    .goto Stonetalon Mountains,47.22,64.04
    >>Talk to |cRXP_FRIENDLY_Mor'rogal|r
    .accept 6421 >>Accept Boulderslide Ravine
    .target Mor'rogal
step
    .goto Stonetalon Mountains,47.46,58.38
    >>Talk to |cRXP_FRIENDLY_Tammra Windfield|r
    .turnin -6401,1 >>Turn in Kaya's Alive if you have it
    .target Tammra Windfield
    .isOnQuest 6401
step
    .goto Stonetalon Mountains,66.84,51.26
    >>Kill |cRXP_ENEMY_Venture Co. Logger|r (Goblin Invaders)
    .complete 1062,1
    .mob Venture Co. Logger
    .isOnQuest 1062
step
    .goto Stonetalon Mountains,82.80,86.18
    >>Kill |cRXP_ENEMY_Grimtotem Ruffian|r (Avenge My Village)
    >>Kill |cRXP_ENEMY_Grimtotem Mercenary|r (Avenge My Village)
    .complete 6548,1
    .complete 6548,2
    .mob Grimtotem Ruffian
    .mob Grimtotem Mercenary
    .isOnQuest 6548
step
    .goto The Barrens,35.19,27.76
    >>Talk to |cRXP_FRIENDLY_Makaba Flathoof|r
    .turnin 6548 >>Turn in Avenge My Village
    .target Makaba Flathoof
    .isOnQuest 6548
step
    .goto The Barrens,35.19,27.76
    >>Talk to |cRXP_FRIENDLY_Makaba Flathoof|r
    .accept 6629 >>Accept Kill Grundig Darkcloud
    .target Makaba Flathoof
    .isQuestTurnedIn 6548
step
    .goto Stonetalon Mountains,76.34,86.67
    >>Kill |cRXP_ENEMY_Grimtotem Brute|r (Kill Grundig Darkcloud)
    .complete 6629,2
    .mob Grimtotem Brute
    .isOnQuest 6629
step
    .goto Stonetalon Mountains,74.40,85.70
    >>Click |cRXP_PICK_Scrolls|r
    .accept 78149 >>Accept Fury of the Land
step
    .goto Stonetalon Mountains,74.40,85.70
    >>Open |cRXP_PICK_Scrolls|r. Loot |cRXP_LOOT_Fury of the Land|r (Fury of the Land)
    *Fury of the Land: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 78149,1
step
    .goto Stonetalon Mountains,73.65,86.12
    >>Kill |cRXP_ENEMY_Grundig Darkcloud|r (Kill Grundig Darkcloud)
    *Kill Grundig Darkcloud: keep it, you turn it in when you go to Makaba Flathoof in The Barrens
    .complete 6629,1
    .mob Grundig Darkcloud
    .isOnQuest 6629
step
    .goto Stonetalon Mountains,73.48,85.59
    >>Talk to |cRXP_FRIENDLY_Kaya Flathoof|r
    .accept 6523 >>Accept Protect Kaya
    .target Kaya Flathoof
step
    .goto Stonetalon Mountains,77.10,90.85
    >>Kaya Escorted to Camp Aparaje (Protect Kaya)
    *Protect Kaya: keep it, you turn it in when you go to Makaba Flathoof in The Barrens
    .complete 6523,1
step
    .goto Stonetalon Mountains,71.25,95.02
    >>Talk to |cRXP_FRIENDLY_Xen'Zilla|r
    .accept 6461 >>Accept Blood Feeders
    .target Xen'Zilla
step
    .goto Stonetalon Mountains,59.63,91.49
    >>Open |cRXP_PICK_Resonite Crystal|r. Loot |cRXP_LOOT_Resonite Crystal|r (Boulderslide Ravine)
    +Boulderslide Ravine: part 1 done
step
    .goto Stonetalon Mountains,58.22,89.51
    >>Investigate Cave in Boulderslide Ravine (Boulderslide Ravine)
    .complete 6421,1
    .complete 6421,2
step
    .goto Stonetalon Mountains,47.22,64.04
    >>Talk to |cRXP_FRIENDLY_Mor'rogal|r
    .turnin 6421 >>Turn in Boulderslide Ravine
    .accept 6481 >>Accept Earthen Arise
    .target Mor'rogal
step
    .goto Stonetalon Mountains,57.40,89.40
    >>Kill |cRXP_ENEMY_Goggeroc|r (elite, bring help). You need |cRXP_LOOT_Enchanted Resonite Crystal|r for this, which the quest gives you (Earthen Arise)
    .complete 6481,1
    .use 16603
    .mob Goggeroc
step
    .goto Stonetalon Mountains,47.22,64.04
    >>Talk to |cRXP_FRIENDLY_Mor'rogal|r
    .turnin 6481 >>Turn in Earthen Arise
    .target Mor'rogal
step
    .goto Stonetalon Mountains,53.70,74.14
    >>Kill |cRXP_ENEMY_Deepmoss Venomspitter|r (Blood Feeders)
    >>Kill |cRXP_ENEMY_Deepmoss Creeper|r (Blood Feeders)
    .complete 6461,2
    .complete 6461,1
    .mob Deepmoss Venomspitter
    .mob Deepmoss Creeper
step
    .goto Stonetalon Mountains,71.25,95.02
    >>Talk to |cRXP_FRIENDLY_Xen'Zilla|r
    .turnin 6461 >>Turn in Blood Feeders
    .target Xen'Zilla
step
    .goto Stonetalon Mountains,73.25,94.89
    >>Talk to |cRXP_FRIENDLY_Darn Talongrip|r
    .accept 6542 >>Accept Report to Kadrak (level 17)
    .target Darn Talongrip
    *Report to Kadrak: keep it, you turn it in when you go to Kadrak in The Barrens
step
    .goto The Barrens,35.26,27.88
    >>Talk to |cRXP_FRIENDLY_Seereth Stonebreak|r
    .turnin 1062 >>Turn in Goblin Invaders
    .target Seereth Stonebreak
    .isOnQuest 1062
step
    .goto The Barrens,35.26,27.88
    >>|cRXP_WARN_The next quests are for level 18 and up. If you're lower, do another zone of your level first|r
    .xp 18
step
    .goto The Barrens,35.26,27.88
    >>Talk to |cRXP_FRIENDLY_Seereth Stonebreak|r
    .accept 1068 >>Accept Shredding Machines
    .target Seereth Stonebreak
    .isQuestTurnedIn 1062
step
    .goto Stonetalon Mountains,59.06,75.71
    >>Click |cRXP_PICK_Wanted Poster: Besseleth|r
    .accept 6284 >>Accept Arachnophobia
step
    .goto Stonetalon Mountains,53.60,72.60
    >>Kill |cRXP_ENEMY_Besseleth|r (elite, bring help). Loot |cRXP_LOOT_Besseleth's Fang|r (Arachnophobia)
    .complete 6284,1
    .mob Besseleth
step
    .goto Stonetalon Mountains,47.36,64.25
    >>Talk to |cRXP_FRIENDLY_Tsunaman|r
    .accept 6562 >>Accept Trouble in the Deeps
    .target Tsunaman
    *Trouble in the Deeps: keep it, you turn it in when you go to Je'neu Sancrea in Ashenvale
    *Trouble in the Deeps: a quest of Blackfathom Deeps, done there or close by
step
    .goto Stonetalon Mountains,47.20,61.16
    >>Talk to |cRXP_FRIENDLY_Maggran Earthbinder|r
    .turnin 6284 >>Turn in Arachnophobia
    .target Maggran Earthbinder
step
    .goto Stonetalon Mountains,47.46,58.38
    >>Talk to |cRXP_FRIENDLY_Tammra Windfield|r
    .accept 6301 >>Accept Cycle of Rebirth
    .target Tammra Windfield
step
    .goto Stonetalon Mountains,48.05,39.76
    >>Open |cRXP_PICK_Gaea Seed|r. Loot |cRXP_LOOT_Gaea Seed|r (Cycle of Rebirth)
    .complete 6301,1
step
    .goto Stonetalon Mountains,47.46,58.38
    >>Talk to |cRXP_FRIENDLY_Tammra Windfield|r
    .turnin 6301 >>Turn in Cycle of Rebirth
    .target Tammra Windfield
step
    .goto Stonetalon Mountains,58.99,62.60
    >>Talk to |cRXP_FRIENDLY_Ziz Fizziks|r
    .turnin -1483,1 >>Turn in Ziz Fizziks if you have it
    .accept 1093 >>Accept Super Reaper 6000
    .target Ziz Fizziks
step
    .goto Stonetalon Mountains,71.87,60.00
    >>Talk to |cRXP_FRIENDLY_Piznik|r
    .accept 1090 >>Accept Gerenzo's Orders
    .target Piznik
step
    .goto Stonetalon Mountains,71.87,60.00
    >>Talk to |cRXP_FRIENDLY_Piznik|r again (Gerenzo's Orders)
    .complete 1090,1
    .target Piznik
step
    .goto Stonetalon Mountains,71.87,60.00
    >>Talk to |cRXP_FRIENDLY_Piznik|r
    .turnin 1090 >>Turn in Gerenzo's Orders
    .accept 1092 >>Accept Gerenzo's Orders
    .target Piznik
step
    .goto Stonetalon Mountains,67.20,46.69
    >>Kill |cRXP_ENEMY_XT:4|r (Shredding Machines)
    .complete 1068,1
    .mob XT:4
    .isOnQuest 1068
step
    .goto Stonetalon Mountains,66.51,45.48
    >>Go to |cRXP_PICK_Venture Co. Copter Pad|r and do what the quest asks (The Flying Machine Airport)
    *The Flying Machine Airport: keep it, you turn it in when you go to Apothecary Zamah in Thunder Bluff
    .complete 1086,1
    .use 5638
    .isOnQuest 1086
step
    .goto Stonetalon Mountains,65.58,51.65
    >>Kill |cRXP_ENEMY_Venture Co. Operator|r. Loot |cRXP_LOOT_Super Reaper 6000 Blueprints|r (Super Reaper 6000)
    .complete 1093,1
    .mob Venture Co. Operator
step
    .goto Stonetalon Mountains,64.09,56.62
    >>Kill |cRXP_ENEMY_XT:9|r (Shredding Machines)
    *Shredding Machines: keep it, you turn it in when you go to Seereth Stonebreak in The Barrens
    .complete 1068,2
    .mob XT:9
    .isOnQuest 1068
step
    .goto Stonetalon Mountains,58.99,62.60
    >>Talk to |cRXP_FRIENDLY_Ziz Fizziks|r
    .turnin 1093 >>Turn in Super Reaper 6000
    .turnin 1092 >>Turn in Gerenzo's Orders
    .accept 1094 >>Accept Further Instructions
    .target Ziz Fizziks
    *Further Instructions: keep it, you turn it in when you go to Sputtervalve in The Barrens
]])

-- Source: guides/horde/zones/16_20_Ashenvale.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 16-20
<< Horde
#name 16-20 Ashenvale (H)
#displayname 16-20 Ashenvale
#next 21-30 Ashenvale (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Ashenvale,11.69,34.91
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Ashenvale Hunt: from Warcaller Gorlach in Orgrimmar
    *The Ashenvale Hunt: from Bluff Runner Windstrider in Thunder Bluff
    +On my way
step
    .goto Ashenvale,11.69,34.91
    >>Talk to |cRXP_FRIENDLY_Marukai|r
    .accept 6442 >>Accept Naga at the Zoram Strand
    .target Marukai
step
    .goto Ashenvale,11.56,34.29
    >>Talk to |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin -6562,1 >>Turn in Trouble in the Deeps if you have it
    .accept 6563 >>Accept The Essence of Aku'Mai (level 17)
    .target Je'neu Sancrea
    *The Essence of Aku'Mai: a quest of Blackfathom Deeps, done there or close by
step
    .goto Ashenvale,11.18,29.25
    >>Kill |cRXP_ENEMY_Wrathtail Razortail|r, |cRXP_ENEMY_Wrathtail Sea Witch|r or |cRXP_ENEMY_Wrathtail Sorceress|r. Loot |cRXP_LOOT_Wrathtail Head|r (Naga at the Zoram Strand)
    .complete 6442,1
    .mob Wrathtail Razortail
    .mob Wrathtail Sea Witch
    .mob Wrathtail Sorceress
step
    .goto Ashenvale,13.55,12.06
    >>Kill |cRXP_ENEMY_Blackfathom Tide Priestess|r (elite, bring help) until you get |cRXP_LOOT_Damp Note|r, then use it to start the quest
    .mob Blackfathom Tide Priestess
    .collect 16790,1,6564
    .use 16790
    .accept 6564 >>Accept Allegiance to the Old Gods (level 17)
    *Allegiance to the Old Gods: needed for quests in Blackfathom Deeps
step
    .goto Ashenvale,13.45,12.56
    >>Open |cRXP_PICK_Sapphire of Aku'Mai|r. Loot |cRXP_LOOT_Sapphire of Aku'Mai|r (The Essence of Aku'Mai)
    .complete 6563,1
step
    .goto Ashenvale,11.56,34.29
    >>Talk to |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin 6563 >>Turn in The Essence of Aku'Mai
    .turnin 6564 >>Turn in Allegiance to the Old Gods
    .target Je'neu Sancrea
step
    .goto Ashenvale,11.69,34.91
    >>Talk to |cRXP_FRIENDLY_Marukai|r
    .turnin 6442 >>Turn in Naga at the Zoram Strand
    .target Marukai
step
    .goto Ashenvale,12.06,34.63
    >>|cRXP_WARN_The next quests are for level 20 and up. If you're lower, do another zone of your level first|r
    .xp 20
step
    .goto Ashenvale,12.06,34.63
    >>Talk to |cRXP_FRIENDLY_Muglash|r
    .accept 6641 >>Accept Vorsha the Lasher
    .target Muglash
step
    .goto Ashenvale,9.57,27.56
    >>Kill |cRXP_ENEMY_Vorsha the Lasher|r (Vorsha the Lasher)
    .complete 6641,1
    .mob Vorsha the Lasher
step
    .goto Ashenvale,12.22,34.22
    >>Talk to |cRXP_FRIENDLY_Warsong Runner|r
    .turnin 6641 >>Turn in Vorsha the Lasher
    .target Warsong Runner
step
    .goto Ashenvale,40.46,61.42
    >>Talk to |cRXP_FRIENDLY_Va'xug Firefure|r
    .accept 98251 >>Accept Never Coming Back
    .target Va'xug Firefure
step
    .goto Ashenvale,38.61,67.57
    >>Kill |cRXP_ENEMY_Shadowhorn Stag|r (Never Coming Back)
    >>Kill |cRXP_ENEMY_Ashenvale Bear|r (Never Coming Back)
    .complete 98251,1
    .complete 98251,2
    .mob Shadowhorn Stag
    .mob Ashenvale Bear
step
    .goto Ashenvale,40.46,61.42
    >>Talk to |cRXP_FRIENDLY_Va'xug Firefure|r
    .turnin 98251 >>Turn in Never Coming Back
    .accept 98252 >>Accept A Void Path
    .target Va'xug Firefure
step
    .goto Ashenvale,44.37,56.48
    >>Eye of Kilrogg guided to the road (A Void Path)
    .complete 98252,1
step
    .goto Ashenvale,44.37,56.48
    >>Talk to |cRXP_FRIENDLY_Eye of Kilrogg|r
    .turnin 98252 >>Turn in A Void Path
    .target Eye of Kilrogg
step
    .goto Ashenvale,73.78,61.46
    >>Talk to |cRXP_FRIENDLY_Senani Thunderheart|r
    .turnin -235,1 >>Turn in The Ashenvale Hunt if you have it
    .turnin -742,1 >>Turn in The Ashenvale Hunt if you have it
    .turnin -6382,1 >>Turn in The Ashenvale Hunt if you have it
    .accept 6383 >>Accept The Ashenvale Hunt
    .turnin 6383 >>Turn in The Ashenvale Hunt
    .target Senani Thunderheart
]])

-- Source: guides/horde/zones/16_20_The_Barrens.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 16-20
<< Horde
#name 16-20 The Barrens (H)
#displayname 16-20 The Barrens
#next 21-25 The Barrens (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto The Barrens,45.34,28.41
    >>|cRXP_WARN_The quests in this guide are for level 16 and up. If you're lower, do another zone of your level first|r
    .xp 16
step
    .goto The Barrens,45.34,28.41
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Report to Kadrak: from Darn Talongrip in Stonetalon Mountains
    +On my way
step
    .goto The Barrens,45.34,28.41
    >>Talk to |cRXP_FRIENDLY_Regthar Deathgate|r
    .accept 852 >>Accept Hezrul Bloodmark
    .target Regthar Deathgate
    *Only if you have done Verog the Dervish (851, in the 11-15 guide)
    .isQuestTurnedIn 851
step
    .goto The Barrens,51.50,30.87
    >>Talk to |cRXP_FRIENDLY_Thork|r
    .accept 6541 >>Accept Report to Kadrak (level 17)
    .target Thork
step
    .goto The Barrens,51.62,30.90
    >>Talk to |cRXP_FRIENDLY_Darsok Swiftdagger|r
    .accept 876 >>Accept Serena Bloodfeather
    .target Darsok Swiftdagger
    *Only if you have done Harpy Lieutenants (875, in the 11-15 guide)
    .isQuestTurnedIn 875
step
    .goto The Barrens,51.95,31.58
    >>Talk to |cRXP_FRIENDLY_Mankrik|r
    .accept 4921 >>Accept Lost in Battle
    .accept 899 >>Accept Consumed by Hatred
    .target Mankrik
step
    .goto The Barrens,49.30,33.04
    >>Click |cRXP_PICK_Scrolls|r
    .accept 78143 >>Accept Secrets of the Dreamers
step
    .goto The Barrens,49.30,33.04
    >>Open |cRXP_PICK_Scrolls|r. Loot |cRXP_LOOT_Secrets of the Dreamers|r (Secrets of the Dreamers)
    *Secrets of the Dreamers: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 78143,1
step
    .goto The Barrens,46.04,41.14
    >>Kill |cRXP_ENEMY_Hezrul Bloodmark|r. Loot |cRXP_LOOT_Hezrul's Head|r (Hezrul Bloodmark)
    .complete 852,1
    .mob Hezrul Bloodmark
    .isOnQuest 852
step
    .goto The Barrens,49.33,50.32
    >>Talk to |cRXP_FRIENDLY_Beaten Corpse|r or do what the quest asks there (Lost in Battle)
    .complete 4921,1
    .target Beaten Corpse
step
    .goto The Barrens,44.55,59.26
    >>Talk to |cRXP_FRIENDLY_Mangletooth|r
    .accept 878 >>Accept Tribes at War
    .target Mangletooth
step
    .goto The Barrens,44.86,59.14
    >>Talk to |cRXP_FRIENDLY_Jorn Skyseer|r
    .accept 882 >>Accept Ishamuhale
    .target Jorn Skyseer
    *Only if you have done Jorn Skyseer (3261, in the 11-15 guide)
    .isQuestTurnedIn 3261
step
    .goto The Barrens,51.33,55.16
    >>Kill |cRXP_ENEMY_Bristleback Thornweaver|r, |cRXP_ENEMY_Bristleback Hunter|r or |cRXP_ENEMY_Bristleback Geomancer|r. Loot |cRXP_LOOT_Bristleback Quilboar Tusk|r (Consumed by Hatred)
    >>Kill |cRXP_ENEMY_Bristleback Thornweaver|r (Tribes at War)
    .complete 899,1
    .complete 878,2
    .mob Bristleback Thornweaver
    .mob Bristleback Hunter
    .mob Bristleback Geomancer
step
    .goto The Barrens,53.32,53.19
    >>Kill |cRXP_ENEMY_Bristleback Geomancer|r (Tribes at War)
    .complete 878,3
    .mob Bristleback Geomancer
step
    .goto The Barrens,62.29,39.03
    >>Talk to |cRXP_FRIENDLY_Captain Thalo'thas Brightsun|r
    .accept 891 >>Accept The Guns of Northwatch
    .target Captain Thalo'thas Brightsun
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .accept 1069 >>Accept Deepmoss Spider Eggs
    .target Mebok Mizzyrix
step
    .goto The Barrens,62.59,37.47
    >>Click |cRXP_PICK_WANTED|r
    .accept 92706 >>Accept WANTED: Bruuz
step
    .goto The Barrens,65.32,39.24
    >>Kill |cRXP_ENEMY_Bruuz|r (elite, bring help). Loot |cRXP_LOOT_Bruuz's Dorsal Fin|r (WANTED: Bruuz)
    .complete 92706,1
    .mob Bruuz
step
    .goto The Barrens,62.98,37.22
    >>Talk to |cRXP_FRIENDLY_Sputtervalve|r
    .turnin -1094,1 >>Turn in Further Instructions if you have it
    .accept 1483 >>Accept Ziz Fizziks
    .target Sputtervalve
    *Ziz Fizziks: keep it, you turn it in when you go to Ziz Fizziks in Stonetalon Mountains
step
    .goto The Barrens,62.70,36.30
    >>Click |cRXP_PICK_Goblin Tome|r
    .accept 79097 >>Accept Baxtan: On Destructive Magics
step
    .goto The Barrens,62.70,36.30
    >>Open |cRXP_PICK_Goblin Tome|r. Loot |cRXP_LOOT_Baxtan: On Destructive Magics|r (Baxtan: On Destructive Magics)
    *Baxtan: On Destructive Magics: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 79097,1
step
    .goto The Barrens,62.68,36.23
    >>Talk to |cRXP_FRIENDLY_Gazlowe|r
    .turnin 92706 >>Turn in WANTED: Bruuz
    .target Gazlowe
step
    .goto The Barrens,59.80,30.60
    >>Kill |cRXP_ENEMY_Ishamuhale|r. Loot |cRXP_LOOT_Ishamuhale's Fang|r (Ishamuhale)
    .complete 882,1
    .mob Ishamuhale
    .isOnQuest 882
step
    .goto The Barrens,51.95,31.58
    >>Talk to |cRXP_FRIENDLY_Mankrik|r
    .turnin 899 >>Turn in Consumed by Hatred
    .turnin 4921 >>Turn in Lost in Battle
    .accept 95774 >>Accept Her Name Is Olgra
    .target Mankrik
step
    .goto The Barrens,52.65,29.06
    >>Talk to |cRXP_FRIENDLY_Gur'ak|r
    .accept 97003 >>Accept Chol'aruk the Ravener
    .target Gur'ak
step
    .goto The Barrens,56.30,8.80
    >>Click |cRXP_PICK_Manual|r
    .accept 78145 >>Accept Arcanic Systems Manual
step
    .goto The Barrens,56.30,8.80
    >>Open |cRXP_PICK_Manual|r. Loot |cRXP_LOOT_Arcanic Systems Manual|r (Arcanic Systems Manual)
    *Arcanic Systems Manual: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 78145,1
step
    .goto The Barrens,48.12,5.42
    >>Talk to |cRXP_FRIENDLY_Kadrak|r
    .turnin 6541 >>Turn in Report to Kadrak
    .turnin -6542,1 >>Turn in Report to Kadrak if you have it
    .accept 6543 >>Accept The Warsong Reports (level 17)
    .target Kadrak
step
    .goto Ashenvale,71.05,68.36
    >>Get |cRXP_LOOT_Warsong Scout Update|r from |cRXP_FRIENDLY_Warsong Scout|r. You may have to buy it or do something for it (The Warsong Reports)
    .complete 6543,1
    .target Warsong Scout
step
    .goto Ashenvale,81.83,53.51
    >>Get |cRXP_LOOT_Warsong Outrider Update|r from |cRXP_FRIENDLY_Warsong Outrider|r. You may have to buy it or do something for it (The Warsong Reports)
    .complete 6543,3
    .target Warsong Outrider
step
    .goto Ashenvale,12.22,34.22
    >>Get |cRXP_LOOT_Warsong Runner Update|r from |cRXP_FRIENDLY_Warsong Runner|r. You may have to buy it or do something for it (The Warsong Reports)
    .complete 6543,2
    .target Warsong Runner
step
    .goto Stonetalon Mountains,76.35,43.65
    >>Open |cRXP_PICK_Deepmoss Eggs|r. Loot |cRXP_LOOT_Deepmoss Egg|r (Deepmoss Spider Eggs)
    .complete 1069,1
step
    .goto The Barrens,39.16,12.17
    >>Kill |cRXP_ENEMY_Serena Bloodfeather|r. Loot |cRXP_LOOT_Serena's Head|r (Serena Bloodfeather)
    .complete 876,1
    .mob Serena Bloodfeather
    .isOnQuest 876
step
    .goto The Barrens,48.12,5.42
    >>Talk to |cRXP_FRIENDLY_Kadrak|r
    .turnin 6543 >>Turn in The Warsong Reports
    .target Kadrak
step
    .goto The Barrens,45.34,28.41
    >>Talk to |cRXP_FRIENDLY_Regthar Deathgate|r
    .turnin 852 >>Turn in Hezrul Bloodmark
    .target Regthar Deathgate
    .isOnQuest 852
step
    .goto The Barrens,45.34,28.41
    >>Talk to |cRXP_FRIENDLY_Regthar Deathgate|r
    .accept 4021 >>Accept Counterattack!
    .target Regthar Deathgate
    .isQuestTurnedIn 852
step
    .goto The Barrens,44.53,28.15
    >>Open |cRXP_PICK_Krom'zar's Banner|r. Loot |cRXP_LOOT_Piece of Krom'zar's Banner|r (Counterattack!)
    .complete 4021,1
    .isOnQuest 4021
step
    .goto The Barrens,45.34,28.41
    >>Talk to |cRXP_FRIENDLY_Regthar Deathgate|r
    .turnin 4021 >>Turn in Counterattack!
    .target Regthar Deathgate
    .isOnQuest 4021
step
    .goto The Barrens,46.01,35.74
    >>Talk to |cRXP_FRIENDLY_Ebru|r
    .accept 1487 >>Accept Deviate Eradication
    .target Ebru
    *Deviate Eradication: done inside Wailing Caverns. Pick it up now, finish it with a group
step
    .goto The Barrens,45.51,53.76
    >>Kill |cRXP_ENEMY_Bristleback Water Seeker|r (Tribes at War)
    .complete 878,1
    .mob Bristleback Water Seeker
step
    .goto The Barrens,44.86,59.14
    >>Talk to |cRXP_FRIENDLY_Jorn Skyseer|r
    .turnin 882 >>Turn in Ishamuhale
    .target Jorn Skyseer
    .isOnQuest 882
step
    .goto The Barrens,44.86,59.14
    >>Talk to |cRXP_FRIENDLY_Jorn Skyseer|r
    .accept 907 >>Accept Enraged Thunder Lizards
    .target Jorn Skyseer
    .isQuestTurnedIn 882
step
    .goto The Barrens,44.55,59.26
    >>Talk to |cRXP_FRIENDLY_Mangletooth|r
    .turnin 878 >>Turn in Tribes at War
    .accept 5052 >>Accept Blood Shards of Agamaggan
    .target Mangletooth
step
    .goto The Barrens,45.51,53.76
    >>Kill |cRXP_ENEMY_Bristleback Hunter|r, |cRXP_ENEMY_Bristleback Thornweaver|r or |cRXP_ENEMY_Bristleback Water Seeker|r. Loot |cRXP_LOOT_Blood Shard|r (Blood Shards of Agamaggan)
    .complete 5052,1
    .mob Bristleback Hunter
    .mob Bristleback Thornweaver
    .mob Bristleback Water Seeker
step
    .goto The Barrens,48.95,59.71
    >>Kill |cRXP_ENEMY_Thunderhead|r or |cRXP_ENEMY_Stormsnout|r. Loot |cRXP_LOOT_Thunder Lizard Blood|r (Enraged Thunder Lizards)
    .complete 907,1
    .mob Thunderhead
    .mob Stormsnout
    .isOnQuest 907
step
    .goto The Barrens,44.86,59.14
    >>Talk to |cRXP_FRIENDLY_Jorn Skyseer|r
    .turnin 907 >>Turn in Enraged Thunder Lizards
    .target Jorn Skyseer
    .isOnQuest 907
step
    .goto The Barrens,44.86,59.14
    >>Talk to |cRXP_FRIENDLY_Jorn Skyseer|r
    .accept 913 >>Accept Cry of the Thunderhawk
    .target Jorn Skyseer
    .isQuestTurnedIn 907
step
    .goto The Barrens,44.55,59.26
    >>Talk to |cRXP_FRIENDLY_Mangletooth|r
    .turnin 5052 >>Turn in Blood Shards of Agamaggan
    .target Mangletooth
step
    .goto The Barrens,46.76,50.95
    >>Kill |cRXP_ENEMY_Thunderhawk Hatchling|r. Loot |cRXP_LOOT_Thunderhawk Wings|r (Cry of the Thunderhawk)
    .complete 913,1
    .mob Thunderhawk Hatchling
    .isOnQuest 913
step
    .goto The Barrens,44.86,59.14
    >>Talk to |cRXP_FRIENDLY_Jorn Skyseer|r
    .turnin 913 >>Turn in Cry of the Thunderhawk
    .target Jorn Skyseer
    .isOnQuest 913
step
    .goto The Barrens,48.75,51.77
    >>Kill |cRXP_ENEMY_Razormane Raider|r. Loot |cRXP_LOOT_Olgra's Adornments|r (Her Name Is Olgra)
    .complete 95774,1
    .mob Razormane Raider
step
    .goto The Barrens,60.43,54.77
    >>Kill |cRXP_ENEMY_Cannoneer Whessan|r (The Guns of Northwatch)
    +The Guns of Northwatch: part 2 done
    .mob Cannoneer Whessan
step
    .goto The Barrens,61.85,54.65
    >>Kill |cRXP_ENEMY_Theramore Marine|r, |cRXP_ENEMY_Theramore Preserver|r or |cRXP_ENEMY_Captain Fairmount|r. Loot |cRXP_LOOT_Theramore Medal|r (The Guns of Northwatch)
    >>Kill |cRXP_ENEMY_Captain Fairmount|r (The Guns of Northwatch)
    *The Guns of Northwatch has more parts after this
    +Done here
    .mob Theramore Marine
    .mob Theramore Preserver
    .mob Captain Fairmount
step
    .goto The Barrens,63.18,56.64
    >>Kill |cRXP_ENEMY_Cannoneer Smythe|r (The Guns of Northwatch)
    .complete 891,1
    .complete 891,2
    .complete 891,3
    .complete 891,4
    .mob Cannoneer Smythe
step
    .goto The Barrens,61.96,54.96
    >>Talk to |cRXP_FRIENDLY_Gilthares Firebough|r
    .accept 898 >>Accept Free From the Hold
    .target Gilthares Firebough
step
    .goto The Barrens,62.27,39.09
    >>Escort Gilthares Firebough back to Ratchet (Free From the Hold)
    .complete 898,1
step
    .goto The Barrens,62.29,39.03
    >>Talk to |cRXP_FRIENDLY_Captain Thalo'thas Brightsun|r
    .turnin 898 >>Turn in Free From the Hold
    .turnin 891 >>Turn in The Guns of Northwatch
    .target Captain Thalo'thas Brightsun
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .turnin 1069 >>Turn in Deepmoss Spider Eggs
    .target Mebok Mizzyrix
step
    .goto The Barrens,57.53,27.06
    >>Kill |cRXP_ENEMY_Chol'aruk|r (elite, bring help). Loot |cRXP_LOOT_Chol'aruk's Head|r (Chol'aruk the Ravener)
    .complete 97003,1
    .mob Chol'aruk
step
    .goto The Barrens,52.65,29.06
    >>Talk to |cRXP_FRIENDLY_Gur'ak|r
    .turnin 97003 >>Turn in Chol'aruk the Ravener
    .target Gur'ak
step
    .goto The Barrens,51.95,31.58
    >>Talk to |cRXP_FRIENDLY_Mankrik|r
    .turnin 95774 >>Turn in Her Name Is Olgra
    .target Mankrik
step
    .goto The Barrens,51.62,30.90
    >>Talk to |cRXP_FRIENDLY_Darsok Swiftdagger|r
    .turnin 876 >>Turn in Serena Bloodfeather
    .target Darsok Swiftdagger
    .isOnQuest 876
step
    .goto The Barrens,51.62,30.90
    >>Talk to |cRXP_FRIENDLY_Darsok Swiftdagger|r
    .accept 1060 >>Accept Letter to Jin'Zil
    .target Darsok Swiftdagger
    *Letter to Jin'Zil: keep it, you turn it in when you go to Witch Doctor Jin'Zil in Stonetalon Mountains
    .isQuestTurnedIn 876
step
    .goto The Barrens,51.07,29.63
    >>|cRXP_WARN_The next quests are for level 19 and up. If you're lower, do another zone of your level first|r
    .xp 19
step
    .goto The Barrens,51.07,29.63
    >>Talk to |cRXP_FRIENDLY_Korran|r
    .accept 868 >>Accept Egg Hunt
    .target Korran
step
    .goto The Barrens,46.13,49.28
    >>Kill |cRXP_ENEMY_Lakota'mani|r until you get |cRXP_LOOT_Hoof of Lakota'mani|r, then use it to start the quest
    .mob Lakota'mani
    .collect 5099,1,883
    .use 5099
    .accept 883 >>Accept Lakota'mani
step
    .goto The Barrens,44.62,59.27
    >>Talk to |cRXP_FRIENDLY_Grunt Logmar|r
    .accept 97250 >>Accept Wrongly Blamed, Justly Corrected
    .target Grunt Logmar
step
    .goto The Barrens,47.87,70.86
    >>Open |cRXP_PICK_Silithid Mound|r. Loot |cRXP_LOOT_Silithid Egg|r. You need |cRXP_LOOT_Digging Claw|r for this, which the quest gives you (Egg Hunt)
    .complete 868,1
    .use 5059
step
    .goto The Barrens,47.93,77.62
    >>Talk to |cRXP_FRIENDLY_Sulhasa|r
    .accept 98093 >>Accept Field to Clear
    .target Sulhasa
step
    .goto The Barrens,49.15,76.99
    >>Kill |cRXP_ENEMY_Encroaching Soldier|r (Wrongly Blamed, Justly Corrected)
    >>Kill |cRXP_ENEMY_Outraged Pillager|r (elite, bring help) (Wrongly Blamed, Justly Corrected)
    .complete 97250,1
    .complete 97250,2
    .mob Encroaching Soldier
    .mob Outraged Pillager
step
    .goto The Barrens,48.44,75.43
    >>Kill |cRXP_ENEMY_Stormhide|r (Field to Clear)
    .complete 98093,2
    .mob Stormhide
step
    .goto The Barrens,45.42,75.98
    >>Kill |cRXP_ENEMY_Hecklefang Stalker|r (Field to Clear)
    .complete 98093,1
    .mob Hecklefang Stalker
step
    .goto The Barrens,45.89,77.00
    >>Talk to |cRXP_FRIENDLY_Gann Stonespire|r
    .accept 843 >>Accept Gann's Reclamation
    .target Gann Stonespire
step
    .goto The Barrens,47.93,77.62
    >>Talk to |cRXP_FRIENDLY_Sulhasa|r
    .turnin 98093 >>Turn in Field to Clear
    .target Sulhasa
step
    .goto The Barrens,47.94,85.68
    >>Kill |cRXP_ENEMY_Prospector Khazgorm|r. Loot |cRXP_LOOT_Khazgorm's Journal|r (Gann's Reclamation)
    >>Kill |cRXP_ENEMY_Bael'dun Excavator|r (Gann's Reclamation)
    >>Kill |cRXP_ENEMY_Bael'dun Foreman|r (Gann's Reclamation)
    .complete 843,1
    .complete 843,2
    .complete 843,3
    .mob Prospector Khazgorm
    .mob Bael'dun Excavator
    .mob Bael'dun Foreman
step
    .goto The Barrens,45.89,77.00
    >>Talk to |cRXP_FRIENDLY_Gann Stonespire|r
    .turnin 843 >>Turn in Gann's Reclamation
    .target Gann Stonespire
step
    .goto The Barrens,46.36,73.90
    >>Click |cRXP_PICK_Burned-Out Remains|r
    .accept 79007 >>Accept ... and that note you found
    *... and that note you found: keep it, you turn it in when you go to Burned-Out Remains in Westfall
step
    .goto The Barrens,44.62,59.27
    >>Talk to |cRXP_FRIENDLY_Grunt Logmar|r
    .turnin 97250 >>Turn in Wrongly Blamed, Justly Corrected
    .target Grunt Logmar
step
    .goto The Barrens,44.86,59.14
    >>Talk to |cRXP_FRIENDLY_Jorn Skyseer|r
    .turnin 883 >>Turn in Lakota'mani
    .target Jorn Skyseer
step
    .goto The Barrens,44.86,59.14
    >>Talk to |cRXP_FRIENDLY_Jorn Skyseer|r
    .accept 6382 >>Accept The Ashenvale Hunt (level 20)
    .target Jorn Skyseer
    *The Ashenvale Hunt: keep it, you turn it in when you go to Senani Thunderheart in Ashenvale
    .isQuestTurnedIn 882
step
    .goto The Barrens,51.07,29.63
    >>Talk to |cRXP_FRIENDLY_Korran|r
    .turnin 868 >>Turn in Egg Hunt
    .target Korran
]])

-- Source: guides/horde/zones/16_25_Westfall.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 16-20
<< Horde
#name 16-25 Westfall (H)
#displayname 16-25 Westfall
#next 28-30 Stranglethorn Vale (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Westfall,30.01,86.02
    >>|cRXP_WARN_The quests in this guide are for level 16 and up. If you're lower, do another zone of your level first|r
    .xp 16
step
    .goto Westfall,30.01,86.02
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *... and that note you found: from Burned-Out Remains in The Barrens
    +On my way
step
    .goto Westfall,30.01,86.02
    >>Talk to |cRXP_FRIENDLY_Captain Grayson|r
    .accept 104 >>Accept The Coastal Menace
    .accept 152 >>Accept The Coast Isn't Clear
    .target Captain Grayson
step
    .goto Westfall,45.40,70.40
    >>Click |cRXP_PICK_Spellbook|r
    .accept 78142 >>Accept Bewitchments and Glamours
step
    .goto Westfall,45.40,70.40
    >>Open |cRXP_PICK_Spellbook|r. Loot |cRXP_LOOT_Bewitchments and Glamours|r (Bewitchments and Glamours)
    *Bewitchments and Glamours: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 78142,1
step
    .goto Westfall,52.70,53.80
    >>Click |cRXP_PICK_Gnomish Tome|r
    .accept 79093 >>Accept Rumi of Gnomeregan: The Collected Works
step
    .goto Westfall,52.70,53.80
    >>Open |cRXP_PICK_Gnomish Tome|r. Loot |cRXP_LOOT_Rumi of Gnomeregan: The Collected Works|r (Rumi of Gnomeregan: The Collected Works)
    *Rumi of Gnomeregan: The Collected Works: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 79093,1
step
    .goto Westfall,44.47,8.75
    >>Kill |cRXP_ENEMY_Murloc Coastrunner|r (The Coast Isn't Clear)
    .complete 152,1
    .mob Murloc Coastrunner
step
    .goto Westfall,28.44,32.85
    >>Kill |cRXP_ENEMY_Murloc Warrior|r (The Coast Isn't Clear)
    .complete 152,2
    .mob Murloc Warrior
step
    .goto Westfall,37.41,50.70
    >>Click |cRXP_PICK_Burned-Out Remains|r
    .turnin -79007,1 >>Turn in ... and that note you found if you have it
    .isOnQuest 79007
step
    .goto Westfall,37.36,50.77
    >>Click |cRXP_PICK_Nailed Plank|r
    .accept 79192 >>Accept Stepping Stones
    *Stepping Stones: keep it, you turn it in when you go to Pocket Litter in Stonetalon Mountains
    *Only if you have done ... and that note you found (79007, starts in The Barrens)
    .isQuestTurnedIn 79007
step
    .goto Westfall,26.77,72.12
    >>Kill |cRXP_ENEMY_Murloc Tidehunter|r (The Coast Isn't Clear)
    >>Kill |cRXP_ENEMY_Murloc Oracle|r (The Coast Isn't Clear)
    .complete 152,3
    .complete 152,4
    .mob Murloc Tidehunter
    .mob Murloc Oracle
step
    .goto Westfall,29.27,75.95
    >>Kill |cRXP_ENEMY_Old Murk-Eye|r. Loot |cRXP_LOOT_Scale of Old Murk-Eye|r (The Coastal Menace)
    .complete 104,1
    .mob Old Murk-Eye
step
    .goto Westfall,30.01,86.02
    >>Talk to |cRXP_FRIENDLY_Captain Grayson|r
    .turnin 104 >>Turn in The Coastal Menace
    .turnin 152 >>Turn in The Coast Isn't Clear
    .target Captain Grayson
]])

-- Source: guides/horde/zones/17_20_Undercity.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 16-20
<< Horde
#name 17-20 Undercity (H)
#displayname 17-20 Undercity
#next 19-20 Hillsbrad Foothills (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,58.08,89.51
    >>|cRXP_WARN_The quests in this guide are for level 17 and up. If you're lower, do another zone of your level first|r
    .xp 17
step
    .goto Undercity,58.08,89.51
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *A Recipe For Death: from Apothecary Renferrel in Silverpine Forest
    +On my way
step
    .goto Undercity,58.08,89.51
    >>Talk to |cRXP_FRIENDLY_Morbin Lightbane|r
    .accept 92421 >>Accept Light's Justice
    .target Morbin Lightbane
    *Light's Justice: done inside Ruins of Lordaeron. Pick it up now, finish it with a group
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 97292 >>Accept Unending Torment
    .target Master Apothecary Faranell
    *Unending Torment: a quest of Ruins of Lordaeron, done there or close by
    *Only if you have done Unending Torment (97291, done in Ruins of Lordaeron)
    .isQuestTurnedIn 97291
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -447,1 >>Turn in A Recipe For Death if you have it
    .turnin -451,1 >>Turn in A Recipe For Death if you have it
    .turnin -97288,1 >>Turn in Unending Torment if you have it
    .target Master Apothecary Faranell
    .isOnQuest 447,451,97288
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 97289 >>Accept Unending Torment
    .target Master Apothecary Faranell
    *Unending Torment: needed for quests in Ruins of Lordaeron
    *Only if you have done Unending Torment (97288)
    .isQuestTurnedIn 97288
step
    .goto Undercity,46.31,71.91
    >>Talk to |cRXP_FRIENDLY_Theodore Griffs|r
    .accept 95216 >>Accept The New Plague
    .target Theodore Griffs
    *The New Plague: done inside Ruins of Lordaeron. Pick it up now, finish it with a group
    *Only if you have done A Recipe For Death (451, starts in Silverpine Forest)
    .isQuestTurnedIn 451
step
    .goto Undercity,45.88,61.70
    >>Talk to |cRXP_FRIENDLY_Unfinished Abomination|r
    .turnin 97289 >>Turn in Unending Torment
    .target Unfinished Abomination
    .isOnQuest 97289
step
    .goto Undercity,45.88,61.70
    >>Talk to |cRXP_FRIENDLY_Unfinished Abomination|r
    .accept 97290 >>Accept Unending Torment
    .target Unfinished Abomination
    *Unending Torment: needed for quests in Ruins of Lordaeron
    .isQuestTurnedIn 97289
step
    .goto Undercity,45.98,61.92
    >>Go to |cRXP_PICK_Othmar's Head|r and do what the quest asks (Unending Torment)
    .complete 97292,1
    .use 281327
    .isOnQuest 97292
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin 97290 >>Turn in Unending Torment
    .target Master Apothecary Faranell
    .isOnQuest 97290
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin 97292 >>Turn in Unending Torment
    .target Master Apothecary Faranell
    .isOnQuest 97292
step
    .goto Undercity,53.74,54.46
    >>Talk to |cRXP_FRIENDLY_Keeper Bel'dugur|r
    .accept 1013 >>Accept The Book of Ur
    .target Keeper Bel'dugur
    *The Book of Ur: done inside Shadowfang Keep. Pick it up now, finish it with a group
step
    .goto Undercity,73.40,33.00
    >>Talk to |cRXP_FRIENDLY_Owen Thadd|r
    .accept 79094 >>Accept The Lessons of Ta'zo
    .target Owen Thadd
step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Orgrimmar,38.70,78.40
    >>Open |cRXP_PICK_Mural of Ta'zo|r. Loot |cRXP_LOOT_The Lessons of Ta'zo|r (The Lessons of Ta'zo)
    .complete 79094,1
step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,73.40,33.00
    >>Talk to |cRXP_FRIENDLY_Owen Thadd|r
    .turnin 79094 >>Turn in The Lessons of Ta'zo
    .target Owen Thadd
]])

-- Source: guides/horde/zones/17_25_Silverpine_Forest.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 16-20
<< Horde
#name 17-25 Silverpine Forest (H)
#displayname 17-25 Silverpine Forest
#next 27-30 Hillsbrad Foothills (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Silverpine Forest,44.20,39.81
    >>|cRXP_WARN_The quests in this guide are for level 17 and up. If you're lower, do another zone of your level first|r
    .xp 17
step
    .goto Silverpine Forest,44.20,39.81
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *A Husband's Revenge: level 17, from Raleigh Andrean in Undercity
    +On my way
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .accept 98299 >>Accept Stop the Spread
    .target Dalar Dawnweaver
    *Only if you have done Arugal's Folly (99, in the 11-15 guide)
    .isQuestTurnedIn 99
step
    .goto Silverpine Forest,43.98,40.93
    >>Talk to |cRXP_FRIENDLY_Shadow Priest Allister|r
    .accept 516 >>Accept Beren's Peril
    .target Shadow Priest Allister
step
    .goto Silverpine Forest,43.98,40.93
    >>Talk to |cRXP_FRIENDLY_Shadow Priest Allister|r
    .accept 95981 >>Accept Watching the Roads
    .target Shadow Priest Allister
    *Only if you have done Dalaran's Intentions (482, in the 11-15 guide)
    .isQuestTurnedIn 482
step
    .goto Silverpine Forest,44.52,43.02
    >>Talk to |cRXP_FRIENDLY_Tabitha Heartweaver|r
    .accept 92401 >>Accept A Frightened Request
    .target Tabitha Heartweaver
    *A Frightened Request: done inside Ruins of Lordaeron. Pick it up now, finish it with a group
step
    .goto Silverpine Forest,58.66,71.29
    >>Kill |cRXP_ENEMY_Ravenclaw Guardian|r (Beren's Peril)
    >>Kill |cRXP_ENEMY_Ravenclaw Drudger|r (Beren's Peril)
    .complete 516,2
    .complete 516,1
    .mob Ravenclaw Guardian
    .mob Ravenclaw Drudger
step
    .goto Silverpine Forest,64.56,75.45
    >>Kill |cRXP_ENEMY_Dalaran Wizard|r (Watching the Roads)
    .complete 95981,2
    .mob Dalaran Wizard
    .isOnQuest 95981
step
    .goto Silverpine Forest,61.92,77.05
    >>Kill |cRXP_ENEMY_Dalaran Watcher|r (Watching the Roads)
    .complete 95981,1
    .mob Dalaran Watcher
    .isOnQuest 95981
step
    .goto Silverpine Forest,46.08,85.63
    >>Kill |cRXP_ENEMY_Haggard Refugee|r (Stop the Spread)
    >>Kill |cRXP_ENEMY_Sickly Refugee|r (Stop the Spread)
    .complete 98299,1
    .complete 98299,2
    .mob Haggard Refugee
    .mob Sickly Refugee
    .isOnQuest 98299
step
    .goto Silverpine Forest,45.05,84.86
    >>Kill |cRXP_ENEMY_Valdred Moray|r. Loot |cRXP_LOOT_Valdred's Hands|r (A Husband's Revenge)
    *A Husband's Revenge: keep it, you turn it in when you go to Raleigh Andrean in Undercity
    .complete 530,1
    .mob Valdred Moray
    .isOnQuest 530
step
    .goto Silverpine Forest,43.98,40.93
    >>Talk to |cRXP_FRIENDLY_Shadow Priest Allister|r
    .turnin 516 >>Turn in Beren's Peril
    .target Shadow Priest Allister
step
    .goto Silverpine Forest,43.98,40.93
    >>Talk to |cRXP_FRIENDLY_Shadow Priest Allister|r
    .turnin 95981 >>Turn in Watching the Roads
    .target Shadow Priest Allister
    .isOnQuest 95981
step
    .goto Silverpine Forest,43.98,40.93
    >>Talk to |cRXP_FRIENDLY_Shadow Priest Allister|r
    .accept 480 >>Accept The Weaver
    .target Shadow Priest Allister
    *Only if you have done Ambermill Investigations (479, in the 11-15 guide)
    .isQuestTurnedIn 479
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .turnin 98299 >>Turn in Stop the Spread
    .target Dalar Dawnweaver
    .isOnQuest 98299
step
    .goto Silverpine Forest,63.50,63.20
    >>Click |cRXP_PICK_Dalaran Digest|r
    .accept 78127 >>Accept The Dalaran Digest
step
    .goto Silverpine Forest,63.50,63.20
    >>Open |cRXP_PICK_Dalaran Digest|r. Loot |cRXP_LOOT_The Dalaran Digest, Vol. 23|r (The Dalaran Digest)
    *The Dalaran Digest: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 78127,1
step
    .goto Silverpine Forest,63.40,64.27
    >>Kill |cRXP_ENEMY_Archmage Ataeric|r. Loot |cRXP_LOOT_Ataeric's Staff|r (The Weaver)
    .complete 480,1
    .mob Archmage Ataeric
    .isOnQuest 480
step
    .goto Silverpine Forest,43.98,40.93
    >>Talk to |cRXP_FRIENDLY_Shadow Priest Allister|r
    .turnin 480 >>Turn in The Weaver
    .target Shadow Priest Allister
    .isOnQuest 480
step
    .goto Silverpine Forest,43.40,41.20
    >>Click |cRXP_PICK_Arcane Secrets|r
    .accept 79096 >>Accept Ataeric: On Arcane Curiosities
step
    .goto Silverpine Forest,43.40,41.20
    >>Open |cRXP_PICK_Arcane Secrets|r. Loot |cRXP_LOOT_Ataeric: On Arcane Curiosities|r (Ataeric: On Arcane Curiosities)
    *Ataeric: On Arcane Curiosities: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 79096,1
step
    .goto Silverpine Forest,42.80,40.86
    >>Talk to |cRXP_FRIENDLY_Apothecary Renferrel|r
    .accept 493 >>Accept Journey to Hillsbrad Foothills (level 19)
    .target Apothecary Renferrel
    *Journey to Hillsbrad Foothills: keep it, you turn it in when you go to Apothecary Lydon in Hillsbrad Foothills
step
    .goto Silverpine Forest,43.42,40.86
    >>|cRXP_WARN_The next quests are for level 20 and up. If you're lower, do another zone of your level first|r
    .xp 20
step
    .goto Silverpine Forest,43.42,40.86
    >>Talk to |cRXP_FRIENDLY_High Executor Hadrec|r
    .accept 442 >>Accept Assault on Fenris Isle
    .target High Executor Hadrec
    *Only if you have done Report to Hadrec (448, in the 11-15 guide)
    .isQuestTurnedIn 448
step
    .goto Silverpine Forest,43.42,40.86
    >>Talk to |cRXP_FRIENDLY_High Executor Hadrec|r
    .accept 1098 >>Accept Deathstalkers in Shadowfang
    .target High Executor Hadrec
    *Deathstalkers in Shadowfang: keep it, you turn it in when you go to Deathstalker Vincent in Shadowfang Keep
    *Deathstalkers in Shadowfang: done inside Shadowfang Keep. Pick it up now, finish it with a group
step
    .goto Silverpine Forest,65.71,23.67
    >>Kill |cRXP_ENEMY_Thule Ravenclaw|r (elite, bring help). Loot |cRXP_LOOT_Thule's Head|r (Assault on Fenris Isle)
    .complete 442,1
    .mob Thule Ravenclaw
    .isOnQuest 442
step
    .goto Silverpine Forest,44.20,39.81
    >>Talk to |cRXP_FRIENDLY_Dalar Dawnweaver|r
    .accept 1014 >>Accept Arugal Must Die
    .target Dalar Dawnweaver
    *Arugal Must Die: done inside Shadowfang Keep. Pick it up now, finish it with a group
step
    .goto Silverpine Forest,43.42,40.86
    >>Talk to |cRXP_FRIENDLY_High Executor Hadrec|r
    .turnin 442 >>Turn in Assault on Fenris Isle
    .target High Executor Hadrec
    .isOnQuest 442
step
    .goto Silverpine Forest,58.66,71.29
    >>Kill |cRXP_ENEMY_Ravenclaw Guardian|r or |cRXP_ENEMY_Ravenclaw Drudger|r until you get |cRXP_LOOT_Note Scrap|r, then use it to start the quest
    .mob Ravenclaw Guardian
    .mob Ravenclaw Drudger
    .collect 271343,1,95884
    .use 271343
    .accept 95884 >>Accept The Offering Stone
step
    .goto Silverpine Forest,58.12,69.77
    >>You already carry |cRXP_LOOT_Note Scrap|r (The Offering Stone)
    *The arrow points to your next stop
    .complete 95884,1
step
    .goto Silverpine Forest,58.12,69.77
    >>Click |cRXP_PICK_Offering Stone|r
    .turnin 95884 >>Turn in The Offering Stone
    .accept 95883 >>Accept The Tortured Soul
step
    .goto Silverpine Forest,59.64,70.76
    >>Kill |cRXP_ENEMY_Ravenclaw Guardian|r or |cRXP_ENEMY_Ravenclaw Drudger|r. Loot |cRXP_LOOT_Tortured Soul|r (The Tortured Soul)
    .complete 95883,1
    .mob Ravenclaw Guardian
    .mob Ravenclaw Drudger
step
    .goto Silverpine Forest,58.12,69.77
    >>Click |cRXP_PICK_Offering Stone|r
    .turnin 95883 >>Turn in The Tortured Soul
    .accept 95885 >>Accept The Offering of Blood
step
    .goto Silverpine Forest,58.12,69.77
    >>Go to |cRXP_PICK_Offering Stone|r and do what the quest asks (The Offering of Blood)
    >>Go to |cRXP_PICK_Tortured Soul|r and do what the quest asks (The Offering of Blood)
    .complete 95885,1
    .complete 95885,2
    .use 210713
    .target Tortured Soul
step
    .goto Silverpine Forest,58.12,69.77
    >>Click |cRXP_PICK_Offering Stone|r
    .turnin 95885 >>Turn in The Offering of Blood
]])

-- Source: guides/horde/zones/19_20_Hillsbrad_Foothills.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 16-20
<< Horde
#name 19-20 Hillsbrad Foothills (H)
#displayname 19-20 Hillsbrad Foothills
#next 21-25 Hillsbrad Foothills (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Hillsbrad Foothills,20.79,47.40
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Journey to Tarren Mill: from Apothecary Zamah in Thunder Bluff
    +On my way
step
    .goto Hillsbrad Foothills,20.79,47.40
    >>Talk to |cRXP_FRIENDLY_Deathstalker Lesh|r
    .accept 494 >>Accept Time To Strike
    .target Deathstalker Lesh
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .turnin -493,1 >>Turn in Journey to Hillsbrad Foothills if you have it
    .turnin -1065,1 >>Turn in Journey to Tarren Mill if you have it
    .accept 496 >>Accept Elixir of Suffering
    .target Apothecary Lydon
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .accept 1066 >>Accept Blood of Innocents
    .target Apothecary Lydon
    *Only if you have done Journey to Tarren Mill (1065, starts in Thunder Bluff)
    .isQuestTurnedIn 1065
step
    .goto Hillsbrad Foothills,62.57,20.67
    >>Click |cRXP_PICK_WANTED|r
    .accept 549 >>Accept WANTED: Syndicate Personnel
step
    .goto Hillsbrad Foothills,63.24,20.66
    >>Talk to |cRXP_FRIENDLY_Krusk|r
    .accept 498 >>Accept The Rescue
    .target Krusk
step
    .goto Hillsbrad Foothills,79.79,39.65
    >>Go to |cRXP_PICK_Locked ball and chain|r and do what the quest asks (The Rescue)
    .complete 498,2
step
    .goto Hillsbrad Foothills,79.61,41.71
    >>Kill |cRXP_ENEMY_Syndicate Shadow Mage|r. Loot |cRXP_LOOT_Vial of Innocent Blood|r (Blood of Innocents)
    .complete 1066,1
    .mob Syndicate Shadow Mage
    .isOnQuest 1066
step
    .goto Hillsbrad Foothills,79.71,43.17
    >>Kill |cRXP_ENEMY_Syndicate Watchman|r (WANTED: Syndicate Personnel)
    >>Kill |cRXP_ENEMY_Syndicate Rogue|r (WANTED: Syndicate Personnel)
    .complete 549,2
    .complete 549,1
    .mob Syndicate Watchman
    .mob Syndicate Rogue
step
    .goto Hillsbrad Foothills,75.33,41.50
    >>Go to |cRXP_PICK_Locked ball and chain|r and do what the quest asks (The Rescue)
    .complete 498,1
step
    .goto Hillsbrad Foothills,65.01,51.83
    >>Kill |cRXP_ENEMY_Giant Moss Creeper|r or |cRXP_ENEMY_Elder Moss Creeper|r. Loot |cRXP_LOOT_Creeper Ichor|r (Elixir of Suffering)
    .complete 496,2
    .mob Giant Moss Creeper
    .mob Elder Moss Creeper
step
    .goto Hillsbrad Foothills,64.35,33.97
    >>Kill |cRXP_ENEMY_Gray Bear|r or |cRXP_ENEMY_Vicious Gray Bear|r. Loot |cRXP_LOOT_Gray Bear Tongue|r (Elixir of Suffering)
    .complete 496,1
    .mob Gray Bear
    .mob Vicious Gray Bear
step
    .goto Hillsbrad Foothills,63.24,20.66
    >>Talk to |cRXP_FRIENDLY_Krusk|r
    .turnin 498 >>Turn in The Rescue
    .target Krusk
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>Talk to |cRXP_FRIENDLY_High Executor Darthalia|r
    .turnin 494 >>Turn in Time To Strike
    .turnin 549 >>Turn in WANTED: Syndicate Personnel
    .target High Executor Darthalia
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .turnin 1066 >>Turn in Blood of Innocents
    .target Apothecary Lydon
    .isOnQuest 1066
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .accept 1067 >>Accept Return to Thunder Bluff
    .target Apothecary Lydon
    *Return to Thunder Bluff: keep it, you turn it in when you go to Apothecary Zamah in Thunder Bluff
    .isQuestTurnedIn 1066
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .turnin 496 >>Turn in Elixir of Suffering
    .accept 499 >>Accept Elixir of Suffering
    .target Apothecary Lydon
step
    .goto Hillsbrad Foothills,61.55,19.14
    >>Talk to |cRXP_FRIENDLY_Umpi|r
    .turnin 499 >>Turn in Elixir of Suffering
    .target Umpi
]])

-- Source: guides/horde/zones/21_25_Hillsbrad_Foothills.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 21-25
<< Horde
#name 21-25 Hillsbrad Foothills (H)
#displayname 21-25 Hillsbrad Foothills
#next 27-30 Hillsbrad Foothills (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>|cRXP_WARN_The quests in this guide are for level 21 and up. If you're lower, do another zone of your level first|r
    .xp 21
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>Talk to |cRXP_FRIENDLY_High Executor Darthalia|r
    .accept 527 >>Accept Battle of Hillsbrad
    .target High Executor Darthalia
step
    .goto Hillsbrad Foothills,36.40,39.40
    >>Kill |cRXP_ENEMY_Farmer Getz|r (Battle of Hillsbrad)
    >>Kill |cRXP_ENEMY_Hillsbrad Farmhand|r (Battle of Hillsbrad)
    .complete 527,4
    .complete 527,2
    .mob Farmer Getz
    .mob Hillsbrad Farmhand
step
    .goto Hillsbrad Foothills,33.88,42.42
    >>Kill |cRXP_ENEMY_Hillsbrad Farmer|r (Battle of Hillsbrad)
    .complete 527,1
    .mob Hillsbrad Farmer
step
    .goto Hillsbrad Foothills,33.22,34.76
    >>Kill |cRXP_ENEMY_Farmer Ray|r (Battle of Hillsbrad)
    .complete 527,3
    .mob Farmer Ray
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .accept 501 >>Accept Elixir of Pain
    .target Apothecary Lydon
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>Talk to |cRXP_FRIENDLY_High Executor Darthalia|r
    .turnin 527 >>Turn in Battle of Hillsbrad
    .accept 528 >>Accept Battle of Hillsbrad
    .target High Executor Darthalia
step
    .goto Hillsbrad Foothills,39.76,40.56
    >>Kill |cRXP_ENEMY_Starving Mountain Lion|r. Loot |cRXP_LOOT_Mountain Lion Blood|r (Elixir of Pain)
    .complete 501,1
    .mob Starving Mountain Lion
step
    .goto Hillsbrad Foothills,34.76,46.11
    >>Kill |cRXP_ENEMY_Hillsbrad Peasant|r (Battle of Hillsbrad)
    .complete 528,1
    .mob Hillsbrad Peasant
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>Talk to |cRXP_FRIENDLY_High Executor Darthalia|r
    .turnin 528 >>Turn in Battle of Hillsbrad
    .accept 529 >>Accept Battle of Hillsbrad
    .accept 98094 >>Accept Scout Support
    .target High Executor Darthalia
step
    .goto Hillsbrad Foothills,62.11,19.70
    >>Talk to |cRXP_FRIENDLY_Deathguard Samsa|r
    .accept 546 >>Accept Souvenirs of Death
    .target Deathguard Samsa
step
    .goto Hillsbrad Foothills,33.88,42.42
    >>Kill |cRXP_ENEMY_Hillsbrad Peasant|r, |cRXP_ENEMY_Hillsbrad Footman|r or |cRXP_ENEMY_Hillsbrad Farmhand|r. Loot |cRXP_LOOT_Hillsbrad Human Skull|r (Souvenirs of Death)
    >>Kill |cRXP_ENEMY_Blacksmith Verringtan|r (Battle of Hillsbrad)
    >>Open |cRXP_PICK_Shipment of Iron|r. Loot |cRXP_LOOT_Shipment of Iron|r (Battle of Hillsbrad)
    *Battle of Hillsbrad has more parts after this
    .complete 546,1
    .mob Hillsbrad Peasant
    .mob Hillsbrad Footman
    .mob Hillsbrad Farmhand
    .mob Blacksmith Verringtan
step
    .goto Hillsbrad Foothills,31.96,45.83
    >>Kill |cRXP_ENEMY_Hillsbrad Apprentice Blacksmith|r (Battle of Hillsbrad)
    .complete 529,1
    .complete 529,2
    .complete 529,3
    .mob Hillsbrad Apprentice Blacksmith
step
    .goto Hillsbrad Foothills,64.00,53.82
    >>Talk to |cRXP_FRIENDLY_Deathstalker Masoj|r
    .turnin 98094 >>Turn in Scout Support
    .accept 98095 >>Accept Valuable Vantages
    .target Deathstalker Masoj
step
    .goto Hillsbrad Foothills,74.24,73.36
    >>Do what the quest log asks here (Valuable Vantages)
    .complete 98095,3
    .use 279395
step
    .goto Hillsbrad Foothills,71.52,30.38
    >>Do what the quest log asks here (Valuable Vantages)
    .complete 98095,2
    .use 279395
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>Talk to |cRXP_FRIENDLY_High Executor Darthalia|r
    .turnin 529 >>Turn in Battle of Hillsbrad
    .accept 532 >>Accept Battle of Hillsbrad
    .target High Executor Darthalia
step
    .goto Hillsbrad Foothills,62.11,19.70
    >>Talk to |cRXP_FRIENDLY_Deathguard Samsa|r
    .turnin 546 >>Turn in Souvenirs of Death
    .target Deathguard Samsa
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .turnin 501 >>Turn in Elixir of Pain
    .accept 502 >>Accept Elixir of Pain
    .target Apothecary Lydon
step
    .goto Alterac Mountains,38.58,95.09
    >>Do what the quest log asks here (Valuable Vantages)
    .complete 98095,1
    .use 279395
step
    .goto Hillsbrad Foothills,32.66,35.32
    >>Talk to |cRXP_FRIENDLY_Stanley|r
    .turnin 502 >>Turn in Elixir of Pain
    .target Stanley
step
    .goto Hillsbrad Foothills,29.52,41.53
    >>Open |cRXP_PICK_Hillsbrad Town Registry|r. Loot |cRXP_LOOT_Hillsbrad Town Registry|r (Battle of Hillsbrad)
    >>Kill |cRXP_ENEMY_Magistrate Burnside|r (Battle of Hillsbrad)
    >>Go to |cRXP_PICK_Hillsbrad Proclamation|r and do what the quest asks (Battle of Hillsbrad)
    >>Kill |cRXP_ENEMY_Hillsbrad Councilman|r (Battle of Hillsbrad)
    .complete 532,1
    .complete 532,2
    .complete 532,3
    .complete 532,4
    .mob Magistrate Burnside
    .mob Hillsbrad Councilman
step
    .goto Hillsbrad Foothills,64.00,53.82
    >>Talk to |cRXP_FRIENDLY_Deathstalker Masoj|r
    .turnin 98095 >>Turn in Valuable Vantages
    .target Deathstalker Masoj
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>Talk to |cRXP_FRIENDLY_High Executor Darthalia|r
    .turnin 532 >>Turn in Battle of Hillsbrad
    .target High Executor Darthalia
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>|cRXP_WARN_The next quests are for level 25 and up. If you're lower, do another zone of your level first|r
    .xp 25
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>Talk to |cRXP_FRIENDLY_High Executor Darthalia|r
    .accept 539 >>Accept Battle of Hillsbrad
    .target High Executor Darthalia
step
    .goto Hillsbrad Foothills,62.51,19.73
    >>Click |cRXP_PICK_Dangerous!|r
    .accept 567 >>Accept Dangerous!
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .accept 509 >>Accept Elixir of Agony
    .target Apothecary Lydon
step
    .goto Hillsbrad Foothills,32.62,39.79
    >>Kill |cRXP_ENEMY_Citizen Wilkes|r (Dangerous!)
    .complete 567,2
    .mob Citizen Wilkes
step
    .goto Hillsbrad Foothills,29.51,42.41
    >>Kill |cRXP_ENEMY_Clerk Horrace Whitesteed|r (Dangerous!)
    .complete 567,1
    .mob Clerk Horrace Whitesteed
step
    .goto Hillsbrad Foothills,29.67,54.99
    >>Kill |cRXP_ENEMY_Hillsbrad Miner|r (Battle of Hillsbrad)
    >>Kill |cRXP_ENEMY_Foreman Bonds|r (Battle of Hillsbrad)
    >>Kill |cRXP_ENEMY_Miner Hackett|r (Dangerous!)
    .complete 539,2
    .complete 539,1
    .complete 567,3
    .mob Hillsbrad Miner
    .mob Foreman Bonds
    .mob Miner Hackett
step
    .goto Hillsbrad Foothills,35.88,46.57
    >>Kill |cRXP_ENEMY_Farmer Kalaba|r (Dangerous!)
    .complete 567,4
    .mob Farmer Kalaba
step
    .goto Hillsbrad Foothills,64.56,61.25
    >>Open |cRXP_PICK_Mudsnout Blossom|r. Loot |cRXP_LOOT_Mudsnout Blossoms|r (Elixir of Agony)
    .complete 509,1
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>Talk to |cRXP_FRIENDLY_High Executor Darthalia|r
    .turnin 567 >>Turn in Dangerous!
    .turnin 539 >>Turn in Battle of Hillsbrad
    .target High Executor Darthalia
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .turnin 509 >>Turn in Elixir of Agony
    .accept 513 >>Accept Elixir of Agony
    .target Apothecary Lydon
    *Elixir of Agony: keep it, you turn it in when you go to Master Apothecary Faranell in Undercity
]])

-- Source: guides/horde/zones/21_25_Stonetalon_Mountains.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 21-25
<< Horde
#name 21-25 Stonetalon Mountains (H)
#displayname 21-25 Stonetalon Mountains
#next 26-30 Stonetalon Mountains (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Stonetalon Mountains,74.54,97.94
    >>|cRXP_WARN_The quests in this guide are for level 21 and up. If you're lower, do another zone of your level first|r
    .xp 21
step
    .goto Stonetalon Mountains,74.54,97.94
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Pigments for Paints: level 23, from Tah Winterhoof in Thunder Bluff
    *Stepping Stones: from Nailed Plank in Westfall
    *Further Instructions: from Sputtervalve in The Barrens
    +On my way
step
    .goto Stonetalon Mountains,74.54,97.94
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Jin'Zil|r
    .turnin -1060,1 >>Turn in Letter to Jin'Zil if you have it
    .accept 1058 >>Accept Jin'Zil's Forest Magic
    .target Witch Doctor Jin'Zil
step
    .goto Stonetalon Mountains,58.99,62.60
    >>Talk to |cRXP_FRIENDLY_Ziz Fizziks|r
    .turnin -1095,1 >>Turn in Further Instructions if you have it
    .target Ziz Fizziks
    .isOnQuest 1095
step
    .goto Stonetalon Mountains,58.99,62.60
    >>Talk to |cRXP_FRIENDLY_Ziz Fizziks|r
    .accept 1096 >>Accept Gerenzo Wrenchwhistle
    .target Ziz Fizziks
    *Only if you have done Further Instructions (1095, starts in The Barrens)
    .isQuestTurnedIn 1095
step
    .goto Stonetalon Mountains,47.36,64.25
    >>Talk to |cRXP_FRIENDLY_Tsunaman|r
    .accept 6393 >>Accept Elemental War
    .target Tsunaman
step
    .goto Stonetalon Mountains,47.20,61.16
    >>Talk to |cRXP_FRIENDLY_Maggran Earthbinder|r
    .accept 6282 >>Accept Harpies Threaten
    .accept 5881 >>Accept Calling in the Reserves (level 23)
    .accept 86576 >>Accept Bloodfury Trinkets
    .target Maggran Earthbinder
    *Calling in the Reserves: keep it, you turn it in when you go to Grish Longrunner in Thousand Needles
step
    .goto Stonetalon Mountains,47.46,58.38
    >>Talk to |cRXP_FRIENDLY_Tammra Windfield|r
    .accept 6381 >>Accept New Life
    .target Tammra Windfield
    *Only if you have done Cycle of Rebirth (6301, in the 15-20 guide)
    .isQuestTurnedIn 6301
step
    .goto Stonetalon Mountains,40.75,52.57
    >>Click |cRXP_PICK_Pocket Litter|r
    .turnin -79192,1 >>Turn in Stepping Stones if you have it
    .isOnQuest 79192
step
    .goto Stonetalon Mountains,40.75,52.57
    >>Click |cRXP_PICK_Pocket Litter|r
    .accept 79980 >>Accept Scramble
    *Only if you have done Stepping Stones (79192, starts in Westfall)
    .isQuestTurnedIn 79192
step
    .goto Stonetalon Mountains,39.62,49.82
    >>Click |cRXP_PICK_Mound of Dirt|r
    .turnin 79980 >>Turn in Scramble
    .isOnQuest 79980
step
    .goto Stonetalon Mountains,30.80,61.32
    >>Kill |cRXP_ENEMY_Bloodfury Ambusher|r (Harpies Threaten)
    .complete 6282,2
    .mob Bloodfury Ambusher
step
    .goto Stonetalon Mountains,32.84,64.18
    >>Kill |cRXP_ENEMY_Bloodfury Harpy|r (Harpies Threaten)
    >>Kill |cRXP_ENEMY_Bloodfury Windcaller|r, |cRXP_ENEMY_Bloodfury Harpy|r or |cRXP_ENEMY_Bloodfury Ambusher|r. Loot |cRXP_LOOT_Glittering Sunstone|r (Bloodfury Trinkets)
    .complete 6282,1
    .complete 86576,1
    .mob Bloodfury Harpy
    .mob Bloodfury Windcaller
    .mob Bloodfury Ambusher
step
    .goto Stonetalon Mountains,33.61,68.96
    >>Go to |cRXP_PICK_Gaea Dirt Mound|r and do what the quest asks (New Life)
    .complete 6381,1
    .use 16208
    .isOnQuest 6381
step
    .goto Stonetalon Mountains,32.64,73.51
    >>Kill |cRXP_ENEMY_Burning Destroyer|r. Loot |cRXP_LOOT_Incendrites|r (Elemental War)
    .complete 6393,1
    .mob Burning Destroyer
step
    .goto Stonetalon Mountains,35.33,67.64
    >>Kill |cRXP_ENEMY_Bloodfury Roguefeather|r (Harpies Threaten)
    .complete 6282,4
    .mob Bloodfury Roguefeather
step
    .goto Stonetalon Mountains,36.98,69.00
    >>Kill |cRXP_ENEMY_Bloodfury Slayer|r (Harpies Threaten)
    .complete 6282,3
    .mob Bloodfury Slayer
step
    .goto Stonetalon Mountains,45.94,60.42
    >>Talk to |cRXP_FRIENDLY_Braelyn Firehand|r
    .accept 1087 >>Accept Cenarius' Legacy
    .target Braelyn Firehand
step
    .goto Stonetalon Mountains,47.20,61.16
    >>Talk to |cRXP_FRIENDLY_Maggran Earthbinder|r
    .turnin 6282 >>Turn in Harpies Threaten
    .accept 6283 >>Accept Bloodfury Bloodline
    .target Maggran Earthbinder
step
    .goto Stonetalon Mountains,47.46,58.38
    >>Talk to |cRXP_FRIENDLY_Tammra Windfield|r
    .turnin 6381 >>Turn in New Life
    .target Tammra Windfield
    .isOnQuest 6381
step
    .goto Stonetalon Mountains,63.37,39.70
    >>Kill |cRXP_ENEMY_Gerenzo Wrenchwhistle|r. Loot |cRXP_LOOT_Gerenzo's Mechanical Arm|r (Gerenzo Wrenchwhistle)
    .complete 1096,1
    .mob Gerenzo Wrenchwhistle
    .isOnQuest 1096
step
    .goto Stonetalon Mountains,47.79,40.17
    >>Open |cRXP_PICK_Mirkweed|r or |cRXP_PICK_Dried Mirkweed Pile|r. Loot |cRXP_LOOT_Mirkweed Pods|r (Pigments for Paints)
    *Pigments for Paints: keep it, you turn it in when you go to Tah Winterhoof in Thunder Bluff
    .complete 97538,1
    .isOnQuest 97538
step
    .goto Stonetalon Mountains,44.86,22.56
    >>Kill |cRXP_ENEMY_Antlered Courser|r. Loot |cRXP_LOOT_Courser Eye|r (Jin'Zil's Forest Magic)
    .complete 1058,3
    .mob Antlered Courser
step
    .goto Stonetalon Mountains,35.96,14.57
    >>Kill |cRXP_ENEMY_Cenarion Botanist|r (Cenarius' Legacy)
    >>Kill |cRXP_ENEMY_Daughter of Cenarius|r (Cenarius' Legacy)
    >>Kill |cRXP_ENEMY_Son of Cenarius|r (Cenarius' Legacy)
    .complete 1087,3
    .complete 1087,2
    .complete 1087,1
    .mob Cenarion Botanist
    .mob Daughter of Cenarius
    .mob Son of Cenarius
step
    .goto Stonetalon Mountains,32.17,10.36
    >>Kill |cRXP_ENEMY_Twilight Runner|r. Loot |cRXP_LOOT_Twilight Whisker|r (Jin'Zil's Forest Magic)
    .complete 1058,2
    .mob Twilight Runner
step
    .goto Stonetalon Mountains,33.13,13.21
    >>Kill |cRXP_ENEMY_Wily Fey Dragon|r. Loot |cRXP_LOOT_Fey Dragon Scale|r (Jin'Zil's Forest Magic)
    .complete 1058,4
    .mob Wily Fey Dragon
step
    .goto Stonetalon Mountains,35.71,18.34
    >>Kill |cRXP_ENEMY_Sap Beast|r. Loot |cRXP_LOOT_Stonetalon Sap|r (Jin'Zil's Forest Magic)
    .complete 1058,1
    .mob Sap Beast
step
    .goto Stonetalon Mountains,30.75,61.91
    >>Kill |cRXP_ENEMY_Bloodfury Ripper|r (elite, bring help). Loot |cRXP_LOOT_Bloodfury Ripper's Remains|r (Bloodfury Bloodline)
    .complete 6283,1
    .mob Bloodfury Ripper
step
    .goto Stonetalon Mountains,45.94,60.42
    >>Talk to |cRXP_FRIENDLY_Braelyn Firehand|r
    .turnin 1087 >>Turn in Cenarius' Legacy
    .target Braelyn Firehand
step
    .goto Stonetalon Mountains,47.20,61.16
    >>Talk to |cRXP_FRIENDLY_Maggran Earthbinder|r
    .turnin 6283 >>Turn in Bloodfury Bloodline
    .target Maggran Earthbinder
step
    .goto Stonetalon Mountains,47.22,64.04
    >>Talk to |cRXP_FRIENDLY_Mor'rogal|r
    .turnin 86576 >>Turn in Bloodfury Trinkets
    .target Mor'rogal
step
    .goto Stonetalon Mountains,47.36,64.25
    >>Talk to |cRXP_FRIENDLY_Tsunaman|r
    .turnin 6393 >>Turn in Elemental War
    .target Tsunaman
step
    .goto Stonetalon Mountains,58.99,62.60
    >>Talk to |cRXP_FRIENDLY_Ziz Fizziks|r
    .turnin 1096 >>Turn in Gerenzo Wrenchwhistle
    .target Ziz Fizziks
    .isOnQuest 1096
step
    .goto Stonetalon Mountains,74.54,97.94
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Jin'Zil|r
    .turnin 1058 >>Turn in Jin'Zil's Forest Magic
    .target Witch Doctor Jin'Zil
]])

-- Source: guides/horde/zones/21_25_The_Barrens.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 21-25
<< Horde
#name 21-25 The Barrens (H)
#displayname 21-25 The Barrens
#next 26-35 The Barrens (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto The Barrens,44.81,74.93
    >>|cRXP_WARN_The quests in this guide are for level 21 and up. If you're lower, do another zone of your level first|r
    .xp 21
step
    .goto The Barrens,44.81,74.93
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Further Instructions: from Ziz Fizziks in Stonetalon Mountains
    +On my way
step
    .goto The Barrens,44.81,74.93
    >>Kill |cRXP_ENEMY_Washte Pawne|r until you get |cRXP_LOOT_Washte Pawne's Feather|r, then use it to start the quest
    .mob Washte Pawne
    .collect 5103,1,885
    .use 5103
    .accept 885 >>Accept Washte Pawne
step
    .goto The Barrens,42.00,70.00
    >>Kill |cRXP_ENEMY_Silithid Harvester|r until you get |cRXP_LOOT_Harvester's Head|r, then use it to start the quest
    .mob Silithid Harvester
    .collect 5138,1,897
    .use 5138
    .accept 897 >>Accept The Harvester
step
    .goto The Barrens,44.20,62.00
    >>Kill |cRXP_ENEMY_Owatanka|r until you get |cRXP_LOOT_Owatanka's Tailspike|r, then use it to start the quest
    .mob Owatanka
    .collect 5102,1,884
    .use 5102
    .accept 884 >>Accept Owatanka
step
    .goto The Barrens,44.55,59.26
    >>Talk to |cRXP_FRIENDLY_Mangletooth|r
    .accept 879 >>Accept Betrayal from Within
    .target Mangletooth
    *Only if you have done Blood Shards of Agamaggan (5052, in the 16-20 guide)
    .isQuestTurnedIn 5052
step
    .goto The Barrens,45.10,57.68
    >>Talk to |cRXP_FRIENDLY_Tatternack Steelforge|r
    .accept 893 >>Accept Weapons of Choice
    .target Tatternack Steelforge
step
    .goto The Barrens,44.86,59.14
    >>Talk to |cRXP_FRIENDLY_Jorn Skyseer|r
    .accept 874 >>Accept Mahren Skyseer
    .target Jorn Skyseer
    *Only if you have done Cry of the Thunderhawk (913, in the 16-20 guide)
    .isQuestTurnedIn 913
step
    .goto The Barrens,44.86,59.14
    >>Talk to |cRXP_FRIENDLY_Jorn Skyseer|r
    .turnin 884 >>Turn in Owatanka
    .turnin 885 >>Turn in Washte Pawne
    .turnin 897 >>Turn in The Harvester
    .target Jorn Skyseer
step
    .goto The Barrens,46.00,70.00
    >>Kill |cRXP_ENEMY_Aean Swiftriver|r (elite, bring help) until you get |cRXP_LOOT_Runed Scroll|r, then use it to start the quest
    .mob Aean Swiftriver
    .collect 10621,1,3513
    .use 10621
    .accept 3513 >>Accept The Runed Scroll
step
    .goto The Barrens,45.89,77.00
    >>Talk to |cRXP_FRIENDLY_Gann Stonespire|r
    .accept 846 >>Accept Revenge of Gann
    .target Gann Stonespire
    *Only if you have done Gann's Reclamation (843, in the 16-20 guide)
    .isQuestTurnedIn 843
step
    .goto The Barrens,49.18,84.13
    >>Kill |cRXP_ENEMY_Bael'dun Soldier|r, |cRXP_ENEMY_Bael'dun Rifleman|r or |cRXP_ENEMY_Bael'dun Officer|r. Loot |cRXP_LOOT_Nitroglycerin|r (Revenge of Gann)
    >>Kill |cRXP_ENEMY_Bael'dun Soldier|r, |cRXP_ENEMY_Bael'dun Rifleman|r or |cRXP_ENEMY_Bael'dun Officer|r. Loot |cRXP_LOOT_Wood Pulp|r (Revenge of Gann)
    >>Kill |cRXP_ENEMY_Bael'dun Soldier|r, |cRXP_ENEMY_Bael'dun Rifleman|r or |cRXP_ENEMY_Bael'dun Officer|r. Loot |cRXP_LOOT_Sodium Nitrate|r (Revenge of Gann)
    .complete 846,1
    .complete 846,2
    .complete 846,3
    .mob Bael'dun Soldier
    .mob Bael'dun Rifleman
    .mob Bael'dun Officer
    .isOnQuest 846
step
    .goto The Barrens,45.89,77.00
    >>Talk to |cRXP_FRIENDLY_Gann Stonespire|r
    .turnin 846 >>Turn in Revenge of Gann
    .target Gann Stonespire
    .isOnQuest 846
step
    .goto The Barrens,45.89,77.00
    >>Talk to |cRXP_FRIENDLY_Gann Stonespire|r
    .accept 849 >>Accept Revenge of Gann
    .target Gann Stonespire
    .isQuestTurnedIn 846
step
    .goto The Barrens,41.16,79.86
    >>Kill |cRXP_ENEMY_Razormane Warfrenzy|r. Loot |cRXP_LOOT_Razormane War Shield|r (Weapons of Choice)
    .complete 893,3
    .mob Razormane Warfrenzy
step
    .goto The Barrens,40.15,80.54
    >>Kill |cRXP_ENEMY_Lok Orcbane|r. Loot |cRXP_LOOT_Lok's Skull|r (Betrayal from Within)
    .complete 879,3
    .mob Lok Orcbane
    .isOnQuest 879
step
    .goto The Barrens,41.53,80.84
    >>Kill |cRXP_ENEMY_Razormane Seer|r. Loot |cRXP_LOOT_Charred Razormane Wand|r (Weapons of Choice)
    .complete 893,2
    .mob Razormane Seer
step
    .goto The Barrens,43.80,82.33
    >>Kill |cRXP_ENEMY_Razormane Stalker|r or |cRXP_ENEMY_Razormane Pathfinder|r. Loot |cRXP_LOOT_Razormane Backstabber|r (Weapons of Choice)
    .complete 893,1
    .mob Razormane Stalker
    .mob Razormane Pathfinder
step
    .goto The Barrens,43.75,83.26
    >>Kill |cRXP_ENEMY_Nak|r. Loot |cRXP_LOOT_Nak's Skull|r (Betrayal from Within)
    .complete 879,2
    .mob Nak
    .isOnQuest 879
step
    .goto The Barrens,46.97,85.63
    >>Go to |cRXP_PICK_Bael Modan Flying Machine|r and do what the quest asks (Revenge of Gann)
    .complete 849,1
    .use 5021
    .isOnQuest 849
step
    .goto The Barrens,45.12,80.07
    >>Kill |cRXP_ENEMY_Kuz|r. Loot |cRXP_LOOT_Kuz's Skull|r (Betrayal from Within)
    .complete 879,1
    .mob Kuz
    .isOnQuest 879
step
    .goto The Barrens,45.89,77.00
    >>Talk to |cRXP_FRIENDLY_Gann Stonespire|r
    .turnin 849 >>Turn in Revenge of Gann
    .target Gann Stonespire
    .isOnQuest 849
step
    .goto The Barrens,44.55,59.26
    >>Talk to |cRXP_FRIENDLY_Mangletooth|r
    .turnin 879 >>Turn in Betrayal from Within
    .target Mangletooth
    .isOnQuest 879
step
    .goto The Barrens,44.55,59.26
    >>Talk to |cRXP_FRIENDLY_Mangletooth|r
    .accept 906 >>Accept Betrayal from Within
    .target Mangletooth
    .isQuestTurnedIn 879
step
    .goto The Barrens,45.10,57.68
    >>Talk to |cRXP_FRIENDLY_Tatternack Steelforge|r
    .turnin 893 >>Turn in Weapons of Choice
    .target Tatternack Steelforge
step
    .goto The Barrens,48.18,32.78
    >>Talk to |cRXP_FRIENDLY_Falla Sagewind|r
    .turnin -6981,1 >>Turn in The Glowing Shard if you have it
    .target Falla Sagewind
    .isOnQuest 6981
step
    .goto The Barrens,48.18,32.78
    >>Talk to |cRXP_FRIENDLY_Falla Sagewind|r
    .accept 3369 >>Accept In Nightmares
    .target Falla Sagewind
    *In Nightmares: keep it, you turn it in when you go to Arch Druid Hamuul Runetotem in Thunder Bluff
    *Only if you have done The Glowing Shard (6981)
    .isQuestTurnedIn 6981
step
    .goto The Barrens,51.50,30.87
    >>Talk to |cRXP_FRIENDLY_Thork|r
    .turnin 906 >>Turn in Betrayal from Within
    .target Thork
    .isOnQuest 906
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .accept 1221 >>Accept Blueleaf Tubers
    .target Mebok Mizzyrix
    *Blueleaf Tubers: done inside Razorfen Kraul. Pick it up now, finish it with a group
step
    .goto The Barrens,62.98,37.22
    >>Talk to |cRXP_FRIENDLY_Sputtervalve|r
    .turnin -1094,1 >>Turn in Further Instructions if you have it
    .target Sputtervalve
    .isOnQuest 1094
step
    .goto The Barrens,62.98,37.22
    >>Talk to |cRXP_FRIENDLY_Sputtervalve|r
    .accept 1095 >>Accept Further Instructions
    .target Sputtervalve
    *Further Instructions: keep it, you turn it in when you go to Ziz Fizziks in Stonetalon Mountains
    *Only if you have done Further Instructions (1094, starts in Stonetalon Mountains)
    .isQuestTurnedIn 1094
step
    .goto The Barrens,65.84,43.86
    >>Talk to |cRXP_FRIENDLY_Mahren Skyseer|r
    .turnin 874 >>Turn in Mahren Skyseer
    .target Mahren Skyseer
    .isOnQuest 874
step
    .goto The Barrens,65.84,43.86
    >>Talk to |cRXP_FRIENDLY_Mahren Skyseer|r
    .accept 873 >>Accept Isha Awak
    .target Mahren Skyseer
    .isQuestTurnedIn 874
step
    .goto The Barrens,65.49,47.18
    >>Kill |cRXP_ENEMY_Isha Awak|r. Loot |cRXP_LOOT_Heart of Isha Awak|r (Isha Awak)
    .complete 873,1
    .mob Isha Awak
    .isOnQuest 873
step
    .goto The Barrens,65.84,43.86
    >>Talk to |cRXP_FRIENDLY_Mahren Skyseer|r
    .turnin 873 >>Turn in Isha Awak
    .target Mahren Skyseer
    .isOnQuest 873
step
    .goto The Barrens,48.12,5.42
    >>Talk to |cRXP_FRIENDLY_Kadrak|r
    .turnin 3513 >>Turn in The Runed Scroll
    .target Kadrak
]])

-- Source: guides/horde/zones/21_30_Ashenvale.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 21-25
<< Horde
#name 21-30 Ashenvale (H)
#displayname 21-30 Ashenvale
#next 28-30 Desolace (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Ashenvale,71.11,68.12
    >>|cRXP_WARN_The quests in this guide are for level 21 and up. If you're lower, do another zone of your level first|r
    .xp 21
step
    .goto Ashenvale,71.11,68.12
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Sacred Flame: level 22, from Zangen Stonehoof in Thunder Bluff
    *Test of Lore: level 27, from Braug Dimspirit in Stonetalon Mountains
    +On my way
step
    .goto Ashenvale,71.11,68.12
    >>Talk to |cRXP_FRIENDLY_Kuray'bin|r
    .accept 6503 >>Accept Ashenvale Outrunners
    .target Kuray'bin
step
    .goto Ashenvale,71.40,67.63
    >>Talk to |cRXP_FRIENDLY_Locke Okarr|r
    .accept 6571 >>Accept Warsong Supplies (level 22)
    .target Locke Okarr
step
    .goto Ashenvale,73.06,61.48
    >>Talk to |cRXP_FRIENDLY_Pixel|r
    .accept 6441 >>Accept Satyr Horns
    .target Pixel
step
    .goto Ashenvale,73.06,61.48
    >>Get |cRXP_LOOT_Warsong Saw Blades|r from |cRXP_FRIENDLY_Pixel|r. In return, bring |cRXP_LOOT_Deadly Blunderbuss|r: from the auction house, a vendor or a profession (Warsong Supplies)
    .complete 6571,1
    .target Pixel
step
    .goto Ashenvale,73.67,60.00
    >>Talk to |cRXP_FRIENDLY_Mastok Wrilehiss|r
    .accept 25 >>Accept Stonetalon Standstill (level 23)
    .target Mastok Wrilehiss
step
    .goto Ashenvale,74.98,70.06
    >>Kill |cRXP_ENEMY_Sharptalon|r until you get |cRXP_LOOT_Sharptalon's Claw|r, then use it to start the quest
    .mob Sharptalon
    .collect 16305,1,2
    .use 16305
    .accept 2 >>Accept Sharptalon's Claw
    *Only if you have done The Ashenvale Hunt (6383, in the 16-20 guide)
    .isQuestTurnedIn 6383
step
    .goto Ashenvale,75.57,74.37
    >>Open |cRXP_PICK_The Legacy of the Aspects|r. Loot |cRXP_LOOT_Legacy of the Aspects|r (Test of Lore)
    *Test of Lore: keep it, you turn it in when you go to Braug Dimspirit in Stonetalon Mountains
    .complete 1154,1
    .isOnQuest 1154
step
    .goto Ashenvale,73.64,70.79
    >>Kill |cRXP_ENEMY_Ashenvale Outrunner|r (Ashenvale Outrunners)
    .complete 6503,1
    .mob Ashenvale Outrunner
step
    .goto Ashenvale,70.01,71.16
    >>Talk to |cRXP_FRIENDLY_Gurda Ragescar|r
    .accept 6504 >>Accept The Lost Pages (level 23)
    .target Gurda Ragescar
step
    .goto Ashenvale,70.01,71.16
    >>Get |cRXP_LOOT_Shredder Operating Manual - Chapter 3|r. Check the quest log for where (The Lost Pages)
    >>Get |cRXP_LOOT_Shredder Operating Manual - Chapter 2|r. Check the quest log for where (The Lost Pages)
    >>Get |cRXP_LOOT_Shredder Operating Manual - Chapter 1|r. Check the quest log for where (The Lost Pages)
    *The arrow points to your next stop
    .complete 6504,3
    .complete 6504,2
    .complete 6504,1
step
    .goto Ashenvale,70.01,71.16
    >>Talk to |cRXP_FRIENDLY_Gurda Ragescar|r
    .turnin 6504 >>Turn in The Lost Pages
    .target Gurda Ragescar
step
    .goto Ashenvale,68.34,75.30
    >>Talk to |cRXP_FRIENDLY_Torek|r
    .accept 6544 >>Accept Torek's Assault
    .target Torek
step
    .goto Ashenvale,64.65,75.35
    >>Take Silverwing Outpost. (Torek's Assault)
    .complete 6544,1
step
    .goto Ashenvale,60.20,72.91
    >>Open |cRXP_PICK_Ashenvale Moonwell|r. Loot |cRXP_LOOT_Filled Etched Phial|r (The Sacred Flame)
    *The Sacred Flame: keep it, you turn it in when you go to Zangen Stonehoof in Thunder Bluff
    .complete 1195,1
    .isOnQuest 1195
step
    .goto Ashenvale,49.80,71.10
    >>Kill |cRXP_ENEMY_Befouled Water Elemental|r (Stonetalon Standstill)
    >>Scout the gazebo on Mystral Lake that overlooks the nearby Alliance outpost. (Stonetalon Standstill)
    .complete 25,1
    .complete 25,2
    .mob Befouled Water Elemental
step
    .goto Ashenvale,46.00,70.00
    >>Kill |cRXP_ENEMY_Tideress|r until you get |cRXP_LOOT_Befouled Water Globe|r, then use it to start the quest
    .mob Tideress
    .collect 16408,1,1918
    .use 16408
    .accept 1918 >>Accept The Befouled Element (level 23)
step
    .goto Ashenvale,39.76,65.21
    >>Kill |cRXP_ENEMY_Ursangous|r until you get |cRXP_LOOT_Ursangous's Paw|r, then use it to start the quest
    .mob Ursangous
    .collect 16303,1,23
    .use 16303
    .accept 23 >>Accept Ursangous's Paw
    *Only if you have done The Ashenvale Hunt (6383, in the 16-20 guide)
    .isQuestTurnedIn 6383
step
    .goto Ashenvale,11.65,34.85
    >>Talk to |cRXP_FRIENDLY_Mitsuwa|r
    .accept 6462 >>Accept Troll Charm
    .target Mitsuwa
step
    .goto Ashenvale,11.90,34.54
    >>Talk to |cRXP_FRIENDLY_Karang Amakkar|r
    .accept 216 >>Accept Between a Rock and a Thistlefur
    .target Karang Amakkar
step
    .goto Ashenvale,37.42,34.27
    >>Kill |cRXP_ENEMY_Thistlefur Avenger|r (Between a Rock and a Thistlefur)
    >>Kill |cRXP_ENEMY_Thistlefur Totemic|r, |cRXP_ENEMY_Thistlefur Ursa|r or |cRXP_ENEMY_Thistlefur Shaman|r. Loot |cRXP_LOOT_Logging Rope|r (Warsong Supplies)
    >>Kill |cRXP_ENEMY_Thistlefur Shaman|r (Between a Rock and a Thistlefur)
    .complete 216,1
    .complete 6571,4
    .complete 216,2
    .mob Thistlefur Avenger
    .mob Thistlefur Totemic
    .mob Thistlefur Ursa
    .mob Thistlefur Shaman
step
    .goto Ashenvale,40.86,33.64
    >>Open |cRXP_PICK_Troll Chest|r. Loot |cRXP_LOOT_Troll Charm|r (Troll Charm)
    .complete 6462,1
step
    .goto Ashenvale,41.53,34.49
    >>Talk to |cRXP_FRIENDLY_Ruul Snowhoof|r
    .accept 6482 >>Accept Freedom to Ruul
    .target Ruul Snowhoof
step
    .goto Ashenvale,38.53,37.32
    >>Escort Ruul from the Thistlefurs. (Freedom to Ruul)
    .complete 6482,1
step
    .goto Ashenvale,11.90,34.54
    >>Talk to |cRXP_FRIENDLY_Karang Amakkar|r
    .turnin 216 >>Turn in Between a Rock and a Thistlefur
    .accept 6621 >>Accept King of the Foulweald
    .target Karang Amakkar
step
    .goto Ashenvale,11.65,34.85
    >>Talk to |cRXP_FRIENDLY_Mitsuwa|r
    .turnin 6462 >>Turn in Troll Charm
    .target Mitsuwa
step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,26.43,73.30
    >>Open |cRXP_PICK_Warsong Axe Shipment|r. Loot |cRXP_LOOT_Warsong Axe Shipment|r (Warsong Supplies)
    .complete 6571,2
step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Ashenvale,56.50,63.50
    >>Open |cRXP_PICK_Murgut's Totem Basket|r. Loot |cRXP_LOOT_Murgut's Totem|r. You need |cRXP_LOOT_Karang's Banner|r for this, which the quest gives you (King of the Foulweald)
    .complete 6621,1
    .use 16972
step
    .goto Ashenvale,57.50,56.05
    >>Kill |cRXP_ENEMY_Shadumbra|r until you get |cRXP_LOOT_Shadumbra's Head|r, then use it to start the quest
    .mob Shadumbra
    .collect 16304,1,24
    .use 16304
    .accept 24 >>Accept Shadumbra's Head
    *Only if you have done The Ashenvale Hunt (6383, in the 16-20 guide)
    .isQuestTurnedIn 6383
step
    .goto Ashenvale,66.85,57.14
    >>Open |cRXP_PICK_Warsong Oil|r. Loot |cRXP_LOOT_Warsong Oil|r (Warsong Supplies)
    .complete 6571,3
step
    .goto Ashenvale,67.31,54.63
    >>Kill |cRXP_ENEMY_Felmusk Felsworn|r, |cRXP_ENEMY_Felmusk Shadowstalker|r or |cRXP_ENEMY_Felmusk Satyr|r. Loot |cRXP_LOOT_Satyr Horns|r (Satyr Horns)
    .complete 6441,1
    .mob Felmusk Felsworn
    .mob Felmusk Shadowstalker
    .mob Felmusk Satyr
step
    .goto Ashenvale,73.67,60.00
    >>Talk to |cRXP_FRIENDLY_Mastok Wrilehiss|r
    .turnin 25 >>Turn in Stonetalon Standstill
    .turnin 1918 >>Turn in The Befouled Element
    .accept 824 >>Accept Je'neu of the Earthen Ring (level 23)
    .target Mastok Wrilehiss
step
    .goto Ashenvale,74.11,60.92
    >>Talk to |cRXP_FRIENDLY_Yama Snowhoof|r
    .turnin 6482 >>Turn in Freedom to Ruul
    .target Yama Snowhoof
step
    .goto Ashenvale,73.78,61.46
    >>Talk to |cRXP_FRIENDLY_Senani Thunderheart|r
    .turnin 2 >>Turn in Sharptalon's Claw
    .target Senani Thunderheart
    .isOnQuest 2
step
    .goto Ashenvale,73.78,61.46
    >>Talk to |cRXP_FRIENDLY_Senani Thunderheart|r
    .turnin 24 >>Turn in Shadumbra's Head
    .target Senani Thunderheart
    .isOnQuest 24
step
    .goto Ashenvale,73.78,61.46
    >>Talk to |cRXP_FRIENDLY_Senani Thunderheart|r
    .turnin 23 >>Turn in Ursangous's Paw
    .target Senani Thunderheart
    .isOnQuest 23
step
    .goto Ashenvale,73.78,61.46
    >>Talk to |cRXP_FRIENDLY_Senani Thunderheart|r
    .accept 247 >>Accept The Hunt Completed
    .target Senani Thunderheart
    .isQuestTurnedIn 2
step
    .goto Ashenvale,73.78,61.46
    >>Talk to |cRXP_FRIENDLY_Senani Thunderheart|r
    .turnin 247 >>Turn in The Hunt Completed
    .target Senani Thunderheart
    .isOnQuest 247
step
    .goto Ashenvale,73.06,61.48
    >>Talk to |cRXP_FRIENDLY_Pixel|r
    .turnin 6441 >>Turn in Satyr Horns
    .target Pixel
step
    .goto Ashenvale,73.03,62.47
    >>Talk to |cRXP_FRIENDLY_Ertog Ragetusk|r
    .turnin 6544 >>Turn in Torek's Assault
    .target Ertog Ragetusk
step
    .goto Ashenvale,71.40,67.63
    >>Talk to |cRXP_FRIENDLY_Locke Okarr|r
    .turnin 6571 >>Turn in Warsong Supplies
    .target Locke Okarr
step
    .goto Ashenvale,71.11,68.12
    >>Talk to |cRXP_FRIENDLY_Kuray'bin|r
    .turnin 6503 >>Turn in Ashenvale Outrunners
    .target Kuray'bin
step
    .goto Ashenvale,11.90,34.54
    >>Talk to |cRXP_FRIENDLY_Karang Amakkar|r
    .turnin 6621 >>Turn in King of the Foulweald
    .target Karang Amakkar
step
    .goto Ashenvale,11.56,34.29
    >>Talk to |cRXP_FRIENDLY_Je'neu Sancrea|r
    .accept 6565 >>Accept Allegiance to the Old Gods
    .target Je'neu Sancrea
    *Allegiance to the Old Gods: done inside Blackfathom Deeps. Pick it up now, finish it with a group
    *Only if you have done Allegiance to the Old Gods (6564, in the 16-20 guide)
    .isQuestTurnedIn 6564
step
    .goto Ashenvale,11.56,34.29
    >>Talk to |cRXP_FRIENDLY_Je'neu Sancrea|r
    .turnin -6922,1 >>Turn in Baron Aquanis if you have it
    .turnin 824 >>Turn in Je'neu of the Earthen Ring
    .accept 6921 >>Accept Amongst the Ruins
    .target Je'neu Sancrea
    *Amongst the Ruins: done inside Blackfathom Deeps. Pick it up now, finish it with a group
]])

-- Source: guides/horde/zones/23_25_Thousand_Needles.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 21-25
<< Horde
#name 23-25 Thousand Needles (H)
#displayname 23-25 Thousand Needles
#next 26-30 Thousand Needles (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Thousand Needles,44.64,50.29
    >>Talk to |cRXP_FRIENDLY_Hagar Lightninghoof|r
    .accept 4821 >>Accept Alien Egg (level 24)
    .target Hagar Lightninghoof
step
    .goto Thousand Needles,37.63,56.13
    >>Open |cRXP_PICK_Alien Egg|r. Loot |cRXP_LOOT_Alien Egg|r (Alien Egg)
    .complete 4821,1
step
    .goto Thousand Needles,44.64,50.29
    >>Talk to |cRXP_FRIENDLY_Hagar Lightninghoof|r
    .turnin 4821 >>Turn in Alien Egg
    .accept 4865 >>Accept Serpent Wild (level 24)
    .target Hagar Lightninghoof
step
    .goto Thousand Needles,39.43,33.10
    >>Kill |cRXP_ENEMY_Galak Messenger|r until you get |cRXP_LOOT_Assassination Note|r, then use it to start the quest
    .mob Galak Messenger
    .collect 12564,1,4881
    .use 12564
    .accept 4881 >>Accept Assassination Plot
step
    .goto Thousand Needles,32.24,22.17
    >>Talk to |cRXP_FRIENDLY_Brave Moonhorn|r
    .accept 4542 >>Accept Message to Freewind Post
    .target Brave Moonhorn
step
    .goto Thousand Needles,21.54,32.35
    >>Talk to |cRXP_FRIENDLY_Motega Firemane|r
    .turnin 4865 >>Turn in Serpent Wild
    .accept 5062 >>Accept Sacred Fire (level 24)
    .target Motega Firemane
step
    .goto Thousand Needles,45.67,50.74
    >>Talk to |cRXP_FRIENDLY_Cliffwatcher Longhorn|r
    .turnin 4542 >>Turn in Message to Freewind Post
    .accept 4841 >>Accept Pacify the Centaur
    .target Cliffwatcher Longhorn
step
    .goto Thousand Needles,44.53,39.60
    >>Kill |cRXP_ENEMY_Galak Wrangler|r (Pacify the Centaur)
    >>Kill |cRXP_ENEMY_Galak Scout|r (Pacify the Centaur)
    >>Kill |cRXP_ENEMY_Galak Windchaser|r (Pacify the Centaur)
    .complete 4841,2
    .complete 4841,1
    .complete 4841,3
    .mob Galak Wrangler
    .mob Galak Scout
    .mob Galak Windchaser
step
    .goto Thousand Needles,45.67,50.74
    >>Talk to |cRXP_FRIENDLY_Cliffwatcher Longhorn|r
    .turnin 4841 >>Turn in Pacify the Centaur
    .accept 5064 >>Accept Grimtotem Spying (level 24)
    .target Cliffwatcher Longhorn
step
    .goto Thousand Needles,33.76,39.99
    >>Open |cRXP_PICK_Document Chest|r. Loot |cRXP_LOOT_Secret Note #2|r (Grimtotem Spying)
    .complete 5064,2
step
    .goto Thousand Needles,31.79,32.58
    >>Open |cRXP_PICK_Document Chest|r. Loot |cRXP_LOOT_Secret Note #1|r (Grimtotem Spying)
    .complete 5064,1
step
    .goto Thousand Needles,35.62,36.20
    >>Open |cRXP_PICK_Incendia Agave|r. Loot |cRXP_LOOT_Incendia Agave|r (Sacred Fire)
    .complete 5062,1
step
    .goto Thousand Needles,39.34,41.53
    >>Open |cRXP_PICK_Document Chest|r. Loot |cRXP_LOOT_Secret Note #3|r (Grimtotem Spying)
    .complete 5064,3
step
    .goto Thousand Needles,45.67,50.74
    >>Talk to |cRXP_FRIENDLY_Cliffwatcher Longhorn|r
    .turnin 5064 >>Turn in Grimtotem Spying
    .target Cliffwatcher Longhorn
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .accept 1149 >>Accept Test of Faith (level 25)
    .turnin 1149 >>Turn in Test of Faith
    .target Dorn Plainstalker
    *Test of Faith: needed for quests in Scarlet Monastery
step
    .goto Thunder Bluff,69.85,30.91
    >>Talk to |cRXP_FRIENDLY_Magatha Grimtotem|r
    .turnin 5062 >>Turn in Sacred Fire
    .accept 5088 >>Accept Arikara (level 24)
    .target Magatha Grimtotem
step
    .goto Thousand Needles,38.09,35.38
    >>Kill |cRXP_ENEMY_Arikara|r (elite, bring help). Loot |cRXP_LOOT_Arikara Serpent Skin|r. You need |cRXP_LOOT_Incendia Powder|r for this, which the quest gives you (Arikara)
    >>Go to |cRXP_PICK_Sacred Fire of Life|r and do what the quest asks (Arikara)
    .complete 5088,1
    .complete 5088,2
    .use 12785
    .mob Arikara
step
    .goto Thousand Needles,21.54,32.35
    >>Talk to |cRXP_FRIENDLY_Motega Firemane|r
    .turnin 5088 >>Turn in Arikara
    .target Motega Firemane
step
    .goto Thousand Needles,21.25,32.06
    >>Talk to |cRXP_FRIENDLY_Kanati Greycloud|r
    .turnin 4881 >>Turn in Assassination Plot
    .accept 4966 >>Accept Protect Kanati Greycloud
    .target Kanati Greycloud
step
    .goto Thousand Needles,21.22,31.54
    >>Kill |cRXP_ENEMY_Galak Assassin|r (Protect Kanati Greycloud)
    .complete 4966,1
    .mob Galak Assassin
step
    .goto Thousand Needles,21.25,32.06
    >>Talk to |cRXP_FRIENDLY_Kanati Greycloud|r
    .turnin 4966 >>Turn in Protect Kanati Greycloud
    .target Kanati Greycloud
]])

-- Source: guides/horde/zones/26_30_Stonetalon_Mountains.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 26-30
<< Horde
#name 26-30 Stonetalon Mountains (H)
#displayname 26-30 Stonetalon Mountains
#next 28-30 Desolace (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Stonetalon Mountains,45.94,60.42
    >>|cRXP_WARN_The quests in this guide are for level 26 and up. If you're lower, do another zone of your level first|r
    .xp 26
step
    .goto Stonetalon Mountains,45.94,60.42
    >>Talk to |cRXP_FRIENDLY_Braelyn Firehand|r
    .accept 1088 >>Accept Ordanus
    .target Braelyn Firehand
    *Only if you have done Cenarius' Legacy (1087, in the 21-25 guide)
    .isQuestTurnedIn 1087
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r
    .turnin -1152,1 >>Turn in Test of Lore if you have it
    .turnin -1154,1 >>Turn in Test of Lore if you have it
    .target Braug Dimspirit
    .isOnQuest 1152,1154
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r
    .accept 6627 >>Accept Test of Lore
    .target Braug Dimspirit
    *Test of Lore: needed for quests in Scarlet Monastery
    *Only if you have done Test of Lore (1154, done in Ashenvale)
    .isQuestTurnedIn 1154
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r again (Test of Lore)
    .complete 6627,1
    .target Braug Dimspirit
    .isOnQuest 6627
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r
    .turnin 6627 >>Turn in Test of Lore
    .target Braug Dimspirit
    .isOnQuest 6627
step
    .goto Stonetalon Mountains,78.80,45.69
    >>Talk to |cRXP_FRIENDLY_Braug Dimspirit|r
    .accept 1159 >>Accept Test of Lore
    .target Braug Dimspirit
    *Test of Lore: keep it, you turn it in when you go to Parqual Fintallas in Undercity
    *Test of Lore: needed for quests in Scarlet Monastery
    .isQuestTurnedIn 6627
step
    .goto Ashenvale,62.05,51.37
    >>Kill |cRXP_ENEMY_Keeper Ordanus|r. Loot |cRXP_LOOT_Ordanus' Head|r (Ordanus)
    .complete 1088,1
    .mob Keeper Ordanus
    .isOnQuest 1088
step
    .goto Stonetalon Mountains,45.94,60.42
    >>Talk to |cRXP_FRIENDLY_Braelyn Firehand|r
    .turnin 1088 >>Turn in Ordanus
    .target Braelyn Firehand
    .isOnQuest 1088
step
    .goto Stonetalon Mountains,45.94,60.42
    >>Talk to |cRXP_FRIENDLY_Braelyn Firehand|r
    .accept 1089 >>Accept The Den
    .target Braelyn Firehand
    .isQuestTurnedIn 1088
step
    .goto Stonetalon Mountains,39.62,49.82
    >>Click |cRXP_PICK_Mound of Dirt|r
    .accept 79974 >>Accept Wet Job
    *Wet Job: keep it, you turn it in when you go to Carved Figurine in Loch Modan
    *Only if you have done Scramble (79980, in the 21-25 guide)
    .isQuestTurnedIn 79980
step
    .goto Stonetalon Mountains,29.55,15.84
    >>Open |cRXP_PICK_Druids' Cache|r. Loot |cRXP_LOOT_Claw Key|r (The Den)
    .complete 1089,2
    .isOnQuest 1089
step
    .goto Stonetalon Mountains,27.96,13.81
    >>Open |cRXP_PICK_Barrow Cache|r. Loot |cRXP_LOOT_Barrow Key|r (The Den)
    .complete 1089,3
    .isOnQuest 1089
step
    .goto Stonetalon Mountains,25.55,11.36
    >>Open |cRXP_PICK_Sleepers' Cache|r. Loot |cRXP_LOOT_Sleepers' Key|r (The Den)
    .complete 1089,1
    .isOnQuest 1089
step
    .goto Stonetalon Mountains,26.60,10.87
    >>Click |cRXP_PICK_Talon Den Hoard|r
    .turnin 1089 >>Turn in The Den
    .isOnQuest 1089
]])

-- Source: guides/horde/zones/26_30_Thousand_Needles.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 26-30
<< Horde
#name 26-30 Thousand Needles (H)
#displayname 26-30 Thousand Needles
#next 32-35 Thousand Needles (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Thousand Needles,78.14,77.12
    >>|cRXP_WARN_The quests in this guide are for level 26 and up. If you're lower, do another zone of your level first|r
    .xp 26
step
    .goto Thousand Needles,78.14,77.12
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Steelsnap: level 27, from Melor Stonehoof in Thunder Bluff
    *Thundering Hearts: level 30, from Calder Gray in Undercity
    *The Sacred Flame: from Zangen Stonehoof in Thunder Bluff
    +On my way
step
    .goto Thousand Needles,78.14,77.12
    >>Talk to |cRXP_FRIENDLY_Wizzle Brassbolts|r
    .accept 1105 >>Accept Hardened Shells (level 28)
    .target Wizzle Brassbolts
step
    .goto Thousand Needles,78.06,77.13
    >>Talk to |cRXP_FRIENDLY_Fizzle Brassbolts|r
    .accept 1104 >>Accept Salt Flat Venom (level 28)
    .target Fizzle Brassbolts
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .accept 1110 >>Accept Rocket Car Parts (level 28)
    .accept 5762 >>Accept Hemet Nesingwary (level 28)
    .target Kravel Koalbeard
    *Hemet Nesingwary: keep it, you turn it in when you go to Hemet Nesingwary in Stranglethorn Vale
step
    .goto Thousand Needles,73.50,57.70
    >>Open |cRXP_PICK_Rocket Car Rubble|r. Loot |cRXP_LOOT_Rocket Car Parts|r (Rocket Car Parts)
    >>Kill |cRXP_ENEMY_Scorpid Reaver|r. Loot |cRXP_LOOT_Salty Scorpid Venom|r (Salt Flat Venom)
    .complete 1110,1
    .complete 1104,1
    .mob Scorpid Reaver
step
    .goto Thousand Needles,76.20,58.61
    >>Kill |cRXP_ENEMY_Sparkleshell Tortoise|r. Loot |cRXP_LOOT_Hardened Tortoise Shell|r (Hardened Shells)
    .complete 1105,1
    .mob Sparkleshell Tortoise
step
    .goto Thousand Needles,78.14,77.12
    >>Talk to |cRXP_FRIENDLY_Wizzle Brassbolts|r
    .turnin 1105 >>Turn in Hardened Shells
    .target Wizzle Brassbolts
step
    .goto Thousand Needles,78.06,77.13
    >>Talk to |cRXP_FRIENDLY_Fizzle Brassbolts|r
    .turnin 1104 >>Turn in Salt Flat Venom
    .target Fizzle Brassbolts
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .turnin 1110 >>Turn in Rocket Car Parts
    .target Kravel Koalbeard
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .accept 1150 >>Accept Test of Endurance
    .target Dorn Plainstalker
    *Test of Endurance: needed for quests in Scarlet Monastery
    *Only if you have done Test of Faith (1149, in the 23-25 guide)
    .isQuestTurnedIn 1149
step
    .goto Thousand Needles,46.21,51.51
    >>Talk to |cRXP_FRIENDLY_Jandia|r
    .accept 98069 >>Accept Stolen Freewind Supplies
    .accept 98070 >>Accept Stop the Screeching
    .target Jandia
step
    .goto Thousand Needles,46.14,51.71
    >>Talk to |cRXP_FRIENDLY_Rau Cliffrunner|r
    .turnin -1196,1 >>Turn in The Sacred Flame if you have it
    .target Rau Cliffrunner
    .isOnQuest 1196
step
    .goto Thousand Needles,46.14,51.71
    >>Talk to |cRXP_FRIENDLY_Rau Cliffrunner|r
    .accept 1197 >>Accept The Sacred Flame
    .target Rau Cliffrunner
    *Only if you have done The Sacred Flame (1196, starts in Thunder Bluff)
    .isQuestTurnedIn 1196
step
    .goto Thousand Needles,46.00,50.86
    >>Click |cRXP_PICK_Wanted Poster - Arnak Grimtotem|r
    .accept 5147 >>Accept WANTED: Arnak Grimtotem
step
    .goto Thousand Needles,44.93,48.92
    >>Talk to |cRXP_FRIENDLY_Elu|r
    .accept 4767 >>Accept Wind Rider
    .target Elu
step
    .goto Thousand Needles,42.01,31.47
    >>Open |cRXP_PICK_Ancient Brazier|r. Loot |cRXP_LOOT_Cloven Hoof|r. You need |cRXP_LOOT_Filled Etched Phial|r for this, which the quest gives you (The Sacred Flame)
    .complete 1197,1
    .use 5868
    .isOnQuest 1197
step
    .goto Thousand Needles,38.11,26.87
    >>Kill |cRXP_ENEMY_Arnak Grimtotem|r. Loot |cRXP_LOOT_Arnak's Hoof|r (WANTED: Arnak Grimtotem)
    .complete 5147,1
    .mob Arnak Grimtotem
step
    .goto Thousand Needles,37.95,26.45
    >>Talk to |cRXP_FRIENDLY_Lakota Windsong|r
    .accept 4904 >>Accept Free at Last
    .target Lakota Windsong
step
    .goto Thousand Needles,30.93,37.12
    >>Escort Lakota Windsong from the Darkcloud Pinnacle. (Free at Last)
    .complete 4904,1
step
    .goto Thousand Needles,21.43,32.55
    >>Talk to |cRXP_FRIENDLY_Wizlo Bearingshiner|r
    .accept 5151 >>Accept Hypercapacitor Gizmo
    .target Wizlo Bearingshiner
step
    .goto Thousand Needles,18.02,41.68
    >>Open |cRXP_PICK_Highperch Wyvern Egg|r. Loot |cRXP_LOOT_Highperch Wyvern Egg|r (Wind Rider)
    .complete 4767,1
step
    .goto Thousand Needles,27.35,51.00
    >>Kill |cRXP_ENEMY_Screeching Roguefeather|r (Stop the Screeching)
    >>Open |cRXP_PICK_Stolen Freewind Supplies|r. Loot |cRXP_LOOT_Stolen Freewind Supplies|r (Stolen Freewind Supplies)
    >>Kill |cRXP_ENEMY_Screeching Harpy|r (Stop the Screeching)
    .complete 98070,2
    .complete 98069,1
    .complete 98070,1
    .mob Screeching Roguefeather
    .mob Screeching Harpy
step
    .goto Thousand Needles,26.31,53.67
    >>Kill |cRXP_ENEMY_Screeching Windcaller|r (Stop the Screeching)
    .complete 98070,3
    .mob Screeching Windcaller
step
    .goto Thousand Needles,26.60,55.80
    >>Kill |cRXP_ENEMY_Grenka Bloodscreech|r. Loot |cRXP_LOOT_Grenka's Claw|r (Test of Endurance)
    .complete 1150,1
    .mob Grenka Bloodscreech
    .isOnQuest 1150
step
    .goto Thousand Needles,44.93,48.92
    >>Talk to |cRXP_FRIENDLY_Elu|r
    .turnin 4767 >>Turn in Wind Rider
    .target Elu
step
    .goto Thousand Needles,45.67,50.74
    >>Talk to |cRXP_FRIENDLY_Cliffwatcher Longhorn|r
    .turnin 5147 >>Turn in WANTED: Arnak Grimtotem
    .target Cliffwatcher Longhorn
step
    .goto Thousand Needles,45.97,51.61
    >>Talk to |cRXP_FRIENDLY_Thalia Amberhide|r
    .turnin 4904 >>Turn in Free at Last
    .target Thalia Amberhide
step
    .goto Thousand Needles,46.14,51.71
    >>Talk to |cRXP_FRIENDLY_Rau Cliffrunner|r
    .turnin 1197 >>Turn in The Sacred Flame
    .target Rau Cliffrunner
    .isOnQuest 1197
step
    .goto Thousand Needles,46.21,51.51
    >>Talk to |cRXP_FRIENDLY_Jandia|r
    .turnin 98069 >>Turn in Stolen Freewind Supplies
    .turnin 98070 >>Turn in Stop the Screeching
    .target Jandia
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .turnin 1150 >>Turn in Test of Endurance
    .target Dorn Plainstalker
    .isOnQuest 1150
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .accept 1151 >>Accept Test of Strength
    .target Dorn Plainstalker
    *Test of Strength: needed for quests in Scarlet Monastery
    .isQuestTurnedIn 1150
step
    .goto Thousand Needles,22.76,24.62
    >>Kill |cRXP_ENEMY_Enraged Panther|r (elite, bring help). Loot |cRXP_LOOT_Hypercapacitor Gizmo|r. You need |cRXP_LOOT_Panther Cage Key|r for this, which the quest gives you (Hypercapacitor Gizmo)
    .complete 5151,1
    .use 12942
    .mob Enraged Panther
step
    .goto Thousand Needles,17.79,19.79
    >>Kill |cRXP_ENEMY_Steelsnap|r. Loot |cRXP_LOOT_Steelsnap's Rib|r (Steelsnap)
    *Steelsnap: keep it, you turn it in when you go to Melor Stonehoof in Thunder Bluff
    .complete 1131,1
    .mob Steelsnap
    .isOnQuest 1131
step
    .goto Thousand Needles,17.10,38.10
    >>Kill |cRXP_ENEMY_Rok'Alim the Pounder|r (elite, bring help). Loot |cRXP_LOOT_Fragments of Rok'Alim|r (Test of Strength)
    .complete 1151,1
    .mob Rok'Alim the Pounder
    .isOnQuest 1151
step
    .goto Thousand Needles,17.89,40.57
    >>Talk to |cRXP_FRIENDLY_Pao'ka Swiftmountain|r
    .accept 4770 >>Accept Homeward Bound
    .target Pao'ka Swiftmountain
step
    .goto Thousand Needles,15.15,32.65
    >>Escort Pao'ka from Highperch (Homeward Bound)
    .complete 4770,1
step
    .goto Thousand Needles,21.43,32.55
    >>Talk to |cRXP_FRIENDLY_Wizlo Bearingshiner|r
    .turnin 5151 >>Turn in Hypercapacitor Gizmo
    .target Wizlo Bearingshiner
step
    .goto Thousand Needles,21.54,32.35
    >>Talk to |cRXP_FRIENDLY_Motega Firemane|r
    .turnin 4770 >>Turn in Homeward Bound
    .target Motega Firemane
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .turnin 1151 >>Turn in Test of Strength
    .target Dorn Plainstalker
    .isOnQuest 1151
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .accept 1152 >>Accept Test of Lore
    .target Dorn Plainstalker
    *Test of Lore: keep it, you turn it in when you go to Braug Dimspirit in Stonetalon Mountains
    *Test of Lore: needed for quests in Scarlet Monastery
    .isQuestTurnedIn 1151
step
    .goto Thousand Needles,53.95,41.49
    >>|cRXP_WARN_The next quests are for level 29 and up. If you're lower, do another zone of your level first|r
    .xp 29
step
    .goto Thousand Needles,53.95,41.49
    >>Talk to |cRXP_FRIENDLY_Dorn Plainstalker|r
    .turnin -1394,1 >>Turn in Final Passage if you have it
    .target Dorn Plainstalker
    .isOnQuest 1394
step
    .goto Thousand Needles,60.05,56.14
    >>Kill |cRXP_ENEMY_Stormheart|r (elite, bring help). Loot |cRXP_LOOT_Stormheart's Still-beating Heart|r (Thundering Hearts)
    *Thundering Hearts: keep it, you turn it in when you go to Calder Gray in Undercity
    .complete 97985,1
    .mob Stormheart
    .isOnQuest 97985
step
    .goto Thousand Needles,80.18,75.88
    >>Talk to |cRXP_FRIENDLY_Pozzik|r
    .accept 1176 >>Accept Load Lightening
    .target Pozzik
step
    .goto Thousand Needles,81.63,77.95
    >>Talk to |cRXP_FRIENDLY_Trackmaster Zherin|r
    .accept 1175 >>Accept A Bump in the Road
    .target Trackmaster Zherin
step
    .goto Thousand Needles,84.20,70.73
    >>Kill |cRXP_ENEMY_Salt Flats Vulture|r. Loot |cRXP_LOOT_Hollow Vulture Bone|r (Load Lightening)
    .complete 1176,1
    .mob Salt Flats Vulture
step
    .goto Thousand Needles,75.49,57.37
    >>Kill |cRXP_ENEMY_Saltstone Basilisk|r (A Bump in the Road)
    .complete 1175,1
    .mob Saltstone Basilisk
step
    .goto Thousand Needles,80.18,75.88
    >>Talk to |cRXP_FRIENDLY_Pozzik|r
    .turnin 1176 >>Turn in Load Lightening
    .target Pozzik
step
    .goto Thousand Needles,77.95,89.18
    >>Kill |cRXP_ENEMY_Saltstone Gazer|r (A Bump in the Road)
    >>Kill |cRXP_ENEMY_Saltstone Crystalhide|r (A Bump in the Road)
    .complete 1175,3
    .complete 1175,2
    .mob Saltstone Gazer
    .mob Saltstone Crystalhide
step
    .goto Thousand Needles,81.63,77.95
    >>Talk to |cRXP_FRIENDLY_Trackmaster Zherin|r
    .turnin 1175 >>Turn in A Bump in the Road
    .target Trackmaster Zherin
]])

-- Source: guides/horde/zones/26_35_The_Barrens.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 26-30
<< Horde
#name 26-35 The Barrens (H)
#displayname 26-35 The Barrens
#next 32-35 Dustwallow Marsh (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto The Barrens,45.10,57.68
    >>|cRXP_WARN_The quests in this guide are for level 26 and up. If you're lower, do another zone of your level first|r
    .xp 26
step
    .goto The Barrens,45.10,57.68
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Regthar Deathgate: from Krusk in Hillsbrad Foothills
    *Parts of the Swarm: from Silithid Searcher in Thousand Needles
    +On my way
step
    .goto The Barrens,45.10,57.68
    >>Talk to |cRXP_FRIENDLY_Tatternack Steelforge|r
    .accept 1153 >>Accept A New Ore Sample
    .target Tatternack Steelforge
    *Only if you have done Weapons of Choice (893, in the 21-25 guide)
    .isQuestTurnedIn 893
step
    .goto The Barrens,44.86,59.14
    >>Talk to |cRXP_FRIENDLY_Jorn Skyseer|r
    .accept 1130 >>Accept Melor Sends Word
    .target Jorn Skyseer
    *Melor Sends Word: keep it, you turn it in when you go to Melor Stonehoof in Thunder Bluff
step
    .goto Thousand Needles,11.85,21.31
    >>Kill |cRXP_ENEMY_Gravelsnout Digger|r or |cRXP_ENEMY_Gravelsnout Surveyor|r. Loot |cRXP_LOOT_Unrefined Ore Sample|r (A New Ore Sample)
    .complete 1153,1
    .mob Gravelsnout Digger
    .mob Gravelsnout Surveyor
    .isOnQuest 1153
step
    .goto The Barrens,48.97,86.31
    >>Talk to |cRXP_FRIENDLY_Feegly the Exiled|r
    .accept 857 >>Accept The Tear of the Moons
    .target Feegly the Exiled
step
    .goto The Barrens,49.13,84.25
    >>Open |cRXP_PICK_General Twinbraid's Strongbox|r. Loot |cRXP_LOOT_Tear of the Moons|r (The Tear of the Moons)
    .complete 857,1
step
    .goto The Barrens,48.97,86.31
    >>Talk to |cRXP_FRIENDLY_Feegly the Exiled|r
    .turnin 857 >>Turn in The Tear of the Moons
    .target Feegly the Exiled
step
    .goto The Barrens,45.10,57.68
    >>Talk to |cRXP_FRIENDLY_Tatternack Steelforge|r
    .turnin 1153 >>Turn in A New Ore Sample
    .target Tatternack Steelforge
    .isOnQuest 1153
step
    .goto The Barrens,48.12,5.42
    >>Talk to |cRXP_FRIENDLY_Kadrak|r
    .accept 3514 >>Accept Horde Presence
    .target Kadrak
    *Only if you have done The Runed Scroll (3513, in the 21-25 guide)
    .isQuestTurnedIn 3513
step
    .goto Stonetalon Mountains,29.71,16.91
    >>Kill |cRXP_ENEMY_Rynthariel the Keymaster|r (elite, bring help). You need |cRXP_LOOT_Kadrak's Flag|r for this, which the quest gives you (Horde Presence)
    .complete 3514,1
    .use 10622
    .mob Rynthariel the Keymaster
    .isOnQuest 3514
step
    .goto The Barrens,48.12,5.42
    >>Talk to |cRXP_FRIENDLY_Kadrak|r
    .turnin 3514 >>Turn in Horde Presence
    .target Kadrak
    .isOnQuest 3514
step
    .goto The Barrens,45.34,28.41
    >>|cRXP_WARN_The next quests are for level 30 and up. If you're lower, do another zone of your level first|r
    .xp 30
step
    .goto The Barrens,45.34,28.41
    >>Talk to |cRXP_FRIENDLY_Regthar Deathgate|r
    .turnin -1361,1 >>Turn in Regthar Deathgate if you have it
    .accept 1362 >>Accept The Kolkar of Desolace
    .target Regthar Deathgate
    *The Kolkar of Desolace: keep it, you turn it in when you go to Felgur Twocuts in Desolace
step
    .goto The Barrens,51.07,29.63
    >>Talk to |cRXP_FRIENDLY_Korran|r
    .turnin -1148,1 >>Turn in Parts of the Swarm if you have it
    .accept 1145 >>Accept The Swarm Grows
    .target Korran
    *The Swarm Grows: keep it, you turn it in when you go to Belgrom Rockmaul in Orgrimmar
step
    .goto The Barrens,51.07,29.63
    >>Talk to |cRXP_FRIENDLY_Korran|r
    .accept 1184 >>Accept Parts of the Swarm
    .target Korran
    *Parts of the Swarm: keep it, you turn it in when you go to Belgrom Rockmaul in Orgrimmar
    *Only if you have done Parts of the Swarm (1148, starts in Thousand Needles)
    .isQuestTurnedIn 1148
step
    .goto The Barrens,62.68,36.23
    >>Talk to |cRXP_FRIENDLY_Gazlowe|r
    .turnin -1178,1 >>Turn in Goblin Sponsorship if you have it
    .target Gazlowe
    .isOnQuest 1178
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .turnin -1270,1 >>Turn in Stinky's Escape if you have it
    .target Mebok Mizzyrix
    .isOnQuest 1270
step
    .goto The Barrens,63.35,38.45
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Dizzywig|r
    .turnin -1111,1 >>Turn in Wharfmaster Dizzywig if you have it
    .target Wharfmaster Dizzywig
    .isOnQuest 1111
step
    .goto The Barrens,49.01,94.94
    >>Talk to |cRXP_FRIENDLY_Myriam Moonsinger|r
    .accept 6626 >>Accept A Host of Evil
    .target Myriam Moonsinger
    *A Host of Evil: a quest of Razorfen Downs, done there or close by
step
    .goto The Barrens,47.05,91.74
    >>Kill |cRXP_ENEMY_Razorfen Thornweaver|r (elite, bring help) (A Host of Evil)
    .complete 6626,2
    .mob Razorfen Thornweaver
step
    .goto The Barrens,47.30,89.89
    >>Kill |cRXP_ENEMY_Razorfen Battleguard|r (elite, bring help) (A Host of Evil)
    >>Kill |cRXP_ENEMY_Death's Head Cultist|r (A Host of Evil)
    .complete 6626,1
    .complete 6626,3
    .mob Razorfen Battleguard
    .mob Death's Head Cultist
step
    .goto The Barrens,49.01,94.94
    >>Talk to |cRXP_FRIENDLY_Myriam Moonsinger|r
    .turnin 6626 >>Turn in A Host of Evil
    .target Myriam Moonsinger
]])

-- Source: guides/horde/zones/26_35_Thunder_Bluff.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 26-30
<< Horde
#name 26-35 Thunder Bluff (H)
#displayname 26-35 Thunder Bluff
#next 36-40 Desolace (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Thunder Bluff,61.54,80.92
    >>|cRXP_WARN_The quests in this guide are for level 26 and up. If you're lower, do another zone of your level first|r
    .xp 26
step
    .goto Thunder Bluff,61.54,80.92
    >>Talk to |cRXP_FRIENDLY_Melor Stonehoof|r
    .turnin -1130,1 >>Turn in Melor Sends Word if you have it
    .target Melor Stonehoof
    .isOnQuest 1130
step
    .goto Thunder Bluff,54.97,51.41
    >>Talk to |cRXP_FRIENDLY_Zangen Stonehoof|r
    .turnin -1195,1 >>Turn in The Sacred Flame if you have it
    .target Zangen Stonehoof
    .isOnQuest 1195
step
    .goto Thunder Bluff,54.97,51.41
    >>Talk to |cRXP_FRIENDLY_Zangen Stonehoof|r
    .accept 1196 >>Accept The Sacred Flame
    .target Zangen Stonehoof
    *The Sacred Flame: keep it, you turn it in when you go to Rau Cliffrunner in Thousand Needles
    *Only if you have done The Sacred Flame (1195, done in Ashenvale)
    .isQuestTurnedIn 1195
step
    .goto Thunder Bluff,71.06,34.19
    >>Talk to |cRXP_FRIENDLY_Bashana Runetotem|r
    .turnin -6561,1 >>Turn in Blackfathom Villainy if you have it
    .turnin -95664,1 >>Turn in Elder Knowledge if you have it
    .target Bashana Runetotem
    .isOnQuest 6561,95664
step
    .goto Thunder Bluff,71.06,34.19
    >>Talk to |cRXP_FRIENDLY_Bashana Runetotem|r
    .accept 98823 >>Accept Earthen Echo
    .target Bashana Runetotem
    *Earthen Echo: a quest of Excavation Site: Wetlands, done there or close by
    *Only if you have done Elder Knowledge (95664)
    .isQuestTurnedIn 95664
step
    .goto Mulgore,33.40,22.58
    >>Talk to |cRXP_FRIENDLY_Muln Earthfury|r
    .turnin 98823 >>Turn in Earthen Echo
    .target Muln Earthfury
    .isOnQuest 98823
step
    .goto Thunder Bluff,34.40,46.87
    >>|cRXP_WARN_The next quests are for level 31 and up. If you're lower, do another zone of your level first|r
    .xp 31
step << Orc/Skyborne/Tauren/Troll
    .goto Thunder Bluff,34.40,46.87
    >>Talk to |cRXP_FRIENDLY_Sage Truthseeker|r
    .accept 1049 >>Accept Compendium of the Fallen << Orc/Tauren/Troll/Skyborne
    .target Sage Truthseeker
    *Compendium of the Fallen: done inside Scarlet Monastery. Pick it up now, finish it with a group
step
    .goto Thunder Bluff,35.97,59.92
    >>Talk to |cRXP_FRIENDLY_Auld Stonespire|r
    .accept 1102 >>Accept A Vengeful Fate
    .target Auld Stonespire
    *A Vengeful Fate: done inside Razorfen Kraul. Pick it up now, finish it with a group
]])

-- Source: guides/horde/zones/27_30_Hillsbrad_Foothills.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 26-30
<< Horde
#name 27-30 Hillsbrad Foothills (H)
#displayname 27-30 Hillsbrad Foothills
#next 31-35 Alterac Mountains (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Hillsbrad Foothills,43.36,68.20
    >>|cRXP_WARN_The quests in this guide are for level 27 and up. If you're lower, do another zone of your level first|r
    .xp 27
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -513,1 >>Turn in Elixir of Agony if you have it
    .target Master Apothecary Faranell
    .isOnQuest 513
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .accept 515 >>Accept Elixir of Agony
    .target Master Apothecary Faranell
    *Only if you have done Elixir of Agony (513, in the 21-25 guide)
    .isQuestTurnedIn 513
step
    .goto Hillsbrad Foothills,43.36,68.20
    >>Bring |cRXP_LOOT_Strong Troll's Blood Potion|r: from the auction house, a vendor or a profession (Elixir of Agony)
    *The arrow points to your next stop
    .complete 515,1
    .isOnQuest 515
step
    .goto Hillsbrad Foothills,43.36,68.20
    >>Kill |cRXP_ENEMY_Torn Fin Tidehunter|r or |cRXP_ENEMY_Torn Fin Oracle|r. Loot |cRXP_LOOT_Torn Fin Eye|r (Elixir of Agony)
    .complete 515,3
    .mob Torn Fin Tidehunter
    .mob Torn Fin Oracle
    .isOnQuest 515
step
    .goto Hillsbrad Foothills,55.87,66.59
    >>Kill |cRXP_ENEMY_Daggerspine Siren|r or |cRXP_ENEMY_Daggerspine Shorehunter|r. Loot |cRXP_LOOT_Daggerspine Scale|r (Elixir of Agony)
    .complete 515,2
    .mob Daggerspine Siren
    .mob Daggerspine Shorehunter
    .isOnQuest 515
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .turnin 515 >>Turn in Elixir of Agony
    .target Apothecary Lydon
    .isOnQuest 515
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .accept 517 >>Accept Elixir of Agony
    .target Apothecary Lydon
    .isQuestTurnedIn 515
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>Talk to |cRXP_FRIENDLY_High Executor Darthalia|r
    .accept 541 >>Accept Battle of Hillsbrad
    .target High Executor Darthalia
    *Only if you have done Battle of Hillsbrad (539, in the 21-25 guide)
    .isQuestTurnedIn 539
step
    .goto Hillsbrad Foothills,62.76,20.21
    >>Talk to |cRXP_FRIENDLY_Deathguard Humbert|r
    .accept 547 >>Accept Humbert's Sword
    .target Deathguard Humbert
step
    .goto Hillsbrad Foothills,72.53,79.65
    >>Kill |cRXP_ENEMY_Captain Ironhill|r (elite, bring help) (Battle of Hillsbrad)
    >>Kill |cRXP_ENEMY_Dun Garok Priest|r (elite, bring help) (Battle of Hillsbrad)
    .complete 541,4
    .complete 541,3
    .mob Captain Ironhill
    .mob Dun Garok Priest
    .isOnQuest 541
step
    .goto Hillsbrad Foothills,71.62,80.15
    >>Open |cRXP_PICK_Keg of Shindigger Stout|r. Loot |cRXP_LOOT_Keg of Shindigger Stout|r (Elixir of Agony)
    .complete 517,1
    .isOnQuest 517
step
    .goto Hillsbrad Foothills,71.58,79.57
    >>Kill |cRXP_ENEMY_Dun Garok Mountaineer|r, |cRXP_ENEMY_Dun Garok Rifleman|r or |cRXP_ENEMY_Dun Garok Priest|r (elite, bring help). Loot |cRXP_LOOT_Humbert's Sword|r (Humbert's Sword)
    .complete 547,1
    .mob Dun Garok Mountaineer
    .mob Dun Garok Rifleman
    .mob Dun Garok Priest
step
    .goto Hillsbrad Foothills,71.58,79.57
    >>Kill |cRXP_ENEMY_Dun Garok Mountaineer|r (elite, bring help) (Battle of Hillsbrad)
    >>Kill |cRXP_ENEMY_Dun Garok Rifleman|r (elite, bring help) (Battle of Hillsbrad)
    .complete 541,1
    .complete 541,2
    .mob Dun Garok Mountaineer
    .mob Dun Garok Rifleman
    .isOnQuest 541
step
    .goto Hillsbrad Foothills,62.76,20.21
    >>Talk to |cRXP_FRIENDLY_Deathguard Humbert|r
    .turnin 547 >>Turn in Humbert's Sword
    .target Deathguard Humbert
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>Talk to |cRXP_FRIENDLY_High Executor Darthalia|r
    .turnin 541 >>Turn in Battle of Hillsbrad
    .target High Executor Darthalia
    .isOnQuest 541
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>Talk to |cRXP_FRIENDLY_High Executor Darthalia|r
    .accept 550 >>Accept Battle of Hillsbrad
    .target High Executor Darthalia
    *Battle of Hillsbrad: keep it, you turn it in when you go to Varimathras in Undercity
    .isQuestTurnedIn 541
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .turnin 517 >>Turn in Elixir of Agony
    .target Apothecary Lydon
    .isOnQuest 517
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .accept 524 >>Accept Elixir of Agony
    .target Apothecary Lydon
    .isQuestTurnedIn 517
step
    .goto Hillsbrad Foothills,62.81,18.73
    >>Click |cRXP_PICK_Dusty Rug|r
    .turnin 524 >>Turn in Elixir of Agony
    .isOnQuest 524
step
    .goto Hillsbrad Foothills,63.88,19.66
    >>|cRXP_WARN_The next quests are for level 30 and up. If you're lower, do another zone of your level first|r
    .xp 30
step
    .goto Hillsbrad Foothills,63.88,19.66
    >>Talk to |cRXP_FRIENDLY_Novice Thaivand|r
    .accept 552 >>Accept Helcular's Revenge
    .target Novice Thaivand
step
    .goto Hillsbrad Foothills,63.24,20.66
    >>Talk to |cRXP_FRIENDLY_Krusk|r
    .accept 533 >>Accept Infiltration
    .target Krusk
    *Only if you have done The Rescue (498, in the 19-20 guide)
    .isQuestTurnedIn 498
step
    .goto Hillsbrad Foothills,63.24,20.66
    >>Talk to |cRXP_FRIENDLY_Krusk|r
    .accept 1361 >>Accept Regthar Deathgate
    .target Krusk
    *Regthar Deathgate: keep it, you turn it in when you go to Regthar Deathgate in The Barrens
step
    .goto Hillsbrad Foothills,62.63,20.65
    >>Talk to |cRXP_FRIENDLY_Melisara|r
    .accept 96986 >>Accept The Grave Knight
    .target Melisara
    *The Grave Knight: done inside City of Dalaran. Pick it up now, finish it with a group
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .turnin -96984,1 >>Turn in Heart of Disruption if you have it
    .accept 544 >>Accept Prison Break In
    .target Magus Wordeen Voidglare
    *Prison Break In: needed for quests in City of Dalaran
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .accept 97287 >>Accept Shrewd Negotiations
    .target Magus Wordeen Voidglare
    *Shrewd Negotiations: keep it, you turn it in when you go to Image of Archmage Modera in Silverpine Forest
    *Only if you have done Heart of Disruption (96984, starts in Silverpine Forest)
    .isQuestTurnedIn 96984
step
    .goto Hillsbrad Foothills,61.50,20.93
    >>Talk to |cRXP_FRIENDLY_Keeper Bel'varil|r
    .accept 556 >>Accept Stone Tokens
    .target Keeper Bel'varil
step
    .goto Hillsbrad Foothills,44.55,29.36
    >>Kill |cRXP_ENEMY_Cave Yeti|r or |cRXP_ENEMY_Ferocious Yeti|r. Loot |cRXP_LOOT_Helcular's Rod|r (Helcular's Revenge)
    .complete 552,1
    .mob Cave Yeti
    .mob Ferocious Yeti
step
    .goto Hillsbrad Foothills,26.98,31.50
    >>Kill |cRXP_ENEMY_Dalaran Theurgist|r. Loot |cRXP_LOOT_Worn Stone Token|r (Stone Tokens)
    .complete 556,1
    .mob Dalaran Theurgist
step
    .goto Alterac Mountains,16.58,89.03
    >>Kill |cRXP_ENEMY_Kegan Darkmar|r. Loot |cRXP_LOOT_Bloodstone Oval|r (Prison Break In)
    .complete 544,4
    .mob Kegan Darkmar
step
    .goto Alterac Mountains,20.34,86.40
    >>Kill |cRXP_ENEMY_Alina|r. Loot |cRXP_LOOT_Bloodstone Shard|r (Prison Break In)
    >>Kill |cRXP_ENEMY_Dermot|r. Loot |cRXP_LOOT_Bloodstone Wedge|r (Prison Break In)
    >>Kill |cRXP_ENEMY_Ricter|r. Loot |cRXP_LOOT_Bloodstone Marble|r (Prison Break In)
    .complete 544,3
    .complete 544,1
    .complete 544,2
    .mob Alina
    .mob Dermot
    .mob Ricter
step
    .goto Alterac Mountains,47.68,81.86
    >>Kill |cRXP_ENEMY_Syndicate Thief|r or |cRXP_ENEMY_Syndicate Footpad|r. Loot |cRXP_LOOT_Syndicate Missive|r (Infiltration)
    .complete 533,1
    .mob Syndicate Thief
    .mob Syndicate Footpad
    .isOnQuest 533
step
    .goto Hillsbrad Foothills,61.50,20.93
    >>Talk to |cRXP_FRIENDLY_Keeper Bel'varil|r
    .turnin 556 >>Turn in Stone Tokens
    .accept 557 >>Accept Bracers of Binding
    .target Keeper Bel'varil
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .turnin 544 >>Turn in Prison Break In
    .target Magus Wordeen Voidglare
step
    .goto Hillsbrad Foothills,63.24,20.66
    >>Talk to |cRXP_FRIENDLY_Krusk|r
    .turnin 533 >>Turn in Infiltration
    .target Krusk
    .isOnQuest 533
step
    .goto Hillsbrad Foothills,63.24,20.66
    >>Talk to |cRXP_FRIENDLY_Krusk|r
    .accept 503 >>Accept Gol'dir
    .target Krusk
    *Gol'dir: keep it, you turn it in when you go to Gol'dir in Alterac Mountains
    *Gol'dir: also to do elsewhere: Rusted Iron Key from Jailor Borhuin in Alterac Mountains (61, 43)
    *Gol'dir: also to do elsewhere: talk to Gol'dir in Alterac Mountains (60, 44)
    *Gol'dir: also to do elsewhere: Find where Gol'dir is being held in Alterac Mountains (61, 44)
    .isQuestTurnedIn 533
step
    .goto Hillsbrad Foothills,63.88,19.66
    >>Talk to |cRXP_FRIENDLY_Novice Thaivand|r
    .turnin 552 >>Turn in Helcular's Revenge
    .accept 553 >>Accept Helcular's Revenge
    .target Novice Thaivand
step
    .goto Hillsbrad Foothills,61.87,19.57
    >>Talk to |cRXP_FRIENDLY_Tallow|r
    .accept 676 >>Accept The Hammer May Fall
    .target Tallow
    *The Hammer May Fall: keep it, you turn it in when you go to Drum Fel in Arathi Highlands
    *The Hammer May Fall: also to do elsewhere: kill Boulderfist Ogre in Arathi Highlands (36, 45)
    *The Hammer May Fall: also to do elsewhere: kill Boulderfist Enforcer in Arathi Highlands (32, 45)
step
    .goto Hillsbrad Foothills,43.89,28.06
    >>Go to |cRXP_PICK_Flame of Azel|r and do what the quest asks (Helcular's Revenge)
    >>Go to |cRXP_PICK_Flame of Veraz|r and do what the quest asks (Helcular's Revenge)
    .complete 553,1
    .complete 553,2
    .use 3710
step
    .goto Alterac Mountains,23.31,54.14
    >>Kill |cRXP_ENEMY_Elemental Slave|r. Loot |cRXP_LOOT_Bracers of Earth Binding|r (Bracers of Binding)
    .complete 557,1
    .mob Elemental Slave
step
    .goto Alterac Mountains,37.55,66.24
    >>Go to |cRXP_PICK_Flame of Uzel|r and do what the quest asks (Helcular's Revenge)
    .complete 553,3
    .use 3710
step
    .goto Hillsbrad Foothills,61.50,20.93
    >>Talk to |cRXP_FRIENDLY_Keeper Bel'varil|r
    .turnin 557 >>Turn in Bracers of Binding
    .target Keeper Bel'varil
step
    .goto Hillsbrad Foothills,52.75,53.37
    >>Click |cRXP_PICK_Helcular's Grave|r
    .turnin 553 >>Turn in Helcular's Revenge
]])

-- Source: guides/horde/zones/28_30_Arathi_Highlands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 26-30
<< Horde
#name 28-30 Arathi Highlands (H)
#displayname 28-30 Arathi Highlands
#next 31-35 Arathi Highlands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Arathi Highlands,74.24,33.92
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Eagle's Fist: from Carved Figurine in Loch Modan
    *The Hammer May Fall: from Tallow in Hillsbrad Foothills
    +On my way
step
    .goto Arathi Highlands,74.24,33.92
    >>Talk to |cRXP_FRIENDLY_Drum Fel|r
    .turnin -676,1 >>Turn in The Hammer May Fall if you have it
    .accept 677 >>Accept Call to Arms (level 30)
    .target Drum Fel
step
    .goto Arathi Highlands,74.54,35.64
    >>Talk to |cRXP_FRIENDLY_Zaruk|r
    .accept 95663 >>Accept Dragonmaw Rumors
    .target Zaruk
    *Dragonmaw Rumors: keep it, you turn it in when you go to Deathstalker Agent in Wetlands
    *Dragonmaw Rumors: needed for quests in Excavation Site: Wetlands
step
    .goto Arathi Highlands,74.72,36.29
    >>Talk to |cRXP_FRIENDLY_Tor'gan|r
    .accept 671 >>Accept Foul Magics (level 30)
    .target Tor'gan
step
    .goto Arathi Highlands,70.87,61.66
    >>Kill |cRXP_ENEMY_Witherbark Axe Thrower|r (Call to Arms)
    .complete 677,1
    .mob Witherbark Axe Thrower
step
    .goto Arathi Highlands,71.56,67.11
    >>Kill |cRXP_ENEMY_Witherbark Witch Doctor|r (Call to Arms)
    .complete 677,3
    .mob Witherbark Witch Doctor
step
    .goto Arathi Highlands,69.60,81.57
    >>Kill |cRXP_ENEMY_Witherbark Goliath|r (elite, bring help) until you get |cRXP_LOOT_Goliath's Wristguards|r, then use it to start the quest
    .mob Witherbark Goliath
    .collect 253711,1,92707
    .use 253711
    .accept 92707 >>Accept The Giant in the Den (level 30)
step
    .goto Arathi Highlands,68.17,79.50
    >>You already carry |cRXP_LOOT_Goliath's Wristguards|r (The Giant in the Den)
    *The arrow points to your next stop
    .complete 92707,1
step
    .goto Arathi Highlands,68.17,79.50
    >>Kill |cRXP_ENEMY_Witherbark Headhunter|r (Call to Arms)
    .complete 677,2
    .mob Witherbark Headhunter
step
    .goto Arathi Highlands,22.48,24.14
    >>Click |cRXP_PICK_Messenger Bag|r
    .turnin -79975,1 >>Turn in Eagle's Fist if you have it
    .isOnQuest 79975
step
    .goto Arathi Highlands,22.48,24.14
    >>Click |cRXP_PICK_Messenger Bag|r
    .accept 79976 >>Accept This Must Be The Place
    *Only if you have done Eagle's Fist (79975, starts in Loch Modan)
    .isQuestTurnedIn 79975
step
    .goto Arathi Highlands,22.48,24.15
    >>Click |cRXP_PICK_Hastily Rolled-Up Satchel|r
    .turnin 79976 >>Turn in This Must Be The Place
    .isOnQuest 79976
step
    .goto Arathi Highlands,32.27,28.30
    >>Kill |cRXP_ENEMY_Syndicate Highwayman|r, |cRXP_ENEMY_Syndicate Mercenary|r or |cRXP_ENEMY_Syndicate Pathstalker|r. Loot |cRXP_LOOT_Bloodstone Amulet|r (Foul Magics)
    .complete 671,1
    .mob Syndicate Highwayman
    .mob Syndicate Mercenary
    .mob Syndicate Pathstalker
step
    .goto Arathi Highlands,74.24,33.92
    >>Talk to |cRXP_FRIENDLY_Drum Fel|r
    .turnin 92707 >>Turn in The Giant in the Den
    .turnin 677 >>Turn in Call to Arms
    .target Drum Fel
step
    .goto Arathi Highlands,74.72,36.29
    >>Talk to |cRXP_FRIENDLY_Tor'gan|r
    .turnin 671 >>Turn in Foul Magics
    .target Tor'gan
]])

-- Source: guides/horde/zones/28_30_Desolace.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 26-30
<< Horde
#name 28-30 Desolace (H)
#displayname 28-30 Desolace
#next 31-35 Desolace (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Desolace,25.32,67.05
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Alliance Relations: from Keldran in Orgrimmar
    +On my way
step
    .goto Desolace,25.32,67.05
    >>Talk to |cRXP_FRIENDLY_Aka'rai|r
    .accept 97265 >>Accept Hate the Hatefury
    .target Aka'rai
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .accept 5741 >>Accept Sceptre of Light (level 30)
    .target Azore Aldamort
step
    .goto Desolace,54.80,27.79
    >>Kill |cRXP_ENEMY_Burning Blade Felsworn|r, |cRXP_ENEMY_Burning Blade Augur|r or |cRXP_ENEMY_Burning Blade Adept|r until you get |cRXP_LOOT_Flayed Demon Skin|r, then use it to start the quest
    .mob Burning Blade Felsworn
    .mob Burning Blade Augur
    .mob Burning Blade Adept
    .collect 20310,1,1480
    .use 20310
    .accept 1480 >>Accept The Corrupter
step
    .goto Desolace,55.17,30.15
    >>Kill |cRXP_ENEMY_Burning Blade Seer|r. Loot |cRXP_LOOT_Sceptre of Light|r (Sceptre of Light)
    .complete 5741,1
    .mob Burning Blade Seer
step
    .goto Desolace,52.57,54.39
    >>Talk to |cRXP_FRIENDLY_Takata Steelblade|r
    .turnin -1432,1 >>Turn in Alliance Relations if you have it
    .target Takata Steelblade
    .isOnQuest 1432
step
    .goto Desolace,52.57,54.39
    >>Talk to |cRXP_FRIENDLY_Takata Steelblade|r
    .accept 1433 >>Accept Alliance Relations (level 30)
    .target Takata Steelblade
    *Only if you have done Alliance Relations (1432, starts in Orgrimmar)
    .isQuestTurnedIn 1432
step
    .goto Desolace,52.57,54.39
    >>Talk to |cRXP_FRIENDLY_Takata Steelblade|r
    .accept 1434 >>Accept Befouled by Satyr
    .target Takata Steelblade
    *Only if you have done Alliance Relations (1432, starts in Orgrimmar)
    .isQuestTurnedIn 1432
step
    .goto Desolace,52.25,53.44
    >>Talk to |cRXP_FRIENDLY_Maurin Bonesplitter|r
    .turnin 1480 >>Turn in The Corrupter
    .accept 1481 >>Accept The Corrupter
    .target Maurin Bonesplitter
step
    .goto Desolace,52.25,53.44
    >>Talk to |cRXP_FRIENDLY_Maurin Bonesplitter|r
    .turnin 1433 >>Turn in Alliance Relations
    .target Maurin Bonesplitter
    .isOnQuest 1433
step
    .goto Desolace,52.25,53.44
    >>Talk to |cRXP_FRIENDLY_Maurin Bonesplitter|r
    .accept 1435 >>Accept The Burning of Spirits
    .target Maurin Bonesplitter
    .isQuestTurnedIn 1433
step
    .goto Desolace,74.44,24.35
    >>Kill |cRXP_ENEMY_Hatefury Felsworn|r (Befouled by Satyr)
    .complete 1434,2
    .mob Hatefury Felsworn
    .isOnQuest 1434
step
    .goto Desolace,74.44,24.35
    >>Kill |cRXP_ENEMY_Hatefury Felsworn|r (Hate the Hatefury)
    .complete 97265,4
    .mob Hatefury Felsworn
step
    .goto Desolace,76.47,23.63
    >>Kill |cRXP_ENEMY_Hatefury Shadowstalker|r. Loot |cRXP_LOOT_Shadowstalker Scalp|r (The Corrupter)
    >>Kill |cRXP_ENEMY_Hatefury Shadowstalker|r (Hate the Hatefury)
    .complete 1481,1
    .complete 97265,3
    .mob Hatefury Shadowstalker
step
    .goto Desolace,77.57,22.22
    >>Kill |cRXP_ENEMY_Hatefury Betrayer|r (Befouled by Satyr)
    .complete 1434,3
    .mob Hatefury Betrayer
    .isOnQuest 1434
step
    .goto Desolace,78.21,18.90
    >>Kill |cRXP_ENEMY_Hatefury Trickster|r (Hate the Hatefury)
    .complete 97265,1
    .mob Hatefury Trickster
step
    .goto Desolace,76.02,19.85
    >>Kill |cRXP_ENEMY_Hatefury Hellcaller|r (Befouled by Satyr)
    .complete 1434,4
    .mob Hatefury Hellcaller
    .isOnQuest 1434
step
    .goto Desolace,76.02,19.85
    >>Kill |cRXP_ENEMY_Hatefury Hellcaller|r (Hate the Hatefury)
    .complete 97265,2
    .mob Hatefury Hellcaller
step
    .goto Desolace,73.55,19.11
    >>Kill |cRXP_ENEMY_Hatefury Rogue|r (Befouled by Satyr)
    .complete 1434,1
    .mob Hatefury Rogue
    .isOnQuest 1434
step
    .goto Desolace,73.55,19.11
    >>Kill |cRXP_ENEMY_Hatefury Rogue|r (Hate the Hatefury)
    .complete 97265,5
    .mob Hatefury Rogue
step
    .goto Desolace,54.80,27.79
    >>Kill |cRXP_ENEMY_Burning Blade Felsworn|r, |cRXP_ENEMY_Burning Blade Augur|r or |cRXP_ENEMY_Burning Blade Adept|r. Loot |cRXP_LOOT_Infused Burning Gem|r. You need |cRXP_LOOT_Burning Gem|r for this, which the quest gives you (The Burning of Spirits)
    .complete 1435,1
    .use 6436
    .mob Burning Blade Felsworn
    .mob Burning Blade Augur
    .mob Burning Blade Adept
    .isOnQuest 1435
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .turnin 5741 >>Turn in Sceptre of Light
    .target Azore Aldamort
step
    .goto Desolace,52.25,53.44
    >>Talk to |cRXP_FRIENDLY_Maurin Bonesplitter|r
    .turnin 1481 >>Turn in The Corrupter
    .target Maurin Bonesplitter
step
    .goto Desolace,52.25,53.44
    >>Talk to |cRXP_FRIENDLY_Maurin Bonesplitter|r
    .turnin 1435 >>Turn in The Burning of Spirits
    .target Maurin Bonesplitter
    .isOnQuest 1435
step
    .goto Desolace,52.57,54.39
    >>Talk to |cRXP_FRIENDLY_Takata Steelblade|r
    .turnin 1434 >>Turn in Befouled by Satyr
    .target Takata Steelblade
    .isOnQuest 1434
step
    .goto Desolace,52.57,54.39
    >>Talk to |cRXP_FRIENDLY_Takata Steelblade|r
    .accept 1436 >>Accept Alliance Relations (level 30)
    .target Takata Steelblade
    *Alliance Relations: keep it, you turn it in when you go to Keldran in Orgrimmar
    .isQuestTurnedIn 1434
step
    .goto Desolace,25.32,67.05
    >>Talk to |cRXP_FRIENDLY_Aka'rai|r
    .turnin 97265 >>Turn in Hate the Hatefury
    .target Aka'rai
step
    .goto Desolace,25.05,72.27
    >>Talk to |cRXP_FRIENDLY_Roon Wildmane|r
    .accept 5763 >>Accept Hunting in Stranglethorn
    .target Roon Wildmane
    *Hunting in Stranglethorn: keep it, you turn it in when you go to Hemet Nesingwary in Stranglethorn Vale
]])

-- Source: guides/horde/zones/28_30_Stranglethorn_Vale.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 26-30
<< Horde
#name 28-30 Stranglethorn Vale (H)
#displayname 28-30 Stranglethorn Vale
#next 31-35 Stranglethorn Vale (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,26.95,77.21
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Unending Torment: level 18, from Master Apothecary Faranell in Undercity
    +On my way
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .accept 201 >>Accept Investigate the Camp
    .target Krazek
step
    .goto Stranglethorn Vale,28.29,77.59
    >>Talk to |cRXP_FRIENDLY_Drizzlik|r
    .accept 575 >>Accept Supply and Demand
    .target Drizzlik
step
    .goto Stranglethorn Vale,28.41,76.83
    >>Buy |cRXP_LOOT_Essence of Agony|r from |cRXP_FRIENDLY_Sly Garrett|r (Unending Torment)
    *Unending Torment: keep it, you turn it in when you go to Master Apothecary Faranell in Undercity
    .complete 97291,3
    .target Sly Garrett
    .isOnQuest 97291
step
    .goto Stranglethorn Vale,35.66,10.53
    >>Talk to |cRXP_FRIENDLY_Barnil Stonepot|r
    .accept 583 >>Accept Welcome to the Jungle
    .target Barnil Stonepot
step
    .goto Stranglethorn Vale,35.65,10.59
    >>Locate the hunters' camp (Investigate the Camp)
    .complete 201,1
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin -5762,1 >>Turn in Hemet Nesingwary if you have it
    .turnin -5763,1 >>Turn in Hunting in Stranglethorn if you have it
    .turnin 583 >>Turn in Welcome to the Jungle
    .target Hemet Nesingwary
step
    .goto Stranglethorn Vale,35.62,10.62
    >>Talk to |cRXP_FRIENDLY_Ajeck Rouack|r
    .accept 185 >>Accept Tiger Mastery
    .target Ajeck Rouack
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Talk to |cRXP_FRIENDLY_Sir S. J. Erlgadin|r
    .accept 190 >>Accept Panther Mastery
    .target Sir S. J. Erlgadin
step
    .goto Stranglethorn Vale,40.39,12.26
    >>Kill |cRXP_ENEMY_River Crocolisk|r. Loot |cRXP_LOOT_Large River Crocolisk Skin|r (Supply and Demand)
    .complete 575,1
    .mob River Crocolisk
step
    .goto Stranglethorn Vale,41.78,12.75
    >>Kill |cRXP_ENEMY_Young Panther|r (Panther Mastery)
    .complete 190,1
    .mob Young Panther
step
    .goto Stranglethorn Vale,37.60,13.20
    >>Kill |cRXP_ENEMY_Young Stranglethorn Tiger|r (Tiger Mastery)
    .complete 185,1
    .mob Young Stranglethorn Tiger
step
    .goto Stranglethorn Vale,35.62,10.62
    >>Talk to |cRXP_FRIENDLY_Ajeck Rouack|r
    .turnin 185 >>Turn in Tiger Mastery
    .accept 186 >>Accept Tiger Mastery
    .target Ajeck Rouack
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Talk to |cRXP_FRIENDLY_Sir S. J. Erlgadin|r
    .turnin 190 >>Turn in Panther Mastery
    .accept 191 >>Accept Panther Mastery
    .target Sir S. J. Erlgadin
step
    .goto Stranglethorn Vale,28.60,11.80
    >>Kill |cRXP_ENEMY_Panther|r (Panther Mastery)
    .complete 191,1
    .mob Panther
step
    .goto Stranglethorn Vale,30.18,13.58
    >>Kill |cRXP_ENEMY_Stranglethorn Tiger|r (Tiger Mastery)
    .complete 186,1
    .mob Stranglethorn Tiger
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Talk to |cRXP_FRIENDLY_Sir S. J. Erlgadin|r
    .turnin 191 >>Turn in Panther Mastery
    .target Sir S. J. Erlgadin
step
    .goto Stranglethorn Vale,35.62,10.62
    >>Talk to |cRXP_FRIENDLY_Ajeck Rouack|r
    .turnin 186 >>Turn in Tiger Mastery
    .target Ajeck Rouack
step
    .goto Stranglethorn Vale,28.29,77.59
    >>Talk to |cRXP_FRIENDLY_Drizzlik|r
    .turnin 575 >>Turn in Supply and Demand
    .target Drizzlik
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .turnin 201 >>Turn in Investigate the Camp
    .target Krazek
]])

-- Source: guides/horde/zones/28_35_Orgrimmar.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 26-30
<< Horde
#name 28-35 Orgrimmar (H)
#displayname 28-35 Orgrimmar
#next 37-45 Orgrimmar (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Orgrimmar,75.99,25.41
    >>|cRXP_WARN_The quests in this guide are for level 28 and up. If you're lower, do another zone of your level first|r
    .xp 28
step
    .goto Orgrimmar,75.99,25.41
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Swarm Grows: from Korran in The Barrens
    +On my way
step
    .goto Orgrimmar,75.99,25.41
    >>Talk to |cRXP_FRIENDLY_Nogg|r
    .turnin -2949,1 >>Turn in Return of the Ring if you have it
    .accept 2841 >>Accept Rig Wars
    .target Nogg
    *Rig Wars: done inside Gnomeregan. Pick it up now, finish it with a group
step
    .goto Orgrimmar,75.99,25.41
    >>Talk to |cRXP_FRIENDLY_Nogg|r
    .accept 2950 >>Accept Nogg's Ring Redo
    .target Nogg
    *Only if you have done Return of the Ring (2949)
    .isQuestTurnedIn 2949
step
    .goto Orgrimmar,75.99,25.41
    >>Bring |cRXP_LOOT_Moss Agate|r: from the auction house, a vendor or a profession (Nogg's Ring Redo)
    >>Bring |cRXP_LOOT_Silver Bar|r: from the auction house, a vendor or a profession (Nogg's Ring Redo)
    *The arrow points to your next stop
    .complete 2950,2
    .complete 2950,1
    .isOnQuest 2950
step
    .goto Orgrimmar,75.99,25.41
    >>Talk to |cRXP_FRIENDLY_Nogg|r
    .turnin 2950 >>Turn in Nogg's Ring Redo
    .target Nogg
    .isOnQuest 2950
step
    .goto Orgrimmar,75.49,25.36
    >>Talk to |cRXP_FRIENDLY_Sovik|r
    .accept 2842 >>Accept Chief Engineer Scooty
    .target Sovik
    *Chief Engineer Scooty: keep it, you turn it in when you go to Scooty in Stranglethorn Vale
    *Chief Engineer Scooty: needed for quests in Gnomeregan
step
    .goto Orgrimmar,75.23,34.24
    >>Talk to |cRXP_FRIENDLY_Belgrom Rockmaul|r
    .turnin -1145,1 >>Turn in The Swarm Grows if you have it
    .target Belgrom Rockmaul
    .isOnQuest 1145
step
    .goto Orgrimmar,75.23,34.24
    >>Talk to |cRXP_FRIENDLY_Belgrom Rockmaul|r
    .accept 1146 >>Accept The Swarm Grows (level 29)
    .target Belgrom Rockmaul
    *The Swarm Grows: keep it, you turn it in when you go to Moktar Krin in Thousand Needles
    *Only if you have done The Swarm Grows (1145, starts in The Barrens)
    .isQuestTurnedIn 1145
step
    .goto Orgrimmar,75.23,34.24
    >>Talk to |cRXP_FRIENDLY_Belgrom Rockmaul|r
    .turnin -1184,1 >>Turn in Parts of the Swarm if you have it
    .target Belgrom Rockmaul
    .isOnQuest 1184
step
    .goto Orgrimmar,57.20,53.32
    >>Talk to |cRXP_FRIENDLY_Borstan|r
    .accept 95697 >>Accept Changing Tastes
    .target Borstan
    *Changing Tastes: done inside Excavation Site: Wetlands. Pick it up now, finish it with a group
step
    .goto Orgrimmar,51.30,45.90
    >>Talk to |cRXP_FRIENDLY_Craven Drok|r
    .accept 1431 >>Accept Alliance Relations (level 30)
    .target Craven Drok
step
    .goto Orgrimmar,22.56,52.63
    >>Talk to |cRXP_FRIENDLY_Keldran|r
    .turnin 1431 >>Turn in Alliance Relations
    .turnin -1436,1 >>Turn in Alliance Relations if you have it
    .accept 1432 >>Accept Alliance Relations (level 30)
    .target Keldran
    *Alliance Relations: keep it, you turn it in when you go to Takata Steelblade in Desolace
]])

-- Source: guides/horde/zones/30_35_Undercity.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 26-30
<< Horde
#name 30-35 Undercity (H)
#displayname 30-35 Undercity
#next 36-45 Undercity (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,46.61,74.09
    >>|cRXP_WARN_The quests in this guide are for level 30 and up. If you're lower, do another zone of your level first|r
    .xp 30
step
    .goto Undercity,46.61,74.09
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Test of Lore: from Braug Dimspirit in Stonetalon Mountains
    +On my way
step
    .goto Undercity,46.61,74.09
    >>Talk to |cRXP_FRIENDLY_Doctor Martin Felben|r
    .accept 96988 >>Accept Source of Power
    .target Doctor Martin Felben
    *Source of Power: done inside City of Dalaran. Pick it up now, finish it with a group
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -513,1 >>Turn in Elixir of Agony if you have it
    .accept 1109 >>Accept Going, Going, Guano!
    .target Master Apothecary Faranell
    *Going, Going, Guano!: done inside Razorfen Kraul. Pick it up now, finish it with a group
step
    .goto Undercity,57.80,65.42
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r
    .turnin -1159,1 >>Turn in Test of Lore if you have it
    .target Parqual Fintallas
    .isOnQuest 1159
step
    .goto Undercity,57.80,65.42
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r
    .accept 1160 >>Accept Test of Lore
    .target Parqual Fintallas
    *Test of Lore: done inside Scarlet Monastery. Pick it up now, finish it with a group
    *Only if you have done Test of Lore (1159, starts in Stonetalon Mountains)
    .isQuestTurnedIn 1159
step
    .goto Undercity,57.80,65.42
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r
    .accept 6628 >>Accept Test of Lore
    .target Parqual Fintallas
    .isQuestTurnedIn 1160
step
    .goto Undercity,57.80,65.42
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r again (Test of Lore)
    .complete 6628,1
    .target Parqual Fintallas
    .isOnQuest 6628
step
    .goto Undercity,57.80,65.42
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r
    .turnin 6628 >>Turn in Test of Lore
    .target Parqual Fintallas
    .isOnQuest 6628
step
    .goto Undercity,57.80,65.42
    >>Talk to |cRXP_FRIENDLY_Parqual Fintallas|r
    .accept 1394 >>Accept Final Passage
    .target Parqual Fintallas
    *Final Passage: keep it, you turn it in when you go to Dorn Plainstalker in Thousand Needles
    .isQuestTurnedIn 6628
]])

-- Source: guides/horde/zones/31_35_Alterac_Mountains.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-35
<< Horde
#name 31-35 Alterac Mountains (H)
#displayname 31-35 Alterac Mountains
#next 36-40 Arathi Highlands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Alterac Mountains,16.30,89.31
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Key to the City: level 30, from Magus Wordeen Voidglare in Hillsbrad Foothills
    *Frostmaw: level 34, from Melor Stonehoof in Thunder Bluff
    *The Star, the Hand and the Heart: level 41, from Keeper Bel'dugur in Undercity
    *Gol'dir: from Krusk in Hillsbrad Foothills
    *Lord Aliden Perenolde: from Krusk in Hillsbrad Foothills
    +On my way
step
    .goto Alterac Mountains,16.30,89.31
    >>Open |cRXP_PICK_Warden's Footlocker|r. Loot |cRXP_LOOT_Grimy Key|r (Key to the City)
    .complete 93680,1
    .isOnQuest 93680
step
    .goto Alterac Mountains,37.51,67.20
    >>Kill |cRXP_ENEMY_Frostmaw|r. Loot |cRXP_LOOT_Frostmaw's Mane|r (Frostmaw)
    *Frostmaw: keep it, you turn it in when you go to Melor Stonehoof in Thunder Bluff
    .complete 1136,1
    .mob Frostmaw
    .isOnQuest 1136
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .turnin 93680 >>Turn in Key to the City
    .target Magus Wordeen Voidglare
    .isOnQuest 93680
step
    .goto Hillsbrad Foothills,61.60,20.85
    >>Talk to |cRXP_FRIENDLY_Magus Wordeen Voidglare|r
    .accept 545 >>Accept Dalaran Patrols
    .target Magus Wordeen Voidglare
    *Dalaran Patrols: needed for quests in City of Dalaran
    *Only if you have done Prison Break In (544, starts in Hillsbrad Foothills)
    .isQuestTurnedIn 544
step
    .goto Alterac Mountains,57.17,69.51
    >>Talk to |cRXP_FRIENDLY_Henchman Valik|r
    .accept 535 >>Accept Valik
    .target Henchman Valik
step
    .goto Alterac Mountains,59.30,69.76
    >>Kill |cRXP_ENEMY_Drunken Footpad|r. Loot |cRXP_LOOT_Southshore Stout|r (Valik)
    .complete 535,1
    .mob Drunken Footpad
step
    .goto Alterac Mountains,57.17,69.51
    >>Talk to |cRXP_FRIENDLY_Henchman Valik|r
    .turnin 535 >>Turn in Valik
    .target Henchman Valik
step
    .goto Alterac Mountains,61.33,43.96
    >>Kill |cRXP_ENEMY_Syndicate Wizard|r or |cRXP_ENEMY_Argus Shadow Mage|r until you get |cRXP_LOOT_Singed Note|r, then use it to start the quest
    .mob Syndicate Wizard
    .mob Argus Shadow Mage
    .collect 213421,1,95534
    .use 213421
    .accept 95534 >>Accept Strahnbrad Mystery
step
    .goto Alterac Mountains,59.96,43.74
    >>Talk to |cRXP_FRIENDLY_Gol'dir|r
    .turnin -503,1 >>Turn in Gol'dir if you have it
    .target Gol'dir
    .isOnQuest 503
step
    .goto Alterac Mountains,59.96,43.74
    >>Talk to |cRXP_FRIENDLY_Gol'dir|r
    .accept 506 >>Accept Blackmoore's Legacy
    .target Gol'dir
    *Blackmoore's Legacy: keep it, you turn it in when you go to Krusk in Hillsbrad Foothills
    *Only if you have done Gol'dir (503, starts in Hillsbrad Foothills)
    .isQuestTurnedIn 503
step
    .goto Alterac Mountains,60.10,45.58
    >>Kill |cRXP_ENEMY_Ancient Fire Elemental|r (Strahnbrad Mystery)
    *Strahnbrad Mystery: keep it, you turn it in when you go to Shara Blazen in Hillsbrad Foothills
    .complete 95534,1
    .mob Ancient Fire Elemental
step
    .goto Alterac Mountains,48.40,57.60
    >>Click |cRXP_PICK_Manual|r
    .accept 79948 >>Accept Defensive Magics 101
step
    .goto Alterac Mountains,48.40,57.60
    >>Open |cRXP_PICK_Manual|r. Loot |cRXP_LOOT_Defensive Magics 101|r (Defensive Magics 101)
    *Defensive Magics 101: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 79948,1
step
    .goto Alterac Mountains,35.58,54.42
    >>Kill |cRXP_ENEMY_Grel'borg the Miser|r (elite, bring help). Loot |cRXP_LOOT_Star of Xil'yeh|r (The Star, the Hand and the Heart)
    *The Star, the Hand and the Heart: keep it, you turn it in when you go to Keeper Bel'dugur in Undercity
    .complete 736,1
    .mob Grel'borg the Miser
    .isOnQuest 736
step
    .goto Alterac Mountains,25.10,57.50
    >>Kill |cRXP_ENEMY_Dalaran Summoner|r (Dalaran Patrols)
    >>Kill |cRXP_ENEMY_Elemental Slave|r (Dalaran Patrols)
    *Dalaran Patrols: keep it, you turn it in when you go to Magus Wordeen Voidglare in Hillsbrad Foothills
    .complete 545,1
    .complete 545,2
    .mob Dalaran Summoner
    .mob Elemental Slave
    .isOnQuest 545
step
    .goto Alterac Mountains,39.30,14.31
    >>Talk to |cRXP_FRIENDLY_Elysa|r
    .turnin -507,1 >>Turn in Lord Aliden Perenolde if you have it
    .target Elysa
    .isOnQuest 507
step
    .goto Alterac Mountains,39.30,14.31
    >>Talk to |cRXP_FRIENDLY_Elysa|r
    .accept 508 >>Accept Taretha's Gift
    .target Elysa
    *Taretha's Gift: keep it, you turn it in when you go to Krusk in Hillsbrad Foothills
    *Only if you have done Lord Aliden Perenolde (507, starts in Hillsbrad Foothills)
    .isQuestTurnedIn 507
]])

-- Source: guides/horde/zones/31_35_Arathi_Highlands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-35
<< Horde
#name 31-35 Arathi Highlands (H)
#displayname 31-35 Arathi Highlands
#next 36-40 Arathi Highlands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Arathi Highlands,72.64,33.93
    >>|cRXP_WARN_The quests in this guide are for level 31 and up. If you're lower, do another zone of your level first|r
    .xp 31
step
    .goto Arathi Highlands,72.64,33.93
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *To Steal From Thieves: level 33, from Genavie Callow in Undercity
    *Trollbane: from Nimboya in Stranglethorn Vale
    +On my way
step
    .goto Arathi Highlands,72.64,33.93
    >>Talk to |cRXP_FRIENDLY_Gor'mul|r
    .accept 655 >>Accept Hammerfall
    .target Gor'mul
step
    .goto Arathi Highlands,73.80,33.96
    >>Talk to |cRXP_FRIENDLY_Zengu|r
    .turnin -638,1 >>Turn in Trollbane if you have it
    .accept 639 >>Accept Sigil of Strom (level 32)
    .target Zengu
step
    .goto Arathi Highlands,74.72,36.29
    >>Talk to |cRXP_FRIENDLY_Tor'gan|r
    .turnin 655 >>Turn in Hammerfall
    .accept 672 >>Accept Raising Spirits
    .target Tor'gan
step
    .goto Arathi Highlands,73.41,36.89
    >>Talk to |cRXP_FRIENDLY_Doctor Gregory Victor|r
    .accept 97539 >>Accept Silky Sutures
    .target Doctor Gregory Victor
step
    .goto Arathi Highlands,69.94,50.23
    >>Kill |cRXP_ENEMY_Plains Creeper|r. Loot |cRXP_LOOT_Surgical Spidersilk|r (Silky Sutures)
    .complete 97539,1
    .mob Plains Creeper
step
    .goto Arathi Highlands,61.22,57.40
    >>Kill |cRXP_ENEMY_Hammerfall Peon|r or |cRXP_ENEMY_Hammerfall Grunt|r until you get |cRXP_LOOT_Pendant of Myzrael|r, then use it to start the quest
    .mob Hammerfall Peon
    .mob Hammerfall Grunt
    .collect 4614,1,635
    .use 4614
    .accept 635 >>Accept Crystal in the Mountains
step
    .goto Arathi Highlands,28.33,63.36
    >>Kill |cRXP_ENEMY_Syndicate Prowler|r, |cRXP_ENEMY_Syndicate Conjuror|r or |cRXP_ENEMY_Syndicate Magus|r (elite, bring help). Loot |cRXP_LOOT_Sigil of Strom|r (Sigil of Strom)
    .complete 639,1
    .mob Syndicate Prowler
    .mob Syndicate Conjuror
    .mob Syndicate Magus
step
    .goto Arathi Highlands,41.03,44.80
    >>Kill |cRXP_ENEMY_Highland Strider|r or |cRXP_ENEMY_Highland Thrasher|r. Loot |cRXP_LOOT_Highland Raptor Eye|r (Raising Spirits)
    .complete 672,1
    .mob Highland Strider
    .mob Highland Thrasher
step
    .goto Arathi Highlands,54.18,38.09
    >>Kill |cRXP_ENEMY_Marcel Dabyrie|r. Loot |cRXP_LOOT_Marcel's Head|r (To Steal From Thieves)
    >>Kill |cRXP_ENEMY_Fardel Dabyrie|r. Loot |cRXP_LOOT_Fardel's Head|r (To Steal From Thieves)
    .complete 1164,2
    .complete 1164,3
    .mob Marcel Dabyrie
    .mob Fardel Dabyrie
    .isOnQuest 1164
step
    .goto Arathi Highlands,56.38,36.09
    >>Kill |cRXP_ENEMY_Kenata Dabyrie|r. Loot |cRXP_LOOT_Kenata's Head|r (To Steal From Thieves)
    *To Steal From Thieves: keep it, you turn it in when you go to Genavie Callow in Undercity
    .complete 1164,1
    .mob Kenata Dabyrie
    .isOnQuest 1164
step
    .goto Arathi Highlands,62.50,33.73
    >>Click |cRXP_PICK_Shards of Myzrael|r
    .turnin 635 >>Turn in Crystal in the Mountains
    .accept 642 >>Accept The Princess Trapped
step
    .goto Arathi Highlands,73.41,36.89
    >>Talk to |cRXP_FRIENDLY_Doctor Gregory Victor|r
    .turnin 97539 >>Turn in Silky Sutures
    .accept 92519 >>Accept Ward Restocking
    .target Doctor Gregory Victor
step
    .goto Arathi Highlands,74.72,36.29
    >>Talk to |cRXP_FRIENDLY_Tor'gan|r
    .turnin 672 >>Turn in Raising Spirits
    .accept 674 >>Accept Raising Spirits
    .target Tor'gan
step
    .goto Arathi Highlands,73.80,33.96
    >>Talk to |cRXP_FRIENDLY_Zengu|r
    .turnin 639 >>Turn in Sigil of Strom
    .target Zengu
step
    .goto Arathi Highlands,72.64,33.93
    >>Talk to |cRXP_FRIENDLY_Gor'mul|r
    .turnin 674 >>Turn in Raising Spirits
    .accept 675 >>Accept Raising Spirits
    .target Gor'mul
step
    .goto Arathi Highlands,74.72,36.29
    >>Talk to |cRXP_FRIENDLY_Tor'gan|r
    .turnin 675 >>Turn in Raising Spirits
    .accept 701 >>Accept Guile of the Raptor
    .target Tor'gan
step
    .goto Arathi Highlands,73.60,65.20
    >>Click |cRXP_PICK_Scrolls|r
    .accept 79949 >>Accept A Web of Lies: Debunking Myths and Legends
step
    .goto Arathi Highlands,73.60,65.20
    >>Open |cRXP_PICK_Scrolls|r. Loot |cRXP_LOOT_A Web of Lies: Debunking Myths and Legends|r (A Web of Lies: Debunking Myths and Legends)
    *A Web of Lies: Debunking Myths and Legends: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 79949,1
step
    .goto Arathi Highlands,50.38,67.50
    >>Kill |cRXP_ENEMY_Highland Fleshstalker|r. Loot |cRXP_LOOT_Raptor Heart|r (Guile of the Raptor)
    .complete 701,1
    .mob Highland Fleshstalker
step
    .goto Arathi Highlands,60.22,58.93
    >>Open |cRXP_PICK_Packaged Tonics|r. Loot |cRXP_LOOT_Packaged Tonics|r (Ward Restocking)
    .complete 92519,1
step
    .goto Arathi Highlands,73.41,36.89
    >>Talk to |cRXP_FRIENDLY_Doctor Gregory Victor|r
    .turnin 92519 >>Turn in Ward Restocking
    .target Doctor Gregory Victor
step
    .goto Arathi Highlands,74.72,36.29
    >>Talk to |cRXP_FRIENDLY_Tor'gan|r
    .turnin 701 >>Turn in Guile of the Raptor
    .accept 702 >>Accept Guile of the Raptor
    .target Tor'gan
step
    .goto Arathi Highlands,72.64,33.93
    >>Talk to |cRXP_FRIENDLY_Gor'mul|r
    .turnin 702 >>Turn in Guile of the Raptor
    .accept 847 >>Accept Guile of the Raptor
    .target Gor'mul
step
    .goto Arathi Highlands,74.72,36.29
    >>Talk to |cRXP_FRIENDLY_Tor'gan|r
    .turnin 847 >>Turn in Guile of the Raptor
    .target Tor'gan
step
    .goto Arathi Highlands,81.82,35.85
    >>Kill |cRXP_ENEMY_Drywhisker Kobold|r, |cRXP_ENEMY_Drywhisker Digger|r or |cRXP_ENEMY_Drywhisker Surveyor|r. Loot |cRXP_LOOT_Mote of Myzrael|r (The Princess Trapped)
    .complete 642,1
    .mob Drywhisker Kobold
    .mob Drywhisker Digger
    .mob Drywhisker Surveyor
step
    .goto Arathi Highlands,84.31,30.95
    >>Click |cRXP_PICK_Iridescent Shards|r
    .turnin 642 >>Turn in The Princess Trapped
step
    .goto Arathi Highlands,84.31,30.95
    >>|cRXP_WARN_The next quests are for level 35 and up. If you're lower, do another zone of your level first|r
    .xp 35
step
    .goto Arathi Highlands,84.31,30.95
    >>Click |cRXP_PICK_Iridescent Shards|r
    .accept 651 >>Accept Stones of Binding
step
    .goto Arathi Highlands,74.24,33.92
    >>Talk to |cRXP_FRIENDLY_Drum Fel|r
    .accept 678 >>Accept Call to Arms
    .target Drum Fel
    *Only if you have done Call to Arms (677, in the 28-30 guide)
    .isQuestTurnedIn 677
step
    .goto Arathi Highlands,66.70,29.72
    >>Open |cRXP_PICK_Stone of East Binding|r. Loot |cRXP_LOOT_Cresting Key|r (Stones of Binding)
    .complete 651,2
step
    .goto Arathi Highlands,52.04,50.73
    >>Open |cRXP_PICK_Stone of Outer Binding|r. Loot |cRXP_LOOT_Thundering Key|r (Stones of Binding)
    .complete 651,3
step
    .goto Arathi Highlands,53.10,75.93
    >>Kill |cRXP_ENEMY_Boulderfist Brute|r (Call to Arms)
    >>Kill |cRXP_ENEMY_Boulderfist Magus|r (Call to Arms)
    .complete 678,1
    .complete 678,2
    .mob Boulderfist Brute
    .mob Boulderfist Magus
    .isOnQuest 678
step
    .goto Arathi Highlands,31.78,82.68
    >>Talk to |cRXP_FRIENDLY_Lolo the Lookout|r
    .accept 663 >>Accept Land Ho!
    .target Lolo the Lookout
step
    .goto Arathi Highlands,32.28,81.38
    >>Talk to |cRXP_FRIENDLY_Shakes O'Breen|r
    .turnin 663 >>Turn in Land Ho!
    .target Shakes O'Breen
step
    .goto Arathi Highlands,25.46,30.11
    >>Open |cRXP_PICK_Stone of West Binding|r. Loot |cRXP_LOOT_Burning Key|r (Stones of Binding)
    .complete 651,1
step
    .goto Arathi Highlands,36.23,57.38
    >>Click |cRXP_PICK_Stone of Inner Binding|r
    .turnin 651 >>Turn in Stones of Binding
step
    .goto Arathi Highlands,74.24,33.92
    >>Talk to |cRXP_FRIENDLY_Drum Fel|r
    .turnin 678 >>Turn in Call to Arms
    .target Drum Fel
    .isOnQuest 678
]])

-- Source: guides/horde/zones/31_35_Desolace.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-35
<< Horde
#name 31-35 Desolace (H)
#displayname 31-35 Desolace
#next 36-40 Desolace (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Desolace,60.86,61.86
    >>|cRXP_WARN_The quests in this guide are for level 31 and up. If you're lower, do another zone of your level first|r
    .xp 31
step
    .goto Desolace,60.86,61.86
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Kolkar of Desolace: from Regthar Deathgate in The Barrens
    +On my way
step
    .goto Desolace,60.86,61.86
    >>Talk to |cRXP_FRIENDLY_Smeed Scrabblescrew|r
    .accept 5561 >>Accept Kodo Roundup
    .target Smeed Scrabblescrew
step
    .goto Desolace,56.19,59.57
    >>Talk to |cRXP_FRIENDLY_Felgur Twocuts|r
    .turnin -1362,1 >>Turn in The Kolkar of Desolace if you have it
    .accept 1365 >>Accept Khan Dez'hepah
    .target Felgur Twocuts
step
    .goto Desolace,51.47,59.16
    >>Go to |cRXP_PICK_Aged Kodo|r, |cRXP_PICK_Dying Kodo|r or |cRXP_PICK_Ancient Kodo|r and do what the quest asks (Kodo Roundup)
    .complete 5561,1
    .use 13892
    .target Aged Kodo
    .target Dying Kodo
    .target Ancient Kodo
step
    .goto Desolace,55.41,55.81
    >>Talk to |cRXP_FRIENDLY_Nataka Longhorn|r
    .turnin -5361,1 >>Turn in Family Tree if you have it
    .accept 5386 >>Accept Catch of the Day (level 32)
    .target Nataka Longhorn
step
    .goto Desolace,72.94,46.68
    >>Kill |cRXP_ENEMY_Khan Dez'hepah|r. Loot |cRXP_LOOT_Khan Dez'hepah's Head|r (Khan Dez'hepah)
    .complete 1365,1
    .mob Khan Dez'hepah
step
    .goto Desolace,66.54,37.51
    >>Talk to |cRXP_FRIENDLY_Cork Gizelton|r
    .accept 5821 >>Accept Bodyguard for Hire
    .target Cork Gizelton
step
    .goto Desolace,67.17,56.62
    >>Escort Gizelton Caravan past Kolkar Centaur Village (Bodyguard for Hire)
    .complete 5821,1
step
    .goto Desolace,60.86,61.86
    >>Talk to |cRXP_FRIENDLY_Smeed Scrabblescrew|r
    .turnin 5561 >>Turn in Kodo Roundup
    .turnin 5821 >>Turn in Bodyguard for Hire
    .target Smeed Scrabblescrew
step
    .goto Desolace,56.19,59.57
    >>Talk to |cRXP_FRIENDLY_Felgur Twocuts|r
    .turnin 1365 >>Turn in Khan Dez'hepah
    .accept 1366 >>Accept Centaur Bounty
    .target Felgur Twocuts
step
    .goto Desolace,52.25,53.44
    >>Talk to |cRXP_FRIENDLY_Maurin Bonesplitter|r
    .accept 1482 >>Accept The Corrupter
    .target Maurin Bonesplitter
    *Only if you have done The Corrupter (1481, in the 28-30 guide)
    .isQuestTurnedIn 1481
step
    .goto Desolace,36.07,30.41
    >>Click |cRXP_PICK_Rackmore's Log|r
    .accept 6161 >>Accept Claim Rackmore's Treasure!
step
    .goto Desolace,30.76,55.71
    >>Kill |cRXP_ENEMY_Maraudine Mauler|r, |cRXP_ENEMY_Maraudine Windchaser|r or |cRXP_ENEMY_Maraudine Scout|r. Loot |cRXP_LOOT_Centaur Ear|r (Centaur Bounty)
    .complete 1366,1
    .mob Maraudine Mauler
    .mob Maraudine Windchaser
    .mob Maraudine Scout
step
    .goto Desolace,23.32,72.87
    >>Talk to |cRXP_FRIENDLY_Drulzegar Skraghook|r
    .accept 6143 >>Accept Other Fish to Fry (level 32)
    .target Drulzegar Skraghook
step
    .goto Desolace,21.89,78.97
    >>Kill |cRXP_ENEMY_Drysnap Crawler|r or |cRXP_ENEMY_Drysnap Pincer|r. Loot |cRXP_LOOT_Rackmore's Silver Key|r (Claim Rackmore's Treasure!)
    .complete 6161,1
    .mob Drysnap Crawler
    .mob Drysnap Pincer
step
    .goto Desolace,22.45,73.12
    >>Get |cRXP_LOOT_Bloodbelly Fish|r from |cRXP_FRIENDLY_Jinar'Zillen|r. You may have to buy it or do something for it (Catch of the Day)
    .complete 5386,1
    .target Jinar'Zillen
step
    .goto Desolace,22.64,71.97
    >>Talk to |cRXP_FRIENDLY_Mai'Lahii|r
    .accept 6142 >>Accept Clam Bait
    .target Mai'Lahii
step
    .goto Desolace,30.60,31.90
    >>Open |cRXP_PICK_Giant Softshell Clam|r. Loot |cRXP_LOOT_Soft-shelled Clam Meat|r (Clam Bait)
    .complete 6142,1
step
    .goto Desolace,31.97,18.97
    >>Kill |cRXP_ENEMY_Slitherblade Naga|r, |cRXP_ENEMY_Slitherblade Warrior|r or |cRXP_ENEMY_Slitherblade Myrmidon|r. Loot |cRXP_LOOT_Rackmore's Golden Key|r (Claim Rackmore's Treasure!)
    >>Kill |cRXP_ENEMY_Slitherblade Myrmidon|r (Other Fish to Fry)
    .complete 6161,2
    .complete 6143,1
    .mob Slitherblade Naga
    .mob Slitherblade Warrior
    .mob Slitherblade Myrmidon
step
    .goto Desolace,31.57,15.60
    >>Kill |cRXP_ENEMY_Slitherblade Oracle|r. Loot |cRXP_LOOT_Oracle Crystal|r (The Corrupter)
    .complete 1482,1
    .mob Slitherblade Oracle
    .isOnQuest 1482
step
    .goto Desolace,30.00,8.71
    >>Click |cRXP_PICK_Rackmore's Chest|r
    .turnin 6161 >>Turn in Claim Rackmore's Treasure!
step
    .goto Desolace,36.25,23.14
    >>Kill |cRXP_ENEMY_Slitherblade Naga|r (Other Fish to Fry)
    >>Kill |cRXP_ENEMY_Slitherblade Sorceress|r (Other Fish to Fry)
    .complete 6143,2
    .complete 6143,3
    .mob Slitherblade Naga
    .mob Slitherblade Sorceress
step
    .goto Desolace,55.00,26.20
    >>Click |cRXP_PICK_Mysterious Book|r
    .accept 79950 >>Accept Demons and You
step
    .goto Desolace,55.00,26.20
    >>Open |cRXP_PICK_Mysterious Book|r. Loot |cRXP_LOOT_Demons and You|r (Demons and You)
    *Demons and You: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 79950,1
step
    .goto Desolace,52.25,53.44
    >>Talk to |cRXP_FRIENDLY_Maurin Bonesplitter|r
    .turnin 1482 >>Turn in The Corrupter
    .target Maurin Bonesplitter
    .isOnQuest 1482
step
    .goto Desolace,52.25,53.44
    >>Talk to |cRXP_FRIENDLY_Maurin Bonesplitter|r
    .accept 1484 >>Accept The Corrupter
    .target Maurin Bonesplitter
    .isQuestTurnedIn 1482
step
    .goto Desolace,52.57,54.39
    >>Talk to |cRXP_FRIENDLY_Takata Steelblade|r
    .turnin 1484 >>Turn in The Corrupter
    .target Takata Steelblade
    .isOnQuest 1484
step
    .goto Desolace,55.41,55.81
    >>Talk to |cRXP_FRIENDLY_Nataka Longhorn|r
    .turnin 5386 >>Turn in Catch of the Day
    .target Nataka Longhorn
step
    .goto Desolace,56.19,59.57
    >>Talk to |cRXP_FRIENDLY_Felgur Twocuts|r
    .turnin 1366 >>Turn in Centaur Bounty
    .target Felgur Twocuts
step
    .goto Desolace,23.32,72.87
    >>Talk to |cRXP_FRIENDLY_Drulzegar Skraghook|r
    .turnin 6143 >>Turn in Other Fish to Fry
    .target Drulzegar Skraghook
step
    .goto Desolace,22.64,71.97
    >>Talk to |cRXP_FRIENDLY_Mai'Lahii|r
    .turnin 6142 >>Turn in Clam Bait
    .target Mai'Lahii
step
    .goto Desolace,25.82,68.21
    >>|cRXP_WARN_The next quests are for level 35 and up. If you're lower, do another zone of your level first|r
    .xp 35
step
    .goto Desolace,25.82,68.21
    >>Talk to |cRXP_FRIENDLY_Taiga Wisemane|r
    .accept 5381 >>Accept Hand of Iruxos
    .target Taiga Wisemane
step
    .goto Desolace,45.40,75.29
    >>Talk to |cRXP_FRIENDLY_Rigger Gizelton|r
    .accept 5943 >>Accept Gizelton Caravan
    .target Rigger Gizelton
step
    .goto Desolace,55.69,67.79
    >>Escort Gizelton Caravan past Mannoroc Coven (Gizelton Caravan)
    .complete 5943,1
step
    .goto Desolace,60.86,61.86
    >>Talk to |cRXP_FRIENDLY_Smeed Scrabblescrew|r
    .turnin 5943 >>Turn in Gizelton Caravan
    .target Smeed Scrabblescrew
step
    .goto Desolace,55.00,26.60
    >>Kill |cRXP_ENEMY_Demon Spirit|r. Loot |cRXP_LOOT_Demon Box|r. You need |cRXP_LOOT_Demon Pick|r for this, which the quest gives you (Hand of Iruxos)
    .complete 5381,1
    .use 14523
    .mob Demon Spirit
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .turnin -93464,1 >>Turn in The Visiting Mage if you have it
    .target Azore Aldamort
    .isOnQuest 93464
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .accept 6027 >>Accept Book of the Ancients
    .target Azore Aldamort
    *Only if you have done Sceptre of Light (5741, in the 28-30 guide)
    .isQuestTurnedIn 5741
step
    .goto Desolace,28.24,6.67
    >>Kill |cRXP_ENEMY_Lord Kragaru|r. Loot |cRXP_LOOT_Book of the Ancients|r. You need |cRXP_LOOT_Gem of the Serpent|r for this, which the quest gives you (Book of the Ancients)
    .complete 6027,1
    .use 15766
    .mob Lord Kragaru
    .isOnQuest 6027
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .turnin 6027 >>Turn in Book of the Ancients
    .target Azore Aldamort
    .isOnQuest 6027
step
    .goto Desolace,25.82,68.21
    >>Talk to |cRXP_FRIENDLY_Taiga Wisemane|r
    .turnin 5381 >>Turn in Hand of Iruxos
    .accept 5581 >>Accept Portals of the Legion
    .target Taiga Wisemane
step
    .goto Desolace,51.40,71.60
    >>Go to |cRXP_PICK_Demon Portal Guardian|r and do what the quest asks (Portals of the Legion)
    .complete 5581,1
    .use 14547
    .target Demon Portal Guardian
step
    .goto Desolace,25.82,68.21
    >>Talk to |cRXP_FRIENDLY_Taiga Wisemane|r
    .turnin 5581 >>Turn in Portals of the Legion
    .target Taiga Wisemane
]])

-- Source: guides/horde/zones/31_35_Stranglethorn_Vale.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-35
<< Horde
#name 31-35 Stranglethorn Vale (H)
#displayname 31-35 Stranglethorn Vale
#next 36-40 Stranglethorn Vale (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,35.62,10.62
    >>|cRXP_WARN_The quests in this guide are for level 31 and up. If you're lower, do another zone of your level first|r
    .xp 31
step
    .goto Stranglethorn Vale,35.62,10.62
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Goblin Sponsorship: from Gazlowe in The Barrens
    +On my way
step
    .goto Stranglethorn Vale,35.62,10.62
    >>Talk to |cRXP_FRIENDLY_Ajeck Rouack|r
    .accept 187 >>Accept Tiger Mastery
    .target Ajeck Rouack
    *Only if you have done Tiger Mastery (186, in the 28-30 guide)
    .isQuestTurnedIn 186
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .accept 194 >>Accept Raptor Mastery
    .target Hemet Nesingwary
    *Only if you have done Welcome to the Jungle (583, in the 28-30 guide)
    .isQuestTurnedIn 583
step
    .goto Stranglethorn Vale,31.47,12.88
    >>Click |cRXP_PICK_Thoroughly Scavenged Supplies|r
    .accept 97328 >>Accept Anything of Value
step
    .goto Stranglethorn Vale,33.53,18.31
    >>Kill |cRXP_ENEMY_Elder Stranglethorn Tiger|r (Tiger Mastery)
    .complete 187,1
    .mob Elder Stranglethorn Tiger
    .isOnQuest 187
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .turnin -1240,1 >>Turn in The Troll Witchdoctor if you have it
    .accept 596 >>Accept Bloody Bone Necklaces
    .accept 629 >>Accept The Vile Reef
    .target Kin'weelay
    *The Vile Reef: needed for quests in The Drowned City
step
    .goto Stranglethorn Vale,32.16,27.72
    >>Talk to |cRXP_FRIENDLY_Nimboya|r
    .accept 581 >>Accept Hunt for Yenniku
    .target Nimboya
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r
    .accept 568 >>Accept The Defense of Grom'gol (level 33)
    .target Commander Aggro'gosh
step
    .goto Stranglethorn Vale,24.82,23.03
    >>Open |cRXP_PICK_Gri'lek the Wanderer|r. Loot |cRXP_LOOT_Tablet Shard|r (The Vile Reef)
    .complete 629,1
step
    .goto Stranglethorn Vale,24.76,16.07
    >>Kill |cRXP_ENEMY_Stranglethorn Raptor|r (Raptor Mastery)
    .complete 194,1
    .mob Stranglethorn Raptor
    .isOnQuest 194
step
    .goto Stranglethorn Vale,23.46,12.79
    >>Talk to |cRXP_FRIENDLY_Zimmix Sputterspark|r
    .accept 97329 >>Accept Where's the Key?
    .target Zimmix Sputterspark
step
    .goto Stranglethorn Vale,24.79,10.98
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Primitive Key|r (Where's the Key?)
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Bloodscalp Tusk|r (Hunt for Yenniku)
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Bloody Bone Necklace|r (Bloody Bone Necklaces)
    >>Open |cRXP_PICK_Stolen Shipment|r. Loot |cRXP_LOOT_Stolen Shipment|r (Anything of Value)
    .complete 97329,1
    .complete 581,1
    .complete 596,1
    .complete 97328,1
    .mob Bloodscalp Mystic
    .mob Bloodscalp Scout
    .mob Bloodscalp Hunter
step
    .goto Stranglethorn Vale,23.46,12.79
    >>Talk to |cRXP_FRIENDLY_Zimmix Sputterspark|r
    .turnin 97329 >>Turn in Where's the Key?
    .accept 97331 >>Accept Zimmix's Great Escape
    .target Zimmix Sputterspark
step
    .goto Stranglethorn Vale,26.85,11.42
    >>Escort Zimmix Sputterspark to safety (Zimmix's Great Escape)
    .complete 97331,1
step
    .goto Stranglethorn Vale,35.62,10.62
    >>Talk to |cRXP_FRIENDLY_Ajeck Rouack|r
    .turnin 187 >>Turn in Tiger Mastery
    .target Ajeck Rouack
    .isOnQuest 187
step
    .goto Stranglethorn Vale,35.62,10.62
    >>Talk to |cRXP_FRIENDLY_Ajeck Rouack|r
    .accept 188 >>Accept Tiger Mastery
    .target Ajeck Rouack
    .isQuestTurnedIn 187
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 194 >>Turn in Raptor Mastery
    .target Hemet Nesingwary
    .isOnQuest 194
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .accept 195 >>Accept Raptor Mastery
    .target Hemet Nesingwary
    .isQuestTurnedIn 194
step
    .goto Stranglethorn Vale,31.47,15.50
    >>Kill |cRXP_ENEMY_Sin'Dall|r. Loot |cRXP_LOOT_Paw of Sin'Dall|r (Tiger Mastery)
    .complete 188,1
    .mob Sin'Dall
    .isOnQuest 188
step
    .goto Stranglethorn Vale,32.06,23.79
    >>Kill |cRXP_ENEMY_Lashtail Raptor|r (The Defense of Grom'gol)
    .complete 568,1
    .mob Lashtail Raptor
step
    .goto Stranglethorn Vale,32.06,23.79
    >>Kill |cRXP_ENEMY_Lashtail Raptor|r (Raptor Mastery)
    .complete 195,1
    .mob Lashtail Raptor
    .isOnQuest 195
step
    .goto Stranglethorn Vale,32.16,27.72
    >>Talk to |cRXP_FRIENDLY_Nimboya|r
    .turnin 581 >>Turn in Hunt for Yenniku
    .accept 582 >>Accept Headhunting
    .accept 638 >>Accept Trollbane (level 32)
    .target Nimboya
    *Trollbane: keep it, you turn it in when you go to Zengu in Arathi Highlands
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r
    .turnin 568 >>Turn in The Defense of Grom'gol
    .accept 569 >>Accept The Defense of Grom'gol (level 33)
    .target Commander Aggro'gosh
step
    .goto Stranglethorn Vale,26.35,73.56
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Lozgil|r
    .turnin 97331 >>Turn in Zimmix's Great Escape
    .turnin 97328 >>Turn in Anything of Value
    .turnin -1180,1 >>Turn in Goblin Sponsorship if you have it
    .target Wharfmaster Lozgil
step
    .goto Stranglethorn Vale,26.35,73.56
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Lozgil|r
    .accept 1181 >>Accept Goblin Sponsorship
    .target Wharfmaster Lozgil
    *Only if you have done Goblin Sponsorship (1180, starts in The Barrens)
    .isQuestTurnedIn 1180
step
    .goto Stranglethorn Vale,27.23,76.87
    >>Talk to |cRXP_FRIENDLY_Baron Revilgaz|r
    .turnin 1181 >>Turn in Goblin Sponsorship
    .target Baron Revilgaz
    .isOnQuest 1181
step
    .goto Stranglethorn Vale,27.23,76.87
    >>Talk to |cRXP_FRIENDLY_Baron Revilgaz|r
    .accept 1182 >>Accept Goblin Sponsorship
    .target Baron Revilgaz
    .isQuestTurnedIn 1181
step
    .goto Stranglethorn Vale,27.00,77.13
    >>Talk to |cRXP_FRIENDLY_Kebok|r
    .accept 213 >>Accept Hostile Takeover
    .accept 189 >>Accept Bloodscalp Ears
    .target Kebok
step
    .goto Stranglethorn Vale,27.12,77.21
    >>Talk to |cRXP_FRIENDLY_Crank Fizzlebub|r
    .accept 605 >>Accept Singing Blue Shards
    .target Crank Fizzlebub
step
    .goto Stranglethorn Vale,27.60,77.48
    >>Talk to |cRXP_FRIENDLY_Scooty|r
    .turnin -2904,1 >>Turn in A Fine Mess if you have it
    .turnin -2842,1 >>Turn in Chief Engineer Scooty if you have it
    .target Scooty
    .isOnQuest 2904,2842
step
    .goto Stranglethorn Vale,27.60,77.48
    >>Talk to |cRXP_FRIENDLY_Scooty|r
    .accept 2843 >>Accept Gnomer-gooooone!
    .target Scooty
    *Gnomer-gooooone!: a quest of Gnomeregan, done there or close by
    *Only if you have done Chief Engineer Scooty (2842, starts in Orgrimmar)
    .isQuestTurnedIn 2842
step
    .goto Stranglethorn Vale,27.60,77.48
    >>Talk to |cRXP_FRIENDLY_Scooty|r again (Gnomer-gooooone!)
    .complete 2843,1
    .target Scooty
    .isOnQuest 2843
step
    .goto Stranglethorn Vale,27.60,77.48
    >>Talk to |cRXP_FRIENDLY_Scooty|r
    .turnin 2843 >>Turn in Gnomer-gooooone!
    .target Scooty
    .isOnQuest 2843
step
    .goto Stranglethorn Vale,28.29,77.59
    >>Talk to |cRXP_FRIENDLY_Drizzlik|r
    .accept 577 >>Accept Some Assembly Required
    .target Drizzlik
    *Only if you have done Supply and Demand (575, in the 28-30 guide)
    .isQuestTurnedIn 575
step
    .goto Stranglethorn Vale,41.50,50.86
    >>Click |cRXP_PICK_Research Notes|r
    .accept 79535 >>Accept Basilisks: Should Petrification be Feared?
step
    .goto Stranglethorn Vale,41.50,50.86
    >>Open |cRXP_PICK_Research Notes|r. Loot |cRXP_LOOT_Basilisks: Should Petrification be Feared?|r (Basilisks: Should Petrification be Feared?)
    *Basilisks: Should Petrification be Feared?: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 79535,1
step
    .goto Stranglethorn Vale,42.67,47.82
    >>Kill |cRXP_ENEMY_Ironjaw Basilisk|r or |cRXP_ENEMY_Thrashtail Basilisk|r. Loot |cRXP_LOOT_Singing Crystal Shard|r (Singing Blue Shards)
    .complete 605,1
    .mob Ironjaw Basilisk
    .mob Thrashtail Basilisk
step
    .goto Stranglethorn Vale,37.17,30.81
    >>Kill |cRXP_ENEMY_Mosh'Ogg Witch Doctor|r (The Defense of Grom'gol)
    >>Kill |cRXP_ENEMY_Mosh'Ogg Brute|r (The Defense of Grom'gol)
    .complete 569,2
    .complete 569,1
    .mob Mosh'Ogg Witch Doctor
    .mob Mosh'Ogg Brute
step
    .goto Stranglethorn Vale,44.23,20.09
    >>Kill |cRXP_ENEMY_Venture Co. Geologist|r. Loot |cRXP_LOOT_Tumbled Crystal|r (Hostile Takeover)
    .complete 213,1
    .mob Venture Co. Geologist
step
    .goto Stranglethorn Vale,43.33,20.33
    >>Open |cRXP_PICK_Cozzle's Footlocker|r. Loot |cRXP_LOOT_Fuel Regulator Blueprints|r (Goblin Sponsorship)
    .complete 1182,1
    .isOnQuest 1182
step
    .goto Stranglethorn Vale,41.35,19.11
    >>Kill |cRXP_ENEMY_Snapjaw Crocolisk|r. Loot |cRXP_LOOT_Snapjaw Crocolisk Skin|r (Some Assembly Required)
    .complete 577,1
    .mob Snapjaw Crocolisk
    .isOnQuest 577
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 195 >>Turn in Raptor Mastery
    .target Hemet Nesingwary
    .isOnQuest 195
step
    .goto Stranglethorn Vale,35.62,10.62
    >>Talk to |cRXP_FRIENDLY_Ajeck Rouack|r
    .turnin 188 >>Turn in Tiger Mastery
    .target Ajeck Rouack
    .isOnQuest 188
step
    .goto Stranglethorn Vale,24.79,10.98
    >>Kill |cRXP_ENEMY_Bloodscalp Headhunter|r. Loot |cRXP_LOOT_Shrunken Head|r (Headhunting)
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Bloodscalp Ear|r (Bloodscalp Ears)
    .complete 582,1
    .complete 189,1
    .mob Bloodscalp Headhunter
    .mob Bloodscalp Mystic
    .mob Bloodscalp Scout
    .mob Bloodscalp Hunter
step
    .goto Stranglethorn Vale,32.16,27.72
    >>Talk to |cRXP_FRIENDLY_Nimboya|r
    .turnin 582 >>Turn in Headhunting
    .target Nimboya
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 596 >>Turn in Bloody Bone Necklaces
    .turnin 629 >>Turn in The Vile Reef
    .target Kin'weelay
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r
    .turnin 569 >>Turn in The Defense of Grom'gol
    .target Commander Aggro'gosh
step
    .goto Stranglethorn Vale,27.23,76.87
    >>Talk to |cRXP_FRIENDLY_Baron Revilgaz|r
    .turnin 1182 >>Turn in Goblin Sponsorship
    .target Baron Revilgaz
    .isOnQuest 1182
step
    .goto Stranglethorn Vale,27.23,76.87
    >>Talk to |cRXP_FRIENDLY_Baron Revilgaz|r
    .accept 1183 >>Accept Goblin Sponsorship
    .target Baron Revilgaz
    *Goblin Sponsorship: keep it, you turn it in when you go to Pozzik in Thousand Needles
    .isQuestTurnedIn 1182
step
    .goto Stranglethorn Vale,27.00,77.13
    >>Talk to |cRXP_FRIENDLY_Kebok|r
    .turnin 189 >>Turn in Bloodscalp Ears
    .turnin 213 >>Turn in Hostile Takeover
    .target Kebok
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .turnin -1115,1 >>Turn in The Rumormonger if you have it
    .turnin -1116,1 >>Turn in Dream Dust in the Swamp if you have it
    .target Krazek
    .isOnQuest 1115,1116
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .accept 1117 >>Accept Rumors for Kravel
    .target Krazek
    *Rumors for Kravel: keep it, you turn it in when you go to Kravel Koalbeard in Thousand Needles
    *Only if you have done Dream Dust in the Swamp (1116, done in Swamp of Sorrows)
    .isQuestTurnedIn 1116
step
    .goto Stranglethorn Vale,27.12,77.21
    >>Talk to |cRXP_FRIENDLY_Crank Fizzlebub|r
    .turnin 605 >>Turn in Singing Blue Shards
    .target Crank Fizzlebub
step
    .goto Stranglethorn Vale,28.29,77.59
    >>Talk to |cRXP_FRIENDLY_Drizzlik|r
    .turnin 577 >>Turn in Some Assembly Required
    .target Drizzlik
    .isOnQuest 577
step
    .goto Stranglethorn Vale,28.29,77.59
    >>|cRXP_WARN_The next quests are for level 35 and up. If you're lower, do another zone of your level first|r
    .xp 35
step
    .goto Stranglethorn Vale,28.29,77.59
    >>Talk to |cRXP_FRIENDLY_Drizzlik|r
    .accept 628 >>Accept Excelsior
    .target Drizzlik
    .isQuestTurnedIn 577
step
    .goto Stranglethorn Vale,44.27,7.90
    >>Talk to |cRXP_FRIENDLY_Wendel Mathers|r
    .accept 97047 >>Accept The Cook in the Cage
    .target Wendel Mathers
step
    .goto Stranglethorn Vale,48.72,5.81
    >>Kill |cRXP_ENEMY_Kurzen Elite|r or |cRXP_ENEMY_Kurzen Subchief|r. Loot |cRXP_LOOT_Compound Cage Key|r (The Cook in the Cage)
    .complete 97047,1
    .mob Kurzen Elite
    .mob Kurzen Subchief
step
    .goto Stranglethorn Vale,49.58,7.77
    >>Open |cRXP_PICK_Kurzen Supply Crate|r. Loot |cRXP_LOOT_Kurzen Fighter's Uniform|r (The Cook in the Cage)
    .complete 97047,2
step
    .goto Stranglethorn Vale,44.27,7.90
    >>Talk to |cRXP_FRIENDLY_Wendel Mathers|r
    .turnin 97047 >>Turn in The Cook in the Cage
    .accept 97048 >>Accept Returning to Port
    .target Wendel Mathers
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Talk to |cRXP_FRIENDLY_Sir S. J. Erlgadin|r
    .accept 192 >>Accept Panther Mastery
    .target Sir S. J. Erlgadin
    *Only if you have done Panther Mastery (191, in the 28-30 guide)
    .isQuestTurnedIn 191
step
    .goto Stranglethorn Vale,32.77,28.45
    >>Talk to |cRXP_FRIENDLY_Gemmil|r
    .accept 97453 >>Accept Weed Whacked
    .target Gemmil
step
    .goto Stranglethorn Vale,32.12,29.24
    >>Talk to |cRXP_FRIENDLY_Far Seer Mok'thardin|r
    .accept 570 >>Accept Mok'thardin's Enchantment
    .target Far Seer Mok'thardin
step
    .goto Stranglethorn Vale,38.67,38.61
    >>Kill |cRXP_ENEMY_Shadowmaw Panther|r. Loot |cRXP_LOOT_Shadowmaw Claw|r (Mok'thardin's Enchantment)
    .complete 570,1
    .mob Shadowmaw Panther
step
    .goto Stranglethorn Vale,38.67,38.61
    >>Kill |cRXP_ENEMY_Shadowmaw Panther|r (Panther Mastery)
    .complete 192,1
    .mob Shadowmaw Panther
    .isOnQuest 192
step
    .goto Stranglethorn Vale,38.67,38.61
    >>Kill |cRXP_ENEMY_Stranglethorn Tigress|r. Loot |cRXP_LOOT_Pristine Tigress Fang|r (Mok'thardin's Enchantment)
    .complete 570,2
    .mob Stranglethorn Tigress
step
    .goto Stranglethorn Vale,33.82,28.54
    >>Kill |cRXP_ENEMY_Carnivorous Weed|r (Weed Whacked)
    .complete 97453,1
    .mob Carnivorous Weed
step
    .goto Stranglethorn Vale,32.70,29.23
    >>Talk to |cRXP_FRIENDLY_Nerrist|r
    .turnin 97453 >>Turn in Weed Whacked
    .target Nerrist
step
    .goto Stranglethorn Vale,32.12,29.24
    >>Talk to |cRXP_FRIENDLY_Far Seer Mok'thardin|r
    .turnin 570 >>Turn in Mok'thardin's Enchantment
    .target Far Seer Mok'thardin
step
    .goto Stranglethorn Vale,29.83,25.48
    >>Kill |cRXP_ENEMY_Elder Saltwater Crocolisk|r (elite, bring help). Loot |cRXP_LOOT_Elder Crocolisk Skin|r (Excelsior)
    .complete 628,1
    .mob Elder Saltwater Crocolisk
    .isOnQuest 628
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Talk to |cRXP_FRIENDLY_Sir S. J. Erlgadin|r
    .turnin 192 >>Turn in Panther Mastery
    .target Sir S. J. Erlgadin
    .isOnQuest 192
step
    .goto Stranglethorn Vale,27.69,76.66
    >>Talk to |cRXP_FRIENDLY_Captain Aransas|r
    .turnin 97048 >>Turn in Returning to Port
    .target Captain Aransas
step
    .goto Stranglethorn Vale,28.29,77.59
    >>Talk to |cRXP_FRIENDLY_Drizzlik|r
    .turnin 628 >>Turn in Excelsior
    .target Drizzlik
    .isOnQuest 628
]])

-- Source: guides/horde/zones/32_35_Badlands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-35
<< Horde
#name 32-35 Badlands (H)
#displayname 32-35 Badlands
#next 36-45 Badlands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Badlands,42.39,52.93
    >>Talk to |cRXP_FRIENDLY_Rigglefuzz|r
    .accept 705 >>Accept Pearl Diving
    .accept 2418 >>Accept Power Stones
    .target Rigglefuzz
    *Power Stones: a quest of Uldaman, done there or close by
step
    .goto Badlands,56.70,39.90
    >>Click |cRXP_PICK_Scrolls|r
    .accept 79951 >>Accept Mummies: A Guide to the Unsavory Undead
step
    .goto Badlands,56.70,39.90
    >>Open |cRXP_PICK_Scrolls|r. Loot |cRXP_LOOT_Mummies: A Guide to the Unsavory Undead|r (Mummies: A Guide to the Unsavory Undead)
    *Mummies: A Guide to the Unsavory Undead: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 79951,1
step
    .goto Badlands,47.40,10.80
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help). Loot |cRXP_LOOT_Dentrium Power Stone|r (Power Stones)
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help). Loot |cRXP_LOOT_An'Alleum Power Stone|r (Power Stones)
    .complete 2418,1
    .complete 2418,2
    .mob Shadowforge Digger
    .mob Shadowforge Surveyor
    .mob Shadowforge Ruffian
step
    .goto Stranglethorn Vale,25.30,27.50
    >>Open |cRXP_PICK_Giant Clam|r. Loot |cRXP_LOOT_Blue Pearl|r (Pearl Diving)
    .complete 705,1
step
    .goto Badlands,42.39,52.93
    >>Talk to |cRXP_FRIENDLY_Rigglefuzz|r
    .turnin 2418 >>Turn in Power Stones
    .turnin 705 >>Turn in Pearl Diving
    .target Rigglefuzz
step
    .goto Badlands,25.95,44.87
    >>|cRXP_WARN_The next quests are for level 35 and up. If you're lower, do another zone of your level first|r
    .xp 35
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .accept 710 >>Accept Study of the Elements: Rock
    .accept 713 >>Accept Coolant Heads Prevail
    .target Lotwil Veriatus
step
    .goto Badlands,25.95,44.87
    >>Bring |cRXP_LOOT_Frost Oil|r: from the auction house, a vendor or a profession (Coolant Heads Prevail)
    *The arrow points to your next stop
    .complete 713,1
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 713 >>Turn in Coolant Heads Prevail
    .accept 714 >>Accept Gyro... What?
    .target Lotwil Veriatus
step
    .goto Badlands,25.95,44.87
    >>Bring |cRXP_LOOT_Gyrochronatom|r: from the auction house, a vendor or a profession (Gyro... What?)
    *The arrow points to your next stop
    .complete 714,1
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 714 >>Turn in Gyro... What?
    .target Lotwil Veriatus
step
    .goto Badlands,25.82,44.24
    >>Talk to |cRXP_FRIENDLY_Lucien Tosselwrench|r
    .accept 715 >>Accept Liquid Stone
    .target Lucien Tosselwrench
step
    .goto Badlands,25.82,44.24
    >>Bring |cRXP_LOOT_Lesser Invisibility Potion|r: from the auction house, a vendor or a profession (Liquid Stone)
    >>Bring |cRXP_LOOT_Healing Potion|r: from the auction house, a vendor or a profession (Liquid Stone)
    *The arrow points to your next stop
    .complete 715,2
    .complete 715,1
step
    .goto Badlands,25.82,44.24
    >>Talk to |cRXP_FRIENDLY_Lucien Tosselwrench|r
    .turnin 715 >>Turn in Liquid Stone
    .target Lucien Tosselwrench
step
    .goto Badlands,17.69,41.30
    >>Kill |cRXP_ENEMY_Lesser Rock Elemental|r. Loot |cRXP_LOOT_Small Stone Shard|r (Study of the Elements: Rock)
    .complete 710,1
    .mob Lesser Rock Elemental
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 710 >>Turn in Study of the Elements: Rock
    .target Lotwil Veriatus
]])

-- Source: guides/horde/zones/32_35_Dustwallow_Marsh.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-35
<< Horde
#name 32-35 Dustwallow Marsh (H)
#displayname 32-35 Dustwallow Marsh
#next 37-40 Dustwallow Marsh (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Dustwallow Marsh,29.63,48.62
    >>Click |cRXP_PICK_Black Shield|r
    .accept 1251 >>Accept The Black Shield
step
    .goto Dustwallow Marsh,29.83,48.24
    >>Click |cRXP_PICK_Theramore Guard Badge|r
    .accept 1269 >>Accept Lieutenant Paval Reethe
step
    .goto Dustwallow Marsh,29.70,47.64
    >>Click |cRXP_PICK_Hoofprints|r
    .accept 1268 >>Accept Suspicious Hoofprints
step
    .goto Dustwallow Marsh,35.15,38.26
    >>Talk to |cRXP_FRIENDLY_Mudcrush Durtfeet|r
    .accept 1177 >>Accept Hungry!
    .target Mudcrush Durtfeet
step
    .goto Dustwallow Marsh,36.42,31.88
    >>Talk to |cRXP_FRIENDLY_Krog|r
    .turnin 1251 >>Turn in The Black Shield
    .turnin 1268 >>Turn in Suspicious Hoofprints
    .turnin 1269 >>Turn in Lieutenant Paval Reethe
    .accept 1321 >>Accept The Black Shield
    .target Krog
step
    .goto Dustwallow Marsh,35.21,30.66
    >>Talk to |cRXP_FRIENDLY_Nazeer Bloodpike|r
    .accept 1201 >>Accept Theramore Spies
    .target Nazeer Bloodpike
step
    .goto Dustwallow Marsh,36.53,30.79
    >>Talk to |cRXP_FRIENDLY_Do'gol|r
    .turnin 1321 >>Turn in The Black Shield
    .accept 1322 >>Accept The Black Shield
    .target Do'gol
step
    .goto Dustwallow Marsh,40.94,25.52
    >>Kill |cRXP_ENEMY_Theramore Infiltrator|r (Theramore Spies)
    .complete 1201,1
    .mob Theramore Infiltrator
step
    .goto Dustwallow Marsh,46.88,17.52
    >>Talk to |cRXP_FRIENDLY_"Stinky" Ignatz|r
    .accept 1270 >>Accept Stinky's Escape
    .target "Stinky" Ignatz
step
    .goto Dustwallow Marsh,48.87,24.58
    >>Help Stinky find Bogbean Leaves (Stinky's Escape)
    *Stinky's Escape: keep it, you turn it in when you go to Mebok Mizzyrix in The Barrens
    .complete 1270,1
step
    .goto Dustwallow Marsh,55.44,26.27
    >>Talk to |cRXP_FRIENDLY_"Swamp Eye" Jarl|r
    .accept 1218 >>Accept Soothing Spices
    .target "Swamp Eye" Jarl
step
    .goto Dustwallow Marsh,55.44,26.27
    >>Bring |cRXP_LOOT_Soothing Spices|r: from the auction house, a vendor or a profession (Soothing Spices)
    *The arrow points to your next stop
    .complete 1218,1
step
    .goto Dustwallow Marsh,55.44,26.27
    >>Talk to |cRXP_FRIENDLY_"Swamp Eye" Jarl|r
    .turnin 1218 >>Turn in Soothing Spices
    .accept 1206 >>Accept Jarl Needs Eyes
    .target "Swamp Eye" Jarl
step
    .goto Dustwallow Marsh,55.44,25.92
    >>Click |cRXP_PICK_Loose Dirt|r
    .accept 1238 >>Accept The Lost Report
step
    .goto Dustwallow Marsh,57.20,20.80
    >>Click |cRXP_PICK_Waterlogged Book|r
    .accept 79952 >>Accept RwlRwlRwlRwl!
step
    .goto Dustwallow Marsh,57.20,20.80
    >>Open |cRXP_PICK_Waterlogged Book|r. Loot |cRXP_LOOT_RwlRwlRwlRwl!|r (RwlRwlRwlRwl!)
    >>Kill |cRXP_ENEMY_Mirefin Murloc|r, |cRXP_ENEMY_Mirefin Puddlejumper|r or |cRXP_ENEMY_Mirefin Coastrunner|r. Loot |cRXP_LOOT_Mirefin Head|r (Hungry!)
    *RwlRwlRwlRwl!: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 79952,1
    .complete 1177,1
    .mob Mirefin Murloc
    .mob Mirefin Puddlejumper
    .mob Mirefin Coastrunner
step
    .goto Dustwallow Marsh,32.32,22.29
    >>Kill |cRXP_ENEMY_Darkmist Silkspinner|r, |cRXP_ENEMY_Darkmist Spider|r or |cRXP_ENEMY_Darkmist Lurker|r. Loot |cRXP_LOOT_Unpopped Darkmist Eye|r (Jarl Needs Eyes)
    .complete 1206,1
    .mob Darkmist Silkspinner
    .mob Darkmist Spider
    .mob Darkmist Lurker
step
    .goto Dustwallow Marsh,35.21,30.66
    >>Talk to |cRXP_FRIENDLY_Nazeer Bloodpike|r
    .turnin 1201 >>Turn in Theramore Spies
    .turnin 1238 >>Turn in The Lost Report
    .accept 1202 >>Accept The Theramore Docks
    .target Nazeer Bloodpike
step
    .goto Dustwallow Marsh,35.15,38.26
    >>Talk to |cRXP_FRIENDLY_Mudcrush Durtfeet|r
    .turnin 1177 >>Turn in Hungry!
    .target Mudcrush Durtfeet
step
    .goto Dustwallow Marsh,40.96,36.69
    >>Talk to |cRXP_FRIENDLY_Ogron|r
    .accept 1273 >>Accept Questioning Reethe
    .target Ogron
step
    .goto Dustwallow Marsh,42.65,38.07
    >>Go to |cRXP_PICK_Paval Reethe|r and do what the quest asks (Questioning Reethe)
    .complete 1273,1
    .target Paval Reethe
step
    .goto Dustwallow Marsh,45.97,41.29
    >>Kill |cRXP_ENEMY_Darkfang Creeper|r. Loot |cRXP_LOOT_Acidic Venom Sac|r (The Black Shield)
    .complete 1322,1
    .mob Darkfang Creeper
step
    .goto Dustwallow Marsh,71.53,51.19
    >>Open |cRXP_PICK_Captain's Footlocker|r. Loot |cRXP_LOOT_Captain's Documents|r (The Theramore Docks)
    .complete 1202,1
step
    .goto Dustwallow Marsh,55.44,26.27
    >>Talk to |cRXP_FRIENDLY_"Swamp Eye" Jarl|r
    .turnin 1206 >>Turn in Jarl Needs Eyes
    .accept 1203 >>Accept Jarl Needs a Blade
    .target "Swamp Eye" Jarl
step
    .goto Dustwallow Marsh,55.44,26.27
    >>Bring |cRXP_LOOT_Moonsteel Broadsword|r: from the auction house, a vendor or a profession (Jarl Needs a Blade)
    *The arrow points to your next stop
    .complete 1203,1
step
    .goto Dustwallow Marsh,55.44,26.27
    >>Talk to |cRXP_FRIENDLY_"Swamp Eye" Jarl|r
    .turnin 1203 >>Turn in Jarl Needs a Blade
    .target "Swamp Eye" Jarl
step
    .goto Dustwallow Marsh,55.44,25.92
    >>Click |cRXP_PICK_Loose Dirt|r
    .accept 1239 >>Accept The Severed Head
step
    .goto Dustwallow Marsh,36.53,30.79
    >>Talk to |cRXP_FRIENDLY_Do'gol|r
    .turnin 1322 >>Turn in The Black Shield
    .accept 1323 >>Accept The Black Shield
    .target Do'gol
step
    .goto Dustwallow Marsh,36.42,31.88
    >>Talk to |cRXP_FRIENDLY_Krog|r
    .turnin 1273 >>Turn in Questioning Reethe
    .turnin 1323 >>Turn in The Black Shield
    .accept 1276 >>Accept The Black Shield
    .target Krog
    *The Black Shield: keep it, you turn it in when you go to Mosarn in Thunder Bluff
step
    .goto Dustwallow Marsh,35.21,30.66
    >>Talk to |cRXP_FRIENDLY_Nazeer Bloodpike|r
    .turnin 1239 >>Turn in The Severed Head
    .turnin 1202 >>Turn in The Theramore Docks
    .accept 1240 >>Accept The Troll Witchdoctor
    .target Nazeer Bloodpike
    *The Troll Witchdoctor: keep it, you turn it in when you go to Kin'weelay in Stranglethorn Vale
]])

-- Source: guides/horde/zones/32_35_Swamp_of_Sorrows.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-35
<< Horde
#name 32-35 Swamp of Sorrows (H)
#displayname 32-35 Swamp of Sorrows
#next 36-40 Swamp of Sorrows (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Swamp of Sorrows,24.72,32.64
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Dream Dust in the Swamp: level 33, from Krazek in Stranglethorn Vale
    +On my way
step
    .goto Swamp of Sorrows,24.72,32.64
    >>Talk to |cRXP_FRIENDLY_Karana|r
    .accept 93429 >>Accept Blood of My Blood
    .target Karana
step
    .goto Swamp of Sorrows,25.98,31.40
    >>Talk to |cRXP_FRIENDLY_Magtoor|r
    .accept 1389 >>Accept Draenethyst Crystals
    .target Magtoor
step
    .goto Swamp of Sorrows,26.51,30.35
    >>Talk to |cRXP_FRIENDLY_Pelluk|r
    .accept 93430 >>Accept Taking the Bait Back
    .target Pelluk
step
    .goto Swamp of Sorrows,54.81,29.97
    >>Kill |cRXP_ENEMY_Lost One Fisherman|r. Loot |cRXP_LOOT_Lucky Lure|r (Taking the Bait Back)
    .complete 93430,1
    .mob Lost One Fisherman
step
    .goto Swamp of Sorrows,57.41,24.94
    >>Open |cRXP_PICK_Draenethyst Crystals|r. Loot |cRXP_LOOT_Draenethyst Crystal|r (Draenethyst Crystals)
    >>Kill |cRXP_ENEMY_Lost One Muckdweller|r, |cRXP_ENEMY_Lost One Hunter|r or |cRXP_ENEMY_Lost One Chieftain|r (Blood of My Blood)
    .complete 1389,1
    .complete 93429,1
    .mob Lost One Muckdweller
    .mob Lost One Hunter
    .mob Lost One Chieftain
step
    .goto Swamp of Sorrows,65.47,18.16
    >>Talk to |cRXP_FRIENDLY_Galen Goodward|r
    .accept 1393 >>Accept Galen's Escape
    .target Galen Goodward
step
    .goto Swamp of Sorrows,53.08,29.55
    >>Escort Galen out of the Fallow Sanctuary. (Galen's Escape)
    .complete 1393,1
step
    .goto Swamp of Sorrows,47.81,39.76
    >>Click |cRXP_PICK_Galen's Strongbox|r
    .turnin 1393 >>Turn in Galen's Escape
step
    .goto Swamp of Sorrows,47.74,55.20
    >>Talk to |cRXP_FRIENDLY_Helgrum the Swift|r
    .turnin -1420,1 >>Turn in Report to Helgrum if you have it
    .accept 1418 >>Accept Neeka Bloodscar
    .target Helgrum the Swift
    *Neeka Bloodscar: keep it, you turn it in when you go to Neeka Bloodscar in Badlands
step
    .goto Swamp of Sorrows,44.70,57.21
    >>Talk to |cRXP_FRIENDLY_Dar|r
    .accept 93663 >>Accept Lost in Transit
    .target Dar
step
    .goto Swamp of Sorrows,29.97,54.26
    >>Kill |cRXP_ENEMY_Mangled Corpse|r. Loot |cRXP_LOOT_Courier's Shipment|r (Lost in Transit)
    .complete 93663,1
    .mob Mangled Corpse
step
    .goto Swamp of Sorrows,25.16,54.03
    >>Talk to |cRXP_FRIENDLY_Amaryllis Webb|r
    .accept 93176 >>Accept My Little Friends
    .target Amaryllis Webb
step
    .goto Swamp of Sorrows,24.72,32.64
    >>Talk to |cRXP_FRIENDLY_Karana|r
    .turnin 93429 >>Turn in Blood of My Blood
    .target Karana
step
    .goto Swamp of Sorrows,25.98,31.40
    >>Talk to |cRXP_FRIENDLY_Magtoor|r
    .turnin 1389 >>Turn in Draenethyst Crystals
    .turnin 93663 >>Turn in Lost in Transit
    .accept 93464 >>Accept The Visiting Mage
    .target Magtoor
    *The Visiting Mage: keep it, you turn it in when you go to Azore Aldamort in Desolace
step
    .goto Swamp of Sorrows,26.51,30.35
    >>Talk to |cRXP_FRIENDLY_Pelluk|r
    .turnin 93430 >>Turn in Taking the Bait Back
    .target Pelluk
step
    .goto Arathi Highlands,61.17,55.34
    >>Kill |cRXP_ENEMY_Hay Weevil|r. Loot |cRXP_LOOT_Hay Weevil Specimen|r. You need |cRXP_LOOT_Entomology Starter Kit|r for this, which the quest gives you (My Little Friends)
    .complete 93176,2
    .use 213565
    .mob Hay Weevil
step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Desolace,50.99,58.18
    >>Kill |cRXP_ENEMY_Flesh Picker|r. Loot |cRXP_LOOT_Flesh Picker Specimen|r. You need |cRXP_LOOT_Entomology Starter Kit|r for this, which the quest gives you (My Little Friends)
    .complete 93176,3
    .use 213565
    .mob Flesh Picker
step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,45.15,19.54
    >>Kill |cRXP_ENEMY_Arbor Tarantula|r. Loot |cRXP_LOOT_Arbor Tarantula Specimen|r. You need |cRXP_LOOT_Entomology Starter Kit|r for this, which the quest gives you (My Little Friends)
    .complete 93176,1
    .use 213565
    .mob Arbor Tarantula
step
    .goto Swamp of Sorrows,14.31,61.27
    >>Kill |cRXP_ENEMY_Adolescent Whelp|r or |cRXP_ENEMY_Dreaming Whelp|r. Loot |cRXP_LOOT_Speck of Dream Dust|r (Dream Dust in the Swamp)
    *Dream Dust in the Swamp: keep it, you turn it in when you go to Krazek in Stranglethorn Vale
    .complete 1116,1
    .mob Adolescent Whelp
    .mob Dreaming Whelp
    .isOnQuest 1116
step
    .goto Swamp of Sorrows,25.16,54.03
    >>Talk to |cRXP_FRIENDLY_Amaryllis Webb|r
    .turnin 93176 >>Turn in My Little Friends
    .target Amaryllis Webb
]])

-- Source: guides/horde/zones/32_35_Thousand_Needles.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-35
<< Horde
#name 32-35 Thousand Needles (H)
#displayname 32-35 Thousand Needles
#next 36-45 Thousand Needles (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Thousand Needles,67.58,63.94
    >>|cRXP_WARN_The quests in this guide are for level 32 and up. If you're lower, do another zone of your level first|r
    .xp 32
step
    .goto Thousand Needles,67.58,63.94
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Swarm Grows: from Belgrom Rockmaul in Orgrimmar
    *Parts for Kravel: from Wharfmaster Dizzywig in The Barrens
    *Goblin Sponsorship: from Baron Revilgaz in Stranglethorn Vale
    +On my way
step
    .goto Thousand Needles,67.58,63.94
    >>Talk to |cRXP_FRIENDLY_Moktar Krin|r
    .turnin -1146,1 >>Turn in The Swarm Grows if you have it
    .target Moktar Krin
    .isOnQuest 1146
step
    .goto Thousand Needles,67.58,63.94
    >>Talk to |cRXP_FRIENDLY_Moktar Krin|r
    .accept 1147 >>Accept The Swarm Grows
    .target Moktar Krin
    *Only if you have done The Swarm Grows (1146, starts in Orgrimmar)
    .isQuestTurnedIn 1146
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .turnin -1112,1 >>Turn in Parts for Kravel if you have it
    .accept 1111 >>Accept Wharfmaster Dizzywig
    .target Kravel Koalbeard
    *Wharfmaster Dizzywig: keep it, you turn it in when you go to Wharfmaster Dizzywig in The Barrens
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .accept 1114 >>Accept Delivery to the Gnomes
    .target Kravel Koalbeard
    *Only if you have done Parts for Kravel (1112, starts in The Barrens)
    .isQuestTurnedIn 1112
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .turnin -1117,1 >>Turn in Rumors for Kravel if you have it
    .target Kravel Koalbeard
    .isOnQuest 1117
step
    .goto Thousand Needles,78.06,77.13
    >>Talk to |cRXP_FRIENDLY_Fizzle Brassbolts|r
    .accept 1106 >>Accept Martek the Exiled
    .target Fizzle Brassbolts
    *Martek the Exiled: keep it, you turn it in when you go to Martek the Exiled in Badlands
    *Only if you have done Salt Flat Venom (1104, in the 26-30 guide); Hardened Shells (1105, in the 26-30 guide)
    .isQuestTurnedIn 1104
    .isQuestTurnedIn 1105
step
    .goto Thousand Needles,78.06,77.13
    >>Talk to |cRXP_FRIENDLY_Fizzle Brassbolts|r
    .turnin -1137,1 >>Turn in News for Fizzle if you have it
    .target Fizzle Brassbolts
    .isOnQuest 1137
step
    .goto Thousand Needles,78.06,77.13
    >>Talk to |cRXP_FRIENDLY_Fizzle Brassbolts|r
    .turnin 1114 >>Turn in Delivery to the Gnomes
    .target Fizzle Brassbolts
    .isOnQuest 1114
step
    .goto Thousand Needles,78.14,77.12
    >>Talk to |cRXP_FRIENDLY_Wizzle Brassbolts|r
    .accept 1107 >>Accept Encrusted Tail Fins
    .target Wizzle Brassbolts
    *Only if you have done Salt Flat Venom (1104, in the 26-30 guide); Hardened Shells (1105, in the 26-30 guide)
    .isQuestTurnedIn 1104
    .isQuestTurnedIn 1105
step
    .goto Thousand Needles,80.18,75.88
    >>Talk to |cRXP_FRIENDLY_Pozzik|r
    .accept 1178 >>Accept Goblin Sponsorship
    .target Pozzik
    *Goblin Sponsorship: keep it, you turn it in when you go to Gazlowe in The Barrens
    *Only if you have done Load Lightening (1176, in the 26-30 guide)
    .isQuestTurnedIn 1176
step
    .goto Thousand Needles,80.18,75.88
    >>Talk to |cRXP_FRIENDLY_Pozzik|r
    .turnin -1183,1 >>Turn in Goblin Sponsorship if you have it
    .target Pozzik
    .isOnQuest 1183
step
    .goto Thousand Needles,80.18,75.88
    >>Talk to |cRXP_FRIENDLY_Pozzik|r
    .accept 1186 >>Accept The Eighteenth Pilot
    .target Pozzik
    *Only if you have done Goblin Sponsorship (1183, starts in Stranglethorn Vale)
    .isQuestTurnedIn 1183
step
    .goto Thousand Needles,80.33,76.09
    >>Talk to |cRXP_FRIENDLY_Razzeric|r
    .turnin 1186 >>Turn in The Eighteenth Pilot
    .target Razzeric
    .isOnQuest 1186
step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,25.00,25.20
    >>Kill |cRXP_ENEMY_Saltscale Warrior|r, |cRXP_ENEMY_Saltscale Forager|r or |cRXP_ENEMY_Saltscale Hunter|r (elite, bring help). Loot |cRXP_LOOT_Encrusted Tail Fin|r (Encrusted Tail Fins)
    .complete 1107,1
    .mob Saltscale Warrior
    .mob Saltscale Forager
    .mob Saltscale Hunter
    .isOnQuest 1107
step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Thousand Needles,65.14,85.12
    >>Kill |cRXP_ENEMY_Silithid Invader|r (The Swarm Grows)
    .complete 1147,3
    .mob Silithid Invader
    .isOnQuest 1147
step
    .goto Thousand Needles,67.72,83.51
    >>Kill |cRXP_ENEMY_Silithid Hive Drone|r, |cRXP_ENEMY_Silithid Invader|r or |cRXP_ENEMY_Silithid Searcher|r until you get |cRXP_LOOT_Cracked Silithid Carapace|r, then use it to start the quest
    .mob Silithid Hive Drone
    .mob Silithid Invader
    .mob Silithid Searcher
    .collect 5877,1,1148
    .use 5877
    .accept 1148 >>Accept Parts of the Swarm
step
    .goto Thousand Needles,69.37,85.35
    >>Kill |cRXP_ENEMY_Silithid Hive Drone|r (The Swarm Grows)
    .complete 1147,2
    .mob Silithid Hive Drone
    .isOnQuest 1147
step
    .goto Thousand Needles,71.74,83.32
    >>Kill |cRXP_ENEMY_Silithid Hive Drone|r, |cRXP_ENEMY_Silithid Invader|r or |cRXP_ENEMY_Silithid Searcher|r. Loot |cRXP_LOOT_Silithid Heart|r (Parts of the Swarm)
    >>Kill |cRXP_ENEMY_Silithid Hive Drone|r, |cRXP_ENEMY_Silithid Invader|r or |cRXP_ENEMY_Silithid Searcher|r. Loot |cRXP_LOOT_Silithid Talon|r (Parts of the Swarm)
    >>Kill |cRXP_ENEMY_Silithid Hive Drone|r, |cRXP_ENEMY_Silithid Invader|r or |cRXP_ENEMY_Silithid Searcher|r. Loot |cRXP_LOOT_Intact Silithid Carapace|r (Parts of the Swarm)
    *Parts of the Swarm: keep it, you turn it in when you go to Korran in The Barrens
    .complete 1148,1
    .complete 1148,2
    .complete 1148,3
    .mob Silithid Hive Drone
    .mob Silithid Invader
    .mob Silithid Searcher
step
    .goto Thousand Needles,71.74,83.32
    >>Kill |cRXP_ENEMY_Silithid Searcher|r (The Swarm Grows)
    .complete 1147,1
    .mob Silithid Searcher
    .isOnQuest 1147
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .accept 1115 >>Accept The Rumormonger
    .target Kravel Koalbeard
    *The Rumormonger: keep it, you turn it in when you go to Krazek in Stranglethorn Vale
    .isQuestTurnedIn 1114
step
    .goto Thousand Needles,78.14,77.12
    >>Talk to |cRXP_FRIENDLY_Wizzle Brassbolts|r
    .turnin 1107 >>Turn in Encrusted Tail Fins
    .target Wizzle Brassbolts
    .isOnQuest 1107
step
    .goto Thousand Needles,67.58,63.94
    >>Talk to |cRXP_FRIENDLY_Moktar Krin|r
    .turnin 1147 >>Turn in The Swarm Grows
    .target Moktar Krin
    .isOnQuest 1147
step
    .goto Thousand Needles,45.67,50.74
    >>Talk to |cRXP_FRIENDLY_Cliffwatcher Longhorn|r
    .accept 5361 >>Accept Family Tree
    .target Cliffwatcher Longhorn
    *Family Tree: keep it, you turn it in when you go to Nataka Longhorn in Desolace
step
    .goto Thousand Needles,34.40,40.10
    >>Click |cRXP_PICK_Scrolls|r
    .accept 79947 >>Accept Geomancy: The Stone-Cold Truth
step
    .goto Thousand Needles,34.40,40.10
    >>Open |cRXP_PICK_Scrolls|r. Loot |cRXP_LOOT_Geomancy: The Stone-Cold Truth|r (Geomancy: The Stone-Cold Truth)
    *Geomancy: The Stone-Cold Truth: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 79947,1
]])

-- Source: guides/horde/zones/36_40_Arathi_Highlands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 36-40 Arathi Highlands (H)
#displayname 36-40 Arathi Highlands
#next 41-45 The Hinterlands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Arathi Highlands,93.83,71.43
    >>|cRXP_WARN_The quests in this guide are for level 36 and up. If you're lower, do another zone of your level first|r
    .xp 36
step
    .goto Arathi Highlands,93.83,71.43
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *No Honor Among Thieves: level 37, from Tokal in Stranglethorn Vale
    *Summoning the Princess: level 47, from Theldurin the Lost in Badlands
    *Sunken Treasure: from Fleet Master Seahorn in Stranglethorn Vale
    +On my way
step
    .goto Arathi Highlands,93.83,71.43
    >>Go to |cRXP_PICK_Illari Duskfeather|r and do what the quest asks (No Honor Among Thieves)
    .complete 79242,1
    .target Illari Duskfeather
    .isOnQuest 79242
step
    .goto Arathi Highlands,94.07,69.44
    >>Click |cRXP_PICK_Illari's Loot Cache|r
    .turnin 79242 >>Turn in No Honor Among Thieves
    .isOnQuest 79242
step
    .goto Arathi Highlands,74.72,36.29
    >>Talk to |cRXP_FRIENDLY_Tor'gan|r
    .accept 673 >>Accept Foul Magics
    .target Tor'gan
    *Only if you have done Foul Magics (671, in the 28-30 guide)
    .isQuestTurnedIn 671
step
    .goto Arathi Highlands,74.72,36.29
    >>Talk to |cRXP_FRIENDLY_Tor'gan|r
    .accept 95143 >>Accept Finding Tan'jani
    .target Tor'gan
    *Finding Tan'jani: keep it, you turn it in when you go to Tan'jani in Riverglades
step
    .goto Arathi Highlands,74.24,33.92
    >>Talk to |cRXP_FRIENDLY_Drum Fel|r
    .accept 679 >>Accept Call to Arms
    .target Drum Fel
    *Only if you have done Call to Arms (678, in the 31-35 guide)
    .isQuestTurnedIn 678
step
    .goto Arathi Highlands,74.04,33.07
    >>Talk to |cRXP_FRIENDLY_Korin Fel|r
    .accept 680 >>Accept The Real Threat
    .target Korin Fel
    *Only if you have done Call to Arms (678, in the 31-35 guide)
    .isQuestTurnedIn 678
step
    .goto Arathi Highlands,73.80,33.96
    >>Talk to |cRXP_FRIENDLY_Zengu|r
    .accept 640 >>Accept The Broken Sigil
    .target Zengu
    *Only if you have done Sigil of Strom (639, in the 31-35 guide)
    .isQuestTurnedIn 639
step
    .goto Arathi Highlands,53.10,75.93
    >>Kill |cRXP_ENEMY_Boulderfist Brute|r or |cRXP_ENEMY_Boulderfist Magus|r until you get |cRXP_LOOT_Illegible Recipe|r, then use it to start the quest
    .mob Boulderfist Brute
    .mob Boulderfist Magus
    .collect 213422,1,79624
    .use 213422
    .accept 79624 >>Accept Anyone Can Cook
step
    .goto Arathi Highlands,57.68,74.65
    >>You already carry |cRXP_LOOT_Illegible Recipe|r (Anyone Can Cook)
    *The arrow points to your next stop
    .complete 79624,1
step
    .goto Arathi Highlands,57.68,74.65
    >>Talk to |cRXP_FRIENDLY_Skonk|r
    .turnin 79624 >>Turn in Anyone Can Cook
    .accept 79677 >>Accept A Quick Grocery Run
    .target Skonk
step
    .goto Arathi Highlands,34.00,80.80
    >>Talk to |cRXP_FRIENDLY_Captain Steelgut|r
    .accept 664 >>Accept Drowned Sorrows
    .target Captain Steelgut
    *Only if you have done Land Ho! (663, in the 31-35 guide)
    .isQuestTurnedIn 663
step
    .goto Arathi Highlands,33.87,80.55
    >>Talk to |cRXP_FRIENDLY_Professor Phizzlethorpe|r
    .accept 665 >>Accept Sunken Treasure
    .target Professor Phizzlethorpe
    *Only if you have done Land Ho! (663, in the 31-35 guide)
    .isQuestTurnedIn 663
step
    .goto Arathi Highlands,33.87,80.60
    >>Defend Professor Phizzlethorpe (Sunken Treasure)
    .complete 665,1
    .isOnQuest 665
step
    .goto Arathi Highlands,33.86,80.45
    >>Talk to |cRXP_FRIENDLY_Doctor Draxlegauge|r
    .turnin 665 >>Turn in Sunken Treasure
    .target Doctor Draxlegauge
    .isOnQuest 665
step
    .goto Arathi Highlands,33.86,80.45
    >>Talk to |cRXP_FRIENDLY_Doctor Draxlegauge|r
    .accept 666 >>Accept Sunken Treasure
    .target Doctor Draxlegauge
    .isQuestTurnedIn 665
step
    .goto Arathi Highlands,32.80,81.48
    >>Talk to |cRXP_FRIENDLY_First Mate Nilzlix|r
    .accept 662 >>Accept Deep Sea Salvage
    .target First Mate Nilzlix
    *Only if you have done Land Ho! (663, in the 31-35 guide)
    .isQuestTurnedIn 663
step
    .goto Arathi Highlands,32.28,81.38
    >>Talk to |cRXP_FRIENDLY_Shakes O'Breen|r
    .turnin -670,1 >>Turn in Sunken Treasure if you have it
    .target Shakes O'Breen
    .isOnQuest 670
step
    .goto Arathi Highlands,32.28,81.38
    >>Talk to |cRXP_FRIENDLY_Shakes O'Breen|r
    .accept 667 >>Accept Death From Below
    .target Shakes O'Breen
    *Only if you have done Sunken Treasure (670, starts in Stranglethorn Vale)
    .isQuestTurnedIn 670
step
    .goto Arathi Highlands,31.93,81.82
    >>Defend Shakes O'Breen (Death From Below)
    .complete 667,1
    .isOnQuest 667
step
    .goto Arathi Highlands,23.39,85.09
    >>Open |cRXP_PICK_Maiden's Folly Log|r. Loot |cRXP_LOOT_Maiden's Folly Log|r (Deep Sea Salvage)
    >>Open |cRXP_PICK_Maiden's Folly Charts|r. Loot |cRXP_LOOT_Maiden's Folly Charts|r (Deep Sea Salvage)
    .complete 662,2
    .complete 662,1
    .isOnQuest 662
step
    .goto Arathi Highlands,21.35,84.00
    >>Open |cRXP_PICK_Sealed Barrel|r. Loot |cRXP_LOOT_Smuggler's Spice Blend|r (A Quick Grocery Run)
    .complete 79677,2
step
    .goto Arathi Highlands,20.65,85.00
    >>Kill |cRXP_ENEMY_Daggerspine Sorceress|r (Drowned Sorrows)
    .complete 664,2
    .mob Daggerspine Sorceress
    .isOnQuest 664
step
    .goto Arathi Highlands,20.65,85.10
    >>Open |cRXP_PICK_Spirit of Silverpine Log|r. Loot |cRXP_LOOT_Spirit of Silverpine Log|r (Deep Sea Salvage)
    >>Open |cRXP_PICK_Spirit of Silverpine Charts|r. Loot |cRXP_LOOT_Spirit of Silverpine Charts|r (Deep Sea Salvage)
    .complete 662,4
    .complete 662,3
    .isOnQuest 662
step
    .goto Arathi Highlands,22.57,86.91
    >>Kill |cRXP_ENEMY_Daggerspine Raider|r (Drowned Sorrows)
    .complete 664,1
    .mob Daggerspine Raider
    .isOnQuest 664
step
    .goto Arathi Highlands,23.00,88.00
    >>Open |cRXP_PICK_Calcified Elven Gem|r. Loot |cRXP_LOOT_Elven Gem|r (Sunken Treasure)
    .complete 666,1
    .isOnQuest 666
step
    .goto Arathi Highlands,32.80,81.48
    >>Talk to |cRXP_FRIENDLY_First Mate Nilzlix|r
    .turnin 662 >>Turn in Deep Sea Salvage
    .target First Mate Nilzlix
    .isOnQuest 662
step
    .goto Arathi Highlands,34.00,80.80
    >>Talk to |cRXP_FRIENDLY_Captain Steelgut|r
    .turnin 664 >>Turn in Drowned Sorrows
    .target Captain Steelgut
    .isOnQuest 664
step
    .goto Arathi Highlands,33.86,80.45
    >>Talk to |cRXP_FRIENDLY_Doctor Draxlegauge|r
    .turnin 666 >>Turn in Sunken Treasure
    .target Doctor Draxlegauge
    .isOnQuest 666
step
    .goto Arathi Highlands,33.86,80.45
    >>Talk to |cRXP_FRIENDLY_Doctor Draxlegauge|r
    .accept 668 >>Accept Sunken Treasure
    .target Doctor Draxlegauge
    .isQuestTurnedIn 666
step
    .goto Arathi Highlands,32.28,81.38
    >>Talk to |cRXP_FRIENDLY_Shakes O'Breen|r
    .turnin 667 >>Turn in Death From Below
    .target Shakes O'Breen
    .isOnQuest 667
step
    .goto Arathi Highlands,32.28,81.38
    >>Talk to |cRXP_FRIENDLY_Shakes O'Breen|r
    .turnin 668 >>Turn in Sunken Treasure
    .target Shakes O'Breen
    .isOnQuest 668
step
    .goto Arathi Highlands,32.28,81.38
    >>Talk to |cRXP_FRIENDLY_Shakes O'Breen|r
    .accept 669 >>Accept Sunken Treasure
    .target Shakes O'Breen
    *Sunken Treasure: keep it, you turn it in when you go to Fleet Master Seahorn in Stranglethorn Vale
    .isQuestTurnedIn 668
step
    .goto Arathi Highlands,19.97,67.51
    >>Kill |cRXP_ENEMY_Boulderfist Shaman|r (elite, bring help) (Call to Arms)
    >>Kill |cRXP_ENEMY_Boulderfist Lord|r (elite, bring help) (Call to Arms)
    .complete 679,1
    .complete 679,2
    .mob Boulderfist Shaman
    .mob Boulderfist Lord
    .isOnQuest 679
step
    .goto Arathi Highlands,18.59,66.41
    >>Kill |cRXP_ENEMY_Or'Kalar|r (elite, bring help). Loot |cRXP_LOOT_Or'Kalar's Head|r (The Real Threat)
    .complete 680,1
    .mob Or'Kalar
    .isOnQuest 680
step
    .goto Arathi Highlands,24.39,58.82
    >>Kill |cRXP_ENEMY_Stromgarde Troll Hunter|r, |cRXP_ENEMY_Stromgarde Defender|r or |cRXP_ENEMY_Stromgarde Vindicator|r (elite, bring help). Loot |cRXP_LOOT_Sigil Fragment|r (The Broken Sigil)
    .complete 640,1
    .mob Stromgarde Troll Hunter
    .mob Stromgarde Defender
    .mob Stromgarde Vindicator
    .isOnQuest 640
step
    .goto Arathi Highlands,29.62,62.97
    >>Kill |cRXP_ENEMY_Marez Cowl|r (elite, bring help). Loot |cRXP_LOOT_Befouled Bloodstone Orb|r (Foul Magics)
    .complete 673,1
    .mob Marez Cowl
    .isOnQuest 673
step
    .goto Arathi Highlands,36.23,57.38
    >>Click |cRXP_PICK_Stone of Inner Binding|r
    .accept 652 >>Accept Breaking the Keystone
    *Only if you have done Stones of Binding (651, in the 31-35 guide)
    .isQuestTurnedIn 651
step
    .goto Arathi Highlands,74.72,36.29
    >>Talk to |cRXP_FRIENDLY_Tor'gan|r
    .turnin 640 >>Turn in The Broken Sigil
    .target Tor'gan
    .isOnQuest 640
step
    .goto Arathi Highlands,74.72,36.29
    >>Talk to |cRXP_FRIENDLY_Tor'gan|r
    .accept 641 >>Accept Sigil of Thoradin
    .target Tor'gan
    .isQuestTurnedIn 640
step
    .goto Arathi Highlands,74.72,36.29
    >>Talk to |cRXP_FRIENDLY_Tor'gan|r
    .turnin 673 >>Turn in Foul Magics
    .target Tor'gan
    .isOnQuest 673
step
    .goto Arathi Highlands,74.24,33.92
    >>Talk to |cRXP_FRIENDLY_Drum Fel|r
    .turnin 679 >>Turn in Call to Arms
    .target Drum Fel
    .isOnQuest 679
step
    .goto Arathi Highlands,73.80,33.96
    >>Talk to |cRXP_FRIENDLY_Zengu|r
    .turnin 641 >>Turn in Sigil of Thoradin
    .target Zengu
    .isOnQuest 641
step
    .goto Arathi Highlands,73.80,33.96
    >>Talk to |cRXP_FRIENDLY_Zengu|r
    .accept 643 >>Accept Sigil of Arathor
    .target Zengu
    .isQuestTurnedIn 641
step
    .goto Arathi Highlands,62.62,34.06
    >>Kill |cRXP_ENEMY_Myzrael|r (elite, bring help). Loot |cRXP_LOOT_Eldritch Shackles|r. You need |cRXP_LOOT_Scroll of Myzrael|r for this, which the quest gives you (Summoning the Princess)
    .complete 656,1
    .use 4472
    .mob Myzrael
    .isOnQuest 656
step
    .goto Arathi Highlands,62.50,33.73
    >>Click |cRXP_PICK_Shards of Myzrael|r
    .turnin 656 >>Turn in Summoning the Princess
    .isOnQuest 656
step
    .goto Arathi Highlands,33.47,52.08
    >>Kill |cRXP_ENEMY_Lieutenant Valorcall|r (elite, bring help). Loot |cRXP_LOOT_Sigil of Arathor|r (Sigil of Arathor)
    .complete 643,1
    .mob Lieutenant Valorcall
    .isOnQuest 643
step
    .goto Arathi Highlands,73.80,33.96
    >>Talk to |cRXP_FRIENDLY_Zengu|r
    .turnin 643 >>Turn in Sigil of Arathor
    .target Zengu
    .isOnQuest 643
step
    .goto Arathi Highlands,73.80,33.96
    >>Talk to |cRXP_FRIENDLY_Zengu|r
    .accept 644 >>Accept Sigil of Trollbane
    .target Zengu
    .isQuestTurnedIn 643
step
    .goto Arathi Highlands,28.36,58.11
    >>Kill |cRXP_ENEMY_Prince Galen Trollbane|r (elite, bring help). Loot |cRXP_LOOT_Sigil of Trollbane|r (Sigil of Trollbane)
    .complete 644,1
    .mob Prince Galen Trollbane
    .isOnQuest 644
step
    .goto Hillsbrad Foothills,87.30,41.70
    >>Kill |cRXP_ENEMY_Wild Gryphon|r. Loot |cRXP_LOOT_Hybrid Haunch|r (A Quick Grocery Run)
    .complete 79677,1
    .mob Wild Gryphon
step
    .goto Arathi Highlands,63.90,30.00
    >>Kill |cRXP_ENEMY_Fozruk|r (elite, bring help). Loot |cRXP_LOOT_Rod of Order|r (Breaking the Keystone)
    .complete 652,1
    .mob Fozruk
    .isOnQuest 652
step
    .goto Arathi Highlands,73.80,33.96
    >>Talk to |cRXP_FRIENDLY_Zengu|r
    .turnin 644 >>Turn in Sigil of Trollbane
    .target Zengu
    .isOnQuest 644
step
    .goto Arathi Highlands,73.80,33.96
    >>Talk to |cRXP_FRIENDLY_Zengu|r
    .accept 645 >>Accept Trol'kalar
    .target Zengu
    .isQuestTurnedIn 644
step
    .goto Arathi Highlands,36.08,58.09
    >>Click |cRXP_PICK_Keystone|r
    .turnin 652 >>Turn in Breaking the Keystone
    .isOnQuest 652
step
    .goto Arathi Highlands,36.08,58.09
    >>Click |cRXP_PICK_Keystone|r
    .accept 688 >>Accept Myzrael's Allies
    .isQuestTurnedIn 652
step
    .goto Arathi Highlands,28.86,59.62
    >>Click |cRXP_PICK_Trollbane's Tomb|r
    .turnin 645 >>Turn in Trol'kalar
    .isOnQuest 645
step
    .goto Arathi Highlands,28.86,59.62
    >>Click |cRXP_PICK_Trollbane's Tomb|r
    .accept 646 >>Accept Trol'kalar
    .isQuestTurnedIn 645
step
    .goto Arathi Highlands,57.68,74.65
    >>Talk to |cRXP_FRIENDLY_Skonk|r
    .turnin 79677 >>Turn in A Quick Grocery Run
    .accept 79678 >>Accept Taste Testing
    .turnin 79678 >>Turn in Taste Testing
    .target Skonk
step
    .goto Arathi Highlands,74.54,35.64
    >>Talk to |cRXP_FRIENDLY_Zaruk|r
    .turnin 688 >>Turn in Myzrael's Allies
    .target Zaruk
    .isOnQuest 688
step
    .goto Arathi Highlands,74.54,35.64
    >>Talk to |cRXP_FRIENDLY_Zaruk|r
    .accept 687 >>Accept Theldurin the Lost
    .target Zaruk
    *Theldurin the Lost: keep it, you turn it in when you go to Theldurin the Lost in Badlands
    .isQuestTurnedIn 688
step
    .goto Arathi Highlands,73.80,33.96
    >>Talk to |cRXP_FRIENDLY_Zengu|r
    .turnin 646 >>Turn in Trol'kalar
    .target Zengu
    .isOnQuest 646
step
    .goto Arathi Highlands,74.04,33.07
    >>Talk to |cRXP_FRIENDLY_Korin Fel|r
    .turnin 680 >>Turn in The Real Threat
    .target Korin Fel
    .isOnQuest 680
]])

-- Source: guides/horde/zones/36_40_Desolace.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 36-40 Desolace (H)
#displayname 36-40 Desolace
#next 39-40 Feralas (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Desolace,38.88,27.16
    >>|cRXP_WARN_The quests in this guide are for level 36 and up. If you're lower, do another zone of your level first|r
    .xp 36
step
    .goto Desolace,38.88,27.16
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Shadowshard Fragments: level 39, from Uthel'nay in Orgrimmar
    *The Visiting Mage: from Magtoor in Swamp of Sorrows
    +On my way
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .turnin -93464,1 >>Turn in The Visiting Mage if you have it
    .target Azore Aldamort
    .isOnQuest 93464
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .accept 93465 >>Accept Notes on Draenethyst
    .target Azore Aldamort
    *Only if you have done The Visiting Mage (93464, starts in Swamp of Sorrows)
    .isQuestTurnedIn 93464
step
    .goto Desolace,47.51,54.62
    >>Click |cRXP_PICK_Extinguished Campfire|r
    .accept 79229 >>Accept Highway Robbery
step
    .goto Desolace,47.83,61.83
    >>Talk to |cRXP_FRIENDLY_Hornizz Brimbuzzle|r
    .accept 6134 >>Accept Ghost-o-plasm Round Up
    .target Hornizz Brimbuzzle
step
    .goto Desolace,52.57,54.39
    >>Talk to |cRXP_FRIENDLY_Takata Steelblade|r
    .accept 1488 >>Accept The Corrupter
    .target Takata Steelblade
    *Only if you have done The Corrupter (1484, in the 31-35 guide)
    .isQuestTurnedIn 1484
step
    .goto Desolace,56.29,59.68
    >>Talk to |cRXP_FRIENDLY_Gurda Wildmane|r
    .accept 93225 >>Accept Carved Centaur Totems
    .target Gurda Wildmane
step
    .goto Desolace,62.33,38.99
    >>Talk to |cRXP_FRIENDLY_Bibbly F'utzbuckle|r
    .turnin 79229 >>Turn in Highway Robbery
    .accept 5501 >>Accept Bone Collector
    .accept 79235 >>Accept On the Lam
    .target Bibbly F'utzbuckle
    *On the Lam: keep it, you turn it in when you go to Tokal in Stranglethorn Vale
step
    .goto Desolace,80.87,76.54
    >>Kill |cRXP_ENEMY_Gimashi|r. Loot |cRXP_LOOT_Gimashi's Findings|r (Notes on Draenethyst)
    .complete 93465,1
    .mob Gimashi
    .isOnQuest 93465
step
    .goto Desolace,69.28,76.40
    >>Kill |cRXP_ENEMY_Magram Guardian|r, |cRXP_ENEMY_Magram Stormer|r or |cRXP_ENEMY_Magram Wrangler|r. Loot |cRXP_LOOT_Carved Centaur Totem|r (Carved Centaur Totems)
    .complete 93225,1
    .mob Magram Guardian
    .mob Magram Stormer
    .mob Magram Wrangler
step
    .goto Desolace,64.18,91.63
    >>Kill |cRXP_ENEMY_Centaur Spectre|r. Loot |cRXP_LOOT_Ghost-o-plasm|r. You need |cRXP_LOOT_Crate of Ghost Magnets|r for this, which the quest gives you (Ghost-o-plasm Round Up)
    .complete 6134,1
    .use 15848
    .mob Centaur Spectre
step
    .goto Desolace,56.95,75.74
    >>Kill |cRXP_ENEMY_Lord Azrethoc|r (elite, bring help) (The Corrupter)
    >>Kill |cRXP_ENEMY_Jugkar Grim'rod|r (The Corrupter)
    .complete 1488,1
    .complete 1488,2
    .mob Lord Azrethoc
    .mob Jugkar Grim'rod
    .isOnQuest 1488
step
    .goto Desolace,43.47,78.93
    >>Talk to |cRXP_FRIENDLY_Umarak|r
    .accept 96222 >>Accept Khan Hratha
    .target Umarak
step
    .goto Desolace,23.41,72.58
    >>Click |cRXP_PICK_Lost Shipping Crate|r
    .accept 94895 >>Accept Lost Shipping Crate
    *Lost Shipping Crate: keep it, you turn it in when you go to Friz Frazzlespark in Riverglades
step
    .goto Desolace,28.13,55.59
    >>Kill |cRXP_ENEMY_Shadowshard Smasher|r or |cRXP_ENEMY_Shadowshard Rumbler|r (elite, bring help). Loot |cRXP_LOOT_Shadowshard Fragment|r (Shadowshard Fragments)
    *Shadowshard Fragments: keep it, you turn it in when you go to Uthel'nay in Orgrimmar
    .complete 7068,1
    .mob Shadowshard Smasher
    .mob Shadowshard Rumbler
    .isOnQuest 7068
step
    .goto Desolace,29.55,52.00
    >>Kill |cRXP_ENEMY_Khan Hratha|r (elite, bring help). Loot |cRXP_LOOT_Maraudine Key Fragment|r (Khan Hratha)
    .complete 96222,1
    .mob Khan Hratha
step
    .goto Desolace,33.95,53.50
    >>Talk to |cRXP_FRIENDLY_Melizza Brimbuzzle|r
    .accept 6132 >>Accept Get Me Out of Here!
    .target Melizza Brimbuzzle
step
    .goto Desolace,40.15,61.58
    >>Melizza Brimbuzzle escorted to safety (Get Me Out of Here!)
    .complete 6132,1
step
    .goto Desolace,43.47,78.93
    >>Talk to |cRXP_FRIENDLY_Umarak|r
    .turnin 96222 >>Turn in Khan Hratha
    .target Umarak
step
    .goto Desolace,47.83,61.83
    >>Talk to |cRXP_FRIENDLY_Hornizz Brimbuzzle|r
    .turnin 6134 >>Turn in Ghost-o-plasm Round Up
    .turnin 6132 >>Turn in Get Me Out of Here!
    .target Hornizz Brimbuzzle
step
    .goto Desolace,52.18,58.57
    >>Open |cRXP_PICK_Kodo Bones|r. Loot |cRXP_LOOT_Kodo Bone|r (Bone Collector)
    .complete 5501,1
step
    .goto Desolace,52.57,54.39
    >>Talk to |cRXP_FRIENDLY_Takata Steelblade|r
    .turnin 1488 >>Turn in The Corrupter
    .target Takata Steelblade
    .isOnQuest 1488
step
    .goto Desolace,56.29,59.68
    >>Talk to |cRXP_FRIENDLY_Gurda Wildmane|r
    .turnin 93225 >>Turn in Carved Centaur Totems
    .target Gurda Wildmane
step
    .goto Desolace,62.33,38.99
    >>Talk to |cRXP_FRIENDLY_Bibbly F'utzbuckle|r
    .turnin 5501 >>Turn in Bone Collector
    .target Bibbly F'utzbuckle
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .turnin 93465 >>Turn in Notes on Draenethyst
    .target Azore Aldamort
    .isOnQuest 93465
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .accept 93678 >>Accept Abridged Notes on Draenethyst
    .target Azore Aldamort
    *Abridged Notes on Draenethyst: keep it, you turn it in when you go to Magtoor in Swamp of Sorrows
    .isQuestTurnedIn 93465
]])

-- Source: guides/horde/zones/36_40_Hillsbrad_Foothills.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 36-40 Hillsbrad Foothills (H)
#displayname 36-40 Hillsbrad Foothills
#next 41-45 The Hinterlands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Hillsbrad Foothills,63.24,20.66
    >>|cRXP_WARN_The quests in this guide are for level 36 and up. If you're lower, do another zone of your level first|r
    .xp 36
step
    .goto Hillsbrad Foothills,63.24,20.66
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Blackmoore's Legacy: from Gol'dir in Alterac Mountains
    *The Crown of Will: from Sharlindra in Undercity
    +On my way
step
    .goto Hillsbrad Foothills,63.24,20.66
    >>Talk to |cRXP_FRIENDLY_Krusk|r
    .turnin -506,1 >>Turn in Blackmoore's Legacy if you have it
    .target Krusk
    .isOnQuest 506
step
    .goto Hillsbrad Foothills,63.24,20.66
    >>Talk to |cRXP_FRIENDLY_Krusk|r
    .accept 507 >>Accept Lord Aliden Perenolde
    .target Krusk
    *Lord Aliden Perenolde: keep it, you turn it in when you go to Elysa in Alterac Mountains
    *Lord Aliden Perenolde: also to do elsewhere: kill Lord Aliden Perenolde in Alterac Mountains (39, 15)
    *Only if you have done Blackmoore's Legacy (506, starts in Alterac Mountains)
    .isQuestTurnedIn 506
step
    .goto Hillsbrad Foothills,63.24,20.66
    >>Talk to |cRXP_FRIENDLY_Krusk|r
    .turnin -508,1 >>Turn in Taretha's Gift if you have it
    .target Krusk
    .isOnQuest 508
step
    .goto Hillsbrad Foothills,62.63,20.75
    >>Click |cRXP_PICK_WANTED|r
    .accept 566 >>Accept WANTED: Baron Vardus
    *Only if you have done WANTED: Syndicate Personnel (549, in the 19-20 guide)
    .isQuestTurnedIn 549
step
    .goto Hillsbrad Foothills,62.63,20.65
    >>Talk to |cRXP_FRIENDLY_Melisara|r
    .turnin -495,1 >>Turn in The Crown of Will if you have it
    .accept 518 >>Accept The Crown of Will
    .target Melisara
step
    .goto Alterac Mountains,43.11,46.89
    >>Kill |cRXP_ENEMY_Crushridge Mauler|r (elite, bring help) (The Crown of Will)
    .complete 518,1
    .mob Crushridge Mauler
step
    .goto Hillsbrad Foothills,62.63,20.65
    >>Talk to |cRXP_FRIENDLY_Melisara|r
    .turnin 518 >>Turn in The Crown of Will
    .accept 519 >>Accept The Crown of Will
    .target Melisara
step
    .goto Alterac Mountains,39.57,52.89
    >>Kill |cRXP_ENEMY_Targ|r (elite, bring help). Loot |cRXP_LOOT_Targ's Head|r (The Crown of Will)
    .complete 519,1
    .mob Targ
step
    .goto Alterac Mountains,38.65,46.75
    >>Kill |cRXP_ENEMY_Muckrake|r (elite, bring help). Loot |cRXP_LOOT_Muckrake's Head|r (The Crown of Will)
    .complete 519,2
    .mob Muckrake
step
    .goto Alterac Mountains,39.50,41.82
    >>Kill |cRXP_ENEMY_Glommus|r (elite, bring help). Loot |cRXP_LOOT_Glommus's Head|r (The Crown of Will)
    .complete 519,3
    .mob Glommus
step
    .goto Alterac Mountains,56.28,26.70
    >>Kill |cRXP_ENEMY_Baron Vardus|r. Loot |cRXP_LOOT_Head of Baron Vardus|r (WANTED: Baron Vardus)
    .complete 566,1
    .mob Baron Vardus
    .isOnQuest 566
step
    .goto Hillsbrad Foothills,62.63,20.65
    >>Talk to |cRXP_FRIENDLY_Melisara|r
    .turnin 519 >>Turn in The Crown of Will
    .accept 520 >>Accept The Crown of Will
    .target Melisara
step
    .goto Hillsbrad Foothills,62.33,20.45
    >>Talk to |cRXP_FRIENDLY_High Executor Darthalia|r
    .turnin 566 >>Turn in WANTED: Baron Vardus
    .target High Executor Darthalia
    .isOnQuest 566
step
    .goto Alterac Mountains,35.68,54.25
    >>Kill |cRXP_ENEMY_Mug'thol|r (elite, bring help). Loot |cRXP_LOOT_Mug'thol's Head|r (The Crown of Will)
    >>Kill |cRXP_ENEMY_Mug'thol|r (elite, bring help). Loot |cRXP_LOOT_Crown of Will|r (The Crown of Will)
    .complete 520,1
    .complete 520,2
    .mob Mug'thol
step
    .goto Hillsbrad Foothills,62.63,20.65
    >>Talk to |cRXP_FRIENDLY_Melisara|r
    .turnin 520 >>Turn in The Crown of Will
    .accept 521 >>Accept The Crown of Will
    .target Melisara
    *The Crown of Will: keep it, you turn it in when you go to Sharlindra in Undercity
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .turnin -2933,1 >>Turn in Venom Bottles if you have it
    .target Apothecary Lydon
    .isOnQuest 2933
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>|cRXP_WARN_The rest of this guide is for level 42 and up. It's skipped if you're lower: come back for it then|r
    +Go on
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .turnin -2934,1 >>Turn in Undamaged Venom Sac if you have it
    .target Apothecary Lydon
    .isOnQuest 2934
    .xp <42,1
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .accept 2935 >>Accept Consult Master Gadrin
    .target Apothecary Lydon
    *Consult Master Gadrin: keep it, you turn it in when you go to Master Gadrin in Durotar
    *Consult Master Gadrin: needed for quests in Zul'Farrak
    *Only if you have done Undamaged Venom Sac (2934, done in The Hinterlands)
    .isQuestTurnedIn 2934
    .xp <42,1
]])

-- Source: guides/horde/zones/36_40_Riverglades.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 36-40 Riverglades (H)
#displayname 36-40 Riverglades
#next 41-45 Riverglades (H)

step
    .goto 2548,68.15,48.57
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Armory of Sunnyglade: level 37, from Mirelle Tremayne in Undercity
    +On my way
step
    .goto 2548,68.15,48.57
    >>Talk to |cRXP_FRIENDLY_Sleebo Fizzlespout|r
    .accept 96063 >>Accept Gaseous Gold
    .target Sleebo Fizzlespout
step
    .goto 2548,77.10,52.90
    >>Talk to |cRXP_FRIENDLY_Friz Frazzlespark|r
    .turnin -94895,1 >>Turn in Lost Shipping Crate if you have it
    .turnin -94930,1 >>Turn in Lost Shipping Crate if you have it
    .turnin -95144,1 >>Turn in Overseas Delivery if you have it
    .turnin -95327,1 >>Turn in All's Well That Ends Well if you have it
    .turnin -95472,1 >>Turn in Consolation Prize if you have it
    .accept 95062 >>Accept Frazzlespark's Crate
    .target Friz Frazzlespark
step
    .goto 2548,79.02,54.20
    >>Talk to |cRXP_FRIENDLY_Fimbo Greasemitz|r
    .accept 95121 >>Accept A Taste of the Sea
    .target Fimbo Greasemitz
step
    .goto 2548,73.72,63.15
    >>Kill |cRXP_ENEMY_Sand Crawler|r. Loot |cRXP_LOOT_Sand Crawler Meat|r (A Taste of the Sea)
    .complete 95121,2
    .mob Sand Crawler
step
    .goto 2548,72.76,68.44
    >>Kill |cRXP_ENEMY_Murloc Oracle|r, |cRXP_ENEMY_Murloc Warrior|r or |cRXP_ENEMY_Murloc Tideskimmer|r. Loot |cRXP_LOOT_Saltwater Murloc Eye|r (A Taste of the Sea)
    .complete 95121,1
    .mob Murloc Oracle
    .mob Murloc Warrior
    .mob Murloc Tideskimmer
step
    .goto 2548,62.33,58.99
    >>Open |cRXP_PICK_Marsh Gas Vent|r. Loot |cRXP_LOOT_Marsh Gas Vial|r (Gaseous Gold)
    .complete 96063,1
step
    .goto 2548,61.64,58.82
    >>Talk to |cRXP_FRIENDLY_Picked Carcass|r
    .accept 96103 >>Accept A Feast for Buzzards
    .target Picked Carcass
step
    .goto 2548,60.46,47.86
    >>Talk to |cRXP_FRIENDLY_Neza Bloodsnout|r
    .turnin 96103 >>Turn in A Feast for Buzzards
    .accept 96107 >>Accept Feathers for Fletching
    .accept 96104 >>Accept Song of the Strider
    .target Neza Bloodsnout
step
    .goto 2548,58.94,56.75
    >>Kill |cRXP_ENEMY_Low Plains Buzzard|r. Loot |cRXP_LOOT_Plains Buzzard Feather|r (Feathers for Fletching)
    >>Kill |cRXP_ENEMY_Roving Tallstrider|r. Loot |cRXP_LOOT_Intact Tallstrider Beak|r (Song of the Strider)
    .complete 96107,1
    .complete 96104,1
    .mob Low Plains Buzzard
    .mob Roving Tallstrider
step
    .goto 2548,60.46,47.86
    >>Talk to |cRXP_FRIENDLY_Neza Bloodsnout|r
    .turnin 96107 >>Turn in Feathers for Fletching
    .turnin 96104 >>Turn in Song of the Strider
    .accept 96108 >>Accept Poison Tips
    .target Neza Bloodsnout
step
    .goto 2548,58.94,56.75
    >>Kill |cRXP_ENEMY_Glade Viper|r. Loot |cRXP_LOOT_Glade Viper Venom|r (Poison Tips)
    .complete 96108,1
    .mob Glade Viper
step
    .goto 2548,60.46,47.86
    >>Talk to |cRXP_FRIENDLY_Neza Bloodsnout|r
    .turnin 96108 >>Turn in Poison Tips
    .accept 96109 >>Accept A Hunter's Quiver
    .target Neza Bloodsnout
step
    .goto 2548,58.94,56.75
    >>Kill |cRXP_ENEMY_Wildplains Huntress|r or |cRXP_ENEMY_Wildplains Patriarch|r. Loot |cRXP_LOOT_Prized Lion Hide|r (A Hunter's Quiver)
    .complete 96109,1
    .mob Wildplains Huntress
    .mob Wildplains Patriarch
step
    .goto 2548,60.46,47.86
    >>Talk to |cRXP_FRIENDLY_Neza Bloodsnout|r
    .turnin 96109 >>Turn in A Hunter's Quiver
    .accept 94532 >>Accept Gnoll Infestation
    .accept 94533 >>Accept Snargl's Snout
    .target Neza Bloodsnout
step
    .goto 2548,59.92,45.97
    >>Talk to |cRXP_FRIENDLY_Kreza Darkthorn|r
    .accept 93788 >>Accept Borrowed Blades
    .accept 94535 >>Accept Bristle Hills Bandits
    .target Kreza Darkthorn
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r
    .turnin -95141,1 >>Turn in Report to Rog'mar if you have it
    .accept 93786 >>Accept A Message in Blood
    .accept 93787 >>Accept Food for the Taking
    .target Krom'rosh
    *A Message in Blood: needed for quests in Krol'dok Stronghold
    *Food for the Taking: needed for quests in Krol'dok Stronghold
step
    .goto 2548,58.13,45.32
    >>Talk to |cRXP_FRIENDLY_Tan'jani|r
    .accept 95951 >>Accept Fetch 'n' Fletch
    .target Tan'jani
step
    .goto 2548,58.13,45.32
    >>Get |cRXP_LOOT_Makeshift Stickin' Spear|r. Check the quest log for where (Fetch 'n' Fletch)
    *The arrow points to your next stop
    .complete 95951,1
step
    .goto 2548,58.13,45.32
    >>Talk to |cRXP_FRIENDLY_Tan'jani|r
    .turnin 95951 >>Turn in Fetch 'n' Fletch
    .turnin -95143,1 >>Turn in Finding Tan'jani if you have it
    .accept 95955 >>Accept Stick 'Em
    .target Tan'jani
step
    .goto 2548,47.31,51.41
    >>Talk to |cRXP_FRIENDLY_Fuzzle|r
    .accept 94961 >>Accept Biting the Hand
    .target Fuzzle
step
    .goto 2548,46.92,49.90
    >>Open |cRXP_PICK_Tremayne Family Blacksmithing Techniques|r. Loot |cRXP_LOOT_Tremayne Family Blacksmithing Techniques|r (Armory of Sunnyglade)
    *Armory of Sunnyglade: keep it, you turn it in when you go to Mirelle Tremayne in Undercity
    .complete 97884,1
    .isOnQuest 97884
step
    .goto 2548,47.93,47.97
    >>Kill |cRXP_ENEMY_Twilight Shadowmancer|r, |cRXP_ENEMY_Twilight Neophyte|r or |cRXP_ENEMY_Twilight Raider|r. Loot |cRXP_LOOT_Twilight Finger Bone|r (Biting the Hand)
    .complete 94961,1
    .mob Twilight Shadowmancer
    .mob Twilight Neophyte
    .mob Twilight Raider
step
    .goto 2548,47.31,51.41
    >>Talk to |cRXP_FRIENDLY_Fuzzle|r
    .turnin 94961 >>Turn in Biting the Hand
    .accept 94963 >>Accept Biting the Hand
    .target Fuzzle
step
    .goto 2548,41.62,47.73
    >>Help Fuzzle escape Sunnyglade. (Biting the Hand)
    .complete 94963,1
step
    .goto 2548,41.59,47.73
    >>Click |cRXP_PICK_Fuzzle's Treasure|r
    .turnin 94963 >>Turn in Biting the Hand
step
    .goto 2548,39.58,62.07
    >>Kill |cRXP_ENEMY_Turner's Mill Lumberjack|r. Loot |cRXP_LOOT_Woodworker's Axe|r (Borrowed Blades)
    .complete 93788,1
    .mob Turner's Mill Lumberjack
step
    .goto 2548,30.02,59.79
    >>Kill |cRXP_ENEMY_Redridge Brute|r (Gnoll Infestation)
    >>Kill |cRXP_ENEMY_Redridge Mystic|r (Gnoll Infestation)
    >>Kill |cRXP_ENEMY_Redridge Brute|r, |cRXP_ENEMY_Redridge Scout|r or |cRXP_ENEMY_Redridge Mystic|r. Loot |cRXP_LOOT_Stolen Ore|r (Bristle Hills Bandits)
    .complete 94532,3
    .complete 94532,1
    .complete 94535,1
    .mob Redridge Brute
    .mob Redridge Mystic
    .mob Redridge Scout
step
    .goto 2548,19.33,70.39
    >>Kill |cRXP_ENEMY_Redridge Trapper|r (Gnoll Infestation)
    .complete 94532,2
    .mob Redridge Trapper
step
    .goto 2548,16.00,73.20
    >>Kill |cRXP_ENEMY_Snargl|r (elite, bring help). Loot |cRXP_LOOT_Snargl's Snout|r (Snargl's Snout)
    .complete 94533,1
    .mob Snargl
step
    .goto 2548,46.26,81.77
    >>Open |cRXP_PICK_Feed Satchel|r. Loot |cRXP_LOOT_Feed Satchel|r (Food for the Taking)
    >>Kill |cRXP_ENEMY_Meadowsbrook Farmhand|r (A Message in Blood)
    .complete 93787,1
    .complete 93786,1
    .mob Meadowsbrook Farmhand
step
    .goto 2548,47.53,68.55
    >>Go to |cRXP_PICK_Freshwater Crocolisk|r and do what the quest asks (Stick 'Em)
    .complete 95955,1
    .use 271639
    .target Freshwater Crocolisk
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 95062 >>Turn in Frazzlespark's Crate
    .turnin 93787 >>Turn in Food for the Taking
    .turnin 93786 >>Turn in A Message in Blood
    .accept 94480 >>Accept A Gift From Our Enemies
    .accept 94483 >>Accept Show Them How It's Done
    .target Krom'rosh
    *Show Them How It's Done: needed for quests in Krol'dok Stronghold
step
    .goto 2548,58.58,44.61
    >>Talk to |cRXP_FRIENDLY_Gorg|r
    .turnin 94480 >>Turn in A Gift From Our Enemies
    .accept 94481 >>Accept A Serving of Strength
    .target Gorg
step
    .goto 2548,59.69,37.18
    >>Go to |cRXP_PICK_Rog'mar Trainee|r and do what the quest asks (A Serving of Strength)
    .complete 94481,1
    .use 265066
    .target Rog'mar Trainee
step
    .goto 2548,58.58,44.61
    >>Talk to |cRXP_FRIENDLY_Gorg|r
    .turnin 94481 >>Turn in A Serving of Strength
    .target Gorg
step
    .goto 2548,58.13,45.32
    >>Talk to |cRXP_FRIENDLY_Tan'jani|r
    .turnin 95955 >>Turn in Stick 'Em
    .target Tan'jani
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
    .goto 2548,59.92,45.97
    >>Talk to |cRXP_FRIENDLY_Kreza Darkthorn|r
    .turnin 93788 >>Turn in Borrowed Blades
    .turnin 94535 >>Turn in Bristle Hills Bandits
    .accept 93976 >>Accept The Goblin Trader
    .target Kreza Darkthorn
step
    .goto 2548,60.46,47.86
    >>Talk to |cRXP_FRIENDLY_Neza Bloodsnout|r
    .turnin 94532 >>Turn in Gnoll Infestation
    .turnin 94533 >>Turn in Snargl's Snout
    .target Neza Bloodsnout
step
    .goto 2548,68.15,48.57
    >>Talk to |cRXP_FRIENDLY_Sleebo Fizzlespout|r
    .turnin 96063 >>Turn in Gaseous Gold
    .accept 96067 >>Accept Rock 'em and Sock 'em
    .target Sleebo Fizzlespout
step
    .goto 2548,68.25,48.68
    >>Kill |cRXP_ENEMY_G45-B4G|r (Rock 'em and Sock 'em)
    .complete 96067,1
    .mob G45-B4G
step
    .goto 2548,68.15,48.57
    >>Talk to |cRXP_FRIENDLY_Sleebo Fizzlespout|r
    .turnin 96067 >>Turn in Rock 'em and Sock 'em
    .target Sleebo Fizzlespout
step
    .goto 2548,75.99,52.65
    >>Talk to |cRXP_FRIENDLY_Jasper Geartoggle|r
    .accept 95982 >>Accept Not My Circus
    .target Jasper Geartoggle
step
    .goto 2548,75.99,52.65
    >>Bring |cRXP_LOOT_Briny Seafood Stew|r: from the auction house, a vendor or a profession (Not My Circus)
    *The arrow points to your next stop
    .complete 95982,1
step
    .goto 2548,75.99,52.65
    >>Talk to |cRXP_FRIENDLY_Jasper Geartoggle|r
    .turnin 95982 >>Turn in Not My Circus
    .target Jasper Geartoggle
step
    .goto 2548,79.02,54.20
    >>Talk to |cRXP_FRIENDLY_Fimbo Greasemitz|r
    .turnin 95121 >>Turn in A Taste of the Sea
    .target Fimbo Greasemitz
step
    .goto 2548,77.10,52.90
    >>Talk to |cRXP_FRIENDLY_Friz Frazzlespark|r
    .turnin 93976 >>Turn in The Goblin Trader
    .target Friz Frazzlespark
step
    .goto 2548,77.10,52.90
    >>|cRXP_WARN_The next quests are for level 38 and up. If you're lower, do another zone of your level first|r
    .xp 38
step
    .goto 2548,77.10,52.90
    >>Talk to |cRXP_FRIENDLY_Friz Frazzlespark|r
    .accept 95288 >>Accept Smuggler's Paradise
    .target Friz Frazzlespark
step
    .goto 2548,72.33,61.86
    >>Click |cRXP_PICK_Painted Hide|r
    .accept 95260 >>Accept Terrors From the Deep
step
    .goto 2548,78.48,53.94
    >>Click |cRXP_PICK_WANTED!|r
    .accept 95120 >>Accept WANTED: Old Rot-Chum
    .accept 95254 >>Accept WANTED: Trapclaw
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .turnin -97332,1 >>Turn in Twice Misplaced Trust if you have it
    .accept 95118 >>Accept Saltwater Savages
    .accept 95119 >>Accept Unfriendly Competition
    .target Wharfmaster Whizzbuzz
step
    .goto 2548,79.95,52.49
    >>Talk to |cRXP_FRIENDLY_Argo Brinewhistle|r
    .turnin 95260 >>Turn in Terrors From the Deep
    .accept 95261 >>Accept It Takes Guts
    .target Argo Brinewhistle
step
    .goto 2548,60.46,47.86
    >>Talk to |cRXP_FRIENDLY_Neza Bloodsnout|r
    .accept 96105 >>Accept King of the Wild Plains
    .target Neza Bloodsnout
step
    .goto 2548,59.92,45.97
    >>Talk to |cRXP_FRIENDLY_Kreza Darkthorn|r
    .turnin -94973,1 >>Turn in Krol'dok Moulding if you have it
    .target Kreza Darkthorn
    .isOnQuest 94973
step
    .goto 2548,59.92,45.97
    >>Talk to |cRXP_FRIENDLY_Kreza Darkthorn|r
    .accept 94974 >>Accept Key Ingredients
    .target Kreza Darkthorn
    *Key Ingredients: a quest of Krol'dok Stronghold, done there or close by
    *Only if you have done Krol'dok Moulding (94973)
    .isQuestTurnedIn 94973
step
    .goto 2548,59.92,45.97
    >>Bring |cRXP_LOOT_Iron Bar|r: from the auction house, a vendor or a profession (Key Ingredients)
    >>Bring |cRXP_LOOT_Thick Leather|r: from the auction house, a vendor or a profession (Key Ingredients)
    *The arrow points to your next stop
    .complete 94974,2
    .complete 94974,1
    .isOnQuest 94974
step
    .goto 2548,59.92,45.97
    >>Talk to |cRXP_FRIENDLY_Kreza Darkthorn|r
    .turnin 94974 >>Turn in Key Ingredients
    .target Kreza Darkthorn
    .isOnQuest 94974
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r
    .accept 94680 >>Accept Twilight Missives
    .accept 94672 >>Accept Encroaching Twilight
    .target Tran'gul
    *Twilight Missives: needed for quests in Krol'dok Stronghold
    *Encroaching Twilight: needed for quests in Krol'dok Stronghold
step
    .goto 2548,59.60,47.00
    >>Click |cRXP_PICK_Wanted|r
    .accept 95882 >>Accept WANTED: Scoutmaster Vargas
step
    .goto 2548,59.46,47.02
    >>Click |cRXP_PICK_WANTED!|r
    .accept 95992 >>Accept WANTED: Ghostmaw
step
    .goto 2548,59.41,53.89
    >>Kill |cRXP_ENEMY_Ombassa|r (elite, bring help). Loot |cRXP_LOOT_Ombassa's Hide|r. You need |cRXP_LOOT_Tallstrider Call|r for this, which the quest gives you (King of the Wild Plains)
    >>Kill |cRXP_ENEMY_Wildplains Huntress|r, |cRXP_ENEMY_Wildplains Patriarch|r or |cRXP_ENEMY_Glade Viper|r. Loot |cRXP_LOOT_Beast Entrails|r (It Takes Guts)
    .complete 96105,1
    .complete 95261,1
    .use 271779
    .mob Ombassa
    .mob Wildplains Huntress
    .mob Wildplains Patriarch
    .mob Glade Viper
step
    .goto 2548,46.12,49.44
    >>Kill |cRXP_ENEMY_Twilight Shadowmancer|r (Encroaching Twilight)
    >>Kill |cRXP_ENEMY_Twilight Shadowmancer|r. Loot |cRXP_LOOT_Twilight Missive|r (Twilight Missives)
    >>Kill |cRXP_ENEMY_Twilight Neophyte|r (Encroaching Twilight)
    >>Kill |cRXP_ENEMY_Twilight Raider|r (Encroaching Twilight)
    .complete 94672,2
    .complete 94680,1
    .complete 94672,3
    .complete 94672,1
    .mob Twilight Shadowmancer
    .mob Twilight Neophyte
    .mob Twilight Raider
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r
    .turnin 94672 >>Turn in Encroaching Twilight
    .turnin 94680 >>Turn in Twilight Missives
    .accept 94727 >>Accept Digging for Answers
    .target Tran'gul
    *Digging for Answers: needed for quests in Krol'dok Stronghold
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
    *The Purple Ones: needed for quests in Krol'dok Stronghold
    *Sickening Lights: needed for quests in Krol'dok Stronghold
step
    .goto 2548,47.95,48.02
    >>Talk to |cRXP_FRIENDLY_Twilight Brute|r
    .turnin 95417 >>Turn in The Purple Ones
    .accept 95601 >>Accept The Purple Ones
    .target Twilight Brute
    *The Purple Ones: needed for quests in Krol'dok Stronghold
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
    *Twilight No More!: needed for quests in Krol'dok Stronghold
step
    .goto 2548,44.85,51.20
    >>Kill |cRXP_ENEMY_Chogg'Zac|r (elite, bring help). Loot |cRXP_LOOT_Zac's Head|r (Twilight No More!)
    >>Kill |cRXP_ENEMY_Chogg'Zac|r (elite, bring help). Loot |cRXP_LOOT_Chogg's Head|r (Twilight No More!)
    .complete 95427,2
    .complete 95427,1
    .mob Chogg'Zac
step
    .goto 2548,49.95,46.99
    >>Talk to |cRXP_FRIENDLY_Clubtoe|r
    .turnin 95427 >>Turn in Twilight No More!
    .accept 95418 >>Accept Spread the Word
    .target Clubtoe
    *Spread the Word: needed for quests in Krol'dok Stronghold
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r
    .turnin 95418 >>Turn in Spread the Word
    .accept 95420 >>Accept Land of Giants
    .target Tran'gul
    *Land of Giants: needed for quests in Krol'dok Stronghold
step
    .goto 2548,64.50,14.69
    >>Talk to |cRXP_FRIENDLY_Clugfist|r
    .turnin 95420 >>Turn in Land of Giants
    .accept 95424 >>Accept Might Makes Right
    .accept 95425 >>Accept Unworthy Champion
    .target Clugfist
    *Might Makes Right: needed for quests in Krol'dok Stronghold
    *Unworthy Champion: needed for quests in Krol'dok Stronghold
step
    .goto 2548,70.73,28.09
    >>Talk to |cRXP_FRIENDLY_Na'zok|r
    .accept 95162 >>Accept Paletusk Harvesting
    .accept 95163 >>Accept Drive Them Back
    .target Na'zok
step
    .goto 2548,75.51,34.37
    >>Kill |cRXP_ENEMY_Scoutmaster Vargas|r (elite, bring help). Loot |cRXP_LOOT_Scoutmaster's Eye|r (WANTED: Scoutmaster Vargas)
    .complete 95882,1
    .mob Scoutmaster Vargas
step
    .goto 2548,86.36,36.98
    >>Kill |cRXP_ENEMY_Eastsea Musketeer|r (Unfriendly Competition)
    >>Kill |cRXP_ENEMY_Eastsea Buccaneer|r (Unfriendly Competition)
    >>Kill |cRXP_ENEMY_Eastsea Buccaneer|r or |cRXP_ENEMY_Eastsea Musketeer|r. Loot |cRXP_LOOT_Smuggled Goods|r (Smuggler's Paradise)
    .complete 95119,2
    .complete 95119,1
    .complete 95288,1
    .mob Eastsea Musketeer
    .mob Eastsea Buccaneer
step
    .goto 2548,76.12,28.63
    >>Kill |cRXP_ENEMY_Twilight Mauler|r (Might Makes Right)
    >>Kill |cRXP_ENEMY_Twilight Firecaller|r (Might Makes Right)
    .complete 95424,1
    .complete 95424,2
    .mob Twilight Mauler
    .mob Twilight Firecaller
step
    .goto 2548,74.78,25.64
    >>Open |cRXP_PICK_Rotflesh Mushroom|r. Loot |cRXP_LOOT_Rotflesh Mushroom|r (It Takes Guts)
    >>Kill |cRXP_ENEMY_Klunk|r. Loot |cRXP_LOOT_Skullbasher|r (Unworthy Champion)
    .complete 95261,2
    .complete 95425,1
    .mob Klunk
step
    .goto 2548,64.50,14.69
    >>Talk to |cRXP_FRIENDLY_Clugfist|r
    .turnin 95425 >>Turn in Unworthy Champion
    .turnin 95424 >>Turn in Might Makes Right
    .accept 94668 >>Accept Bloodmaster's Ring
    .accept 95428 >>Accept Clugfist's Decree
    .target Clugfist
    *Clugfist's Decree: needed for quests in Krol'dok Stronghold
step
    .goto 2548,65.59,21.32
    >>Talk to |cRXP_FRIENDLY_Jezap Jinglesprocket|r
    .turnin 94668 >>Turn in Bloodmaster's Ring
    .accept 94669 >>Accept Pay to Play
    .turnin 94669 >>Turn in Pay to Play
    .accept 94670 >>Accept Bloodmaster's Ring
    .target Jezap Jinglesprocket
step
    .goto 2548,65.39,19.74
    >>Go to |cRXP_PICK_Buzzbeak|r and do what the quest asks (Bloodmaster's Ring)
    .complete 94670,1
    .target Buzzbeak
step
    .goto 2548,65.59,21.32
    >>Talk to |cRXP_FRIENDLY_Jezap Jinglesprocket|r
    .turnin 94670 >>Turn in Bloodmaster's Ring
    .accept 94739 >>Accept Bloodmaster's Ring
    .target Jezap Jinglesprocket
step
    .goto 2548,65.39,19.74
    >>Kill |cRXP_ENEMY_Kronk|r (elite, bring help) (Bloodmaster's Ring)
    .complete 94739,1
    .mob Kronk
step
    .goto 2548,65.59,21.32
    >>Talk to |cRXP_FRIENDLY_Jezap Jinglesprocket|r
    .turnin 94739 >>Turn in Bloodmaster's Ring
    .accept 94962 >>Accept Bloodmaster's Ring
    .target Jezap Jinglesprocket
step
    .goto 2548,65.39,19.74
    >>Kill |cRXP_ENEMY_Bonegnaw|r (elite, bring help) (Bloodmaster's Ring)
    .complete 94962,1
    .mob Bonegnaw
step
    .goto 2548,65.59,21.32
    >>Talk to |cRXP_FRIENDLY_Jezap Jinglesprocket|r
    .turnin 94962 >>Turn in Bloodmaster's Ring
    .accept 94964 >>Accept Bloodmaster's Ring
    .target Jezap Jinglesprocket
step
    .goto 2548,65.39,19.74
    >>Kill |cRXP_ENEMY_Mog'thar|r (elite, bring help) (Bloodmaster's Ring)
    .complete 94964,1
    .mob Mog'thar
step
    .goto 2548,65.59,21.32
    >>Talk to |cRXP_FRIENDLY_Jezap Jinglesprocket|r
    .turnin 94964 >>Turn in Bloodmaster's Ring
    .accept 94733 >>Accept Our Ogre Friend
    .target Jezap Jinglesprocket
step
    .goto 2548,67.00,17.18
    >>Talk to |cRXP_FRIENDLY_Gobam|r
    .turnin 94733 >>Turn in Our Ogre Friend
    .accept 94734 >>Accept A Boar's Delight
    .target Gobam
step
    .goto 2548,67.24,21.75
    >>Talk to |cRXP_FRIENDLY_Hamur|r
    .accept 95183 >>Accept Step One: Rock
    .target Hamur
step
    .goto 2548,66.40,25.50
    >>Open |cRXP_PICK_Rock Pile|r. Loot |cRXP_LOOT_Good Rock|r (Step One: Rock)
    >>Kill |cRXP_ENEMY_Mature Paletusk|r. Loot |cRXP_LOOT_Chunk of Boar Meat|r (Paletusk Harvesting)
    .complete 95183,1
    .complete 95162,1
    .mob Mature Paletusk
step
    .goto 2548,59.20,41.69
    >>Open |cRXP_PICK_Riverweed|r. Loot |cRXP_LOOT_Riverweed|r (A Boar's Delight)
    >>Kill |cRXP_ENEMY_Ghostmaw|r (elite, bring help). Loot |cRXP_LOOT_Ghostmaw's Fang|r (WANTED: Ghostmaw)
    .complete 94734,2
    .complete 95992,1
    .mob Ghostmaw
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 95428 >>Turn in Clugfist's Decree
    .accept 94744 >>Accept The Wayward Warrior
    .target Krom'rosh
    *The Wayward Warrior: needed for quests in Krol'dok Stronghold
step
    .goto 2548,60.46,47.86
    >>Talk to |cRXP_FRIENDLY_Neza Bloodsnout|r
    .turnin 96105 >>Turn in King of the Wild Plains
    .turnin 95882 >>Turn in WANTED: Scoutmaster Vargas
    .target Neza Bloodsnout
step
    .goto 2548,77.10,52.90
    >>Talk to |cRXP_FRIENDLY_Friz Frazzlespark|r
    .turnin 95288 >>Turn in Smuggler's Paradise
    .accept 95293 >>Accept Smuggler's Special
    .target Friz Frazzlespark
step
    .goto 2548,79.95,52.49
    >>Talk to |cRXP_FRIENDLY_Argo Brinewhistle|r
    .turnin 95261 >>Turn in It Takes Guts
    .accept 95267 >>Accept The Monster Surfaces
    .target Argo Brinewhistle
step
    .goto 2548,84.38,51.20
    >>Kill |cRXP_ENEMY_Trapclaw|r. Loot |cRXP_LOOT_Trapclaw's Pincer|r (WANTED: Trapclaw)
    .complete 95254,1
    .mob Trapclaw
step
    .goto 2548,91.26,39.72
    >>Talk to |cRXP_FRIENDLY_Captain Bentcoin|r
    .turnin 95293 >>Turn in Smuggler's Special
    .target Captain Bentcoin
step
    .goto 2548,91.20,39.75
    >>Talk to |cRXP_FRIENDLY_Captain Haynes|r
    .accept 95294 >>Accept Smuggler's Bargain
    .target Captain Haynes
step
    .goto 2548,77.10,52.90
    >>Talk to |cRXP_FRIENDLY_Friz Frazzlespark|r
    .turnin 95294 >>Turn in Smuggler's Bargain
    .accept 95295 >>Accept I Know a Guy
    .accept 95296 >>Accept Shipping and Handling
    .target Friz Frazzlespark
    *I Know a Guy: keep it, you turn it in when you go to Caravaneer Ruzzgot in Stranglethorn Vale
    *Shipping and Handling: keep it, you turn it in when you go to Wharfmaster Steamfizzle in Tanaris
step
    .goto 2548,73.23,67.01
    >>Kill |cRXP_ENEMY_Murloc Oracle|r (Saltwater Savages)
    >>Kill |cRXP_ENEMY_Murloc Warrior|r (Saltwater Savages)
    .complete 95118,2
    .complete 95118,1
    .mob Murloc Oracle
    .mob Murloc Warrior
step
    .goto 2548,74.42,72.63
    >>Kill |cRXP_ENEMY_Monstrous Threshadon|r. Loot |cRXP_LOOT_Sea Monster's Head|r. You need |cRXP_LOOT_Big Ball o' Bait|r for this, which the quest gives you (The Monster Surfaces)
    .complete 95267,1
    .use 268647
    .mob Monstrous Threshadon
step
    .goto 2548,77.22,72.78
    >>Kill |cRXP_ENEMY_Old Rot-Chum|r (elite, bring help). Loot |cRXP_LOOT_Rot-Covered Harpoon|r (WANTED: Old Rot-Chum)
    .complete 95120,1
    .mob Old Rot-Chum
step
    .goto 2548,79.02,54.20
    >>Talk to |cRXP_FRIENDLY_Fimbo Greasemitz|r
    .turnin 95254 >>Turn in WANTED: Trapclaw
    .target Fimbo Greasemitz
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .turnin 95120 >>Turn in WANTED: Old Rot-Chum
    .turnin 95118 >>Turn in Saltwater Savages
    .turnin 95119 >>Turn in Unfriendly Competition
    .target Wharfmaster Whizzbuzz
step
    .goto 2548,79.95,52.49
    >>Talk to |cRXP_FRIENDLY_Argo Brinewhistle|r
    .turnin 95267 >>Turn in The Monster Surfaces
    .target Argo Brinewhistle
step
    .goto 2548,78.85,36.34
    >>Open |cRXP_PICK_Freshly Picked Berries|r. Loot |cRXP_LOOT_Sweetberry|r (A Boar's Delight)
    .complete 94734,1
step
    .goto 2548,72.26,38.46
    >>Go to |cRXP_PICK_Young Paletusk|r and do what the quest asks (Drive Them Back)
    .complete 95163,1
    .use 268521
    .target Young Paletusk
step
    .goto 2548,70.73,28.09
    >>Talk to |cRXP_FRIENDLY_Na'zok|r
    .turnin 95162 >>Turn in Paletusk Harvesting
    .turnin 95163 >>Turn in Drive Them Back
    .target Na'zok
step
    .goto 2548,73.39,24.72
    >>Talk to |cRXP_FRIENDLY_Jom-jom|r
    .accept 94556 >>Accept Jom-jom's Escape
    .target Jom-jom
step
    .goto 2548,64.57,14.84
    >>Help Jom-Jom reach Bolder'ok (Jom-jom's Escape)
    .complete 94556,1
step
    .goto 2548,64.50,14.69
    >>Talk to |cRXP_FRIENDLY_Clugfist|r
    .turnin 94556 >>Turn in Jom-jom's Escape
    .target Clugfist
step
    .goto 2548,67.00,17.18
    >>Talk to |cRXP_FRIENDLY_Gobam|r
    .turnin 94734 >>Turn in A Boar's Delight
    .accept 94737 >>Accept A Treat for a Friend
    .target Gobam
step
    .goto 2548,67.24,21.75
    >>Talk to |cRXP_FRIENDLY_Hamur|r
    .turnin 95183 >>Turn in Step One: Rock
    .accept 96026 >>Accept Step Two: More Rock
    .target Hamur
step
    .goto 2548,67.24,21.75
    >>Bring |cRXP_LOOT_Heavy Weightstone|r: from the auction house, a vendor or a profession (Step Two: More Rock)
    *The arrow points to your next stop
    .complete 96026,1
step
    .goto 2548,67.24,21.75
    >>Talk to |cRXP_FRIENDLY_Hamur|r
    .turnin 96026 >>Turn in Step Two: More Rock
    .target Hamur
step
    .goto 2548,65.59,21.32
    >>Talk to |cRXP_FRIENDLY_Jezap Jinglesprocket|r
    .turnin 94737 >>Turn in A Treat for a Friend
    .target Jezap Jinglesprocket
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .turnin 94744 >>Turn in The Wayward Warrior
    .accept 95431 >>Accept Rumblings of Discontent
    .target Da'grosh
step
    .goto 2548,27.32,36.98
    >>Talk to |cRXP_FRIENDLY_Crag'rog|r
    .turnin 95431 >>Turn in Rumblings of Discontent
    .accept 95432 >>Accept Rise Up!
    .target Crag'rog
step
    .goto 2548,26.47,35.58
    >>Go to |cRXP_PICK_Ogre Miner|r and do what the quest asks (Rise Up!)
    .complete 95432,1
    .target Ogre Miner
step
    .goto 2548,27.32,36.98
    >>Talk to |cRXP_FRIENDLY_Crag'rog|r
    .turnin 95432 >>Turn in Rise Up!
    .target Crag'rog
step
    .goto 2548,30.21,69.07
    >>Talk to |cRXP_FRIENDLY_Gelinda Coppergleam|r
    .accept 95792 >>Accept Clear 'em Out
    .accept 95934 >>Accept Proof of Profit
    .target Gelinda Coppergleam
step
    .goto 2548,31.48,73.20
    >>Kill |cRXP_ENEMY_Scaldaron|r (elite, bring help) until you get |cRXP_LOOT_Head of Scaldaron|r, then use it to start the quest
    .mob Scaldaron
    .collect 271613,1,95936
    .use 271613
    .accept 95936 >>Accept Hail the Dragonslayer
step
    .goto 2548,30.09,73.29
    >>You already carry |cRXP_LOOT_Head of Scaldaron|r (Hail the Dragonslayer)
    *The arrow points to your next stop
    .complete 95936,1
step
    .goto 2548,30.09,73.29
    >>Open |cRXP_PICK_Cubic Draconia|r. Loot |cRXP_LOOT_Cubic Draconia|r (Proof of Profit)
    >>Kill |cRXP_ENEMY_Cinderscale Whelp|r (Clear 'em Out)
    >>Kill |cRXP_ENEMY_Cinderscale Warrior|r (Clear 'em Out)
    .complete 95934,1
    .complete 95792,1
    .complete 95792,2
    .mob Cinderscale Whelp
    .mob Cinderscale Warrior
step
    .goto 2548,30.21,69.07
    >>Talk to |cRXP_FRIENDLY_Gelinda Coppergleam|r
    .turnin 95934 >>Turn in Proof of Profit
    .turnin 95792 >>Turn in Clear 'em Out
    .target Gelinda Coppergleam
step
    .goto 2548,58.13,45.32
    >>Talk to |cRXP_FRIENDLY_Tan'jani|r
    .turnin 95992 >>Turn in WANTED: Ghostmaw
    .accept 95033 >>Accept On the Other Side (level 40)
    .target Tan'jani
    *On the Other Side: keep it, you turn it in when you go to Witch Doctor Uzer'i in Feralas
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 95936 >>Turn in Hail the Dragonslayer
    .target Krom'rosh
]])

-- Source: guides/horde/zones/36_40_Stranglethorn_Vale.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 36-40 Stranglethorn Vale (H)
#displayname 36-40 Stranglethorn Vale
#next 41-45 Stranglethorn Vale (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,32.16,27.72
    >>|cRXP_WARN_The quests in this guide are for level 36 and up. If you're lower, do another zone of your level first|r
    .xp 36
step
    .goto Stranglethorn Vale,32.16,27.72
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Sunken Treasure: from Shakes O'Breen in Arathi Highlands
    *On the Lam: from Bibbly F'utzbuckle in Desolace
    *I Know a Guy: from Friz Frazzlespark in Riverglades
    +On my way
step
    .goto Stranglethorn Vale,32.16,27.72
    >>Talk to |cRXP_FRIENDLY_Nimboya|r
    .accept 584 >>Accept Bloodscalp Clan Heads
    .target Nimboya
    *Only if you have done Headhunting (582, in the 31-35 guide)
    .isQuestTurnedIn 582
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .accept 95748 >>Accept The Gurubashi Legends of Old
    .target Kin'weelay
    *The Gurubashi Legends of Old: needed for quests in The Drowned City
    *Only if you have done The Vile Reef (629, in the 31-35 guide)
    .isQuestTurnedIn 629
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .accept 598 >>Accept Split Bone Necklace
    .target Kin'weelay
    *Only if you have done Bloody Bone Necklaces (596, in the 31-35 guide); The Vile Reef (629, in the 31-35 guide)
    .isQuestTurnedIn 596
    .isQuestTurnedIn 629
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin -78823,1 >>Turn in Terror of the Desert Skies if you have it
    .target Hemet Nesingwary
    .isOnQuest 78823
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .accept 196 >>Accept Raptor Mastery
    .target Hemet Nesingwary
    *Only if you have done Raptor Mastery (195, in the 31-35 guide)
    .isQuestTurnedIn 195
step
    .goto Stranglethorn Vale,35.66,10.53
    >>Talk to |cRXP_FRIENDLY_Barnil Stonepot|r
    .accept 338 >>Accept The Green Hills of Stranglethorn
    .target Barnil Stonepot
    *Only if you have done Welcome to the Jungle (583, in the 28-30 guide)
    .isQuestTurnedIn 583
step
    .goto Stranglethorn Vale,35.66,10.53
    >>Talk to |cRXP_FRIENDLY_Barnil Stonepot|r
    .accept 339 >>Accept Chapter I
    .accept 340 >>Accept Chapter II
    .accept 341 >>Accept Chapter III
    .accept 342 >>Accept Chapter IV
    .target Barnil Stonepot
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Talk to |cRXP_FRIENDLY_Sir S. J. Erlgadin|r
    .accept 193 >>Accept Panther Mastery
    .target Sir S. J. Erlgadin
    *Only if you have done Panther Mastery (192, in the 31-35 guide)
    .isQuestTurnedIn 192
step
    .goto Stranglethorn Vale,24.79,10.98
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 20|r (Chapter III)
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 1|r (Chapter I)
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 8|r (Chapter I)
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 27|r (Chapter IV)
    .complete 341,2
    .complete 339,1
    .complete 339,4
    .complete 342,3
    .mob Bloodscalp Mystic
    .mob Bloodscalp Scout
    .mob Bloodscalp Hunter
step
    .goto Stranglethorn Vale,23.44,8.12
    >>Kill |cRXP_ENEMY_Gan'zulah|r. Loot |cRXP_LOOT_Gan'zulah's Head|r (Bloodscalp Clan Heads)
    >>Kill |cRXP_ENEMY_Nezzliok the Dire|r. Loot |cRXP_LOOT_Nezzliok's Head|r (Bloodscalp Clan Heads)
    .complete 584,1
    .complete 584,2
    .mob Gan'zulah
    .mob Nezzliok the Dire
    .isOnQuest 584
step
    .goto Stranglethorn Vale,22.95,12.02
    >>Open |cRXP_PICK_Fall of Gurubashi|r. Loot |cRXP_LOOT_The Third Troll Legend|r (The Gurubashi Legends of Old)
    .complete 95748,1
    .isOnQuest 95748
step
    .goto Stranglethorn Vale,32.22,27.60
    >>Click |cRXP_PICK_Bubbling Cauldron|r
    .turnin 584 >>Turn in Bloodscalp Clan Heads
    .isOnQuest 584
step
    .goto Stranglethorn Vale,32.22,27.60
    >>Click |cRXP_PICK_Bubbling Cauldron|r
    .accept 585 >>Accept Speaking with Nezzliok
    .isQuestTurnedIn 584
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 95748 >>Turn in The Gurubashi Legends of Old
    .target Kin'weelay
    .isOnQuest 95748
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .accept 95770 >>Accept Locating the Lost City
    .target Kin'weelay
    *Locating the Lost City: needed for quests in The Drowned City
    .isQuestTurnedIn 95748
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r
    .accept 95141 >>Accept Report to Rog'mar
    .target Commander Aggro'gosh
    *Report to Rog'mar: keep it, you turn it in when you go to Krom'rosh in Riverglades
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r
    .accept 95773 >>Accept Enemies in the Water
    .target Commander Aggro'gosh
    *Enemies in the Water: needed for quests in The Drowned City
    .isQuestTurnedIn 95748
step
    .goto Stranglethorn Vale,32.12,29.24
    >>Talk to |cRXP_FRIENDLY_Far Seer Mok'thardin|r
    .accept 572 >>Accept Mok'thardin's Enchantment
    .target Far Seer Mok'thardin
    *Only if you have done Mok'thardin's Enchantment (570, in the 31-35 guide)
    .isQuestTurnedIn 570
step
    .goto Stranglethorn Vale,30.64,44.10
    >>Kill |cRXP_ENEMY_Jungle Stalker|r (Raptor Mastery)
    .complete 196,1
    .mob Jungle Stalker
    .isOnQuest 196
step
    .goto Stranglethorn Vale,30.64,44.10
    >>Kill |cRXP_ENEMY_Jungle Stalker|r. Loot |cRXP_LOOT_Jungle Stalker Feather|r (Mok'thardin's Enchantment)
    .complete 572,1
    .mob Jungle Stalker
    .isOnQuest 572
step
    .goto Stranglethorn Vale,45.98,40.36
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 18|r (Chapter III)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 4|r (Chapter I)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 26|r (Chapter IV)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 6|r (Chapter I)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 10|r (Chapter II)
    .complete 341,1
    .complete 339,2
    .complete 342,2
    .complete 339,3
    .complete 340,1
    .mob Skullsplitter Warrior
    .mob Skullsplitter Axe Thrower
    .mob Skullsplitter Mystic
step
    .goto Stranglethorn Vale,45.98,40.36
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 11|r (Chapter II)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 14|r (Chapter II)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 16|r (Chapter II)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 21|r (Chapter III)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 24|r (Chapter III)
    .complete 340,2
    .complete 340,3
    .complete 340,4
    .complete 341,3
    .complete 341,4
    .mob Skullsplitter Warrior
    .mob Skullsplitter Axe Thrower
    .mob Skullsplitter Mystic
step
    .goto Stranglethorn Vale,45.98,40.36
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 25|r (Chapter IV)
    .complete 342,1
    .mob Skullsplitter Warrior
    .mob Skullsplitter Axe Thrower
    .mob Skullsplitter Mystic
step
    .goto Stranglethorn Vale,45.98,40.36
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Split Bone Necklace|r (Split Bone Necklace)
    .complete 598,1
    .mob Skullsplitter Warrior
    .mob Skullsplitter Axe Thrower
    .mob Skullsplitter Mystic
    .isOnQuest 598
step
    .goto Stranglethorn Vale,46.48,39.09
    >>Kill |cRXP_ENEMY_Skullsplitter Mystic|r until you get |cRXP_LOOT_Partial Mystical Notes|r, then use it to start the quest
    .mob Skullsplitter Mystic
    .collect 213127,1,95384
    .use 213127
    .accept 95384 >>Accept Partial Mystical Notes
step
    .goto Stranglethorn Vale,47.65,39.54
    >>You already carry |cRXP_LOOT_Partial Mystical Notes|r (Partial Mystical Notes)
    *The arrow points to your next stop
    .complete 95384,1
step
    .goto Stranglethorn Vale,47.65,39.54
    >>Open |cRXP_PICK_Zul'Mamwe Trophy Skulls|r. Loot |cRXP_LOOT_Zul'Mamwe Trophy|r (Speaking with Nezzliok)
    .complete 585,3
    .isOnQuest 585
step
    .goto Stranglethorn Vale,46.13,32.33
    >>Open |cRXP_PICK_Balia'mah Trophy Skulls|r. Loot |cRXP_LOOT_Balia'mah Trophy|r (Speaking with Nezzliok)
    .complete 585,1
    .isOnQuest 585
step
    .goto Stranglethorn Vale,47.20,28.80
    >>Kill |cRXP_ENEMY_Bhag'thera|r (elite, bring help). Loot |cRXP_LOOT_Fang of Bhag'thera|r (Panther Mastery)
    .complete 193,1
    .mob Bhag'thera
    .isOnQuest 193
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 196 >>Turn in Raptor Mastery
    .target Hemet Nesingwary
    .isOnQuest 196
step
    .goto Stranglethorn Vale,35.66,10.53
    >>Talk to |cRXP_FRIENDLY_Barnil Stonepot|r
    .turnin 341 >>Turn in Chapter III
    .turnin 339 >>Turn in Chapter I
    .turnin 340 >>Turn in Chapter II
    .turnin 342 >>Turn in Chapter IV
    .target Barnil Stonepot
step
    .goto Stranglethorn Vale,35.66,10.53
    >>You got |cRXP_LOOT_Green Hills of Stranglethorn - Chapter IV|r for turning in Chapter IV (The Green Hills of Stranglethorn)
    >>You got |cRXP_LOOT_Green Hills of Stranglethorn - Chapter III|r for turning in Chapter III (The Green Hills of Stranglethorn)
    >>You got |cRXP_LOOT_Green Hills of Stranglethorn - Chapter II|r for turning in Chapter II (The Green Hills of Stranglethorn)
    >>You got |cRXP_LOOT_Green Hills of Stranglethorn - Chapter I|r for turning in Chapter I (The Green Hills of Stranglethorn)
    *The arrow points to your next stop
    .complete 338,4
    .complete 338,3
    .complete 338,2
    .complete 338,1
    .isOnQuest 338
step
    .goto Stranglethorn Vale,35.66,10.53
    >>Talk to |cRXP_FRIENDLY_Barnil Stonepot|r
    .turnin 338 >>Turn in The Green Hills of Stranglethorn
    .target Barnil Stonepot
    .isOnQuest 338
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Talk to |cRXP_FRIENDLY_Sir S. J. Erlgadin|r
    .turnin 193 >>Turn in Panther Mastery
    .target Sir S. J. Erlgadin
    .isOnQuest 193
step
    .goto Stranglethorn Vale,32.12,29.24
    >>Talk to |cRXP_FRIENDLY_Far Seer Mok'thardin|r
    .turnin 572 >>Turn in Mok'thardin's Enchantment
    .target Far Seer Mok'thardin
    .isOnQuest 572
step
    .goto Stranglethorn Vale,32.12,29.24
    >>Talk to |cRXP_FRIENDLY_Far Seer Mok'thardin|r
    .accept 571 >>Accept Mok'thardin's Enchantment
    .target Far Seer Mok'thardin
    .isQuestTurnedIn 572
step
    .goto Stranglethorn Vale,23.09,25.96
    >>Kill |cRXP_ENEMY_Brinescale Skirmisher|r. Loot |cRXP_LOOT_Brinescale Trident|r (Enemies in the Water)
    .complete 95773,1
    .mob Brinescale Skirmisher
    .isOnQuest 95773
step
    .goto Stranglethorn Vale,22.07,27.47
    >>Find the Drowned City Entrance (Locating the Lost City)
    .complete 95770,1
    .isOnQuest 95770
step
    .goto Stranglethorn Vale,26.35,73.56
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Lozgil|r
    .accept 97332 >>Accept Twice Misplaced Trust
    .target Wharfmaster Lozgil
    *Twice Misplaced Trust: keep it, you turn it in when you go to Wharfmaster Whizzbuzz in Riverglades
    *Only if you have done Anything of Value (97328, in the 31-35 guide); Zimmix's Great Escape (97331, in the 31-35 guide)
    .isQuestTurnedIn 97328
    .isQuestTurnedIn 97331
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Talk to |cRXP_FRIENDLY_"Sea Wolf" MacKinley|r
    .accept 606 >>Accept Scaring Shaky
    .target "Sea Wolf" MacKinley
step
    .goto Stranglethorn Vale,28.10,76.22
    >>Talk to |cRXP_FRIENDLY_First Mate Crazz|r
    .accept 595 >>Accept The Bloodsail Buccaneers (level 37)
    .target First Mate Crazz
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .turnin -95295,1 >>Turn in I Know a Guy if you have it
    .target Caravaneer Ruzzgot
    .isOnQuest 95295
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .accept 95322 >>Accept Get the Goods
    .target Caravaneer Ruzzgot
    *Only if you have done I Know a Guy (95295, starts in Riverglades)
    .isQuestTurnedIn 95295
step
    .goto Stranglethorn Vale,27.28,69.52
    >>Click |cRXP_PICK_Bloodsail Correspondence|r
    .turnin 595 >>Turn in The Bloodsail Buccaneers
    .accept 597 >>Accept The Bloodsail Buccaneers (level 37)
step
    .goto Stranglethorn Vale,32.57,66.64
    >>Kill |cRXP_ENEMY_Elder Mistvale Gorilla|r. Loot |cRXP_LOOT_Mistvale Giblets|r (Scaring Shaky)
    .complete 606,1
    .mob Elder Mistvale Gorilla
step
    .goto Stranglethorn Vale,32.57,66.64
    >>Kill |cRXP_ENEMY_Elder Mistvale Gorilla|r. Loot |cRXP_LOOT_Aged Gorilla Sinew|r (Mok'thardin's Enchantment)
    .complete 571,1
    .mob Elder Mistvale Gorilla
    .isOnQuest 571
step
    .goto Stranglethorn Vale,29.85,71.00
    >>Go to |cRXP_PICK_Bloodsail Trunk|r and do what the quest asks (Get the Goods)
    .complete 95322,1
    .isOnQuest 95322
step
    .goto Stranglethorn Vale,26.90,73.59
    >>Talk to |cRXP_FRIENDLY_"Shaky" Phillipe|r
    .turnin 606 >>Turn in Scaring Shaky
    .accept 607 >>Accept Return to MacKinley
    .target "Shaky" Phillipe
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .turnin 95322 >>Turn in Get the Goods
    .target Caravaneer Ruzzgot
    .isOnQuest 95322
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .accept 95325 >>Accept We've Been Robbed!
    .target Caravaneer Ruzzgot
    .isQuestTurnedIn 95322
step
    .goto Stranglethorn Vale,28.10,76.22
    >>Talk to |cRXP_FRIENDLY_First Mate Crazz|r
    .turnin 597 >>Turn in The Bloodsail Buccaneers
    .accept 599 >>Accept The Bloodsail Buccaneers (level 37)
    .target First Mate Crazz
step
    .goto Stranglethorn Vale,28.59,75.90
    >>Talk to |cRXP_FRIENDLY_Dizzy One-Eye|r
    .accept 576 >>Accept Keep An Eye Out (level 37)
    .target Dizzy One-Eye
step
    .goto Stranglethorn Vale,28.38,76.25
    >>Talk to |cRXP_FRIENDLY_Dudd Fizzlescroll|r
    .turnin 95384 >>Turn in Partial Mystical Notes
    .target Dudd Fizzlescroll
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Talk to |cRXP_FRIENDLY_"Sea Wolf" MacKinley|r
    .turnin 607 >>Turn in Return to MacKinley
    .target "Sea Wolf" MacKinley
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Talk to |cRXP_FRIENDLY_Fleet Master Seahorn|r
    .turnin -669,1 >>Turn in Sunken Treasure if you have it
    .target Fleet Master Seahorn
    .isOnQuest 669
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Talk to |cRXP_FRIENDLY_Fleet Master Seahorn|r
    .accept 670 >>Accept Sunken Treasure
    .target Fleet Master Seahorn
    *Sunken Treasure: keep it, you turn it in when you go to Shakes O'Breen in Arathi Highlands
    *Only if you have done Sunken Treasure (669, starts in Arathi Highlands)
    .isQuestTurnedIn 669
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Talk to |cRXP_FRIENDLY_Fleet Master Seahorn|r
    .turnin 599 >>Turn in The Bloodsail Buccaneers
    .target Fleet Master Seahorn
step
    .goto Stranglethorn Vale,27.12,77.21
    >>Talk to |cRXP_FRIENDLY_Crank Fizzlebub|r
    .accept 600 >>Accept Venture Company Mining
    .target Crank Fizzlebub
    *Only if you have done Singing Blue Shards (605, in the 31-35 guide)
    .isQuestTurnedIn 605
step
    .goto Stranglethorn Vale,26.98,77.29
    >>Talk to |cRXP_FRIENDLY_Tokal|r
    .turnin -79235,1 >>Turn in On the Lam if you have it
    .target Tokal
    .isOnQuest 79235
step
    .goto Stranglethorn Vale,26.98,77.29
    >>Talk to |cRXP_FRIENDLY_Tokal|r
    .accept 79236 >>Accept Cherry for Your Thoughts?
    .target Tokal
    *Only if you have done On the Lam (79235, starts in Desolace)
    .isQuestTurnedIn 79235
step
    .goto Stranglethorn Vale,27.00,77.13
    >>Talk to |cRXP_FRIENDLY_Kebok|r
    .accept 209 >>Accept Skullsplitter Tusks (level 37)
    .target Kebok
    *Only if you have done Bloodscalp Ears (189, in the 31-35 guide)
    .isQuestTurnedIn 189
step
    .goto Stranglethorn Vale,27.04,77.17
    >>Buy |cRXP_LOOT_Cherry Grog|r from |cRXP_FRIENDLY_Nixxrax Fillamug|r (Cherry for Your Thoughts?)
    .complete 79236,1
    .target Nixxrax Fillamug
    .isOnQuest 79236
step
    .goto Stranglethorn Vale,26.98,77.29
    >>Talk to |cRXP_FRIENDLY_Tokal|r
    .turnin 79236 >>Turn in Cherry for Your Thoughts?
    .target Tokal
    .isOnQuest 79236
step
    .goto Stranglethorn Vale,26.92,77.35
    >>Talk to |cRXP_FRIENDLY_Deeg|r
    .accept 587 >>Accept Up to Snuff (level 37)
    .target Deeg
step
    .goto Stranglethorn Vale,29.45,89.46
    >>Kill |cRXP_ENEMY_Bloodsail Sea Dog|r, |cRXP_ENEMY_Bloodsail Deckhand|r or |cRXP_ENEMY_Bloodsail Elder Magus|r. Loot |cRXP_LOOT_Dizzy's Eye|r (Keep An Eye Out)
    >>Kill |cRXP_ENEMY_Bloodsail Sea Dog|r, |cRXP_ENEMY_Bloodsail Deckhand|r or |cRXP_ENEMY_Bloodsail Elder Magus|r. Loot |cRXP_LOOT_Snuff|r (Up to Snuff)
    .complete 576,1
    .complete 587,1
    .mob Bloodsail Sea Dog
    .mob Bloodsail Deckhand
    .mob Bloodsail Elder Magus
step
    .goto Stranglethorn Vale,28.59,75.90
    >>Talk to |cRXP_FRIENDLY_Dizzy One-Eye|r
    .turnin 576 >>Turn in Keep An Eye Out
    .target Dizzy One-Eye
step
    .goto Stranglethorn Vale,41.67,43.91
    >>Kill |cRXP_ENEMY_Venture Co. Strip Miner|r, |cRXP_ENEMY_Venture Co. Tinkerer|r or |cRXP_ENEMY_Venture Co. Surveyor|r. Loot |cRXP_LOOT_Singing Blue Crystal|r (Venture Company Mining)
    .complete 600,1
    .mob Venture Co. Strip Miner
    .mob Venture Co. Tinkerer
    .mob Venture Co. Surveyor
    .isOnQuest 600
step
    .goto Stranglethorn Vale,42.21,36.11
    >>Open |cRXP_PICK_Ziata'jai Trophy Skulls|r. Loot |cRXP_LOOT_Ziata'jai Trophy|r (Speaking with Nezzliok)
    .complete 585,2
    .isOnQuest 585
step
    .goto Stranglethorn Vale,45.06,34.07
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Skullsplitter Tusk|r (Skullsplitter Tusks)
    .complete 209,1
    .mob Skullsplitter Warrior
    .mob Skullsplitter Axe Thrower
    .mob Skullsplitter Mystic
    .isOnQuest 209
step
    .goto Stranglethorn Vale,42.77,18.54
    >>Click |cRXP_PICK_Venture Co. Ledger|r
    .turnin 95325 >>Turn in We've Been Robbed!
    .isOnQuest 95325
step
    .goto Stranglethorn Vale,42.77,18.54
    >>Click |cRXP_PICK_Venture Co. Ledger|r
    .accept 95326 >>Accept The Big Payback
    .isQuestTurnedIn 95325
step
    .goto Stranglethorn Vale,43.36,20.43
    >>Kill |cRXP_ENEMY_Venture Co. Agent|r. Loot |cRXP_LOOT_Ruzzgot's Shipment|r (The Big Payback)
    .complete 95326,1
    .mob Venture Co. Agent
    .isOnQuest 95326
step
    .goto Stranglethorn Vale,32.22,27.60
    >>Click |cRXP_PICK_Bubbling Cauldron|r
    .turnin 585 >>Turn in Speaking with Nezzliok
    .isOnQuest 585
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 95770 >>Turn in Locating the Lost City
    .target Kin'weelay
    .isOnQuest 95770
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .accept 95775 >>Accept The Drowned City
    .target Kin'weelay
    *The Drowned City: done inside The Drowned City. Pick it up now, finish it with a group
    .isQuestTurnedIn 95770
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .accept 96078 >>Accept A Tale Spun Around the Fire
    .target Kin'weelay
    *A Tale Spun Around the Fire: keep it, you turn it in when you go to Master Gadrin in Durotar
    .isQuestTurnedIn 95775
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 598 >>Turn in Split Bone Necklace
    .target Kin'weelay
    .isOnQuest 598
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r
    .turnin 95773 >>Turn in Enemies in the Water
    .target Commander Aggro'gosh
    .isOnQuest 95773
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r
    .accept 95776 >>Accept The Only Good Brinescale...
    .target Commander Aggro'gosh
    *The Only Good Brinescale...: done inside The Drowned City. Pick it up now, finish it with a group
    .isQuestTurnedIn 95770
step
    .goto Stranglethorn Vale,32.12,29.24
    >>Talk to |cRXP_FRIENDLY_Far Seer Mok'thardin|r
    .turnin 571 >>Turn in Mok'thardin's Enchantment
    .target Far Seer Mok'thardin
    .isOnQuest 571
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .turnin 95326 >>Turn in The Big Payback
    .target Caravaneer Ruzzgot
    .isOnQuest 95326
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .accept 95327 >>Accept All's Well That Ends Well
    .target Caravaneer Ruzzgot
    *All's Well That Ends Well: keep it, you turn it in when you go to Friz Frazzlespark in Riverglades
    .isQuestTurnedIn 95326
step
    .goto Stranglethorn Vale,27.00,77.13
    >>Talk to |cRXP_FRIENDLY_Kebok|r
    .turnin 209 >>Turn in Skullsplitter Tusks
    .target Kebok
    .isOnQuest 209
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .accept 95789 >>Accept Shady Saltseers
    .accept 95791 >>Accept The Saltseer Captain
    .target Krazek
    *Shady Saltseers: done inside The Drowned City. Pick it up now, finish it with a group
    *The Saltseer Captain: done inside The Drowned City. Pick it up now, finish it with a group
step
    .goto Stranglethorn Vale,26.92,77.35
    >>Talk to |cRXP_FRIENDLY_Deeg|r
    .turnin 587 >>Turn in Up to Snuff
    .target Deeg
step
    .goto Stranglethorn Vale,27.12,77.21
    >>Talk to |cRXP_FRIENDLY_Crank Fizzlebub|r
    .turnin 600 >>Turn in Venture Company Mining
    .target Crank Fizzlebub
    .isOnQuest 600
step
    .goto Stranglethorn Vale,27.12,77.21
    >>|cRXP_WARN_The next quests are for level 40 and up. If you're lower, do another zone of your level first|r
    .xp 40
step
    .goto Stranglethorn Vale,27.12,77.21
    >>Talk to |cRXP_FRIENDLY_Crank Fizzlebub|r
    .turnin -1118,1 >>Turn in Back to Booty Bay if you have it
    .target Crank Fizzlebub
    .isOnQuest 1118
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Talk to |cRXP_FRIENDLY_Fleet Master Seahorn|r
    .accept 604 >>Accept The Bloodsail Buccaneers
    .target Fleet Master Seahorn
step
    .goto Stranglethorn Vale,26.76,76.38
    >>Talk to |cRXP_FRIENDLY_Privateer Bloads|r
    .accept 617 >>Accept Akiris by the Bundle
    .target Privateer Bloads
step
    .goto Stranglethorn Vale,27.05,62.46
    >>Kill |cRXP_ENEMY_Naga Explorer|r. Loot |cRXP_LOOT_Akiris Reed|r (Akiris by the Bundle)
    .complete 617,1
    .mob Naga Explorer
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .accept 197 >>Accept Raptor Mastery
    .target Hemet Nesingwary
    .isQuestTurnedIn 196
step
    .goto Stranglethorn Vale,31.50,41.20
    >>Kill |cRXP_ENEMY_Tethis|r (elite, bring help). Loot |cRXP_LOOT_Talon of Tethis|r (Raptor Mastery)
    .complete 197,1
    .mob Tethis
    .isOnQuest 197
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 197 >>Turn in Raptor Mastery
    .target Hemet Nesingwary
    .isOnQuest 197
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .accept 208 >>Accept Big Game Hunter
    .target Hemet Nesingwary
    *Only if you have done Tiger Mastery (188, in the 31-35 guide)
    .isQuestTurnedIn 188
step
    .goto Stranglethorn Vale,45.06,34.07
    >>Kill |cRXP_ENEMY_Skullsplitter Mystic|r until you get |cRXP_LOOT_Torn Mystical Scroll|r, then use it to start the quest
    .mob Skullsplitter Mystic
    .collect 217161,1,95385
    .use 217161
    .accept 95385 >>Accept Torn Mystical Scroll
step
    .goto Stranglethorn Vale,38.21,35.58
    >>Kill |cRXP_ENEMY_King Bangalash|r (elite, bring help). Loot |cRXP_LOOT_Head of Bangalash|r (Big Game Hunter)
    .complete 208,1
    .mob King Bangalash
    .isOnQuest 208
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 208 >>Turn in Big Game Hunter
    .target Hemet Nesingwary
    .isOnQuest 208
step
    .goto Stranglethorn Vale,30.64,90.17
    >>Open |cRXP_PICK_Cortello's Riddle|r until you get |cRXP_LOOT_Cortello's Riddle|r, then use it to start the quest
    .collect 4056,1,624
    .use 4056
    .accept 624 >>Accept Cortello's Riddle
    *Cortello's Riddle: keep it, you turn it in when you go to A Soggy Scroll in Swamp of Sorrows
step
    .goto Stranglethorn Vale,28.23,82.40
    >>Kill |cRXP_ENEMY_Bloodsail Swashbuckler|r (The Bloodsail Buccaneers)
    >>Open |cRXP_PICK_Bloodsail Orders|r. Loot |cRXP_LOOT_Bloodsail Orders|r (The Bloodsail Buccaneers)
    >>Open |cRXP_PICK_Bloodsail Charts|r. Loot |cRXP_LOOT_Bloodsail Charts|r (The Bloodsail Buccaneers)
    .complete 604,1
    .complete 604,2
    .complete 604,3
    .mob Bloodsail Swashbuckler
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Talk to |cRXP_FRIENDLY_Fleet Master Seahorn|r
    .turnin 604 >>Turn in The Bloodsail Buccaneers
    .target Fleet Master Seahorn
step
    .goto Stranglethorn Vale,26.76,76.38
    >>Talk to |cRXP_FRIENDLY_Privateer Bloads|r
    .turnin 617 >>Turn in Akiris by the Bundle
    .target Privateer Bloads
step
    .goto Stranglethorn Vale,28.38,76.25
    >>Talk to |cRXP_FRIENDLY_Dudd Fizzlescroll|r
    .turnin 95385 >>Turn in Torn Mystical Scroll
    .target Dudd Fizzlescroll
]])

-- Source: guides/horde/zones/36_40_Swamp_of_Sorrows.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 36-40 Swamp of Sorrows (H)
#displayname 36-40 Swamp of Sorrows
#next 41-50 Swamp of Sorrows (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Swamp of Sorrows,44.70,57.21
    >>|cRXP_WARN_The quests in this guide are for level 36 and up. If you're lower, do another zone of your level first|r
    .xp 36
step
    .goto Swamp of Sorrows,44.70,57.21
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Cortello's Riddle: from Cortello's Riddle in Stranglethorn Vale
    +On my way
step
    .goto Swamp of Sorrows,44.70,57.21
    >>Talk to |cRXP_FRIENDLY_Dar|r
    .accept 698 >>Accept Lack of Surplus
    .target Dar
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r
    .accept 1424 >>Accept Pool of Tears (level 38)
    .target Fel'zerul
    *Pool of Tears: needed for quests in The Temple of Atal'Hakkar
step
    .goto Swamp of Sorrows,53.50,42.39
    >>Kill |cRXP_ENEMY_Sawtooth Crocolisk|r. Loot |cRXP_LOOT_Unprepared Sawtooth Flank|r (Lack of Surplus)
    .complete 698,1
    .mob Sawtooth Crocolisk
step
    .goto Swamp of Sorrows,54.90,34.10
    >>Kill |cRXP_ENEMY_Noboru the Cudgel|r until you get |cRXP_LOOT_Noboru's Cudgel|r, then use it to start the quest
    .mob Noboru the Cudgel
    .collect 6196,1,1392
    .use 6196
    .accept 1392 >>Accept Noboru the Cudgel
step
    .goto Swamp of Sorrows,68.04,52.84
    >>Open |cRXP_PICK_Atal'ai Artifact|r. Loot |cRXP_LOOT_Atal'ai Artifact|r (Pool of Tears)
    .complete 1424,1
step
    .goto Swamp of Sorrows,81.32,80.97
    >>Talk to |cRXP_FRIENDLY_Tok'Kar|r
    .turnin 698 >>Turn in Lack of Surplus
    .accept 699 >>Accept Lack of Surplus
    .target Tok'Kar
step
    .goto Swamp of Sorrows,78.03,19.92
    >>Kill |cRXP_ENEMY_Sawtooth Snapper|r. Loot |cRXP_LOOT_Sawtooth Snapper Claw|r (Lack of Surplus)
    .complete 699,1
    .mob Sawtooth Snapper
step
    .goto Swamp of Sorrows,81.32,80.97
    >>Talk to |cRXP_FRIENDLY_Tok'Kar|r
    .turnin 699 >>Turn in Lack of Surplus
    .target Tok'Kar
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r
    .turnin 1424 >>Turn in Pool of Tears
    .target Fel'zerul
step
    .goto Swamp of Sorrows,22.87,48.19
    >>Click |cRXP_PICK_A Soggy Scroll|r
    .turnin -624,1 >>Turn in Cortello's Riddle if you have it
    .isOnQuest 624
step
    .goto Swamp of Sorrows,22.87,48.19
    >>Click |cRXP_PICK_A Soggy Scroll|r
    .accept 625 >>Accept Cortello's Riddle
    *Cortello's Riddle: keep it, you turn it in when you go to Musty Scroll in Dustwallow Marsh
    *Only if you have done Cortello's Riddle (624, starts in Stranglethorn Vale)
    .isQuestTurnedIn 624
step
    .goto Swamp of Sorrows,25.98,31.40
    >>Talk to |cRXP_FRIENDLY_Magtoor|r
    .turnin -93678,1 >>Turn in Abridged Notes on Draenethyst if you have it
    .turnin 1392 >>Turn in Noboru the Cudgel
    .target Magtoor
]])

-- Source: guides/horde/zones/36_40_Tanaris.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 36-40 Tanaris (H)
#displayname 36-40 Tanaris
#next 41-45 Tanaris (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Tanaris,67.60,23.15
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Shipping and Handling: from Friz Frazzlespark in Riverglades
    *Safety First: from Razzeric in Thousand Needles
    +On my way
step
    .goto Tanaris,67.60,23.15
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Steamfizzle|r
    .turnin -95296,1 >>Turn in Shipping and Handling if you have it
    .target Wharfmaster Steamfizzle
    .isOnQuest 95296
step
    .goto Tanaris,67.60,23.15
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Steamfizzle|r
    .accept 95383 >>Accept Shipping and Handling
    .target Wharfmaster Steamfizzle
    *Only if you have done Shipping and Handling (95296, starts in Riverglades)
    .isQuestTurnedIn 95296
step
    .goto Tanaris,67.35,23.98
    >>Talk to |cRXP_FRIENDLY_Tazzik|r
    .turnin 95383 >>Turn in Shipping and Handling
    .target Tazzik
    .isOnQuest 95383
step
    .goto Tanaris,67.35,23.98
    >>Talk to |cRXP_FRIENDLY_Tazzik|r
    .accept 95312 >>Accept Coming to Collect
    .target Tazzik
    .isQuestTurnedIn 95383
step
    .goto Tanaris,52.51,27.91
    >>Talk to |cRXP_FRIENDLY_Innkeeper Fizzgrimble|r
    .accept 95144 >>Accept Overseas Delivery
    .target Innkeeper Fizzgrimble
    *Overseas Delivery: keep it, you turn it in when you go to Friz Frazzlespark in Riverglades
step
    .goto Tanaris,51.66,27.83
    >>Talk to |cRXP_FRIENDLY_Fizbuz Mithril|r
    .turnin 95312 >>Turn in Coming to Collect
    .target Fizbuz Mithril
    .isOnQuest 95312
step
    .goto Tanaris,51.66,27.83
    >>Talk to |cRXP_FRIENDLY_Fizbuz Mithril|r
    .accept 95321 >>Accept Tazzik's Dues
    .target Fizbuz Mithril
    .isQuestTurnedIn 95312
step
    .goto Tanaris,50.96,27.24
    >>Talk to |cRXP_FRIENDLY_Shreev|r
    .turnin -1188,1 >>Turn in Safety First if you have it
    .target Shreev
    .isOnQuest 1188
step
    .goto Tanaris,50.96,27.24
    >>Talk to |cRXP_FRIENDLY_Shreev|r
    .accept 1189 >>Accept Safety First
    .target Shreev
    *Safety First: keep it, you turn it in when you go to Razzeric in Thousand Needles
    *Only if you have done Safety First (1188, starts in Thousand Needles)
    .isQuestTurnedIn 1188
step
    .goto Tanaris,67.35,23.98
    >>Talk to |cRXP_FRIENDLY_Tazzik|r or do what the quest asks there (Tazzik's Dues)
    .complete 95321,1
    .target Tazzik
    .isOnQuest 95321
step
    .goto Tanaris,67.35,23.98
    >>Talk to |cRXP_FRIENDLY_Tazzik|r
    .turnin 95321 >>Turn in Tazzik's Dues
    .target Tazzik
    .isOnQuest 95321
step
    .goto Tanaris,67.35,23.98
    >>Talk to |cRXP_FRIENDLY_Tazzik|r
    .accept 95472 >>Accept Consolation Prize
    .target Tazzik
    *Consolation Prize: keep it, you turn it in when you go to Friz Frazzlespark in Riverglades
    .isQuestTurnedIn 95321
step
    .goto Tanaris,52.46,28.51
    >>|cRXP_WARN_The next quests are for level 40 and up. If you're lower, do another zone of your level first|r
    .xp 40
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .accept 1690 >>Accept Wastewander Justice
    .target Chief Engineer Bilgewhizzle
step
    .goto Tanaris,63.76,31.40
    >>Kill |cRXP_ENEMY_Wastewander Thief|r (Wastewander Justice)
    >>Kill |cRXP_ENEMY_Wastewander Bandit|r (Wastewander Justice)
    .complete 1690,2
    .complete 1690,1
    .mob Wastewander Thief
    .mob Wastewander Bandit
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .turnin 1690 >>Turn in Wastewander Justice
    .target Chief Engineer Bilgewhizzle
]])

-- Source: guides/horde/zones/36_45_Badlands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 36-45 Badlands (H)
#displayname 36-45 Badlands
#next 47-55 Badlands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Badlands,15.70,74.40
    >>|cRXP_WARN_The quests in this guide are for level 36 and up. If you're lower, do another zone of your level first|r
    .xp 36
step
    .goto Badlands,15.70,74.40
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Necklace Recovery: level 38, from Dran Droffers in Orgrimmar
    *Reclaimed Treasures: level 40, from Patrick Garrett in Undercity
    *Martek the Exiled: from Fizzle Brassbolts in Thousand Needles
    *Neeka Bloodscar: from Helgrum the Swift in Swamp of Sorrows
    *Theldurin the Lost: from Zaruk in Arathi Highlands
    +On my way
step
    .goto Badlands,15.70,74.40
    >>Kill |cRXP_ENEMY_Malevolent Mirage|r (elite, bring help) until you get |cRXP_LOOT_Mirage Mirror|r, then use it to start the quest
    .mob Malevolent Mirage
    .collect 278744,1,97821
    .use 278744
    .accept 97821 >>Accept Mirage Mirror (level 37)
step
    .goto Badlands,2.42,46.06
    >>You already carry |cRXP_LOOT_Mirage Mirror|r (Mirage Mirror)
    *The arrow points to your next stop
    .complete 97821,1
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r
    .turnin -2318,1 >>Turn in Translating the Journal if you have it
    .accept 2258 >>Accept Badlands Reagent Run
    .target Jarkal Mossmeld
    *Badlands Reagent Run: needed for quests in Uldaman
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r
    .accept 2338 >>Accept Translating the Journal (level 37)
    .target Jarkal Mossmeld
    *Translating the Journal: needed for quests in Uldaman
    *Only if you have done Translating the Journal (2318)
    .isQuestTurnedIn 2318
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r
    .turnin 2338 >>Turn in Translating the Journal
    .target Jarkal Mossmeld
    .isOnQuest 2338
step
    .goto Badlands,4.09,46.22
    >>Talk to |cRXP_FRIENDLY_Mus'hale|r
    .turnin 97821 >>Turn in Mirage Mirror
    .accept 97663 >>Accept Supplies and Studies
    .target Mus'hale
step
    .goto Badlands,6.49,47.20
    >>Talk to |cRXP_FRIENDLY_Neeka Bloodscar|r
    .turnin -1418,1 >>Turn in Neeka Bloodscar if you have it
    .accept 1419 >>Accept Coyote Thieves
    .accept 1420 >>Accept Report to Helgrum
    .target Neeka Bloodscar
    *Report to Helgrum: keep it, you turn it in when you go to Helgrum the Swift in Swamp of Sorrows
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .accept 711 >>Accept Study of the Elements: Rock
    .target Lotwil Veriatus
    *Only if you have done Study of the Elements: Rock (710, in the 32-35 guide)
    .isQuestTurnedIn 710
step
    .goto Badlands,42.22,52.69
    >>Talk to |cRXP_FRIENDLY_Martek the Exiled|r
    .turnin -1106,1 >>Turn in Martek the Exiled if you have it
    .target Martek the Exiled
    .isOnQuest 1106
step
    .goto Badlands,42.22,52.69
    >>Talk to |cRXP_FRIENDLY_Martek the Exiled|r
    .accept 1108 >>Accept Indurium
    .target Martek the Exiled
    *Only if you have done Martek the Exiled (1106, starts in Thousand Needles)
    .isQuestTurnedIn 1106
step
    .goto Badlands,42.39,52.93
    >>Talk to |cRXP_FRIENDLY_Rigglefuzz|r
    .accept 703 >>Accept Barbecued Buzzard Wings
    .target Rigglefuzz
step
    .goto Badlands,56.66,60.97
    >>Kill |cRXP_ENEMY_Feral Crag Coyote|r. Loot |cRXP_LOOT_Coyote Jawbone|r (Coyote Thieves)
    >>Kill |cRXP_ENEMY_Feral Crag Coyote|r. Loot |cRXP_LOOT_Crag Coyote Fang|r (Badlands Reagent Run)
    .complete 1419,1
    .complete 2258,2
    .mob Feral Crag Coyote
step
    .goto Badlands,51.22,76.78
    >>Talk to |cRXP_FRIENDLY_Theldurin the Lost|r
    .turnin -737,1 >>Turn in Forbidden Knowledge if you have it
    .turnin -687,1 >>Turn in Theldurin the Lost if you have it
    .accept 709 >>Accept Solution to Doom
    .target Theldurin the Lost
    *Solution to Doom: a quest of Uldaman, done there or close by
step
    .goto Badlands,51.22,76.78
    >>Talk to |cRXP_FRIENDLY_Theldurin the Lost|r
    .accept 692 >>Accept The Lost Fragments
    .target Theldurin the Lost
    *Only if you have done Theldurin the Lost (687, starts in Arathi Highlands)
    .isQuestTurnedIn 687
step
    .goto Badlands,53.87,83.91
    >>Kill |cRXP_ENEMY_Enraged Rock Elemental|r. Loot |cRXP_LOOT_Singed Scroll Fragment|r (The Lost Fragments)
    >>Kill |cRXP_ENEMY_Enraged Rock Elemental|r. Loot |cRXP_LOOT_Torn Scroll Fragment|r (The Lost Fragments)
    >>Kill |cRXP_ENEMY_Enraged Rock Elemental|r. Loot |cRXP_LOOT_Crumpled Scroll Fragment|r (The Lost Fragments)
    .complete 692,3
    .complete 692,1
    .complete 692,2
    .mob Enraged Rock Elemental
    .isOnQuest 692
step
    .goto Badlands,42.92,82.01
    >>Kill |cRXP_ENEMY_Rock Elemental|r. Loot |cRXP_LOOT_Large Stone Slab|r (Study of the Elements: Rock)
    .complete 711,1
    .mob Rock Elemental
    .isOnQuest 711
step
    .goto Badlands,31.72,60.99
    >>Go to |cRXP_PICK_Etched Stone|r and do what the quest asks (Supplies and Studies)
    *Supplies and Studies has more parts after this
    +Done here
step
    .goto Badlands,29.39,56.79
    >>Kill |cRXP_ENEMY_Dustbelcher Ogre|r or |cRXP_ENEMY_Dustbelcher Brute|r. Loot |cRXP_LOOT_Mus'hale's Stolen Supplies|r (Supplies and Studies)
    .complete 97663,1
    .complete 97663,2
    .complete 97663,3
    .mob Dustbelcher Ogre
    .mob Dustbelcher Brute
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 711 >>Turn in Study of the Elements: Rock
    .target Lotwil Veriatus
    .isOnQuest 711
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .accept 712 >>Accept Study of the Elements: Rock
    .target Lotwil Veriatus
    .isQuestTurnedIn 711
step
    .goto Badlands,15.04,61.82
    >>Kill |cRXP_ENEMY_Giant Buzzard|r. Loot |cRXP_LOOT_Buzzard Wing|r (Barbecued Buzzard Wings)
    >>Kill |cRXP_ENEMY_Giant Buzzard|r. Loot |cRXP_LOOT_Buzzard Gizzard|r (Badlands Reagent Run)
    .complete 703,1
    .complete 2258,1
    .mob Giant Buzzard
step
    .goto Badlands,10.74,75.86
    >>Kill |cRXP_ENEMY_Dustbelcher Mauler|r, |cRXP_ENEMY_Dustbelcher Wyrmhunter|r or |cRXP_ENEMY_Dustbelcher Shaman|r until you get |cRXP_LOOT_Primitive Drawing|r, then use it to start the quest
    .mob Dustbelcher Mauler
    .mob Dustbelcher Wyrmhunter
    .mob Dustbelcher Shaman
    .collect 211269,1,78823
    .use 211269
    .accept 78823 >>Accept Terror of the Desert Skies
step
    .goto Badlands,4.11,79.91
    >>You already carry |cRXP_LOOT_Primitive Drawing|r (Terror of the Desert Skies)
    *The arrow points to your next stop
    .complete 78823,1
step
    .goto Badlands,4.11,79.91
    >>Kill |cRXP_ENEMY_Greater Rock Elemental|r. Loot |cRXP_LOOT_Bracers of Rock Binding|r (Study of the Elements: Rock)
    .complete 712,1
    .mob Greater Rock Elemental
    .isOnQuest 712
step
    .goto Badlands,4.11,79.91
    >>Kill |cRXP_ENEMY_Greater Rock Elemental|r or |cRXP_ENEMY_Rumbler|r. Loot |cRXP_LOOT_Rock Elemental Shard|r (Badlands Reagent Run)
    .complete 2258,3
    .mob Greater Rock Elemental
    .mob Rumbler
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 78823 >>Turn in Terror of the Desert Skies
    .accept 78830 >>Accept Terror of the Desert Skies
    .target Hemet Nesingwary
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r
    .turnin 2258 >>Turn in Badlands Reagent Run
    .accept 2202 >>Accept Uldaman Reagent Run
    .target Jarkal Mossmeld
    *Uldaman Reagent Run: a quest of Uldaman, done there or close by
step
    .goto Badlands,4.09,46.22
    >>Talk to |cRXP_FRIENDLY_Mus'hale|r
    .turnin 97663 >>Turn in Supplies and Studies
    .target Mus'hale
step
    .goto Badlands,6.49,47.20
    >>Talk to |cRXP_FRIENDLY_Neeka Bloodscar|r
    .turnin 1419 >>Turn in Coyote Thieves
    .target Neeka Bloodscar
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 712 >>Turn in Study of the Elements: Rock
    .target Lotwil Veriatus
    .isOnQuest 712
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .accept 734 >>Accept This Is Going to Be Hard
    .target Lotwil Veriatus
    *Only if you have done Gyro... What? (714, in the 32-35 guide)
    .isQuestTurnedIn 714
step
    .goto Badlands,25.82,44.24
    >>Talk to |cRXP_FRIENDLY_Lucien Tosselwrench|r
    .turnin 734 >>Turn in This Is Going to Be Hard
    .target Lucien Tosselwrench
    .isOnQuest 734
step
    .goto Badlands,25.82,44.24
    >>Talk to |cRXP_FRIENDLY_Lucien Tosselwrench|r
    .accept 716 >>Accept Stone Is Better than Cloth
    .target Lucien Tosselwrench
    .isQuestTurnedIn 712
step
    .goto Badlands,25.82,44.24
    >>Bring |cRXP_LOOT_Patterned Bronze Bracers|r: from the auction house, a vendor or a profession (Stone Is Better than Cloth)
    *The arrow points to your next stop
    .complete 716,1
    .isOnQuest 716
step
    .goto Badlands,25.82,44.24
    >>Talk to |cRXP_FRIENDLY_Lucien Tosselwrench|r
    .turnin 716 >>Turn in Stone Is Better than Cloth
    .target Lucien Tosselwrench
    .isOnQuest 716
step
    .goto Badlands,25.82,44.24
    >>Talk to |cRXP_FRIENDLY_Lucien Tosselwrench|r
    .accept 777 >>Accept This Is Going to Be Hard
    .target Lucien Tosselwrench
    .isQuestTurnedIn 734
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 777 >>Turn in This Is Going to Be Hard
    .target Lotwil Veriatus
    .isOnQuest 777
step
    .goto Badlands,39.34,18.82
    >>Open |cRXP_PICK_Ancient Chest|r. Loot |cRXP_LOOT_Tablet of Ryun'eh|r (Solution to Doom)
    >>Open |cRXP_PICK_Magenta Cap Clusters|r. Loot |cRXP_LOOT_Magenta Fungus Cap|r (Uldaman Reagent Run)
    .complete 709,1
    .complete 2202,1
step
    .goto Badlands,47.40,10.80
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r (elite, bring help). Loot |cRXP_LOOT_Shattered Necklace|r (Necklace Recovery)
    *Necklace Recovery: keep it, you turn it in when you go to Dran Droffers in Orgrimmar
    .complete 2283,1
    .mob Shadowforge Digger
    .mob Shadowforge Surveyor
    .mob Shadowforge Ruffian
    .isOnQuest 2283
step
    .goto Badlands,49.89,68.38
    >>Kill |cRXP_ENEMY_Stonevault Bonesnapper|r or |cRXP_ENEMY_Stonevault Shaman|r. Loot |cRXP_LOOT_Indurium Flake|r (Indurium)
    .complete 1108,1
    .mob Stonevault Bonesnapper
    .mob Stonevault Shaman
    .isOnQuest 1108
step
    .goto Badlands,51.22,76.78
    >>Talk to |cRXP_FRIENDLY_Theldurin the Lost|r
    .turnin 692 >>Turn in The Lost Fragments
    .target Theldurin the Lost
    .isOnQuest 692
step
    .goto Badlands,51.22,76.78
    >>Talk to |cRXP_FRIENDLY_Theldurin the Lost|r
    .turnin 709 >>Turn in Solution to Doom
    .accept 728 >>Accept To the Undercity for Yagyin's Digest
    .target Theldurin the Lost
    *To the Undercity for Yagyin's Digest: keep it, you turn it in when you go to Keeper Bel'dugur in Undercity
step
    .goto Badlands,42.39,52.93
    >>Talk to |cRXP_FRIENDLY_Rigglefuzz|r
    .turnin 703 >>Turn in Barbecued Buzzard Wings
    .target Rigglefuzz
step
    .goto Badlands,42.22,52.69
    >>Talk to |cRXP_FRIENDLY_Martek the Exiled|r
    .turnin 1108 >>Turn in Indurium
    .target Martek the Exiled
    .isOnQuest 1108
step
    .goto Badlands,42.22,52.69
    >>Talk to |cRXP_FRIENDLY_Martek the Exiled|r
    .accept 1137 >>Accept News for Fizzle
    .target Martek the Exiled
    *News for Fizzle: keep it, you turn it in when you go to Fizzle Brassbolts in Thousand Needles
    .isQuestTurnedIn 1108
step
    .goto Badlands,21.74,68.17
    >>Kill |cRXP_ENEMY_Gharrik|r. Loot |cRXP_LOOT_Crimson Trophy Quill|r (Terror of the Desert Skies)
    *Terror of the Desert Skies: keep it, you turn it in when you go to Hemet Nesingwary in Stranglethorn Vale
    .complete 78830,1
    .mob Gharrik
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r
    .turnin 2202 >>Turn in Uldaman Reagent Run
    .target Jarkal Mossmeld
step
    .goto Badlands,2.42,46.06
    >>|cRXP_WARN_The next quests are for level 40 and up. If you're lower, do another zone of your level first|r
    .xp 40
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r
    .turnin -2341,1 >>Turn in Necklace Recovery, Take 3 if you have it
    .target Jarkal Mossmeld
    .isOnQuest 2341
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r
    .accept 2339 >>Accept Find the Gems and Power Source
    .target Jarkal Mossmeld
    *Find the Gems and Power Source: done inside Uldaman. Pick it up now, finish it with a group
    .isQuestTurnedIn 2338
step
    .goto Badlands,2.42,46.06
    >>Talk to |cRXP_FRIENDLY_Jarkal Mossmeld|r
    .accept 2340 >>Accept Deliver the Gems
    .target Jarkal Mossmeld
    *Deliver the Gems: keep it, you turn it in when you go to Dran Droffers in Orgrimmar
    *Deliver the Gems: needed for quests in Uldaman
    .isQuestTurnedIn 2339
step
    .goto Badlands,2.91,45.60
    >>Talk to |cRXP_FRIENDLY_Gorn|r
    .accept 782 >>Accept Broken Alliances
    .target Gorn
step
    .goto Badlands,12.62,75.49
    >>Kill |cRXP_ENEMY_Boss Tho'grun|r. Loot |cRXP_LOOT_Sign of the Earth|r (Broken Alliances)
    .complete 782,1
    .mob Boss Tho'grun
step
    .goto Badlands,2.91,45.60
    >>Talk to |cRXP_FRIENDLY_Gorn|r
    .turnin 782 >>Turn in Broken Alliances
    .target Gorn
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .accept 778 >>Accept This Is Going to Be Hard
    .target Lotwil Veriatus
    .isQuestTurnedIn 777
step
    .goto Badlands,26.01,45.78
    >>Kill |cRXP_ENEMY_Fam'retor Guardian|r. Loot |cRXP_LOOT_Lotwil's Shackles of Elemental Binding|r (This Is Going to Be Hard)
    .complete 778,1
    .mob Fam'retor Guardian
    .isOnQuest 778
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 778 >>Turn in This Is Going to Be Hard
    .target Lotwil Veriatus
    .isOnQuest 778
step
    .goto Badlands,34.19,18.63
    >>Open |cRXP_PICK_Garrett Family Chest|r. Loot |cRXP_LOOT_Garrett Family Treasure|r (Reclaimed Treasures)
    *Reclaimed Treasures: keep it, you turn it in when you go to Patrick Garrett in Undercity
    .complete 2342,1
    .isOnQuest 2342
]])

-- Source: guides/horde/zones/36_45_Thousand_Needles.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 36-45 Thousand Needles (H)
#displayname 36-45 Thousand Needles
#next 47-50 Un'Goro Crater (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Thousand Needles,77.79,77.27
    >>|cRXP_WARN_The quests in this guide are for level 36 and up. If you're lower, do another zone of your level first|r
    .xp 36
step
    .goto Thousand Needles,77.79,77.27
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Rumors for Kravel: from Krazek in Stranglethorn Vale
    *News for Fizzle: from Martek the Exiled in Badlands
    *Zanzil's Mixture and a Fool's Stout: from Crank Fizzlebub in Stranglethorn Vale
    +On my way
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .turnin -1117,1 >>Turn in Rumors for Kravel if you have it
    .target Kravel Koalbeard
    .isOnQuest 1117
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .accept 1118 >>Accept Back to Booty Bay
    .target Kravel Koalbeard
    *Back to Booty Bay: keep it, you turn it in when you go to Crank Fizzlebub in Stranglethorn Vale
    *Only if you have done Rumors for Kravel (1117, starts in Stranglethorn Vale)
    .isQuestTurnedIn 1117
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .turnin -1119,1 >>Turn in Zanzil's Mixture and a Fool's Stout if you have it
    .target Kravel Koalbeard
    .isOnQuest 1119
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .accept 1120 >>Accept Get the Gnomes Drunk
    .target Kravel Koalbeard
    *Only if you have done Zanzil's Mixture and a Fool's Stout (1119, starts in Stranglethorn Vale)
    .isQuestTurnedIn 1119
step
    .goto Thousand Needles,78.06,77.13
    >>Talk to |cRXP_FRIENDLY_Fizzle Brassbolts|r
    .turnin -1137,1 >>Turn in News for Fizzle if you have it
    .target Fizzle Brassbolts
    .isOnQuest 1137
step
    .goto Thousand Needles,79.90,76.74
    >>Talk to |cRXP_FRIENDLY_Goblin Pit Boss|r
    .turnin -1121,1 >>Turn in Get the Goblins Drunk if you have it
    .target Goblin Pit Boss
    .isOnQuest 1121
step
    .goto Thousand Needles,80.33,76.09
    >>Talk to |cRXP_FRIENDLY_Razzeric|r
    .accept 1187 >>Accept Razzeric's Tweaking
    .target Razzeric
    *Only if you have done The Eighteenth Pilot (1186, in the 32-35 guide)
    .isQuestTurnedIn 1186
step
    .goto Thousand Needles,80.33,76.09
    >>Talk to |cRXP_FRIENDLY_Razzeric|r
    .turnin -1189,1 >>Turn in Safety First if you have it
    .target Razzeric
    .isOnQuest 1189
step
    .goto Thousand Needles,80.18,75.88
    >>Talk to |cRXP_FRIENDLY_Pozzik|r
    .accept 1190 >>Accept Keeping Pace
    .target Pozzik
    *Only if you have done News for Fizzle (1137, starts in Badlands)
    .isQuestTurnedIn 1137
step
    .goto Thousand Needles,77.56,76.94
    >>Talk to |cRXP_FRIENDLY_Gnome Pit Boss|r
    .turnin 1120 >>Turn in Get the Gnomes Drunk
    .target Gnome Pit Boss
    .isOnQuest 1120
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .accept 1122 >>Accept Report Back to Fizzlebub
    .target Kravel Koalbeard
    *Report Back to Fizzlebub: keep it, you turn it in when you go to Crank Fizzlebub in Stranglethorn Vale
    .isQuestTurnedIn 1120
step
    .goto Thousand Needles,77.21,77.39
    >>Click |cRXP_PICK_Rizzle's Unguarded Plans|r
    .turnin 1190 >>Turn in Keeping Pace
    .isOnQuest 1190
step
    .goto Thousand Needles,77.21,77.39
    >>Click |cRXP_PICK_Rizzle's Unguarded Plans|r
    .accept 1194 >>Accept Rizzle's Schematics
    .isQuestTurnedIn 1190
step
    .goto Thousand Needles,45.34,49.18
    >>Click |cRXP_PICK_Lost Shipping Crate|r
    .accept 94930 >>Accept Lost Shipping Crate
    *Lost Shipping Crate: keep it, you turn it in when you go to Friz Frazzlespark in Riverglades
step
    .goto Dustwallow Marsh,54.07,56.49
    >>Open |cRXP_PICK_Gizmorium Shipping Crate|r. Loot |cRXP_LOOT_Seaforium Booster|r (Razzeric's Tweaking)
    .complete 1187,1
    .isOnQuest 1187
step
    .goto Thousand Needles,80.18,75.88
    >>Talk to |cRXP_FRIENDLY_Pozzik|r
    .turnin 1194 >>Turn in Rizzle's Schematics
    .target Pozzik
    .isOnQuest 1194
step
    .goto Thousand Needles,80.33,76.09
    >>Talk to |cRXP_FRIENDLY_Razzeric|r
    .turnin 1187 >>Turn in Razzeric's Tweaking
    .target Razzeric
    .isOnQuest 1187
step
    .goto Thousand Needles,80.33,76.09
    >>Talk to |cRXP_FRIENDLY_Razzeric|r
    .accept 1188 >>Accept Safety First
    .target Razzeric
    *Safety First: keep it, you turn it in when you go to Shreev in Tanaris
    .isQuestTurnedIn 1187
]])

-- Source: guides/horde/zones/36_45_Undercity.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 36-45 Undercity (H)
#displayname 36-45 Undercity
#next 47-50 Undercity (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,50.14,67.97
    >>|cRXP_WARN_The quests in this guide are for level 36 and up. If you're lower, do another zone of your level first|r
    .xp 36
step
    .goto Undercity,50.14,67.97
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Rin'ji's Secret: from Rin'ji's Secret in The Hinterlands
    +On my way
step
    .goto Undercity,50.14,67.97
    >>Talk to |cRXP_FRIENDLY_Apothecary Zinge|r
    .accept 232 >>Accept Errand for Apothecary Zinge (level 38)
    .target Apothecary Zinge
step
    .goto Undercity,53.74,54.46
    >>Talk to |cRXP_FRIENDLY_Keeper Bel'dugur|r
    .turnin -728,1 >>Turn in To the Undercity for Yagyin's Digest if you have it
    .turnin -736,1 >>Turn in The Star, the Hand and the Heart if you have it
    .target Keeper Bel'dugur
    .isOnQuest 728,736
step
    .goto Undercity,53.74,54.46
    >>Talk to |cRXP_FRIENDLY_Keeper Bel'dugur|r
    .accept 737 >>Accept Forbidden Knowledge
    .target Keeper Bel'dugur
    *Forbidden Knowledge: keep it, you turn it in when you go to Theldurin the Lost in Badlands
    *Only if you have done The Star, the Hand and the Heart (736, done in Alterac Mountains)
    .isQuestTurnedIn 736
step
    .goto Undercity,58.61,54.68
    >>Talk to |cRXP_FRIENDLY_Alessandro Luca|r
    .turnin 232 >>Turn in Errand for Apothecary Zinge
    .accept 238 >>Accept Errand for Apothecary Zinge (level 38)
    .target Alessandro Luca
step
    .goto Undercity,50.14,67.97
    >>Talk to |cRXP_FRIENDLY_Apothecary Zinge|r
    .turnin 238 >>Turn in Errand for Apothecary Zinge
    .target Apothecary Zinge
step
    .goto Undercity,56.25,92.20
    >>Talk to |cRXP_FRIENDLY_Varimathras|r
    .turnin -550,1 >>Turn in Battle of Hillsbrad if you have it
    .turnin -6522,1 >>Turn in An Unholy Alliance if you have it
    .accept 1048 >>Accept Into The Scarlet Monastery
    .target Varimathras
    *Into The Scarlet Monastery: done inside Scarlet Monastery. Pick it up now, finish it with a group
step
    .goto Undercity,57.63,93.80
    >>Talk to |cRXP_FRIENDLY_Sharlindra|r
    .turnin -521,1 >>Turn in The Crown of Will if you have it
    .accept 495 >>Accept The Crown of Will
    .target Sharlindra
    *The Crown of Will: keep it, you turn it in when you go to Melisara in Hillsbrad Foothills
step
    .goto Undercity,74.05,33.31
    >>Talk to |cRXP_FRIENDLY_Andrew Brownell|r
    .accept 3341 >>Accept Bring the End (level 37)
    .target Andrew Brownell
    *Bring the End: done inside Razorfen Downs. Pick it up now, finish it with a group
step
    .goto Undercity,73.06,32.85
    >>Talk to |cRXP_FRIENDLY_Oran Snakewrithe|r
    .turnin -95204,1 >>Turn in Crest of Lordaeron if you have it
    .target Oran Snakewrithe
    .isOnQuest 95204
step
    .goto Undercity,73.06,32.85
    >>|cRXP_WARN_The next quests are for level 43 and up. If you're lower, do another zone of your level first|r
    .xp 43
step
    .goto Undercity,73.06,32.85
    >>Talk to |cRXP_FRIENDLY_Oran Snakewrithe|r
    .turnin -2782,1 >>Turn in Rin'ji's Secret if you have it
    .target Oran Snakewrithe
    .isOnQuest 2782
step
    .goto Undercity,73.06,32.85
    >>Talk to |cRXP_FRIENDLY_Oran Snakewrithe|r
    .accept 8273 >>Accept Oran's Gratitude
    .target Oran Snakewrithe
    *Only if you have done Rin'ji's Secret (2782, starts in The Hinterlands)
    .isQuestTurnedIn 2782
step
    .goto Undercity,73.06,32.85
    >>Talk to |cRXP_FRIENDLY_Oran Snakewrithe|r
    .turnin 8273 >>Turn in Oran's Gratitude
    .target Oran Snakewrithe
    .isOnQuest 8273
step
    .goto Undercity,85.14,10.03
    >>Talk to |cRXP_FRIENDLY_Anastasia Hartwell|r
    .accept 2861 >>Accept Tabetha's Task
    .target Anastasia Hartwell
    *Tabetha's Task: keep it, you turn it in when you go to Tabetha in Dustwallow Marsh
    *Tabetha's Task: a quest of Zul'Farrak, done there or close by
step
    .goto Undercity,50.14,67.97
    >>Talk to |cRXP_FRIENDLY_Apothecary Zinge|r
    .turnin -864,1 >>Turn in Return to Apothecary Zinge if you have it
    .accept 243 >>Accept Into the Field
    .target Apothecary Zinge
    *Into the Field: keep it, you turn it in when you go to Chief Engineer Bilgewhizzle in Tanaris
]])

-- Source: guides/horde/zones/37_40_Dustwallow_Marsh.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 37-40 Dustwallow Marsh (H)
#displayname 37-40 Dustwallow Marsh
#next 41-45 Dustwallow Marsh (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Dustwallow Marsh,36.29,31.41
    >>|cRXP_WARN_The quests in this guide are for level 37 and up. If you're lower, do another zone of your level first|r
    .xp 37
step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .turnin -1240,1 >>Turn in The Troll Witchdoctor if you have it
    .target Kin'weelay
    .isOnQuest 1240
step
    .goto Stranglethorn Vale,32.22,27.60
    >>Click |cRXP_PICK_Bubbling Cauldron|r
    .accept 1261 >>Accept Marg Speaks
    *Only if you have done The Troll Witchdoctor (1240, in the 32-35 guide)
    .isQuestTurnedIn 1240
step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Dustwallow Marsh,36.29,31.41
    >>Talk to |cRXP_FRIENDLY_Overlord Mok'Morokk|r
    .accept 1166 >>Accept Overlord Mok'Morokk's Concern (level 38)
    .target Overlord Mok'Morokk
step
    .goto Dustwallow Marsh,36.40,30.85
    >>Talk to |cRXP_FRIENDLY_Krak|r
    .accept 98192 >>Accept Skin Careful, Skin Sharp (level 38)
    .target Krak
step
    .goto Dustwallow Marsh,37.37,31.39
    >>Talk to |cRXP_FRIENDLY_Tharg|r
    .accept 1168 >>Accept Army of the Black Dragon (level 38)
    .target Tharg
step
    .goto Dustwallow Marsh,37.15,33.09
    >>Talk to |cRXP_FRIENDLY_Draz'Zilb|r
    .accept 1169 >>Accept Identifying the Brood (level 38)
    .target Draz'Zilb
step
    .goto Dustwallow Marsh,34.16,69.01
    >>Kill |cRXP_ENEMY_Bloodfen Razormaw|r or |cRXP_ENEMY_Bloodfen Lashtail|r. Loot |cRXP_LOOT_Intact Raptor Hide|r (Skin Careful, Skin Sharp)
    .complete 98192,1
    .mob Bloodfen Razormaw
    .mob Bloodfen Lashtail
step
    .goto Dustwallow Marsh,36.64,69.57
    >>Open |cRXP_PICK_Mok'Morokk's Strongbox|r. Loot |cRXP_LOOT_Mok'Morokk's Strongbox|r (Overlord Mok'Morokk's Concern)
    >>Kill |cRXP_ENEMY_Firemane Scalebane|r (Army of the Black Dragon)
    .complete 1166,3
    .complete 1168,3
    .mob Firemane Scalebane
step
    .goto Dustwallow Marsh,38.66,65.57
    >>Open |cRXP_PICK_Mok'Morokk's Grog|r. Loot |cRXP_LOOT_Mok'Morokk's Grog|r (Overlord Mok'Morokk's Concern)
    .complete 1166,2
step
    .goto Dustwallow Marsh,40.60,66.00
    >>Kill |cRXP_ENEMY_Firemane Scout|r (Army of the Black Dragon)
    .complete 1168,1
    .mob Firemane Scout
step
    .goto Dustwallow Marsh,43.80,66.20
    >>Kill |cRXP_ENEMY_Firemane Ash Tail|r (Army of the Black Dragon)
    >>Open |cRXP_PICK_Mok'Morokk's Snuff|r. Loot |cRXP_LOOT_Mok'Morokk's Snuff|r (Overlord Mok'Morokk's Concern)
    .complete 1168,2
    .complete 1166,1
    .mob Firemane Ash Tail
step
    .goto Dustwallow Marsh,44.40,78.40
    >>Kill |cRXP_ENEMY_Searing Hatchling|r or |cRXP_ENEMY_Searing Whelp|r. Loot |cRXP_LOOT_Searing Heart|r (Identifying the Brood)
    >>Kill |cRXP_ENEMY_Searing Hatchling|r or |cRXP_ENEMY_Searing Whelp|r. Loot |cRXP_LOOT_Searing Tongue|r (Identifying the Brood)
    .complete 1169,2
    .complete 1169,1
    .mob Searing Hatchling
    .mob Searing Whelp
step
    .goto Dustwallow Marsh,56.60,62.60
    >>Kill |cRXP_ENEMY_Muckshell Razorclaw|r, |cRXP_ENEMY_Muckshell Scrabbler|r or |cRXP_ENEMY_Muckshell Pincer|r. Loot |cRXP_LOOT_Jeweled Pendant|r (Marg Speaks)
    .complete 1261,1
    .mob Muckshell Razorclaw
    .mob Muckshell Scrabbler
    .mob Muckshell Pincer
    .isOnQuest 1261
step
    .goto Dustwallow Marsh,37.15,33.09
    >>Talk to |cRXP_FRIENDLY_Draz'Zilb|r
    .turnin 1169 >>Turn in Identifying the Brood
    .accept 1170 >>Accept The Brood of Onyxia (level 38)
    .target Draz'Zilb
step
    .goto Dustwallow Marsh,37.37,31.39
    >>Talk to |cRXP_FRIENDLY_Tharg|r
    .turnin 1168 >>Turn in Army of the Black Dragon
    .target Tharg
step
    .goto Dustwallow Marsh,36.40,30.85
    >>Talk to |cRXP_FRIENDLY_Krak|r
    .turnin 98192 >>Turn in Skin Careful, Skin Sharp
    .target Krak
step
    .goto Dustwallow Marsh,35.21,30.66
    >>Talk to |cRXP_FRIENDLY_Nazeer Bloodpike|r
    .turnin 1261 >>Turn in Marg Speaks
    .target Nazeer Bloodpike
    .isOnQuest 1261
step
    .goto Dustwallow Marsh,35.21,30.66
    >>Talk to |cRXP_FRIENDLY_Nazeer Bloodpike|r
    .accept 1262 >>Accept Report to Zor
    .target Nazeer Bloodpike
    *Report to Zor: keep it, you turn it in when you go to Zor Lonetree in Orgrimmar
    .isQuestTurnedIn 1261
step
    .goto Dustwallow Marsh,36.29,31.41
    >>Talk to |cRXP_FRIENDLY_Overlord Mok'Morokk|r
    .turnin 1166 >>Turn in Overlord Mok'Morokk's Concern
    .turnin 1170 >>Turn in The Brood of Onyxia
    .accept 1171 >>Accept The Brood of Onyxia (level 38)
    .target Overlord Mok'Morokk
step
    .goto Dustwallow Marsh,37.15,33.09
    >>Talk to |cRXP_FRIENDLY_Draz'Zilb|r
    .turnin 1171 >>Turn in The Brood of Onyxia
    .target Draz'Zilb
]])

-- Source: guides/horde/zones/37_45_Orgrimmar.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 37-45 Orgrimmar (H)
#displayname 37-45 Orgrimmar
#next 47-55 Orgrimmar (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Orgrimmar,59.49,36.57
    >>|cRXP_WARN_The quests in this guide are for level 37 and up. If you're lower, do another zone of your level first|r
    .xp 37
step
    .goto Orgrimmar,59.49,36.57
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Report to Zor: from Nazeer Bloodpike in Dustwallow Marsh
    *A Strange Request: from Witch Doctor Uzer'i in Feralas
    +On my way
step
    .goto Orgrimmar,59.49,36.57
    >>Talk to |cRXP_FRIENDLY_Dran Droffers|r
    .accept 2284 >>Accept Necklace Recovery, Take 2
    .target Dran Droffers
    *Necklace Recovery, Take 2: keep it, you turn it in when you go to Remains of a Paladin in Uldaman
    *Necklace Recovery, Take 2: done inside Uldaman. Pick it up now, finish it with a group
    *Only if you have done Necklace Recovery (2283, done in Uldaman)
    .isQuestTurnedIn 2283
step
    .goto Orgrimmar,38.93,38.40
    >>Talk to |cRXP_FRIENDLY_Zor Lonetree|r
    .turnin -1262,1 >>Turn in Report to Zor if you have it
    .target Zor Lonetree
    .isOnQuest 1262
step
    .goto Orgrimmar,38.93,38.40
    >>Talk to |cRXP_FRIENDLY_Zor Lonetree|r
    .accept 7541 >>Accept Service to the Horde
    .target Zor Lonetree
    *Only if you have done Report to Zor (1262, starts in Dustwallow Marsh)
    .isQuestTurnedIn 1262
step
    .goto Orgrimmar,38.93,38.40
    >>Talk to |cRXP_FRIENDLY_Zor Lonetree|r
    .turnin 7541 >>Turn in Service to the Horde
    .target Zor Lonetree
    .isOnQuest 7541
step
    .goto Orgrimmar,49.47,50.59
    >>|cRXP_WARN_The next quests are for level 40 and up. If you're lower, do another zone of your level first|r
    .xp 40
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r
    .turnin -3121,1 >>Turn in A Strange Request if you have it
    .target Neeru Fireblade
    .isOnQuest 3121
step
    .goto Orgrimmar,49.47,50.59
    >>Talk to |cRXP_FRIENDLY_Neeru Fireblade|r
    .accept 3122 >>Accept Return to Witch Doctor Uzer'i
    .target Neeru Fireblade
    *Return to Witch Doctor Uzer'i: keep it, you turn it in when you go to Witch Doctor Uzer'i in Feralas
    *Only if you have done A Strange Request (3121, starts in Feralas)
    .isQuestTurnedIn 3121
step
    .goto Orgrimmar,59.49,36.57
    >>Talk to |cRXP_FRIENDLY_Dran Droffers|r
    .turnin -81,1 >>Turn in Ripple Delivery if you have it
    .turnin -2340,1 >>Turn in Deliver the Gems if you have it
    .accept 649 >>Accept Ripple Recovery (level 42)
    .target Dran Droffers
step
    .goto Orgrimmar,59.49,36.57
    >>Talk to |cRXP_FRIENDLY_Dran Droffers|r
    .accept 2341 >>Accept Necklace Recovery, Take 3
    .target Dran Droffers
    *Necklace Recovery, Take 3: keep it, you turn it in when you go to Jarkal Mossmeld in Badlands
    *Necklace Recovery, Take 3: a quest of Uldaman, done there or close by
    *Only if you have done Deliver the Gems (2340, starts in Badlands)
    .isQuestTurnedIn 2340
step
    .goto Orgrimmar,59.65,36.94
    >>Talk to |cRXP_FRIENDLY_Malton Droffers|r
    .turnin 649 >>Turn in Ripple Recovery
    .accept 650 >>Accept Ripple Recovery (level 42)
    .target Malton Droffers
    *Ripple Recovery: keep it, you turn it in when you go to Gilveradin Sunchaser in The Hinterlands
step
    .goto Orgrimmar,75.23,34.24
    >>Talk to |cRXP_FRIENDLY_Belgrom Rockmaul|r
    .turnin -2976,1 >>Turn in A Grim Discovery if you have it
    .accept 2981 >>Accept A Threat in Feralas
    .target Belgrom Rockmaul
    *A Threat in Feralas: keep it, you turn it in when you go to Rok Orhan in Feralas
step << Orc
    .goto Orgrimmar,69.41,13.10
    >>Talk to |cRXP_FRIENDLY_Kildar|r
    .accept 97194 >>Accept Learning to Ride << Orc
    .target Kildar
step << Orc
    .goto Orgrimmar,69.41,13.10
    >>Talk to |cRXP_FRIENDLY_Kildar|r again (Learning to Ride)
    .complete 97194,1
    .target Kildar
step << Orc
    .goto Orgrimmar,69.38,12.24
    >>Talk to |cRXP_FRIENDLY_Ogunaro Wolfrunner|r
    .turnin 97194 >>Turn in Learning to Ride << Orc
    .target Ogunaro Wolfrunner
]])

-- Source: guides/horde/zones/39_40_Duskwood.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 39-40 Duskwood (H)
#displayname 39-40 Duskwood
#next 41-45 Stranglethorn Vale (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Duskwood,16.70,28.40
    >>Click |cRXP_PICK_Spellbook|r
    .accept 78147 >>Accept Crimes Against Anatomy
step
    .goto Duskwood,16.70,28.40
    >>Open |cRXP_PICK_Spellbook|r. Loot |cRXP_LOOT_Crimes Against Anatomy|r (Crimes Against Anatomy)
    *Crimes Against Anatomy: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 78147,1
step
    .goto Duskwood,87.81,35.63
    >>|cRXP_WARN_The next quests are for level 39 and up. If you're lower, do another zone of your level first|r
    .xp 39
step
    .goto Duskwood,87.81,35.63
    >>Talk to |cRXP_FRIENDLY_Deathstalker Zraedus|r
    .accept 1372 >>Accept Nothing But The Truth
    .target Deathstalker Zraedus
step
    .goto Duskwood,87.45,35.25
    >>Talk to |cRXP_FRIENDLY_Apothecary Faustin|r
    .turnin 1372 >>Turn in Nothing But The Truth
    .accept 1383 >>Accept Nothing But The Truth
    .target Apothecary Faustin
step
    .goto Swamp of Sorrows,5.50,31.38
    >>Kill |cRXP_ENEMY_Mire Lord|r. Loot |cRXP_LOOT_Mire Lord Fungus|r (Nothing But The Truth)
    .complete 1383,2
    .mob Mire Lord
step
    .goto Swamp of Sorrows,71.20,12.00
    >>Kill |cRXP_ENEMY_Shadow Panther|r. Loot |cRXP_LOOT_Shadow Panther Heart|r (Nothing But The Truth)
    .complete 1383,1
    .mob Shadow Panther
step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Desolace,32.07,24.66
    >>Kill |cRXP_ENEMY_Deepstrider Searcher|r (elite, bring help). Loot |cRXP_LOOT_Deepstrider Tumor|r (Nothing But The Truth)
    .complete 1383,3
    .mob Deepstrider Searcher
step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Duskwood,87.45,35.25
    >>Talk to |cRXP_FRIENDLY_Apothecary Faustin|r
    .turnin 1383 >>Turn in Nothing But The Truth
    .accept 1388 >>Accept Nothing But The Truth
    .target Apothecary Faustin
step
    .goto Duskwood,87.81,35.63
    >>Talk to |cRXP_FRIENDLY_Deathstalker Zraedus|r
    .turnin 1388 >>Turn in Nothing But The Truth
    .accept 1391 >>Accept Nothing But The Truth
    .target Deathstalker Zraedus
    *Nothing But The Truth: keep it, you turn it in when you go to Infiltrator Marksen in Swamp of Sorrows
]])

-- Source: guides/horde/zones/39_40_Feralas.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 39-40 Feralas (H)
#displayname 39-40 Feralas
#next 41-45 Feralas (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Feralas,74.91,42.46
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *A Threat in Feralas: from Belgrom Rockmaul in Orgrimmar
    +On my way
step
    .goto Feralas,74.91,42.46
    >>Talk to |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .accept 2862 >>Accept War on the Woodpaw
    .target Hadoken Swiftstrider
step
    .goto Feralas,72.48,37.77
    >>Kill |cRXP_ENEMY_Woodpaw Trapper|r, |cRXP_ENEMY_Woodpaw Mongrel|r or |cRXP_ENEMY_Woodpaw Brute|r. Loot |cRXP_LOOT_Woodpaw Gnoll Mane|r (War on the Woodpaw)
    .complete 2862,1
    .mob Woodpaw Trapper
    .mob Woodpaw Mongrel
    .mob Woodpaw Brute
step
    .goto Feralas,74.91,42.46
    >>Talk to |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .turnin 2862 >>Turn in War on the Woodpaw
    .accept 2863 >>Accept Alpha Strike
    .target Hadoken Swiftstrider
step
    .goto Feralas,75.80,43.58
    >>Talk to |cRXP_FRIENDLY_Rok Orhan|r
    .turnin -2981,1 >>Turn in A Threat in Feralas if you have it
    .accept 2975 >>Accept The Ogres of Feralas
    .target Rok Orhan
step
    .goto Feralas,75.70,44.31
    >>Talk to |cRXP_FRIENDLY_Orwin Gizzmick|r
    .accept 2987 >>Accept Gordunni Cobalt
    .target Orwin Gizzmick
step
    .goto Feralas,74.91,44.02
    >>Talk to |cRXP_FRIENDLY_Blaise Montgomery|r
    .accept 92878 >>Accept Lost for Words
    .target Blaise Montgomery
step
    .goto Feralas,65.74,52.63
    >>Kill |cRXP_ENEMY_Woodpaw Alpha|r (Alpha Strike)
    .complete 2863,1
    .mob Woodpaw Alpha
step
    .goto Feralas,60.38,57.09
    >>Kill |cRXP_ENEMY_Gordunni Brute|r (The Ogres of Feralas)
    .complete 2975,3
    .mob Gordunni Brute
step
    .goto Feralas,66.59,38.23
    >>Kill |cRXP_ENEMY_Namida Grimtotem|r (elite, bring help). Loot |cRXP_LOOT_Namida's Hoof|r (Lost for Words)
    .complete 92878,1
    .mob Namida Grimtotem
step
    .goto Feralas,75.13,29.73
    >>Open |cRXP_PICK_Gordunni Scroll|r until you get |cRXP_LOOT_Gordunni Scroll|r, then use it to start the quest
    .collect 9370,1,2978
    .use 9370
    .accept 2978 >>Accept The Gordunni Scroll
step
    .goto Feralas,76.22,29.81
    >>Kill |cRXP_ENEMY_Gordunni Ogre Mage|r (The Ogres of Feralas)
    .complete 2975,2
    .mob Gordunni Ogre Mage
step
    .goto Feralas,76.40,33.10
    >>Open |cRXP_PICK_Gordunni Dirt Mound|r. Loot |cRXP_LOOT_Gordunni Cobalt|r. You need |cRXP_LOOT_Orwin's Shovel|r for this, which the quest gives you (Gordunni Cobalt)
    >>Kill |cRXP_ENEMY_Gordunni Ogre|r (The Ogres of Feralas)
    .complete 2987,1
    .complete 2975,1
    .use 9466
    .mob Gordunni Ogre
step
    .goto Feralas,74.91,42.46
    >>Talk to |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .turnin 2863 >>Turn in Alpha Strike
    .accept 2902 >>Accept Woodpaw Investigation
    .target Hadoken Swiftstrider
step
    .goto Feralas,75.80,43.58
    >>Talk to |cRXP_FRIENDLY_Rok Orhan|r
    .turnin 2975 >>Turn in The Ogres of Feralas
    .turnin 2978 >>Turn in The Gordunni Scroll
    .target Rok Orhan
step
    .goto Feralas,75.70,44.31
    >>Talk to |cRXP_FRIENDLY_Orwin Gizzmick|r
    .turnin 2987 >>Turn in Gordunni Cobalt
    .target Orwin Gizzmick
step
    .goto Feralas,76.61,47.97
    >>Open |cRXP_PICK_Old Crate|r until you get |cRXP_LOOT_Old Key|r, then use it to start the quest
    .collect 221497,1,95599
    .use 221497
    .accept 95599 >>Accept The Old Key
step
    .goto Feralas,79.21,49.41
    >>Click |cRXP_PICK_Old Chest|r
    .turnin 95599 >>Turn in The Old Key
step
    .goto Feralas,71.63,55.92
    >>Click |cRXP_PICK_Woodpaw Battle Map|r
    .turnin 2902 >>Turn in Woodpaw Investigation
    .accept 2903 >>Accept The Battle Plans
step
    .goto Feralas,74.91,44.02
    >>Talk to |cRXP_FRIENDLY_Blaise Montgomery|r
    .turnin 92878 >>Turn in Lost for Words
    .target Blaise Montgomery
step
    .goto Feralas,74.91,42.46
    >>Talk to |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .turnin 2903 >>Turn in The Battle Plans
    .target Hadoken Swiftstrider
]])

-- Source: guides/horde/zones/40_45_Shendralas.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 36-40
<< Horde
#name 40-45 Shen'dralas (H)
#displayname 40-45 Shen'dralas
#next 47-50 Un'Goro Crater (H)

step
    .goto 2652,43.68,34.74
    >>Click |cRXP_PICK_Shen'dralar Pylon|r
    .accept 92914 >>Accept Strange Pylons
    *Strange Pylons: needed for quests in Maraudon
step
    .goto 2652,43.68,34.74
    >>Go to |cRXP_PICK_Shen'dralar Pylon|r and do what the quest asks (Strange Pylons)
    +Strange Pylons: part 1 done
step
    .goto 2652,46.80,32.22
    >>Kill |cRXP_ENEMY_Magram Necromancer|r until you get |cRXP_LOOT_Tattered Journal|r, then use it to start the quest
    .mob Magram Necromancer
    .collect 260347,1,93644
    .use 260347
    .accept 93644 >>Accept Tattered Journal
step
    .goto 2652,67.55,26.25
    >>You already carry |cRXP_LOOT_Tattered Journal|r (Tattered Journal)
    *The arrow points to your next stop
    .complete 93644,1
step
    .goto 2652,67.55,26.25
    >>Kill |cRXP_ENEMY_Corpsefeeder|r (elite, bring help) until you get |cRXP_LOOT_Corpsefeeder's Carapace|r, then use it to start the quest
    .mob Corpsefeeder
    .collect 259893,1,93574
    .use 259893
    .accept 93574 >>Accept Corpsefeeder's Carapace
step
    .goto 2652,73.62,23.07
    >>You already carry |cRXP_LOOT_Corpsefeeder's Carapace|r (Corpsefeeder's Carapace)
    *The arrow points to your next stop
    .complete 93574,1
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
    .turnin 93644 >>Turn in Tattered Journal
    .turnin 92914 >>Turn in Strange Pylons
    .accept 96010 >>Accept Fragments of the Pylons
    .target Mordent Evenshade
    *Fragments of the Pylons: needed for quests in Maraudon
step
    .goto Desolace,68.07,79.04
    >>Open |cRXP_PICK_Pylon Shard|r. Loot |cRXP_LOOT_Pylon Fragment|r (Fragments of the Pylons)
    .complete 96010,1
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
    *Powering the Pylons: needed for quests in Maraudon
step
    .goto 2652,46.03,78.06
    >>Open |cRXP_PICK_Mana Sieve|r. Loot |cRXP_LOOT_Mana Sieve|r (Powering the Pylons)
    +Powering the Pylons: part 1 done
step
    .goto 2652,57.32,59.15
    >>Kill |cRXP_ENEMY_Prowler|r until you get |cRXP_LOOT_Partially Digested Collar|r, then use it to start the quest
    .mob Prowler
    .collect 259461,1,93568
    .use 259461
    .accept 93568 >>Accept Partially Digested Collar
step
    .goto 2652,72.73,31.17
    >>You already carry |cRXP_LOOT_Partially Digested Collar|r (Partially Digested Collar)
    *The arrow points to your next stop
    .complete 93568,1
step
    .goto 2652,72.73,31.17
    >>Talk to |cRXP_FRIENDLY_Kog'thug the Brave|r
    .turnin 93574 >>Turn in Corpsefeeder's Carapace
    .turnin -93604,1 >>Turn in Agamaggan's Blood if you have it
    .target Kog'thug the Brave
step
    .goto 2652,72.73,31.17
    >>Talk to |cRXP_FRIENDLY_Kog'thug the Brave|r
    .accept 93606 >>Accept Not on Squealing Terms
    .target Kog'thug the Brave
    *Only if you have done Agamaggan's Blood (93604, done in The Barrens)
    .isQuestTurnedIn 93604
step
    .goto 2652,73.62,23.07
    >>Get |cRXP_LOOT_Benevolent Bouquet|r. Check the quest log for where (Not on Squealing Terms)
    *The arrow points to your next stop
    .complete 93606,1
    .isOnQuest 93606
step
    .goto 2652,73.62,23.07
    >>Go to |cRXP_PICK_Shen'dralar Pylon|r and do what the quest asks (Powering the Pylons)
    +Powering the Pylons: part 3 done
    .use 271882
step
    .goto 2652,58.15,14.78
    >>Talk to |cRXP_FRIENDLY_Quolga the Wise|r
    .turnin 93606 >>Turn in Not on Squealing Terms
    .target Quolga the Wise
    .isOnQuest 93606
step
    .goto 2652,58.15,14.78
    >>Use |cRXP_LOOT_Forlorn Necklace|r from the quest before to start the next one
    .use 260247
    .accept 93609 >>Accept Forlorn Necklace
    .isQuestTurnedIn 93606
step
    .goto 2652,43.68,34.74
    >>You already carry |cRXP_LOOT_Forlorn Necklace|r (Forlorn Necklace)
    *The arrow points to your next stop
    .complete 93609,1
    .isOnQuest 93609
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
    *A Brief History Lesson: needed for quests in Maraudon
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
    *Meeting the Magister: needed for quests in Maraudon
step
    .goto 2652,47.37,76.46
    >>Talk to |cRXP_FRIENDLY_Magister Kirandis|r
    .turnin 93394 >>Turn in Meeting the Magister
    .target Magister Kirandis
step
    .goto 2652,42.00,79.02
    >>Talk to |cRXP_FRIENDLY_Vindael|r
    .accept 93450 >>Accept Phantasmal Problems
    .target Vindael
step
    .goto 2652,41.40,78.62
    >>Go to |cRXP_PICK_the marked place|r and do what the quest asks (Phantasmal Problems)
    .complete 93450,1
step
    .goto 2652,42.00,79.02
    >>Talk to |cRXP_FRIENDLY_Vindael|r
    .turnin 93450 >>Turn in Phantasmal Problems
    .accept 93546 >>Accept Spectral Iron Ore
    .target Vindael
step
    .goto 2652,46.00,78.22
    >>Talk to |cRXP_FRIENDLY_Historian Biraxas|r
    .accept 99257 >>Accept A Heart of Crystal
    .target Historian Biraxas
step
    .goto 2652,53.32,76.02
    >>Talk to |cRXP_FRIENDLY_Mithera|r
    .turnin 93609 >>Turn in Forlorn Necklace
    .target Mithera
    .isOnQuest 93609
step
    .goto 2652,53.32,76.02
    >>Talk to |cRXP_FRIENDLY_Mithera|r
    .accept 93341 >>Accept Forlorn Gardens
    .target Mithera
    *Forlorn Gardens: needed for quests in Maraudon
step
    .goto 2652,54.07,76.77
    >>Open |cRXP_PICK_Spectral Iron Deposit|r. Loot |cRXP_LOOT_Spectral Iron Ore|r (Spectral Iron Ore)
    .complete 93546,1
step
    .goto 2652,70.30,79.71
    >>Pedestal examined (Forlorn Gardens)
    .complete 93341,1
step
    .goto 2652,53.32,76.02
    >>Talk to |cRXP_FRIENDLY_Mithera|r
    .turnin 93341 >>Turn in Forlorn Gardens
    .accept 93362 >>Accept What They've Done to My Peonies
    .accept 93594 >>Accept Word of the Woods
    .target Mithera
    *Word of the Woods: needed for quests in Maraudon
step
    .goto 2652,65.01,75.26
    >>Kill |cRXP_ENEMY_Rowdy Rose|r (What They've Done to My Peonies)
    >>Kill |cRXP_ENEMY_Terrible Tulip|r, |cRXP_ENEMY_Rowdy Rose|r or |cRXP_ENEMY_Malevolent Marigold|r (What They've Done to My Peonies)
    *What They've Done to My Peonies has more parts after this
    +Done here
    .mob Rowdy Rose
    .mob Terrible Tulip
    .mob Malevolent Marigold
step
    .goto 2652,67.50,72.74
    >>Kill |cRXP_ENEMY_Terrible Tulip|r (What They've Done to My Peonies)
    .complete 93362,1
    .complete 93362,2
    .complete 93362,3
    .mob Terrible Tulip
step
    .goto 2652,69.66,71.78
    >>Talk to |cRXP_FRIENDLY_Woodwyrd|r
    .turnin 93594 >>Turn in Word of the Woods
    .accept 93404 >>Accept Rot and Regret
    .target Woodwyrd
    *Rot and Regret: done inside Maraudon. Pick it up now, finish it with a group
step
    .goto 2652,69.66,71.78
    >>Talk to |cRXP_FRIENDLY_Woodwyrd|r
    .accept 93601 >>Accept Passing the Blame
    .target Woodwyrd
    .isQuestTurnedIn 93404
step
    .goto 2652,72.73,31.17
    >>Talk to |cRXP_FRIENDLY_Kog'thug the Brave|r
    .turnin 93601 >>Turn in Passing the Blame
    .target Kog'thug the Brave
    .isOnQuest 93601
step
    .goto 2652,72.56,23.04
    >>Kill |cRXP_ENEMY_Decrepit Pylon Protector|r. Loot |cRXP_LOOT_Depleted Crystal Heart|r (A Heart of Crystal)
    .complete 99257,1
    .mob Decrepit Pylon Protector
step
    .goto 2652,53.32,76.02
    >>Talk to |cRXP_FRIENDLY_Mithera|r
    .turnin 93362 >>Turn in What They've Done to My Peonies
    .target Mithera
step
    .goto 2652,46.00,78.22
    >>Talk to |cRXP_FRIENDLY_Historian Biraxas|r
    .turnin 99257 >>Turn in A Heart of Crystal
    .accept 99258 >>Accept Mana Mania
    .target Historian Biraxas
step
    .goto 2652,42.00,79.02
    >>Talk to |cRXP_FRIENDLY_Vindael|r
    .turnin 93546 >>Turn in Spectral Iron Ore
    .accept 96060 >>Accept Tempered Expectations
    .target Vindael
step
    .goto 2652,43.58,55.53
    >>Go to |cRXP_PICK_Nascent Pylon Protector|r and do what the quest asks (Mana Mania)
    .complete 99258,1
    .use 286648
    .target Nascent Pylon Protector
step
    .goto 2652,48.00,55.26
    >>Kill |cRXP_ENEMY_Blind Screecher|r, |cRXP_ENEMY_Bear|r or |cRXP_ENEMY_Prowler|r. You need |cRXP_LOOT_Phantasmal Blade|r for this, which the quest gives you (Tempered Expectations)
    .complete 96060,1
    .use 271992
    .mob Blind Screecher
    .mob Bear
    .mob Prowler
step
    .goto 2652,47.46,65.63
    >>Talk to |cRXP_FRIENDLY_Liranne|r
    .turnin 93568 >>Turn in Partially Digested Collar
    .target Liranne
step
    .goto 2652,46.00,78.22
    >>Talk to |cRXP_FRIENDLY_Historian Biraxas|r
    .turnin 99258 >>Turn in Mana Mania
    .target Historian Biraxas
step
    .goto 2652,42.00,79.02
    >>Talk to |cRXP_FRIENDLY_Vindael|r
    .turnin 96060 >>Turn in Tempered Expectations
    .target Vindael
]])

-- Source: guides/horde/zones/41_45_Dustwallow_Marsh.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-45
<< Horde
#name 41-45 Dustwallow Marsh (H)
#displayname 41-45 Dustwallow Marsh
#next 48-50 Dustwallow Marsh (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Dustwallow Marsh,37.15,33.09
    >>|cRXP_WARN_The quests in this guide are for level 41 and up. If you're lower, do another zone of your level first|r
    .xp 41
step
    .goto Dustwallow Marsh,37.15,33.09
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Deadmire: level 42, from Melor Stonehoof in Thunder Bluff
    +On my way
step
    .goto Dustwallow Marsh,37.15,33.09
    >>Talk to |cRXP_FRIENDLY_Draz'Zilb|r
    .accept 1172 >>Accept The Brood of Onyxia
    .target Draz'Zilb
    *Only if you have done The Brood of Onyxia (1171, in the 37-40 guide)
    .isQuestTurnedIn 1171
step
    .goto Dustwallow Marsh,50.20,52.70
    >>Kill |cRXP_ENEMY_Deadmire|r. Loot |cRXP_LOOT_Deadmire's Tooth|r (Deadmire)
    *Deadmire: keep it, you turn it in when you go to Melor Stonehoof in Thunder Bluff
    .complete 1205,1
    .mob Deadmire
    .isOnQuest 1205
step
    .goto Dustwallow Marsh,46.06,57.09
    >>Talk to |cRXP_FRIENDLY_Tabetha|r
    .turnin -2861,1 >>Turn in Tabetha's Task if you have it
    .accept 2846 >>Accept Tiara of the Deep
    .target Tabetha
    *Tiara of the Deep: done inside Zul'Farrak. Pick it up now, finish it with a group
step
    .goto Dustwallow Marsh,40.97,75.68
    >>Talk to |cRXP_FRIENDLY_Gizzix Grimegurgle|r
    .accept 98231 >>Accept Active Ingredient
    .target Gizzix Grimegurgle
step
    .goto Dustwallow Marsh,41.01,75.73
    >>Talk to |cRXP_FRIENDLY_Drazzit Dripvalve|r
    .accept 98205 >>Accept Whelps are the Worst!
    .accept 98215 >>Accept Dragon Scales, Post Burnt Tails
    .target Drazzit Dripvalve
step
    .goto Dustwallow Marsh,44.40,78.80
    >>Kill |cRXP_ENEMY_Searing Hatchling|r (Whelps are the Worst!)
    >>Kill |cRXP_ENEMY_Searing Whelp|r (Whelps are the Worst!)
    .complete 98205,1
    .complete 98205,2
    .mob Searing Hatchling
    .mob Searing Whelp
step
    .goto Dustwallow Marsh,48.38,75.96
    >>Go to |cRXP_PICK_Egg of Onyxia|r and do what the quest asks (The Brood of Onyxia)
    .complete 1172,1
    .isOnQuest 1172
step
    .goto Dustwallow Marsh,45.90,76.97
    >>Open |cRXP_PICK_Wyrmtail|r. Loot |cRXP_LOOT_Wyrmtail|r (Active Ingredient)
    .complete 98231,1
step
    .goto Dustwallow Marsh,43.17,76.10
    >>Open |cRXP_PICK_Shed Dark Dragonscale|r. Loot |cRXP_LOOT_Shed Dark Dragonscale|r (Dragon Scales, Post Burnt Tails)
    .complete 98215,1
step
    .goto Dustwallow Marsh,41.01,75.73
    >>Talk to |cRXP_FRIENDLY_Drazzit Dripvalve|r
    .turnin 98215 >>Turn in Dragon Scales, Post Burnt Tails
    .turnin 98205 >>Turn in Whelps are the Worst!
    .target Drazzit Dripvalve
step
    .goto Dustwallow Marsh,40.97,75.68
    >>Talk to |cRXP_FRIENDLY_Gizzix Grimegurgle|r
    .turnin 98231 >>Turn in Active Ingredient
    .target Gizzix Grimegurgle
step
    .goto Dustwallow Marsh,37.15,33.09
    >>Talk to |cRXP_FRIENDLY_Draz'Zilb|r
    .turnin 1172 >>Turn in The Brood of Onyxia
    .target Draz'Zilb
    .isOnQuest 1172
step
    .goto Dustwallow Marsh,36.29,31.41
    >>Talk to |cRXP_FRIENDLY_Overlord Mok'Morokk|r
    .accept 1173 >>Accept Challenge Overlord Mok'Morokk
    .target Overlord Mok'Morokk
    .isQuestTurnedIn 1172
step
    .goto Dustwallow Marsh,36.29,31.41
    >>Talk to |cRXP_FRIENDLY_Overlord Mok'Morokk|r again (Challenge Overlord Mok'Morokk)
    .complete 1173,1
    .target Overlord Mok'Morokk
    .isOnQuest 1173
step
    .goto Dustwallow Marsh,37.15,33.09
    >>Talk to |cRXP_FRIENDLY_Draz'Zilb|r
    .turnin 1173 >>Turn in Challenge Overlord Mok'Morokk
    .target Draz'Zilb
    .isOnQuest 1173
]])

-- Source: guides/horde/zones/41_45_Feralas.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-45
<< Horde
#name 41-45 Feralas (H)
#displayname 41-45 Feralas
#next 47-50 Feralas (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Feralas,75.94,42.74
    >>|cRXP_WARN_The quests in this guide are for level 41 and up. If you're lower, do another zone of your level first|r
    .xp 41
step
    .goto Feralas,75.94,42.74
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Return to Witch Doctor Uzer'i: from Neeru Fireblade in Orgrimmar
    +On my way
step
    .goto Feralas,75.94,42.74
    >>Talk to |cRXP_FRIENDLY_Krueg Skullsplitter|r
    .accept 2973 >>Accept A New Cloak's Sheen
    .target Krueg Skullsplitter
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .turnin -3122,1 >>Turn in Return to Witch Doctor Uzer'i if you have it
    .accept 3121 >>Accept A Strange Request
    .target Witch Doctor Uzer'i
    *A Strange Request: keep it, you turn it in when you go to Neeru Fireblade in Orgrimmar
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .accept 3123 >>Accept Testing the Vessel
    .target Witch Doctor Uzer'i
    *Only if you have done Return to Witch Doctor Uzer'i (3122, starts in Orgrimmar)
    .isQuestTurnedIn 3122
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .turnin -95033,1 >>Turn in On the Other Side if you have it
    .target Witch Doctor Uzer'i
    .isOnQuest 95033
step
    .goto Feralas,66.99,47.23
    >>Kill |cRXP_ENEMY_Sprite Darter|r or |cRXP_ENEMY_Captured Sprite Darter|r. Loot |cRXP_LOOT_Iridescent Sprite Darter Wing|r (A New Cloak's Sheen)
    .complete 2973,1
    .mob Sprite Darter
    .mob Captured Sprite Darter
step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto The Hinterlands,53.60,49.20
    >>Kill |cRXP_ENEMY_Savage Owlbeast|r or |cRXP_ENEMY_Primitive Owlbeast|r. Loot |cRXP_LOOT_Wildkin Muisek|r. You need |cRXP_LOOT_Wildkin Muisek Vessel|r for this, which the quest gives you (Testing the Vessel)
    .complete 3123,1
    .use 9618
    .mob Savage Owlbeast
    .mob Primitive Owlbeast
    .isOnQuest 3123
step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .turnin 3123 >>Turn in Testing the Vessel
    .target Witch Doctor Uzer'i
    .isOnQuest 3123
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .accept 3124 >>Accept Hippogryph Muisek
    .target Witch Doctor Uzer'i
    .isQuestTurnedIn 3123
step
    .goto Feralas,74.43,42.91
    >>Talk to |cRXP_FRIENDLY_Jangdor Swiftstrider|r
    .accept 2822 >>Accept The Mark of Quality
    .target Jangdor Swiftstrider
step
    .goto Feralas,74.91,42.46
    >>Talk to |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .accept 7730 >>Accept Zukk'ash Infestation
    .target Hadoken Swiftstrider
    *Only if you have done The Battle Plans (2903, in the 39-40 guide)
    .isQuestTurnedIn 2903
step
    .goto Feralas,74.91,42.46
    >>Talk to |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .accept 7731 >>Accept Stinglasher
    .target Hadoken Swiftstrider
    *Only if you have done The Battle Plans (2903, in the 39-40 guide)
    .isQuestTurnedIn 2903
step
    .goto Feralas,75.94,42.74
    >>Talk to |cRXP_FRIENDLY_Krueg Skullsplitter|r
    .turnin 2973 >>Turn in A New Cloak's Sheen
    .accept 2974 >>Accept A Grim Discovery
    .target Krueg Skullsplitter
step
    .goto Feralas,75.80,43.58
    >>Talk to |cRXP_FRIENDLY_Rok Orhan|r
    .accept 2980 >>Accept The Ogres of Feralas
    .target Rok Orhan
    *Only if you have done The Ogres of Feralas (2975, in the 39-40 guide)
    .isQuestTurnedIn 2975
step
    .goto Feralas,75.80,43.58
    >>Talk to |cRXP_FRIENDLY_Rok Orhan|r
    .accept 2979 >>Accept Dark Ceremony
    .target Rok Orhan
    *Only if you have done The Gordunni Scroll (2978, in the 39-40 guide)
    .isQuestTurnedIn 2978
step
    .goto Feralas,75.58,60.85
    >>Kill |cRXP_ENEMY_Stinglasher|r. Loot |cRXP_LOOT_Stinglasher's Glands|r (Stinglasher)
    .complete 7731,1
    .mob Stinglasher
    .isOnQuest 7731
step
    .goto Feralas,75.90,61.59
    >>Kill |cRXP_ENEMY_Zukk'ash Worker|r, |cRXP_ENEMY_Zukk'ash Tunneler|r or |cRXP_ENEMY_Zukk'ash Wasp|r. Loot |cRXP_LOOT_Zukk'ash Carapace|r (Zukk'ash Infestation)
    .complete 7730,1
    .mob Zukk'ash Worker
    .mob Zukk'ash Tunneler
    .mob Zukk'ash Wasp
    .isOnQuest 7730
step
    .goto Feralas,60.39,70.77
    >>Kill |cRXP_ENEMY_Gordunni Mage-Lord|r. Loot |cRXP_LOOT_Gordunni Orb|r (Dark Ceremony)
    .complete 2979,1
    .mob Gordunni Mage-Lord
    .isOnQuest 2979
step
    .goto Feralas,60.03,66.38
    >>Kill |cRXP_ENEMY_Gordunni Shaman|r, |cRXP_ENEMY_Gordunni Brute|r or |cRXP_ENEMY_Gordunni Mage-Lord|r until you get |cRXP_LOOT_OOX-22/FE Distress Beacon|r, then use it to start the quest
    .mob Gordunni Shaman
    .mob Gordunni Brute
    .mob Gordunni Mage-Lord
    .collect 8705,1,2766
    .use 8705
    .accept 2766 >>Accept Find OOX-22/FE!
step
    .goto Feralas,60.03,66.38
    >>Kill |cRXP_ENEMY_Gordunni Shaman|r (The Ogres of Feralas)
    .complete 2980,1
    .mob Gordunni Shaman
    .isOnQuest 2980
step
    .goto Feralas,59.33,64.41
    >>Kill |cRXP_ENEMY_Gordunni Mauler|r (The Ogres of Feralas)
    >>Kill |cRXP_ENEMY_Gordunni Warlock|r (The Ogres of Feralas)
    .complete 2980,3
    .complete 2980,2
    .mob Gordunni Mauler
    .mob Gordunni Warlock
    .isOnQuest 2980
step
    .goto Feralas,55.29,64.79
    >>Kill |cRXP_ENEMY_Frayfeather Stagwing|r, |cRXP_ENEMY_Frayfeather Hippogryph|r or |cRXP_ENEMY_Frayfeather Skystormer|r. Loot |cRXP_LOOT_Hippogryph Muisek|r. You need |cRXP_LOOT_Hippogryph Muisek Vessel|r for this, which the quest gives you (Hippogryph Muisek)
    .complete 3124,1
    .use 9619
    .mob Frayfeather Stagwing
    .mob Frayfeather Hippogryph
    .mob Frayfeather Skystormer
    .isOnQuest 3124
step
    .goto Feralas,52.69,57.24
    >>Kill |cRXP_ENEMY_Feral Scar Yeti|r, |cRXP_ENEMY_Enraged Feral Scar|r or |cRXP_ENEMY_Hulking Feral Scar|r. Loot |cRXP_LOOT_Thick Yeti Hide|r (The Mark of Quality)
    .complete 2822,1
    .mob Feral Scar Yeti
    .mob Enraged Feral Scar
    .mob Hulking Feral Scar
step
    .goto Feralas,53.35,55.70
    >>Talk to |cRXP_FRIENDLY_Homing Robot OOX-22/FE|r
    .turnin 2766 >>Turn in Find OOX-22/FE!
    .accept 2767 >>Accept Rescue OOX-22/FE!
    .target Homing Robot OOX-22/FE
step
    .goto Feralas,45.63,43.39
    >>Escort OOX-22/FE to the dock along the Forgotten Coast (Rescue OOX-22/FE!)
    *Rescue OOX-22/FE!: keep it, you turn it in when you go to Oglethorpe Obnoticus in Stranglethorn Vale
    .complete 2767,1
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .turnin 3124 >>Turn in Hippogryph Muisek
    .target Witch Doctor Uzer'i
    .isOnQuest 3124
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .accept 3125 >>Accept Faerie Dragon Muisek
    .target Witch Doctor Uzer'i
    .isQuestTurnedIn 3124
step
    .goto Feralas,67.40,46.47
    >>Kill |cRXP_ENEMY_Grimtotem Raider|r, |cRXP_ENEMY_Grimtotem Shaman|r or |cRXP_ENEMY_Grimtotem Naturalist|r. Loot |cRXP_LOOT_Grimtotem Horn|r (A Grim Discovery)
    .complete 2974,1
    .mob Grimtotem Raider
    .mob Grimtotem Shaman
    .mob Grimtotem Naturalist
step
    .goto Feralas,66.99,47.23
    >>Kill |cRXP_ENEMY_Sprite Darter|r. Loot |cRXP_LOOT_Faerie Dragon Muisek|r. You need |cRXP_LOOT_Faerie Dragon Muisek Vessel|r for this, which the quest gives you (Faerie Dragon Muisek)
    .complete 3125,1
    .use 9620
    .mob Sprite Darter
    .isOnQuest 3125
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .turnin 3125 >>Turn in Faerie Dragon Muisek
    .target Witch Doctor Uzer'i
    .isOnQuest 3125
step
    .goto Feralas,75.80,43.58
    >>Talk to |cRXP_FRIENDLY_Rok Orhan|r
    .turnin 2980 >>Turn in The Ogres of Feralas
    .target Rok Orhan
    .isOnQuest 2980
step
    .goto Feralas,75.80,43.58
    >>Talk to |cRXP_FRIENDLY_Rok Orhan|r
    .turnin 2979 >>Turn in Dark Ceremony
    .target Rok Orhan
    .isOnQuest 2979
step
    .goto Feralas,75.80,43.58
    >>Talk to |cRXP_FRIENDLY_Rok Orhan|r
    .accept 3002 >>Accept The Gordunni Orb
    .target Rok Orhan
    *The Gordunni Orb: keep it, you turn it in when you go to Uthel'nay in Orgrimmar
    .isQuestTurnedIn 2979
step
    .goto Feralas,75.94,42.74
    >>Talk to |cRXP_FRIENDLY_Krueg Skullsplitter|r
    .turnin 2974 >>Turn in A Grim Discovery
    .accept 2976 >>Accept A Grim Discovery
    .target Krueg Skullsplitter
    *A Grim Discovery: keep it, you turn it in when you go to Belgrom Rockmaul in Orgrimmar
step
    .goto Feralas,74.91,42.46
    >>Talk to |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .turnin 7730 >>Turn in Zukk'ash Infestation
    .target Hadoken Swiftstrider
    .isOnQuest 7730
step
    .goto Feralas,74.91,42.46
    >>Talk to |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .turnin 7731 >>Turn in Stinglasher
    .target Hadoken Swiftstrider
    .isOnQuest 7731
step
    .goto Feralas,74.43,42.91
    >>Talk to |cRXP_FRIENDLY_Jangdor Swiftstrider|r
    .turnin 2822 >>Turn in The Mark of Quality
    .target Jangdor Swiftstrider
step
    .goto Feralas,74.43,42.91
    >>|cRXP_WARN_The next quests are for level 45 and up. If you're lower, do another zone of your level first|r
    .xp 45
step
    .goto Feralas,74.43,42.91
    >>Talk to |cRXP_FRIENDLY_Jangdor Swiftstrider|r
    .accept 7734 >>Accept Improved Quality
    .target Jangdor Swiftstrider
step
    .goto Feralas,54.05,32.51
    >>Kill |cRXP_ENEMY_Rage Scar Yeti|r, |cRXP_ENEMY_Elder Rage Scar|r or |cRXP_ENEMY_Ferocious Rage Scar|r. Loot |cRXP_LOOT_Rage Scar Yeti Hide|r (Improved Quality)
    .complete 7734,1
    .mob Rage Scar Yeti
    .mob Elder Rage Scar
    .mob Ferocious Rage Scar
step
    .goto Feralas,44.81,43.42
    >>Talk to |cRXP_FRIENDLY_Zorbin Fandazzle|r
    .accept 7003 >>Accept Zapped Giants
    .accept 7721 >>Accept Fuel for the Zapping
    .target Zorbin Fandazzle
step
    .goto Feralas,42.10,38.61
    >>Kill |cRXP_ENEMY_Sea Elemental|r or |cRXP_ENEMY_Sea Spray|r. Loot |cRXP_LOOT_Water Elemental Core|r (Fuel for the Zapping)
    .complete 7721,1
    .mob Sea Elemental
    .mob Sea Spray
step
    .goto Feralas,39.62,22.23
    >>Kill |cRXP_ENEMY_Land Walker|r, |cRXP_ENEMY_Cliff Giant|r or |cRXP_ENEMY_Zapped Cliff Giant|r (elite, bring help). Loot |cRXP_LOOT_Miniaturization Residue|r. You need |cRXP_LOOT_Zorbin's Ultra-Shrinker|r for this, which the quest gives you (Zapped Giants)
    .complete 7003,1
    .use 18904
    .mob Land Walker
    .mob Cliff Giant
    .mob Zapped Cliff Giant
step
    .goto Feralas,44.81,43.42
    >>Talk to |cRXP_FRIENDLY_Zorbin Fandazzle|r
    .turnin 7721 >>Turn in Fuel for the Zapping
    .turnin 7003 >>Turn in Zapped Giants
    .target Zorbin Fandazzle
step
    .goto Feralas,74.43,42.91
    >>Talk to |cRXP_FRIENDLY_Jangdor Swiftstrider|r
    .turnin 7734 >>Turn in Improved Quality
    .target Jangdor Swiftstrider
step
    .goto Feralas,74.91,42.46
    >>Talk to |cRXP_FRIENDLY_Hadoken Swiftstrider|r
    .accept 7732 >>Accept Zukk'ash Report
    .target Hadoken Swiftstrider
    *Zukk'ash Report: keep it, you turn it in when you go to Zilzibin Drumlore in Orgrimmar
    .isQuestTurnedIn 7730
]])

-- Source: guides/horde/zones/41_45_Riverglades.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-45
<< Horde
#name 41-45 Riverglades (H)
#displayname 41-45 Riverglades
#next 47-50 Un'Goro Crater (H)

step
    .goto 2548,33.47,37.93
    >>|cRXP_WARN_The quests in this guide are for level 41 and up. If you're lower, do another zone of your level first|r
    .xp 41
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .accept 94748 >>Accept Break Their Chains
    .target Da'grosh
    *Break Their Chains: needed for quests in Krol'dok Stronghold
    *Only if you have done The Wayward Warrior (94744, in the 36-40 guide)
    .isQuestTurnedIn 94744
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .accept 94745 >>Accept Carving a Path
    .target Da'grosh
    *Carving a Path: needed for quests in Krol'dok Stronghold
    *Only if you have done The Wayward Warrior (94744, in the 36-40 guide)
    .isQuestTurnedIn 94744
step
    .goto 2548,27.32,36.98
    >>Talk to |cRXP_FRIENDLY_Crag'rog|r
    .accept 95433 >>Accept Death to the Executioner
    .target Crag'rog
    *Only if you have done Rise Up! (95432, in the 36-40 guide)
    .isQuestTurnedIn 95432
step
    .goto 2548,27.82,43.37
    >>Go to |cRXP_PICK_Rog'mar Scout|r and do what the quest asks (Break Their Chains)
    .complete 94748,1
    .target Rog'mar Scout
    .isOnQuest 94748
step
    .goto 2548,27.54,43.70
    >>Kill |cRXP_ENEMY_Twilight Corrupter|r (Carving a Path)
    >>Kill |cRXP_ENEMY_Twilight Champion|r (Carving a Path)
    >>Kill |cRXP_ENEMY_Twilight Fanatic|r (Carving a Path)
    .complete 94745,2
    .complete 94745,3
    .complete 94745,1
    .mob Twilight Corrupter
    .mob Twilight Champion
    .mob Twilight Fanatic
    .isOnQuest 94745
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .turnin 94748 >>Turn in Break Their Chains
    .target Da'grosh
    .isOnQuest 94748
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .turnin 94745 >>Turn in Carving a Path
    .target Da'grosh
    .isOnQuest 94745
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .accept 94768 >>Accept Bring Me His Head
    .target Da'grosh
    *Bring Me His Head: needed for quests in Krol'dok Stronghold
    .isQuestTurnedIn 94745
step
    .goto 2548,29.95,41.61
    >>Kill |cRXP_ENEMY_Executioner Morg|r (elite, bring help). Loot |cRXP_LOOT_Executioner's Mace|r (Death to the Executioner)
    .complete 95433,1
    .mob Executioner Morg
    .isOnQuest 95433
step
    .goto 2548,25.95,44.24
    >>Kill |cRXP_ENEMY_Overlord Kilgar|r (elite, bring help). Loot |cRXP_LOOT_Kilgar's Head|r (Bring Me His Head)
    .complete 94768,1
    .mob Overlord Kilgar
    .isOnQuest 94768
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .turnin 94768 >>Turn in Bring Me His Head
    .target Da'grosh
    .isOnQuest 94768
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .accept 94975 >>Accept A Token of Vengeance
    .target Da'grosh
    *A Token of Vengeance: done inside Krol'dok Stronghold. Pick it up now, finish it with a group
    .isQuestTurnedIn 94768
step
    .goto 2548,33.47,37.93
    >>Talk to |cRXP_FRIENDLY_Da'grosh|r
    .accept 95278 >>Accept It Is Time, Brother...
    .target Da'grosh
    *It Is Time, Brother...: needed for quests in Krol'dok Stronghold
    .isQuestTurnedIn 94768
step
    .goto 2548,54.93,59.80
    >>Kill |cRXP_ENEMY_Cavalry Scout Alturin|r (elite, bring help) until you get |cRXP_LOOT_Farholde Scouting Report|r, then use it to start the quest
    .mob Cavalry Scout Alturin
    .collect 263930,1,93971
    .use 263930
    .accept 93971 >>Accept Farholde Scouting Report
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 93971 >>Turn in Farholde Scouting Report
    .target Krom'rosh
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r
    .turnin 95278 >>Turn in It Is Time, Brother...
    .target Krom'rosh
    .isOnQuest 95278
step
    .goto 2548,59.39,45.63
    >>Talk to |cRXP_FRIENDLY_Krom'rosh|r
    .accept 94968 >>Accept Eye of Mugg
    .target Krom'rosh
    *Eye of Mugg: done inside Krol'dok Stronghold. Pick it up now, finish it with a group
    .isQuestTurnedIn 95278
step
    .goto 2548,59.51,43.96
    >>Talk to |cRXP_FRIENDLY_Tran'gul|r
    .accept 94972 >>Accept Tome of Twilight
    .target Tran'gul
    *Tome of Twilight: done inside Krol'dok Stronghold. Pick it up now, finish it with a group
    .isQuestTurnedIn 95278
step
    .goto 2548,65.59,21.32
    >>Talk to |cRXP_FRIENDLY_Jezap Jinglesprocket|r
    .accept 94965 >>Accept Bloodmaster's Ring
    .target Jezap Jinglesprocket
    *Only if you have done A Treat for a Friend (94737, in the 36-40 guide)
    .isQuestTurnedIn 94737
step
    .goto 2548,65.39,19.74
    >>Kill |cRXP_ENEMY_Snufflesnout|r (elite, bring help) (Bloodmaster's Ring)
    .complete 94965,1
    .mob Snufflesnout
    .isOnQuest 94965
step
    .goto 2548,65.59,21.32
    >>Talk to |cRXP_FRIENDLY_Jezap Jinglesprocket|r
    .turnin 94965 >>Turn in Bloodmaster's Ring
    .target Jezap Jinglesprocket
    .isOnQuest 94965
step
    .goto 2548,65.59,21.32
    >>Talk to |cRXP_FRIENDLY_Jezap Jinglesprocket|r
    .accept 95063 >>Accept Bloodmaster's Ring
    .target Jezap Jinglesprocket
    .isQuestTurnedIn 94965
step
    .goto 2548,65.56,21.47
    >>Kill |cRXP_ENEMY_Chub'chob|r (elite, bring help) (Bloodmaster's Ring)
    .complete 95063,1
    .mob Chub'chob
    .isOnQuest 95063
step
    .goto 2548,64.50,14.69
    >>Talk to |cRXP_FRIENDLY_Clugfist|r
    .turnin 95063 >>Turn in Bloodmaster's Ring
    .target Clugfist
    .isOnQuest 95063
step
    .goto 2548,64.50,14.69
    >>Talk to |cRXP_FRIENDLY_Clugfist|r
    .turnin 95433 >>Turn in Death to the Executioner
    .target Clugfist
    .isOnQuest 95433
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .accept 95122 >>Accept Unchecked Expansion
    .target Wharfmaster Whizzbuzz
    *Only if you have done Unfriendly Competition (95119, in the 36-40 guide)
    .isQuestTurnedIn 95119
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .accept 95123 >>Accept A Blast Ye Scurvy Dogs!
    .target Wharfmaster Whizzbuzz
    *Only if you have done Unfriendly Competition (95119, in the 36-40 guide)
    .isQuestTurnedIn 95119
step
    .goto 2548,78.74,35.67
    >>Kill |cRXP_ENEMY_Eastsea Bombardier|r (Unchecked Expansion)
    >>Kill |cRXP_ENEMY_Eastsea Raider|r (Unchecked Expansion)
    .complete 95122,2
    .complete 95122,1
    .mob Eastsea Bombardier
    .mob Eastsea Raider
    .isOnQuest 95122
step
    .goto 2548,78.24,34.79
    >>Open |cRXP_PICK_Powder Keg|r. Loot |cRXP_LOOT_Eastsea Powder Keg|r (A Blast Ye Scurvy Dogs!)
    .complete 95123,1
    .isOnQuest 95123
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .turnin 95122 >>Turn in Unchecked Expansion
    .target Wharfmaster Whizzbuzz
    .isOnQuest 95122
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .turnin 95123 >>Turn in A Blast Ye Scurvy Dogs!
    .target Wharfmaster Whizzbuzz
    .isOnQuest 95123
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .accept 95124 >>Accept Admiral Lamora
    .target Wharfmaster Whizzbuzz
    .isQuestTurnedIn 95123
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .accept 95165 >>Accept See Ya, Scallywags!
    .target Wharfmaster Whizzbuzz
    .isQuestTurnedIn 95123
step
    .goto 2548,90.87,39.35
    >>Go to |cRXP_PICK_Cannon Ammunition|r and do what the quest asks (See Ya, Scallywags!)
    .complete 95165,3
    .use 268505
    .isOnQuest 95165
step
    .goto 2548,90.60,30.32
    >>Kill |cRXP_ENEMY_Admiral Lamora|r (Admiral Lamora)
    +Admiral Lamora: part 1 done
    .mob Admiral Lamora
    .isOnQuest 95124
step
    .goto 2548,90.63,29.45
    >>Go to |cRXP_PICK_Cannon Ammunition|r and do what the quest asks (See Ya, Scallywags!)
    .complete 95165,2
    .use 268505
    .isOnQuest 95165
step
    .goto 2548,90.54,29.20
    >>Open |cRXP_PICK_Admiral's Treasure Chest|r. Loot |cRXP_LOOT_Lamora's Loot|r (Admiral Lamora)
    .complete 95124,1
    .complete 95124,2
    .isOnQuest 95124
step
    .goto 2548,88.27,25.77
    >>Go to |cRXP_PICK_Cannon Ammunition|r and do what the quest asks (See Ya, Scallywags!)
    .complete 95165,1
    .use 268505
    .isOnQuest 95165
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .turnin 95165 >>Turn in See Ya, Scallywags!
    .target Wharfmaster Whizzbuzz
    .isOnQuest 95165
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .turnin 95124 >>Turn in Admiral Lamora
    .target Wharfmaster Whizzbuzz
    .isOnQuest 95124
]])

-- Source: guides/horde/zones/41_45_Stranglethorn_Vale.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-45
<< Horde
#name 41-45 Stranglethorn Vale (H)
#displayname 41-45 Stranglethorn Vale
#next 47-50 Stranglethorn Vale (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,26.69,73.61
    >>|cRXP_WARN_The quests in this guide are for level 41 and up. If you're lower, do another zone of your level first|r
    .xp 41
step
    .goto Stranglethorn Vale,26.69,73.61
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Back to Booty Bay: from Kravel Koalbeard in Thousand Needles
    +On my way
step
    .goto Stranglethorn Vale,26.69,73.61
    >>Talk to |cRXP_FRIENDLY_Captain Hecklebury Smotts|r
    .accept 8551 >>Accept The Captain's Chest
    .target Captain Hecklebury Smotts
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Talk to |cRXP_FRIENDLY_Fleet Master Seahorn|r
    .accept 608 >>Accept The Bloodsail Buccaneers
    .target Fleet Master Seahorn
    *Only if you have done The Bloodsail Buccaneers (604, in the 36-40 guide)
    .isQuestTurnedIn 604
step
    .goto Stranglethorn Vale,27.12,77.21
    >>Talk to |cRXP_FRIENDLY_Crank Fizzlebub|r
    .turnin -1118,1 >>Turn in Back to Booty Bay if you have it
    .turnin -1122,1 >>Turn in Report Back to Fizzlebub if you have it
    .accept 621 >>Accept Zanzil's Secret
    .target Crank Fizzlebub
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Talk to |cRXP_FRIENDLY_"Sea Wolf" MacKinley|r
    .turnin -2874,1 >>Turn in Deliver to MacKinley if you have it
    .target "Sea Wolf" MacKinley
    .isOnQuest 2874
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Talk to |cRXP_FRIENDLY_"Sea Wolf" MacKinley|r
    .accept 609 >>Accept Voodoo Dues
    .target "Sea Wolf" MacKinley
    *Only if you have done Return to MacKinley (607, in the 36-40 guide)
    .isQuestTurnedIn 607
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Talk to |cRXP_FRIENDLY_"Sea Wolf" MacKinley|r
    .accept 2872 >>Accept Stoley's Debt
    .target "Sea Wolf" MacKinley
    *Stoley's Debt: keep it, you turn it in when you go to Stoley in Tanaris
step
    .goto Stranglethorn Vale,29.32,88.29
    >>Kill |cRXP_ENEMY_Captain Keelhaul|r (The Bloodsail Buccaneers)
    .complete 608,2
    .mob Captain Keelhaul
    .isOnQuest 608
step
    .goto Stranglethorn Vale,30.58,90.63
    >>Kill |cRXP_ENEMY_Fleet Master Firallon|r (The Bloodsail Buccaneers)
    .complete 608,3
    .mob Fleet Master Firallon
    .isOnQuest 608
step
    .goto Stranglethorn Vale,32.87,88.20
    >>Kill |cRXP_ENEMY_Captain Stillwater|r (The Bloodsail Buccaneers)
    .complete 608,1
    .mob Captain Stillwater
    .isOnQuest 608
step
    .goto Stranglethorn Vale,36.95,69.73
    >>Kill |cRXP_ENEMY_Gorlash|r (elite, bring help). Loot |cRXP_LOOT_Smotts' Chest|r (The Captain's Chest)
    .complete 8551,1
    .mob Gorlash
step
    .goto Stranglethorn Vale,40.00,58.24
    >>Kill |cRXP_ENEMY_Chucky "Ten Thumbs"|r. Loot |cRXP_LOOT_Chucky's Huge Ring|r (Voodoo Dues)
    .complete 609,3
    .mob Chucky "Ten Thumbs"
    .isOnQuest 609
step
    .goto Stranglethorn Vale,40.00,58.24
    >>Kill |cRXP_ENEMY_Zanzil Naga|r, |cRXP_ENEMY_Zanzil Zombie|r or |cRXP_ENEMY_Zanzil Witch Doctor|r. Loot |cRXP_LOOT_Zanzil's Mixture|r (Zanzil's Secret)
    .complete 621,1
    .mob Zanzil Naga
    .mob Zanzil Zombie
    .mob Zanzil Witch Doctor
step
    .goto Stranglethorn Vale,34.92,51.84
    >>Kill |cRXP_ENEMY_Jon-Jon the Crow|r. Loot |cRXP_LOOT_Jon-Jon's Golden Spyglass|r (Voodoo Dues)
    >>Kill |cRXP_ENEMY_Maury "Club Foot" Wilkins|r. Loot |cRXP_LOOT_Maury's Clubbed Foot|r (Voodoo Dues)
    .complete 609,2
    .complete 609,1
    .mob Jon-Jon the Crow
    .mob Maury "Club Foot" Wilkins
    .isOnQuest 609
step
    .goto Stranglethorn Vale,32.22,27.60
    >>Click |cRXP_PICK_Bubbling Cauldron|r
    .accept 586 >>Accept Speaking with Gan'zulah
    *Only if you have done Bloodscalp Clan Heads (584, in the 36-40 guide)
    .isQuestTurnedIn 584
step
    .goto Stranglethorn Vale,45.93,42.40
    >>Kill |cRXP_ENEMY_Skullsplitter Hunter|r (Speaking with Gan'zulah)
    +Speaking with Gan'zulah: part 1 done
    .mob Skullsplitter Hunter
    .isOnQuest 586
step
    .goto Stranglethorn Vale,47.58,42.90
    >>Kill |cRXP_ENEMY_Skullsplitter Headhunter|r (Speaking with Gan'zulah)
    >>Kill |cRXP_ENEMY_Skullsplitter Berserker|r (Speaking with Gan'zulah)
    *Speaking with Gan'zulah has more parts after this
    +Done here
    .mob Skullsplitter Headhunter
    .mob Skullsplitter Berserker
    .isOnQuest 586
step
    .goto Stranglethorn Vale,44.30,45.00
    >>Kill |cRXP_ENEMY_Ana'thek the Cruel|r. Loot |cRXP_LOOT_Broken Armor of Ana'thek|r (Speaking with Gan'zulah)
    .complete 586,1
    .complete 586,2
    .complete 586,3
    .complete 586,4
    .mob Ana'thek the Cruel
    .isOnQuest 586
step
    .goto Stranglethorn Vale,32.22,27.60
    >>Click |cRXP_PICK_Bubbling Cauldron|r
    .turnin 586 >>Turn in Speaking with Gan'zulah
    .isOnQuest 586
step
    .goto Stranglethorn Vale,32.22,27.60
    >>Click |cRXP_PICK_Bubbling Cauldron|r
    .accept 588 >>Accept The Fate of Yenniku
    *Only if you have done Speaking with Nezzliok (585, in the 36-40 guide)
    .isQuestTurnedIn 585
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 588 >>Turn in The Fate of Yenniku
    .target Kin'weelay
    .isOnQuest 588
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .accept 589 >>Accept The Singing Crystals
    .target Kin'weelay
    .isQuestTurnedIn 588
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r
    .accept 97386 >>Accept The Offense of Grom'gol
    .target Commander Aggro'gosh
    *Only if you have done The Defense of Grom'gol (569, in the 31-35 guide)
    .isQuestTurnedIn 569
step
    .goto Stranglethorn Vale,32.12,29.24
    >>Talk to |cRXP_FRIENDLY_Far Seer Mok'thardin|r
    .accept 573 >>Accept Mok'thardin's Enchantment
    .target Far Seer Mok'thardin
    *Only if you have done Mok'thardin's Enchantment (571, in the 36-40 guide)
    .isQuestTurnedIn 571
step
    .goto Stranglethorn Vale,28.96,61.93
    >>Open |cRXP_PICK_The Holy Spring|r. Loot |cRXP_LOOT_Holy Spring Water|r (Mok'thardin's Enchantment)
    +Mok'thardin's Enchantment: part 2 done
    .isOnQuest 573
step
    .goto Stranglethorn Vale,27.05,62.46
    >>Kill |cRXP_ENEMY_Naga Explorer|r (Mok'thardin's Enchantment)
    .complete 573,1
    .complete 573,2
    .mob Naga Explorer
    .isOnQuest 573
step
    .goto Stranglethorn Vale,26.69,73.61
    >>Talk to |cRXP_FRIENDLY_Captain Hecklebury Smotts|r
    .turnin 8551 >>Turn in The Captain's Chest
    .target Captain Hecklebury Smotts
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .accept 2864 >>Accept Tran'rek
    .target Krazek
    *Tran'rek: keep it, you turn it in when you go to Tran'rek in Tanaris
    *Tran'rek: a quest of Zul'Farrak, done there or close by
step
    .goto Stranglethorn Vale,27.12,77.21
    >>Talk to |cRXP_FRIENDLY_Crank Fizzlebub|r
    .turnin 621 >>Turn in Zanzil's Secret
    .target Crank Fizzlebub
step
    .goto Stranglethorn Vale,27.12,77.21
    >>Talk to |cRXP_FRIENDLY_Crank Fizzlebub|r
    .accept 1119 >>Accept Zanzil's Mixture and a Fool's Stout
    .target Crank Fizzlebub
    *Zanzil's Mixture and a Fool's Stout: keep it, you turn it in when you go to Kravel Koalbeard in Thousand Needles
    *Only if you have done Back to Booty Bay (1118, starts in Thousand Needles)
    .isQuestTurnedIn 1118
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Talk to |cRXP_FRIENDLY_Fleet Master Seahorn|r
    .turnin 608 >>Turn in The Bloodsail Buccaneers
    .target Fleet Master Seahorn
    .isOnQuest 608
step
    .goto Stranglethorn Vale,27.61,76.74
    >>Talk to |cRXP_FRIENDLY_Fin Fizracket|r
    .accept 348 >>Accept Stranglethorn Fever
    .target Fin Fizracket
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Talk to |cRXP_FRIENDLY_"Sea Wolf" MacKinley|r
    .turnin 609 >>Turn in Voodoo Dues
    .target "Sea Wolf" MacKinley
    .isOnQuest 609
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Talk to |cRXP_FRIENDLY_"Sea Wolf" MacKinley|r
    .accept 613 >>Accept Cracking Maury's Foot
    .target "Sea Wolf" MacKinley
    .isQuestTurnedIn 609
step
    .goto Stranglethorn Vale,35.05,60.88
    >>Kill |cRXP_ENEMY_Mokk the Savage|r. Loot |cRXP_LOOT_Heart of Mokk|r (Stranglethorn Fever)
    .complete 348,1
    .mob Mokk the Savage
step
    .goto Stranglethorn Vale,43.39,47.90
    >>Kill |cRXP_ENEMY_Ironjaw Basilisk|r. Loot |cRXP_LOOT_Pulsing Blue Shard|r (The Singing Crystals)
    .complete 589,1
    .mob Ironjaw Basilisk
    .isOnQuest 589
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 589 >>Turn in The Singing Crystals
    .target Kin'weelay
    .isOnQuest 589
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .accept 591 >>Accept The Mind's Eye
    .target Kin'weelay
    .isQuestTurnedIn 589
step
    .goto Stranglethorn Vale,51.23,27.87
    >>Kill |cRXP_ENEMY_Mosh'Ogg Mauler|r (elite, bring help) (The Offense of Grom'gol)
    >>Kill |cRXP_ENEMY_Mosh'Ogg Spellcrafter|r (elite, bring help) (The Offense of Grom'gol)
    >>Kill |cRXP_ENEMY_Mosh'Ogg Warmonger|r (elite, bring help) (The Offense of Grom'gol)
    >>Kill |cRXP_ENEMY_Mosh'Ogg Shaman|r (elite, bring help) (The Offense of Grom'gol)
    .complete 97386,3
    .complete 97386,1
    .complete 97386,2
    .complete 97386,4
    .mob Mosh'Ogg Mauler
    .mob Mosh'Ogg Spellcrafter
    .mob Mosh'Ogg Warmonger
    .mob Mosh'Ogg Shaman
    .isOnQuest 97386
step
    .goto Stranglethorn Vale,51.23,27.87
    >>Kill |cRXP_ENEMY_Mosh'Ogg Shaman|r, |cRXP_ENEMY_Mosh'Ogg Mauler|r or |cRXP_ENEMY_Mosh'Ogg Spellcrafter|r (elite, bring help). Loot |cRXP_LOOT_Maury's Key|r (Cracking Maury's Foot)
    .complete 613,1
    .mob Mosh'Ogg Shaman
    .mob Mosh'Ogg Mauler
    .mob Mosh'Ogg Spellcrafter
    .isOnQuest 613
step
    .goto Stranglethorn Vale,52.93,27.60
    >>Kill |cRXP_ENEMY_Mai'Zoth|r (elite, bring help). Loot |cRXP_LOOT_Mind's Eye|r (The Mind's Eye)
    .complete 591,1
    .mob Mai'Zoth
    .isOnQuest 591
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .turnin 591 >>Turn in The Mind's Eye
    .target Kin'weelay
    .isOnQuest 591
step
    .goto Stranglethorn Vale,32.27,27.71
    >>Talk to |cRXP_FRIENDLY_Kin'weelay|r
    .accept 592 >>Accept Saving Yenniku
    .target Kin'weelay
    .isQuestTurnedIn 591
step
    .goto Stranglethorn Vale,39.02,58.35
    >>Kill |cRXP_ENEMY_Yenniku|r. Loot |cRXP_LOOT_Filled Soul Gem|r (Saving Yenniku)
    .complete 592,1
    .mob Yenniku
    .isOnQuest 592
step
    .goto Stranglethorn Vale,32.16,27.72
    >>Talk to |cRXP_FRIENDLY_Nimboya|r
    .turnin 592 >>Turn in Saving Yenniku
    .target Nimboya
    .isOnQuest 592
step
    .goto Stranglethorn Vale,32.17,28.90
    >>Talk to |cRXP_FRIENDLY_Commander Aggro'gosh|r
    .turnin 97386 >>Turn in The Offense of Grom'gol
    .target Commander Aggro'gosh
    .isOnQuest 97386
step
    .goto Stranglethorn Vale,32.12,29.24
    >>Talk to |cRXP_FRIENDLY_Far Seer Mok'thardin|r
    .turnin 573 >>Turn in Mok'thardin's Enchantment
    .target Far Seer Mok'thardin
    .isOnQuest 573
step
    .goto Stranglethorn Vale,27.61,76.74
    >>Talk to |cRXP_FRIENDLY_Fin Fizracket|r
    .turnin 348 >>Turn in Stranglethorn Fever
    .target Fin Fizracket
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Talk to |cRXP_FRIENDLY_"Sea Wolf" MacKinley|r
    .turnin 613 >>Turn in Cracking Maury's Foot
    .target "Sea Wolf" MacKinley
    .isOnQuest 613
step
    .goto Stranglethorn Vale,36.11,80.47
    >>|cRXP_WARN_The next quests are for level 45 and up. If you're lower, do another zone of your level first|r
    .xp 45
step
    .goto Stranglethorn Vale,36.11,80.47
    >>Open |cRXP_PICK_Half-Buried Bottle|r until you get |cRXP_LOOT_Carefully Folded Note|r, then use it to start the quest
    .collect 4098,1,594
    .use 4098
    .accept 594 >>Accept Message in a Bottle
step
    .goto Stranglethorn Vale,38.53,80.58
    >>Talk to |cRXP_FRIENDLY_Princess Poobah|r
    .turnin 594 >>Turn in Message in a Bottle
    .target Princess Poobah
]])

-- Source: guides/horde/zones/41_45_Tanaris.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-45
<< Horde
#name 41-45 Tanaris (H)
#displayname 41-45 Tanaris
#next 46-50 Tanaris (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Tanaris,50.21,27.48
    >>|cRXP_WARN_The quests in this guide are for level 41 and up. If you're lower, do another zone of your level first|r
    .xp 41
step
    .goto Tanaris,50.21,27.48
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Stoley's Debt: from "Sea Wolf" MacKinley in Stranglethorn Vale
    *Into the Field: from Apothecary Zinge in Undercity
    +On my way
step
    .goto Tanaris,50.21,27.48
    >>Talk to |cRXP_FRIENDLY_Senior Surveyor Fizzledowser|r
    .accept 992 >>Accept Gadgetzan Water Survey
    .target Senior Surveyor Fizzledowser
step
    .goto Tanaris,39.00,29.00
    >>Open |cRXP_PICK_Sandsorrow Watch Water Hole|r. Loot |cRXP_LOOT_Tapped Dowsing Widget|r. You need |cRXP_LOOT_Untapped Dowsing Widget|r for this, which the quest gives you (Gadgetzan Water Survey)
    .complete 992,1
    .use 8584
step
    .goto Tanaris,50.21,27.48
    >>Talk to |cRXP_FRIENDLY_Senior Surveyor Fizzledowser|r
    .turnin 992 >>Turn in Gadgetzan Water Survey
    .accept 82 >>Accept Noxious Lair Investigation
    .target Senior Surveyor Fizzledowser
step
    .goto Tanaris,51.12,27.88
    >>Talk to |cRXP_FRIENDLY_Quinn|r
    .accept 97534 >>Accept Gritty Business
    .target Quinn
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .accept 2768 >>Accept Divino-matic Rod
    .target Chief Engineer Bilgewhizzle
    *Divino-matic Rod: done inside Zul'Farrak. Pick it up now, finish it with a group
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .accept 1691 >>Accept More Wastewander Justice
    .target Chief Engineer Bilgewhizzle
    *Only if you have done Wastewander Justice (1690, in the 36-40 guide)
    .isQuestTurnedIn 1690
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .turnin -243,1 >>Turn in Into the Field if you have it
    .target Chief Engineer Bilgewhizzle
    .isOnQuest 243
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .accept 379 >>Accept Slake That Thirst
    .target Chief Engineer Bilgewhizzle
    *Only if you have done Into the Field (243, starts in Undercity)
    .isQuestTurnedIn 243
step
    .goto Tanaris,52.49,28.45
    >>Talk to |cRXP_FRIENDLY_Spigot Operator Luglunket|r
    .accept 1707 >>Accept Water Pouch Bounty
    .target Spigot Operator Luglunket
step
    .goto Tanaris,66.56,22.27
    >>Talk to |cRXP_FRIENDLY_Haughty Modiste|r
    .accept 8365 >>Accept Pirate Hats Ahoy!
    .target Haughty Modiste
step
    .goto Tanaris,66.82,22.29
    >>Click |cRXP_PICK_Wanted Poster|r
    .accept 2781 >>Accept WANTED: Caliph Scorpidsting
    .accept 2875 >>Accept WANTED: Andre Firebeard
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .accept 3520 >>Accept Screecher Spirits
    .target Yeh'kinya
    *Screecher Spirits: needed for quests in Blackrock Spire, The Temple of Atal'Hakkar, Zul'Farrak
step
    .goto Tanaris,67.06,23.89
    >>Talk to |cRXP_FRIENDLY_Security Chief Bilgewhizzle|r
    .accept 97530 >>Accept Dunemaul Dues
    .accept 8366 >>Accept Southsea Shakedown
    .target Security Chief Bilgewhizzle
step
    .goto Tanaris,67.11,23.98
    >>Talk to |cRXP_FRIENDLY_Stoley|r
    .turnin -2872,1 >>Turn in Stoley's Debt if you have it
    .accept 2873 >>Accept Stoley's Shipment
    .target Stoley
step
    .goto Tanaris,74.31,46.49
    >>Kill |cRXP_ENEMY_Southsea Swashbuckler|r (Southsea Shakedown)
    >>Kill |cRXP_ENEMY_Southsea Swashbuckler|r, |cRXP_ENEMY_Southsea Dock Worker|r or |cRXP_ENEMY_Southsea Freebooter|r. Loot |cRXP_LOOT_Southsea Pirate Hat|r (Pirate Hats Ahoy!)
    >>Kill |cRXP_ENEMY_Southsea Pirate|r (Southsea Shakedown)
    >>Kill |cRXP_ENEMY_Southsea Freebooter|r (Southsea Shakedown)
    >>Kill |cRXP_ENEMY_Southsea Dock Worker|r (Southsea Shakedown)
    .complete 8366,4
    .complete 8365,1
    .complete 8366,1
    .complete 8366,2
    .complete 8366,3
    .mob Southsea Swashbuckler
    .mob Southsea Dock Worker
    .mob Southsea Freebooter
    .mob Southsea Pirate
step
    .goto Tanaris,73.37,47.14
    >>Kill |cRXP_ENEMY_Andre Firebeard|r. Loot |cRXP_LOOT_Firebeard's Head|r (WANTED: Andre Firebeard)
    .complete 2875,1
    .mob Andre Firebeard
step
    .goto Tanaris,72.66,47.82
    >>Click |cRXP_PICK_Book|r
    .accept 81949 >>Accept Legends of the Tidesages
step
    .goto Tanaris,72.66,47.82
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Legends of the Tidesages|r (Legends of the Tidesages)
    >>Open |cRXP_PICK_Stolen Cargo|r. Loot |cRXP_LOOT_Stoley's Shipment|r (Stoley's Shipment)
    *Legends of the Tidesages: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 81949,1
    .complete 2873,1
step
    .goto Tanaris,41.21,55.16
    >>Kill |cRXP_ENEMY_Dunemaul Brute|r, |cRXP_ENEMY_Dunemaul Enforcer|r or |cRXP_ENEMY_Dunemaul Warlock|r. Loot |cRXP_LOOT_Brilliantly Polished Bangle|r (Dunemaul Dues)
    .complete 97530,1
    .mob Dunemaul Brute
    .mob Dunemaul Enforcer
    .mob Dunemaul Warlock
step
    .goto Tanaris,34.79,43.70
    >>Kill |cRXP_ENEMY_Centipaar Stinger|r, |cRXP_ENEMY_Centipaar Wasp|r or |cRXP_ENEMY_Centipaar Swarmer|r. Loot |cRXP_LOOT_Centipaar Insect Parts|r (Noxious Lair Investigation)
    .complete 82,1
    .mob Centipaar Stinger
    .mob Centipaar Wasp
    .mob Centipaar Swarmer
step
    .goto Feralas,58.19,57.76
    >>Go to |cRXP_PICK_Screecher Spirit|r and do what the quest asks (Screecher Spirits)
    .complete 3520,1
    .use 10699
    .target Screecher Spirit
step
    .goto Tanaris,66.56,22.27
    >>Talk to |cRXP_FRIENDLY_Haughty Modiste|r
    .turnin 8365 >>Turn in Pirate Hats Ahoy!
    .target Haughty Modiste
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3520 >>Turn in Screecher Spirits
    .accept 3527 >>Accept The Prophecy of Mosh'aru
    .target Yeh'kinya
    *The Prophecy of Mosh'aru: done inside Zul'Farrak. Pick it up now, finish it with a group
step
    .goto Tanaris,67.06,23.89
    >>Talk to |cRXP_FRIENDLY_Security Chief Bilgewhizzle|r
    .turnin 8366 >>Turn in Southsea Shakedown
    .turnin 2875 >>Turn in WANTED: Andre Firebeard
    .turnin 97530 >>Turn in Dunemaul Dues
    .target Security Chief Bilgewhizzle
step
    .goto Tanaris,67.11,23.98
    >>Talk to |cRXP_FRIENDLY_Stoley|r
    .turnin 2873 >>Turn in Stoley's Shipment
    .accept 2874 >>Accept Deliver to MacKinley
    .target Stoley
    *Deliver to MacKinley: keep it, you turn it in when you go to "Sea Wolf" MacKinley in Stranglethorn Vale
step
    .goto Tanaris,62.25,35.00
    >>Kill |cRXP_ENEMY_Wastewander Rogue|r (More Wastewander Justice)
    .complete 1691,1
    .mob Wastewander Rogue
    .isOnQuest 1691
step
    .goto Tanaris,62.25,35.00
    >>Kill |cRXP_ENEMY_Wastewander Rogue|r, |cRXP_ENEMY_Wastewander Thief|r or |cRXP_ENEMY_Wastewander Shadow Mage|r. Loot |cRXP_LOOT_Wastewander Water Pouch|r (Slake That Thirst)
    .complete 379,1
    .mob Wastewander Rogue
    .mob Wastewander Thief
    .mob Wastewander Shadow Mage
    .isOnQuest 379
step
    .goto Tanaris,62.25,35.00
    >>Kill |cRXP_ENEMY_Wastewander Shadow Mage|r (More Wastewander Justice)
    .complete 1691,3
    .mob Wastewander Shadow Mage
    .isOnQuest 1691
step
    .goto Tanaris,62.25,35.00
    >>Kill |cRXP_ENEMY_Wastewander Rogue|r, |cRXP_ENEMY_Wastewander Thief|r or |cRXP_ENEMY_Wastewander Shadow Mage|r. Loot |cRXP_LOOT_Wastewander Water Pouch|r (Water Pouch Bounty)
    .complete 1707,1
    .mob Wastewander Rogue
    .mob Wastewander Thief
    .mob Wastewander Shadow Mage
step
    .goto Tanaris,61.77,38.17
    >>Kill |cRXP_ENEMY_Caliph Scorpidsting|r. Loot |cRXP_LOOT_Caliph Scorpidsting's Head|r (WANTED: Caliph Scorpidsting)
    .complete 2781,1
    .mob Caliph Scorpidsting
step
    .goto Tanaris,58.98,38.51
    >>Kill |cRXP_ENEMY_Wastewander Assassin|r (More Wastewander Justice)
    .complete 1691,2
    .mob Wastewander Assassin
    .isOnQuest 1691
step
    .goto Tanaris,51.21,30.73
    >>Open |cRXP_PICK_Gnomish Garbage|r. Loot |cRXP_LOOT_Desert Debris|r (Gritty Business)
    .complete 97534,1
step
    .goto Tanaris,52.49,28.45
    >>Talk to |cRXP_FRIENDLY_Spigot Operator Luglunket|r
    .turnin 1707 >>Turn in Water Pouch Bounty
    .target Spigot Operator Luglunket
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .turnin 1691 >>Turn in More Wastewander Justice
    .target Chief Engineer Bilgewhizzle
    .isOnQuest 1691
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .turnin 379 >>Turn in Slake That Thirst
    .target Chief Engineer Bilgewhizzle
    .isOnQuest 379
step
    .goto Tanaris,52.46,28.51
    >>Use |cRXP_LOOT_Model 4711-FTZ Power Source|r from the quest before to start the next one
    .use 8524
    .accept 654 >>Accept Tanaris Field Sampling
    .isQuestTurnedIn 379
step
    .goto Tanaris,52.46,28.51
    >>Get |cRXP_LOOT_Acceptable Scorpid Sample|r. Check the quest log for where (Tanaris Field Sampling)
    >>Get |cRXP_LOOT_Acceptable Hyena Sample|r. Check the quest log for where (Tanaris Field Sampling)
    >>Get |cRXP_LOOT_Acceptable Basilisk Sample|r. Check the quest log for where (Tanaris Field Sampling)
    *The arrow points to your next stop
    .complete 654,3
    .complete 654,2
    .complete 654,1
    .isOnQuest 654
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .turnin 654 >>Turn in Tanaris Field Sampling
    .target Chief Engineer Bilgewhizzle
    .isOnQuest 654
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .turnin 2781 >>Turn in WANTED: Caliph Scorpidsting
    .target Chief Engineer Bilgewhizzle
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .accept 864 >>Accept Return to Apothecary Zinge
    .target Chief Engineer Bilgewhizzle
    *Return to Apothecary Zinge: keep it, you turn it in when you go to Apothecary Zinge in Undercity
    .isQuestTurnedIn 654
step
    .goto Tanaris,51.41,28.75
    >>Talk to |cRXP_FRIENDLY_Trenton Lighthammer|r
    .accept 3042 >>Accept Troll Temper
    .target Trenton Lighthammer
    *Troll Temper: done inside Zul'Farrak. Pick it up now, finish it with a group
step
    .goto Tanaris,51.12,27.88
    >>Talk to |cRXP_FRIENDLY_Quinn|r
    .turnin 97534 >>Turn in Gritty Business
    .target Quinn
step
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r
    .turnin -2864,1 >>Turn in Tran'rek if you have it
    .accept 2865 >>Accept Scarab Shells
    .target Tran'rek
    *Scarab Shells: done inside Zul'Farrak. Pick it up now, finish it with a group
step
    .goto Tanaris,50.89,26.96
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r
    .turnin 82 >>Turn in Noxious Lair Investigation
    .target Alchemist Pestlezugg
step
    .goto Tanaris,50.21,27.48
    >>|cRXP_WARN_The next quests are for level 45 and up. If you're lower, do another zone of your level first|r
    .xp 45
step
    .goto Tanaris,50.21,27.48
    >>Talk to |cRXP_FRIENDLY_Senior Surveyor Fizzledowser|r
    .accept 10 >>Accept The Scrimshank Redemption
    .target Senior Surveyor Fizzledowser
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .accept 3161 >>Accept Gahz'ridian
    .target Marvon Rivetseeker
step
    .goto Tanaris,46.50,64.20
    >>Open |cRXP_PICK_Gahz'ridian|r. Loot |cRXP_LOOT_Gahz'ridian Ornament|r (Gahz'ridian)
    .complete 3161,1
step
    .goto Tanaris,55.96,71.17
    >>Open |cRXP_PICK_Scrimshank's Surveying Gear|r. Loot |cRXP_LOOT_Scrimshank's Surveying Gear|r (The Scrimshank Redemption)
    .complete 10,1
step
    .goto Tanaris,57.87,70.57
    >>Kill |cRXP_ENEMY_Hazzali Worker|r, |cRXP_ENEMY_Hazzali Wasp|r or |cRXP_ENEMY_Hazzali Sandreaver|r until you get |cRXP_LOOT_OOX-17/TN Distress Beacon|r, then use it to start the quest
    .mob Hazzali Worker
    .mob Hazzali Wasp
    .mob Hazzali Sandreaver
    .collect 8623,1,351
    .use 8623
    .accept 351 >>Accept Find OOX-17/TN!
step
    .goto Tanaris,60.23,64.72
    >>Talk to |cRXP_FRIENDLY_Homing Robot OOX-17/TN|r
    .turnin 351 >>Turn in Find OOX-17/TN!
    .accept 648 >>Accept Rescue OOX-17/TN!
    .target Homing Robot OOX-17/TN
step
    .goto Tanaris,67.06,23.16
    >>Escort OOX-17/TN to Steamwheedle Port (Rescue OOX-17/TN!)
    *Rescue OOX-17/TN!: keep it, you turn it in when you go to Oglethorpe Obnoticus in Stranglethorn Vale
    .complete 648,1
step
    .goto Tanaris,50.21,27.48
    >>Talk to |cRXP_FRIENDLY_Senior Surveyor Fizzledowser|r
    .turnin 10 >>Turn in The Scrimshank Redemption
    .accept 110 >>Accept Insect Part Analysis
    .target Senior Surveyor Fizzledowser
step
    .goto Tanaris,50.89,26.96
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r
    .turnin 110 >>Turn in Insect Part Analysis
    .accept 113 >>Accept Insect Part Analysis
    .target Alchemist Pestlezugg
step
    .goto Tanaris,50.21,27.48
    >>Talk to |cRXP_FRIENDLY_Senior Surveyor Fizzledowser|r
    .turnin 113 >>Turn in Insect Part Analysis
    .accept 32 >>Accept Rise of the Silithid
    .target Senior Surveyor Fizzledowser
    *Rise of the Silithid: keep it, you turn it in when you go to Zilzibin Drumlore in Orgrimmar
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin 3161 >>Turn in Gahz'ridian
    .target Marvon Rivetseeker
]])

-- Source: guides/horde/zones/41_45_The_Hinterlands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-45
<< Horde
#name 41-45 The Hinterlands (H)
#displayname 41-45 The Hinterlands
#next 46-50 The Hinterlands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto The Hinterlands,23.41,58.06
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Grim Message: level 39, from Nimboya in Stranglethorn Vale
    *Lines of Communication: level 44, from Oran Snakewrithe in Undercity
    *The Atal'ai Exile: from Fel'zerul in Swamp of Sorrows
    *Ripple Recovery: from Malton Droffers in Orgrimmar
    +On my way
step
    .goto The Hinterlands,23.41,58.06
    >>Place the grim message. (Grim Message)
    *Grim Message: keep it, you turn it in when you go to Nimboya in Stranglethorn Vale
    .complete 2932,1
    .use 15002
    .isOnQuest 2932
step
    .goto The Hinterlands,23.00,57.71
    >>Click |cRXP_PICK_Venom Bottle|r
    .accept 2933 >>Accept Venom Bottles
    *Venom Bottles: needed for quests in Zul'Farrak
step
    .goto Hillsbrad Foothills,61.44,19.06
    >>Talk to |cRXP_FRIENDLY_Apothecary Lydon|r
    .turnin 2933 >>Turn in Venom Bottles
    .accept 2934 >>Accept Undamaged Venom Sac
    .target Apothecary Lydon
    *Undamaged Venom Sac: needed for quests in Zul'Farrak
step
    .goto The Hinterlands,28.56,46.05
    >>Go to |cRXP_PICK_Highvale Report|r and do what the quest asks (Lines of Communication)
    >>Go to |cRXP_PICK_Highvale Notes|r and do what the quest asks (Lines of Communication)
    .complete 2995,3
    .complete 2995,2
    .isOnQuest 2995
step
    .goto The Hinterlands,31.99,46.82
    >>Go to |cRXP_PICK_Highvale Records|r and do what the quest asks (Lines of Communication)
    *Lines of Communication: keep it, you turn it in when you go to Oran Snakewrithe in Undercity
    .complete 2995,1
    .isOnQuest 2995
step
    .goto The Hinterlands,30.73,46.90
    >>Talk to |cRXP_FRIENDLY_Rin'ji|r
    .accept 2742 >>Accept Rin'ji is Trapped! (level 42)
    .target Rin'ji
step
    .goto The Hinterlands,34.58,56.33
    >>Escort Rin'ji to safety (Rin'ji is Trapped!)
    .complete 2742,1
step
    .goto The Hinterlands,34.76,68.27
    >>Kill |cRXP_ENEMY_Witherbark Broodguard|r. Loot |cRXP_LOOT_Undamaged Venom Sac|r (Undamaged Venom Sac)
    *Undamaged Venom Sac: keep it, you turn it in when you go to Apothecary Lydon in Hillsbrad Foothills
    .complete 2934,1
    .mob Witherbark Broodguard
step
    .goto The Hinterlands,33.75,75.21
    >>Talk to |cRXP_FRIENDLY_Atal'ai Exile|r
    .turnin -1429,1 >>Turn in The Atal'ai Exile if you have it
    .target Atal'ai Exile
    .isOnQuest 1429
step
    .goto The Hinterlands,33.75,75.21
    >>Talk to |cRXP_FRIENDLY_Atal'ai Exile|r
    .accept 1444 >>Accept Return to Fel'Zerul
    .target Atal'ai Exile
    *Return to Fel'Zerul: keep it, you turn it in when you go to Fel'zerul in Swamp of Sorrows
    *Return to Fel'Zerul: needed for quests in The Temple of Atal'Hakkar
    *Only if you have done The Atal'ai Exile (1429, starts in Swamp of Sorrows)
    .isQuestTurnedIn 1429
step
    .goto The Hinterlands,36.00,72.80
    >>Click |cRXP_PICK_Book|r
    .accept 81954 >>Accept Venomous Journeys
step
    .goto The Hinterlands,36.00,72.80
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Venomous Journeys|r (Venomous Journeys)
    *Venomous Journeys: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 81954,1
step
    .goto The Hinterlands,86.30,59.01
    >>Click |cRXP_PICK_Rin'ji's Secret|r
    .turnin 2742 >>Turn in Rin'ji is Trapped!
    .accept 2782 >>Accept Rin'ji's Secret (level 42)
    *Rin'ji's Secret: keep it, you turn it in when you go to Oran Snakewrithe in Undercity
step
    .goto The Hinterlands,78.80,78.25
    >>|cRXP_WARN_The next quests are for level 45 and up. If you're lower, do another zone of your level first|r
    .xp 45
step
    .goto The Hinterlands,78.80,78.25
    >>Talk to |cRXP_FRIENDLY_Mystic Yayo'jin|r
    .accept 7844 >>Accept Cannibalistic Cousins
    .target Mystic Yayo'jin
step
    .goto The Hinterlands,79.38,79.08
    >>Talk to |cRXP_FRIENDLY_Otho Moji'ko|r
    .accept 7841 >>Accept Message to the Wildhammer
    .target Otho Moji'ko
step
    .goto The Hinterlands,79.16,79.53
    >>Talk to |cRXP_FRIENDLY_Huntsman Markhor|r
    .accept 7829 >>Accept Hunt the Savages
    .accept 7828 >>Accept Stalking the Stalkers
    .accept 7830 >>Accept Avenging the Fallen
    .target Huntsman Markhor
step
    .goto The Hinterlands,77.23,80.13
    >>Talk to |cRXP_FRIENDLY_Smith Slagtree|r
    .accept 7839 >>Accept Vilebranch Hooligans
    .target Smith Slagtree
step
    .goto The Hinterlands,69.22,53.89
    >>Kill |cRXP_ENEMY_Silvermane Stalker|r (Stalking the Stalkers)
    .complete 7828,1
    .mob Silvermane Stalker
step
    .goto The Hinterlands,70.45,47.49
    >>Kill |cRXP_ENEMY_Vilebranch Scalper|r (Cannibalistic Cousins)
    .complete 7844,1
    .mob Vilebranch Scalper
step
    .goto The Hinterlands,57.40,42.60
    >>Open |cRXP_PICK_Slagtree's Lost Tools|r. Loot |cRXP_LOOT_Slagtree's Lost Tools|r (Vilebranch Hooligans)
    .complete 7839,1
step
    .goto The Hinterlands,53.60,49.20
    >>Kill |cRXP_ENEMY_Savage Owlbeast|r (Hunt the Savages)
    .complete 7829,1
    .mob Savage Owlbeast
step
    .goto The Hinterlands,52.21,49.11
    >>Kill |cRXP_ENEMY_Razorbeak Skylord|r, |cRXP_ENEMY_Savage Owlbeast|r or |cRXP_ENEMY_Green Sludge|r until you get |cRXP_LOOT_OOX-09/HL Distress Beacon|r, then use it to start the quest
    .mob Razorbeak Skylord
    .mob Savage Owlbeast
    .mob Green Sludge
    .collect 8704,1,485
    .use 8704
    .accept 485 >>Accept Find OOX-09/HL!
step
    .goto The Hinterlands,47.56,66.49
    >>Kill |cRXP_ENEMY_Vilebranch Soothsayer|r (Cannibalistic Cousins)
    .complete 7844,2
    .mob Vilebranch Soothsayer
step
    .goto The Hinterlands,39.86,50.59
    >>Kill |cRXP_ENEMY_Silvermane Howler|r (Stalking the Stalkers)
    .complete 7828,2
    .mob Silvermane Howler
step
    .goto The Hinterlands,31.83,48.34
    >>Kill |cRXP_ENEMY_Highvale Scout|r (Message to the Wildhammer)
    .complete 7841,1
    .mob Highvale Scout
step
    .goto The Hinterlands,26.71,48.59
    >>Talk to |cRXP_FRIENDLY_Gilveradin Sunchaser|r
    .turnin -650,1 >>Turn in Ripple Recovery if you have it
    .target Gilveradin Sunchaser
    .isOnQuest 650
step
    .goto The Hinterlands,26.71,48.59
    >>Talk to |cRXP_FRIENDLY_Gilveradin Sunchaser|r
    .accept 77 >>Accept A Sticky Situation
    .target Gilveradin Sunchaser
    *Only if you have done Ripple Recovery (650, starts in Orgrimmar)
    .isQuestTurnedIn 650
step
    .goto The Hinterlands,31.08,47.87
    >>Kill |cRXP_ENEMY_Highvale Marksman|r (Message to the Wildhammer)
    >>Kill |cRXP_ENEMY_Highvale Outrunner|r (Message to the Wildhammer)
    .complete 7841,4
    .complete 7841,2
    .mob Highvale Marksman
    .mob Highvale Outrunner
step
    .goto The Hinterlands,47.17,40.35
    >>Open |cRXP_PICK_Horde Supply Crate|r. Loot |cRXP_LOOT_Hinterlands Honey Ripple|r (A Sticky Situation)
    .complete 77,1
    .isOnQuest 77
step
    .goto The Hinterlands,30.80,47.61
    >>Kill |cRXP_ENEMY_Highvale Ranger|r (Message to the Wildhammer)
    .complete 7841,3
    .mob Highvale Ranger
step
    .goto The Hinterlands,26.71,48.59
    >>Talk to |cRXP_FRIENDLY_Gilveradin Sunchaser|r
    .turnin 77 >>Turn in A Sticky Situation
    .target Gilveradin Sunchaser
    .isOnQuest 77
step
    .goto The Hinterlands,26.71,48.59
    >>Talk to |cRXP_FRIENDLY_Gilveradin Sunchaser|r
    .accept 81 >>Accept Ripple Delivery
    .target Gilveradin Sunchaser
    *Ripple Delivery: keep it, you turn it in when you go to Dran Droffers in Orgrimmar
    .isQuestTurnedIn 77
step
    .goto The Hinterlands,49.35,37.66
    >>Talk to |cRXP_FRIENDLY_Homing Robot OOX-09/HL|r
    .turnin 485 >>Turn in Find OOX-09/HL!
    .accept 836 >>Accept Rescue OOX-09/HL!
    .target Homing Robot OOX-09/HL
step
    .goto The Hinterlands,79.14,61.36
    >>Escort OOX-09/HL to the shoreline beyond Overlook Cliff (Rescue OOX-09/HL!)
    *Rescue OOX-09/HL!: keep it, you turn it in when you go to Oglethorpe Obnoticus in Stranglethorn Vale
    .complete 836,1
step
    .goto The Hinterlands,79.38,79.08
    >>Talk to |cRXP_FRIENDLY_Otho Moji'ko|r
    .turnin 7841 >>Turn in Message to the Wildhammer
    .accept 7842 >>Accept Another Message to the Wildhammer
    .target Otho Moji'ko
step
    .goto The Hinterlands,78.80,78.25
    >>Talk to |cRXP_FRIENDLY_Mystic Yayo'jin|r
    .turnin 7844 >>Turn in Cannibalistic Cousins
    .target Mystic Yayo'jin
step
    .goto The Hinterlands,60.60,52.20
    >>Kill |cRXP_ENEMY_Razorbeak Skylord|r. Loot |cRXP_LOOT_Skylord Plume|r (Avenging the Fallen)
    >>Kill |cRXP_ENEMY_Razorbeak Skylord|r. Loot |cRXP_LOOT_Long Elegant Feather|r (Another Message to the Wildhammer)
    .complete 7830,1
    .complete 7842,1
    .mob Razorbeak Skylord
step
    .goto The Hinterlands,77.23,80.13
    >>Talk to |cRXP_FRIENDLY_Smith Slagtree|r
    .turnin 7839 >>Turn in Vilebranch Hooligans
    .target Smith Slagtree
step
    .goto The Hinterlands,79.16,79.53
    >>Talk to |cRXP_FRIENDLY_Huntsman Markhor|r
    .turnin 7829 >>Turn in Hunt the Savages
    .turnin 7828 >>Turn in Stalking the Stalkers
    .turnin 7830 >>Turn in Avenging the Fallen
    .target Huntsman Markhor
step
    .goto The Hinterlands,79.38,79.08
    >>Talk to |cRXP_FRIENDLY_Otho Moji'ko|r
    .turnin 7842 >>Turn in Another Message to the Wildhammer
    .target Otho Moji'ko
]])

-- Source: guides/horde/zones/41_50_Swamp_of_Sorrows.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-45
<< Horde
#name 41-50 Swamp of Sorrows (H)
#displayname 41-50 Swamp of Sorrows
#next 52-55 Swamp of Sorrows (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Swamp of Sorrows,44.70,57.21
    >>|cRXP_WARN_The quests in this guide are for level 41 and up. If you're lower, do another zone of your level first|r
    .xp 41
step
    .goto Swamp of Sorrows,44.70,57.21
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Return to Fel'Zerul: from Atal'ai Exile in The Hinterlands
    +On my way
step
    .goto Swamp of Sorrows,44.70,57.21
    >>Talk to |cRXP_FRIENDLY_Dar|r
    .accept 1430 >>Accept Fresh Meat
    .target Dar
step
    .goto Swamp of Sorrows,81.32,80.97
    >>Talk to |cRXP_FRIENDLY_Tok'Kar|r
    .accept 1422 >>Accept Threat From the Sea
    .target Tok'Kar
    *Only if you have done Lack of Surplus (699, in the 36-40 guide)
    .isQuestTurnedIn 699
step
    .goto Swamp of Sorrows,83.76,80.41
    >>Talk to |cRXP_FRIENDLY_Katar|r
    .turnin 1422 >>Turn in Threat From the Sea
    .target Katar
    .isOnQuest 1422
step
    .goto Swamp of Sorrows,83.76,80.41
    >>Talk to |cRXP_FRIENDLY_Katar|r
    .accept 1426 >>Accept Threat From the Sea
    .target Katar
    .isQuestTurnedIn 1422
step
    .goto Swamp of Sorrows,63.22,84.91
    >>Kill |cRXP_ENEMY_Marsh Flesheater|r (Threat From the Sea)
    .complete 1426,3
    .mob Marsh Flesheater
    .isOnQuest 1426
step
    .goto Swamp of Sorrows,85.93,84.97
    >>Kill |cRXP_ENEMY_Marsh Murloc|r (Threat From the Sea)
    >>Kill |cRXP_ENEMY_Marsh Inkspewer|r (Threat From the Sea)
    .complete 1426,1
    .complete 1426,2
    .mob Marsh Murloc
    .mob Marsh Inkspewer
    .isOnQuest 1426
step
    .goto Swamp of Sorrows,83.76,80.41
    >>Talk to |cRXP_FRIENDLY_Katar|r
    .turnin 1426 >>Turn in Threat From the Sea
    .target Katar
    .isOnQuest 1426
step
    .goto Swamp of Sorrows,83.76,80.41
    >>Talk to |cRXP_FRIENDLY_Katar|r
    .accept 1427 >>Accept Threat From the Sea
    .target Katar
    .isQuestTurnedIn 1426
step
    .goto Swamp of Sorrows,81.32,80.97
    >>Talk to |cRXP_FRIENDLY_Tok'Kar|r
    .turnin 1427 >>Turn in Threat From the Sea
    .target Tok'Kar
    .isOnQuest 1427
step
    .goto Swamp of Sorrows,83.76,80.41
    >>Talk to |cRXP_FRIENDLY_Katar|r
    .accept 1428 >>Accept Continued Threat
    .target Katar
    .isQuestTurnedIn 1427
step
    .goto Swamp of Sorrows,63.22,84.91
    >>Kill |cRXP_ENEMY_Marsh Flesheater|r (Continued Threat)
    >>Kill |cRXP_ENEMY_Marsh Oracle|r (Continued Threat)
    >>Kill |cRXP_ENEMY_Marsh Inkspewer|r (Continued Threat)
    .complete 1428,2
    .complete 1428,3
    .complete 1428,1
    .mob Marsh Flesheater
    .mob Marsh Oracle
    .mob Marsh Inkspewer
    .isOnQuest 1428
step
    .goto Swamp of Sorrows,83.76,80.41
    >>Talk to |cRXP_FRIENDLY_Katar|r
    .turnin 1428 >>Turn in Continued Threat
    .target Katar
    .isOnQuest 1428
step
    .goto Swamp of Sorrows,94.60,68.40
    >>Kill |cRXP_ENEMY_Monstrous Crawler|r. Loot |cRXP_LOOT_Monstrous Crawler Leg|r (Fresh Meat)
    .complete 1430,1
    .mob Monstrous Crawler
step
    .goto Swamp of Sorrows,70.00,51.00
    >>Click |cRXP_PICK_Book|r
    .accept 81947 >>Accept Sanguine Sorcery
step
    .goto Swamp of Sorrows,70.00,51.00
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Sanguine Sorcery|r (Sanguine Sorcery)
    *Sanguine Sorcery: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 81947,1
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r
    .accept 1429 >>Accept The Atal'ai Exile
    .target Fel'zerul
    *The Atal'ai Exile: keep it, you turn it in when you go to Atal'ai Exile in The Hinterlands
    *The Atal'ai Exile: needed for quests in The Temple of Atal'Hakkar
    *Only if you have done Pool of Tears (1424, in the 36-40 guide)
    .isQuestTurnedIn 1424
step
    .goto Swamp of Sorrows,44.70,57.21
    >>Talk to |cRXP_FRIENDLY_Dar|r
    .turnin 1430 >>Turn in Fresh Meat
    .target Dar
step
    .goto Swamp of Sorrows,34.29,66.14
    >>|cRXP_WARN_The next quests are for level 47 and up. If you're lower, do another zone of your level first|r
    .xp 47
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .accept 2784 >>Accept Fall From Grace
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r again (Fall From Grace)
    .complete 2784,1
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin 2784 >>Turn in Fall From Grace
    .accept 2621 >>Accept The Disgraced One
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,47.79,54.94
    >>Talk to |cRXP_FRIENDLY_Dispatch Commander Ruag|r
    .turnin -87451,1 >>Turn in Memories of Rockard if you have it
    .turnin 2621 >>Turn in The Disgraced One
    .accept 2622 >>Accept The Missing Orders
    .target Dispatch Commander Ruag
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r
    .turnin -1444,1 >>Turn in Return to Fel'Zerul if you have it
    .target Fel'zerul
    .isOnQuest 1444
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r
    .accept 1445 >>Accept The Temple of Atal'Hakkar
    .target Fel'zerul
    *The Temple of Atal'Hakkar: a quest of The Temple of Atal'Hakkar, done there or close by
    *Only if you have done Return to Fel'Zerul (1444, starts in The Hinterlands)
    .isQuestTurnedIn 1444
step
    .goto Swamp of Sorrows,80.58,47.49
    >>Kill |cRXP_ENEMY_Enthralled Atal'ai|r (elite, bring help). Loot |cRXP_LOOT_Fetish of Hakkar|r (The Temple of Atal'Hakkar)
    .complete 1445,1
    .mob Enthralled Atal'ai
    .isOnQuest 1445
step
    .goto Swamp of Sorrows,47.93,54.78
    >>Talk to |cRXP_FRIENDLY_Fel'zerul|r
    .turnin 1445 >>Turn in The Temple of Atal'Hakkar
    .target Fel'zerul
    .isOnQuest 1445
step
    .goto Swamp of Sorrows,44.97,57.37
    >>Talk to |cRXP_FRIENDLY_Bengor|r
    .turnin 2622 >>Turn in The Missing Orders
    .target Bengor
]])

-- Source: guides/horde/zones/42_45_Azshara.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-45
<< Horde
#name 42-45 Azshara (H)
#displayname 42-45 Azshara
#next 48-50 Azshara (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Azshara,20.70,62.00
    >>Click |cRXP_PICK_Book|r
    .accept 81952 >>Accept Everyday Etiquette
step
    .goto Azshara,20.70,62.00
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Everyday Etiquette|r (Everyday Etiquette)
    *Everyday Etiquette: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 81952,1
step
    .goto Azshara,11.37,78.17
    >>|cRXP_WARN_The next quests are for level 45 and up. If you're lower, do another zone of your level first|r
    .xp 45
step
    .goto Azshara,11.37,78.17
    >>Talk to |cRXP_FRIENDLY_Loh'atu|r
    .accept 5535 >>Accept Spiritual Unrest
    .accept 5536 >>Accept A Land Filled with Hatred
    .target Loh'atu
step
    .goto Azshara,19.24,60.89
    >>Kill |cRXP_ENEMY_Haldarr Felsworn|r (A Land Filled with Hatred)
    .complete 5536,3
    .mob Haldarr Felsworn
step
    .goto Azshara,21.82,52.10
    >>Talk to |cRXP_FRIENDLY_Kurll|r
    .accept 91488 >>Accept Home on the Range
    .target Kurll
step
    .goto Azshara,21.78,55.20
    >>Kill |cRXP_ENEMY_Mosshoof Runner|r. Loot |cRXP_LOOT_Mosshoof Hide|r (Home on the Range)
    .complete 91488,1
    .mob Mosshoof Runner
step
    .goto Azshara,21.82,52.10
    >>Talk to |cRXP_FRIENDLY_Kurll|r
    .turnin 91488 >>Turn in Home on the Range
    .accept 91608 >>Accept Gettin' Buzzed
    .target Kurll
step
    .goto Azshara,18.43,56.45
    >>Kill |cRXP_ENEMY_Honey Wasp|r. Loot |cRXP_LOOT_Wild Honey|r. You need |cRXP_LOOT_Pellet Gun|r for this, which the quest gives you (Gettin' Buzzed)
    .complete 91608,1
    .use 238501
    .mob Honey Wasp
step
    .goto Azshara,21.82,52.10
    >>Talk to |cRXP_FRIENDLY_Kurll|r
    .turnin 91608 >>Turn in Gettin' Buzzed
    .target Kurll
step
    .goto Azshara,20.27,62.23
    >>Kill |cRXP_ENEMY_Haldarr Trickster|r (A Land Filled with Hatred)
    >>Kill |cRXP_ENEMY_Haldarr Satyr|r (A Land Filled with Hatred)
    .complete 5536,2
    .complete 5536,1
    .mob Haldarr Trickster
    .mob Haldarr Satyr
step
    .goto Azshara,17.28,68.55
    >>Kill |cRXP_ENEMY_Highborne Lichling|r (Spiritual Unrest)
    >>Kill |cRXP_ENEMY_Highborne Apparition|r (Spiritual Unrest)
    .complete 5535,2
    .complete 5535,1
    .mob Highborne Lichling
    .mob Highborne Apparition
step
    .goto Azshara,11.37,78.17
    >>Talk to |cRXP_FRIENDLY_Loh'atu|r
    .turnin 5535 >>Turn in Spiritual Unrest
    .turnin 5536 >>Turn in A Land Filled with Hatred
    .target Loh'atu
]])

-- Source: guides/horde/zones/42_45_Searing_Gorge.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-45
<< Horde
#name 42-45 Searing Gorge (H)
#displayname 42-45 Searing Gorge
#next 46-50 Searing Gorge (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Searing Gorge,37.80,49.30
    >>Click |cRXP_PICK_Book|r
    .accept 81955 >>Accept A Mind of Metal
step
    .goto Searing Gorge,37.80,49.30
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_A Mind of Metal|r (A Mind of Metal)
    *A Mind of Metal: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 81955,1
step
    .goto Searing Gorge,40.01,48.33
    >>Kill |cRXP_ENEMY_Dark Iron Slaver|r, |cRXP_ENEMY_Dark Iron Taskmaster|r or |cRXP_ENEMY_Dark Iron Steamsmith|r (elite, bring help) until you get |cRXP_LOOT_Grimesilt Outhouse Key|r, then use it to start the quest
    .mob Dark Iron Slaver
    .mob Dark Iron Taskmaster
    .mob Dark Iron Steamsmith
    .collect 11818,1,4451
    .use 11818
    .accept 4451 >>Accept The Key to Freedom (level 43)
step
    .goto Searing Gorge,65.59,62.17
    >>Click |cRXP_PICK_Wooden Outhouse|r
    .accept 4449 >>Accept Caught! (level 43)
step
    .goto Searing Gorge,63.14,61.34
    >>Bring |cRXP_LOOT_Silk Cloth|r: from the auction house, a vendor or a profession (Caught!)
    *The arrow points to your next stop
    +Caught!: part 2 done
step
    .goto Searing Gorge,63.14,61.34
    >>Kill |cRXP_ENEMY_Dark Iron Geologist|r (Caught!)
    .complete 4449,1
    .complete 4449,2
    .mob Dark Iron Geologist
step
    .goto Searing Gorge,65.59,62.17
    >>Click |cRXP_PICK_Wooden Outhouse|r
    .turnin 4449 >>Turn in Caught!
    .turnin 4451 >>Turn in The Key to Freedom
    .accept 4450 >>Accept Ledger from Tanaris (level 43)
    *Ledger from Tanaris: also to do elsewhere: Overdue Package from Damaged Crate in Dustwallow Marsh (54, 56)
    *Ledger from Tanaris: also to do elsewhere: Goodsteel's Balanced Flameberge from Jarquia in Swamp of Sorrows (94, 60)
step
    .goto Searing Gorge,65.50,62.19
    >>Open |cRXP_PICK_Goodsteel Ledger|r. Loot |cRXP_LOOT_Goodsteel Ledger|r (Ledger from Tanaris)
    .complete 4450,1
step
    .goto Searing Gorge,68.28,45.59
    >>Kill |cRXP_ENEMY_Glassweb Spider|r. Loot |cRXP_LOOT_Solid Crystal Leg Shaft|r (Ledger from Tanaris)
    *Ledger from Tanaris: keep it, you turn it in when you go to Krinkle Goodsteel in Tanaris
    .complete 4450,2
    .mob Glassweb Spider
step
    .goto Searing Gorge,37.65,26.47
    >>|cRXP_WARN_The next quests are for level 45 and up. If you're lower, do another zone of your level first|r
    .xp 45
step
    .goto Searing Gorge,37.65,26.47
    >>Click |cRXP_PICK_Wanted/Missing/Lost & Found|r
    .accept 7728 >>Accept STOLEN: Smithing Tuyere and Lookout's Spyglass
    .accept 7729 >>Accept JOB OPPORTUNITY: Culling the Competition
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3441 >>Accept Divine Retribution
    .target Velarok Windblade
    *Divine Retribution: needed for quests in Blackrock Depths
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
    *The Flawless Flame: needed for quests in Blackrock Depths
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
    *Forging the Shaft: needed for quests in Blackrock Depths
step
    .goto Searing Gorge,32.63,55.52
    >>Kill |cRXP_ENEMY_Dark Iron Lookout|r. Loot |cRXP_LOOT_Lookout's Spyglass|r (STOLEN: Smithing Tuyere and Lookout's Spyglass)
    .complete 7728,2
    .mob Dark Iron Lookout
step
    .goto Searing Gorge,40.01,48.33
    >>Kill |cRXP_ENEMY_Dark Iron Steamsmith|r. Loot |cRXP_LOOT_Smithing Tuyere|r (STOLEN: Smithing Tuyere and Lookout's Spyglass)
    >>Kill |cRXP_ENEMY_Dark Iron Taskmaster|r (JOB OPPORTUNITY: Culling the Competition)
    >>Kill |cRXP_ENEMY_Dark Iron Slaver|r (JOB OPPORTUNITY: Culling the Competition)
    >>Kill |cRXP_ENEMY_Slave Worker|r, |cRXP_ENEMY_Dark Iron Slaver|r or |cRXP_ENEMY_Dark Iron Taskmaster|r. Loot |cRXP_LOOT_Thorium Plated Dagger|r (Forging the Shaft)
    .complete 7728,1
    .complete 7729,1
    .complete 7729,2
    .complete 3443,1
    .mob Dark Iron Steamsmith
    .mob Dark Iron Taskmaster
    .mob Dark Iron Slaver
    .mob Slave Worker
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin 3443 >>Turn in Forging the Shaft
    .target Velarok Windblade
step
    .goto Searing Gorge,38.97,27.51
    >>Talk to |cRXP_FRIENDLY_Taskmaster Scrange|r
    .turnin 7729 >>Turn in JOB OPPORTUNITY: Culling the Competition
    .turnin 7728 >>Turn in STOLEN: Smithing Tuyere and Lookout's Spyglass
    .target Taskmaster Scrange
]])

-- Source: guides/horde/zones/42_50_Blasted_Lands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-45
<< Horde
#name 42-50 Blasted Lands (H)
#displayname 42-50 Blasted Lands
#next 51-60 Blasted Lands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Blasted Lands,55.40,32.20
    >>Click |cRXP_PICK_Book|r
    .accept 81956 >>Accept Conjurer's Codex
step
    .goto Blasted Lands,55.40,32.20
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Conjurer's Codex|r (Conjurer's Codex)
    *Conjurer's Codex: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 81956,1
step
    .goto Blasted Lands,50.64,14.30
    >>|cRXP_WARN_The next quests are for level 47 and up. If you're lower, do another zone of your level first|r
    .xp 47
step
    .goto Blasted Lands,50.64,14.30
    >>Talk to |cRXP_FRIENDLY_Bloodmage Lynnore|r
    .accept 2601 >>Accept The Basilisk's Bite
    .accept 2603 >>Accept Vulture's Vigor
    .target Bloodmage Lynnore
step
    .goto Blasted Lands,50.55,14.20
    >>Talk to |cRXP_FRIENDLY_Bloodmage Drazial|r
    .accept 2581 >>Accept Snickerfang Jowls
    .accept 2583 >>Accept A Boar's Vitality
    .accept 2585 >>Accept The Decisive Striker
    .target Bloodmage Drazial
step
    .goto Blasted Lands,46.80,19.40
    >>Kill |cRXP_ENEMY_Black Slayer|r. Loot |cRXP_LOOT_Vulture Gizzard|r (The Decisive Striker, The Basilisk's Bite, Vulture's Vigor)
    >>Kill |cRXP_ENEMY_Scorpok Stinger|r. Loot |cRXP_LOOT_Scorpok Pincer|r (Snickerfang Jowls, A Boar's Vitality)
    .complete 2585,2
    .complete 2601,2
    .complete 2603,1
    .complete 2581,3
    .complete 2583,2
    .mob Black Slayer
    .mob Scorpok Stinger
step
    .goto Blasted Lands,46.60,20.60
    >>Kill |cRXP_ENEMY_Scorpok Stinger|r. Loot |cRXP_LOOT_Scorpok Pincer|r (The Decisive Striker)
    >>Kill |cRXP_ENEMY_Deatheye|r. Loot |cRXP_LOOT_Basilisk Brain|r (A Boar's Vitality, The Basilisk's Bite)
    .complete 2585,1
    .complete 2583,3
    .complete 2601,1
    .mob Scorpok Stinger
    .mob Deatheye
step
    .goto Blasted Lands,50.22,36.86
    >>Kill |cRXP_ENEMY_Snickerfang Hyena|r or |cRXP_ENEMY_Ravage|r. Loot |cRXP_LOOT_Snickerfang Jowl|r (Snickerfang Jowls, Vulture's Vigor)
    >>Kill |cRXP_ENEMY_Helboar|r. Loot |cRXP_LOOT_Blasted Boar Lung|r (Snickerfang Jowls, A Boar's Vitality, The Decisive Striker)
    .complete 2581,1
    .complete 2603,2
    .complete 2581,2
    .complete 2583,1
    .complete 2585,3
    .mob Snickerfang Hyena
    .mob Ravage
    .mob Helboar
step
    .goto Blasted Lands,50.64,14.30
    >>Talk to |cRXP_FRIENDLY_Bloodmage Lynnore|r
    .turnin 2601 >>Turn in The Basilisk's Bite
    .turnin 2603 >>Turn in Vulture's Vigor
    .target Bloodmage Lynnore
step
    .goto Blasted Lands,50.55,14.20
    >>Talk to |cRXP_FRIENDLY_Bloodmage Drazial|r
    .turnin 2581 >>Turn in Snickerfang Jowls
    .turnin 2583 >>Turn in A Boar's Vitality
    .turnin 2585 >>Turn in The Decisive Striker
    .target Bloodmage Drazial
]])

-- Source: guides/horde/zones/44_50_Desolace.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-45
<< Horde
#name 44-50 Desolace (H)
#displayname 44-50 Desolace
#next 51-55 Winterspring (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Desolace,62.20,39.63
    >>|cRXP_WARN_The quests in this guide are for level 44 and up. If you're lower, do another zone of your level first|r
    .xp 44
step
    .goto Desolace,62.20,39.63
    >>Talk to |cRXP_FRIENDLY_Willow|r
    .accept 7028 >>Accept Twisted Evils
    .target Willow
    *Twisted Evils: a quest of Maraudon, done there or close by
step
    .goto Desolace,31.90,63.80
    >>Talk to |cRXP_FRIENDLY_Cavindra|r
    .accept 7044 >>Accept Legends of Maraudon
    .target Cavindra
    *Legends of Maraudon: keep it, you turn it in when you go to Celebras the Redeemed in Maraudon
    *Legends of Maraudon: done inside Maraudon. Pick it up now, finish it with a group
step
    .goto Desolace,29.66,60.48
    >>Kill |cRXP_ENEMY_The Nameless Prophet|r, |cRXP_ENEMY_Cursed Centaur|r or |cRXP_ENEMY_Spirit of Gelk|r (elite, bring help). Loot |cRXP_LOOT_Theradric Crystal Carving|r (Twisted Evils)
    .complete 7028,1
    .mob The Nameless Prophet
    .mob Cursed Centaur
    .mob Spirit of Gelk
step
    .goto Desolace,23.22,70.33
    >>Talk to |cRXP_FRIENDLY_Vark Battlescar|r
    .accept 7029 >>Accept Vyletongue Corruption
    .target Vark Battlescar
    *Vyletongue Corruption: done inside Maraudon. Pick it up now, finish it with a group
step
    .goto Desolace,26.87,77.67
    >>Talk to |cRXP_FRIENDLY_Selendra|r
    .accept 7064 >>Accept Corruption of Earth and Seed (level 45)
    .target Selendra
    *Corruption of Earth and Seed: done inside Maraudon. Pick it up now, finish it with a group
step
    .goto Desolace,50.42,86.65
    >>Talk to |cRXP_FRIENDLY_Centaur Pariah|r
    .accept 7067 >>Accept The Pariah's Instructions
    .target Centaur Pariah
    *The Pariah's Instructions: done inside Maraudon. Pick it up now, finish it with a group
step
    .goto Desolace,62.20,39.63
    >>Talk to |cRXP_FRIENDLY_Willow|r
    .turnin 7028 >>Turn in Twisted Evils
    .target Willow
]])

-- Source: guides/horde/zones/45_50_Felwood.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-45
<< Horde
#name 45-50 Felwood (H)
#displayname 45-50 Felwood
#next 51-60 Felwood (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Felwood,50.93,85.01
    >>Talk to |cRXP_FRIENDLY_Grazle|r
    .accept 8460 >>Accept Timbermaw Ally
    .target Grazle
step
    .goto Felwood,47.68,88.76
    >>Kill |cRXP_ENEMY_Deadwood Gardener|r (Timbermaw Ally)
    >>Kill |cRXP_ENEMY_Deadwood Pathfinder|r (Timbermaw Ally)
    .complete 8460,3
    .complete 8460,2
    .mob Deadwood Gardener
    .mob Deadwood Pathfinder
step
    .goto Felwood,48.39,91.40
    >>Kill |cRXP_ENEMY_Deadwood Warrior|r (Timbermaw Ally)
    .complete 8460,1
    .mob Deadwood Warrior
step
    .goto Felwood,50.93,85.01
    >>Talk to |cRXP_FRIENDLY_Grazle|r
    .turnin 8460 >>Turn in Timbermaw Ally
    .target Grazle
step
    .goto Felwood,51.21,82.11
    >>|cRXP_WARN_The next quests are for level 48 and up. If you're lower, do another zone of your level first|r
    .xp 48
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .accept 5155 >>Accept Forces of Jaedenar
    .target Greta Mosshoof
step
    .goto Felwood,37.72,61.33
    >>Kill |cRXP_ENEMY_Jaedenar Cultist|r (Forces of Jaedenar)
    >>Kill |cRXP_ENEMY_Jaedenar Guardian|r (Forces of Jaedenar)
    >>Kill |cRXP_ENEMY_Jaedenar Adept|r (Forces of Jaedenar)
    .complete 5155,4
    .complete 5155,2
    .complete 5155,3
    .mob Jaedenar Cultist
    .mob Jaedenar Guardian
    .mob Jaedenar Adept
step
    .goto Felwood,34.80,52.73
    >>Talk to |cRXP_FRIENDLY_Dreka'Sur|r
    .accept 6162 >>Accept A Husband's Last Battle
    .target Dreka'Sur
step
    .goto Felwood,36.46,61.85
    >>Kill |cRXP_ENEMY_Jaedenar Hound|r (Forces of Jaedenar)
    .complete 5155,1
    .mob Jaedenar Hound
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5155 >>Turn in Forces of Jaedenar
    .accept 5157 >>Accept Collection of the Corrupt Water
    .target Greta Mosshoof
step
    .goto Felwood,48.23,94.28
    >>Kill |cRXP_ENEMY_Overlord Ror|r. Loot |cRXP_LOOT_Overlord Ror's Claw|r (A Husband's Last Battle)
    .complete 6162,1
    .mob Overlord Ror
step
    .goto Felwood,35.17,59.79
    >>Open |cRXP_PICK_Corrupt Jaedenar Moonwell|r. Loot |cRXP_LOOT_Corrupt Moonwell Water|r. You need |cRXP_LOOT_Empty Canteen|r for this, which the quest gives you (Collection of the Corrupt Water)
    .complete 5157,1
    .use 12922
step
    .goto Felwood,34.80,52.73
    >>Talk to |cRXP_FRIENDLY_Dreka'Sur|r
    .turnin 6162 >>Turn in A Husband's Last Battle
    .target Dreka'Sur
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5157 >>Turn in Collection of the Corrupt Water
    .accept 5158 >>Accept Seeking Spiritual Aid
    .target Greta Mosshoof
    *Seeking Spiritual Aid: keep it, you turn it in when you go to Islen Waterseer in The Barrens
]])

-- Source: guides/horde/zones/46_50_Searing_Gorge.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 46-50 Searing Gorge (H)
#displayname 46-50 Searing Gorge
#next 49-50 Burning Steppes (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Searing Gorge,39.06,38.99
    >>|cRXP_WARN_The quests in this guide are for level 46 and up. If you're lower, do another zone of your level first|r
    .xp 46
step
    .goto Searing Gorge,39.06,38.99
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Disharmony of Flame: level 49, from Thunderheart in Badlands
    +On my way
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3452 >>Accept The Flame's Casing
    .target Velarok Windblade
    *The Flame's Casing: needed for quests in Blackrock Depths
    *Only if you have done Forging the Shaft (3443, in the 42-45 guide)
    .isQuestTurnedIn 3443
step
    .goto Searing Gorge,14.55,36.39
    >>Click |cRXP_PICK_Weathered Etching|r
    .accept 81900 >>Accept The Burning Beast
    *The Burning Beast: keep it, you turn it in when you go to Bloodmage Lynnore in Blasted Lands
step
    .goto Searing Gorge,26.08,26.13
    >>Kill |cRXP_ENEMY_Twilight Fire Guard|r, |cRXP_ENEMY_Twilight Geomancer|r or |cRXP_ENEMY_Twilight Dark Shaman|r (elite, bring help). Loot |cRXP_LOOT_Symbol of Ragnaros|r (The Flame's Casing)
    .complete 3452,1
    .mob Twilight Fire Guard
    .mob Twilight Geomancer
    .mob Twilight Dark Shaman
    .isOnQuest 3452
step
    .goto Searing Gorge,37.65,26.47
    >>Click |cRXP_PICK_Wanted/Missing/Lost & Found|r
    .accept 7701 >>Accept WANTED: Overseer Maltorius
step
    .goto Searing Gorge,38.58,27.81
    >>Talk to |cRXP_FRIENDLY_Hansel Heavyhands|r
    .accept 7724 >>Accept Fiery Menace!
    .accept 7723 >>Accept Curse These Fat Fingers
    .accept 7727 >>Accept Incendosaurs? Whateverosaur is More Like It
    .target Hansel Heavyhands
step
    .goto Searing Gorge,38.80,28.51
    >>Talk to |cRXP_FRIENDLY_Master Smith Burninate|r
    .accept 7722 >>Accept What the Flux?
    .target Master Smith Burninate
step
    .goto Searing Gorge,40.45,35.74
    >>Open |cRXP_PICK_Secret Plans: Fiery Flux|r. Loot |cRXP_LOOT_Secret Plans: Fiery Flux|r (What the Flux?)
    >>Kill |cRXP_ENEMY_Overseer Maltorius|r (elite, bring help). Loot |cRXP_LOOT_Head of Overseer Maltorius|r (WANTED: Overseer Maltorius)
    .complete 7722,1
    .complete 7701,1
    .mob Overseer Maltorius
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin 3452 >>Turn in The Flame's Casing
    .target Velarok Windblade
    .isOnQuest 3452
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3453 >>Accept The Torch of Retribution
    .target Velarok Windblade
    *The Torch of Retribution: needed for quests in Blackrock Depths
    .isQuestTurnedIn 3452
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r again (The Torch of Retribution)
    .complete 3453,1
    .target Velarok Windblade
    .isOnQuest 3453
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin 3453 >>Turn in The Torch of Retribution
    .target Velarok Windblade
    .isOnQuest 3453
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3454 >>Accept The Torch of Retribution
    .target Velarok Windblade
    *The Torch of Retribution: needed for quests in Blackrock Depths
    .isQuestTurnedIn 3453
step
    .goto Searing Gorge,39.06,39.07
    >>Click |cRXP_PICK_Torch of Retribution|r
    .turnin 3454 >>Turn in The Torch of Retribution
    .isOnQuest 3454
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3462 >>Accept Squire Maltrake
    .target Velarok Windblade
    *Squire Maltrake: needed for quests in Blackrock Depths
    .isQuestTurnedIn 3454
step
    .goto Searing Gorge,39.17,39.00
    >>Talk to |cRXP_FRIENDLY_Squire Maltrake|r
    .turnin 3462 >>Turn in Squire Maltrake
    .target Squire Maltrake
    .isOnQuest 3462
step
    .goto Searing Gorge,39.17,39.00
    >>Talk to |cRXP_FRIENDLY_Squire Maltrake|r
    .accept 3463 >>Accept Set Them Ablaze!
    .target Squire Maltrake
    *Set Them Ablaze!: needed for quests in Blackrock Depths
    .isQuestTurnedIn 3462
step
    .goto Searing Gorge,43.26,44.02
    >>Kill |cRXP_ENEMY_Heavy War Golem|r (Curse These Fat Fingers)
    .complete 7723,1
    .mob Heavy War Golem
step
    .goto Searing Gorge,33.30,54.48
    >>Go to |cRXP_PICK_Sentry Brazier|r and do what the quest asks (Set Them Ablaze!)
    .complete 3463,4
    .use 10515
    .isOnQuest 3463
step
    .goto Searing Gorge,35.67,60.68
    >>Go to |cRXP_PICK_Sentry Brazier|r and do what the quest asks (Set Them Ablaze!)
    .complete 3463,1
    .use 10515
    .isOnQuest 3463
step
    .goto Searing Gorge,27.91,66.88
    >>Kill |cRXP_ENEMY_Searing Lava Spider|r (Fiery Menace!)
    .complete 7724,1
    .mob Searing Lava Spider
step
    .goto Searing Gorge,34.80,85.30
    >>Kill |cRXP_ENEMY_Overmaster Pyron|r (elite, bring help) (Disharmony of Flame)
    .complete 3906,1
    .mob Overmaster Pyron
    .isOnQuest 3906
step
    .goto Searing Gorge,44.03,60.91
    >>Go to |cRXP_PICK_Sentry Brazier|r and do what the quest asks (Set Them Ablaze!)
    .complete 3463,2
    .use 10515
    .isOnQuest 3463
step
    .goto Searing Gorge,50.07,54.74
    >>Go to |cRXP_PICK_Sentry Brazier|r and do what the quest asks (Set Them Ablaze!)
    .complete 3463,3
    .use 10515
    .isOnQuest 3463
step
    .goto Badlands,3.33,48.26
    >>Talk to |cRXP_FRIENDLY_Thunderheart|r
    .turnin 3906 >>Turn in Disharmony of Flame
    .target Thunderheart
    .isOnQuest 3906
step
    .goto Badlands,2.90,47.76
    >>Talk to |cRXP_FRIENDLY_Shadowmage Vivian Lagrave|r
    .accept 7201 >>Accept The Last Element (level 48)
    .target Shadowmage Vivian Lagrave
    *The Last Element: a quest of Blackrock Depths, done there or close by
    .isQuestTurnedIn 3906
step
    .goto Searing Gorge,48.46,26.48
    >>Kill |cRXP_ENEMY_Incendosaur|r (Incendosaurs? Whateverosaur is More Like It)
    .complete 7727,1
    .mob Incendosaur
step
    .goto Searing Gorge,37.74,26.56
    >>Talk to |cRXP_FRIENDLY_Lookout Captain Lolo Longstriker|r
    .turnin 7701 >>Turn in WANTED: Overseer Maltorius
    .target Lookout Captain Lolo Longstriker
step
    .goto Searing Gorge,38.58,27.81
    >>Talk to |cRXP_FRIENDLY_Hansel Heavyhands|r
    .turnin 7727 >>Turn in Incendosaurs? Whateverosaur is More Like It
    .turnin 7723 >>Turn in Curse These Fat Fingers
    .turnin 7724 >>Turn in Fiery Menace!
    .target Hansel Heavyhands
step
    .goto Searing Gorge,38.80,28.51
    >>Talk to |cRXP_FRIENDLY_Master Smith Burninate|r
    .turnin 7722 >>Turn in What the Flux?
    .target Master Smith Burninate
step
    .goto Searing Gorge,39.17,39.00
    >>Talk to |cRXP_FRIENDLY_Squire Maltrake|r
    .turnin 3463 >>Turn in Set Them Ablaze!
    .target Squire Maltrake
    .isOnQuest 3463
step
    .goto Searing Gorge,38.85,38.99
    >>Click |cRXP_PICK_Hoard of the Black Dragonflight|r
    .accept 3481 >>Accept Trinkets...
    *Trinkets...: needed for quests in Blackrock Depths
    .isQuestTurnedIn 3463
step
    .goto Searing Gorge,38.85,38.99
    >>Click |cRXP_PICK_Hoard of the Black Dragonflight|r
    .turnin 3481 >>Turn in Trinkets...
    .isOnQuest 3481
step
    .goto Searing Gorge,34.80,85.30
    >>Kill |cRXP_ENEMY_Overmaster Pyron|r (elite, bring help). Loot |cRXP_LOOT_Essence of the Elements|r (The Last Element)
    *The Last Element: keep it, you turn it in when you go to Shadowmage Vivian Lagrave in Badlands
    .complete 7201,1
    .mob Overmaster Pyron
    .isOnQuest 7201
]])

-- Source: guides/horde/zones/46_50_Tanaris.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 46-50 Tanaris (H)
#displayname 46-50 Tanaris
#next 51-60 Tanaris (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Tanaris,53.82,29.07
    >>|cRXP_WARN_The quests in this guide are for level 46 and up. If you're lower, do another zone of your level first|r
    .xp 46
step
    .goto Tanaris,53.82,29.07
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Meet at the Grave: level 49, from Donova Snowden in Winterspring
    *Seeing What Happens: from Nara Wildmane in Thunder Bluff
    *The Sunken Temple: from Witch Doctor Uzer'i in Feralas
    *March of the Silithid: from Zilzibin Drumlore in Orgrimmar
    +On my way
step
    .goto Tanaris,53.82,29.07
    >>Videre Elixir Used at Gravestone (Meet at the Grave)
    .complete 3912,1
    .use 11136
    .isOnQuest 3912
step
    .goto Tanaris,52.82,27.40
    >>Talk to |cRXP_FRIENDLY_Andi Lynn|r
    .accept 5863 >>Accept The Dunemaul Compound
    .target Andi Lynn
step
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r
    .accept 3362 >>Accept Thistleshrub Valley
    .target Tran'rek
step
    .goto Tanaris,51.81,28.66
    >>Talk to |cRXP_FRIENDLY_Marin Noggenfogger|r
    .accept 2605 >>Accept The Thirsty Goblin
    .target Marin Noggenfogger
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin -3380,1 >>Turn in The Sunken Temple if you have it
    .target Marvon Rivetseeker
    .isOnQuest 3380
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .accept 3444 >>Accept The Stone Circle
    .target Marvon Rivetseeker
    *The Stone Circle: needed for quests in The Temple of Atal'Hakkar
    *Only if you have done The Sunken Temple (3380, starts in Feralas)
    .isQuestTurnedIn 3380
step
    .goto Tanaris,41.09,52.19
    >>Kill |cRXP_ENEMY_Dunemaul Brute|r (The Dunemaul Compound)
    .complete 5863,1
    .mob Dunemaul Brute
step
    .goto Tanaris,38.53,54.74
    >>Kill |cRXP_ENEMY_Dunemaul Enforcer|r (The Dunemaul Compound)
    .complete 5863,2
    .mob Dunemaul Enforcer
step
    .goto Tanaris,29.65,66.40
    >>Kill |cRXP_ENEMY_Gnarled Thistleshrub|r (Thistleshrub Valley)
    >>Kill |cRXP_ENEMY_Thistleshrub Dew Collector|r. Loot |cRXP_LOOT_Laden Dew Gland|r (The Thirsty Goblin)
    >>Kill |cRXP_ENEMY_Thistleshrub Rootshaper|r (Thistleshrub Valley)
    .complete 3362,1
    .complete 2605,1
    .complete 3362,2
    .mob Gnarled Thistleshrub
    .mob Thistleshrub Dew Collector
    .mob Thistleshrub Rootshaper
step
    .goto Tanaris,29.48,60.51
    >>Talk to |cRXP_FRIENDLY_Tooga|r
    .accept 97540 >>Accept Oasis
    .turnin 97540 >>Turn in Oasis
    .accept 1560 >>Accept Tooga's Quest
    .target Tooga
step
    .goto Tanaris,66.58,25.67
    >>Talk to |cRXP_FRIENDLY_Torta|r or do what the quest asks there (Tooga's Quest)
    .complete 1560,1
    .target Torta
step
    .goto Tanaris,66.58,25.67
    >>Talk to |cRXP_FRIENDLY_Torta|r
    .turnin 1560 >>Turn in Tooga's Quest
    .target Torta
step
    .goto Tanaris,53.92,23.33
    >>Talk to |cRXP_FRIENDLY_Gaeriyan|r
    .turnin 3912 >>Turn in Meet at the Grave
    .target Gaeriyan
    .isOnQuest 3912
step
    .goto Tanaris,53.92,23.33
    >>Talk to |cRXP_FRIENDLY_Gaeriyan|r
    .accept 3913 >>Accept A Grave Situation (level 47)
    .target Gaeriyan
    .isQuestTurnedIn 3912
step
    .goto Tanaris,51.81,28.66
    >>Talk to |cRXP_FRIENDLY_Marin Noggenfogger|r
    .turnin 2605 >>Turn in The Thirsty Goblin
    .accept 2606 >>Accept In Good Taste
    .target Marin Noggenfogger
step
    .goto Tanaris,51.06,26.87
    >>Talk to |cRXP_FRIENDLY_Sprinkle|r
    .turnin 2606 >>Turn in In Good Taste
    .accept 2641 >>Accept Sprinkle's Secret Ingredient
    .target Sprinkle
step
    .goto The Barrens,62.50,38.54
    >>Open |cRXP_PICK_Marvon's Chest|r. Loot |cRXP_LOOT_Stone Circle|r (The Stone Circle)
    .complete 3444,1
    .isOnQuest 3444
step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto The Hinterlands,41.01,59.79
    >>Open |cRXP_PICK_Violet Tragan|r. Loot |cRXP_LOOT_Violet Tragan|r (Sprinkle's Secret Ingredient)
    .complete 2641,1
step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Tanaris,37.63,81.40
    >>Click |cRXP_PICK_Uldum Pedestal|r
    .turnin -2966,1 >>Turn in Seeing What Happens if you have it
    .isOnQuest 2966
step
    .goto Tanaris,37.60,81.40
    >>Talk to |cRXP_FRIENDLY_Stone Watcher of Norgannon|r
    .accept 2954 >>Accept The Stone Watcher
    .target Stone Watcher of Norgannon
    *Only if you have done Seeing What Happens (2966, starts in Thunder Bluff)
    .isQuestTurnedIn 2966
step
    .goto Tanaris,37.60,81.40
    >>Talk to |cRXP_FRIENDLY_Stone Watcher of Norgannon|r again (The Stone Watcher)
    .complete 2954,1
    .target Stone Watcher of Norgannon
    .isOnQuest 2954
step
    .goto Tanaris,37.63,81.40
    >>Click |cRXP_PICK_Uldum Pedestal|r
    .turnin 2954 >>Turn in The Stone Watcher
    .isOnQuest 2954
step
    .goto Tanaris,37.63,81.40
    >>Click |cRXP_PICK_Uldum Pedestal|r
    .accept 2967 >>Accept Return to Thunder Bluff
    *Return to Thunder Bluff: keep it, you turn it in when you go to Nara Wildmane in Thunder Bluff
    .isQuestTurnedIn 2954
step
    .goto Tanaris,41.50,57.81
    >>Kill |cRXP_ENEMY_Gor'marok the Ravager|r (The Dunemaul Compound)
    .complete 5863,3
    .mob Gor'marok the Ravager
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin 3444 >>Turn in The Stone Circle
    .target Marvon Rivetseeker
    .isOnQuest 3444
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .accept 3446 >>Accept Into the Depths
    .target Marvon Rivetseeker
    *Into the Depths: keep it, you turn it in when you go to Altar of Hakkar in The Temple of Atal'Hakkar
    *Into the Depths: done inside The Temple of Atal'Hakkar. Pick it up now, finish it with a group
    .isQuestTurnedIn 3444
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .accept 3447 >>Accept Secret of the Circle
    .target Marvon Rivetseeker
    *Secret of the Circle: keep it, you turn it in when you go to Idol of Hakkar in The Temple of Atal'Hakkar
    *Secret of the Circle: done inside The Temple of Atal'Hakkar. Pick it up now, finish it with a group
    .isQuestTurnedIn 3444
step
    .goto Tanaris,53.81,29.06
    >>Click |cRXP_PICK_A Conspicuous Gravestone|r
    .turnin 3913 >>Turn in A Grave Situation
    .isOnQuest 3913
step
    .goto Tanaris,53.81,29.06
    >>Click |cRXP_PICK_A Conspicuous Gravestone|r
    .accept 3914 >>Accept Linken's Sword (level 47)
    *Linken's Sword: keep it, you turn it in when you go to Linken in Un'Goro Crater
    .isQuestTurnedIn 3913
step
    .goto Tanaris,52.82,27.40
    >>Talk to |cRXP_FRIENDLY_Andi Lynn|r
    .turnin 5863 >>Turn in The Dunemaul Compound
    .target Andi Lynn
step
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r
    .turnin 3362 >>Turn in Thistleshrub Valley
    .target Tran'rek
step
    .goto Tanaris,51.06,26.87
    >>Talk to |cRXP_FRIENDLY_Sprinkle|r
    .turnin 2641 >>Turn in Sprinkle's Secret Ingredient
    .accept 2661 >>Accept Delivery for Marin
    .target Sprinkle
step
    .goto Tanaris,51.81,28.66
    >>Talk to |cRXP_FRIENDLY_Marin Noggenfogger|r
    .turnin 2661 >>Turn in Delivery for Marin
    .accept 2662 >>Accept Noggenfogger Elixir
    .turnin 2662 >>Turn in Noggenfogger Elixir
    .target Marin Noggenfogger
step
    .goto Tanaris,50.89,26.96
    >>|cRXP_WARN_The next quests are for level 50 and up. If you're lower, do another zone of your level first|r
    .xp 50
step
    .goto Tanaris,50.89,26.96
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r
    .turnin -4494,1 >>Turn in March of the Silithid if you have it
    .target Alchemist Pestlezugg
    .isOnQuest 4494
step
    .goto Tanaris,50.89,26.96
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r
    .accept 4496 >>Accept Bungle in the Jungle
    .target Alchemist Pestlezugg
    *Only if you have done March of the Silithid (4494, starts in Orgrimmar)
    .isQuestTurnedIn 4494
step
    .goto Un'Goro Crater,48.39,82.02
    >>Kill |cRXP_ENEMY_Gorishi Worker|r, |cRXP_ENEMY_Gorishi Reaver|r or |cRXP_ENEMY_Gorishi Tunneler|r. Loot |cRXP_LOOT_Gorishi Scent Gland|r (Bungle in the Jungle)
    .complete 4496,1
    .mob Gorishi Worker
    .mob Gorishi Reaver
    .mob Gorishi Tunneler
    .isOnQuest 4496
step
    .goto Un'Goro Crater,52.83,55.91
    >>Open |cRXP_PICK_Un'Goro Dirt Pile|r. Loot |cRXP_LOOT_Un'Goro Soil|r (Bungle in the Jungle)
    .complete 4496,2
    .isOnQuest 4496
step
    .goto Tanaris,50.89,26.96
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r
    .turnin 4496 >>Turn in Bungle in the Jungle
    .target Alchemist Pestlezugg
    .isOnQuest 4496
step
    .goto Tanaris,67.04,24.01
    >>Talk to |cRXP_FRIENDLY_Yorba Screwspigot|r
    .accept 4324 >>Accept Yuka Screwspigot
    .target Yorba Screwspigot
    *Yuka Screwspigot: keep it, you turn it in when you go to Yuka Screwspigot in Burning Steppes
    *Yuka Screwspigot: a quest of Blackrock Depths, done there or close by
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin -4787,1 >>Turn in The Ancient Egg if you have it
    .target Yeh'kinya
    .isOnQuest 4787
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .accept 3528 >>Accept The God Hakkar
    .target Yeh'kinya
    *The God Hakkar: done inside The Temple of Atal'Hakkar. Pick it up now, finish it with a group
    *Only if you have done The Ancient Egg (4787, done in The Hinterlands)
    .isQuestTurnedIn 4787
]])

-- Source: guides/horde/zones/46_50_The_Hinterlands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 46-50 The Hinterlands (H)
#displayname 46-50 The Hinterlands
#next 50-55 Western Plaguelands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto The Hinterlands,80.33,81.54
    >>|cRXP_WARN_The quests in this guide are for level 46 and up. If you're lower, do another zone of your level first|r
    .xp 46
step
    .goto The Hinterlands,80.33,81.54
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Ancient Egg: level 47, from Yeh'kinya in Tanaris
    *Summoning Shadra: level 52, from Master Gadrin in Durotar
    +On my way
step
    .goto The Hinterlands,80.33,81.54
    >>Talk to |cRXP_FRIENDLY_Katoom the Angler|r
    .accept 7815 >>Accept Snapjaws, Mon!
    .target Katoom the Angler
step
    .goto The Hinterlands,79.16,79.53
    >>Talk to |cRXP_FRIENDLY_Huntsman Markhor|r
    .accept 7849 >>Accept Separation Anxiety
    .target Huntsman Markhor
step
    .goto The Hinterlands,79.08,78.99
    >>Click |cRXP_PICK_Call to Arms!|r
    .accept 7862 >>Accept Job Opening: Guard Captain of Revantusk Village
    .accept 7861 >>Accept WANTED: Vile Priestess Hexx and Her Minions
step
    .goto The Hinterlands,77.95,77.83
    >>Talk to |cRXP_FRIENDLY_Qujo|r
    .accept 98203 >>Accept Witch Doctor Ti'ik
    .target Qujo
step
    .goto The Hinterlands,80.68,61.84
    >>Kill |cRXP_ENEMY_Saltwater Snapjaw|r (Snapjaws, Mon!)
    .complete 7815,1
    .mob Saltwater Snapjaw
step
    .goto The Hinterlands,79.38,79.08
    >>Talk to |cRXP_FRIENDLY_Otho Moji'ko|r
    .accept 7843 >>Accept The Final Message to the Wildhammer
    .target Otho Moji'ko
    *Only if you have done Another Message to the Wildhammer (7842, in the 41-45 guide)
    .isQuestTurnedIn 7842
step
    .goto The Hinterlands,80.33,81.54
    >>Talk to |cRXP_FRIENDLY_Katoom the Angler|r
    .turnin 7815 >>Turn in Snapjaws, Mon!
    .accept 7816 >>Accept Gammerita, Mon!
    .target Katoom the Angler
step
    .goto The Hinterlands,78.20,81.18
    >>Talk to |cRXP_FRIENDLY_Primal Torntusk|r
    .accept 7845 >>Accept Kidnapped Elder Torntusk!
    .accept 7850 >>Accept Dark Vessels
    .target Primal Torntusk
step
    .goto The Hinterlands,78.14,81.38
    >>Talk to |cRXP_FRIENDLY_Lard|r
    .accept 7840 >>Accept Lard Lost His Lunch
    .target Lard
step
    .goto The Hinterlands,65.89,80.40
    >>Kill |cRXP_ENEMY_Vilebranch Blood Drinker|r (elite, bring help) (Job Opening: Guard Captain of Revantusk Village)
    .complete 7862,3
    .mob Vilebranch Blood Drinker
step
    .goto The Hinterlands,59.69,77.84
    >>Talk to |cRXP_FRIENDLY_Elder Torntusk|r
    .turnin 7845 >>Turn in Kidnapped Elder Torntusk!
    .accept 7846 >>Accept Recover the Key!
    .target Elder Torntusk
step
    .goto The Hinterlands,59.47,78.26
    >>Kill |cRXP_ENEMY_Vile Priestess Hexx|r (elite, bring help) (WANTED: Vile Priestess Hexx and Her Minions)
    .complete 7861,1
    .mob Vile Priestess Hexx
step
    .goto The Hinterlands,57.66,81.51
    >>Kill |cRXP_ENEMY_Vilebranch Aman'zasi Guard|r (elite, bring help) (WANTED: Vile Priestess Hexx and Her Minions)
    .complete 7861,2
    .mob Vilebranch Aman'zasi Guard
step
    .goto The Hinterlands,57.58,86.79
    >>Open |cRXP_PICK_Ancient Egg|r. Loot |cRXP_LOOT_Ancient Egg|r (The Ancient Egg)
    *The Ancient Egg: keep it, you turn it in when you go to Yeh'kinya in Tanaris
    .complete 4787,1
    .isOnQuest 4787
step
    .goto The Hinterlands,57.32,86.64
    >>Kill |cRXP_ENEMY_Hitah'ya the Keeper|r (elite, bring help). Loot |cRXP_LOOT_Shackle Key|r (Recover the Key!)
    .complete 7846,1
    .mob Hitah'ya the Keeper
step
    .goto The Hinterlands,33.75,75.21
    >>Talk to |cRXP_FRIENDLY_Atal'ai Exile|r
    .accept 1446 >>Accept Jammal'an the Prophet
    .target Atal'ai Exile
    *Jammal'an the Prophet: done inside The Temple of Atal'Hakkar. Pick it up now, finish it with a group
step
    .goto The Hinterlands,33.82,72.97
    >>Kill |cRXP_ENEMY_Shadra|r (elite, bring help). Loot |cRXP_LOOT_Shadra's Venom|r. You need |cRXP_LOOT_Gadrin's Parchment|r for this, which the quest gives you (Summoning Shadra)
    *Summoning Shadra: keep it, you turn it in when you go to Apothecary Lydon in Hillsbrad Foothills
    .complete 2937,1
    .use 9323
    .mob Shadra
    .isOnQuest 2937
step
    .goto The Hinterlands,24.49,65.32
    >>Kill |cRXP_ENEMY_Witch Doctor Ti'ik|r. Loot |cRXP_LOOT_Ti'ik's Head|r (Witch Doctor Ti'ik)
    .complete 98203,1
    .mob Witch Doctor Ti'ik
step
    .goto The Hinterlands,14.34,48.07
    >>Message to the Wildhammer Delivered (The Final Message to the Wildhammer)
    .complete 7843,1
    .use 19036
    .isOnQuest 7843
step
    .goto The Hinterlands,58.56,64.76
    >>Open |cRXP_PICK_Pile of Skulls|r. Loot |cRXP_LOOT_Huntsman Malkhor's Skull|r (Separation Anxiety)
    .complete 7849,1
step
    .goto The Hinterlands,60.55,67.59
    >>Kill |cRXP_ENEMY_Vilebranch Soul Eater|r (elite, bring help) (Job Opening: Guard Captain of Revantusk Village)
    .complete 7862,4
    .mob Vilebranch Soul Eater
step
    .goto The Hinterlands,59.69,77.84
    >>Talk to |cRXP_FRIENDLY_Elder Torntusk|r
    .turnin 7846 >>Turn in Recover the Key!
    .accept 7847 >>Accept Return to Primal Torntusk
    .target Elder Torntusk
step
    .goto The Hinterlands,62.11,75.35
    >>Open |cRXP_PICK_Pile of Bones|r. Loot |cRXP_LOOT_Huntsman Malkhor's Bones|r (Separation Anxiety)
    >>Kill |cRXP_ENEMY_Vilebranch Shadow Hunter|r (elite, bring help) (Job Opening: Guard Captain of Revantusk Village)
    .complete 7849,2
    .complete 7862,2
    .mob Vilebranch Shadow Hunter
step
    .goto The Hinterlands,65.34,73.36
    >>Open |cRXP_PICK_Vessel of Tainted Blood|r. Loot |cRXP_LOOT_Vessel of Tainted Blood|r (Dark Vessels)
    >>Kill |cRXP_ENEMY_Vilebranch Berserker|r (elite, bring help) (Job Opening: Guard Captain of Revantusk Village)
    .complete 7850,1
    .complete 7862,1
    .mob Vilebranch Berserker
step
    .goto The Hinterlands,84.60,41.20
    >>Kill |cRXP_ENEMY_Vilebranch Kidnapper|r. Loot |cRXP_LOOT_Lard's Lunch|r (Lard Lost His Lunch)
    .complete 7840,1
    .mob Vilebranch Kidnapper
step
    .goto The Hinterlands,80.40,58.23
    >>Kill |cRXP_ENEMY_Gammerita|r (elite, bring help). Loot |cRXP_LOOT_Katoom's Best Lure|r (Gammerita, Mon!)
    .complete 7816,1
    .mob Gammerita
step
    .goto The Hinterlands,77.95,77.83
    >>Talk to |cRXP_FRIENDLY_Qujo|r
    .turnin 98203 >>Turn in Witch Doctor Ti'ik
    .target Qujo
step
    .goto The Hinterlands,79.38,79.08
    >>Talk to |cRXP_FRIENDLY_Otho Moji'ko|r
    .turnin 7843 >>Turn in The Final Message to the Wildhammer
    .target Otho Moji'ko
    .isOnQuest 7843
step
    .goto The Hinterlands,79.16,79.53
    >>Talk to |cRXP_FRIENDLY_Huntsman Markhor|r
    .turnin 7849 >>Turn in Separation Anxiety
    .target Huntsman Markhor
step
    .goto The Hinterlands,78.20,81.18
    >>Talk to |cRXP_FRIENDLY_Primal Torntusk|r
    .turnin 7861 >>Turn in WANTED: Vile Priestess Hexx and Her Minions
    .turnin 7847 >>Turn in Return to Primal Torntusk
    .turnin 7850 >>Turn in Dark Vessels
    .turnin 7862 >>Turn in Job Opening: Guard Captain of Revantusk Village
    .target Primal Torntusk
step
    .goto The Hinterlands,78.14,81.38
    >>Talk to |cRXP_FRIENDLY_Lard|r
    .turnin 7840 >>Turn in Lard Lost His Lunch
    .target Lard
step
    .goto The Hinterlands,80.33,81.54
    >>Talk to |cRXP_FRIENDLY_Katoom the Angler|r
    .turnin 7816 >>Turn in Gammerita, Mon!
    .target Katoom the Angler
]])

-- Source: guides/horde/zones/47_50_Feralas.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 47-50 Feralas (H)
#displayname 47-50 Feralas
#next 51-55 Un'Goro Crater (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Feralas,76.18,43.83
    >>|cRXP_WARN_The quests in this guide are for level 47 and up. If you're lower, do another zone of your level first|r
    .xp 47
step
    .goto Feralas,76.18,43.83
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Mirrorscale: level 47, from Melor Stonehoof in Thunder Bluff
    *The Videre Elixir: level 49, from Donova Snowden in Winterspring
    *Return to Witch Doctor Uzer'i: from Neeru Fireblade in Orgrimmar
    +On my way
step
    .goto Feralas,76.18,43.83
    >>Talk to |cRXP_FRIENDLY_Talo Thornhoof|r
    .accept 3062 >>Accept Dark Heart
    .accept 3063 >>Accept Vengeance on the Northspring
    .accept 4120 >>Accept The Strength of Corruption
    .target Talo Thornhoof
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .accept 3380 >>Accept The Sunken Temple
    .target Witch Doctor Uzer'i
    *The Sunken Temple: keep it, you turn it in when you go to Marvon Rivetseeker in Tanaris
    *The Sunken Temple: needed for quests in The Temple of Atal'Hakkar
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .accept 3126 >>Accept Treant Muisek
    .target Witch Doctor Uzer'i
    *Only if you have done Faerie Dragon Muisek (3125, in the 41-45 guide)
    .isQuestTurnedIn 3125
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .turnin -3122,1 >>Turn in Return to Witch Doctor Uzer'i if you have it
    .target Witch Doctor Uzer'i
    .isOnQuest 3122
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .accept 3128 >>Accept Natural Materials
    .target Witch Doctor Uzer'i
    *Only if you have done Return to Witch Doctor Uzer'i (3122, starts in Orgrimmar)
    .isQuestTurnedIn 3122
step
    .goto Feralas,45.12,25.57
    >>Get |cRXP_LOOT_Videre Elixir|r from |cRXP_FRIENDLY_Gregan Brewspewer|r. You may have to buy it or do something for it (The Videre Elixir)
    *The Videre Elixir: keep it, you turn it in when you go to Donova Snowden in Winterspring
    .complete 3909,1
    .target Gregan Brewspewer
    .isOnQuest 3909
step
    .goto Feralas,44.01,23.00
    >>Kill |cRXP_ENEMY_Wandering Forest Walker|r. Loot |cRXP_LOOT_Treant Muisek|r. You need |cRXP_LOOT_Treant Muisek Vessel|r for this, which the quest gives you (Treant Muisek)
    .complete 3126,1
    .use 9606
    .mob Wandering Forest Walker
    .isOnQuest 3126
step
    .goto Feralas,44.01,23.00
    >>Kill |cRXP_ENEMY_Wandering Forest Walker|r. Loot |cRXP_LOOT_Splintered Log|r (Natural Materials)
    .complete 3128,1
    .mob Wandering Forest Walker
    .isOnQuest 3128
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .turnin 3126 >>Turn in Treant Muisek
    .target Witch Doctor Uzer'i
    .isOnQuest 3126
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .accept 3127 >>Accept Mountain Giant Muisek
    .target Witch Doctor Uzer'i
    .isQuestTurnedIn 3126
step
    .goto Feralas,55.29,64.79
    >>Kill |cRXP_ENEMY_Frayfeather Stagwing|r, |cRXP_ENEMY_Frayfeather Hippogryph|r or |cRXP_ENEMY_Frayfeather Skystormer|r. Loot |cRXP_LOOT_Resilient Sinew|r (Natural Materials)
    .complete 3128,3
    .mob Frayfeather Stagwing
    .mob Frayfeather Hippogryph
    .mob Frayfeather Skystormer
    .isOnQuest 3128
step
    .goto Feralas,48.99,46.27
    >>Kill |cRXP_ENEMY_Mirrorscale|r. Loot |cRXP_LOOT_Mirrorscale's Wing|r (Mirrorscale)
    *Mirrorscale: keep it, you turn it in when you go to Melor Stonehoof in Thunder Bluff
    .complete 97378,1
    .mob Mirrorscale
    .isOnQuest 97378
step
    .goto Feralas,39.62,22.23
    >>Kill |cRXP_ENEMY_Land Walker|r, |cRXP_ENEMY_Cliff Giant|r or |cRXP_ENEMY_Zapped Cliff Giant|r (elite, bring help). Loot |cRXP_LOOT_Mountain Giant Muisek|r. You need |cRXP_LOOT_Mountain Giant Muisek Vessel|r for this, which the quest gives you (Mountain Giant Muisek)
    .complete 3127,1
    .use 9621
    .mob Land Walker
    .mob Cliff Giant
    .mob Zapped Cliff Giant
    .isOnQuest 3127
step
    .goto Feralas,39.62,22.23
    >>Kill |cRXP_ENEMY_Land Walker|r, |cRXP_ENEMY_Cliff Giant|r or |cRXP_ENEMY_Zapped Cliff Giant|r (elite, bring help). Loot |cRXP_LOOT_Encrusted Minerals|r (Natural Materials)
    >>Kill |cRXP_ENEMY_Land Walker|r, |cRXP_ENEMY_Cliff Giant|r or |cRXP_ENEMY_Zapped Cliff Giant|r (elite, bring help). Loot |cRXP_LOOT_Metallic Fragments|r (Natural Materials)
    .complete 3128,2
    .complete 3128,4
    .mob Land Walker
    .mob Cliff Giant
    .mob Zapped Cliff Giant
    .isOnQuest 3128
step
    .goto Feralas,37.44,15.62
    >>Kill |cRXP_ENEMY_Northspring Roguefeather|r (Vengeance on the Northspring)
    .complete 3063,2
    .mob Northspring Roguefeather
step
    .goto Feralas,38.86,14.63
    >>Kill |cRXP_ENEMY_Northspring Slayer|r (Vengeance on the Northspring)
    >>Kill |cRXP_ENEMY_Northspring Windcaller|r (Vengeance on the Northspring)
    .complete 3063,3
    .complete 3063,4
    .mob Northspring Slayer
    .mob Northspring Windcaller
step
    .goto Feralas,40.18,13.38
    >>Kill |cRXP_ENEMY_Northspring Harpy|r (Vengeance on the Northspring)
    .complete 3063,1
    .mob Northspring Harpy
step
    .goto Feralas,40.55,8.60
    >>Kill |cRXP_ENEMY_Edana Hatetalon|r (elite, bring help). Loot |cRXP_LOOT_Edana's Dark Heart|r (Dark Heart)
    .complete 3062,1
    .mob Edana Hatetalon
step
    .goto Felwood,53.81,27.74
    >>Kill |cRXP_ENEMY_Felpaw Ravager|r (The Strength of Corruption)
    .complete 4120,2
    .mob Felpaw Ravager
step
    .goto Felwood,55.10,24.09
    >>Kill |cRXP_ENEMY_Angerclaw Grizzly|r (The Strength of Corruption)
    .complete 4120,1
    .mob Angerclaw Grizzly
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .turnin 3128 >>Turn in Natural Materials
    .target Witch Doctor Uzer'i
    .isOnQuest 3128
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .turnin 3127 >>Turn in Mountain Giant Muisek
    .target Witch Doctor Uzer'i
    .isOnQuest 3127
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .accept 3129 >>Accept Weapons of Spirit
    .target Witch Doctor Uzer'i
    .isQuestTurnedIn 3127
step
    .goto Feralas,74.42,43.36
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Uzer'i|r
    .turnin 3129 >>Turn in Weapons of Spirit
    .target Witch Doctor Uzer'i
    .isOnQuest 3129
step
    .goto Feralas,76.18,43.83
    >>Talk to |cRXP_FRIENDLY_Talo Thornhoof|r
    .turnin 3062 >>Turn in Dark Heart
    .turnin 3063 >>Turn in Vengeance on the Northspring
    .turnin 4120 >>Turn in The Strength of Corruption
    .target Talo Thornhoof
]])

-- Source: guides/horde/zones/47_50_Stranglethorn_Vale.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 47-50 Stranglethorn Vale (H)
#displayname 47-50 Stranglethorn Vale
#next 51-60 Blasted Lands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Stranglethorn Vale,23.25,72.10
    >>|cRXP_WARN_The quests in this guide are for level 47 and up. If you're lower, do another zone of your level first|r
    .xp 47
step
    .goto Stranglethorn Vale,23.25,72.10
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Rescue OOX-22/FE!: from Homing Robot OOX-22/FE in Feralas
    *Rescue OOX-17/TN!: from Homing Robot OOX-17/TN in Tanaris
    *Rescue OOX-09/HL!: from Homing Robot OOX-09/HL in The Hinterlands
    +On my way
step
    .goto Stranglethorn Vale,23.25,72.10
    >>Kill |cRXP_ENEMY_Mok'rash|r (elite, bring help) until you get |cRXP_LOOT_Monogrammed Sash|r, then use it to start the quest
    .mob Mok'rash
    .collect 3985,1,8552
    .use 3985
    .accept 8552 >>Accept The Monogrammed Sash
step
    .goto Stranglethorn Vale,26.69,73.61
    >>Talk to |cRXP_FRIENDLY_Captain Hecklebury Smotts|r
    .turnin 8552 >>Turn in The Monogrammed Sash
    .accept 8553 >>Accept The Captain's Cutlass
    .target Captain Hecklebury Smotts
step
    .goto Stranglethorn Vale,26.66,73.64
    >>Talk to |cRXP_FRIENDLY_Sprogger|r
    .turnin 8553 >>Turn in The Captain's Cutlass
    .accept 8554 >>Accept Facing Negolash
    .target Sprogger
step
    .goto Stranglethorn Vale,27.14,77.45
    >>Talk to |cRXP_FRIENDLY_Whiskey Slim|r
    .accept 580 >>Accept Whiskey Slim's Lost Grog
    .target Whiskey Slim
step
    .goto Stranglethorn Vale,28.36,76.35
    >>Talk to |cRXP_FRIENDLY_Oglethorpe Obnoticus|r
    .turnin -648,1 >>Turn in Rescue OOX-17/TN! if you have it
    .turnin -836,1 >>Turn in Rescue OOX-09/HL! if you have it
    .turnin -2767,1 >>Turn in Rescue OOX-22/FE! if you have it
    .target Oglethorpe Obnoticus
    .isOnQuest 648,836,2767
step
    .goto Stranglethorn Vale,28.36,76.35
    >>Talk to |cRXP_FRIENDLY_Oglethorpe Obnoticus|r
    .accept 3721 >>Accept An OOX of Your Own
    .target Oglethorpe Obnoticus
    *Only if you have done Rescue OOX-17/TN! (648, starts in Tanaris); Rescue OOX-09/HL! (836, starts in The Hinterlands); Rescue OOX-22/FE! (2767, starts in Feralas)
    .isQuestTurnedIn 648
    .isQuestTurnedIn 836
    .isQuestTurnedIn 2767
step
    .goto Stranglethorn Vale,28.36,76.35
    >>Talk to |cRXP_FRIENDLY_Oglethorpe Obnoticus|r
    .turnin 3721 >>Turn in An OOX of Your Own
    .target Oglethorpe Obnoticus
    .isOnQuest 3721
step
    .goto Stranglethorn Vale,28.51,75.77
    >>Talk to |cRXP_FRIENDLY_Rix Xizzix|r
    .accept 96379 >>Accept State Secrets (level 48)
    .target Rix Xizzix
    *State Secrets: a quest of Alcaz Prison, done there or close by
    *Only if you have done More Valuable Than Gold (96337)
    .isQuestTurnedIn 96337
step
    .goto Stranglethorn Vale,28.51,75.77
    >>Talk to |cRXP_FRIENDLY_Rix Xizzix|r
    .turnin 96379 >>Turn in State Secrets
    .target Rix Xizzix
    .isOnQuest 96379
step
    .goto Stranglethorn Vale,32.45,81.57
    >>Kill |cRXP_ENEMY_Negolash|r (elite, bring help). Loot |cRXP_LOOT_Smotts' Cutlass|r (Facing Negolash)
    .complete 8554,1
    .mob Negolash
step
    .goto Stranglethorn Vale,38.53,80.58
    >>Talk to |cRXP_FRIENDLY_Princess Poobah|r
    .accept 630 >>Accept Message in a Bottle
    .target Princess Poobah
    *Only if you have done Message in a Bottle (594, in the 41-45 guide)
    .isQuestTurnedIn 594
step
    .goto Stranglethorn Vale,40.95,83.90
    >>Kill |cRXP_ENEMY_King Mukla|r (elite, bring help). Loot |cRXP_LOOT_Shackle Key|r (Message in a Bottle)
    .complete 630,1
    .mob King Mukla
    .isOnQuest 630
step
    .goto Stranglethorn Vale,38.53,80.58
    >>Talk to |cRXP_FRIENDLY_Princess Poobah|r
    .turnin 630 >>Turn in Message in a Bottle
    .target Princess Poobah
    .isOnQuest 630
step
    .goto The Hinterlands,77.35,83.27
    >>Open |cRXP_PICK_Pupellyverbos Port|r. Loot |cRXP_LOOT_Pupellyverbos Port|r (Whiskey Slim's Lost Grog)
    .complete 580,1
step
    .goto Stranglethorn Vale,30.52,47.87
    >>Open |cRXP_PICK_Arena Treasure Chest|r until you get |cRXP_LOOT_Arena Master|r, then use it to start the quest
    .collect 18706,1,7810
    .use 18706
    .accept 7810 >>Accept Arena Master
step
    .goto Stranglethorn Vale,29.59,47.38
    >>Talk to |cRXP_FRIENDLY_Short John Mithril|r
    .turnin 7810 >>Turn in Arena Master
    .target Short John Mithril
step
    .goto Stranglethorn Vale,26.69,73.61
    >>Talk to |cRXP_FRIENDLY_Captain Hecklebury Smotts|r
    .turnin 8554 >>Turn in Facing Negolash
    .target Captain Hecklebury Smotts
step
    .goto Stranglethorn Vale,27.14,77.45
    >>Talk to |cRXP_FRIENDLY_Whiskey Slim|r
    .turnin 580 >>Turn in Whiskey Slim's Lost Grog
    .target Whiskey Slim
]])

-- Source: guides/horde/zones/47_50_Thunder_Bluff.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 47-50 Thunder Bluff (H)
#displayname 47-50 Thunder Bluff
#next 51-55 Winterspring (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Thunder Bluff,34.40,46.87
    >>|cRXP_WARN_The quests in this guide are for level 47 and up. If you're lower, do another zone of your level first|r
    .xp 47
step
    .goto Thunder Bluff,34.40,46.87
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Return to Thunder Bluff: from Uldum Pedestal in Tanaris
    +On my way
step
    .goto Thunder Bluff,34.40,46.87
    >>Talk to |cRXP_FRIENDLY_Sage Truthseeker|r
    .turnin -2280,1 >>Turn in The Platinum Discs if you have it
    .target Sage Truthseeker
    .isOnQuest 2280
step
    .goto Thunder Bluff,34.40,46.87
    >>Talk to |cRXP_FRIENDLY_Sage Truthseeker|r
    .accept 2440 >>Accept The Platinum Discs
    .target Sage Truthseeker
    *Only if you have done The Platinum Discs (2280)
    .isQuestTurnedIn 2280
step
    .goto Thunder Bluff,46.62,33.17
    >>Talk to |cRXP_FRIENDLY_Bena Winterhoof|r
    .turnin 2440 >>Turn in The Platinum Discs
    .target Bena Winterhoof
    .isOnQuest 2440
step
    .goto Thunder Bluff,78.62,28.56
    >>Talk to |cRXP_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .turnin -3369,1 >>Turn in In Nightmares if you have it
    .target Arch Druid Hamuul Runetotem
    .isOnQuest 3369
step
    .goto Thunder Bluff,78.62,28.56
    >>|cRXP_WARN_The next quests are for level 47 and up. If you're lower, do another zone of your level first|r
    .xp 47
step
    .goto Thunder Bluff,78.62,28.56
    >>Talk to |cRXP_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .turnin -936,1 >>Turn in Assisting Arch Druid Runetotem if you have it
    .turnin -3784,1 >>Turn in Assisting Arch Druid Runetotem if you have it
    .target Arch Druid Hamuul Runetotem
    .isOnQuest 936,3784
step
    .goto Thunder Bluff,77.46,21.97
    >>Talk to |cRXP_FRIENDLY_Ghede|r
    .turnin -3761,1 >>Turn in Un'Goro Soil if you have it
    .target Ghede
    .isOnQuest 3761
step
    .goto Thunder Bluff,78.62,28.56
    >>Talk to |cRXP_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .accept 3782 >>Accept Morrowgrain Research
    .target Arch Druid Hamuul Runetotem
    *Only if you have done Un'Goro Soil (3761, done in Un'Goro Crater)
    .isQuestTurnedIn 3761
step
    .goto Thunder Bluff,75.65,31.61
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .turnin -2967,1 >>Turn in Return to Thunder Bluff if you have it
    .target Nara Wildmane
    .isOnQuest 2967
step
    .goto Thunder Bluff,75.65,31.61
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .accept 2968 >>Accept A Future Task
    .target Nara Wildmane
    *Only if you have done Return to Thunder Bluff (2967, starts in Tanaris)
    .isQuestTurnedIn 2967
step
    .goto Thunder Bluff,75.65,31.61
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .turnin -92346,1 >>Turn in Beneath Nordrassil if you have it
    .target Nara Wildmane
    .isOnQuest 92346
step
    .goto Thunder Bluff,71.06,34.19
    >>Talk to |cRXP_FRIENDLY_Bashana Runetotem|r
    .turnin 3782 >>Turn in Morrowgrain Research
    .target Bashana Runetotem
    .isOnQuest 3782
step
    .goto Thunder Bluff,71.06,34.19
    >>Talk to |cRXP_FRIENDLY_Bashana Runetotem|r
    .accept 3786 >>Accept Morrowgrain Research
    .target Bashana Runetotem
    .isQuestTurnedIn 3782
step
    .goto Thunder Bluff,71.06,34.19
    >>Get |cRXP_LOOT_Morrowgrain|r. Check the quest log for where. You need |cRXP_LOOT_Evergreen Pouch|r for this, which the quest gives you (Morrowgrain Research)
    *The arrow points to your next stop
    .complete 3786,1
    .use 11020
    .isOnQuest 3786
step
    .goto Thunder Bluff,71.06,34.19
    >>Talk to |cRXP_FRIENDLY_Bashana Runetotem|r
    .turnin 3786 >>Turn in Morrowgrain Research
    .target Bashana Runetotem
    .isOnQuest 3786
step
    .goto Thunder Bluff,45.81,64.71
    >>Talk to |cRXP_FRIENDLY_Innkeeper Pala|r
    .accept 3762 >>Accept Assisting Arch Druid Runetotem
    .target Innkeeper Pala
step
    .goto Thunder Bluff,34.40,46.87
    >>Talk to |cRXP_FRIENDLY_Sage Truthseeker|r
    .accept 2965 >>Accept Portents of Uldum
    .target Sage Truthseeker
    .isQuestTurnedIn 2440
step
    .goto Thunder Bluff,34.40,46.87
    >>Talk to |cRXP_FRIENDLY_Sage Truthseeker|r
    .turnin 2968 >>Turn in A Future Task
    .target Sage Truthseeker
    .isOnQuest 2968
step
    .goto Thunder Bluff,69.85,30.91
    >>Talk to |cRXP_FRIENDLY_Magatha Grimtotem|r
    .turnin -3518,1 >>Turn in Delivery to Magatha Grimtotem if you have it
    .target Magatha Grimtotem
    .isOnQuest 3518
step
    .goto Thunder Bluff,75.65,31.61
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .turnin 2965 >>Turn in Portents of Uldum
    .target Nara Wildmane
    .isOnQuest 2965
step
    .goto Thunder Bluff,75.65,31.61
    >>Talk to |cRXP_FRIENDLY_Nara Wildmane|r
    .accept 2966 >>Accept Seeing What Happens
    .target Nara Wildmane
    *Seeing What Happens: keep it, you turn it in when you go to Uldum Pedestal in Tanaris
    .isQuestTurnedIn 2965
step
    .goto Thunder Bluff,78.62,28.56
    >>Talk to |cRXP_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .turnin 3762 >>Turn in Assisting Arch Druid Runetotem
    .target Arch Druid Hamuul Runetotem
]])

-- Source: guides/horde/zones/47_50_UnGoro_Crater.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 47-50 Un'Goro Crater (H)
#displayname 47-50 Un'Goro Crater
#next 51-55 Un'Goro Crater (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Un'Goro Crater,71.64,75.96
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Un'Goro Soil: level 47, from Arch Druid Hamuul Runetotem in Thunder Bluff
    *Bone-Bladed Weapons: level 49, from Jes'rimon in Orgrimmar
    *Linken's Sword: from A Conspicuous Gravestone in Tanaris
    +On my way
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .accept 4290 >>Accept The Fare of Lar'korwi (level 48)
    .target Torwa Pathfinder
step
    .goto Un'Goro Crater,68.74,56.71
    >>Open |cRXP_PICK_Fresh Threshadon Carcass|r. Loot |cRXP_LOOT_Piece of Threshadon Carcass|r (The Fare of Lar'korwi)
    .complete 4290,1
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 4290 >>Turn in The Fare of Lar'korwi
    .accept 4291 >>Accept The Scent of Lar'korwi (level 48)
    .target Torwa Pathfinder
step
    .goto Un'Goro Crater,63.02,68.60
    >>Click |cRXP_PICK_A Wrecked Raft|r
    .accept 3844 >>Accept It's a Secret to Everybody
step
    .goto Un'Goro Crater,63.11,69.06
    >>Click |cRXP_PICK_A Small Pack|r
    .turnin 3844 >>Turn in It's a Secret to Everybody
    .accept 3845 >>Accept It's a Secret to Everybody
step
    .goto Un'Goro Crater,49.46,48.48
    >>Open |cRXP_LOOT_A Small Pack|r, which the quest gives you: |cRXP_LOOT_Lion-headed Key|r is in it (It's a Secret to Everybody)
    >>Open |cRXP_LOOT_A Small Pack|r, which the quest gives you: |cRXP_LOOT_Curled Map Parchment|r is in it (It's a Secret to Everybody)
    >>Open |cRXP_LOOT_A Small Pack|r, which the quest gives you: |cRXP_LOOT_Large Compass|r is in it (It's a Secret to Everybody)
    *The arrow points to your next stop
    .complete 3845,3
    .complete 3845,2
    .complete 3845,1
    .use 11107
step
    .goto Un'Goro Crater,49.46,48.48
    >>Open |cRXP_PICK_Un'Goro Dirt Pile|r. Loot |cRXP_LOOT_Un'Goro Soil|r (Un'Goro Soil)
    *Un'Goro Soil: keep it, you turn it in when you go to Ghede in Thunder Bluff
    .complete 3761,1
    .isOnQuest 3761
step
    .goto Un'Goro Crater,46.38,13.44
    >>Talk to |cRXP_FRIENDLY_Karna Remtravel|r
    .accept 4243 >>Accept Chasing A-Me 01 (level 48)
    .target Karna Remtravel
step
    .goto Un'Goro Crater,44.23,11.59
    >>Talk to |cRXP_FRIENDLY_Shizzle|r
    .accept 4503 >>Accept Shizzle's Flyer (level 49)
    .target Shizzle
step
    .goto Un'Goro Crater,45.54,8.72
    >>Talk to |cRXP_FRIENDLY_Larion|r
    .turnin -4146,1 >>Turn in Zapper Fuel if you have it
    .accept 4145 >>Accept Larion and Muigin
    .target Larion
    *Larion and Muigin: needed for quests in The Temple of Atal'Hakkar
step
    .goto Un'Goro Crater,45.54,8.72
    >>Talk to |cRXP_FRIENDLY_Larion|r
    .accept 4148 >>Accept Bloodpetal Zapper
    .target Larion
    *Only if you have done Zapper Fuel (4146, starts in The Barrens)
    .isQuestTurnedIn 4146
step
    .goto Un'Goro Crater,44.66,8.10
    >>Talk to |cRXP_FRIENDLY_Linken|r
    .turnin 3845 >>Turn in It's a Secret to Everybody
    .turnin -3914,1 >>Turn in Linken's Sword if you have it
    .accept 3908 >>Accept It's a Secret to Everybody
    .target Linken
    *It's a Secret to Everybody: keep it, you turn it in when you go to Donova Snowden in Winterspring
step
    .goto Un'Goro Crater,44.66,8.10
    >>Talk to |cRXP_FRIENDLY_Linken|r
    .accept 3941 >>Accept A Gnome's Assistance
    .target Linken
    *Only if you have done Linken's Sword (3914, starts in Tanaris)
    .isQuestTurnedIn 3914
step
    .goto Un'Goro Crater,43.95,7.14
    >>Talk to |cRXP_FRIENDLY_Williden Marshal|r
    .accept 3881 >>Accept Expedition Salvation (level 48)
    .target Williden Marshal
step
    .goto Un'Goro Crater,43.89,7.24
    >>Talk to |cRXP_FRIENDLY_Hol'anyee Marshal|r
    .accept 3883 >>Accept Alien Ecology (level 48)
    .target Hol'anyee Marshal
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .accept 4284 >>Accept Crystals of Power
    .target J.D. Collie
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .turnin 3941 >>Turn in A Gnome's Assistance
    .target J.D. Collie
    .isOnQuest 3941
step
    .goto Un'Goro Crater,36.38,23.46
    >>Kill |cRXP_ENEMY_Bloodpetal Trapper|r (Larion and Muigin)
    .complete 4145,2
    .mob Bloodpetal Trapper
step
    .goto Un'Goro Crater,33.20,32.00
    >>Kill |cRXP_ENEMY_Frenzied Pterrordax|r. Loot |cRXP_LOOT_Webbed Pterrordax Scale|r (Shizzle's Flyer)
    .complete 4503,2
    .mob Frenzied Pterrordax
step
    .goto Un'Goro Crater,48.93,65.03
    >>Kill |cRXP_ENEMY_Diemetradon|r. Loot |cRXP_LOOT_Webbed Diemetradon Scale|r (Shizzle's Flyer)
    .complete 4503,1
    .mob Diemetradon
step
    .goto Un'Goro Crater,51.55,68.50
    >>Kill |cRXP_ENEMY_Bloodpetal Flayer|r (Larion and Muigin)
    .complete 4145,3
    .mob Bloodpetal Flayer
step
    .goto Un'Goro Crater,66.00,62.00
    >>Kill |cRXP_ENEMY_Lar'korwi Mate|r. Loot |cRXP_LOOT_Ravasaur Pheromone Gland|r (The Scent of Lar'korwi)
    .complete 4291,1
    .mob Lar'korwi Mate
step
    .goto Un'Goro Crater,71.80,63.40
    >>Open |cRXP_PICK_Red Power Crystal|r. Loot |cRXP_LOOT_Red Power Crystal|r (Crystals of Power)
    >>Open |cRXP_PICK_Yellow Power Crystal|r. Loot |cRXP_LOOT_Yellow Power Crystal|r (Crystals of Power)
    >>Open |cRXP_PICK_Green Power Crystal|r. Loot |cRXP_LOOT_Green Power Crystal|r (Crystals of Power)
    >>Open |cRXP_PICK_Blue Power Crystal|r. Loot |cRXP_LOOT_Blue Power Crystal|r (Crystals of Power)
    .complete 4284,1
    .complete 4284,2
    .complete 4284,3
    .complete 4284,4
step
    .goto Un'Goro Crater,68.54,36.54
    >>Open |cRXP_PICK_Crate of Foodstuffs|r. Loot |cRXP_LOOT_Crate of Foodstuffs|r (Expedition Salvation)
    .complete 3881,1
step
    .goto Un'Goro Crater,65.54,27.82
    >>Kill |cRXP_ENEMY_Bloodpetal Lasher|r (Larion and Muigin)
    .complete 4145,1
    .mob Bloodpetal Lasher
step
    .goto Un'Goro Crater,61.93,23.73
    >>Open |cRXP_PICK_Bloodpetal Sprout|r. Loot |cRXP_LOOT_Bloodpetal Sprout|r (Bloodpetal Zapper)
    .complete 4148,1
    .isOnQuest 4148
step
    .goto Un'Goro Crater,67.05,15.27
    >>Kill |cRXP_ENEMY_Un'Goro Stomper|r, |cRXP_ENEMY_Un'Goro Gorilla|r or |cRXP_ENEMY_Un'Goro Thunderer|r until you get |cRXP_LOOT_A Mangled Journal|r, then use it to start the quest
    .mob Un'Goro Stomper
    .mob Un'Goro Gorilla
    .mob Un'Goro Thunderer
    .collect 11116,1,3884
    .use 11116
    .accept 3884 >>Accept Williden's Journal (level 48)
step
    .goto Un'Goro Crater,67.66,16.76
    >>Talk to |cRXP_FRIENDLY_A-Me 01|r
    .turnin 4243 >>Turn in Chasing A-Me 01
    .accept 4244 >>Accept Chasing A-Me 01 (level 48)
    .target A-Me 01
step
    .goto Un'Goro Crater,67.66,16.76
    >>Bring |cRXP_LOOT_Mithril Casing|r: from the auction house, a vendor or a profession (Chasing A-Me 01)
    *The arrow points to your next stop
    .complete 4244,1
step
    .goto Un'Goro Crater,67.66,16.76
    >>Talk to |cRXP_FRIENDLY_A-Me 01|r
    .turnin 4244 >>Turn in Chasing A-Me 01
    .accept 4245 >>Accept Chasing A-Me 01 (level 48)
    .target A-Me 01
step
    .goto Un'Goro Crater,46.43,13.78
    >>Protect A-Me 01 until you reach Karna Remtravel (Chasing A-Me 01)
    .complete 4245,1
step
    .goto Un'Goro Crater,46.38,13.44
    >>Talk to |cRXP_FRIENDLY_Karna Remtravel|r
    .turnin 4245 >>Turn in Chasing A-Me 01
    .target Karna Remtravel
step
    .goto Un'Goro Crater,44.23,11.59
    >>Talk to |cRXP_FRIENDLY_Shizzle|r
    .turnin 4503 >>Turn in Shizzle's Flyer
    .target Shizzle
step
    .goto Un'Goro Crater,43.50,7.42
    >>Talk to |cRXP_FRIENDLY_Spark Nilminer|r
    .accept 3882 >>Accept Roll the Bones (level 49)
    .target Spark Nilminer
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .turnin 4284 >>Turn in Crystals of Power
    .accept 4285 >>Accept The Northern Pylon
    .accept 4287 >>Accept The Eastern Pylon
    .accept 4288 >>Accept The Western Pylon
    .target J.D. Collie
step
    .goto Un'Goro Crater,23.86,59.19
    >>Go to |cRXP_PICK_Western Crystal Pylon|r and do what the quest asks (The Western Pylon)
    .complete 4288,1
step
    .goto Un'Goro Crater,32.66,73.52
    >>Open |cRXP_PICK_Dinosaur Bone|r. Loot |cRXP_LOOT_Dinosaur Bone|r (Roll the Bones)
    .complete 3882,1
step
    .goto Un'Goro Crater,38.45,66.06
    >>Open |cRXP_PICK_Research Equipment|r. Loot |cRXP_LOOT_Research Equipment|r (Expedition Salvation)
    .complete 3881,2
step
    .goto Un'Goro Crater,48.69,85.32
    >>Open |cRXP_PICK_Gorishi Hive Hatchery|r. Loot |cRXP_LOOT_Hive Wall Sample|r. You need |cRXP_LOOT_Unused Scraping Vial|r for this, which the quest gives you (Alien Ecology)
    .complete 3883,1
    .use 11132
step
    .goto Un'Goro Crater,63.00,77.00
    >>Kill |cRXP_ENEMY_Ravasaur|r, |cRXP_ENEMY_Ravasaur Runner|r or |cRXP_ENEMY_Lar'korwi Mate|r. Loot |cRXP_LOOT_White Ravasaur Claw|r (Bone-Bladed Weapons)
    *Bone-Bladed Weapons: keep it, you turn it in when you go to Jes'rimon in Orgrimmar
    .complete 4300,1
    .mob Ravasaur
    .mob Ravasaur Runner
    .mob Lar'korwi Mate
    .isOnQuest 4300
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 4291 >>Turn in The Scent of Lar'korwi
    .target Torwa Pathfinder
step
    .goto Un'Goro Crater,77.16,49.98
    >>Go to |cRXP_PICK_Eastern Crystal Pylon|r and do what the quest asks (The Eastern Pylon)
    .complete 4287,1
step
    .goto Un'Goro Crater,69.25,31.91
    >>Kill |cRXP_ENEMY_Bloodpetal Thresher|r (Larion and Muigin)
    .complete 4145,4
    .mob Bloodpetal Thresher
step
    .goto Un'Goro Crater,56.52,12.54
    >>Go to |cRXP_PICK_Northern Crystal Pylon|r and do what the quest asks (The Northern Pylon)
    .complete 4285,1
step
    .goto Un'Goro Crater,45.54,8.72
    >>Talk to |cRXP_FRIENDLY_Larion|r
    .turnin 4148 >>Turn in Bloodpetal Zapper
    .target Larion
    .isOnQuest 4148
step
    .goto Un'Goro Crater,45.54,8.72
    >>Talk to |cRXP_FRIENDLY_Larion|r
    .turnin 4145 >>Turn in Larion and Muigin
    .accept 4147 >>Accept Marvon's Workshop
    .target Larion
    *Marvon's Workshop: keep it, you turn it in when you go to Liv Rizzlefix in The Barrens
    *Marvon's Workshop: needed for quests in The Temple of Atal'Hakkar
step
    .goto Un'Goro Crater,43.95,7.14
    >>Talk to |cRXP_FRIENDLY_Williden Marshal|r
    .turnin 3884 >>Turn in Williden's Journal
    .turnin 3881 >>Turn in Expedition Salvation
    .target Williden Marshal
step
    .goto Un'Goro Crater,43.89,7.24
    >>Talk to |cRXP_FRIENDLY_Hol'anyee Marshal|r
    .turnin 3883 >>Turn in Alien Ecology
    .target Hol'anyee Marshal
step
    .goto Un'Goro Crater,43.50,7.42
    >>Talk to |cRXP_FRIENDLY_Spark Nilminer|r
    .turnin 3882 >>Turn in Roll the Bones
    .target Spark Nilminer
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .turnin 4287 >>Turn in The Eastern Pylon
    .turnin 4285 >>Turn in The Northern Pylon
    .turnin 4288 >>Turn in The Western Pylon
    .accept 4321 >>Accept Making Sense of It
    .turnin 4321 >>Turn in Making Sense of It
    .target J.D. Collie
]])

-- Source: guides/horde/zones/47_50_Undercity.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 47-50 Undercity (H)
#displayname 47-50 Undercity
#next 50-55 Western Plaguelands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,48.71,71.39
    >>|cRXP_WARN_The quests in this guide are for level 47 and up. If you're lower, do another zone of your level first|r
    .xp 47
step
    .goto Undercity,48.71,71.39
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Delivery to Andron Gant: from Jediga in Azshara
    *Better Late Than Never: from Janice's Parcel in Western Plaguelands
    +On my way
step
    .goto Undercity,48.71,71.39
    >>Talk to |cRXP_FRIENDLY_Chemist Cuely|r
    .turnin -3568,1 >>Turn in Seeping Corruption if you have it
    .target Chemist Cuely
    .isOnQuest 3568
step
    .goto Undercity,48.71,71.39
    >>Talk to |cRXP_FRIENDLY_Chemist Cuely|r
    .accept 3569 >>Accept Seeping Corruption
    .target Chemist Cuely
    *Only if you have done Seeping Corruption (3568, done in Azshara)
    .isQuestTurnedIn 3568
step
    .goto Undercity,49.04,70.80
    >>Talk to |cRXP_FRIENDLY_Thersa Windsong|r
    .turnin 3569 >>Turn in Seeping Corruption
    .target Thersa Windsong
    .isOnQuest 3569
step
    .goto Undercity,48.71,71.39
    >>Talk to |cRXP_FRIENDLY_Chemist Cuely|r
    .accept 3570 >>Accept Seeping Corruption
    .target Chemist Cuely
    .isQuestTurnedIn 3569
step
    .goto Undercity,48.71,71.39
    >>Talk to |cRXP_FRIENDLY_Chemist Cuely|r
    .turnin 3570 >>Turn in Seeping Corruption
    .target Chemist Cuely
    .isOnQuest 3570
step
    .goto Undercity,54.81,76.33
    >>Talk to |cRXP_FRIENDLY_Andron Gant|r
    .turnin -3542,1 >>Turn in Delivery to Andron Gant if you have it
    .accept 91734 >>Accept Remote Contact
    .target Andron Gant
    *Remote Contact: keep it, you turn it in when you go to Jediga in Azshara
step
    .goto Undercity,54.81,76.33
    >>Talk to |cRXP_FRIENDLY_Andron Gant|r
    .accept 3564 >>Accept Andron's Payment to Jediga
    .target Andron Gant
    *Andron's Payment to Jediga: keep it, you turn it in when you go to Jediga in Azshara
    *Only if you have done Delivery to Andron Gant (3542, starts in Azshara)
    .isQuestTurnedIn 3542
step
    .goto Undercity,67.74,37.89
    >>Talk to |cRXP_FRIENDLY_Innkeeper Norman|r
    .accept 3784 >>Accept Assisting Arch Druid Runetotem
    .target Innkeeper Norman
    *Assisting Arch Druid Runetotem: keep it, you turn it in when you go to Arch Druid Hamuul Runetotem in Thunder Bluff
step
    .goto Undercity,69.79,43.16
    >>|cRXP_WARN_The next quests are for level 50 and up. If you're lower, do another zone of your level first|r
    .xp 50
step
    .goto Undercity,69.79,43.16
    >>Talk to |cRXP_FRIENDLY_Royal Overseer Bauhaus|r
    .turnin -5023,1 >>Turn in Better Late Than Never if you have it
    .target Royal Overseer Bauhaus
    .isOnQuest 5023
step
    .goto Undercity,69.79,43.16
    >>Talk to |cRXP_FRIENDLY_Royal Overseer Bauhaus|r
    .accept 5049 >>Accept The Jeremiah Blues
    .target Royal Overseer Bauhaus
    *Only if you have done Better Late Than Never (5023, starts in Western Plaguelands)
    .isQuestTurnedIn 5023
step
    .goto Undercity,63.90,44.08
    >>Talk to |cRXP_FRIENDLY_Harbinger Balthazad|r
    .accept 5094 >>Accept A Call to Arms: The Plaguelands!
    .target Harbinger Balthazad
step
    .goto Undercity,67.60,44.16
    >>Talk to |cRXP_FRIENDLY_Jeremiah Payson|r
    .turnin 5049 >>Turn in The Jeremiah Blues
    .target Jeremiah Payson
    .isOnQuest 5049
step
    .goto Undercity,67.60,44.16
    >>Talk to |cRXP_FRIENDLY_Jeremiah Payson|r
    .accept 5050 >>Accept Good Luck Charm
    .target Jeremiah Payson
    *Good Luck Charm: keep it, you turn it in when you go to Janice Felstone in Western Plaguelands
    .isQuestTurnedIn 5049
step
    .goto Tirisfal Glades,83.13,68.94
    >>Talk to |cRXP_FRIENDLY_High Executor Derrington|r
    .turnin 5094 >>Turn in A Call to Arms: The Plaguelands!
    .turnin -5093,1 >>Turn in A Call to Arms: The Plaguelands! if you have it
    .turnin -5095,1 >>Turn in A Call to Arms: The Plaguelands! if you have it
    .target High Executor Derrington
]])

-- Source: guides/horde/zones/47_55_Badlands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 47-55 Badlands (H)
#displayname 47-55 Badlands
#next 56-60 Burning Steppes (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Badlands,2.91,45.60
    >>|cRXP_WARN_The quests in this guide are for level 47 and up. If you're lower, do another zone of your level first|r
    .xp 47
step
    .goto Badlands,2.91,45.60
    >>Talk to |cRXP_FRIENDLY_Gorn|r
    .accept 793 >>Accept Broken Alliances
    .target Gorn
    *Only if you have done Broken Alliances (782, in the 36-45 guide)
    .isQuestTurnedIn 782
step
    .goto Badlands,3.36,48.06
    >>Talk to |cRXP_FRIENDLY_Thal'trak Proudtusk|r
    .turnin -3822,1 >>Turn in Krom'Grul if you have it
    .accept 3821 >>Accept Dreadmaul Rock (level 48)
    .target Thal'trak Proudtusk
    *Dreadmaul Rock: keep it, you turn it in when you go to Sha'ni Proudtusk in Burning Steppes
step
    .goto Badlands,3.33,48.26
    >>Talk to |cRXP_FRIENDLY_Thunderheart|r
    .turnin -3906,1 >>Turn in Disharmony of Flame if you have it
    .target Thunderheart
    .isOnQuest 3906
step
    .goto Badlands,3.74,47.43
    >>Click |cRXP_PICK_WANTED|r
    .accept 4081 >>Accept KILL ON SIGHT: Dark Iron Dwarves (level 48)
    *KILL ON SIGHT: Dark Iron Dwarves: done inside Blackrock Depths. Pick it up now, finish it with a group
step
    .goto Badlands,5.96,47.73
    >>Talk to |cRXP_FRIENDLY_Galamav the Marksman|r
    .accept 3981 >>Accept Commander Gor'shak (level 48)
    .target Galamav the Marksman
    *Commander Gor'shak: keep it, you turn it in when you go to Commander Gor'shak in Blackrock Depths
    *Commander Gor'shak: done inside Blackrock Depths. Pick it up now, finish it with a group
    *Only if you have done Disharmony of Flame (3906, done in Searing Gorge)
    .isQuestTurnedIn 3906
step
    .goto Badlands,81.88,49.46
    >>Kill |cRXP_ENEMY_Blacklash|r (elite, bring help). Loot |cRXP_LOOT_Blacklash's Bindings|r. You need |cRXP_LOOT_Sign of the Earth|r for this, which the quest gives you (Broken Alliances)
    >>Kill |cRXP_ENEMY_Hematus|r (elite, bring help). Loot |cRXP_LOOT_Chains of Hematus|r. You need |cRXP_LOOT_Sign of the Earth|r for this, which the quest gives you (Broken Alliances)
    .complete 793,1
    .complete 793,2
    .use 4640
    .mob Blacklash
    .mob Hematus
    .isOnQuest 793
step
    .goto Badlands,2.91,45.60
    >>Talk to |cRXP_FRIENDLY_Gorn|r
    .turnin 793 >>Turn in Broken Alliances
    .target Gorn
    .isOnQuest 793
step
    .goto Badlands,2.90,47.76
    >>|cRXP_WARN_The next quests are for level 51 and up. If you're lower, do another zone of your level first|r
    .xp 51
step
    .goto Badlands,2.90,47.76
    >>Talk to |cRXP_FRIENDLY_Shadowmage Vivian Lagrave|r
    .turnin -4133,1 >>Turn in Vivian Lagrave if you have it
    .turnin -4769,1 >>Turn in Vivian Lagrave and the Darkstone Tablet if you have it
    .accept 4134 >>Accept Lost Thunderbrew Recipe
    .target Shadowmage Vivian Lagrave
    *Lost Thunderbrew Recipe: done inside Blackrock Depths. Pick it up now, finish it with a group
step
    .goto Badlands,3.02,47.81
    >>Talk to |cRXP_FRIENDLY_Hierophant Theodora Mulvadania|r
    .turnin -4061,1 >>Turn in The Rise of the Machines if you have it
    .target Hierophant Theodora Mulvadania
    .isOnQuest 4061
step
    .goto Badlands,3.02,47.81
    >>Talk to |cRXP_FRIENDLY_Hierophant Theodora Mulvadania|r
    .accept 4062 >>Accept The Rise of the Machines (level 52)
    .target Hierophant Theodora Mulvadania
    *The Rise of the Machines: needed for quests in Blackrock Depths
    *Only if you have done The Rise of the Machines (4061, done in Burning Steppes)
    .isQuestTurnedIn 4061
step
    .goto Badlands,3.33,48.26
    >>Talk to |cRXP_FRIENDLY_Thunderheart|r
    .accept 3907 >>Accept Disharmony of Fire
    .target Thunderheart
    *Disharmony of Fire: done inside Blackrock Depths. Pick it up now, finish it with a group
    *Only if you have done Disharmony of Flame (3906, done in Searing Gorge)
    .isQuestTurnedIn 3906
step
    .goto Badlands,3.94,46.73
    >>Click |cRXP_PICK_KILL ON SIGHT|r
    .accept 4082 >>Accept KILL ON SIGHT: High Ranking Dark Iron Officials
    *KILL ON SIGHT: High Ranking Dark Iron Officials: done inside Blackrock Depths. Pick it up now, finish it with a group
    .isQuestTurnedIn 4081
step
    .goto Badlands,5.88,47.63
    >>Talk to |cRXP_FRIENDLY_Lexlort|r
    .accept 4122 >>Accept Grark Lorkrub (level 52)
    .target Lexlort
    *Grark Lorkrub: keep it, you turn it in when you go to Grark Lorkrub in Burning Steppes
    *Grark Lorkrub: needed for quests in Blackrock Depths
    .isQuestTurnedIn 4082
step
    .goto Badlands,5.88,47.63
    >>Talk to |cRXP_FRIENDLY_Lexlort|r
    .turnin -4121,1 >>Turn in Precarious Predicament if you have it
    .turnin -4983,1 >>Turn in Bijou's Reconnaissance Report if you have it
    .target Lexlort
    .isOnQuest 4121,4983
step
    .goto Badlands,5.81,47.52
    >>Talk to |cRXP_FRIENDLY_Warlord Goretooth|r
    .accept 4132 >>Accept Operation: Death to Angerforge (level 52)
    .target Warlord Goretooth
    *Operation: Death to Angerforge: done inside Blackrock Depths. Pick it up now, finish it with a group
    *Only if you have done Precarious Predicament (4121, starts in Burning Steppes)
    .isQuestTurnedIn 4121
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 4062 >>Turn in The Rise of the Machines
    .target Lotwil Veriatus
    .isOnQuest 4062
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .accept 4063 >>Accept The Rise of the Machines (level 52)
    .target Lotwil Veriatus
    *The Rise of the Machines: done inside Blackrock Depths. Pick it up now, finish it with a group
    .isQuestTurnedIn 4062
]])

-- Source: guides/horde/zones/47_55_Orgrimmar.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 47-55 Orgrimmar (H)
#displayname 47-55 Orgrimmar
#next 51-55 Winterspring (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Orgrimmar,54.10,68.41
    >>|cRXP_WARN_The quests in this guide are for level 47 and up. If you're lower, do another zone of your level first|r
    .xp 47
step
    .goto Orgrimmar,54.10,68.41
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Rise of the Silithid: from Senior Surveyor Fizzledowser in Tanaris
    *Zukk'ash Report: from Hadoken Swiftstrider in Feralas
    *Delivery to Jes'rimon: from Jediga in Azshara
    *Calm Before the Storm: from Alchemist Pestlezugg in Tanaris
    +On my way
step
    .goto Orgrimmar,54.10,68.41
    >>Talk to |cRXP_FRIENDLY_Innkeeper Gryshka|r
    .accept 936 >>Accept Assisting Arch Druid Runetotem
    .target Innkeeper Gryshka
    *Assisting Arch Druid Runetotem: keep it, you turn it in when you go to Arch Druid Hamuul Runetotem in Thunder Bluff
step
    .goto Orgrimmar,55.52,34.08
    >>Talk to |cRXP_FRIENDLY_Jes'rimon|r
    .turnin -3541,1 >>Turn in Delivery to Jes'rimon if you have it
    .accept 91735 >>Accept Remote Contact
    .target Jes'rimon
    *Remote Contact: keep it, you turn it in when you go to Jediga in Azshara
step
    .goto Orgrimmar,55.52,34.08
    >>Talk to |cRXP_FRIENDLY_Jes'rimon|r
    .accept 3563 >>Accept Jes'rimon's Payment to Jediga
    .target Jes'rimon
    *Jes'rimon's Payment to Jediga: keep it, you turn it in when you go to Jediga in Azshara
    *Only if you have done Delivery to Jes'rimon (3541, starts in Azshara)
    .isQuestTurnedIn 3541
step
    .goto Orgrimmar,75.23,34.24
    >>|cRXP_WARN_The next quests are for level 50 and up. If you're lower, do another zone of your level first|r
    .xp 50
step
    .goto Orgrimmar,75.23,34.24
    >>Talk to |cRXP_FRIENDLY_Belgrom Rockmaul|r
    .turnin -91531,1 >>Turn in Revenge Exacted if you have it
    .target Belgrom Rockmaul
    .isOnQuest 91531
step
    .goto Orgrimmar,56.26,46.68
    >>Talk to |cRXP_FRIENDLY_Zilzibin Drumlore|r
    .turnin -32,1 >>Turn in Rise of the Silithid if you have it
    .turnin -4509,1 >>Turn in Calm Before the Storm if you have it
    .target Zilzibin Drumlore
    .isOnQuest 32,4509
step
    .goto Orgrimmar,56.26,46.68
    >>Talk to |cRXP_FRIENDLY_Zilzibin Drumlore|r
    .accept 4511 >>Accept Calm Before the Storm
    .target Zilzibin Drumlore
    *Only if you have done Calm Before the Storm (4509, starts in Tanaris)
    .isQuestTurnedIn 4509
step
    .goto Orgrimmar,56.26,46.68
    >>Talk to |cRXP_FRIENDLY_Zilzibin Drumlore|r
    .turnin -7732,1 >>Turn in Zukk'ash Report if you have it
    .target Zilzibin Drumlore
    .isOnQuest 7732
step
    .goto Orgrimmar,56.26,46.68
    >>Talk to |cRXP_FRIENDLY_Zilzibin Drumlore|r
    .accept 4494 >>Accept March of the Silithid
    .target Zilzibin Drumlore
    *March of the Silithid: keep it, you turn it in when you go to Alchemist Pestlezugg in Tanaris
    *Only if you have done Rise of the Silithid (32, starts in Tanaris)
    .isQuestTurnedIn 32,7732
step
    .goto Orgrimmar,49.58,69.12
    >>Talk to |cRXP_FRIENDLY_Karus|r
    .turnin 4511 >>Turn in Calm Before the Storm
    .target Karus
    .isOnQuest 4511
step
    .goto Orgrimmar,37.68,75.16
    >>Talk to |cRXP_FRIENDLY_Warcaller Gorlach|r
    .accept 5093 >>Accept A Call to Arms: The Plaguelands!
    .target Warcaller Gorlach
    *A Call to Arms: The Plaguelands!: keep it, you turn it in when you go to High Executor Derrington in Tirisfal Glades
step
    .goto Orgrimmar,34.28,39.35
    >>Talk to |cRXP_FRIENDLY_Eitrigg|r
    .turnin -96334,1 >>Turn in Blood Red Bandanas if you have it
    .accept 95283 >>Accept The Missing Kor'kron
    .target Eitrigg
    *The Missing Kor'kron: keep it, you turn it in when you go to Nazeer Bloodpike in Dustwallow Marsh
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -4001,1 >>Turn in What Is Going On? if you have it
    .target Thrall
    .isOnQuest 4001
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .accept 4002 >>Accept The Eastern Kingdoms
    .target Thrall
    *The Eastern Kingdoms: needed for quests in Blackrock Depths
    *Only if you have done What Is Going On? (4001)
    .isQuestTurnedIn 4001
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin 4002 >>Turn in The Eastern Kingdoms
    .target Thrall
    .isOnQuest 4002
step
    .goto Orgrimmar,31.73,37.82
    >>Talk to |cRXP_FRIENDLY_Thrall|r
    .turnin -95483,1 >>Turn in Thrall Needs to Know if you have it
    .target Thrall
    .isOnQuest 95483
step
    .goto Orgrimmar,32.30,35.75
    >>Talk to |cRXP_FRIENDLY_Nazgrel|r
    .accept 96376 >>Accept State Secrets
    .target Nazgrel
    *State Secrets: a quest of Alcaz Prison, done there or close by
    *Only if you have done More Valuable Than Gold (96337)
    .isQuestTurnedIn 96337
step
    .goto Orgrimmar,32.30,35.75
    >>You already carry |cRXP_LOOT_Document Box|r (State Secrets)
    *The arrow points to your next stop
    .complete 96376,1
    .isOnQuest 96376
step
    .goto Orgrimmar,32.30,35.75
    >>Talk to |cRXP_FRIENDLY_Nazgrel|r
    .turnin 96376 >>Turn in State Secrets
    .target Nazgrel
    .isOnQuest 96376
]])

-- Source: guides/horde/zones/48_50_Azshara.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 48-50 Azshara (H)
#displayname 48-50 Azshara
#next 51-55 Azshara (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Azshara,22.26,51.48
    >>|cRXP_WARN_The quests in this guide are for level 48 and up. If you're lower, do another zone of your level first|r
    .xp 48
step
    .goto Azshara,22.26,51.48
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Seeping Corruption: level 49, from Chemist Cuely in Undercity
    +On my way
step
    .goto Azshara,22.26,51.48
    >>Talk to |cRXP_FRIENDLY_Ag'tor Bloodfist|r
    .accept 3505 >>Accept Betrayed
    .target Ag'tor Bloodfist
step
    .goto Azshara,22.56,51.42
    >>Talk to |cRXP_FRIENDLY_Jediga|r
    .turnin -3564,1 >>Turn in Andron's Payment to Jediga if you have it
    .turnin -3562,1 >>Turn in Magatha's Payment to Jediga if you have it
    .turnin -3563,1 >>Turn in Jes'rimon's Payment to Jediga if you have it
    .turnin -91734,1 >>Turn in Remote Contact if you have it
    .turnin -91735,1 >>Turn in Remote Contact if you have it
    .turnin -91737,1 >>Turn in Remote Contact if you have it
    .accept 3517 >>Accept Stealing Knowledge
    .target Jediga
step
    .goto Azshara,22.46,51.89
    >>Talk to |cRXP_FRIENDLY_Izvi Gildfizz|r
    .accept 91568 >>Accept Long Walks on the Beach
    .accept 91569 >>Accept Blue Gold
    .target Izvi Gildfizz
step
    .goto Azshara,35.19,58.02
    >>Open |cRXP_PICK_Tablet of Beth'Amara|r. Loot |cRXP_LOOT_Tablet of Beth'Amara|r (Stealing Knowledge)
    >>Open |cRXP_PICK_Tablet of Markri|r. Loot |cRXP_LOOT_Tablet of Markri|r (Stealing Knowledge)
    .complete 3517,1
    .complete 3517,3
step
    .goto Azshara,37.00,54.50
    >>Open |cRXP_PICK_Tablet of Sael'hai|r. Loot |cRXP_LOOT_Tablet of Sael'hai|r (Stealing Knowledge)
    >>Open |cRXP_PICK_Tablet of Jin'yael|r. Loot |cRXP_LOOT_Tablet of Jin'yael|r (Stealing Knowledge)
    .complete 3517,4
    .complete 3517,2
step
    .goto Azshara,47.26,73.78
    >>Kill |cRXP_ENEMY_Cliff Breaker|r, |cRXP_ENEMY_Cliff Thunderer|r or |cRXP_ENEMY_Cliff Walker|r (elite, bring help) until you get |cRXP_LOOT_Humongous Crystal|r, then use it to start the quest
    .mob Cliff Breaker
    .mob Cliff Thunderer
    .mob Cliff Walker
    .collect 246888,1,91607
    .use 246888
    .accept 91607 >>Accept Pay Dirt! (level 50)
step
    .goto Azshara,47.98,61.03
    >>You already carry |cRXP_LOOT_Humongous Crystal|r (Pay Dirt!)
    *The arrow points to your next stop
    .complete 91607,1
step
    .goto Azshara,47.98,61.03
    >>Open |cRXP_PICK_the First Tide Pool|r. Loot |cRXP_LOOT_Filled Vial Labeled #1|r (Seeping Corruption)
    .complete 3568,1
    .isOnQuest 3568
step
    .goto Azshara,46.61,56.78
    >>Open |cRXP_PICK_Loose Sand|r. Loot |cRXP_LOOT_Highborne Treasure Fragment|r (Long Walks on the Beach)
    .complete 91568,1
step
    .goto Azshara,47.84,51.39
    >>Open |cRXP_PICK_the Second Tide Pool|r. Loot |cRXP_LOOT_Filled Vial Labeled #2|r (Seeping Corruption)
    .complete 3568,2
    .isOnQuest 3568
step
    .goto Azshara,48.65,48.50
    >>Open |cRXP_PICK_the Third Tide Pool|r. Loot |cRXP_LOOT_Filled Vial Labeled #3|r (Seeping Corruption)
    .complete 3568,3
    .isOnQuest 3568
step
    .goto Azshara,47.39,46.20
    >>Open |cRXP_PICK_the Fourth Tide Pool|r. Loot |cRXP_LOOT_Filled Vial Labeled #4|r (Seeping Corruption)
    *Seeping Corruption: keep it, you turn it in when you go to Chemist Cuely in Undercity
    .complete 3568,4
    .isOnQuest 3568
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r
    .accept 86746 >>Accept The Legashi Threat
    .target Ekkal
    *The Legashi Threat: needed for quests in Blackmaw Hold
step
    .goto Azshara,45.27,22.34
    >>Talk to |cRXP_FRIENDLY_Furze|r
    .accept 86799 >>Accept Encroaching Corruption
    .target Furze
step
    .goto Azshara,41.67,19.54
    >>Talk to |cRXP_FRIENDLY_Elder Bramblesnap|r
    .turnin 86799 >>Turn in Encroaching Corruption
    .accept 86804 >>Accept An Unlikely Source
    .target Elder Bramblesnap
step
    .goto Azshara,53.45,21.82
    >>Talk to |cRXP_FRIENDLY_Kim'jael|r
    .accept 3601 >>Accept Kim'jael Indeed!
    .target Kim'jael
step
    .goto Azshara,57.70,21.02
    >>Click |cRXP_PICK_Legashi Cauldron|r
    .turnin 86804 >>Turn in An Unlikely Source
    .accept 86925 >>Accept Toil and Trouble
step
    .goto Azshara,58.46,20.90
    >>Kill |cRXP_ENEMY_Legashi Satyr|r (The Legashi Threat)
    .complete 86746,1
    .mob Legashi Satyr
step
    .goto Azshara,64.46,17.68
    >>Kill |cRXP_ENEMY_Legashi Hellraiser|r, |cRXP_ENEMY_Legashi Soulstealer|r or |cRXP_ENEMY_Legashi Blackguard|r. Loot |cRXP_LOOT_Legashi Firewater Recipe|r (Toil and Trouble)
    .complete 86925,1
    .mob Legashi Hellraiser
    .mob Legashi Soulstealer
    .mob Legashi Blackguard
step
    .goto Azshara,58.35,20.75
    >>Kill |cRXP_ENEMY_Legashi Hellcaller|r (The Legashi Threat)
    .complete 86746,3
    .mob Legashi Hellcaller
step
    .goto Azshara,57.70,21.02
    >>Click |cRXP_PICK_Legashi Cauldron|r
    .turnin 86925 >>Turn in Toil and Trouble
    .accept 86926 >>Accept Felfire Burn, Cauldron Bubble
step
    .goto Azshara,57.79,21.17
    >>Kill |cRXP_ENEMY_Legashi Rogue|r (The Legashi Threat)
    .complete 86746,2
    .mob Legashi Rogue
step
    .goto Azshara,59.62,22.75
    >>Open |cRXP_PICK_Satyrweed Bramble|r. Loot |cRXP_LOOT_Satyrweed|r (Felfire Burn, Cauldron Bubble)
    .complete 86926,1
step
    .goto Azshara,61.45,25.10
    >>Open |cRXP_PICK_Fel Mote|r. Loot |cRXP_LOOT_Fel Mote|r (Felfire Burn, Cauldron Bubble)
    .complete 86926,2
step
    .goto Azshara,58.02,28.18
    >>Kill |cRXP_ENEMY_Blood Elf Surveyor|r (Betrayed)
    >>Kill |cRXP_ENEMY_Blood Elf Reclaimer|r (Betrayed)
    *Betrayed has more parts after this
    +Done here
    .mob Blood Elf Surveyor
    .mob Blood Elf Reclaimer
step
    .goto Azshara,59.53,31.47
    >>Find Magus Rimtori's camp (Betrayed)
    .complete 3505,1
    .complete 3505,2
    .complete 3505,3
step
    .goto Azshara,59.52,31.31
    >>Talk to |cRXP_FRIENDLY_Sin'dorei Tome of Summoning|r
    .turnin 3505 >>Turn in Betrayed
    .accept 91497 >>Accept Seals of the Sin'dorei
    .target Sin'dorei Tome of Summoning
step
    .goto Azshara,57.90,29.10
    >>Open |cRXP_PICK_Kim'jael's Equipment|r. Loot |cRXP_LOOT_Kim'Jael's Scope|r (Kim'jael Indeed!)
    >>Open |cRXP_PICK_Kim'jael's Equipment|r. Loot |cRXP_LOOT_Kim'Jael's Compass|r (Kim'jael Indeed!)
    >>Open |cRXP_PICK_Kim'jael's Equipment|r. Loot |cRXP_LOOT_Kim'Jael's Stuffed Chicken|r (Kim'jael Indeed!)
    >>Open |cRXP_PICK_Kim'jael's Equipment|r. Loot |cRXP_LOOT_Kim'Jael's Wizzlegoober|r (Kim'jael Indeed!)
    >>Kill |cRXP_ENEMY_Magister Hawkhelm|r. Loot |cRXP_LOOT_Seal of the Warrior|r (Seals of the Sin'dorei)
    .complete 3601,2
    .complete 3601,1
    .complete 3601,3
    .complete 3601,4
    .complete 91497,2
    .mob Magister Hawkhelm
step
    .goto Azshara,57.70,21.02
    >>Click |cRXP_PICK_Legashi Cauldron|r
    .turnin 86926 >>Turn in Felfire Burn, Cauldron Bubble
    .accept 86927 >>Accept Running Firewater
step
    .goto Azshara,53.45,21.82
    >>Talk to |cRXP_FRIENDLY_Kim'jael|r
    .turnin 3601 >>Turn in Kim'jael Indeed!
    .accept 5534 >>Accept Kim'jael's "Missing" Equipment
    .target Kim'jael
step
    .goto Azshara,47.67,47.21
    >>Kill |cRXP_ENEMY_Spitelash Myrmidon|r or |cRXP_ENEMY_Spitelash Siren|r. Loot |cRXP_LOOT_Some Rune|r (Kim'jael's "Missing" Equipment)
    .complete 5534,1
    .mob Spitelash Myrmidon
    .mob Spitelash Siren
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r
    .turnin 86746 >>Turn in The Legashi Threat
    .accept 86752 >>Accept Report to Rageroar
    .target Ekkal
    *Report to Rageroar: needed for quests in Blackmaw Hold
step
    .goto Azshara,41.67,19.54
    >>Talk to |cRXP_FRIENDLY_Elder Bramblesnap|r
    .turnin 86927 >>Turn in Running Firewater
    .accept 86812 >>Accept Transmuted Tincture
    .target Elder Bramblesnap
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r
    .turnin 86752 >>Turn in Report to Rageroar
    .accept 86791 >>Accept Missing Blackmaw Scouts
    .target Gatekeeper Rageroar
    *Missing Blackmaw Scouts: needed for quests in Blackmaw Hold
step
    .goto Azshara,53.45,21.82
    >>Talk to |cRXP_FRIENDLY_Kim'jael|r
    .turnin 5534 >>Turn in Kim'jael's "Missing" Equipment
    .target Kim'jael
step
    .goto Azshara,63.01,21.43
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .turnin 86791 >>Turn in Missing Blackmaw Scouts
    .accept 86777 >>Accept Master Feardred
    .target Korsa
    *Master Feardred: needed for quests in Blackmaw Hold
step
    .goto Azshara,61.72,25.42
    >>Kill |cRXP_ENEMY_Master Feardred|r. Loot |cRXP_LOOT_Feardred's Amulet|r (Master Feardred)
    .complete 86777,1
    .mob Master Feardred
step
    .goto Azshara,63.01,21.43
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .turnin 86777 >>Turn in Master Feardred
    .target Korsa
step
    .goto Azshara,66.85,28.94
    >>Kill |cRXP_ENEMY_Lieutenant Suncrest|r. Loot |cRXP_LOOT_Seal of the Warden|r (Seals of the Sin'dorei)
    >>Kill |cRXP_ENEMY_Blood Elf Arcanist|r. Loot |cRXP_LOOT_Mana-Siphoning Wand|r (Blue Gold)
    .complete 91497,1
    .complete 91569,1
    .mob Lieutenant Suncrest
    .mob Blood Elf Arcanist
step
    .goto Azshara,69.85,30.27
    >>Kill |cRXP_ENEMY_Ranger Lydrea|r. Loot |cRXP_LOOT_Seal of the Ranger|r (Seals of the Sin'dorei)
    .complete 91497,3
    .mob Ranger Lydrea
step
    .goto Azshara,59.52,31.31
    >>Talk to |cRXP_FRIENDLY_Sin'dorei Tome of Summoning|r
    .turnin 91497 >>Turn in Seals of the Sin'dorei
    .target Sin'dorei Tome of Summoning
step
    .goto Azshara,51.23,26.37
    >>Kill |cRXP_ENEMY_Thunderhead Skystormer|r or |cRXP_ENEMY_Mosshoof Courser|r. You need |cRXP_LOOT_Satyrweed Tincture|r for this, which the quest gives you (Transmuted Tincture)
    .complete 86812,1
    .use 235509
    .mob Thunderhead Skystormer
    .mob Mosshoof Courser
step
    .goto Azshara,41.67,19.54
    >>Talk to |cRXP_FRIENDLY_Elder Bramblesnap|r
    .turnin 86812 >>Turn in Transmuted Tincture
    .accept 86813 >>Accept Potential Panacea
    .target Elder Bramblesnap
step
    .goto Azshara,45.27,22.34
    >>Talk to |cRXP_FRIENDLY_Furze|r or do what the quest asks there (Potential Panacea)
    .complete 86813,1
    .use 235510
    .target Furze
step
    .goto Azshara,41.67,19.54
    >>Talk to |cRXP_FRIENDLY_Elder Bramblesnap|r
    .turnin 86813 >>Turn in Potential Panacea
    .target Elder Bramblesnap
step
    .goto Azshara,22.56,51.42
    >>Talk to |cRXP_FRIENDLY_Jediga|r
    .turnin 3517 >>Turn in Stealing Knowledge
    .accept 3518 >>Accept Delivery to Magatha Grimtotem
    .accept 3541 >>Accept Delivery to Jes'rimon
    .accept 3542 >>Accept Delivery to Andron Gant
    .accept 3561 >>Accept Delivery to Archmage Xylem
    .target Jediga
    *Delivery to Magatha Grimtotem: keep it, you turn it in when you go to Magatha Grimtotem in Thunder Bluff
    *Delivery to Jes'rimon: keep it, you turn it in when you go to Jes'rimon in Orgrimmar
    *Delivery to Andron Gant: keep it, you turn it in when you go to Andron Gant in Undercity
step
    .goto Azshara,29.25,40.21
    >>Talk to |cRXP_FRIENDLY_Archmage Xylem|r
    .turnin 3561 >>Turn in Delivery to Archmage Xylem
    .accept 3565 >>Accept Xylem's Payment to Jediga
    .target Archmage Xylem
step
    .goto Azshara,22.56,51.42
    >>Talk to |cRXP_FRIENDLY_Jediga|r
    .turnin 3565 >>Turn in Xylem's Payment to Jediga
    .target Jediga
step
    .goto Azshara,22.46,51.89
    >>Talk to |cRXP_FRIENDLY_Izvi Gildfizz|r
    .turnin 91569 >>Turn in Blue Gold
    .turnin 91568 >>Turn in Long Walks on the Beach
    .turnin 91607 >>Turn in Pay Dirt!
    .target Izvi Gildfizz
]])

-- Source: guides/horde/zones/48_50_Dustwallow_Marsh.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 48-50 Dustwallow Marsh (H)
#displayname 48-50 Dustwallow Marsh
#next 51-55 Un'Goro Crater (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Dustwallow Marsh,31.11,66.14
    >>|cRXP_WARN_The quests in this guide are for level 48 and up. If you're lower, do another zone of your level first|r
    .xp 48
step
    .goto Dustwallow Marsh,31.11,66.14
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Cortello's Riddle: from A Soggy Scroll in Swamp of Sorrows
    +On my way
step
    .goto Dustwallow Marsh,31.11,66.14
    >>Click |cRXP_PICK_Musty Scroll|r
    .turnin -625,1 >>Turn in Cortello's Riddle if you have it
    .isOnQuest 625
step
    .goto Dustwallow Marsh,31.11,66.14
    >>Click |cRXP_PICK_Musty Scroll|r
    .accept 626 >>Accept Cortello's Riddle
    *Cortello's Riddle: keep it, you turn it in when you go to Cortello's Treasure in The Hinterlands
    *Only if you have done Cortello's Riddle (625, starts in Swamp of Sorrows)
    .isQuestTurnedIn 625
step
    .goto Dustwallow Marsh,35.21,30.66
    >>Talk to |cRXP_FRIENDLY_Nazeer Bloodpike|r
    .turnin -95283,1 >>Turn in The Missing Kor'kron if you have it
    .accept 95284 >>Accept The Elite of the Elite
    .target Nazeer Bloodpike
    *The Elite of the Elite: needed for quests in Alcaz Prison
step
    .goto Dustwallow Marsh,70.30,18.85
    >>Talk to |cRXP_FRIENDLY_Sergeant Ulka|r
    .turnin 95284 >>Turn in The Elite of the Elite
    .accept 95285 >>Accept Right Place, Wrong Time
    .target Sergeant Ulka
    *Right Place, Wrong Time: needed for quests in Alcaz Prison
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
    *No Orc Left Behind: keep it, you turn it in when you go to Commander Folkar in Alcaz Prison
    *Blood Red Bandanas: keep it, you turn it in when you go to Eitrigg in Orgrimmar
    *No Orc Left Behind: done inside Alcaz Prison. Pick it up now, finish it with a group
    *A Little Payback: done inside Alcaz Prison. Pick it up now, finish it with a group
    *Blood Red Bandanas: done inside Alcaz Prison. Pick it up now, finish it with a group
step
    .goto Dustwallow Marsh,70.43,19.08
    >>Talk to |cRXP_FRIENDLY_Dead Orc|r
    .accept 95483 >>Accept Thrall Needs to Know
    .target Dead Orc
    *Thrall Needs to Know: keep it, you turn it in when you go to Thrall in Orgrimmar
    *Thrall Needs to Know: a quest of Alcaz Prison, done there or close by
    *Only if you have done Bad News for Folkar (96369)
    .isQuestTurnedIn 96369
]])

-- Source: guides/horde/zones/49_50_Burning_Steppes.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 49-50 Burning Steppes (H)
#displayname 49-50 Burning Steppes
#next 51-55 Burning Steppes (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Burning Steppes,28.96,28.93
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Dreadmaul Rock: from Thal'trak Proudtusk in Badlands
    +On my way
step
    .goto Burning Steppes,28.96,28.93
    >>Click |cRXP_PICK_Book|r
    .accept 81953 >>Accept Stonewrought Design
step
    .goto Burning Steppes,28.96,28.93
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Stonewrought Design|r (Stonewrought Design)
    *Stonewrought Design: keep it, you turn it in when you go to Owen Thadd in Undercity
    .complete 81953,1
step
    .goto Burning Steppes,28.96,28.93
    >>|cRXP_WARN_The next quests are for level 49 and up. If you're lower, do another zone of your level first|r
    .xp 49
step
    .goto Burning Steppes,28.96,28.93
    >>Talk to |cRXP_FRIENDLY_Franclorn Forgewright|r
    .accept 3801 >>Accept Dark Iron Legacy
    .turnin 3801 >>Turn in Dark Iron Legacy
    .accept 3802 >>Accept Dark Iron Legacy
    .target Franclorn Forgewright
    *Dark Iron Legacy: keep it, you turn it in when you go to Monument of Franclorn Forgewright in Blackrock Depths
    *Dark Iron Legacy: needed for quests in Blackrock Depths
    *Dark Iron Legacy: done inside Blackrock Depths. Pick it up now, finish it with a group
step
    .goto Burning Steppes,65.15,23.91
    >>Talk to |cRXP_FRIENDLY_Maxwort Uberglint|r
    .accept 4296 >>Accept Tablet of the Seven (level 50)
    .target Maxwort Uberglint
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .accept 4726 >>Accept Broodling Essence (level 50)
    .target Tinkee Steamboil
    *Broodling Essence: needed for quests in Blackrock Spire, Scholomance
step
    .goto Burning Steppes,66.06,21.95
    >>Talk to |cRXP_FRIENDLY_Yuka Screwspigot|r
    .turnin -4324,1 >>Turn in Yuka Screwspigot if you have it
    .accept 4136 >>Accept Ribbly Screwspigot
    .target Yuka Screwspigot
    *Ribbly Screwspigot: done inside Blackrock Depths. Pick it up now, finish it with a group
step
    .goto Burning Steppes,81.01,28.20
    >>Open |cRXP_PICK_Broodling Essence|r. Loot |cRXP_LOOT_Broodling Essence|r. You need |cRXP_LOOT_Draco-Incarcinatrix 900|r for this, which the quest gives you (Broodling Essence)
    .complete 4726,1
    .use 12284
step
    .goto Burning Steppes,80.01,45.38
    >>Talk to |cRXP_FRIENDLY_Sha'ni Proudtusk|r
    .turnin -3821,1 >>Turn in Dreadmaul Rock if you have it
    .target Sha'ni Proudtusk
    .isOnQuest 3821
step
    .goto Burning Steppes,80.01,45.38
    >>Talk to |cRXP_FRIENDLY_Sha'ni Proudtusk|r
    .accept 3822 >>Accept Krom'Grul
    .target Sha'ni Proudtusk
    *Only if you have done Dreadmaul Rock (3821, starts in Badlands)
    .isQuestTurnedIn 3821
step
    .goto Burning Steppes,79.66,47.43
    >>Kill |cRXP_ENEMY_Krom'Grul|r. Loot |cRXP_LOOT_Sha'ni's Nose-Ring|r (Krom'Grul)
    *Krom'Grul: keep it, you turn it in when you go to Thal'trak Proudtusk in Badlands
    .complete 3822,1
    .mob Krom'Grul
    .isOnQuest 3822
step
    .goto Burning Steppes,54.12,40.76
    >>Open |cRXP_PICK_Tablet of the Seven|r. Loot |cRXP_LOOT_Tablet Transcript|r (Tablet of the Seven)
    .complete 4296,1
step
    .goto Burning Steppes,65.15,23.91
    >>Talk to |cRXP_FRIENDLY_Maxwort Uberglint|r
    .turnin 4296 >>Turn in Tablet of the Seven
    .target Maxwort Uberglint
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4726 >>Turn in Broodling Essence
    .target Tinkee Steamboil
]])

-- Source: guides/horde/zones/50_55_Western_Plaguelands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 46-50
<< Horde
#name 50-55 Western Plaguelands (H)
#displayname 50-55 Western Plaguelands
#next 57-60 Western Plaguelands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Western Plaguelands,53.73,64.66
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Scarlet Diversions: level 50, from High Executor Derrington in Tirisfal Glades
    *Target: Felstone Field: level 50, from Shadow Priestess Vandis in Tirisfal Glades
    *Skeletal Fragments: level 55, from Apothecary Dithers in Tirisfal Glades
    *Good Luck Charm: from Jeremiah Payson in Undercity
    *A Plague Upon Thee: from Mickey Levine in Tirisfal Glades
    *Auntie Marlene: from Pamela Redpath in Eastern Plaguelands
    +On my way
step
    .goto Western Plaguelands,53.73,64.66
    >>Talk to |cRXP_FRIENDLY_Mulgris Deepriver|r
    .accept 4984 >>Accept The Wildlife Suffers Too (level 51)
    .target Mulgris Deepriver
step
    .goto Western Plaguelands,36.93,57.41
    >>Kill |cRXP_ENEMY_Cauldron Lord Bilemaw|r. Loot |cRXP_LOOT_Felstone Field Cauldron Key|r (Target: Felstone Field)
    .complete 5229,1
    .mob Cauldron Lord Bilemaw
    .isOnQuest 5229
step
    .goto Western Plaguelands,37.25,56.78
    >>Click |cRXP_PICK_Scourge Cauldron|r
    .turnin 5229 >>Turn in Target: Felstone Field
    .isOnQuest 5229
step
    .goto Western Plaguelands,37.25,56.78
    >>Click |cRXP_PICK_Scourge Cauldron|r
    .accept 5230 >>Accept Return to the Bulwark
    .isQuestTurnedIn 5229
step
    .goto Tirisfal Glades,83.04,71.91
    >>Talk to |cRXP_FRIENDLY_Shadow Priestess Vandis|r
    .turnin 5230 >>Turn in Return to the Bulwark
    .target Shadow Priestess Vandis
    .isOnQuest 5230
step
    .goto Tirisfal Glades,83.04,71.91
    >>Talk to |cRXP_FRIENDLY_Shadow Priestess Vandis|r
    .accept 5231 >>Accept Target: Dalson's Tears
    .target Shadow Priestess Vandis
    .isQuestTurnedIn 5230
step
    .goto Western Plaguelands,38.40,54.05
    >>Talk to |cRXP_FRIENDLY_Janice Felstone|r
    .turnin -5050,1 >>Turn in Good Luck Charm if you have it
    .accept 5021 >>Accept Better Late Than Never
    .target Janice Felstone
step
    .goto Western Plaguelands,38.40,54.05
    >>Talk to |cRXP_FRIENDLY_Janice Felstone|r
    .accept 5051 >>Accept Two Halves Become One
    .target Janice Felstone
    *Only if you have done Good Luck Charm (5050, starts in Undercity)
    .isQuestTurnedIn 5050
step
    .goto Western Plaguelands,38.40,54.05
    >>Get |cRXP_LOOT_Good Luck Charm|r. Check the quest log for where (Two Halves Become One)
    *The arrow points to your next stop
    .complete 5051,1
    .isOnQuest 5051
step
    .goto Western Plaguelands,38.40,54.05
    >>Talk to |cRXP_FRIENDLY_Janice Felstone|r
    .turnin 5051 >>Turn in Two Halves Become One
    .target Janice Felstone
    .isOnQuest 5051
step
    .goto Western Plaguelands,38.73,55.24
    >>Click |cRXP_PICK_Janice's Parcel|r
    .turnin 5021 >>Turn in Better Late Than Never
    .accept 5023 >>Accept Better Late Than Never
    *Better Late Than Never: keep it, you turn it in when you go to Royal Overseer Bauhaus in Undercity
step
    .goto Western Plaguelands,40.71,52.73
    >>Go to |cRXP_PICK_Command Tent|r and do what the quest asks (Scarlet Diversions)
    .complete 5096,1
    .use 12807
    .isOnQuest 5096
step
    .goto Western Plaguelands,46.11,52.61
    >>Kill |cRXP_ENEMY_Cauldron Lord Malvinious|r. Loot |cRXP_LOOT_Dalson's Tears Cauldron Key|r (Target: Dalson's Tears)
    .complete 5231,1
    .mob Cauldron Lord Malvinious
    .isOnQuest 5231
step
    .goto Western Plaguelands,46.18,51.90
    >>Click |cRXP_PICK_Scourge Cauldron|r
    .turnin 5231 >>Turn in Target: Dalson's Tears
    .isOnQuest 5231
step
    .goto Western Plaguelands,46.18,51.90
    >>Click |cRXP_PICK_Scourge Cauldron|r
    .accept 5232 >>Accept Return to the Bulwark
    .isQuestTurnedIn 5231
step
    .goto Western Plaguelands,47.80,50.67
    >>Click |cRXP_PICK_Mrs. Dalson's Diary|r
    .accept 5058 >>Accept Mrs. Dalson's Diary (level 52)
    .turnin 5058 >>Turn in Mrs. Dalson's Diary
step
    .goto Western Plaguelands,47.35,49.63
    >>Click |cRXP_PICK_Locked Cabinet|r
    .accept 5060 >>Accept Locked Away (level 52)
step
    .goto Western Plaguelands,48.23,49.67
    >>Kill |cRXP_ENEMY_Farmer Dalson|r. Loot |cRXP_LOOT_Dalson Cabinet Key|r (Locked Away)
    .complete 5060,1
    .mob Farmer Dalson
step
    .goto Western Plaguelands,47.35,49.63
    >>Click |cRXP_PICK_Locked Cabinet|r
    .turnin 5060 >>Turn in Locked Away
step
    .goto Western Plaguelands,46.52,44.91
    >>Kill |cRXP_ENEMY_Diseased Wolf|r (The Wildlife Suffers Too)
    .complete 4984,1
    .mob Diseased Wolf
step
    .goto Western Plaguelands,48.34,31.99
    >>Click |cRXP_PICK_Termite Barrel|r
    .turnin -5902,1 >>Turn in A Plague Upon Thee if you have it
    .isOnQuest 5902
step
    .goto Western Plaguelands,48.34,31.99
    >>Click |cRXP_PICK_Termite Barrel|r
    .accept 6390 >>Accept A Plague Upon Thee
    *A Plague Upon Thee: keep it, you turn it in when you go to Mickey Levine in Tirisfal Glades
    *Only if you have done A Plague Upon Thee (5902, starts in Tirisfal Glades)
    .isQuestTurnedIn 5902
step
    .goto Tirisfal Glades,83.13,68.94
    >>Talk to |cRXP_FRIENDLY_High Executor Derrington|r
    .turnin 5096 >>Turn in Scarlet Diversions
    .target High Executor Derrington
    .isOnQuest 5096
step
    .goto Tirisfal Glades,83.04,71.91
    >>Talk to |cRXP_FRIENDLY_Shadow Priestess Vandis|r
    .turnin 5232 >>Turn in Return to the Bulwark
    .target Shadow Priestess Vandis
    .isOnQuest 5232
step
    .goto Tirisfal Glades,83.04,71.91
    >>Talk to |cRXP_FRIENDLY_Shadow Priestess Vandis|r
    .accept 5233 >>Accept Target: Writhing Haunt
    .target Shadow Priestess Vandis
    .isQuestTurnedIn 5232
step
    .goto Western Plaguelands,42.97,83.55
    >>Talk to |cRXP_FRIENDLY_Argent Officer Pureheart|r
    .accept 5401 >>Accept Argent Dawn Commission
    .turnin 5401 >>Turn in Argent Dawn Commission
    .target Argent Officer Pureheart
step
    .goto Western Plaguelands,49.17,78.57
    >>Talk to |cRXP_FRIENDLY_Marlene Redpath|r
    .accept 5142 >>Accept Little Pamela
    .target Marlene Redpath
    *Little Pamela: keep it, you turn it in when you go to Pamela Redpath in Eastern Plaguelands
step
    .goto Western Plaguelands,52.88,66.08
    >>Kill |cRXP_ENEMY_Cauldron Lord Razarch|r. Loot |cRXP_LOOT_Writhing Haunt Cauldron Key|r (Target: Writhing Haunt)
    .complete 5233,1
    .mob Cauldron Lord Razarch
    .isOnQuest 5233
step
    .goto Western Plaguelands,53.02,65.61
    >>Click |cRXP_PICK_Scourge Cauldron|r
    .turnin 5233 >>Turn in Target: Writhing Haunt
    .isOnQuest 5233
step
    .goto Western Plaguelands,53.02,65.61
    >>Click |cRXP_PICK_Scourge Cauldron|r
    .accept 5234 >>Accept Return to the Bulwark
    .isQuestTurnedIn 5233
step
    .goto Western Plaguelands,53.73,64.66
    >>Talk to |cRXP_FRIENDLY_Mulgris Deepriver|r
    .turnin 4984 >>Turn in The Wildlife Suffers Too
    .target Mulgris Deepriver
step
    .goto Tirisfal Glades,83.04,71.91
    >>Talk to |cRXP_FRIENDLY_Shadow Priestess Vandis|r
    .turnin 5234 >>Turn in Return to the Bulwark
    .target Shadow Priestess Vandis
    .isOnQuest 5234
step
    .goto Tirisfal Glades,83.04,71.91
    >>|cRXP_WARN_The next quests are for level 53 and up. If you're lower, do another zone of your level first|r
    .xp 53
step
    .goto Tirisfal Glades,83.04,71.91
    >>Talk to |cRXP_FRIENDLY_Shadow Priestess Vandis|r
    .accept 5235 >>Accept Target: Gahrron's Withering
    .target Shadow Priestess Vandis
    .isQuestTurnedIn 5234
step
    .goto Tirisfal Glades,83.13,68.94
    >>Talk to |cRXP_FRIENDLY_High Executor Derrington|r
    .accept 5098 >>Accept All Along the Watchtowers
    .target High Executor Derrington
    *All Along the Watchtowers: needed for quests in Scholomance
    .isQuestTurnedIn 5096
step
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .turnin -5941,1 >>Turn in Return to Chromie if you have it
    .accept 4971 >>Accept A Matter of Time
    .target Chromie
step
    .goto Western Plaguelands,44.60,68.54
    >>Kill |cRXP_ENEMY_Skeletal Acolyte|r, |cRXP_ENEMY_Skeletal Executioner|r or |cRXP_ENEMY_Skeletal Warlord|r (elite, bring help). Loot |cRXP_LOOT_Skeletal Fragments|r (Skeletal Fragments)
    *Skeletal Fragments: keep it, you turn it in when you go to Apothecary Dithers in Tirisfal Glades
    .complete 964,1
    .mob Skeletal Acolyte
    .mob Skeletal Executioner
    .mob Skeletal Warlord
    .isOnQuest 964
step
    .goto Western Plaguelands,48.26,65.77
    >>Kill |cRXP_ENEMY_Temporal Parasite|r. You need |cRXP_LOOT_Temporal Displacer|r for this, which the quest gives you (A Matter of Time)
    .complete 4971,1
    .use 12627
    .mob Temporal Parasite
step
    .goto Western Plaguelands,53.73,64.66
    >>Talk to |cRXP_FRIENDLY_Mulgris Deepriver|r
    .accept 4985 >>Accept The Wildlife Suffers Too
    .target Mulgris Deepriver
step
    .goto Western Plaguelands,62.18,59.06
    >>Kill |cRXP_ENEMY_Cauldron Lord Soulwrath|r. Loot |cRXP_LOOT_Gahrron's Withering Cauldron Key|r (Target: Gahrron's Withering)
    .complete 5235,1
    .mob Cauldron Lord Soulwrath
    .isOnQuest 5235
step
    .goto Western Plaguelands,62.54,58.47
    >>Click |cRXP_PICK_Scourge Cauldron|r
    .turnin 5235 >>Turn in Target: Gahrron's Withering
    .isOnQuest 5235
step
    .goto Western Plaguelands,62.54,58.47
    >>Click |cRXP_PICK_Scourge Cauldron|r
    .accept 5236 >>Accept Return to the Bulwark
    *Return to the Bulwark: keep it, you turn it in when you go to Shadow Priestess Vandis in Tirisfal Glades
    .isQuestTurnedIn 5235
step
    .goto Western Plaguelands,70.09,44.12
    >>Talk to |cRXP_FRIENDLY_Fallen Skyborne|r
    .accept 7790 >>Accept River Ends
    .target Fallen Skyborne
    *River Ends: keep it, you turn it in when you go to Argent Wayfinder in Eastern Plaguelands
step
    .goto Western Plaguelands,63.73,49.75
    >>Kill |cRXP_ENEMY_Diseased Grizzly|r (The Wildlife Suffers Too)
    .complete 4985,1
    .mob Diseased Grizzly
step
    .goto Western Plaguelands,53.73,64.66
    >>Talk to |cRXP_FRIENDLY_Mulgris Deepriver|r
    .turnin 4985 >>Turn in The Wildlife Suffers Too
    .accept 4987 >>Accept Glyphed Oaken Branch
    .target Mulgris Deepriver
    *Glyphed Oaken Branch: keep it, you turn it in when you go to Nara Wildmane in Thunder Bluff
step
    .goto Western Plaguelands,49.17,78.57
    >>Talk to |cRXP_FRIENDLY_Marlene Redpath|r
    .turnin -5152,1 >>Turn in Auntie Marlene if you have it
    .target Marlene Redpath
    .isOnQuest 5152
step
    .goto Western Plaguelands,49.17,78.57
    >>Talk to |cRXP_FRIENDLY_Marlene Redpath|r
    .accept 5153 >>Accept A Strange Historian
    .target Marlene Redpath
    *Only if you have done Auntie Marlene (5152, starts in Eastern Plaguelands)
    .isQuestTurnedIn 5152
step
    .goto Western Plaguelands,49.70,76.76
    >>Open |cRXP_PICK_Joseph Redpath's Monument|r. Loot |cRXP_LOOT_Joseph's Wedding Ring|r (A Strange Historian)
    .complete 5153,1
    .isOnQuest 5153
step
    .goto Western Plaguelands,46.62,71.05
    >>Go to |cRXP_PICK_Andorhal Tower Four|r and do what the quest asks (All Along the Watchtowers)
    .complete 5098,4
    .use 12815
    .target Andorhal Tower Four
    .isOnQuest 5098
step
    .goto Western Plaguelands,40.05,71.60
    >>Go to |cRXP_PICK_Andorhal Tower One|r and do what the quest asks (All Along the Watchtowers)
    .complete 5098,1
    .use 12815
    .target Andorhal Tower One
    .isOnQuest 5098
step
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .turnin 4971 >>Turn in A Matter of Time
    .accept 4972 >>Accept Counting Out Time
    .target Chromie
step
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .turnin 5153 >>Turn in A Strange Historian
    .target Chromie
    .isOnQuest 5153
step
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .accept 5154 >>Accept The Annals of Darrowshire
    .target Chromie
    .isQuestTurnedIn 5153
step
    .goto Western Plaguelands,43.37,69.51
    >>Open |cRXP_PICK_Musty Tome|r. Loot |cRXP_LOOT_Annals of Darrowshire|r (The Annals of Darrowshire)
    .complete 5154,1
    .isOnQuest 5154
step
    .goto Western Plaguelands,42.69,69.60
    >>Open |cRXP_PICK_Small Lockbox|r. Loot |cRXP_LOOT_Andorhal Watch|r (Counting Out Time)
    .complete 4972,1
step
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .turnin 4972 >>Turn in Counting Out Time
    .target Chromie
step
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .turnin 5154 >>Turn in The Annals of Darrowshire
    .target Chromie
    .isOnQuest 5154
step
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .accept 5210 >>Accept Brother Carlin
    .target Chromie
    *Brother Carlin: keep it, you turn it in when you go to Carlin Redpath in Eastern Plaguelands
    .isQuestTurnedIn 5154
step
    .goto Western Plaguelands,42.33,66.24
    >>Go to |cRXP_PICK_Andorhal Tower Two|r and do what the quest asks (All Along the Watchtowers)
    .complete 5098,2
    .use 12815
    .target Andorhal Tower Two
    .isOnQuest 5098
step
    .goto Western Plaguelands,44.30,63.25
    >>Go to |cRXP_PICK_Andorhal Tower Three|r and do what the quest asks (All Along the Watchtowers)
    *All Along the Watchtowers: keep it, you turn it in when you go to High Executor Derrington in Tirisfal Glades
    .complete 5098,3
    .use 12815
    .target Andorhal Tower Three
    .isOnQuest 5098
step
    .goto Western Plaguelands,51.92,28.06
    >>Talk to |cRXP_FRIENDLY_Kirsta Deepshadow|r
    .accept 6004 >>Accept Unfinished Business
    .target Kirsta Deepshadow
step
    .goto Western Plaguelands,52.77,37.56
    >>Kill |cRXP_ENEMY_Scarlet Mage|r (Unfinished Business)
    .complete 6004,3
    .mob Scarlet Mage
step
    .goto Western Plaguelands,51.89,44.61
    >>Kill |cRXP_ENEMY_Scarlet Medic|r (Unfinished Business)
    >>Kill |cRXP_ENEMY_Scarlet Hunter|r (Unfinished Business)
    .complete 6004,1
    .complete 6004,2
    .mob Scarlet Medic
    .mob Scarlet Hunter
step
    .goto Western Plaguelands,50.76,40.47
    >>Kill |cRXP_ENEMY_Scarlet Knight|r (Unfinished Business)
    .complete 6004,4
    .mob Scarlet Knight
step
    .goto Western Plaguelands,51.92,28.06
    >>Talk to |cRXP_FRIENDLY_Kirsta Deepshadow|r
    .turnin 6004 >>Turn in Unfinished Business
    .accept 6023 >>Accept Unfinished Business
    .target Kirsta Deepshadow
step
    .goto Western Plaguelands,55.15,23.62
    >>Kill |cRXP_ENEMY_Cavalier Durgen|r (Unfinished Business)
    .complete 6023,2
    .mob Cavalier Durgen
step
    .goto Western Plaguelands,57.83,36.10
    >>Kill |cRXP_ENEMY_Huntsman Radley|r (Unfinished Business)
    .complete 6023,1
    .mob Huntsman Radley
step
    .goto Western Plaguelands,51.92,28.06
    >>Talk to |cRXP_FRIENDLY_Kirsta Deepshadow|r
    .turnin 6023 >>Turn in Unfinished Business
    .accept 6025 >>Accept Unfinished Business
    .target Kirsta Deepshadow
step
    .goto Western Plaguelands,45.81,18.25
    >>Overlook Hearthglen from a high vantage point (Unfinished Business)
    .complete 6025,1
step
    .goto Western Plaguelands,51.92,28.06
    >>Talk to |cRXP_FRIENDLY_Kirsta Deepshadow|r
    .turnin 6025 >>Turn in Unfinished Business
    .target Kirsta Deepshadow
]])

-- Source: guides/horde/zones/51_55_Azshara.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 51-55 Azshara (H)
#displayname 51-55 Azshara
#next 57-60 Azshara (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Azshara,63.01,21.43
    >>|cRXP_WARN_The quests in this guide are for level 51 and up. If you're lower, do another zone of your level first|r
    .xp 51
step
    .goto Azshara,63.01,21.43
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Blackmaw Counter-Offensive: level 52, from Gorn One Eye in Felwood
    +On my way
step
    .goto Azshara,63.01,21.43
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .accept 86792 >>Accept Thinning Their Forces
    .target Korsa
    *Thinning Their Forces: needed for quests in Blackmaw Hold
    *Only if you have done Missing Blackmaw Scouts (86791, in the 48-50 guide)
    .isQuestTurnedIn 86791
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
    .isOnQuest 86792
step
    .goto Azshara,66.75,18.80
    >>Go to |cRXP_PICK_Prince Halanox|r and do what the quest asks (Blackmaw Counter-Offensive)
    .complete 86814,1
    .use 235518
    .target Prince Halanox
    .isOnQuest 86814
step
    .goto Azshara,66.58,14.58
    >>Talk to |cRXP_FRIENDLY_Graal|r
    .accept 86796 >>Accept Later, Satyr
    .target Graal
step
    .goto Azshara,62.67,17.89
    >>Help Graal break out of Legashi Stronghold (Later, Satyr)
    .complete 86796,1
step
    .goto Azshara,63.01,21.43
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .turnin 86796 >>Turn in Later, Satyr
    .target Korsa
step
    .goto Azshara,63.01,21.43
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .turnin 86792 >>Turn in Thinning Their Forces
    .target Korsa
    .isOnQuest 86792
step
    .goto Azshara,63.01,21.43
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .accept 86797 >>Accept Return to Rageroar
    .target Korsa
    *Return to Rageroar: needed for quests in Blackmaw Hold
    *Only if you have done Master Feardred (86777, in the 48-50 guide)
    .isQuestTurnedIn 86777
step
    .goto Azshara,59.52,31.31
    >>Talk to |cRXP_FRIENDLY_Sin'dorei Tome of Summoning|r
    .accept 91500 >>Accept An Explosive Gambit
    .target Sin'dorei Tome of Summoning
    *Only if you have done Seals of the Sin'dorei (91497, in the 48-50 guide)
    .isQuestTurnedIn 91497
step
    .goto Azshara,59.52,31.31
    >>Talk to |cRXP_FRIENDLY_Sin'dorei Tome of Summoning|r
    .accept 91538 >>Accept Sin'dorei Tome of Summoning
    .target Sin'dorei Tome of Summoning
step
    .goto Azshara,59.51,31.37
    >>Kill |cRXP_ENEMY_Magus Rimtori|r. Loot |cRXP_LOOT_Head of Magus Rimtori|r (An Explosive Gambit)
    .complete 91500,1
    .mob Magus Rimtori
    .isOnQuest 91500
step
    .goto Azshara,35.80,26.40
    >>Kill |cRXP_ENEMY_Legashi Slayer|r or |cRXP_ENEMY_Legashi Satyr|r until you get |cRXP_LOOT_Feathered Charm Necklace|r, then use it to start the quest
    .mob Legashi Slayer
    .mob Legashi Satyr
    .collect 249698,1,92070
    .use 249698
    .accept 92070 >>Accept A Lost Memento
    *A Lost Memento: a quest of Blackmaw Hold, done there or close by
step
    .goto Azshara,41.31,20.10
    >>You already carry |cRXP_LOOT_Feathered Charm Necklace|r (A Lost Memento)
    *The arrow points to your next stop
    .complete 92070,1
step
    .goto Azshara,41.31,20.10
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Nok|r
    .accept 92066 >>Accept The Twin Bears
    .target Lorekeeper Nok
    *The Twin Bears: done inside Blackmaw Hold. Pick it up now, finish it with a group
step
    .goto Azshara,43.17,18.09
    >>Talk to |cRXP_FRIENDLY_Unele|r
    .turnin 92070 >>Turn in A Lost Memento
    .target Unele
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r
    .turnin 86797 >>Turn in Return to Rageroar
    .target Gatekeeper Rageroar
    .isOnQuest 86797
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r
    .accept 86798 >>Accept Timbermaw Reinforcements
    .target Gatekeeper Rageroar
    *Timbermaw Reinforcements: keep it, you turn it in when you go to Gorn One Eye in Felwood
    *Timbermaw Reinforcements: needed for quests in Blackmaw Hold
    .isQuestTurnedIn 86797
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r
    .turnin 86814 >>Turn in Blackmaw Counter-Offensive
    .target Gatekeeper Rageroar
    .isOnQuest 86814
step
    .goto Azshara,22.56,51.42
    >>Talk to |cRXP_FRIENDLY_Jediga|r
    .turnin 91538 >>Turn in Sin'dorei Tome of Summoning
    .accept 91547 >>Accept Sin'dorei Tome of Summoning
    .accept 92346 >>Accept Beneath Nordrassil
    .target Jediga
    *Sin'dorei Tome of Summoning: keep it, you turn it in when you go to Zevrost in Orgrimmar
    *Beneath Nordrassil: keep it, you turn it in when you go to Nara Wildmane in Thunder Bluff
    *Beneath Nordrassil: needed for quests in Blackmaw Hold
step
    .goto Azshara,22.26,51.48
    >>Talk to |cRXP_FRIENDLY_Ag'tor Bloodfist|r
    .turnin 91500 >>Turn in An Explosive Gambit
    .target Ag'tor Bloodfist
    .isOnQuest 91500
step
    .goto Azshara,22.26,51.48
    >>Talk to |cRXP_FRIENDLY_Ag'tor Bloodfist|r
    .accept 91531 >>Accept Revenge Exacted
    .target Ag'tor Bloodfist
    *Revenge Exacted: keep it, you turn it in when you go to Belgrom Rockmaul in Orgrimmar
    .isQuestTurnedIn 91500
step
    .goto Azshara,22.46,51.89
    >>Talk to |cRXP_FRIENDLY_Izvi Gildfizz|r
    .accept 91685 >>Accept Ley of the Land
    .target Izvi Gildfizz
    *Only if you have done Blue Gold (91569, in the 48-50 guide)
    .isQuestTurnedIn 91569
step
    .goto Azshara,40.54,79.87
    >>Kill |cRXP_ENEMY_Celegosa|r (elite, bring help). Loot |cRXP_LOOT_Tear of Mennar|r. You need |cRXP_LOOT_Mana-Siphoning Wand|r for this, which the quest gives you (Ley of the Land)
    .complete 91685,1
    .use 247238
    .mob Celegosa
    .isOnQuest 91685
step
    .goto Azshara,22.46,51.89
    >>Talk to |cRXP_FRIENDLY_Izvi Gildfizz|r
    .turnin 91685 >>Turn in Ley of the Land
    .target Izvi Gildfizz
    .isOnQuest 91685
step
    .goto Azshara,42.40,42.62
    >>|cRXP_WARN_The next quests are for level 55 and up. If you're lower, do another zone of your level first|r
    .xp 55
step
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 92069 >>Accept Claws That Rend, Tusks that Gore
    .target Ogtinc
    *Claws That Rend, Tusks that Gore: done inside Blackmaw Hold. Pick it up now, finish it with a group
step
    .goto Azshara,60.82,66.35
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .accept 91877 >>Accept Demon Hunter's Hunter
    .target Loramus Thalipedes
    *Demon Hunter's Hunter: keep it, you turn it in when you go to Maerion Thaelemaches in Mount Hyjal
]])

-- Source: guides/horde/zones/51_55_Burning_Steppes.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 51-55 Burning Steppes (H)
#displayname 51-55 Burning Steppes
#next 56-60 Burning Steppes (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Burning Steppes,95.09,31.56
    >>|cRXP_WARN_The quests in this guide are for level 51 and up. If you're lower, do another zone of your level first|r
    .xp 51
step
    .goto Burning Steppes,95.09,31.56
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Rise of the Machines: level 52, from Hierophant Theodora Mulvadania in Badlands
    +On my way
step
    .goto Burning Steppes,95.09,31.56
    >>Talk to |cRXP_FRIENDLY_Cyrus Therepentous|r
    .accept 4022 >>Accept A Taste of Flame (level 52)
    .target Cyrus Therepentous
    *A Taste of Flame: needed for quests in Blackrock Depths
    *Only if you have done Trinkets... (3481, starts in Searing Gorge)
    .isQuestTurnedIn 3481
step
    .goto Burning Steppes,95.09,31.56
    >>Talk to |cRXP_FRIENDLY_Cyrus Therepentous|r
    .turnin -4023,1 >>Turn in A Taste of Flame if you have it
    .target Cyrus Therepentous
    .isOnQuest 4023
step
    .goto Burning Steppes,95.09,31.56
    >>Go to |cRXP_PICK_Cyrus Therepentous|r and do what the quest asks (A Taste of Flame)
    >>Kill |cRXP_ENEMY_Frenzied Black Drake|r (elite, bring help). Loot |cRXP_LOOT_Black Dragonflight Molt|r (A Taste of Flame)
    .complete 4022,1
    .complete 4022,2
    .mob Frenzied Black Drake
    .target Cyrus Therepentous
    .isOnQuest 4022
step
    .goto Burning Steppes,95.09,31.56
    >>Talk to |cRXP_FRIENDLY_Cyrus Therepentous|r
    .turnin 4022 >>Turn in A Taste of Flame
    .target Cyrus Therepentous
    .isOnQuest 4022
step
    .goto Burning Steppes,95.09,31.56
    >>Talk to |cRXP_FRIENDLY_Cyrus Therepentous|r
    .accept 4024 >>Accept A Taste of Flame (level 52)
    .target Cyrus Therepentous
    *A Taste of Flame: done inside Blackrock Depths. Pick it up now, finish it with a group
    .isQuestTurnedIn 4022
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .accept 4808 >>Accept Felnok Steelspring
    .target Tinkee Steamboil
    *Felnok Steelspring: keep it, you turn it in when you go to Felnok Steelspring in Winterspring
    *Felnok Steelspring: needed for quests in Blackrock Spire, Scholomance
    *Only if you have done Broodling Essence (4726, in the 49-50 guide)
    .isQuestTurnedIn 4726
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin -4810,1 >>Turn in Return to Tinkee if you have it
    .target Tinkee Steamboil
    .isOnQuest 4810
step
    .goto Burning Steppes,65.15,23.91
    >>Talk to |cRXP_FRIENDLY_Maxwort Uberglint|r
    .accept 4123 >>Accept The Heart of the Mountain
    .target Maxwort Uberglint
    *The Heart of the Mountain: done inside Blackrock Depths. Pick it up now, finish it with a group
step
    .goto Burning Steppes,62.77,34.99
    >>Kill |cRXP_ENEMY_War Reaver|r or |cRXP_ENEMY_Greater Obsidian Elemental|r. Loot |cRXP_LOOT_Fractured Elemental Shard|r (The Rise of the Machines)
    *The Rise of the Machines: keep it, you turn it in when you go to Hierophant Theodora Mulvadania in Badlands
    .complete 4061,1
    .mob War Reaver
    .mob Greater Obsidian Elemental
    .isOnQuest 4061
step
    .goto Burning Steppes,40.20,34.24
    >>Talk to |cRXP_FRIENDLY_Grark Lorkrub|r
    .turnin -4122,1 >>Turn in Grark Lorkrub if you have it
    .target Grark Lorkrub
    .isOnQuest 4122
step
    .goto Burning Steppes,40.20,34.24
    >>Talk to |cRXP_FRIENDLY_Grark Lorkrub|r
    .accept 4121 >>Accept Precarious Predicament (level 52)
    .target Grark Lorkrub
    *Precarious Predicament: needed for quests in Blackrock Depths
    *Only if you have done Grark Lorkrub (4122, starts in Badlands)
    .isQuestTurnedIn 4122
step
    .goto Burning Steppes,25.73,27.10
    >>Prisoner Transport (Precarious Predicament)
    *Precarious Predicament: keep it, you turn it in when you go to Lexlort in Badlands
    .complete 4121,1
    .complete 4121,2
    .isOnQuest 4121
]])

-- Source: guides/horde/zones/51_55_UnGoro_Crater.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 51-55 Un'Goro Crater (H)
#displayname 51-55 Un'Goro Crater
#next 54-55 Silithus (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Un'Goro Crater,30.93,50.44
    >>|cRXP_WARN_The quests in this guide are for level 51 and up. If you're lower, do another zone of your level first|r
    .xp 51
step
    .goto Un'Goro Crater,30.93,50.44
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Aquementas: level 51, from Eridan Bluewind in Felwood
    *Volcanic Activity: level 52, from Liv Rizzlefix in The Barrens
    *Melding of Influences: level 52, from Chemist Fuely in Undercity
    +On my way
step
    .goto Un'Goro Crater,30.93,50.44
    >>Talk to |cRXP_FRIENDLY_Krakle|r
    .accept 974 >>Accept Finding the Source
    .target Krakle
step
    .goto Un'Goro Crater,36.40,42.60
    >>Kill |cRXP_ENEMY_Frenzied Pterrordax|r or |cRXP_ENEMY_Elder Diemetradon|r until you get |cRXP_LOOT_Crystal Infused Scale|r, then use it to start the quest
    .mob Frenzied Pterrordax
    .mob Elder Diemetradon
    .collect 280459,1,87494
    .use 280459
    .accept 87494 >>Accept Microcrystal Contamination
step
    .goto Un'Goro Crater,49.69,45.64
    >>You already carry |cRXP_LOOT_Crystal Infused Scale|r (Microcrystal Contamination)
    *The arrow points to your next stop
    .complete 87494,1
step
    .goto Un'Goro Crater,49.69,45.64
    >>Go to |cRXP_PICK_Fire Plume Ridge Hot Spot|r and do what the quest asks (Finding the Source)
    .complete 974,1
    .use 12472
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .accept 4289 >>Accept The Apes of Un'Goro
    .target Torwa Pathfinder
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .accept 4292 >>Accept The Bait for Lar'korwi
    .target Torwa Pathfinder
    *Only if you have done The Scent of Lar'korwi (4291, in the 47-50 guide)
    .isQuestTurnedIn 4291
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 87494 >>Turn in Microcrystal Contamination
    .accept 87492 >>Accept Uncanny Crystal
    .target Torwa Pathfinder
step
    .goto Un'Goro Crater,67.05,15.27
    >>Kill |cRXP_ENEMY_Un'Goro Stomper|r. Loot |cRXP_LOOT_Un'Goro Stomper Pelt|r (The Apes of Un'Goro)
    >>Kill |cRXP_ENEMY_Un'Goro Gorilla|r. Loot |cRXP_LOOT_Un'Goro Gorilla Pelt|r (The Apes of Un'Goro)
    >>Kill |cRXP_ENEMY_Un'Goro Thunderer|r. Loot |cRXP_LOOT_Un'Goro Thunderer Pelt|r (The Apes of Un'Goro)
    .complete 4289,2
    .complete 4289,1
    .complete 4289,3
    .mob Un'Goro Stomper
    .mob Un'Goro Gorilla
    .mob Un'Goro Thunderer
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .turnin -4005,1 >>Turn in Aquementas if you have it
    .target J.D. Collie
    .isOnQuest 4005
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .accept 3942 >>Accept Linken's Memory
    .target J.D. Collie
    *Linken's Memory: keep it, you turn it in when you go to Eridan Bluewind in Felwood
    *Only if you have done A Gnome's Assistance (3941, in the 47-50 guide)
    .isQuestTurnedIn 3941
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .accept 3961 >>Accept Linken's Adventure
    .target J.D. Collie
    .isQuestTurnedIn 4005
step
    .goto Un'Goro Crater,44.66,8.10
    >>Talk to |cRXP_FRIENDLY_Linken|r
    .turnin 3961 >>Turn in Linken's Adventure
    .target Linken
    .isOnQuest 3961
step
    .goto Un'Goro Crater,44.66,8.10
    >>Talk to |cRXP_FRIENDLY_Linken|r
    .accept 3962 >>Accept It's Dangerous to Go Alone
    .target Linken
    .isQuestTurnedIn 3961
step
    .goto Un'Goro Crater,43.62,8.50
    >>Talk to |cRXP_FRIENDLY_Spraggle Frock|r
    .accept 4492 >>Accept Lost!
    .target Spraggle Frock
step
    .goto Un'Goro Crater,43.53,8.44
    >>Click |cRXP_PICK_Beware of Pterrordax|r
    .accept 4501 >>Accept Beware of Pterrordax
step
    .goto Un'Goro Crater,30.93,50.44
    >>Talk to |cRXP_FRIENDLY_Krakle|r
    .turnin 974 >>Turn in Finding the Source
    .accept 980 >>Accept The New Springs
    .target Krakle
    *The New Springs: keep it, you turn it in when you go to Donova Snowden in Winterspring
step
    .goto Un'Goro Crater,38.00,45.60
    >>Kill |cRXP_ENEMY_Frenzied Pterrordax|r (Beware of Pterrordax)
    .complete 4501,2
    .mob Frenzied Pterrordax
step
    .goto Un'Goro Crater,49.41,49.33
    >>Kill |cRXP_ENEMY_Living Blaze|r, |cRXP_ENEMY_Scorching Elemental|r or |cRXP_ENEMY_Blazerunner|r (elite, bring help). Loot |cRXP_LOOT_Un'Goro Ash|r (Volcanic Activity)
    *Volcanic Activity: keep it, you turn it in when you go to Liv Rizzlefix in The Barrens
    .complete 4502,1
    .mob Living Blaze
    .mob Scorching Elemental
    .mob Blazerunner
    .isOnQuest 4502
step
    .goto Un'Goro Crater,49.41,49.33
    >>Kill |cRXP_ENEMY_Blazerunner|r (elite, bring help). You need |cRXP_LOOT_Silver Totem of Aquementas|r for this, which the quest gives you (It's Dangerous to Go Alone)
    >>Open |cRXP_PICK_Ornate Chest|r. Loot |cRXP_LOOT_Golden Flame|r (It's Dangerous to Go Alone)
    .complete 3962,1
    .complete 3962,2
    .use 11522
    .mob Blazerunner
    .isOnQuest 3962
step
    .goto Un'Goro Crater,54.30,62.88
    >>Kill |cRXP_ENEMY_Primal Ooze|r or |cRXP_ENEMY_Gargantuan Ooze|r. Loot |cRXP_LOOT_Merged Ooze Sample|r. You need |cRXP_LOOT_Encased Corrupt Ooze|r for this, which the quest gives you (Melding of Influences)
    *Melding of Influences: keep it, you turn it in when you go to Chemist Fuely in Undercity
    .complete 4642,1
    .use 12288
    .mob Primal Ooze
    .mob Gargantuan Ooze
    .isOnQuest 4642
step
    .goto Un'Goro Crater,66.26,75.15
    >>Open |cRXP_PICK_Damaged Blue Crystal|r. Loot |cRXP_LOOT_Damaged Blue Crystal|r (Uncanny Crystal)
    .complete 87492,1
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 4289 >>Turn in The Apes of Un'Goro
    .accept 4301 >>Accept The Mighty U'cha
    .target Torwa Pathfinder
step
    .goto Un'Goro Crater,79.65,49.83
    >>Kill |cRXP_ENEMY_Lar'korwi|r. Loot |cRXP_LOOT_Lar'korwi's Head|r. You need |cRXP_LOOT_Torwa's Pouch|r for this, which the quest gives you (The Bait for Lar'korwi)
    .complete 4292,1
    .use 11568
    .mob Lar'korwi
    .isOnQuest 4292
step
    .goto Un'Goro Crater,68.34,12.24
    >>Kill |cRXP_ENEMY_U'cha|r. Loot |cRXP_LOOT_U'cha's Pelt|r (The Mighty U'cha)
    .complete 4301,1
    .mob U'cha
step
    .goto Un'Goro Crater,57.20,10.20
    >>Kill |cRXP_ENEMY_Pterrordax|r (Beware of Pterrordax)
    .complete 4501,1
    .mob Pterrordax
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 87492 >>Turn in Uncanny Crystal
    .target Torwa Pathfinder
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 4292 >>Turn in The Bait for Lar'korwi
    .target Torwa Pathfinder
    .isOnQuest 4292
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 4301 >>Turn in The Mighty U'cha
    .target Torwa Pathfinder
step
    .goto Un'Goro Crater,51.90,49.85
    >>Talk to |cRXP_FRIENDLY_Ringo|r
    .turnin 4492 >>Turn in Lost!
    .accept 4491 >>Accept A Little Help From My Friends
    .target Ringo
step
    .goto Un'Goro Crater,43.71,8.29
    >>Escort Ringo to Spraggle Frock at Marshal's Refuge (A Little Help From My Friends)
    .complete 4491,1
    .use 11804
step
    .goto Un'Goro Crater,43.62,8.50
    >>Talk to |cRXP_FRIENDLY_Spraggle Frock|r
    .turnin 4501 >>Turn in Beware of Pterrordax
    .turnin 4491 >>Turn in A Little Help From My Friends
    .target Spraggle Frock
step
    .goto Un'Goro Crater,44.66,8.10
    >>Talk to |cRXP_FRIENDLY_Linken|r
    .turnin 3962 >>Turn in It's Dangerous to Go Alone
    .target Linken
    .isOnQuest 3962
step
    .goto Un'Goro Crater,43.89,7.24
    >>|cRXP_WARN_The next quests are for level 55 and up. If you're lower, do another zone of your level first|r
    .xp 55
step
    .goto Un'Goro Crater,43.89,7.24
    >>Talk to |cRXP_FRIENDLY_Hol'anyee Marshal|r
    .accept 92020 >>Accept Hol'anyee's Big Book of Big Lizards
    .target Hol'anyee Marshal
    *Hol'anyee's Big Book of Big Lizards: keep it, you turn it in when you go to Tiala Whitemane in Mount Hyjal
]])

-- Source: guides/horde/zones/51_55_Winterspring.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 51-55 Winterspring (H)
#displayname 51-55 Winterspring
#next 56-60 Winterspring (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Winterspring,61.63,38.61
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Felnok Steelspring: from Tinkee Steamboil in Burning Steppes
    *The New Springs: from Krakle in Un'Goro Crater
    *Mystery Goo: from Deadwood Cauldron in Felwood
    +On my way
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r
    .turnin -4808,1 >>Turn in Felnok Steelspring if you have it
    .target Felnok Steelspring
    .isOnQuest 4808
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r
    .accept 4809 >>Accept Chillwind Horns
    .target Felnok Steelspring
    *Chillwind Horns: needed for quests in Blackrock Spire, Scholomance
    *Only if you have done Felnok Steelspring (4808, starts in Burning Steppes)
    .isQuestTurnedIn 4808
step
    .goto Winterspring,66.52,51.22
    >>Kill |cRXP_ENEMY_Chillwind Chimaera|r. Loot |cRXP_LOOT_Uncracked Chillwind Horn|r (Chillwind Horns)
    .complete 4809,1
    .mob Chillwind Chimaera
    .isOnQuest 4809
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r
    .turnin 4809 >>Turn in Chillwind Horns
    .target Felnok Steelspring
    .isOnQuest 4809
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r
    .accept 4810 >>Accept Return to Tinkee
    .target Felnok Steelspring
    *Return to Tinkee: keep it, you turn it in when you go to Tinkee Steamboil in Burning Steppes
    *Return to Tinkee: needed for quests in Blackrock Spire, Scholomance
    .isQuestTurnedIn 4809
step
    .goto Winterspring,61.35,38.97
    >>Talk to |cRXP_FRIENDLY_Gregor Greystone|r
    .accept 6029 >>Accept The Everlook Report
    .accept 6030 >>Accept Duke Nicholas Zverenhoff
    .target Gregor Greystone
    *The Everlook Report: keep it, you turn it in when you go to Argent Officer Garush in Tirisfal Glades
    *Duke Nicholas Zverenhoff: keep it, you turn it in when you go to Duke Nicholas Zverenhoff in Eastern Plaguelands
step
    .goto Winterspring,61.28,38.98
    >>Talk to |cRXP_FRIENDLY_Jessica Redpath|r
    .accept 5601 >>Accept Sister Pamela
    .target Jessica Redpath
    *Sister Pamela: keep it, you turn it in when you go to Pamela Redpath in Eastern Plaguelands
step
    .goto Winterspring,61.12,38.43
    >>Talk to |cRXP_FRIENDLY_Harlo Wigglesworth|r
    .accept 6605 >>Accept A Strange One
    .target Harlo Wigglesworth
    *A Strange One: keep it, you turn it in when you go to Winna Hazzard in Felwood
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin -3908,1 >>Turn in It's a Secret to Everybody if you have it
    .target Donova Snowden
    .isOnQuest 3908
step
    .goto Winterspring,27.73,34.50
    >>Talk to |cRXP_FRIENDLY_Salfa|r
    .turnin -8465,1 >>Turn in Speak to Salfa if you have it
    .target Salfa
    .isOnQuest 8465
step
    .goto Winterspring,27.73,34.50
    >>|cRXP_WARN_The next quests are for level 53 and up. If you're lower, do another zone of your level first|r
    .xp 53
step
    .goto Winterspring,27.73,34.50
    >>Talk to |cRXP_FRIENDLY_Salfa|r
    .accept 8464 >>Accept Winterfall Activity
    .target Salfa
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin -980,1 >>Turn in The New Springs if you have it
    .target Donova Snowden
    .isOnQuest 980
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .accept 4842 >>Accept Strange Sources
    .target Donova Snowden
    *Only if you have done The New Springs (980, starts in Un'Goro Crater)
    .isQuestTurnedIn 980
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin -5085,1 >>Turn in Mystery Goo if you have it
    .target Donova Snowden
    .isOnQuest 5085
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .accept 5086 >>Accept Toxic Horrors
    .target Donova Snowden
    *Only if you have done Mystery Goo (5085, starts in Felwood)
    .isQuestTurnedIn 5085
step
    .goto Winterspring,60.66,38.17
    >>Talk to |cRXP_FRIENDLY_Meggi Peppinrocker|r
    .accept 6603 >>Accept Trouble in Winterspring!
    .target Meggi Peppinrocker
step
    .goto Winterspring,60.88,37.62
    >>Talk to |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .accept 3783 >>Accept Are We There, Yeti?
    .target Umi Rumplesnicker
step
    .goto Winterspring,67.08,43.39
    >>Kill |cRXP_ENEMY_Ice Thistle Yeti|r. Loot |cRXP_LOOT_Thick Yeti Fur|r (Are We There, Yeti?)
    .complete 3783,1
    .mob Ice Thistle Yeti
step
    .goto Winterspring,61.93,38.38
    >>Talk to |cRXP_FRIENDLY_Storm Shadowhoof|r
    .accept 5054 >>Accept Ursius of the Shardtooth
    .target Storm Shadowhoof
step
    .goto Winterspring,60.88,37.62
    >>Talk to |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .turnin 3783 >>Turn in Are We There, Yeti?
    .accept 977 >>Accept Are We There, Yeti?
    .target Umi Rumplesnicker
step
    .goto Winterspring,60.92,32.90
    >>Kill |cRXP_ENEMY_Ursius|r (elite, bring help) (Ursius of the Shardtooth)
    .complete 5054,1
    .mob Ursius
step
    .goto Winterspring,67.13,36.24
    >>Kill |cRXP_ENEMY_Winterfall Ursa|r, |cRXP_ENEMY_Winterfall Den Watcher|r or |cRXP_ENEMY_Winterfall Shaman|r until you get |cRXP_LOOT_Empty Firewater Flask|r, then use it to start the quest
    .mob Winterfall Ursa
    .mob Winterfall Den Watcher
    .mob Winterfall Shaman
    .collect 12771,1,5083
    .use 12771
    .accept 5083 >>Accept Winterfall Firewater
step
    .goto Winterspring,68.23,36.92
    >>Kill |cRXP_ENEMY_Winterfall Shaman|r (Winterfall Activity)
    .complete 8464,1
    .mob Winterfall Shaman
step
    .goto Winterspring,69.96,39.77
    >>Kill |cRXP_ENEMY_Ice Thistle Matriarch|r or |cRXP_ENEMY_Ice Thistle Patriarch|r. Loot |cRXP_LOOT_Pristine Yeti Horn|r (Are We There, Yeti?)
    .complete 977,1
    .mob Ice Thistle Matriarch
    .mob Ice Thistle Patriarch
step
    .goto Winterspring,66.64,38.86
    >>Kill |cRXP_ENEMY_Winterfall Ursa|r (Winterfall Activity)
    .complete 8464,3
    .mob Winterfall Ursa
step
    .goto Winterspring,61.93,38.38
    >>Talk to |cRXP_FRIENDLY_Storm Shadowhoof|r
    .turnin 5054 >>Turn in Ursius of the Shardtooth
    .accept 5055 >>Accept Brumeran of the Chillwind
    .target Storm Shadowhoof
step
    .goto Winterspring,60.88,37.62
    >>Talk to |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .turnin 977 >>Turn in Are We There, Yeti?
    .accept 5163 >>Accept Are We There, Yeti?
    .target Umi Rumplesnicker
step
    .goto Winterspring,61.54,38.61
    >>Go to |cRXP_PICK_Legacki|r and do what the quest asks (Are We There, Yeti?)
    .complete 5163,1
    .use 12928
    .target Legacki
step
    .goto Winterspring,62.54,57.90
    >>Kill |cRXP_ENEMY_Brumeran|r (elite, bring help) (Brumeran of the Chillwind)
    .complete 5055,1
    .mob Brumeran
step
    .goto Winterspring,59.82,74.25
    >>Discover Darkwhisper Gorge (Strange Sources)
    .complete 4842,1
    .isOnQuest 4842
step
    .goto Tanaris,51.06,26.87
    >>Talk to |cRXP_FRIENDLY_Sprinkle|r or do what the quest asks there (Are We There, Yeti?)
    .complete 5163,2
    .use 12928
    .target Sprinkle
step
    .goto Un'Goro Crater,43.66,9.37
    >>Go to |cRXP_PICK_Quixxil|r and do what the quest asks (Are We There, Yeti?)
    .complete 5163,3
    .use 12928
    .target Quixxil
step
    .goto Felwood,48.91,24.66
    >>Kill |cRXP_ENEMY_Toxic Horror|r. Loot |cRXP_LOOT_Toxic Horror Droplet|r (Toxic Horrors)
    .complete 5086,1
    .mob Toxic Horror
    .isOnQuest 5086
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5086 >>Turn in Toxic Horrors
    .target Donova Snowden
    .isOnQuest 5086
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 4842 >>Turn in Strange Sources
    .target Donova Snowden
    .isOnQuest 4842
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5083 >>Turn in Winterfall Firewater
    .target Donova Snowden
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .accept 5087 >>Accept Winterfall Runners
    .target Donova Snowden
    .isQuestTurnedIn 5086
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 6603 >>Turn in Trouble in Winterspring!
    .accept 5084 >>Accept Falling to Corruption
    .accept 5082 >>Accept Threat of the Winterfall
    .target Donova Snowden
    *Falling to Corruption: keep it, you turn it in when you go to Deadwood Cauldron in Felwood
step
    .goto Winterspring,40.07,43.41
    >>Kill |cRXP_ENEMY_Winterfall Totemic|r (Threat of the Winterfall)
    >>Kill |cRXP_ENEMY_Winterfall Pathfinder|r (Threat of the Winterfall)
    .complete 5082,3
    .complete 5082,1
    .mob Winterfall Totemic
    .mob Winterfall Pathfinder
step
    .goto Winterspring,60.88,37.62
    >>Talk to |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .turnin 5163 >>Turn in Are We There, Yeti?
    .target Umi Rumplesnicker
step
    .goto Winterspring,61.93,38.38
    >>Talk to |cRXP_FRIENDLY_Storm Shadowhoof|r
    .turnin 5055 >>Turn in Brumeran of the Chillwind
    .target Storm Shadowhoof
step
    .goto Winterspring,66.97,34.49
    >>Kill |cRXP_ENEMY_Winterfall Den Watcher|r (Winterfall Activity, Threat of the Winterfall)
    .complete 8464,2
    .complete 5082,2
    .mob Winterfall Den Watcher
step
    .goto Winterspring,58.30,12.79
    >>Talk to |cRXP_FRIENDLY_Sarna Brownhorn|r
    .accept 97264 >>Accept Shardtooth Pulling (level 55)
    .target Sarna Brownhorn
step
    .goto Winterspring,59.50,15.05
    >>Kill |cRXP_ENEMY_Elder Shardtooth|r (Shardtooth Pulling)
    .complete 97264,1
    .mob Elder Shardtooth
step
    .goto Winterspring,58.30,12.79
    >>Talk to |cRXP_FRIENDLY_Sarna Brownhorn|r
    .turnin 97264 >>Turn in Shardtooth Pulling
    .target Sarna Brownhorn
step
    .goto Winterspring,27.96,34.52
    >>Kill |cRXP_ENEMY_Winterfall Runner|r. Loot |cRXP_LOOT_Winterfall Crate|r (Winterfall Runners)
    .complete 5087,1
    .mob Winterfall Runner
    .isOnQuest 5087
step
    .goto Winterspring,27.73,34.50
    >>Talk to |cRXP_FRIENDLY_Salfa|r
    .turnin 8464 >>Turn in Winterfall Activity
    .target Salfa
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5087 >>Turn in Winterfall Runners
    .target Donova Snowden
    .isOnQuest 5087
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5082 >>Turn in Threat of the Winterfall
    .target Donova Snowden
]])

-- Source: guides/horde/zones/51_60_Blasted_Lands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 51-60 Blasted Lands (H)
#displayname 51-60 Blasted Lands

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Blasted Lands,50.64,14.30
    >>|cRXP_WARN_The quests in this guide are for level 51 and up. If you're lower, do another zone of your level first|r
    .xp 51
step
    .goto Blasted Lands,50.64,14.30
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Vek'zol: level 52, from Zevrost in Orgrimmar
    *The Stones That Bind Us: level 54, from Fallen Hero of the Horde in Swamp of Sorrows
    *Uniting the Shattered Amulet: level 57, from Fallen Hero of the Horde in Swamp of Sorrows
    *The Burning Beast: from Weathered Etching in Searing Gorge
    *The Found One: from Magtoor in Swamp of Sorrows
    *Kirith: from Fallen Hero of the Horde in Swamp of Sorrows
    +On my way
step
    .goto Blasted Lands,50.64,14.30
    >>Talk to |cRXP_FRIENDLY_Bloodmage Lynnore|r
    .turnin -81900,1 >>Turn in The Burning Beast if you have it
    .target Bloodmage Lynnore
    .isOnQuest 81900
step
    .goto Blasted Lands,50.64,14.30
    >>Talk to |cRXP_FRIENDLY_Bloodmage Lynnore|r
    .accept 81917 >>Accept Chains That Bind
    .target Bloodmage Lynnore
    *Only if you have done The Burning Beast (81900, starts in Searing Gorge)
    .isQuestTurnedIn 81900
step
    .goto Blasted Lands,43.38,10.64
    >>Go to |cRXP_PICK_Servant of Grol|r and do what the quest asks (The Stones That Bind Us)
    .complete 2681,2
    .target Servant of Grol
    .isOnQuest 2681
step
    .goto Blasted Lands,42.98,12.91
    >>Kill |cRXP_ENEMY_Dreadmaul Ogre|r, |cRXP_ENEMY_Dreadmaul Ogre Mage|r or |cRXP_ENEMY_Dreadmaul Brute|r until you get |cRXP_LOOT_Carved Stone Trinket|r, then use it to start the quest
    .mob Dreadmaul Ogre
    .mob Dreadmaul Ogre Mage
    .mob Dreadmaul Brute
    .collect 280390,1,87451
    .use 280390
    .accept 87451 >>Accept Memories of Rockard
    *Memories of Rockard: keep it, you turn it in when you go to Dispatch Commander Ruag in Swamp of Sorrows
step
    .goto Blasted Lands,42.57,13.01
    >>Kill |cRXP_ENEMY_Grol the Destroyer|r (elite, bring help). Loot |cRXP_LOOT_Amulet of Grol|r (Uniting the Shattered Amulet)
    .complete 3627,2
    .mob Grol the Destroyer
    .isOnQuest 3627
step
    .goto Blasted Lands,40.75,29.97
    >>Kill |cRXP_ENEMY_Lady Sevine|r (elite, bring help). Loot |cRXP_LOOT_Amulet of Sevine|r (Uniting the Shattered Amulet)
    .complete 3627,3
    .mob Lady Sevine
    .isOnQuest 3627
step
    .goto Blasted Lands,39.00,31.99
    >>Kill |cRXP_ENEMY_Vek'zol|r (elite, bring help). Loot |cRXP_LOOT_Heart of Vek'zol|r. You need |cRXP_LOOT_Sin'dorei Tome of Summoning|r for this, which the quest gives you (Vek'zol)
    *Vek'zol: keep it, you turn it in when you go to Zevrost in Orgrimmar
    .complete 91548,1
    .use 246778
    .mob Vek'zol
    .isOnQuest 91548
step
    .goto Blasted Lands,38.24,33.88
    >>Go to |cRXP_PICK_Servant of Sevine|r and do what the quest asks (The Stones That Bind Us)
    .complete 2681,4
    .target Servant of Sevine
    .isOnQuest 2681
step
    .goto Blasted Lands,51.98,35.65
    >>Talk to |cRXP_FRIENDLY_Kum'isha the Collector|r
    .turnin -93684,1 >>Turn in The Found One if you have it
    .accept 3501 >>Accept Everything Counts In Large Amounts
    .target Kum'isha the Collector
step
    .goto Blasted Lands,51.98,35.65
    >>Talk to |cRXP_FRIENDLY_Kum'isha the Collector|r
    .accept 93685 >>Accept To Serve Kum'isha
    .target Kum'isha the Collector
    *Only if you have done The Found One (93684, starts in Swamp of Sorrows)
    .isQuestTurnedIn 93684
step
    .goto Blasted Lands,54.09,52.49
    >>Go to |cRXP_PICK_Servant of Razelikh|r and do what the quest asks (The Stones That Bind Us)
    .complete 2681,1
    .target Servant of Razelikh
    .isOnQuest 2681
step
    .goto Blasted Lands,63.33,40.83
    >>Go to |cRXP_PICK_Servant of Allistarj|r and do what the quest asks (The Stones That Bind Us)
    *The Stones That Bind Us: keep it, you turn it in when you go to Fallen Hero of the Horde in Swamp of Sorrows
    .complete 2681,3
    .target Servant of Allistarj
    .isOnQuest 2681
step
    .goto Blasted Lands,66.02,31.69
    >>Kill |cRXP_ENEMY_Shadowsworn Cultist|r, |cRXP_ENEMY_Shadowsworn Thug|r or |cRXP_ENEMY_Shadowsworn Adept|r. Loot |cRXP_LOOT_Infernal Chain Link|r (Chains That Bind)
    .complete 81917,1
    .mob Shadowsworn Cultist
    .mob Shadowsworn Thug
    .mob Shadowsworn Adept
    .isOnQuest 81917
step
    .goto Blasted Lands,68.80,31.07
    >>Talk to |cRXP_FRIENDLY_Spirit of Kirith|r
    .turnin -2721,1 >>Turn in Kirith if you have it
    .target Spirit of Kirith
    .isOnQuest 2721
step
    .goto Blasted Lands,68.80,31.07
    >>Talk to |cRXP_FRIENDLY_Spirit of Kirith|r
    .accept 2743 >>Accept The Cover of Darkness
    .target Spirit of Kirith
    *The Cover of Darkness: keep it, you turn it in when you go to Fallen Hero of the Horde in Swamp of Sorrows
    *Only if you have done Kirith (2721, starts in Swamp of Sorrows)
    .isQuestTurnedIn 2721
step
    .goto Blasted Lands,66.69,29.24
    >>Kill |cRXP_ENEMY_Archmage Allistarj|r (elite, bring help). Loot |cRXP_LOOT_Amulet of Allistarj|r (Uniting the Shattered Amulet)
    .complete 3627,1
    .mob Archmage Allistarj
    .isOnQuest 3627
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin 3627 >>Turn in Uniting the Shattered Amulet
    .target Fallen Hero of the Horde
    .isOnQuest 3627
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .accept 3628 >>Accept You Are Rakh'likh, Demon
    .target Fallen Hero of the Horde
    .isQuestTurnedIn 3627
step
    .goto Blasted Lands,50.64,14.30
    >>Talk to |cRXP_FRIENDLY_Bloodmage Lynnore|r
    .turnin 81917 >>Turn in Chains That Bind
    .target Bloodmage Lynnore
    .isOnQuest 81917
step
    .goto Blasted Lands,50.64,14.30
    >>Talk to |cRXP_FRIENDLY_Bloodmage Lynnore|r
    .accept 81919 >>Accept Brought to Heel
    .target Bloodmage Lynnore
    .isQuestTurnedIn 81917
step
    .goto Blasted Lands,46.80,19.60
    >>Kill |cRXP_ENEMY_Scorpok Stinger|r, |cRXP_ENEMY_Black Slayer|r or |cRXP_ENEMY_Deatheye|r. Loot |cRXP_LOOT_Imperfect Draenethyst Fragment|r (Everything Counts In Large Amounts)
    .complete 3501,1
    .mob Scorpok Stinger
    .mob Black Slayer
    .mob Deatheye
step
    .goto Blasted Lands,46.80,19.60
    >>Kill |cRXP_ENEMY_Scorpok Stinger|r, |cRXP_ENEMY_Black Slayer|r or |cRXP_ENEMY_Deatheye|r. Loot |cRXP_LOOT_Flawless Draenethyst Sphere|r (To Serve Kum'isha)
    .complete 93685,1
    .mob Scorpok Stinger
    .mob Black Slayer
    .mob Deatheye
    .isOnQuest 93685
step
    .goto Blasted Lands,47.64,29.83
    >>Kill |cRXP_ENEMY_Razelikh the Defiler|r (elite, bring help). Loot |cRXP_LOOT_Severed Horn of the Defiler|r (You Are Rakh'likh, Demon)
    *You Are Rakh'likh, Demon: keep it, you turn it in when you go to Fallen Hero of the Horde in Swamp of Sorrows
    .complete 3628,1
    .mob Razelikh the Defiler
    .isOnQuest 3628
step
    .goto Blasted Lands,46.85,34.87
    >>Kill |cRXP_ENEMY_Calefactus the Unleashed|r (elite, bring help). Loot |cRXP_LOOT_Fel Lifeblood|r (Brought to Heel)
    .complete 81919,1
    .mob Calefactus the Unleashed
    .isOnQuest 81919
step
    .goto Blasted Lands,51.98,35.65
    >>Talk to |cRXP_FRIENDLY_Kum'isha the Collector|r
    .turnin 3501 >>Turn in Everything Counts In Large Amounts
    .target Kum'isha the Collector
step
    .goto Blasted Lands,51.98,35.65
    >>Talk to |cRXP_FRIENDLY_Kum'isha the Collector|r
    .turnin 93685 >>Turn in To Serve Kum'isha
    .target Kum'isha the Collector
    .isOnQuest 93685
step
    .goto Blasted Lands,51.98,35.65
    >>Talk to |cRXP_FRIENDLY_Kum'isha the Collector|r
    .accept 93572 >>Accept To Serve The Draenei
    .target Kum'isha the Collector
    .isQuestTurnedIn 93685
step
    .goto Blasted Lands,51.99,35.60
    >>Protect the draenei refugees as they pass through Kum'isha's rift (To Serve The Draenei)
    .complete 93572,1
    .isOnQuest 93572
step
    .goto Blasted Lands,51.98,35.65
    >>Talk to |cRXP_FRIENDLY_Kum'isha the Collector|r
    .turnin 93572 >>Turn in To Serve The Draenei
    .target Kum'isha the Collector
    .isOnQuest 93572
step
    .goto Blasted Lands,50.64,14.30
    >>Talk to |cRXP_FRIENDLY_Bloodmage Lynnore|r
    .turnin 81919 >>Turn in Brought to Heel
    .target Bloodmage Lynnore
    .isOnQuest 81919
]])

-- Source: guides/horde/zones/51_60_Felwood.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 51-60 Felwood (H)
#displayname 51-60 Felwood

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Felwood,51.35,81.51
    >>|cRXP_WARN_The quests in this guide are for level 51 and up. If you're lower, do another zone of your level first|r
    .xp 51
step
    .goto Felwood,51.35,81.51
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Linken's Memory: from J.D. Collie in Un'Goro Crater
    *Cleansed Water Returns to Felwood: from Islen Waterseer in The Barrens
    *A Strange One: from Harlo Wigglesworth in Winterspring
    *Timbermaw Reinforcements: from Gatekeeper Rageroar in Azshara
    *Falling to Corruption: from Donova Snowden in Winterspring
    *Guarding Secrets: from Crazed Owlbeast in Winterspring
    +On my way
step
    .goto Felwood,51.35,81.51
    >>Talk to |cRXP_FRIENDLY_Eridan Bluewind|r
    .turnin -3942,1 >>Turn in Linken's Memory if you have it
    .target Eridan Bluewind
    .isOnQuest 3942
step
    .goto Felwood,51.35,81.51
    >>Talk to |cRXP_FRIENDLY_Eridan Bluewind|r
    .accept 4084 >>Accept Silver Heart
    .target Eridan Bluewind
    *Only if you have done Linken's Memory (3942, starts in Un'Goro Crater)
    .isQuestTurnedIn 3942
step
    .goto Felwood,51.14,81.75
    >>Talk to |cRXP_FRIENDLY_Kelek Skykeeper|r
    .accept 86577 >>Accept A Sampling of Putrescence
    .target Kelek Skykeeper
step
    .goto Felwood,50.89,81.62
    >>Talk to |cRXP_FRIENDLY_Taronn Redfeather|r
    .accept 5156 >>Accept Verifying the Corruption
    .target Taronn Redfeather
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin -5159,1 >>Turn in Cleansed Water Returns to Felwood if you have it
    .target Greta Mosshoof
    .isOnQuest 5159
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .accept 5165 >>Accept Dousing the Flames of Protection
    .target Greta Mosshoof
    *Only if you have done Cleansed Water Returns to Felwood (5159, starts in The Barrens)
    .isQuestTurnedIn 5159
step
    .goto Felwood,50.93,85.01
    >>Talk to |cRXP_FRIENDLY_Grazle|r
    .accept 8462 >>Accept Speak to Nafien
    .target Grazle
    *Only if you have done Timbermaw Ally (8460, in the 45-50 guide)
    .isQuestTurnedIn 8460
step
    .goto Felwood,49.64,84.69
    >>Kill |cRXP_ENEMY_Felpaw Wolf|r. Loot |cRXP_LOOT_Putrescent Wolf Organs|r (A Sampling of Putrescence)
    .complete 86577,2
    .mob Felpaw Wolf
step
    .goto Felwood,46.75,83.13
    >>Talk to |cRXP_FRIENDLY_Maybess Riverbreeze|r
    .accept 4102 >>Accept Cleansing Felwood
    .target Maybess Riverbreeze
step
    .goto Felwood,44.20,65.29
    >>Kill |cRXP_ENEMY_Angerclaw Mauler|r. Loot |cRXP_LOOT_Putrescent Bear Organs|r (A Sampling of Putrescence)
    .complete 86577,1
    .mob Angerclaw Mauler
step
    .goto Felwood,44.20,65.29
    >>Kill |cRXP_ENEMY_Angerclaw Mauler|r or |cRXP_ENEMY_Felpaw Scavenger|r. Loot |cRXP_LOOT_Silvery Claws|r (Silver Heart)
    .complete 4084,1
    .mob Angerclaw Mauler
    .mob Felpaw Scavenger
    .isOnQuest 4084
step
    .goto Felwood,42.04,47.33
    >>Click |cRXP_PICK_Statue of Malorne|r
    .accept 86612 >>Accept Stag Lord's Bauble
step
    .goto Felwood,39.90,48.60
    >>Kill |cRXP_ENEMY_Jaedenar Darkweaver|r, |cRXP_ENEMY_Jaedenar Enforcer|r or |cRXP_ENEMY_Jaedenar Warlock|r until you get |cRXP_LOOT_Blood Red Key|r, then use it to start the quest
    .mob Jaedenar Darkweaver
    .mob Jaedenar Enforcer
    .mob Jaedenar Warlock
    .collect 13140,1,5202
    .use 13140
    .accept 5202 >>Accept A Strange Red Key
step
    .goto Felwood,37.68,52.69
    >>Go to |cRXP_PICK_Brazier of Malice|r and do what the quest asks (Dousing the Flames of Protection)
    >>Go to |cRXP_PICK_Brazier of Suffering|r and do what the quest asks (Dousing the Flames of Protection)
    .complete 5165,2
    .complete 5165,3
    .use 12906
    .isOnQuest 5165
step
    .goto Felwood,34.21,52.34
    >>Talk to |cRXP_FRIENDLY_Winna Hazzard|r
    .turnin -6605,1 >>Turn in A Strange One if you have it
    .accept 4505 >>Accept Well of Corruption
    .target Winna Hazzard
step
    .goto Felwood,32.32,66.56
    >>Open |cRXP_PICK_Corrupted Moonwell Spell Focus|r. Loot |cRXP_LOOT_Filled Flasket|r. You need |cRXP_LOOT_Hardened Flasket|r for this, which the quest gives you (Well of Corruption)
    .complete 4505,1
    .use 12566
step
    .goto Felwood,36.27,56.30
    >>Go to |cRXP_PICK_Brazier of Pain|r and do what the quest asks (Dousing the Flames of Protection)
    >>Go to |cRXP_PICK_Brazier of Hatred|r and do what the quest asks (Dousing the Flames of Protection)
    .complete 5165,1
    .complete 5165,4
    .use 12906
    .isOnQuest 5165
step
    .goto Felwood,34.73,52.79
    >>Talk to |cRXP_FRIENDLY_Trull Failbane|r
    .accept 4521 >>Accept Wild Guardians (level 52)
    .target Trull Failbane
step
    .goto Felwood,34.21,52.34
    >>Talk to |cRXP_FRIENDLY_Winna Hazzard|r
    .turnin 86612 >>Turn in Stag Lord's Bauble
    .turnin 4505 >>Turn in Well of Corruption
    .accept 4506 >>Accept Corrupted Sabers
    .target Winna Hazzard
step
    .goto Felwood,34.31,52.02
    >>Go to |cRXP_PICK_Common Kitten|r and do what the quest asks (Corrupted Sabers)
    .complete 4506,1
    .use 12565
    .target Common Kitten
step
    .goto Felwood,34.21,52.34
    >>Talk to |cRXP_FRIENDLY_Winna Hazzard|r
    .turnin 4506 >>Turn in Corrupted Sabers
    .target Winna Hazzard
step
    .goto Felwood,36.21,55.47
    >>Talk to |cRXP_FRIENDLY_Captured Arko'narin|r
    .turnin 5202 >>Turn in A Strange Red Key
    .accept 5203 >>Accept Rescue From Jaedenar
    .target Captured Arko'narin
step
    .goto Felwood,35.45,59.06
    >>Protect Arko'narin out of Shadow Hold (Rescue From Jaedenar)
    .complete 5203,1
step
    .goto Felwood,41.03,41.96
    >>Explore the craters in Shatter Scar Vale (Verifying the Corruption)
    >>Kill |cRXP_ENEMY_Entropic Beast|r (Verifying the Corruption)
    >>Kill |cRXP_ENEMY_Entropic Horror|r (Verifying the Corruption)
    .complete 5156,1
    .complete 5156,2
    .complete 5156,3
    .mob Entropic Beast
    .mob Entropic Horror
step
    .goto Felwood,47.84,26.45
    >>Kill |cRXP_ENEMY_Irontree Stomper|r or |cRXP_ENEMY_Irontree Wanderer|r. Loot |cRXP_LOOT_Irontree Heart|r (Silver Heart)
    .complete 4084,2
    .mob Irontree Stomper
    .mob Irontree Wanderer
    .isOnQuest 4084
step
    .goto Felwood,58.06,20.35
    >>Kill |cRXP_ENEMY_Warpwood Moss Flayer|r, |cRXP_ENEMY_Warpwood Shredder|r or |cRXP_ENEMY_Dessecus|r (elite, bring help). Loot |cRXP_LOOT_Blood Amber|r (Cleansing Felwood)
    .complete 4102,1
    .mob Warpwood Moss Flayer
    .mob Warpwood Shredder
    .mob Dessecus
step
    .goto Felwood,64.77,8.13
    >>Talk to |cRXP_FRIENDLY_Nafien|r
    .accept 8461 >>Accept Deadwood of the North
    .target Nafien
step
    .goto Felwood,64.77,8.13
    >>Talk to |cRXP_FRIENDLY_Nafien|r
    .turnin 8462 >>Turn in Speak to Nafien
    .target Nafien
    .isOnQuest 8462
step
    .goto Felwood,65.18,2.68
    >>Talk to |cRXP_FRIENDLY_Gorn One Eye|r
    .turnin -86798,1 >>Turn in Timbermaw Reinforcements if you have it
    .target Gorn One Eye
    .isOnQuest 86798
step
    .goto Felwood,65.18,2.68
    >>Talk to |cRXP_FRIENDLY_Gorn One Eye|r
    .accept 87346 >>Accept Chieftain Bloodmaw
    .target Gorn One Eye
    *Chieftain Bloodmaw: needed for quests in Blackmaw Hold
    *Only if you have done Timbermaw Reinforcements (86798, starts in Azshara)
    .isQuestTurnedIn 86798
step
    .goto Felwood,60.20,5.84
    >>Click |cRXP_PICK_Deadwood Cauldron|r
    .turnin -5084,1 >>Turn in Falling to Corruption if you have it
    .isOnQuest 5084
step
    .goto Felwood,60.20,5.84
    >>Click |cRXP_PICK_Deadwood Cauldron|r
    .accept 5085 >>Accept Mystery Goo (level 52)
    *Mystery Goo: keep it, you turn it in when you go to Donova Snowden in Winterspring
    *Only if you have done Falling to Corruption (5084, starts in Winterspring)
    .isQuestTurnedIn 5084
step
    .goto Felwood,62.75,7.74
    >>Kill |cRXP_ENEMY_Chieftain Bloodmaw|r. Loot |cRXP_LOOT_Bloodmaw's Basher|r (Chieftain Bloodmaw)
    .complete 87346,1
    .mob Chieftain Bloodmaw
    .isOnQuest 87346
step
    .goto Felwood,62.67,9.94
    >>Kill |cRXP_ENEMY_Deadwood Den Watcher|r (Deadwood of the North)
    >>Kill |cRXP_ENEMY_Deadwood Avenger|r (Deadwood of the North)
    >>Kill |cRXP_ENEMY_Deadwood Shaman|r (Deadwood of the North)
    .complete 8461,1
    .complete 8461,2
    .complete 8461,3
    .mob Deadwood Den Watcher
    .mob Deadwood Avenger
    .mob Deadwood Shaman
step
    .goto Felwood,64.77,8.13
    >>Talk to |cRXP_FRIENDLY_Nafien|r
    .turnin 8461 >>Turn in Deadwood of the North
    .accept 8465 >>Accept Speak to Salfa
    .target Nafien
    *Speak to Salfa: keep it, you turn it in when you go to Salfa in Winterspring
step
    .goto Felwood,65.18,2.68
    >>Talk to |cRXP_FRIENDLY_Gorn One Eye|r
    .turnin 87346 >>Turn in Chieftain Bloodmaw
    .target Gorn One Eye
    .isOnQuest 87346
step
    .goto Winterspring,38.94,36.31
    >>Kill |cRXP_ENEMY_Ragged Owlbeast|r (Wild Guardians)
    .complete 4521,2
    .mob Ragged Owlbeast
step
    .goto Winterspring,55.54,28.59
    >>Kill |cRXP_ENEMY_Raging Owlbeast|r (Wild Guardians)
    .complete 4521,1
    .mob Raging Owlbeast
step
    .goto Felwood,51.35,81.51
    >>Talk to |cRXP_FRIENDLY_Eridan Bluewind|r
    .turnin 4084 >>Turn in Silver Heart
    .target Eridan Bluewind
    .isOnQuest 4084
step
    .goto Felwood,51.35,82.01
    >>Talk to |cRXP_FRIENDLY_Jessir Moonbow|r
    .turnin 5203 >>Turn in Rescue From Jaedenar
    .accept 5204 >>Accept Retribution of the Light
    .target Jessir Moonbow
step
    .goto Felwood,51.14,81.75
    >>Talk to |cRXP_FRIENDLY_Kelek Skykeeper|r
    .turnin 86577 >>Turn in A Sampling of Putrescence
    .target Kelek Skykeeper
step
    .goto Felwood,50.89,81.62
    >>Talk to |cRXP_FRIENDLY_Taronn Redfeather|r
    .turnin 5156 >>Turn in Verifying the Corruption
    .target Taronn Redfeather
step
    .goto Felwood,46.75,83.13
    >>Talk to |cRXP_FRIENDLY_Maybess Riverbreeze|r
    .turnin 4102 >>Turn in Cleansing Felwood
    .accept 5887 >>Accept Salve via Hunting
    .target Maybess Riverbreeze
step
    .goto Felwood,37.66,61.23
    >>Kill |cRXP_ENEMY_Jaedenar Guardian|r, |cRXP_ENEMY_Jaedenar Cultist|r or |cRXP_ENEMY_Jaedenar Adept|r. Loot |cRXP_LOOT_Corrupted Soul Shard|r (Salve via Hunting)
    .complete 5887,1
    .mob Jaedenar Guardian
    .mob Jaedenar Cultist
    .mob Jaedenar Adept
step
    .goto Felwood,34.73,52.79
    >>Talk to |cRXP_FRIENDLY_Trull Failbane|r
    .turnin 4521 >>Turn in Wild Guardians
    .target Trull Failbane
step
    .goto Felwood,38.30,50.51
    >>Kill |cRXP_ENEMY_Rakaiah|r (Retribution of the Light)
    .complete 5204,1
    .mob Rakaiah
step
    .goto Felwood,38.50,50.41
    >>Talk to |cRXP_FRIENDLY_Remains of Trey Lightforge|r
    .turnin 5204 >>Turn in Retribution of the Light
    .accept 5385 >>Accept The Remains of Trey Lightforge
    .target Remains of Trey Lightforge
step
    .goto Felwood,46.75,83.13
    >>Talk to |cRXP_FRIENDLY_Maybess Riverbreeze|r
    .turnin 5887 >>Turn in Salve via Hunting
    .target Maybess Riverbreeze
step
    .goto Felwood,51.35,82.01
    >>Talk to |cRXP_FRIENDLY_Jessir Moonbow|r
    .turnin 5385 >>Turn in The Remains of Trey Lightforge
    .target Jessir Moonbow
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5165 >>Turn in Dousing the Flames of Protection
    .target Greta Mosshoof
    .isOnQuest 5165
step
    .goto Felwood,51.21,82.11
    >>|cRXP_WARN_The next quests are for level 55 and up. If you're lower, do another zone of your level first|r
    .xp 55
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .accept 91952 >>Accept The Source of the Corruption
    .target Greta Mosshoof
    *The Source of the Corruption: keep it, you turn it in when you go to Ketharas in Mount Hyjal
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .accept 5242 >>Accept A Final Blow
    .target Greta Mosshoof
    .isQuestTurnedIn 5165
step
    .goto Felwood,51.14,81.75
    >>Talk to |cRXP_FRIENDLY_Kelek Skykeeper|r
    .turnin -5128,1 >>Turn in Words of the High Chief if you have it
    .target Kelek Skykeeper
    .isOnQuest 5128
step
    .goto Felwood,34.73,52.79
    >>Talk to |cRXP_FRIENDLY_Trull Failbane|r
    .turnin -4882,1 >>Turn in Guarding Secrets if you have it
    .accept 4741 >>Accept Wild Guardians
    .target Trull Failbane
step
    .goto Felwood,34.73,52.79
    >>Talk to |cRXP_FRIENDLY_Trull Failbane|r
    .accept 4883 >>Accept Guarding Secrets
    .target Trull Failbane
    *Guarding Secrets: keep it, you turn it in when you go to Nara Wildmane in Thunder Bluff
    *Only if you have done Guarding Secrets (4882, starts in Winterspring)
    .isQuestTurnedIn 4882
step
    .goto Felwood,38.79,46.70
    >>Kill |cRXP_ENEMY_Salia|r (A Final Blow)
    >>Kill |cRXP_ENEMY_Shadow Lord Fel'dan|r. Loot |cRXP_LOOT_Shadow Lord Fel'dan's Head|r (A Final Blow)
    >>Kill |cRXP_ENEMY_Moora|r (A Final Blow)
    .complete 5242,1
    .complete 5242,2
    .complete 5242,3
    .mob Salia
    .mob Shadow Lord Fel'dan
    .mob Moora
    .isOnQuest 5242
step
    .goto Winterspring,64.95,60.29
    >>Kill |cRXP_ENEMY_Moontouched Owlbeast|r (Wild Guardians)
    .complete 4741,1
    .mob Moontouched Owlbeast
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5242 >>Turn in A Final Blow
    .target Greta Mosshoof
    .isOnQuest 5242
step
    .goto Felwood,34.73,52.79
    >>Talk to |cRXP_FRIENDLY_Trull Failbane|r
    .turnin 4741 >>Turn in Wild Guardians
    .accept 4721 >>Accept Wild Guardians
    .target Trull Failbane
step
    .goto Felwood,65.20,3.30
    >>Click |cRXP_PICK_Book|r
    .accept 84397 >>Accept Northern Kalimdor - A Comprehensive Guide
step
    .goto Felwood,65.20,3.30
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Northern Kalimdor - A Comprehensive Guide|r (Northern Kalimdor - A Comprehensive Guide)
    *Northern Kalimdor - A Comprehensive Guide: keep it, you turn it in when you go to Oran Snakewrithe in Undercity
    .complete 84397,1
step
    .goto Winterspring,64.77,20.84
    >>Kill |cRXP_ENEMY_Berserk Owlbeast|r (Wild Guardians)
    .complete 4721,1
    .mob Berserk Owlbeast
step
    .goto Felwood,34.73,52.79
    >>Talk to |cRXP_FRIENDLY_Trull Failbane|r
    .turnin 4721 >>Turn in Wild Guardians
    .target Trull Failbane
]])

-- Source: guides/horde/zones/51_60_Tanaris.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 51-60 Tanaris (H)
#displayname 51-60 Tanaris

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Tanaris,51.57,26.76
    >>|cRXP_WARN_The quests in this guide are for level 51 and up. If you're lower, do another zone of your level first|r
    .xp 51
step
    .goto Tanaris,51.57,26.76
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Mold Rhymes With...: from Apothecary Dithers in Tirisfal Glades
    +On my way
step
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r
    .accept 4504 >>Accept Super Sticky
    .target Tran'rek
step
    .goto Tanaris,50.89,26.96
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r
    .accept 4507 >>Accept Pawn Captures Queen
    .target Alchemist Pestlezugg
    *Only if you have done Bungle in the Jungle (4496, in the 46-50 guide)
    .isQuestTurnedIn 4496
step
    .goto Un'Goro Crater,59.91,30.32
    >>Kill |cRXP_ENEMY_Tar Creeper|r or |cRXP_ENEMY_Tar Beast|r. Loot |cRXP_LOOT_Super Sticky Tar|r (Super Sticky)
    .complete 4504,1
    .mob Tar Creeper
    .mob Tar Beast
step
    .goto Un'Goro Crater,43.85,81.39
    >>Kill |cRXP_ENEMY_Gorishi Hive Queen|r. Loot |cRXP_LOOT_Gorishi Queen Brain|r. You need |cRXP_LOOT_Gorishi Queen Lure|r for this, which the quest gives you (Pawn Captures Queen)
    .complete 4507,1
    .use 11833
    .mob Gorishi Hive Queen
    .isOnQuest 4507
step
    .goto Tanaris,50.89,26.96
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r
    .turnin 4507 >>Turn in Pawn Captures Queen
    .target Alchemist Pestlezugg
    .isOnQuest 4507
step
    .goto Tanaris,50.89,26.96
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r
    .accept 4509 >>Accept Calm Before the Storm
    .target Alchemist Pestlezugg
    *Calm Before the Storm: keep it, you turn it in when you go to Zilzibin Drumlore in Orgrimmar
    .isQuestTurnedIn 4507
step
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r
    .turnin 4504 >>Turn in Super Sticky
    .target Tran'rek
step
    .goto Tanaris,51.46,28.81
    >>Talk to |cRXP_FRIENDLY_Krinkle Goodsteel|r
    .turnin -4450,1 >>Turn in Ledger from Tanaris if you have it
    .target Krinkle Goodsteel
    .isOnQuest 4450
step
    .goto Tanaris,51.46,28.81
    >>|cRXP_WARN_The next quests are for level 55 and up. If you're lower, do another zone of your level first|r
    .xp 55
step
    .goto Tanaris,51.46,28.81
    >>Talk to |cRXP_FRIENDLY_Krinkle Goodsteel|r
    .turnin -5514,1 >>Turn in Mold Rhymes With... if you have it
    .target Krinkle Goodsteel
    .isOnQuest 5514
step
    .goto Tanaris,51.46,28.81
    >>Talk to |cRXP_FRIENDLY_Krinkle Goodsteel|r
    .accept 5802 >>Accept Fire Plume Forged
    .target Krinkle Goodsteel
    *Fire Plume Forged: keep it, you turn it in when you go to Apothecary Dithers in Tirisfal Glades
    *Fire Plume Forged: also to do elsewhere: Unfinished Skeleton Key from Fire Plume Ridge Lava Lake in Un'Goro Crater (49, 47)
    *Fire Plume Forged: needed for quests in Scholomance
    *Only if you have done Mold Rhymes With... (5514, starts in Tirisfal Glades)
    .isQuestTurnedIn 5514
step
    .goto Tanaris,52.39,26.97
    >>Click |cRXP_PICK_Egg-O-Matic|r
    .accept 2741 >>Accept The Super Egg-O-Matic
step
    .goto Feralas,57.31,77.35
    >>Open |cRXP_PICK_Hippogryph Egg|r. Loot |cRXP_LOOT_Hippogryph Egg|r (The Super Egg-O-Matic)
    .complete 2741,1
step
    .goto Tanaris,52.39,26.97
    >>Click |cRXP_PICK_Egg-O-Matic|r
    .turnin 2741 >>Turn in The Super Egg-O-Matic
step
    .goto Tanaris,66.89,24.03
    >>Talk to |cRXP_FRIENDLY_Prospector Ironboot|r
    .turnin -5065,1 >>Turn in The Lost Tablets of Mosh'aru if you have it
    .target Prospector Ironboot
    .isOnQuest 5065
step
    .goto Tanaris,66.89,24.03
    >>Talk to |cRXP_FRIENDLY_Prospector Ironboot|r
    .accept 4788 >>Accept The Final Tablets
    .target Prospector Ironboot
    *The Final Tablets: done inside Blackrock Spire. Pick it up now, finish it with a group
    *Only if you have done The Lost Tablets of Mosh'aru (5065, done in Eastern Plaguelands)
    .isQuestTurnedIn 5065
step
    .goto Tanaris,66.89,24.03
    >>Talk to |cRXP_FRIENDLY_Prospector Ironboot|r
    .accept 8181 >>Accept Confront Yeh'kinya
    .target Prospector Ironboot
    .isQuestTurnedIn 4788
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 8181 >>Turn in Confront Yeh'kinya
    .target Yeh'kinya
    .isOnQuest 8181
step
    .goto Tanaris,66.89,24.03
    >>Talk to |cRXP_FRIENDLY_Prospector Ironboot|r
    .accept 8182 >>Accept The Hand of Rastakhan
    .target Prospector Ironboot
    *The Hand of Rastakhan: keep it, you turn it in when you go to Molthor in Stranglethorn Vale
    .isQuestTurnedIn 8181
step
    .goto Tanaris,59.27,91.55
    >>Click |cRXP_PICK_Half-Buried Mech|r
    .accept 84135 >>Accept Beach Bot
step
    .goto Tanaris,59.26,91.57
    >>Click |cRXP_PICK_Access Hatch|r
    .turnin 84135 >>Turn in Beach Bot
]])

-- Source: guides/horde/zones/52_55_Eastern_Plaguelands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 52-55 Eastern Plaguelands (H)
#displayname 52-55 Eastern Plaguelands
#next 57-60 Eastern Plaguelands (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Eastern Plaguelands,71.70,50.04
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Lost Tablets of Mosh'aru: level 55, from Prospector Ironboot in Tanaris
    *Little Pamela: from Marlene Redpath in Western Plaguelands
    *Sister Pamela: from Jessica Redpath in Winterspring
    *Brother Carlin: from Chromie in Western Plaguelands
    *River Ends: from Fallen Skyborne in Western Plaguelands
    +On my way
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin -5210,1 >>Turn in Brother Carlin if you have it
    .target Carlin Redpath
    .isOnQuest 5210
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .accept 5168 >>Accept Heroes of Darrowshire
    .target Carlin Redpath
    *Only if you have done Brother Carlin (5210, starts in Western Plaguelands)
    .isQuestTurnedIn 5210
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .accept 5181 >>Accept Villains of Darrowshire
    .target Carlin Redpath
    *Only if you have done Brother Carlin (5210, starts in Western Plaguelands)
    .isQuestTurnedIn 5210
step
    .goto Eastern Plaguelands,69.93,53.72
    >>Talk to |cRXP_FRIENDLY_Caretaker Alen|r
    .accept 6021 >>Accept Zaeldarr the Outcast
    .target Caretaker Alen
step
    .goto Eastern Plaguelands,46.86,55.43
    >>Open |cRXP_PICK_Shattered Sword of Marduk|r. Loot |cRXP_LOOT_Shattered Sword of Marduk|r (Villains of Darrowshire)
    .complete 5181,2
    .isOnQuest 5181
step
    .goto Eastern Plaguelands,31.15,77.98
    >>Talk to |cRXP_FRIENDLY_Pamela Redpath|r
    .turnin -5142,1 >>Turn in Little Pamela if you have it
    .turnin -5601,1 >>Turn in Sister Pamela if you have it
    .accept 5149 >>Accept Pamela's Doll
    .target Pamela Redpath
step
    .goto Eastern Plaguelands,31.15,77.98
    >>Get |cRXP_LOOT_Pamela's Doll|r. Check the quest log for where (Pamela's Doll)
    *The arrow points to your next stop
    .complete 5149,1
step
    .goto Eastern Plaguelands,31.15,77.98
    >>Talk to |cRXP_FRIENDLY_Pamela Redpath|r
    .turnin 5149 >>Turn in Pamela's Doll
    .accept 5152 >>Accept Auntie Marlene
    .accept 5241 >>Accept Uncle Carlin
    .target Pamela Redpath
    *Auntie Marlene: keep it, you turn it in when you go to Marlene Redpath in Western Plaguelands
step
    .goto Eastern Plaguelands,23.07,72.63
    >>Kill |cRXP_ENEMY_Zaeldarr the Outcast|r. Loot |cRXP_LOOT_Zaeldarr's Head|r (Zaeldarr the Outcast)
    .complete 6021,1
    .mob Zaeldarr the Outcast
step
    .goto Western Plaguelands,63.79,57.19
    >>Open |cRXP_PICK_Redpath's Shield|r. Loot |cRXP_LOOT_Redpath's Shield|r (Heroes of Darrowshire)
    .complete 5168,2
    .isOnQuest 5168
step
    .goto Western Plaguelands,42.52,18.99
    >>Open |cRXP_PICK_Chair|r. Loot |cRXP_LOOT_Davil's Libram|r (Heroes of Darrowshire)
    .complete 5168,1
    .isOnQuest 5168
step
    .goto Eastern Plaguelands,4.04,32.99
    >>Click |cRXP_PICK_Argent Wayfinder|r
    .turnin -7790,1 >>Turn in River Ends if you have it
    .isOnQuest 7790
step
    .goto Eastern Plaguelands,4.04,32.99
    >>Click |cRXP_PICK_Argent Wayfinder|r
    .accept 8152 >>Accept Rapid Escape (level 53)
    *Only if you have done River Ends (7790, starts in Western Plaguelands)
    .isQuestTurnedIn 7790
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5543 >>Accept Blood Tinged Skies
    .accept 5542 >>Accept Demon Dogs
    .accept 5544 >>Accept Carrion Grubbage
    .target Tirion Fordring
    *Blood Tinged Skies: needed for quests in Stratholme
    *Demon Dogs: needed for quests in Stratholme
    *Carrion Grubbage: needed for quests in Stratholme
step
    .goto Eastern Plaguelands,17.81,56.01
    >>Kill |cRXP_ENEMY_Plaguehound Runt|r (Demon Dogs)
    .complete 5542,1
    .mob Plaguehound Runt
step
    .goto Eastern Plaguelands,24.71,57.47
    >>Kill |cRXP_ENEMY_Plaguebat|r (Blood Tinged Skies)
    .complete 5543,1
    .mob Plaguebat
step
    .goto Eastern Plaguelands,44.34,41.18
    >>Open |cRXP_PICK_Horgus' Skull|r. Loot |cRXP_LOOT_Skull of Horgus|r (Villains of Darrowshire)
    .complete 5181,1
    .isOnQuest 5181
step
    .goto Eastern Plaguelands,48.06,49.08
    >>Kill |cRXP_ENEMY_Plaguehound|r (Demon Dogs)
    .complete 5542,2
    .mob Plaguehound
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5181 >>Turn in Villains of Darrowshire
    .target Carlin Redpath
    .isOnQuest 5181
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5168 >>Turn in Heroes of Darrowshire
    .target Carlin Redpath
    .isOnQuest 5168
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5241 >>Turn in Uncle Carlin
    .accept 5211 >>Accept Defenders of Darrowshire
    .target Carlin Redpath
step
    .goto Eastern Plaguelands,71.63,50.09
    >>Talk to |cRXP_FRIENDLY_Duke Nicholas Zverenhoff|r
    .turnin -6030,1 >>Turn in Duke Nicholas Zverenhoff if you have it
    .accept 5503 >>Accept Argent Dawn Commission
    .turnin 5503 >>Turn in Argent Dawn Commission
    .target Duke Nicholas Zverenhoff
step
    .goto Eastern Plaguelands,51.72,58.32
    >>Go to |cRXP_PICK_Darrowshire Spirit|r and do what the quest asks (Defenders of Darrowshire)
    .complete 5211,1
    .target Darrowshire Spirit
step
    .goto Eastern Plaguelands,69.93,53.72
    >>Talk to |cRXP_FRIENDLY_Caretaker Alen|r
    .turnin 6021 >>Turn in Zaeldarr the Outcast
    .target Caretaker Alen
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5211 >>Turn in Defenders of Darrowshire
    .target Carlin Redpath
step
    .goto Eastern Plaguelands,70.88,48.21
    >>Talk to |cRXP_FRIENDLY_Argent Medic|r
    .turnin 8152 >>Turn in Rapid Escape
    .target Argent Medic
    .isOnQuest 8152
step
    .goto Eastern Plaguelands,70.88,48.21
    >>Talk to |cRXP_FRIENDLY_Argent Medic|r
    .accept 97986 >>Accept Argent Arbiter (level 53)
    .target Argent Medic
    .isQuestTurnedIn 8152
step
    .goto Eastern Plaguelands,50.97,45.73
    >>Kill |cRXP_ENEMY_Carrion Grub|r. Loot |cRXP_LOOT_Slab of Carrion Worm Meat|r (Carrion Grubbage)
    .complete 5544,1
    .mob Carrion Grub
step
    .goto Eastern Plaguelands,40.52,35.35
    >>Talk to |cRXP_FRIENDLY_Argent Medic|r
    .turnin 97986 >>Turn in Argent Arbiter
    .target Argent Medic
    .isOnQuest 97986
step
    .goto Eastern Plaguelands,40.52,35.35
    >>Talk to |cRXP_FRIENDLY_Argent Medic|r
    .accept 98109 >>Accept Bleeding Edge (level 53)
    .target Argent Medic
    .isQuestTurnedIn 97986
step
    .goto Eastern Plaguelands,44.45,28.28
    >>Kill |cRXP_ENEMY_Frenzied Plaguehound|r (Demon Dogs)
    .complete 5542,3
    .mob Frenzied Plaguehound
step
    .goto Eastern Plaguelands,50.92,11.48
    >>Talk to |cRXP_FRIENDLY_Adon|r
    .turnin 98109 >>Turn in Bleeding Edge
    .target Adon
    .isOnQuest 98109
step
    .goto Eastern Plaguelands,50.92,11.48
    >>Talk to |cRXP_FRIENDLY_Adon|r
    .accept 97988 >>Accept Orgrimmar's Windshapers (level 53)
    .target Adon
    *Orgrimmar's Windshapers: keep it, you turn it in when you go to Corswyn Aseril in Orgrimmar
    .isQuestTurnedIn 98109
step
    .goto Eastern Plaguelands,11.36,26.37
    >>Talk to |cRXP_FRIENDLY_Augustus the Touched|r
    .accept 6164 >>Accept Augustus' Receipt Book
    .target Augustus the Touched
step
    .goto Eastern Plaguelands,14.04,24.22
    >>Open |cRXP_PICK_Augustus' Receipt Book|r. Loot |cRXP_LOOT_Augustus' Receipt Book|r (Augustus' Receipt Book)
    .complete 6164,1
step
    .goto Eastern Plaguelands,11.36,26.37
    >>Talk to |cRXP_FRIENDLY_Augustus the Touched|r
    .turnin 6164 >>Turn in Augustus' Receipt Book
    .target Augustus the Touched
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5543 >>Turn in Blood Tinged Skies
    .turnin 5542 >>Turn in Demon Dogs
    .turnin 5544 >>Turn in Carrion Grubbage
    .accept 5742 >>Accept Redemption
    .target Tirion Fordring
    *Redemption: needed for quests in Stratholme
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
    *Of Forgotten Memories: needed for quests in Stratholme
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin -5961,1 >>Turn in The Champion of the Banshee Queen if you have it
    .target Nathanos Blightcaller
    .isOnQuest 5961
step
    .goto Eastern Plaguelands,23.85,74.22
    >>Kill |cRXP_ENEMY_Mercutio Filthgorger|r. Loot |cRXP_LOOT_Taelan's Hammer|r (Of Forgotten Memories)
    .complete 5781,1
    .mob Mercutio Filthgorger
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5781 >>Turn in Of Forgotten Memories
    .target Tirion Fordring
step
    .goto Eastern Plaguelands,5.16,35.57
    >>|cRXP_WARN_The next quests are for level 55 and up. If you're lower, do another zone of your level first|r
    .xp 55
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5845 >>Accept Of Lost Honor
    .target Tirion Fordring
    *Of Lost Honor: needed for quests in Stratholme
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6022 >>Accept To Kill With Purpose
    .target Nathanos Blightcaller
    *To Kill With Purpose: needed for quests in Stratholme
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
    .accept 6042 >>Accept Un-Life's Little Annoyances
    .target Nathanos Blightcaller
    *Un-Life's Little Annoyances: needed for quests in Stratholme
step
    .goto Eastern Plaguelands,44.81,31.04
    >>Kill |cRXP_ENEMY_Monstrous Plaguebat|r (Un-Life's Little Annoyances)
    .complete 6042,2
    .mob Monstrous Plaguebat
step
    .goto Eastern Plaguelands,63.43,7.84
    >>Open |cRXP_PICK_Third Mosh'aru Tablet|r. Loot |cRXP_LOOT_Third Mosh'aru Tablet|r (The Lost Tablets of Mosh'aru)
    >>Open |cRXP_PICK_Fourth Mosh'aru Tablet|r. Loot |cRXP_LOOT_Fourth Mosh'aru Tablet|r (The Lost Tablets of Mosh'aru)
    *The Lost Tablets of Mosh'aru: keep it, you turn it in when you go to Prospector Ironboot in Tanaris
    .complete 5065,1
    .complete 5065,2
    .isOnQuest 5065
step
    .goto Eastern Plaguelands,62.53,26.81
    >>Open |cRXP_PICK_Symbol of Lost Honor|r. Loot |cRXP_LOOT_Symbol of Lost Honor|r (Of Lost Honor)
    .complete 5845,1
step
    .goto Eastern Plaguelands,70.88,48.43
    >>Talk to |cRXP_FRIENDLY_Smokey LaRue|r
    .accept 6026 >>Accept That's Asking A Lot
    .target Smokey LaRue
step
    .goto Eastern Plaguelands,70.88,48.43
    >>Bring |cRXP_LOOT_Unstable Trigger|r: from the auction house, a vendor or a profession (That's Asking A Lot)
    >>Bring |cRXP_LOOT_Hi-Explosive Bomb|r: from the auction house, a vendor or a profession (That's Asking A Lot)
    >>Bring |cRXP_LOOT_Golden Rod|r: from the auction house, a vendor or a profession (That's Asking A Lot)
    >>Bring |cRXP_LOOT_Thorium Bar|r: from the auction house, a vendor or a profession (That's Asking A Lot)
    *The arrow points to your next stop
    .complete 6026,4
    .complete 6026,3
    .complete 6026,2
    .complete 6026,1
step
    .goto Eastern Plaguelands,70.88,48.43
    >>Talk to |cRXP_FRIENDLY_Smokey LaRue|r
    .turnin 6026 >>Turn in That's Asking A Lot
    .accept 6041 >>Accept When Smokey Sings, I Get Violent
    .target Smokey LaRue
step
    .goto Eastern Plaguelands,43.46,51.71
    >>Kill |cRXP_ENEMY_Noxious Plaguebat|r (Un-Life's Little Annoyances)
    .complete 6042,1
    .mob Noxious Plaguebat
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6042 >>Turn in Un-Life's Little Annoyances
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5845 >>Turn in Of Lost Honor
    .accept 5846 >>Accept Of Love and Family
    .target Tirion Fordring
    *Of Love and Family: keep it, you turn it in when you go to Artist Renfray in Western Plaguelands
    *Of Love and Family: needed for quests in Stratholme
step
    .goto Eastern Plaguelands,22.69,29.17
    >>Go to |cRXP_PICK_Scourge Structure|r and do what the quest asks (When Smokey Sings, I Get Violent)
    .complete 6041,1
    .use 15736
    .target Scourge Structure
step
    .goto Eastern Plaguelands,70.88,48.43
    >>Talk to |cRXP_FRIENDLY_Smokey LaRue|r
    .turnin 6041 >>Turn in When Smokey Sings, I Get Violent
    .target Smokey LaRue
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r
    .accept 5529 >>Accept Plagued Hatchlings
    .target Betina Bigglezink
    *Plagued Hatchlings: done inside Scholomance. Pick it up now, finish it with a group
]])

-- Source: guides/horde/zones/52_55_Swamp_of_Sorrows.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 52-55 Swamp of Sorrows (H)
#displayname 52-55 Swamp of Sorrows
#next 56-60 Burning Steppes (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Swamp of Sorrows,25.98,31.40
    >>|cRXP_WARN_The quests in this guide are for level 52 and up. If you're lower, do another zone of your level first|r
    .xp 52
step
    .goto Swamp of Sorrows,25.98,31.40
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Abridged Notes on Draenethyst: from Azore Aldamort in Desolace
    +On my way
step
    .goto Swamp of Sorrows,25.98,31.40
    >>Talk to |cRXP_FRIENDLY_Magtoor|r
    .turnin -93678,1 >>Turn in Abridged Notes on Draenethyst if you have it
    .target Magtoor
    .isOnQuest 93678
step
    .goto Swamp of Sorrows,25.98,31.40
    >>Talk to |cRXP_FRIENDLY_Magtoor|r
    .accept 93679 >>Accept Visions of Another
    .target Magtoor
    *Only if you have done Abridged Notes on Draenethyst (93678, starts in Desolace)
    .isQuestTurnedIn 93678
step
    .goto Swamp of Sorrows,24.69,31.48
    >>Watch Onku's vision with Magtoor (Visions of Another)
    .complete 93679,1
    .isOnQuest 93679
step
    .goto Swamp of Sorrows,25.98,31.40
    >>Talk to |cRXP_FRIENDLY_Magtoor|r
    .turnin 93679 >>Turn in Visions of Another
    .target Magtoor
    .isOnQuest 93679
step
    .goto Swamp of Sorrows,25.98,31.40
    >>Talk to |cRXP_FRIENDLY_Magtoor|r
    .accept 93684 >>Accept The Found One
    .target Magtoor
    *The Found One: keep it, you turn it in when you go to Kum'isha the Collector in Blasted Lands
    .isQuestTurnedIn 93679
step
    .goto Swamp of Sorrows,44.97,57.37
    >>Talk to |cRXP_FRIENDLY_Bengor|r
    .accept 2623 >>Accept The Swamp Talker
    .target Bengor
    *Only if you have done The Missing Orders (2622, in the 41-50 guide)
    .isQuestTurnedIn 2622
step
    .goto Swamp of Sorrows,63.60,86.40
    >>Kill |cRXP_ENEMY_Swamp Talker|r. Loot |cRXP_LOOT_Warchief's Orders|r (The Swamp Talker)
    .complete 2623,1
    .mob Swamp Talker
    .isOnQuest 2623
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin -3626,1 >>Turn in Return to the Blasted Lands if you have it
    .turnin -2681,1 >>Turn in The Stones That Bind Us if you have it
    .target Fallen Hero of the Horde
    .isOnQuest 3626,2681
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .accept 2702 >>Accept Heroes of Old
    .target Fallen Hero of the Horde
    *Only if you have done The Stones That Bind Us (2681, done in Blasted Lands)
    .isQuestTurnedIn 2681
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin -2743,1 >>Turn in The Cover of Darkness if you have it
    .target Fallen Hero of the Horde
    .isOnQuest 2743
step
    .goto Swamp of Sorrows,33.49,65.99
    >>Talk to |cRXP_FRIENDLY_Corporal Thund Splithoof|r
    .turnin 2702 >>Turn in Heroes of Old
    .target Corporal Thund Splithoof
    .isOnQuest 2702
step
    .goto Swamp of Sorrows,33.49,65.99
    >>Talk to |cRXP_FRIENDLY_Corporal Thund Splithoof|r
    .accept 2701 >>Accept Heroes of Old
    .target Corporal Thund Splithoof
    .isQuestTurnedIn 2702
step
    .goto Swamp of Sorrows,33.26,66.22
    >>Click |cRXP_PICK_Spectral Lockbox|r
    .turnin 2701 >>Turn in Heroes of Old
    .isOnQuest 2701
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .accept 2721 >>Accept Kirith
    .target Fallen Hero of the Horde
    *Kirith: keep it, you turn it in when you go to Spirit of Kirith in Blasted Lands
    .isQuestTurnedIn 2701
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin 2623 >>Turn in The Swamp Talker
    .target Fallen Hero of the Horde
    .isOnQuest 2623
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .accept 2801 >>Accept A Tale of Sorrow
    .target Fallen Hero of the Horde
    .isQuestTurnedIn 2623
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r again (A Tale of Sorrow)
    .complete 2801,1
    .target Fallen Hero of the Horde
    .isOnQuest 2801
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin 2801 >>Turn in A Tale of Sorrow
    .target Fallen Hero of the Horde
    .isOnQuest 2801
step
    .goto Swamp of Sorrows,13.67,71.72
    >>Talk to |cRXP_FRIENDLY_Itharius|r until you get |cRXP_LOOT_Oathstone of Ysera's Dragonflight|r, then use it to start the quest
    .target Itharius
    .collect 10589,1,3374
    .use 10589
    .accept 3374 >>Accept The Essence of Eranikus
    *Only if you have done The Essence of Eranikus (3373)
    .isQuestTurnedIn 3373
step
    .goto Swamp of Sorrows,13.67,71.72
    >>You already carry |cRXP_LOOT_Chained Essence of Eranikus|r (The Essence of Eranikus)
    *The arrow points to your next stop
    .complete 3374,1
    .isOnQuest 3374
step
    .goto Swamp of Sorrows,13.67,71.72
    >>Talk to |cRXP_FRIENDLY_Itharius|r
    .turnin 3374 >>Turn in The Essence of Eranikus
    .target Itharius
    .isOnQuest 3374
step
    .goto Swamp of Sorrows,13.67,71.72
    >>Talk to |cRXP_FRIENDLY_Itharius|r
    .accept 3512 >>Accept In Eranikus' Own Words
    .target Itharius
    *In Eranikus' Own Words: keep it, you turn it in when you go to Umbranse the Spiritspeaker in Winterspring
    .isQuestTurnedIn 3374
]])

-- Source: guides/horde/zones/52_55_Undercity.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 52-55 Undercity (H)
#displayname 52-55 Undercity
#next 57-60 Undercity (H)

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,63.90,44.08
    >>|cRXP_WARN_The quests in this guide are for level 52 and up. If you're lower, do another zone of your level first|r
    .xp 52
step
    .goto Undercity,63.90,44.08
    >>Talk to |cRXP_FRIENDLY_Harbinger Balthazad|r
    .accept 1004 >>Accept The New Frontier (level 54)
    .accept 7492 >>Accept Camp Mojache (level 54)
    .target Harbinger Balthazad
    *The New Frontier: keep it, you turn it in when you go to Arch Druid Hamuul Runetotem in Thunder Bluff
    *Camp Mojache: keep it, you turn it in when you go to Talo Thornhoof in Feralas
    *Camp Mojache: a quest of Dire Maul, done there or close by
step
    .goto Undercity,54.70,38.76
    >>Talk to |cRXP_FRIENDLY_Abigail Sawyer|r
    .turnin -97001,1 >>Turn in Sawyer's Legacy if you have it
    .accept 97000 >>Accept Grain of Memory (level 54)
    .target Abigail Sawyer
    *Grain of Memory: keep it, you turn it in when you go to Old Wardrobe in Mount Hyjal
step
    .goto Undercity,50.14,67.97
    >>Talk to |cRXP_FRIENDLY_Apothecary Zinge|r
    .accept 4133 >>Accept Vivian Lagrave
    .target Apothecary Zinge
    *Vivian Lagrave: keep it, you turn it in when you go to Shadowmage Vivian Lagrave in Badlands
    *Vivian Lagrave: a quest of Blackrock Depths, done there or close by
step
    .goto Undercity,58.05,91.79
    >>Talk to |cRXP_FRIENDLY_Lady Sylvanas Windrunner|r
    .accept 5961 >>Accept The Champion of the Banshee Queen (level 54)
    .target Lady Sylvanas Windrunner
    *The Champion of the Banshee Queen: keep it, you turn it in when you go to Nathanos Blightcaller in Eastern Plaguelands
]])

-- Source: guides/horde/zones/54_55_Mount_Hyjal.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 54-55 Mount Hyjal (H)
#displayname 54-55 Mount Hyjal
#next 56-60 Mount Hyjal (H)

step
    .goto 2482,18.78,62.01
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Grain of Memory: from Abigail Sawyer in Undercity
    *The Pact: from Dendrite Starblaze in Moonglade
    +On my way
step
    .goto 2482,18.78,62.01
    >>Talk to |cRXP_FRIENDLY_Eluneth|r
    .accept 90865 >>Accept Eyes of the Watchers
    .target Eluneth
step
    .goto 2482,13.82,54.75
    >>Talk to |cRXP_FRIENDLY_Zet'gan|r
    .accept 92609 >>Accept Feathers in Flight
    .accept 95026 >>Accept Blight No More
    .target Zet'gan
step
    .goto 2482,12.93,52.85
    >>Talk to |cRXP_FRIENDLY_Ortak Lomgok|r
    .accept 96616 >>Accept Herbs for the Bruised and Weary
    .accept 97119 >>Accept Now We're Cooking
    .target Ortak Lomgok
step
    .goto 2482,12.93,52.85
    >>Bring |cRXP_LOOT_Savory Stag Sliders|r: from the auction house, a vendor or a profession (Now We're Cooking)
    *The arrow points to your next stop
    .complete 97119,1
step
    .goto 2482,12.93,52.85
    >>Talk to |cRXP_FRIENDLY_Ortak Lomgok|r
    .turnin 97119 >>Turn in Now We're Cooking
    .target Ortak Lomgok
step
    .goto 2482,14.40,47.13
    >>Talk to |cRXP_FRIENDLY_Wild Chicken|r
    .accept 96601 >>Accept CLUCK! CLUCK!
    .target Wild Chicken
step
    .goto 2482,13.50,44.28
    >>Open |cRXP_PICK_Especially Delicious Berry Bush|r. Loot |cRXP_LOOT_Especially Delicious Berries|r (CLUCK! CLUCK!)
    .complete 96601,1
step
    .goto 2482,14.40,47.13
    >>Talk to |cRXP_FRIENDLY_Wild Chicken|r
    .turnin 96601 >>Turn in CLUCK! CLUCK!
    .target Wild Chicken
step
    .goto 2482,23.93,52.72
    >>Kill |cRXP_ENEMY_Eternal Sentry|r. Loot |cRXP_LOOT_Watcher's Eye|r (Eyes of the Watchers)
    .complete 90865,1
    .mob Eternal Sentry
step
    .goto 2482,31.30,50.30
    >>Talk to |cRXP_FRIENDLY_Shalla'kal|r
    .accept 93615 >>Accept Kits and Cats
    .target Shalla'kal
step
    .goto 2482,32.89,54.44
    >>Talk to |cRXP_FRIENDLY_Galvinquam Leafsyre|r
    .accept 96979 >>Accept Sacred Refreshment
    .target Galvinquam Leafsyre
step
    .goto 2482,31.50,58.59
    >>Talk to |cRXP_FRIENDLY_Barkskin Matriarch|r
    .accept 91698 >>Accept Barkskin Breakout
    .target Barkskin Matriarch
step
    .goto 2482,30.13,57.81
    >>Kill |cRXP_ENEMY_Deadwood Warden|r. Loot |cRXP_LOOT_Deadwood Key|r (Barkskin Breakout)
    .complete 91698,1
    .mob Deadwood Warden
step
    .goto 2482,31.50,58.59
    >>Talk to |cRXP_FRIENDLY_Barkskin Matriarch|r
    .turnin 91698 >>Turn in Barkskin Breakout
    .accept 91696 >>Accept Open Season
    .target Barkskin Matriarch
step
    .goto 2482,26.53,61.73
    >>Go to |cRXP_PICK_Whisperfur|r and do what the quest asks (Kits and Cats)
    .complete 93615,2
    .target Whisperfur
step
    .goto 2482,20.56,71.73
    >>Talk to |cRXP_FRIENDLY_Brerufa|r
    .turnin 91696 >>Turn in Open Season
    .accept 93952 >>Accept Balance Through Strength
    .target Brerufa
step
    .goto 2482,23.30,67.53
    >>Kill |cRXP_ENEMY_Deadwood Den Guardian|r (Balance Through Strength)
    .complete 93952,1
    .mob Deadwood Den Guardian
step
    .goto 2482,20.56,71.73
    >>Talk to |cRXP_FRIENDLY_Brerufa|r
    .turnin 93952 >>Turn in Balance Through Strength
    .accept 92111 >>Accept Of Friend and Fur
    .target Brerufa
step
    .goto 2482,20.16,77.99
    >>Talk to |cRXP_FRIENDLY_Fennar Mossmane|r
    .accept 93828 >>Accept Herbs of the Hollow
    .target Fennar Mossmane
step
    .goto 2482,20.16,77.99
    >>Do what the quest log asks (Herbs of the Hollow)
    *The arrow points to your next stop
    +Herbs of the Hollow: done
step
    .goto 2482,20.16,77.99
    >>Talk to |cRXP_FRIENDLY_Fennar Mossmane|r
    .turnin 93828 >>Turn in Herbs of the Hollow
    .accept 93830 >>Accept Water of Hyjal
    .target Fennar Mossmane
step
    .goto 2482,20.16,77.99
    >>Get |cRXP_LOOT_Filled Hyjal Waterskin|r. Check the quest log for where (Water of Hyjal)
    *The arrow points to your next stop
    .complete 93830,1
step
    .goto 2482,20.16,77.99
    >>Talk to |cRXP_FRIENDLY_Fennar Mossmane|r
    .turnin 93830 >>Turn in Water of Hyjal
    .target Fennar Mossmane
step
    .goto 2482,21.08,78.51
    >>Talk to |cRXP_FRIENDLY_Dala Fairmaw|r
    .accept 93834 >>Accept Burrow Beetles
    .target Dala Fairmaw
step
    .goto 2482,21.08,80.19
    >>Talk to |cRXP_FRIENDLY_Osi Mistpaw|r
    .turnin 92111 >>Turn in Of Friend and Fur
    .accept 93831 >>Accept Sweetpaw Jam
    .target Osi Mistpaw
step
    .goto 2482,26.27,76.83
    >>Open |cRXP_PICK_Bear Berries|r. Loot |cRXP_LOOT_Bear Berries|r (Sweetpaw Jam)
    .complete 93831,1
step
    .goto 2482,21.08,80.19
    >>Talk to |cRXP_FRIENDLY_Osi Mistpaw|r
    .turnin 93831 >>Turn in Sweetpaw Jam
    .accept 91697 >>Accept Meet the Elders
    .target Osi Mistpaw
step
    .goto 2482,21.77,79.37
    >>Talk to |cRXP_FRIENDLY_Elder Pinespeaker|r or do what the quest asks there (Meet the Elders)
    .complete 91697,1
    .target Elder Pinespeaker
step
    .goto 2482,21.77,79.37
    >>Talk to |cRXP_FRIENDLY_Elder Pinespeaker|r
    .accept 93833 >>Accept Wicked Wisdom
    .accept 95108 >>Accept Mystic Mix
    .target Elder Pinespeaker
step
    .goto 2482,21.77,78.98
    >>Do what the quest log asks (Mystic Mix)
    *The arrow points to your next stop
    +Mystic Mix: done
step
    .goto 2482,21.77,78.98
    >>Talk to |cRXP_FRIENDLY_Elder Mistpaw|r
    .turnin 95108 >>Turn in Mystic Mix
    .accept 93832 >>Accept Shatter the Stonewatchers
    .accept 95107 >>Accept Deeproar Down
    .accept 94504 >>Accept Barkskin Beginnings
    .turnin 94504 >>Turn in Barkskin Beginnings
    .target Elder Mistpaw
step
    .goto 2482,21.77,78.98
    >>Talk to |cRXP_FRIENDLY_Elder Mistpaw|r or do what the quest asks there (Meet the Elders)
    .complete 91697,2
    .target Elder Mistpaw
step
    .goto 2482,21.77,78.98
    >>Talk to |cRXP_FRIENDLY_Elder Mistpaw|r
    .turnin 91697 >>Turn in Meet the Elders
    .accept 93826 >>Accept Deal Dread to Deadwood
    .target Elder Mistpaw
step
    .goto 2482,21.71,78.85
    >>Kill |cRXP_ENEMY_Burrow Beetle|r. Loot |cRXP_LOOT_Burrow Beetle Bits|r (Burrow Beetles)
    .complete 93834,1
    .mob Burrow Beetle
step
    .goto 2482,21.08,78.51
    >>Talk to |cRXP_FRIENDLY_Dala Fairmaw|r
    .turnin 93834 >>Turn in Burrow Beetles
    .target Dala Fairmaw
step
    .goto 2482,20.82,79.81
    >>Talk to |cRXP_FRIENDLY_Suma Mossmane|r
    .accept 93825 >>Accept Barkbound Blessings
    .target Suma Mossmane
step
    .goto 2482,18.52,78.60
    >>Talk to |cRXP_FRIENDLY_Thobon Sapclaw|r
    .accept 93827 >>Accept Windswept Wards
    .target Thobon Sapclaw
step
    .goto 2482,19.40,62.70
    >>Click |cRXP_PICK_Loose Cog|r
    .accept 94479 >>Accept One Person's Trash
step
    .goto 2482,18.78,62.01
    >>Talk to |cRXP_FRIENDLY_Eluneth|r
    .turnin 90865 >>Turn in Eyes of the Watchers
    .target Eluneth
step
    .goto 2482,20.35,59.30
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .accept 92100 >>Accept Anywhere But Here
    .target Veteran of the Third War
step
    .goto 2482,27.41,59.11
    >>Kill |cRXP_ENEMY_Chieftain Deeproar|r (Deeproar Down)
    >>Kill |cRXP_ENEMY_Chieftain Deeproar|r. Loot |cRXP_LOOT_Broken Staff|r (Deeproar Down)
    .complete 95107,1
    .complete 95107,2
    .mob Chieftain Deeproar
step
    .goto 2482,34.78,68.36
    >>Kill |cRXP_ENEMY_Deadwood Totemic|r (Deal Dread to Deadwood)
    >>Kill |cRXP_ENEMY_Deadwood Fel-Tender|r (Deal Dread to Deadwood)
    .complete 93826,1
    .complete 93826,2
    .mob Deadwood Totemic
    .mob Deadwood Fel-Tender
step
    .goto 2482,33.70,76.69
    >>Open |cRXP_PICK_Moonveil Moss|r. Loot |cRXP_LOOT_Moonveil Moss|r (Barkbound Blessings)
    .complete 93825,1
step
    .goto 2482,32.85,81.12
    >>Open |cRXP_PICK_Hyjal Owl Nest|r. Loot |cRXP_LOOT_Hyjal Owl Feather|r (Feathers in Flight)
    .complete 92609,1
step
    .goto 2482,36.73,78.34
    >>Talk to |cRXP_FRIENDLY_Velician|r
    .accept 96321 >>Accept The Dying God
    .target Velician
step
    .goto 2482,48.26,85.72
    >>Talk to |cRXP_FRIENDLY_Curious Crow|r
    .turnin 96321 >>Turn in The Dying God
    .accept 95317 >>Accept Notation, Notation, Notation
    .accept 95320 >>Accept A Curious Question
    .accept 96131 >>Accept An Oldstone But An Old Friend
    .target Curious Crow
step
    .goto 2482,54.05,84.39
    >>Talk to |cRXP_FRIENDLY_Hyacinth|r
    .accept 91754 >>Accept Rub Some Dirt In It
    .accept 91755 >>Accept Leaves to Ligatures
    .target Hyacinth
step
    .goto 2482,54.83,84.56
    >>Talk to |cRXP_FRIENDLY_Thylaen|r
    .accept 91923 >>Accept Celastrus the Bitter
    .target Thylaen
step
    .goto 2482,48.58,73.54
    >>Talk to |cRXP_FRIENDLY_Felflick|r
    .turnin 95320 >>Turn in A Curious Question
    .accept 95318 >>Accept Taste of Ash
    .target Felflick
step
    .goto 2482,45.75,71.08
    >>Kill |cRXP_ENEMY_Ashen Acolyte|r. Loot |cRXP_LOOT_Fel Ash Experimentation Notes|r (Notation, Notation, Notation)
    >>Kill |cRXP_ENEMY_Ashen Acolyte|r (Taste of Ash)
    .complete 95317,1
    .complete 95318,1
    .mob Ashen Acolyte
step
    .goto 2482,48.58,73.54
    >>Talk to |cRXP_FRIENDLY_Felflick|r
    .turnin 95318 >>Turn in Taste of Ash
    .accept 95319 >>Accept Crystalline Collection
    .target Felflick
step
    .goto 2482,47.48,77.13
    >>Open |cRXP_PICK_Crystallized Fel-Slime|r. Loot |cRXP_LOOT_Fel-Slime Crystal|r (Crystalline Collection)
    .complete 95319,1
step
    .goto 2482,48.04,82.61
    >>Open |cRXP_PICK_Pristine Crystallized Fel-Slime|r. Loot |cRXP_LOOT_Pristine Fel-Slime Crystal|r (Crystalline Collection)
    .complete 95319,2
step
    .goto 2482,48.26,85.72
    >>Talk to |cRXP_FRIENDLY_Curious Crow|r
    .turnin 95317 >>Turn in Notation, Notation, Notation
    .accept 95380 >>Accept A Prolific Source
    .accept 96262 >>Accept Prickly Pinecones
    .target Curious Crow
step
    .goto 2482,48.25,88.38
    >>Open |cRXP_PICK_Prickly Pinecone|r. Loot |cRXP_LOOT_Prickly Pinecone|r (Prickly Pinecones)
    .complete 96262,1
step
    .goto 2482,46.10,82.59
    >>Kill |cRXP_ENEMY_Noxious Slime|r. Loot |cRXP_LOOT_Fel-Slime Ooze|r (A Prolific Source)
    .complete 95380,1
    .mob Noxious Slime
step
    .goto 2482,48.26,85.72
    >>Talk to |cRXP_FRIENDLY_Curious Crow|r
    .turnin 96262 >>Turn in Prickly Pinecones
    .turnin 95380 >>Turn in A Prolific Source
    .accept 95316 >>Accept The Experimental Method
    .target Curious Crow
step
    .goto 2482,48.26,85.72
    >>Do what the quest log asks (The Experimental Method)
    *The arrow points to your next stop
    +The Experimental Method: done
step
    .goto 2482,48.26,85.72
    >>Talk to |cRXP_FRIENDLY_Curious Crow|r
    .turnin 95316 >>Turn in The Experimental Method
    .accept 94782 >>Accept The Western Post
    .target Curious Crow
step
    .goto 2482,48.58,73.54
    >>Talk to |cRXP_FRIENDLY_Felflick|r
    .turnin 95319 >>Turn in Crystalline Collection
    .accept 95378 >>Accept The Hydra's Head
    .accept 95379 >>Accept A Revenge So Sweet
    .target Felflick
step
    .goto 2482,49.19,70.61
    >>Go to |cRXP_PICK_Brashann Grimdark|r and do what the quest asks (A Revenge So Sweet)
    .complete 95379,1
    .use 274414
    .target Brashann Grimdark
step
    .goto 2482,46.46,68.92
    >>Kill |cRXP_ENEMY_Tyaeha Darkoath|r. Loot |cRXP_LOOT_Bones of Tyaeha Darkoath|r (The Hydra's Head)
    >>Kill |cRXP_ENEMY_Dazka Shadowsleep|r. Loot |cRXP_LOOT_Bones of Dazka Shadowsleep|r (The Hydra's Head)
    .complete 95378,1
    .complete 95378,2
    .mob Tyaeha Darkoath
    .mob Dazka Shadowsleep
step
    .goto 2482,42.43,72.58
    >>Kill |cRXP_ENEMY_Frezzlie Popwhiz|r. Loot |cRXP_LOOT_Bones of Frezzlie Popwhiz|r (The Hydra's Head)
    .complete 95378,3
    .mob Frezzlie Popwhiz
step
    .goto 2482,48.58,73.54
    >>Talk to |cRXP_FRIENDLY_Felflick|r
    .turnin 95379 >>Turn in A Revenge So Sweet
    .turnin 95378 >>Turn in The Hydra's Head
    .accept 96435 >>Accept A Fitting End
    .target Felflick
step
    .goto 2482,54.48,63.91
    >>Talk to |cRXP_FRIENDLY_Phoebe Highfeather|r
    .accept 92147 >>Accept Highfeather Helper (level 55)
    .accept 96252 >>Accept Tarnished Treasures (level 55)
    .target Phoebe Highfeather
step
    .goto 2482,61.64,41.50
    >>Click |cRXP_PICK_Troll Remains|r
    .accept 96998 >>Accept Tribal Colors
step
    .goto 2482,60.10,61.18
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .accept 92008 >>Accept Premiere Parts
    .accept 92594 >>Accept Kindling, Kinda
    .target Kaylaena Springwhisper
step
    .goto 2482,64.33,68.91
    >>Kill |cRXP_ENEMY_Tainted Shrubbery|r. Loot |cRXP_LOOT_Verdant Leaves|r (Leaves to Ligatures)
    >>Kill |cRXP_ENEMY_Tainted Shrubbery|r (Kindling, Kinda)
    .complete 91755,1
    .complete 92594,1
    .mob Tainted Shrubbery
step
    .goto 2482,65.82,72.84
    >>Kill |cRXP_ENEMY_Celastrus the Bitter|r (elite, bring help). Loot |cRXP_LOOT_Broken Frond of Celastrus|r (Celastrus the Bitter)
    .complete 91923,1
    .mob Celastrus the Bitter
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .turnin 94479 >>Turn in One Person's Trash
    .turnin 96131 >>Turn in An Oldstone But An Old Friend
    .turnin -91952,1 >>Turn in The Source of the Corruption if you have it
    .turnin -93773,1 >>Turn in The Pact if you have it
    .accept 95568 >>Accept Seeds for a New Season
    .accept 95569 >>Accept Hope for Hatchlings
    .accept 92612 >>Accept Aid from Moonglade
    .accept 96796 >>Accept Woods Workshop
    .target Ketharas
    *Aid from Moonglade: keep it, you turn it in when you go to Dendrite Starblaze in Moonglade
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .accept 92171 >>Accept Taking to New Heights
    .target Ketharas
    *Only if you have done The Pact (93773, starts in Moonglade)
    .isQuestTurnedIn 93773
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .accept 96930 >>Accept The Capricious Corvid
    .target Ketharas
    *Only if you have done The Pact (93773, starts in Moonglade)
    .isQuestTurnedIn 93773
step
    .goto 2482,76.80,73.75
    >>Open |cRXP_PICK_Hyjal Owl Egg|r. Loot |cRXP_LOOT_Hyjal Owl Egg|r (Hope for Hatchlings)
    >>Open |cRXP_PICK_Untainted Flower|r. Loot |cRXP_LOOT_Untainted Seed|r (Seeds for a New Season)
    .complete 95569,1
    .complete 95568,1
step
    .goto 2482,79.94,70.69
    >>Talk to |cRXP_FRIENDLY_Thark Gorax|r
    .turnin -97319,1 >>Turn in A Cousin Abroad if you have it
    .accept 96830 >>Accept Farsight Guided
    .target Thark Gorax
step
    .goto 2482,78.05,72.90
    >>Kill |cRXP_ENEMY_Tainted Hyjal Owl|r or |cRXP_ENEMY_Hyjal Owl|r. Loot |cRXP_LOOT_Intact Owl Body|r (Wicked Wisdom)
    .complete 93833,1
    .mob Tainted Hyjal Owl
    .mob Hyjal Owl
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .turnin 95568 >>Turn in Seeds for a New Season
    .turnin 95569 >>Turn in Hope for Hatchlings
    .accept 93747 >>Accept Violence Into Verdure
    .turnin 93747 >>Turn in Violence Into Verdure
    .accept 93759 >>Accept The Bounty of Nature
    .target Ketharas
step
    .goto 2482,67.63,77.78
    >>Open |cRXP_PICK_Scarlet Dart Tuber|r. Loot |cRXP_LOOT_Scarlet Dart Tuber|r (The Bounty of Nature)
    .complete 93759,2
step
    .goto 2482,59.67,86.49
    >>Open |cRXP_PICK_Untainted Soil|r. Loot |cRXP_LOOT_Untainted Soil|r (Rub Some Dirt In It)
    .complete 91754,1
step
    .goto 2482,54.83,84.56
    >>Talk to |cRXP_FRIENDLY_Thylaen|r
    .turnin 91923 >>Turn in Celastrus the Bitter
    .target Thylaen
step
    .goto 2482,54.05,84.39
    >>Talk to |cRXP_FRIENDLY_Hyacinth|r
    .turnin 91754 >>Turn in Rub Some Dirt In It
    .turnin 91755 >>Turn in Leaves to Ligatures
    .accept 91770 >>Accept Bark Bite
    .target Hyacinth
step
    .goto 2482,53.33,84.26
    >>Talk to |cRXP_FRIENDLY_Fraxinus|r or do what the quest asks there (Bark Bite)
    .complete 91770,1
    .target Fraxinus
step
    .goto 2482,53.33,84.26
    >>Talk to |cRXP_FRIENDLY_Fraxinus|r
    .turnin 91770 >>Turn in Bark Bite
    .accept 92959 >>Accept The Dying Ancients (level 55)
    .accept 95766 >>Accept Fine Feathered Friend
    .target Fraxinus
step
    .goto 2482,48.26,85.72
    >>Talk to |cRXP_FRIENDLY_Curious Crow|r
    .turnin 95766 >>Turn in Fine Feathered Friend
    .target Curious Crow
step
    .goto 2482,48.26,85.72
    >>Talk to |cRXP_FRIENDLY_Curious Crow|r
    .turnin 96930 >>Turn in The Capricious Corvid
    .target Curious Crow
    .isOnQuest 96930
step
    .goto 2482,48.26,85.72
    >>Talk to |cRXP_FRIENDLY_Curious Crow|r
    .accept 96931 >>Accept Heading Up the Mountain
    .target Curious Crow
    .isQuestTurnedIn 96930
step
    .goto 2482,40.83,80.24
    >>Go to |cRXP_PICK_Bone Pile|r and do what the quest asks (A Fitting End)
    .complete 96435,1
    .use 273296
step
    .goto 2482,40.83,80.24
    >>Click |cRXP_PICK_Bone Pile|r
    .turnin 96435 >>Turn in A Fitting End
    .accept 96255 >>Accept Amalgamated Marrow
step
    .goto 2482,41.21,78.15
    >>Kill |cRXP_ENEMY_Awakened Fel Ash Slime|r (Amalgamated Marrow)
    .complete 96255,1
    .mob Awakened Fel Ash Slime
step
    .goto 2482,48.58,73.54
    >>Talk to |cRXP_FRIENDLY_Felflick|r
    .turnin 96255 >>Turn in Amalgamated Marrow
    .accept 96322 >>Accept A Revenge Now Bitter
    .target Felflick
step
    .goto 2482,48.58,73.54
    >>Talk to |cRXP_FRIENDLY_Felflick|r again (A Revenge Now Bitter)
    .complete 96322,1
    .target Felflick
step
    .goto 2482,54.31,63.95
    >>Talk to |cRXP_FRIENDLY_Skylord Omnuron|r
    .turnin 92171 >>Turn in Taking to New Heights
    .target Skylord Omnuron
    .isOnQuest 92171
step
    .goto 2482,54.31,63.95
    >>Talk to |cRXP_FRIENDLY_Skylord Omnuron|r
    .accept 92500 >>Accept A Bit of the Sky
    .target Skylord Omnuron
    .isQuestTurnedIn 92171
step
    .goto 2482,51.34,58.32
    >>Kill |cRXP_ENEMY_Wormwing Harpy|r, |cRXP_ENEMY_Wormwing Windwitch|r or |cRXP_ENEMY_Zarrat Wormwing|r. Loot |cRXP_LOOT_Wormwing Pinfeather|r (Highfeather Helper)
    >>Kill |cRXP_ENEMY_Wormwing Harpy|r, |cRXP_ENEMY_Wormwing Windwitch|r or |cRXP_ENEMY_Zarrat Wormwing|r. Loot |cRXP_LOOT_Enchanted Harpy Amulet|r (Windswept Wards)
    .complete 92147,1
    .complete 93827,1
    .mob Wormwing Harpy
    .mob Wormwing Windwitch
    .mob Zarrat Wormwing
step
    .goto 2482,48.55,56.29
    >>Click |cRXP_PICK_Corrupted Growth|r
    .accept 96296 >>Accept Fetid Corruption (level 55)
step
    .goto 2482,48.55,56.29
    >>Go to |cRXP_PICK_Corrupted Growth|r and do what the quest asks (Fetid Corruption)
    .complete 96296,1
step
    .goto 2482,47.74,59.43
    >>Open |cRXP_PICK_The Jewel of the Horizon|r. Loot |cRXP_LOOT_The Jewel of the Horizon|r (A Bit of the Sky)
    .complete 92500,1
    .isOnQuest 92500
step
    .goto 2482,47.72,59.38
    >>Open |cRXP_PICK_Tarnished Highfeather Bangle|r. Loot |cRXP_LOOT_Tarnished Highfeather Bangle|r (Tarnished Treasures)
    .complete 96252,1
step
    .goto 2482,42.07,52.08
    >>Talk to |cRXP_FRIENDLY_Lisbael Highfeather|r
    .accept 96145 >>Accept Past Wing and Claw (level 55)
    .target Lisbael Highfeather
step
    .goto 2482,41.15,45.16
    >>Talk to |cRXP_FRIENDLY_Jereman|r
    .turnin 96931 >>Turn in Heading Up the Mountain
    .target Jereman
    .isOnQuest 96931
step
    .goto 2482,41.15,45.16
    >>Talk to |cRXP_FRIENDLY_Jereman|r
    .accept 96939 >>Accept The Balance of Life and Death
    .target Jereman
    .isQuestTurnedIn 96931
step
    .goto 2482,41.15,45.16
    >>Talk to |cRXP_FRIENDLY_Jereman|r
    .accept 96978 >>Accept Violent Venison
    .target Jereman
    .isQuestTurnedIn 96931
step
    .goto 2482,41.46,44.99
    >>Galvinquam's Drinking Gourd refilled (Sacred Refreshment)
    .complete 96979,1
    .use 275991
step
    .goto 2482,42.01,35.51
    >>Go to |cRXP_PICK_Brie|r and do what the quest asks (Kits and Cats)
    .complete 93615,3
    .target Brie
step
    .goto 2482,38.52,47.34
    >>Go to |cRXP_PICK_Solstice|r and do what the quest asks (Kits and Cats)
    .complete 93615,1
    .target Solstice
step
    .goto 2482,32.89,54.44
    >>Talk to |cRXP_FRIENDLY_Galvinquam Leafsyre|r
    .turnin 96979 >>Turn in Sacred Refreshment
    .target Galvinquam Leafsyre
step
    .goto 2482,31.30,50.30
    >>Talk to |cRXP_FRIENDLY_Shalla'kal|r
    .turnin 93615 >>Turn in Kits and Cats
    .target Shalla'kal
step
    .goto 2482,28.68,43.04
    >>Talk to |cRXP_FRIENDLY_Kala'th|r
    .turnin 96978 >>Turn in Violent Venison
    .target Kala'th
    .isOnQuest 96978
step
    .goto 2482,28.68,43.04
    >>Talk to |cRXP_FRIENDLY_Kala'th|r
    .accept 93617 >>Accept Prey and Predator
    .target Kala'th
    .isQuestTurnedIn 96978
step
    .goto 2482,31.40,45.24
    >>Open |cRXP_PICK_Hyjal Silphium|r. Loot |cRXP_LOOT_Hyjal Silphium|r (Herbs for the Bruised and Weary)
    .complete 96616,1
step
    .goto 2482,33.82,44.54
    >>Kill |cRXP_ENEMY_Predatory Hyjal Stag|r (Prey and Predator)
    .complete 93617,1
    .mob Predatory Hyjal Stag
    .isOnQuest 93617
step
    .goto 2482,33.82,44.54
    >>Kill |cRXP_ENEMY_Predatory Hyjal Stag|r. Loot |cRXP_LOOT_Hyjal Venison Cut|r (The Bounty of Nature)
    .complete 93759,1
    .mob Predatory Hyjal Stag
step
    .goto 2482,33.29,40.96
    >>Click |cRXP_PICK_Old Wardrobe|r
    .turnin -97000,1 >>Turn in Grain of Memory if you have it
    .isOnQuest 97000
step
    .goto 2482,33.29,40.96
    >>Click |cRXP_PICK_Old Wardrobe|r
    .accept 97001 >>Accept Sawyer's Legacy
    *Sawyer's Legacy: keep it, you turn it in when you go to Abigail Sawyer in Undercity
    *Only if you have done Grain of Memory (97000, starts in Undercity)
    .isQuestTurnedIn 97000
step
    .goto 2482,28.68,43.04
    >>Talk to |cRXP_FRIENDLY_Kala'th|r
    .turnin 93617 >>Turn in Prey and Predator
    .target Kala'th
    .isOnQuest 93617
step
    .goto 2482,27.10,49.99
    >>Talk to |cRXP_FRIENDLY_Marrosis|r
    .turnin 96939 >>Turn in The Balance of Life and Death
    .target Marrosis
    .isOnQuest 96939
step
    .goto 2482,27.10,49.99
    >>Talk to |cRXP_FRIENDLY_Marrosis|r
    .accept 92317 >>Accept Stolen Life
    .target Marrosis
    .isQuestTurnedIn 96939
step
    .goto 2482,27.10,49.99
    >>Talk to |cRXP_FRIENDLY_Marrosis|r
    .accept 96957 >>Accept Bone Sweet Bone
    .target Marrosis
    .isQuestTurnedIn 96939
step
    .goto 2482,24.66,50.90
    >>Open |cRXP_PICK_Sun-Bleached Bonepile|r. Loot |cRXP_LOOT_Sun-Bleached Bone|r (Bone Sweet Bone)
    .complete 96957,1
    .isOnQuest 96957
step
    .goto 2482,27.10,49.99
    >>Talk to |cRXP_FRIENDLY_Marrosis|r
    .turnin 96957 >>Turn in Bone Sweet Bone
    .target Marrosis
    .isOnQuest 96957
step
    .goto 2482,23.93,52.72
    >>Kill |cRXP_ENEMY_Eternal Sentry|r (Shatter the Stonewatchers)
    >>Kill |cRXP_ENEMY_Forgotten Soldier|r (Blight No More)
    >>Kill |cRXP_ENEMY_Fleshflay Ravener|r (Blight No More)
    .complete 93832,1
    .complete 95026,1
    .complete 95026,2
    .mob Eternal Sentry
    .mob Forgotten Soldier
    .mob Fleshflay Ravener
step
    .goto 2482,23.92,52.97
    >>Kill |cRXP_ENEMY_Fleshflay Ravener|r, |cRXP_ENEMY_Forgotten Soldier|r or |cRXP_ENEMY_Death Wailer|r (elite, bring help). Loot |cRXP_LOOT_Drop of Stolen Life|r (Stolen Life)
    .complete 92317,1
    .mob Fleshflay Ravener
    .mob Forgotten Soldier
    .mob Death Wailer
    .isOnQuest 92317
step
    .goto 2482,13.82,54.75
    >>Talk to |cRXP_FRIENDLY_Zet'gan|r
    .turnin 92609 >>Turn in Feathers in Flight
    .turnin 95026 >>Turn in Blight No More
    .turnin 94782 >>Turn in The Western Post
    .turnin 96998 >>Turn in Tribal Colors
    .accept 96999 >>Accept Wrap Return
    .target Zet'gan
    *Wrap Return: keep it, you turn it in when you go to Tai'tasi in Durotar
step
    .goto 2482,12.93,52.85
    >>Talk to |cRXP_FRIENDLY_Ortak Lomgok|r
    .turnin 96616 >>Turn in Herbs for the Bruised and Weary
    .turnin 96830 >>Turn in Farsight Guided
    .accept 96622 >>Accept A Rest Without Pain
    .target Ortak Lomgok
step
    .goto 2482,12.86,53.69
    >>Go to |cRXP_PICK_Enho Runehoof|r and do what the quest asks (A Rest Without Pain)
    .complete 96622,1
    .target Enho Runehoof
step
    .goto 2482,8.73,46.45
    >>Click |cRXP_PICK_Embroidered Scabbard|r
    .turnin 92100 >>Turn in Anywhere But Here
    .accept 96550 >>Accept Battle Recall
step
    .goto 2482,9.07,46.69
    >>War Veteran's story told (Battle Recall)
    .complete 96550,1
    .use 274795
step
    .goto 2482,8.80,46.48
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .turnin 96550 >>Turn in Battle Recall
    .accept 93510 >>Accept Wake Memories << Undead
    .accept 92101 >>Accept Lifted by Legacy << Orc/Tauren/Troll/Skyborne
    .target Veteran of the Third War
step
    .goto 2482,11.86,48.64
    >>Go to |cRXP_PICK_Maruke|r and do what the quest asks (A Rest Without Pain)
    .complete 96622,2
    .target Maruke
step
    .goto 2482,12.93,52.85
    >>Talk to |cRXP_FRIENDLY_Ortak Lomgok|r
    .turnin 96622 >>Turn in A Rest Without Pain
    .target Ortak Lomgok
step
    .goto 2482,18.52,78.60
    >>Talk to |cRXP_FRIENDLY_Thobon Sapclaw|r
    .turnin 93827 >>Turn in Windswept Wards
    .target Thobon Sapclaw
step
    .goto 2482,20.82,79.81
    >>Talk to |cRXP_FRIENDLY_Suma Mossmane|r
    .turnin 93825 >>Turn in Barkbound Blessings
    .target Suma Mossmane
step
    .goto 2482,21.77,79.37
    >>Talk to |cRXP_FRIENDLY_Elder Pinespeaker|r
    .turnin 93826 >>Turn in Deal Dread to Deadwood
    .turnin 95107 >>Turn in Deeproar Down
    .turnin 93833 >>Turn in Wicked Wisdom
    .target Elder Pinespeaker
step
    .goto 2482,21.77,78.98
    >>Talk to |cRXP_FRIENDLY_Elder Mistpaw|r
    .turnin 93832 >>Turn in Shatter the Stonewatchers
    .target Elder Mistpaw
step
    .goto Winterspring,61.32,36.90
    >>Talk to |cRXP_FRIENDLY_Nami|r
    .turnin 92008 >>Turn in Premiere Parts
    .accept 92009 >>Accept Crate Expectations
    .target Nami
step << Orc/Skyborne/Tauren/Troll
    .goto Thousand Needles,31.93,24.11
    >>Tobin's spot visited (Lifted by Legacy)
    .complete 92101,1
    .use 274795
step << Orc/Skyborne/Tauren/Troll
    .goto Thousand Needles,31.93,24.00
    >>Click |cRXP_PICK_Carving|r
    .turnin 92101 >>Turn in Lifted by Legacy << Orc/Tauren/Troll/Skyborne
step << Orc/Skyborne/Tauren/Troll
    .goto Thousand Needles,31.91,24.48
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .accept 92102 >>Accept Praise << Orc/Tauren/Troll/Skyborne
    .target Veteran of the Third War
step << Undead
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step << Undead
    .goto Redridge Mountains,30.32,56.28
    >>Tobin's spot on Lake Everstill visited (Wake Memories)
    .complete 93510,1
    .use 274795
step << Undead
    .goto Redridge Mountains,30.44,56.98
    >>Click |cRXP_PICK_Weathered Anchor|r
    .turnin 93510 >>Turn in Wake Memories << Undead
step << Undead
    .goto Redridge Mountains,30.46,56.97
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .accept 93551 >>Accept Praise << Undead
    .target Veteran of the Third War
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .turnin 92500 >>Turn in A Bit of the Sky
    .target Ketharas
    .isOnQuest 92500
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .turnin 92317 >>Turn in Stolen Life
    .target Ketharas
    .isOnQuest 92317
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .turnin 93759 >>Turn in The Bounty of Nature
    .accept 95611 >>Accept Rites of Respect
    .target Ketharas
step
    .goto 2482,66.61,84.11
    >>Remains buried (Rites of Respect)
    .complete 95611,1
    .use 269998
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .turnin 95611 >>Turn in Rites of Respect
    .accept 90487 >>Accept Ancient Allies
    .target Ketharas
step
    .goto 2482,62.88,75.95
    >>Go to |cRXP_PICK_Sunderbark|r and do what the quest asks (The Dying Ancients)
    .complete 92959,1
    .use 248975
    .target Sunderbark
step
    .goto 2482,53.33,84.26
    >>Talk to |cRXP_FRIENDLY_Fraxinus|r
    .turnin 92959 >>Turn in The Dying Ancients
    .turnin 90487 >>Turn in Ancient Allies
    .target Fraxinus
step
    .goto 2482,48.26,85.72
    >>Talk to |cRXP_FRIENDLY_Curious Crow|r
    .turnin 96322 >>Turn in A Revenge Now Bitter
    .target Curious Crow
step
    .goto 2482,54.48,63.91
    >>Talk to |cRXP_FRIENDLY_Phoebe Highfeather|r
    .turnin 92147 >>Turn in Highfeather Helper
    .turnin 96252 >>Turn in Tarnished Treasures
    .turnin 96296 >>Turn in Fetid Corruption
    .turnin 96145 >>Turn in Past Wing and Claw
    .target Phoebe Highfeather
step
    .goto 2482,60.65,61.80
    >>Shipment delivered to Mount Hyjal before it expires (Crate Expectations)
    .complete 92009,1
    .use 250725
step
    .goto 2482,60.10,61.18
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .turnin 92594 >>Turn in Kindling, Kinda
    .turnin 96796 >>Turn in Woods Workshop
    .turnin 92009 >>Turn in Crate Expectations
    .accept 92011 >>Accept Rubble Rummage
    .target Kaylaena Springwhisper
step
    .goto 2482,57.29,40.54
    >>Open |cRXP_PICK_Tarnished Shield Dome|r or |cRXP_PICK_Rusting Metal Chunk|r. Loot |cRXP_LOOT_Warped Metal Scrap|r (Rubble Rummage)
    .complete 92011,3
step
    .goto 2482,59.75,44.03
    >>Open |cRXP_PICK_Calcified Excrement|r. Loot |cRXP_LOOT_Calcified Excrement|r (Rubble Rummage)
    >>Open |cRXP_PICK_Tangle of Wire|r. Loot |cRXP_LOOT_Frayed Wire|r (Rubble Rummage)
    .complete 92011,2
    .complete 92011,1
step
    .goto 2482,60.10,61.18
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .turnin 92011 >>Turn in Rubble Rummage
    .accept 92328 >>Accept Siegecraft
    .turnin 92328 >>Turn in Siegecraft
    .target Kaylaena Springwhisper
step << Orc/Skyborne/Tauren/Troll
    .goto 2482,27.50,50.90
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r again (Praise)
    .complete 92102,1
    .use 274795
    .target Veteran of the Third War
step << Orc/Skyborne/Tauren/Troll
    .goto 2482,27.50,50.90
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .turnin 92102 >>Turn in Praise << Orc/Tauren/Troll/Skyborne
    .target Veteran of the Third War
step << Undead
    .goto 2482,27.50,50.90
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r again (Praise)
    .complete 93551,1
    .use 274795
    .target Veteran of the Third War
step << Undead
    .goto 2482,27.50,50.90
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .turnin 93551 >>Turn in Praise << Undead
    .target Veteran of the Third War
]])

-- Source: guides/horde/zones/54_55_Silithus.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 54-55 Silithus (H)
#displayname 54-55 Silithus
#next 56-60 Silithus (H)

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Silithus,81.87,18.93
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Wasteland: from Rabine Saturna in Moonglade
    *Taking Back Silithus: from Cenarion Emissary Blackhoof in Orgrimmar
    +On my way
step
    .goto Silithus,81.87,18.93
    >>Talk to |cRXP_FRIENDLY_Layo Starstrike|r
    .turnin -1124,1 >>Turn in Wasteland if you have it
    .target Layo Starstrike
    .isOnQuest 1124
step
    .goto Silithus,81.87,18.93
    >>Talk to |cRXP_FRIENDLY_Layo Starstrike|r
    .accept 1125 >>Accept The Spirits of Southwind
    .target Layo Starstrike
    *Only if you have done Wasteland (1124, starts in Moonglade)
    .isQuestTurnedIn 1124
step
    .goto Silithus,62.65,52.84
    >>Kill |cRXP_ENEMY_Tortured Druid|r (The Spirits of Southwind)
    >>Kill |cRXP_ENEMY_Tortured Sentinel|r (The Spirits of Southwind)
    .complete 1125,1
    .complete 1125,2
    .mob Tortured Druid
    .mob Tortured Sentinel
    .isOnQuest 1125
step
    .goto Silithus,51.61,38.63
    >>Talk to |cRXP_FRIENDLY_Beetix Ficklespragg|r
    .accept 8277 >>Accept Deadly Desert Venom
    .target Beetix Ficklespragg
step
    .goto Silithus,51.15,38.29
    >>Talk to |cRXP_FRIENDLY_Windcaller Proudhorn|r
    .turnin -8276,1 >>Turn in Taking Back Silithus if you have it
    .accept 8280 >>Accept Securing the Supply Lines
    .target Windcaller Proudhorn
step
    .goto Silithus,56.04,26.97
    >>Kill |cRXP_ENEMY_Sand Skitterer|r. Loot |cRXP_LOOT_Sand Skitterer Fang|r (Deadly Desert Venom)
    .complete 8277,2
    .mob Sand Skitterer
step
    .goto Silithus,61.84,26.60
    >>Kill |cRXP_ENEMY_Stonelash Scorpid|r. Loot |cRXP_LOOT_Stonelash Scorpid Stinger|r (Deadly Desert Venom)
    .complete 8277,1
    .mob Stonelash Scorpid
step
    .goto Silithus,81.87,18.93
    >>Talk to |cRXP_FRIENDLY_Layo Starstrike|r
    .turnin 1125 >>Turn in The Spirits of Southwind
    .target Layo Starstrike
    .isOnQuest 1125
step
    .goto Silithus,81.87,18.93
    >>Talk to |cRXP_FRIENDLY_Layo Starstrike|r
    .accept 1126 >>Accept Hive in the Tower
    .target Layo Starstrike
    .isQuestTurnedIn 1125
step
    .goto Silithus,58.87,31.26
    >>Kill |cRXP_ENEMY_Dredge Striker|r (Securing the Supply Lines)
    .complete 8280,1
    .mob Dredge Striker
step
    .goto Silithus,51.61,38.63
    >>Talk to |cRXP_FRIENDLY_Beetix Ficklespragg|r
    .turnin 8277 >>Turn in Deadly Desert Venom
    .accept 8278 >>Accept Noggle's Last Hope
    .target Beetix Ficklespragg
step
    .goto Silithus,51.15,38.29
    >>Talk to |cRXP_FRIENDLY_Windcaller Proudhorn|r
    .turnin 8280 >>Turn in Securing the Supply Lines
    .accept 8281 >>Accept Stepping Up Security
    .target Windcaller Proudhorn
step
    .goto Silithus,49.67,37.46
    >>Talk to |cRXP_FRIENDLY_Geologist Larksbane|r
    .accept 8284 >>Accept The Twilight Mystery
    .target Geologist Larksbane
step
    .goto Silithus,39.45,60.76
    >>Kill |cRXP_ENEMY_Stonelash Pincer|r. Loot |cRXP_LOOT_Stonelash Pincer Stinger|r (Noggle's Last Hope)
    .complete 8278,2
    .mob Stonelash Pincer
step
    .goto Silithus,29.41,78.61
    >>Kill |cRXP_ENEMY_Rock Stalker|r. Loot |cRXP_LOOT_Rock Stalker Fang|r (Noggle's Last Hope)
    .complete 8278,3
    .mob Rock Stalker
step
    .goto Silithus,25.88,78.43
    >>Kill |cRXP_ENEMY_Stonelash Flayer|r. Loot |cRXP_LOOT_Stonelash Flayer Stinger|r (Noggle's Last Hope)
    .complete 8278,1
    .mob Stonelash Flayer
step
    .goto Silithus,33.03,43.96
    >>Kill |cRXP_ENEMY_Dredge Crusher|r (Stepping Up Security)
    .complete 8281,1
    .mob Dredge Crusher
step
    .goto Silithus,24.10,9.70
    >>Open |cRXP_PICK_Twilight Tablet Fragment|r. Loot |cRXP_LOOT_Twilight Tablet Fragment|r (The Twilight Mystery)
    .complete 8284,1
step
    .goto Silithus,49.67,37.46
    >>Talk to |cRXP_FRIENDLY_Geologist Larksbane|r
    .turnin 8284 >>Turn in The Twilight Mystery
    .target Geologist Larksbane
step
    .goto Silithus,51.15,38.29
    >>Talk to |cRXP_FRIENDLY_Windcaller Proudhorn|r
    .turnin 8281 >>Turn in Stepping Up Security
    .target Windcaller Proudhorn
step
    .goto Silithus,51.61,38.63
    >>Talk to |cRXP_FRIENDLY_Beetix Ficklespragg|r
    .turnin 8278 >>Turn in Noggle's Last Hope
    .target Beetix Ficklespragg
step
    .goto Silithus,51.63,38.50
    >>Talk to |cRXP_FRIENDLY_Noggle Ficklespragg|r
    .accept 8282 >>Accept Noggle's Lost Satchel
    .target Noggle Ficklespragg
step
    .goto Silithus,60.20,52.60
    >>Kill |cRXP_ENEMY_Hive'Ashi Ambusher|r. Loot |cRXP_LOOT_Encrusted Silithid Object|r (Hive in the Tower)
    .complete 1126,1
    .mob Hive'Ashi Ambusher
    .isOnQuest 1126
step
    .goto Silithus,44.56,91.38
    >>Open |cRXP_PICK_Noggle's Satchel|r. Loot |cRXP_LOOT_Noggle's Satchel|r (Noggle's Lost Satchel)
    .complete 8282,1
step
    .goto Silithus,51.63,38.50
    >>Talk to |cRXP_FRIENDLY_Noggle Ficklespragg|r
    .turnin 8282 >>Turn in Noggle's Lost Satchel
    .target Noggle Ficklespragg
step
    .goto Silithus,81.87,18.93
    >>Talk to |cRXP_FRIENDLY_Layo Starstrike|r
    .turnin 1126 >>Turn in Hive in the Tower
    .target Layo Starstrike
    .isOnQuest 1126
step
    .goto Silithus,81.87,18.93
    >>Talk to |cRXP_FRIENDLY_Layo Starstrike|r
    .accept 6844 >>Accept Umber, Archivist
    .target Layo Starstrike
    *Umber, Archivist: keep it, you turn it in when you go to Umber in Moonglade
    .isQuestTurnedIn 1126
]])

-- Source: guides/horde/zones/54_60_Feralas.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 54-60 Feralas (H)
#displayname 54-60 Feralas

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Feralas,76.91,37.35
    >>|cRXP_WARN_The quests in this guide are for level 54 and up. If you're lower, do another zone of your level first|r
    .xp 54
step
    .goto Feralas,76.91,37.35
    >>Talk to |cRXP_FRIENDLY_Azj'Tordin|r
    .accept 7441 >>Accept Pusillin and the Elder Azj'Tordin
    .target Azj'Tordin
    *Pusillin and the Elder Azj'Tordin: done inside Dire Maul. Pick it up now, finish it with a group
step
    .goto Feralas,76.18,43.83
    >>Talk to |cRXP_FRIENDLY_Talo Thornhoof|r
    .turnin -7492,1 >>Turn in Camp Mojache if you have it
    .accept 7489 >>Accept Lethtendris's Web
    .target Talo Thornhoof
    *Lethtendris's Web: done inside Dire Maul. Pick it up now, finish it with a group
step
    .goto Feralas,74.40,44.00
    >>Talk to |cRXP_FRIENDLY_Sage Korolusk|r
    .accept 7481 >>Accept Elven Legends
    .target Sage Korolusk
    *Elven Legends: done inside Dire Maul. Pick it up now, finish it with a group
step
    .goto Feralas,62.99,30.93
    >>Kill |cRXP_ENEMY_Mushgog|r (elite, bring help) until you get |cRXP_LOOT_Mushgog's Crown of Thorns|r, then use it to start the quest
    .mob Mushgog
    .collect 277558,1,99234
    .use 277558
    .accept 99234 >>Accept Brawl at the Maul (level 55)
step
    .goto Feralas,63.03,29.45
    >>Kill |cRXP_ENEMY_The Razza|r (elite, bring help) until you get |cRXP_LOOT_Razza's Heart|r, then use it to start the quest
    .mob The Razza
    .collect 277556,1,97270
    .use 277556
    .accept 97270 >>Accept Brawl at the Maul (level 55)
step
    .goto Feralas,62.80,28.58
    >>Kill |cRXP_ENEMY_Skarr the Unbreakable|r (elite, bring help) until you get |cRXP_LOOT_Skarr's Broken Gauntlet|r, then use it to start the quest
    .mob Skarr the Unbreakable
    .collect 277557,1,99233
    .use 277557
    .accept 99233 >>Accept Brawl at the Maul (level 55)
step
    .goto Feralas,61.96,30.13
    >>Talk to |cRXP_FRIENDLY_Griniblix the Spectator|r
    .turnin 97270 >>Turn in Brawl at the Maul
    .turnin 99233 >>Turn in Brawl at the Maul
    .turnin 99234 >>Turn in Brawl at the Maul
    .accept 97271 >>Accept Maul or Nothing! (level 55)
    .target Griniblix the Spectator
step
    .goto Feralas,62.99,30.93
    >>Kill |cRXP_ENEMY_Mushgog|r (elite, bring help). Loot |cRXP_LOOT_Mushgog's Crown of Thorns|r (Maul or Nothing!)
    >>Kill |cRXP_ENEMY_The Razza|r (elite, bring help). Loot |cRXP_LOOT_Razza's Heart|r (Maul or Nothing!)
    .complete 97271,1
    .complete 97271,2
    .mob Mushgog
    .mob The Razza
step
    .goto Feralas,62.80,28.58
    >>Kill |cRXP_ENEMY_Skarr the Unbreakable|r (elite, bring help). Loot |cRXP_LOOT_Skarr's Broken Gauntlet|r (Maul or Nothing!)
    .complete 97271,3
    .mob Skarr the Unbreakable
step
    .goto Feralas,61.96,30.13
    >>Talk to |cRXP_FRIENDLY_Griniblix the Spectator|r
    .turnin 97271 >>Turn in Maul or Nothing!
    .target Griniblix the Spectator
]])

-- Source: guides/horde/zones/54_60_Moonglade.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-55
<< Horde
#name 54-60 Moonglade (H)
#displayname 54-60 Moonglade

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Moonglade,56.21,30.64
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Rabine Saturna: from Arch Druid Hamuul Runetotem in Thunder Bluff
    *Umber, Archivist: from Layo Starstrike in Silithus
    *Aid from Moonglade: from Ketharas in Mount Hyjal
    +On my way
step
    .goto Moonglade,56.21,30.64
    >>Talk to |cRXP_FRIENDLY_Dendrite Starblaze|r
    .turnin -92612,1 >>Turn in Aid from Moonglade if you have it
    .target Dendrite Starblaze
    .isOnQuest 92612
step
    .goto Moonglade,56.21,30.64
    >>Talk to |cRXP_FRIENDLY_Dendrite Starblaze|r
    .accept 96209 >>Accept The Ancient, Orokai
    .target Dendrite Starblaze
    *Only if you have done Aid from Moonglade (92612, starts in Mount Hyjal)
    .isQuestTurnedIn 92612
step
    .goto Moonglade,44.88,35.60
    >>Talk to |cRXP_FRIENDLY_Umber|r
    .turnin -6844,1 >>Turn in Umber, Archivist if you have it
    .target Umber
    .isOnQuest 6844
step
    .goto Moonglade,44.88,35.60
    >>Talk to |cRXP_FRIENDLY_Umber|r
    .accept 6845 >>Accept Uncovering Past Secrets
    .target Umber
    *Only if you have done Umber, Archivist (6844, starts in Silithus)
    .isQuestTurnedIn 6844
step
    .goto Moonglade,51.69,45.10
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r
    .turnin -1123,1 >>Turn in Rabine Saturna if you have it
    .accept 5527 >>Accept A Reliquary of Purity (level 56)
    .target Rabine Saturna
    *A Reliquary of Purity: needed for quests in Dire Maul
step
    .goto Moonglade,51.69,45.10
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r
    .accept 1124 >>Accept Wasteland
    .target Rabine Saturna
    *Wasteland: keep it, you turn it in when you go to Layo Starstrike in Silithus
    *Only if you have done Rabine Saturna (1123, starts in Thunder Bluff)
    .isQuestTurnedIn 1123
step
    .goto Moonglade,51.69,45.10
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r
    .turnin 6845 >>Turn in Uncovering Past Secrets
    .target Rabine Saturna
    .isOnQuest 6845
step
    .goto Moonglade,44.88,35.60
    >>Talk to |cRXP_FRIENDLY_Umber|r
    .accept 1185 >>Accept Under the Chitin Was...
    .target Umber
    .isQuestTurnedIn 6845
step
    .goto Moonglade,44.88,35.60
    >>Talk to |cRXP_FRIENDLY_Umber|r
    .turnin 1185 >>Turn in Under the Chitin Was...
    .target Umber
    .isOnQuest 1185
step
    .goto Moonglade,41.45,43.63
    >>Talk to |cRXP_FRIENDLY_Orokai|r
    .turnin 96209 >>Turn in The Ancient, Orokai
    .target Orokai
    .isOnQuest 96209
step
    .goto Moonglade,41.45,43.63
    >>Talk to |cRXP_FRIENDLY_Orokai|r
    .accept 95006 >>Accept Stolen Power
    .target Orokai
    .isQuestTurnedIn 96209
step
    .goto Moonglade,41.07,43.29
    >>Events Observed (Stolen Power)
    .complete 95006,1
    .isOnQuest 95006
step
    .goto Silithus,63.23,55.35
    >>Open |cRXP_PICK_Dusty Reliquary|r. Loot |cRXP_LOOT_Reliquary of Purity|r (A Reliquary of Purity)
    .complete 5527,1
step
    .goto Moonglade,51.69,45.10
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r
    .turnin 5527 >>Turn in A Reliquary of Purity
    .accept 5526 >>Accept Shards of the Felvine (level 56)
    .target Rabine Saturna
    *Shards of the Felvine: done inside Dire Maul. Pick it up now, finish it with a group
step
    .goto Moonglade,56.21,30.64
    >>Talk to |cRXP_FRIENDLY_Dendrite Starblaze|r
    .turnin 95006 >>Turn in Stolen Power
    .target Dendrite Starblaze
    .isOnQuest 95006
step
    .goto Moonglade,56.21,30.64
    >>Talk to |cRXP_FRIENDLY_Dendrite Starblaze|r
    .accept 93773 >>Accept The Pact
    .target Dendrite Starblaze
    *The Pact: keep it, you turn it in when you go to Ketharas in Mount Hyjal
    .isQuestTurnedIn 95006
]])

-- Source: guides/horde/zones/56_60_Burning_Steppes.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 56-60
<< Horde
#name 56-60 Burning Steppes (H)
#displayname 56-60 Burning Steppes

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Burning Steppes,65.89,21.92
    >>|cRXP_WARN_The quests in this guide are for level 56 and up. If you're lower, do another zone of your level first|r
    .xp 56
step
    .goto Burning Steppes,65.89,21.92
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Return to Tinkee: from Felnok Steelspring in Winterspring
    *Red Bag Blues: from Nami in Winterspring
    +On my way
step
    .goto Burning Steppes,65.89,21.92
    >>Talk to |cRXP_FRIENDLY_Kibler|r
    .accept 4729 >>Accept Kibler's Exotic Pets
    .accept 4862 >>Accept En-Ay-Es-Tee-Why
    .target Kibler
    *Kibler's Exotic Pets: done inside Blackrock Spire. Pick it up now, finish it with a group
    *En-Ay-Es-Tee-Why: done inside Blackrock Spire. Pick it up now, finish it with a group
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin -4810,1 >>Turn in Return to Tinkee if you have it
    .turnin -4907,1 >>Turn in Tinkee Steamboil if you have it
    .target Tinkee Steamboil
    .isOnQuest 4810,4907
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .accept 4734 >>Accept Egg Freezing (level 57)
    .target Tinkee Steamboil
    *Egg Freezing: done inside Blackrock Spire. Pick it up now, finish it with a group
    *Only if you have done Return to Tinkee (4810, starts in Winterspring)
    .isQuestTurnedIn 4810
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .accept 4735 >>Accept Egg Collection (level 57)
    .target Tinkee Steamboil
    *Egg Collection: done inside Blackrock Spire. Pick it up now, finish it with a group
    .isQuestTurnedIn 4734
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .accept 5522 >>Accept Leonid Barthalomew (level 57)
    .target Tinkee Steamboil
    *Leonid Barthalomew: keep it, you turn it in when you go to Leonid Barthalomew the Revered in Eastern Plaguelands
    *Leonid Barthalomew: needed for quests in Scholomance
    .isQuestTurnedIn 4735
step
    .goto Burning Steppes,65.01,23.76
    >>Talk to |cRXP_FRIENDLY_Ragged John|r
    .accept 4866 >>Accept Mother's Milk
    .target Ragged John
    *Mother's Milk: done inside Blackrock Spire. Pick it up now, finish it with a group
step
    .goto Burning Steppes,53.00,24.40
    >>Talk to |cRXP_FRIENDLY_Red Bag|r
    .turnin -84146,1 >>Turn in Red Bag Blues if you have it
    .target Red Bag
    .isOnQuest 84146
step
    .goto Burning Steppes,53.00,24.40
    >>Talk to |cRXP_FRIENDLY_Red Bag|r
    .accept 84211 >>Accept Poacher's Den (level 58)
    .target Red Bag
    *Only if you have done Red Bag Blues (84146, starts in Winterspring)
    .isQuestTurnedIn 84146
step
    .goto Burning Steppes,52.82,24.77
    >>Open |cRXP_PICK_Brass-fitted Flam-Tamp Flange|r. Loot |cRXP_LOOT_Brass-fitted Flam-Tamp Flange|r (Poacher's Den)
    *Poacher's Den: keep it, you turn it in when you go to Nami in Winterspring
    .complete 84211,2
    .isOnQuest 84211
step
    .goto Burning Steppes,26.40,24.45
    >>Click |cRXP_PICK_Book|r
    .accept 84396 >>Accept Magma or Lava?
step
    .goto Burning Steppes,26.40,24.45
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Magma or Lava?|r (Magma or Lava?)
    *Magma or Lava?: keep it, you turn it in when you go to Oran Snakewrithe in Undercity
    .complete 84396,1
]])

-- Source: guides/horde/zones/56_60_Mount_Hyjal.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 56-60
<< Horde
#name 56-60 Mount Hyjal (H)
#displayname 56-60 Mount Hyjal

step
    .goto 2482,20.16,77.99
    >>|cRXP_WARN_The quests in this guide are for level 56 and up. If you're lower, do another zone of your level first|r
    .xp 56
step
    .goto 2482,20.16,77.99
    >>Talk to |cRXP_FRIENDLY_Fennar Mossmane|r
    .accept 95273 >>Accept Water of Hyjal
    .target Fennar Mossmane
    *Only if you have done Water of Hyjal (93830, in the 54-55 guide)
    .isQuestTurnedIn 93830
step
    .goto 2482,13.82,54.75
    >>Talk to |cRXP_FRIENDLY_Zet'gan|r
    .accept 92592 >>Accept Final Death (level 57)
    .target Zet'gan
step
    .goto 2482,13.82,54.75
    >>Talk to |cRXP_FRIENDLY_Zet'gan|r
    .accept 92446 >>Accept Head Scratcher
    .target Zet'gan
    *Only if you have done Feathers in Flight (92609, in the 54-55 guide)
    .isQuestTurnedIn 92609
step
    .goto 2482,13.77,53.06
    >>Talk to |cRXP_FRIENDLY_Kal'tinzan|r
    .accept 91794 >>Accept Flags of Our Forebears
    .target Kal'tinzan
step
    .goto 2482,25.80,56.63
    >>Kill |cRXP_ENEMY_Scourge Reanimator|r. Loot |cRXP_LOOT_Reanimator's Amulet|r. You need |cRXP_LOOT_Survivor's Torch|r for this, which the quest gives you (Final Death)
    .complete 92592,1
    .use 274411
    .mob Scourge Reanimator
step
    .goto 2482,27.50,50.90
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .accept 93567 >>Accept Ends Meet
    .target Veteran of the Third War
    *Only if you have done Praise (92102, in the 54-55 guide)
    .isQuestTurnedIn 92102,93551
step
    .goto 2482,27.52,50.98
    >>Veteran's story told (Ends Meet)
    .complete 93567,1
    .isOnQuest 93567
step
    .goto 2482,27.50,50.90
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .turnin 93567 >>Turn in Ends Meet
    .target Veteran of the Third War
    .isOnQuest 93567
step
    .goto 2482,27.50,50.90
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .accept 96558 >>Accept Soldier's Solace
    .target Veteran of the Third War
    .isQuestTurnedIn 93567
step
    .goto 2482,28.82,52.41
    >>Spirits put to rest (Soldier's Solace)
    .complete 96558,1
    .isOnQuest 96558
step
    .goto 2482,29.00,52.80
    >>Click |cRXP_PICK_Battle Cache|r
    .turnin 96558 >>Turn in Soldier's Solace
    .isOnQuest 96558
step
    .goto 2482,29.00,52.80
    >>Use |cRXP_LOOT_Fishing Trip|r from the quest before to start the next one
    .use 274800
    .accept 96561 >>Accept Last Wishes
    .isQuestTurnedIn 96558
step
    .goto 2482,32.12,60.75
    >>You already carry |cRXP_LOOT_Fishing Trip|r (Last Wishes)
    *The arrow points to your next stop
    .complete 96561,1
    .isOnQuest 96561
step
    .goto 2482,32.12,60.75
    >>Secrets of the depths discovered (Water of Hyjal)
    .complete 95273,1
    .use 274373
    .isOnQuest 95273
step
    .goto 2482,32.89,54.44
    >>Talk to |cRXP_FRIENDLY_Galvinquam Leafsyre|r
    .accept 96991 >>Accept Trail Assist
    .target Galvinquam Leafsyre
    *Only if you have done Sacred Refreshment (96979, in the 54-55 guide)
    .isQuestTurnedIn 96979
step
    .goto 2482,41.15,45.16
    >>Talk to |cRXP_FRIENDLY_Jereman|r
    .accept 96964 >>Accept A Clever Creature
    .target Jereman
    *Only if you have done Heading Up the Mountain (96931, in the 54-55 guide)
    .isQuestTurnedIn 96931
step
    .goto 2482,43.77,32.24
    >>Talk to |cRXP_FRIENDLY_Elaena Moonwhisper|r
    .accept 92960 >>Accept Siphoned Ephemeral Essence
    .target Elaena Moonwhisper
step
    .goto 2482,43.74,31.94
    >>Talk to |cRXP_FRIENDLY_Witherbeard|r
    .accept 95793 >>Accept Stemming the Demon Tide
    .target Witherbeard
step
    .goto 2482,49.33,32.63
    >>Talk to |cRXP_FRIENDLY_Yashiro|r
    .accept 96959 >>Accept Blademaster's Bonfires
    .turnin 96959 >>Turn in Blademaster's Bonfires
    .accept 96983 >>Accept Yashiro's Windwalk
    .target Yashiro
step
    .goto 2482,60.04,49.35
    >>Talk to |cRXP_FRIENDLY_Renalard|r
    .turnin 96964 >>Turn in A Clever Creature
    .target Renalard
    .isOnQuest 96964
step
    .goto 2482,60.04,49.35
    >>Talk to |cRXP_FRIENDLY_Renalard|r
    .accept 92335 >>Accept Ashes of the Legion Ascent
    .target Renalard
    .isQuestTurnedIn 96964
step
    .goto 2482,60.04,49.35
    >>Talk to |cRXP_FRIENDLY_Renalard|r
    .accept 96971 >>Accept To Outfox a Demon
    .target Renalard
    .isQuestTurnedIn 96964
step
    .goto 2482,68.30,46.71
    >>Talk to |cRXP_FRIENDLY_Marn Euhorn|r
    .turnin 96991 >>Turn in Trail Assist
    .target Marn Euhorn
    .isOnQuest 96991
step
    .goto 2482,68.30,46.71
    >>Talk to |cRXP_FRIENDLY_Marn Euhorn|r
    .accept 92017 >>Accept Cleansing Winds
    .target Marn Euhorn
step
    .goto 2482,68.90,47.31
    >>Talk to |cRXP_FRIENDLY_Toron Rockhoof|r
    .accept 92533 >>Accept Twisted Tools
    .target Toron Rockhoof
step
    .goto 2482,68.99,49.99
    >>Talk to |cRXP_FRIENDLY_Thisalee Crow|r
    .accept 93584 >>Accept Cult Closure
    .target Thisalee Crow
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin -92020,1 >>Turn in Hol'anyee's Big Book of Big Lizards if you have it
    .accept 93407 >>Accept A Thorn in the Paw (level 57)
    .target Tiala Whitemane
step
    .goto 2482,70.66,51.25
    >>Talk to |cRXP_FRIENDLY_Rhylin Stonethorn|r
    .accept 93422 >>Accept Blackthorne Blackout
    .target Rhylin Stonethorn
step
    .goto 2482,74.65,41.65
    >>Kill |cRXP_ENEMY_Blackthorne Adept|r (Cult Closure)
    >>Open |cRXP_PICK_Thorn Bush|r. Loot |cRXP_LOOT_Thorn Seed|r (A Thorn in the Paw)
    .complete 93584,2
    .complete 93407,1
    .mob Blackthorne Adept
step
    .goto 2482,79.08,31.83
    >>Kill |cRXP_ENEMY_Blackthorne Cultist|r (Cult Closure)
    >>Kill |cRXP_ENEMY_Wildbreath Chimaerok|r. Loot |cRXP_LOOT_Oily Chimaera Hair|r (Cleansing Winds)
    .complete 93584,1
    .complete 92017,2
    .mob Blackthorne Cultist
    .mob Wildbreath Chimaerok
step
    .goto 2482,75.54,31.46
    >>Kill |cRXP_ENEMY_Blackthorne Courier|r (elite, bring help). Loot |cRXP_LOOT_Blackthorne Intelligence|r (Blackthorne Blackout)
    >>Kill |cRXP_ENEMY_Blackthorne Courier|r (elite, bring help) (Blackthorne Blackout)
    .complete 93422,1
    .complete 93422,2
    .mob Blackthorne Courier
step
    .goto 2482,72.58,30.11
    >>Kill |cRXP_ENEMY_Blackthorne Cultist|r or |cRXP_ENEMY_Blackthorne Outrunner|r (elite, bring help). Loot |cRXP_LOOT_Wicked Ritualist's Kris|r (Twisted Tools)
    .complete 92533,1
    .mob Blackthorne Cultist
    .mob Blackthorne Outrunner
step
    .goto 2482,73.02,25.43
    >>Kill |cRXP_ENEMY_Mountain Squallclimber|r. Loot |cRXP_LOOT_Grand Hippogryph Feather|r (Cleansing Winds)
    .complete 92017,1
    .mob Mountain Squallclimber
step
    .goto 2482,70.54,27.75
    >>Kill |cRXP_ENEMY_Blackthorne Adept|r or |cRXP_ENEMY_Blackthorne Priest|r (elite, bring help). Loot |cRXP_LOOT_Recoiling Gnarlybark Staff|r (Twisted Tools)
    .complete 92533,2
    .mob Blackthorne Adept
    .mob Blackthorne Priest
step
    .goto 2482,63.32,25.82
    >>Talk to |cRXP_FRIENDLY_Maerion Thaelemaches|r
    .turnin -91877,1 >>Turn in Demon Hunter's Hunter if you have it
    .accept 97009 >>Accept Maerion's Misery
    .target Maerion Thaelemaches
step
    .goto 2482,61.26,31.08
    >>Kill |cRXP_ENEMY_Doomguard Xarkul|r (elite, bring help) (Yashiro's Windwalk)
    .complete 96983,1
    .mob Doomguard Xarkul
step
    .goto 2482,53.27,39.09
    >>Kill |cRXP_ENEMY_Defiling Hound|r. Loot |cRXP_LOOT_Ephemeral Essence|r (Siphoned Ephemeral Essence)
    >>Kill |cRXP_ENEMY_Defiling Hound|r. Loot |cRXP_LOOT_Felhound Spike|r (Maerion's Misery)
    .complete 92960,1
    .complete 97009,1
    .mob Defiling Hound
step
    .goto 2482,50.54,36.69
    >>Open |cRXP_PICK_Abandoned Supplies|r. Loot |cRXP_LOOT_Abandoned Supplies|r (To Outfox a Demon)
    .complete 96971,1
    .isOnQuest 96971
step
    .goto 2482,49.20,34.23
    >>Open |cRXP_PICK_Azgalor's Remains|r. Loot |cRXP_LOOT_Azgalor's Ashes|r (Ashes of the Legion Ascent)
    .complete 92335,1
    .isOnQuest 92335
step
    .goto 2482,43.77,32.24
    >>Talk to |cRXP_FRIENDLY_Elaena Moonwhisper|r
    .turnin 92960 >>Turn in Siphoned Ephemeral Essence
    .accept 96003 >>Accept Drawing Down the Malevolent
    .target Elaena Moonwhisper
step
    .goto 2482,49.71,37.13
    >>Open |cRXP_PICK_Horde Flag|r. Loot |cRXP_LOOT_Horde Flag|r (Flags of Our Forebears)
    >>Go to |cRXP_PICK_Mazzogore|r and do what the quest asks (Drawing Down the Malevolent)
    .complete 91794,1
    .complete 96003,2
    .use 271879
    .target Mazzogore
step
    .goto 2482,53.72,37.12
    >>Kill |cRXP_ENEMY_Felguard Sentinel|r, |cRXP_ENEMY_Doomguard|r or |cRXP_ENEMY_Mazzogore|r (elite, bring help). Loot |cRXP_LOOT_Scrap of Horde Heraldry|r (Flags of Our Forebears)
    >>Kill |cRXP_ENEMY_Felguard Sentinel|r (Stemming the Demon Tide)
    .complete 91794,2
    .complete 95793,1
    .mob Felguard Sentinel
    .mob Doomguard
    .mob Mazzogore
step
    .goto 2482,58.29,33.53
    >>Go to |cRXP_PICK_Bethra'zel the Feeble|r and do what the quest asks (Drawing Down the Malevolent)
    .complete 96003,1
    .use 271879
    .target Bethra'zel the Feeble
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 93407 >>Turn in A Thorn in the Paw
    .accept 93127 >>Accept Summit Sentries
    .turnin 93127 >>Turn in Summit Sentries
    .accept 93547 >>Accept A Thorny Solution (level 57)
    .turnin 93547 >>Turn in A Thorny Solution
    .target Tiala Whitemane
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .turnin 92335 >>Turn in Ashes of the Legion Ascent
    .target Ketharas
    .isOnQuest 92335
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .accept 90647 >>Accept The Staff of the Mountain
    .target Ketharas
    *Only if you have done Stolen Life (92317, in the 54-55 guide); A Bit of the Sky (92500, in the 54-55 guide)
    .isQuestTurnedIn 92317
    .isQuestTurnedIn 92500
step
    .goto 2482,60.10,61.18
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .accept 92329 >>Accept Drum Up Trouble
    .target Kaylaena Springwhisper
    *Only if you have done Siegecraft (92328, in the 54-55 guide)
    .isQuestTurnedIn 92328
step
    .goto 2482,60.29,62.11
    >>Kill |cRXP_ENEMY_Ghansurok|r (Drum Up Trouble)
    .complete 92329,1
    .mob Ghansurok
    .isOnQuest 92329
step
    .goto 2482,60.10,61.18
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .turnin 92329 >>Turn in Drum Up Trouble
    .target Kaylaena Springwhisper
    .isOnQuest 92329
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 90647 >>Turn in The Staff of the Mountain
    .target Tiala Whitemane
    .isOnQuest 90647
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .accept 92169 >>Accept Paying Back the Pact
    .target Tiala Whitemane
    .isQuestTurnedIn 90647
step
    .goto 2482,68.85,50.60
    >>Do what the quest log asks (Paying Back the Pact)
    *The arrow points to your next stop
    +Paying Back the Pact: done
    .isOnQuest 92169
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 92169 >>Turn in Paying Back the Pact
    .target Tiala Whitemane
    .isOnQuest 92169
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .accept 92833 >>Accept Ve'han's Fall
    .target Tiala Whitemane
    .isQuestTurnedIn 92169
step
    .goto 2482,68.99,49.99
    >>Talk to |cRXP_FRIENDLY_Thisalee Crow|r
    .turnin 93584 >>Turn in Cult Closure
    .accept 96303 >>Accept Memory Mist
    .target Thisalee Crow
step
    .goto 2482,68.90,47.31
    >>Talk to |cRXP_FRIENDLY_Toron Rockhoof|r
    .turnin 92533 >>Turn in Twisted Tools
    .target Toron Rockhoof
step
    .goto 2482,68.30,46.71
    >>Talk to |cRXP_FRIENDLY_Marn Euhorn|r
    .turnin 92017 >>Turn in Cleansing Winds
    .accept 92016 >>Accept Rootwork
    .accept 96302 >>Accept Arch Absolution
    .target Marn Euhorn
step
    .goto 2482,68.60,44.08
    >>Talk to |cRXP_FRIENDLY_Fayran Elthas|r
    .accept 93444 >>Accept Bait the Beast
    .target Fayran Elthas
    .isQuestTurnedIn 92329
step
    .goto 2482,70.63,40.39
    >>Warding Ritual performed (Arch Absolution)
    .complete 96302,1
step
    .goto 2482,74.13,36.27
    >>Nordrassil's deep roots examined (Rootwork)
    .complete 92016,1
step
    .goto 2482,76.92,35.40
    >>Click |cRXP_PICK_Bookshelf|r
    .accept 93521 >>Accept Challenger of the Gods (level 57)
    .isQuestTurnedIn 92169
step
    .goto 2482,76.02,34.05
    >>Kill |cRXP_ENEMY_Ve'han Talongrasp|r (Ve'han's Fall)
    .complete 92833,1
    .mob Ve'han Talongrasp
    .isOnQuest 92833
step
    .goto 2482,72.80,29.48
    >>Go to |cRXP_PICK_Nightsaber Guardian|r and do what the quest asks (Memory Mist)
    .complete 96303,1
    .use 273857
    .target Nightsaber Guardian
step
    .goto 2482,69.24,22.90
    >>Kill |cRXP_ENEMY_Ghansurok|r. Loot |cRXP_LOOT_Venom-dripping Heart|r (Bait the Beast)
    >>Kill |cRXP_ENEMY_Ghansurok|r (Bait the Beast)
    .complete 93444,1
    .complete 93444,2
    .mob Ghansurok
    .isOnQuest 93444
step
    .goto 2482,63.32,25.82
    >>Talk to |cRXP_FRIENDLY_Maerion Thaelemaches|r
    .turnin 97009 >>Turn in Maerion's Misery
    .accept 97010 >>Accept Blind Vengeance
    .target Maerion Thaelemaches
step
    .goto 2482,68.60,44.08
    >>Talk to |cRXP_FRIENDLY_Fayran Elthas|r
    .turnin 93444 >>Turn in Bait the Beast
    .target Fayran Elthas
    .isOnQuest 93444
step
    .goto 2482,68.30,46.71
    >>Talk to |cRXP_FRIENDLY_Marn Euhorn|r
    .turnin 96302 >>Turn in Arch Absolution
    .turnin 92016 >>Turn in Rootwork
    .target Marn Euhorn
step
    .goto 2482,68.30,46.71
    >>Talk to |cRXP_FRIENDLY_Marn Euhorn|r
    .accept 96301 >>Accept Power Wash
    .target Marn Euhorn
    .isQuestTurnedIn 93444
step
    .goto 2482,68.85,50.60
    >>Get |cRXP_LOOT_Vacant Heart|r. Check the quest log for where (Power Wash)
    *The arrow points to your next stop
    +Power Wash: part 1 done
    .isOnQuest 96301
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 93521 >>Turn in Challenger of the Gods
    .target Tiala Whitemane
    .isOnQuest 93521
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 92833 >>Turn in Ve'han's Fall
    .target Tiala Whitemane
    .isOnQuest 92833
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .accept 93848 >>Accept Work Well Done
    .target Tiala Whitemane
    .isQuestTurnedIn 92833
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .accept 99670 >>Accept Return to Jereman
    .target Tiala Whitemane
    .isQuestTurnedIn 92833
step
    .goto 2482,60.04,49.35
    >>Talk to |cRXP_FRIENDLY_Renalard|r
    .turnin 96971 >>Turn in To Outfox a Demon
    .target Renalard
    .isOnQuest 96971
step
    .goto 2482,54.31,63.95
    >>Talk to |cRXP_FRIENDLY_Skylord Omnuron|r
    .accept 91883 >>Accept Spear of the Skylord
    .target Skylord Omnuron
step
    .goto 2482,50.27,57.96
    >>Kill |cRXP_ENEMY_Zarrat Wormwing|r. Loot |cRXP_LOOT_Omnuron's Spear|r (Spear of the Skylord)
    .complete 91883,1
    .mob Zarrat Wormwing
step
    .goto 2482,54.31,63.95
    >>Talk to |cRXP_FRIENDLY_Skylord Omnuron|r
    .turnin 91883 >>Turn in Spear of the Skylord
    .target Skylord Omnuron
step
    .goto 2482,35.35,72.42
    >>Kill |cRXP_ENEMY_Head Scratcher|r (elite, bring help). Loot |cRXP_LOOT_Head Scratcher's Scratchers|r (Head Scratcher)
    .complete 92446,1
    .mob Head Scratcher
    .isOnQuest 92446
step
    .goto 2482,20.16,77.99
    >>Talk to |cRXP_FRIENDLY_Fennar Mossmane|r
    .turnin 95273 >>Turn in Water of Hyjal
    .target Fennar Mossmane
    .isOnQuest 95273
step
    .goto 2482,13.82,54.75
    >>Talk to |cRXP_FRIENDLY_Zet'gan|r
    .turnin 92446 >>Turn in Head Scratcher
    .target Zet'gan
    .isOnQuest 92446
step
    .goto 2482,13.82,54.75
    >>Talk to |cRXP_FRIENDLY_Zet'gan|r
    .turnin 92592 >>Turn in Final Death
    .target Zet'gan
step
    .goto 2482,13.82,54.75
    >>Talk to |cRXP_FRIENDLY_Zet'gan|r
    .accept 95248 >>Accept To the Summit of Eternity
    .target Zet'gan
    *Only if you have done The Western Post (94782, in the 54-55 guide); Blight No More (95026, in the 54-55 guide)
    .isQuestTurnedIn 94782
    .isQuestTurnedIn 95026
step
    .goto 2482,13.77,53.06
    >>Talk to |cRXP_FRIENDLY_Kal'tinzan|r
    .turnin 91794 >>Turn in Flags of Our Forebears
    .target Kal'tinzan
step
    .goto 2482,35.74,45.16
    >>Click |cRXP_PICK_Broken Fishing Basket|r
    .turnin 96561 >>Turn in Last Wishes
    .isOnQuest 96561
step
    .goto 2482,41.15,45.16
    >>Talk to |cRXP_FRIENDLY_Jereman|r
    .turnin 99670 >>Turn in Return to Jereman
    .target Jereman
    .isOnQuest 99670
step
    .goto 2482,43.77,32.24
    >>Talk to |cRXP_FRIENDLY_Elaena Moonwhisper|r
    .turnin 96003 >>Turn in Drawing Down the Malevolent
    .accept 96025 >>Accept As the Crow Flies
    .target Elaena Moonwhisper
step
    .goto 2482,43.74,31.94
    >>Talk to |cRXP_FRIENDLY_Witherbeard|r
    .turnin 95793 >>Turn in Stemming the Demon Tide
    .target Witherbeard
step
    .goto 2482,49.33,32.63
    >>Talk to |cRXP_FRIENDLY_Yashiro|r
    .turnin 96983 >>Turn in Yashiro's Windwalk
    .target Yashiro
step
    .goto 2482,53.32,33.44
    >>Explosive Runeshards detonated (Blind Vengeance)
    .complete 97010,1
    .use 276145
step
    .goto 2482,63.32,25.82
    >>Talk to |cRXP_FRIENDLY_Maerion Thaelemaches|r
    .turnin 97010 >>Turn in Blind Vengeance
    .target Maerion Thaelemaches
step
    .goto 2482,74.18,39.03
    >>Well of Eternity entered with the chimaera heart (Power Wash)
    .complete 96301,1
    .complete 96301,2
    .isOnQuest 96301
step
    .goto 2482,68.30,46.71
    >>Talk to |cRXP_FRIENDLY_Marn Euhorn|r
    .turnin 96301 >>Turn in Power Wash
    .target Marn Euhorn
    .isOnQuest 96301
step
    .goto 2482,68.99,49.99
    >>Talk to |cRXP_FRIENDLY_Thisalee Crow|r
    .turnin 96303 >>Turn in Memory Mist
    .turnin 96025 >>Turn in As the Crow Flies
    .target Thisalee Crow
step
    .goto 2482,68.99,49.99
    >>Talk to |cRXP_FRIENDLY_Thisalee Crow|r
    .turnin 95248 >>Turn in To the Summit of Eternity
    .target Thisalee Crow
    .isOnQuest 95248
step
    .goto 2482,70.66,51.25
    >>Talk to |cRXP_FRIENDLY_Rhylin Stonethorn|r
    .turnin 93422 >>Turn in Blackthorne Blackout
    .target Rhylin Stonethorn
step
    .goto 2482,70.87,51.55
    >>Talk to |cRXP_FRIENDLY_Sebelia|r
    .turnin -93269,1 >>Turn in Top of the Post if you have it
    .accept 93197 >>Accept Mending Communications
    .target Sebelia
    *Mending Communications: keep it, you turn it in when you go to Innkeeper Vizzie in Winterspring
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .turnin 93848 >>Turn in Work Well Done
    .target Ketharas
    .isOnQuest 93848
]])

-- Source: guides/horde/zones/56_60_Silithus.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 56-60
<< Horde
#name 56-60 Silithus (H)
#displayname 56-60 Silithus

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Silithus,49.20,34.18
    >>|cRXP_WARN_The quests in this guide are for level 56 and up. If you're lower, do another zone of your level first|r
    .xp 56
step
    .goto Silithus,49.20,34.18
    >>Talk to |cRXP_FRIENDLY_Commander Mar'alith|r
    .accept 8304 >>Accept Dearest Natalia (level 58)
    .target Commander Mar'alith
step
    .goto Silithus,49.67,37.46
    >>Talk to |cRXP_FRIENDLY_Geologist Larksbane|r
    .accept 8285 >>Accept The Deserter
    .target Geologist Larksbane
    *Only if you have done The Twilight Mystery (8284, in the 54-55 guide)
    .isQuestTurnedIn 8284
step
    .goto Silithus,51.35,38.27
    >>Click |cRXP_PICK_Wanted Poster: Deathclasp|r
    .accept 8283 >>Accept WANTED: Deathclasp, Terror of the Sands
step
    .goto Silithus,67.19,69.76
    >>Talk to |cRXP_FRIENDLY_Hermit Ortell|r
    .turnin 8285 >>Turn in The Deserter
    .target Hermit Ortell
    .isOnQuest 8285
step
    .goto Silithus,67.19,69.76
    >>Talk to |cRXP_FRIENDLY_Hermit Ortell|r
    .accept 8279 >>Accept The Twilight Lexicon
    .target Hermit Ortell
    .isQuestTurnedIn 8285
step
    .goto Silithus,41.28,88.45
    >>Talk to |cRXP_FRIENDLY_Rutgar Glyphshaper|r or do what the quest asks there (Dearest Natalia)
    >>Talk to |cRXP_FRIENDLY_Frankal Stonebridge|r or do what the quest asks there (Dearest Natalia)
    .complete 8304,2
    .complete 8304,1
    .target Rutgar Glyphshaper
    .target Frankal Stonebridge
step
    .goto Silithus,16.09,86.37
    >>Kill |cRXP_ENEMY_Twilight Keeper Exeter|r. Loot |cRXP_LOOT_Twilight Lexicon - Chapter 2|r (The Twilight Lexicon)
    .complete 8279,2
    .mob Twilight Keeper Exeter
    .isOnQuest 8279
step
    .goto Silithus,26.35,36.62
    >>Kill |cRXP_ENEMY_Twilight Keeper Mayna|r. Loot |cRXP_LOOT_Twilight Lexicon - Chapter 1|r (The Twilight Lexicon)
    .complete 8279,1
    .mob Twilight Keeper Mayna
    .isOnQuest 8279
step
    .goto Silithus,49.20,34.18
    >>Talk to |cRXP_FRIENDLY_Commander Mar'alith|r
    .turnin 8304 >>Turn in Dearest Natalia
    .accept 8306 >>Accept Into The Maw of Madness (level 58)
    .target Commander Mar'alith
step
    .goto Silithus,49.20,34.18
    >>Go to |cRXP_PICK_Mistress Natalia Mar'alith|r and do what the quest asks (Into The Maw of Madness)
    *The arrow points to your next stop
    .complete 8306,1
    .target Mistress Natalia Mar'alith
step
    .goto Silithus,49.20,34.18
    >>Talk to |cRXP_FRIENDLY_Commander Mar'alith|r
    .turnin 8306 >>Turn in Into The Maw of Madness
    .target Commander Mar'alith
step
    .goto Silithus,48.57,37.78
    >>Talk to |cRXP_FRIENDLY_Bor Wildmane|r
    .accept 8318 >>Accept Secret Communication (level 57)
    .target Bor Wildmane
step
    .goto Silithus,40.86,42.22
    >>Kill |cRXP_ENEMY_Twilight Avenger|r, |cRXP_ENEMY_Twilight Geolord|r or |cRXP_ENEMY_Twilight Stonecaller|r. Loot |cRXP_LOOT_Encrypted Twilight Text|r (Secret Communication)
    .complete 8318,1
    .mob Twilight Avenger
    .mob Twilight Geolord
    .mob Twilight Stonecaller
step
    .goto Silithus,40.86,42.22
    >>Kill |cRXP_ENEMY_Twilight Keeper Havunth|r. Loot |cRXP_LOOT_Twilight Lexicon - Chapter 3|r (The Twilight Lexicon)
    .complete 8279,3
    .mob Twilight Keeper Havunth
    .isOnQuest 8279
step
    .goto Silithus,34.13,63.33
    >>Kill |cRXP_ENEMY_Hive'Zora Wasp|r, |cRXP_ENEMY_Hive'Zora Reaver|r or |cRXP_ENEMY_Hive'Zora Hive Sister|r (elite, bring help) until you get |cRXP_LOOT_Brann Bronzebeard's Lost Letter|r, then use it to start the quest
    .mob Hive'Zora Wasp
    .mob Hive'Zora Reaver
    .mob Hive'Zora Hive Sister
    .collect 20461,1,8308
    .use 20461
    .accept 8308 >>Accept Brann Bronzebeard's Lost Letter (level 58)
step
    .goto Silithus,40.81,88.86
    >>Talk to |cRXP_FRIENDLY_Frankal Stonebridge|r
    .accept 8310 >>Accept Breaking the Code (level 58)
    .target Frankal Stonebridge
step
    .goto Silithus,41.28,88.45
    >>Talk to |cRXP_FRIENDLY_Rutgar Glyphshaper|r
    .turnin 8308 >>Turn in Brann Bronzebeard's Lost Letter
    .accept 8309 >>Accept Glyph Chasing (level 58)
    .target Rutgar Glyphshaper
step
    .goto Silithus,45.07,92.31
    >>Get |cRXP_LOOT_Hive'Regal Rubbing|r. Check the quest log for where. You need |cRXP_LOOT_Geologist's Transcription Kit|r for this, which the quest gives you (Glyph Chasing)
    *The arrow points to your next stop
    .complete 8309,3
    .use 20453
step
    .goto Silithus,45.07,92.31
    >>Kill |cRXP_ENEMY_Deathclasp|r (elite, bring help). Loot |cRXP_LOOT_Deathclasp's Pincer|r (WANTED: Deathclasp, Terror of the Sands)
    .complete 8283,1
    .mob Deathclasp
step
    .goto Silithus,60.97,78.77
    >>Kill |cRXP_ENEMY_Hive'Regal Slavemaker|r, |cRXP_ENEMY_Hive'Regal Spitfire|r or |cRXP_ENEMY_Hive'Regal Hive Lord|r (elite, bring help). Loot |cRXP_LOOT_Hive'Regal Silithid Brain|r (Breaking the Code)
    .complete 8310,3
    .mob Hive'Regal Slavemaker
    .mob Hive'Regal Spitfire
    .mob Hive'Regal Hive Lord
step
    .goto Silithus,67.19,69.76
    >>Talk to |cRXP_FRIENDLY_Hermit Ortell|r
    .turnin 8279 >>Turn in The Twilight Lexicon
    .target Hermit Ortell
    .isOnQuest 8279
step
    .goto Silithus,67.19,69.76
    >>Talk to |cRXP_FRIENDLY_Hermit Ortell|r
    .accept 8287 >>Accept A Terrible Purpose
    .target Hermit Ortell
    .isQuestTurnedIn 8279
step
    .goto Silithus,67.19,69.76
    >>Talk to |cRXP_FRIENDLY_Hermit Ortell|r
    .accept 8323 >>Accept True Believers
    .target Hermit Ortell
    .isQuestTurnedIn 8279
step
    .goto Silithus,49.20,34.18
    >>Talk to |cRXP_FRIENDLY_Commander Mar'alith|r
    .turnin 8287 >>Turn in A Terrible Purpose
    .target Commander Mar'alith
    .isOnQuest 8287
step
    .goto Silithus,50.75,33.65
    >>Talk to |cRXP_FRIENDLY_Vish Kozus|r
    .turnin 8283 >>Turn in WANTED: Deathclasp, Terror of the Sands
    .target Vish Kozus
step
    .goto Silithus,50.87,26.76
    >>Open |cRXP_PICK_Hive'Ashi Glyphed Crystal|r. Loot |cRXP_LOOT_Hive'Ashi Rubbing|r. You need |cRXP_LOOT_Geologist's Transcription Kit|r for this, which the quest gives you (Glyph Chasing)
    .complete 8309,1
    .use 20453
step
    .goto Silithus,46.44,22.98
    >>Kill |cRXP_ENEMY_Hive'Ashi Swarmer|r, |cRXP_ENEMY_Hive'Ashi Defender|r or |cRXP_ENEMY_Hive'Ashi Stinger|r (elite, bring help). Loot |cRXP_LOOT_Hive'Ashi Silithid Brain|r (Breaking the Code)
    .complete 8310,1
    .mob Hive'Ashi Swarmer
    .mob Hive'Ashi Defender
    .mob Hive'Ashi Stinger
step
    .goto Silithus,40.86,42.22
    >>Kill |cRXP_ENEMY_Twilight Avenger|r, |cRXP_ENEMY_Twilight Geolord|r or |cRXP_ENEMY_Twilight Stonecaller|r. Loot |cRXP_LOOT_Encrypted Twilight Text|r (True Believers)
    .complete 8323,1
    .mob Twilight Avenger
    .mob Twilight Geolord
    .mob Twilight Stonecaller
    .isOnQuest 8323
step
    .goto Silithus,37.27,62.50
    >>Open |cRXP_PICK_Hive'Zora Glyphed Crystal|r. Loot |cRXP_LOOT_Hive'Zora Rubbing|r. You need |cRXP_LOOT_Geologist's Transcription Kit|r for this, which the quest gives you (Glyph Chasing)
    .complete 8309,2
    .use 20453
step
    .goto Silithus,34.31,63.72
    >>Kill |cRXP_ENEMY_Hive'Zora Wasp|r, |cRXP_ENEMY_Hive'Zora Reaver|r or |cRXP_ENEMY_Hive'Zora Hive Sister|r (elite, bring help). Loot |cRXP_LOOT_Hive'Zora Silithid Brain|r (Breaking the Code)
    .complete 8310,2
    .mob Hive'Zora Wasp
    .mob Hive'Zora Reaver
    .mob Hive'Zora Hive Sister
step
    .goto Silithus,40.81,88.86
    >>Talk to |cRXP_FRIENDLY_Frankal Stonebridge|r
    .turnin 8310 >>Turn in Breaking the Code
    .target Frankal Stonebridge
step
    .goto Silithus,41.28,88.45
    >>Talk to |cRXP_FRIENDLY_Rutgar Glyphshaper|r
    .turnin 8309 >>Turn in Glyph Chasing
    .accept 8314 >>Accept Unraveling the Mystery (level 58)
    .target Rutgar Glyphshaper
step
    .goto Silithus,67.19,69.76
    >>Talk to |cRXP_FRIENDLY_Hermit Ortell|r
    .turnin 8323 >>Turn in True Believers
    .target Hermit Ortell
    .isOnQuest 8323
step
    .goto Silithus,49.67,37.46
    >>Talk to |cRXP_FRIENDLY_Geologist Larksbane|r
    .turnin 8314 >>Turn in Unraveling the Mystery
    .accept 8315 >>Accept The Calling (level 58)
    .target Geologist Larksbane
step
    .goto Silithus,48.77,58.14
    >>Kill |cRXP_ENEMY_Emissary Roman'khan|r (elite, bring help). Loot |cRXP_LOOT_Crystal Unlocking Mechanism|r. You need |cRXP_LOOT_Glyphs of Calling|r for this, which the quest gives you (The Calling)
    .complete 8315,1
    .use 20464
    .mob Emissary Roman'khan
step
    .goto Silithus,49.67,37.46
    >>Talk to |cRXP_FRIENDLY_Geologist Larksbane|r
    .turnin 8315 >>Turn in The Calling
    .target Geologist Larksbane
step
    .goto Silithus,48.57,37.78
    >>Talk to |cRXP_FRIENDLY_Bor Wildmane|r
    .turnin 8318 >>Turn in Secret Communication
    .target Bor Wildmane
step
    .goto Silithus,48.62,37.87
    >>|cRXP_WARN_The next quests are for level 60 and up. If you're lower, do another zone of your level first|r
    .xp 60
step
    .goto Silithus,48.62,37.87
    >>Talk to |cRXP_FRIENDLY_Huum Wildmane|r
    .accept 8320 >>Accept Twilight Geolords
    .target Huum Wildmane
step
    .goto Silithus,39.55,42.86
    >>Kill |cRXP_ENEMY_Twilight Geolord|r (Twilight Geolords)
    .complete 8320,1
    .mob Twilight Geolord
step
    .goto Silithus,48.62,37.87
    >>Talk to |cRXP_FRIENDLY_Huum Wildmane|r
    .turnin 8320 >>Turn in Twilight Geolords
    .accept 8321 >>Accept Vyral the Vile
    .target Huum Wildmane
step
    .goto Silithus,72.39,15.58
    >>Kill |cRXP_ENEMY_Vyral the Vile|r. Loot |cRXP_LOOT_Vyral's Signet Ring|r (Vyral the Vile)
    .complete 8321,1
    .mob Vyral the Vile
step
    .goto Silithus,48.62,37.87
    >>Talk to |cRXP_FRIENDLY_Huum Wildmane|r
    .turnin 8321 >>Turn in Vyral the Vile
    .target Huum Wildmane
]])

-- Source: guides/horde/zones/56_60_Winterspring.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 56-60
<< Horde
#name 56-60 Winterspring (H)
#displayname 56-60 Winterspring

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Winterspring,61.86,38.23
    >>|cRXP_WARN_The quests in this guide are for level 56 and up. If you're lower, do another zone of your level first|r
    .xp 56
step
    .goto Winterspring,61.86,38.23
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Mending Communications: from Sebelia in Mount Hyjal
    +On my way
step
    .goto Winterspring,61.86,38.23
    >>Talk to |cRXP_FRIENDLY_Umaron Stragarelm|r
    .accept 97490 >>Accept Halt the Hail
    .target Umaron Stragarelm
step
    .goto Winterspring,61.92,38.30
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Mau'ari|r
    .accept 969 >>Accept Luck Be With You
    .target Witch Doctor Mau'ari
step
    .goto Winterspring,61.93,38.38
    >>Talk to |cRXP_FRIENDLY_Storm Shadowhoof|r
    .accept 5056 >>Accept Shy-Rotam
    .target Storm Shadowhoof
    *Only if you have done Brumeran of the Chillwind (5055, in the 51-55 guide)
    .isQuestTurnedIn 5055
step
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r
    .accept 4907 >>Accept Tinkee Steamboil (level 57)
    .target Felnok Steelspring
    *Tinkee Steamboil: keep it, you turn it in when you go to Tinkee Steamboil in Burning Steppes
    *Tinkee Steamboil: a quest of Blackrock Spire, done there or close by
    *Only if you have done Return to Tinkee (4810, in the 51-55 guide)
    .isQuestTurnedIn 4810
step
    .goto Winterspring,61.36,38.83
    >>Talk to |cRXP_FRIENDLY_Innkeeper Vizzie|r
    .turnin -93197,1 >>Turn in Mending Communications if you have it
    .target Innkeeper Vizzie
    .isOnQuest 93197
step
    .goto Winterspring,61.36,38.83
    >>Talk to |cRXP_FRIENDLY_Innkeeper Vizzie|r
    .accept 93406 >>Accept Unfrozen Deliveries
    .target Innkeeper Vizzie
    *Only if you have done Mending Communications (93197, starts in Mount Hyjal)
    .isQuestTurnedIn 93197
step
    .goto Winterspring,60.75,37.78
    >>Talk to |cRXP_FRIENDLY_Evie Whirlbrew|r
    .accept 92859 >>Accept Shroud of the Winter Wilds
    .target Evie Whirlbrew
step
    .goto Winterspring,61.32,36.90
    >>Talk to |cRXP_FRIENDLY_Nami|r
    .turnin -84211,1 >>Turn in Poacher's Den if you have it
    .turnin -84138,1 >>Turn in Frosty Favors if you have it
    .target Nami
    .isOnQuest 84211,84138
step
    .goto Winterspring,61.32,36.90
    >>Talk to |cRXP_FRIENDLY_Nami|r
    .accept 84146 >>Accept Red Bag Blues
    .target Nami
    *Red Bag Blues: keep it, you turn it in when you go to Red Bag in Burning Steppes
    *Only if you have done Frosty Favors (84138)
    .isQuestTurnedIn 84138
step
    .goto Winterspring,61.32,36.90
    >>Talk to |cRXP_FRIENDLY_Nami|r
    .turnin -92008,1 >>Turn in Premiere Parts if you have it
    .target Nami
    .isOnQuest 92008
step
    .goto Winterspring,64.77,20.84
    >>Kill |cRXP_ENEMY_Moontouched Owlbeast|r, |cRXP_ENEMY_Berserk Owlbeast|r or |cRXP_ENEMY_Crazed Owlbeast|r until you get |cRXP_LOOT_Blue-feathered Necklace|r, then use it to start the quest
    .mob Moontouched Owlbeast
    .mob Berserk Owlbeast
    .mob Crazed Owlbeast
    .collect 12558,1,4882
    .use 12558
    .accept 4882 >>Accept Guarding Secrets
    *Guarding Secrets: keep it, you turn it in when you go to Trull Failbane in Felwood
step
    .goto Winterspring,58.26,12.87
    >>Talk to |cRXP_FRIENDLY_Rilan Howard|r
    .accept 97403 >>Accept Two-Headed Ravagers
    .target Rilan Howard
step
    .goto Winterspring,58.58,21.52
    >>Kill |cRXP_ENEMY_Chillwind Ravager|r. Loot |cRXP_LOOT_Chillwind Chimaera Fur|r (Shroud of the Winter Wilds)
    >>Kill |cRXP_ENEMY_Chillwind Ravager|r (Two-Headed Ravagers)
    .complete 92859,1
    .complete 97403,1
    .mob Chillwind Ravager
step
    .goto Winterspring,58.26,12.87
    >>Talk to |cRXP_FRIENDLY_Rilan Howard|r
    .turnin 97403 >>Turn in Two-Headed Ravagers
    .target Rilan Howard
step
    .goto Winterspring,58.30,12.79
    >>Talk to |cRXP_FRIENDLY_Sarna Brownhorn|r
    .accept 97404 >>Accept Too Bad to Bear
    .target Sarna Brownhorn
    *Only if you have done Shardtooth Pulling (97264, in the 51-55 guide)
    .isQuestTurnedIn 97264
step
    .goto Winterspring,59.47,9.92
    >>Kill |cRXP_ENEMY_Kamuro|r. Loot |cRXP_LOOT_Kamuro's Head|r (Too Bad to Bear)
    >>Kill |cRXP_ENEMY_Kuroma|r. Loot |cRXP_LOOT_Kuroma's Head|r (Too Bad to Bear)
    .complete 97404,2
    .complete 97404,1
    .mob Kamuro
    .mob Kuroma
    .isOnQuest 97404
step
    .goto Winterspring,58.30,12.79
    >>Talk to |cRXP_FRIENDLY_Sarna Brownhorn|r
    .turnin 97404 >>Turn in Too Bad to Bear
    .target Sarna Brownhorn
    .isOnQuest 97404
step
    .goto Winterspring,49.81,9.80
    >>Kill |cRXP_ENEMY_Shy-Rotam|r (elite, bring help) (Shy-Rotam)
    .complete 5056,1
    .mob Shy-Rotam
    .isOnQuest 5056
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .accept 5121 >>Accept High Chief Winterfall
    .target Donova Snowden
    *Only if you have done Winterfall Runners (5087, in the 51-55 guide)
    .isQuestTurnedIn 5087
step
    .goto Winterspring,54.55,51.20
    >>Talk to |cRXP_FRIENDLY_Haleh|r
    .turnin -5160,1 >>Turn in The Matron Protectorate if you have it
    .target Haleh
    .isOnQuest 5160
step
    .goto Winterspring,54.55,51.20
    >>Talk to |cRXP_FRIENDLY_Haleh|r
    .accept 5161 >>Accept Wrath of the Blue Flight (level 57)
    .target Haleh
    *Wrath of the Blue Flight: needed for quests in Blackrock Spire
    *Only if you have done The Matron Protectorate (5160)
    .isQuestTurnedIn 5160
step
    .goto Winterspring,54.55,51.20
    >>Talk to |cRXP_FRIENDLY_Haleh|r
    .turnin 5161 >>Turn in Wrath of the Blue Flight
    .target Haleh
    .isOnQuest 5161
step
    .goto Winterspring,54.55,51.20
    >>Talk to |cRXP_FRIENDLY_Haleh|r
    .accept 5162 >>Accept Wrath of the Blue Flight (level 57)
    .target Haleh
    *Wrath of the Blue Flight: keep it, you turn it in when you go to Jeziba in Western Plaguelands
    *Wrath of the Blue Flight: needed for quests in Blackrock Spire
    .isQuestTurnedIn 5161
step
    .goto Winterspring,60.28,58.80
    >>Kill |cRXP_ENEMY_Winterspring Screecher|r. Loot |cRXP_LOOT_Winterspring Owl Feather|r (Shroud of the Winter Wilds)
    .complete 92859,2
    .mob Winterspring Screecher
step
    .goto Winterspring,62.78,68.28
    >>Open |cRXP_PICK_Frostmaul Shards|r. Loot |cRXP_LOOT_Frostmaul Shards|r (Luck Be With You)
    .complete 969,1
step
    .goto Winterspring,68.34,58.53
    >>Kill |cRXP_ENEMY_Hailspite|r (elite, bring help). Loot |cRXP_LOOT_Hailspite Frostmoss|r (Halt the Hail)
    .complete 97490,1
    .mob Hailspite
step
    .goto Winterspring,67.08,43.39
    >>Kill |cRXP_ENEMY_Ice Thistle Yeti|r. Loot |cRXP_LOOT_Missing Mail|r (Unfrozen Deliveries)
    .complete 93406,1
    .mob Ice Thistle Yeti
    .isOnQuest 93406
step
    .goto Winterspring,69.56,38.31
    >>Kill |cRXP_ENEMY_High Chief Winterfall|r (elite, bring help) (High Chief Winterfall)
    .complete 5121,1
    .mob High Chief Winterfall
    .isOnQuest 5121
step
    .goto Winterspring,69.56,38.31
    >>Kill |cRXP_ENEMY_High Chief Winterfall|r (elite, bring help) until you get |cRXP_LOOT_Crudely-written Log|r, then use it to start the quest
    .mob High Chief Winterfall
    .collect 12842,1,5123
    .use 12842
    .accept 5123 >>Accept The Final Piece
    *Only if you have done Winterfall Runners (5087, in the 51-55 guide)
    .isQuestTurnedIn 5087
step
    .goto Winterspring,61.93,38.38
    >>Talk to |cRXP_FRIENDLY_Storm Shadowhoof|r
    .turnin 5056 >>Turn in Shy-Rotam
    .target Storm Shadowhoof
    .isOnQuest 5056
step
    .goto Winterspring,61.93,38.38
    >>Talk to |cRXP_FRIENDLY_Storm Shadowhoof|r
    .accept 5057 >>Accept Past Endeavors
    .target Storm Shadowhoof
    .isQuestTurnedIn 5056
step
    .goto Winterspring,61.93,38.38
    >>Talk to |cRXP_FRIENDLY_Storm Shadowhoof|r
    .turnin 5057 >>Turn in Past Endeavors
    .target Storm Shadowhoof
    .isOnQuest 5057
step
    .goto Winterspring,61.92,38.30
    >>Talk to |cRXP_FRIENDLY_Witch Doctor Mau'ari|r
    .turnin 969 >>Turn in Luck Be With You
    .accept 975 >>Accept Cache of Mau'ari
    .turnin 975 >>Turn in Cache of Mau'ari
    .target Witch Doctor Mau'ari
step
    .goto Winterspring,61.86,38.23
    >>Talk to |cRXP_FRIENDLY_Umaron Stragarelm|r
    .turnin 97490 >>Turn in Halt the Hail
    .target Umaron Stragarelm
step
    .goto Winterspring,61.36,38.83
    >>Talk to |cRXP_FRIENDLY_Innkeeper Vizzie|r
    .turnin 93406 >>Turn in Unfrozen Deliveries
    .target Innkeeper Vizzie
    .isOnQuest 93406
step
    .goto Winterspring,61.36,38.83
    >>Talk to |cRXP_FRIENDLY_Innkeeper Vizzie|r
    .accept 93269 >>Accept Top of the Post
    .target Innkeeper Vizzie
    *Top of the Post: keep it, you turn it in when you go to Sebelia in Mount Hyjal
    .isQuestTurnedIn 93406
step
    .goto Winterspring,60.75,37.78
    >>Talk to |cRXP_FRIENDLY_Evie Whirlbrew|r
    .turnin 92859 >>Turn in Shroud of the Winter Wilds
    .target Evie Whirlbrew
step
    .goto Winterspring,60.70,37.70
    >>Click |cRXP_PICK_Book|r
    .accept 84399 >>Accept Ka-Boom!
step
    .goto Winterspring,60.70,37.70
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Ka-Boom!|r (Ka-Boom!)
    *Ka-Boom!: keep it, you turn it in when you go to Oran Snakewrithe in Undercity
    .complete 84399,1
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5123 >>Turn in The Final Piece
    .target Donova Snowden
    .isOnQuest 5123
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5121 >>Turn in High Chief Winterfall
    .target Donova Snowden
    .isOnQuest 5121
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .accept 5128 >>Accept Words of the High Chief
    .target Donova Snowden
    *Words of the High Chief: keep it, you turn it in when you go to Kelek Skykeeper in Felwood
    .isQuestTurnedIn 5123
]])

-- Source: guides/horde/zones/57_60_Azshara.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 56-60
<< Horde
#name 57-60 Azshara (H)
#displayname 57-60 Azshara

step
    #completewith next
    .goto Tirisfal Glades,61.78,59.18,-1
    .goto Stranglethorn Vale,31.43,29.91,-1
    .goto Stranglethorn Vale,25.90,73.10,-1
    >>|cRXP_WARN_The next step is in Kalimdor: take a zeppelin from Tirisfal Glades or Grom'gol (Stranglethorn Vale), or the boat from Booty Bay, or any faster way you have|r
    .zoneskip Ashenvale/Azshara/Darkshore/Darnassus/Desolace/Durotar/Dustwallow Marsh/Felwood/Feralas/Moonglade/Mulgore/Orgrimmar/Silithus/Stonetalon Mountains/Tanaris/Teldrassil/The Barrens/Thousand Needles/Thunder Bluff/Un'Goro Crater/Winterspring
    +I'm in Kalimdor
step
    .goto Azshara,42.00,38.88
    >>|cRXP_WARN_The quests in this guide are for level 57 and up. If you're lower, do another zone of your level first|r
    .xp 57
step
    .goto Azshara,42.00,38.88
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Demon Hunter: level 57, from Fallen Hero of the Horde in Swamp of Sorrows
    +On my way
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r
    .accept 97327 >>Accept Blackmaw Pouches
    .target Ekkal
    *Blackmaw Pouches: a quest of Blackmaw Hold, done there or close by
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r
    .accept 92065 >>Accept Blackmaw Reclamation
    .target Gatekeeper Rageroar
    *Blackmaw Reclamation: done inside Blackmaw Hold. Pick it up now, finish it with a group
    *Only if you have done Blackmaw Counter-Offensive (86814, in the 51-55 guide)
    .isQuestTurnedIn 86814
step
    .goto Azshara,35.80,26.50
    >>Kill |cRXP_ENEMY_Legashi Slayer|r, |cRXP_ENEMY_Blackmaw Headhunter|r or |cRXP_ENEMY_Legashi Satyr|r (elite, bring help). Loot |cRXP_LOOT_Blackmaw Pouch|r (Blackmaw Pouches)
    .complete 97327,1
    .mob Legashi Slayer
    .mob Blackmaw Headhunter
    .mob Legashi Satyr
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r
    .turnin 97327 >>Turn in Blackmaw Pouches
    .target Ekkal
step
    .goto Azshara,60.82,66.35
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r or do what the quest asks there (The Demon Hunter)
    .complete 2744,1
    .target Loramus Thalipedes
    .isOnQuest 2744
step
    .goto Azshara,60.82,66.35
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .turnin 2744 >>Turn in The Demon Hunter
    .target Loramus Thalipedes
    .isOnQuest 2744
step
    .goto Azshara,60.82,66.35
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .accept 3141 >>Accept Loramus
    .target Loramus Thalipedes
    .isQuestTurnedIn 2744
step
    .goto Azshara,60.82,66.35
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r again (Loramus)
    .complete 3141,1
    .target Loramus Thalipedes
    .isOnQuest 3141
step
    .goto Azshara,60.82,66.35
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .turnin 3141 >>Turn in Loramus
    .target Loramus Thalipedes
    .isOnQuest 3141
step
    .goto Azshara,60.82,66.35
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .accept 3508 >>Accept Breaking the Ward
    .target Loramus Thalipedes
    .isQuestTurnedIn 3141
step
    .goto Azshara,60.82,66.35
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .turnin 3508 >>Turn in Breaking the Ward
    .target Loramus Thalipedes
    .isOnQuest 3508
step
    .goto Azshara,60.82,66.35
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .accept 3509 >>Accept The Name of the Beast
    .target Loramus Thalipedes
    .isQuestTurnedIn 3508
step
    .goto Azshara,77.13,42.79
    >>Talk to |cRXP_FRIENDLY_Lord Arkkoroc|r
    .turnin 3509 >>Turn in The Name of the Beast
    .target Lord Arkkoroc
    .isOnQuest 3509
step
    .goto Azshara,77.13,42.79
    >>Talk to |cRXP_FRIENDLY_Lord Arkkoroc|r
    .accept 3510 >>Accept The Name of the Beast
    .target Lord Arkkoroc
    .isQuestTurnedIn 3509
step
    .goto Azshara,56.73,44.79
    >>Kill |cRXP_ENEMY_Hetaera|r (elite, bring help). Loot |cRXP_LOOT_Hetaera's Beaten Head|r (The Name of the Beast)
    >>Kill |cRXP_ENEMY_Hetaera|r (elite, bring help). Loot |cRXP_LOOT_Hetaera's Bloodied Head|r (The Name of the Beast)
    >>Kill |cRXP_ENEMY_Hetaera|r (elite, bring help). Loot |cRXP_LOOT_Hetaera's Bruised Head|r (The Name of the Beast)
    .complete 3510,1
    .complete 3510,2
    .complete 3510,3
    .mob Hetaera
    .isOnQuest 3510
step
    .goto Azshara,77.13,42.79
    >>Talk to |cRXP_FRIENDLY_Lord Arkkoroc|r
    .turnin 3510 >>Turn in The Name of the Beast
    .target Lord Arkkoroc
    .isOnQuest 3510
step
    .goto Azshara,77.13,42.79
    >>Talk to |cRXP_FRIENDLY_Lord Arkkoroc|r
    .accept 3511 >>Accept The Name of the Beast
    .target Lord Arkkoroc
    .isQuestTurnedIn 3510
step
    .goto Azshara,60.82,66.35
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .turnin 3511 >>Turn in The Name of the Beast
    .target Loramus Thalipedes
    .isOnQuest 3511
step
    .goto Azshara,60.82,66.35
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .accept 3602 >>Accept Azsharite
    .target Loramus Thalipedes
    .isQuestTurnedIn 3511
step
    .goto Azshara,56.09,78.76
    >>Open |cRXP_PICK_Azsharite Formation|r. Loot |cRXP_LOOT_Crystallized Azsharite|r (Azsharite)
    .complete 3602,1
    .isOnQuest 3602
step
    .goto Azshara,60.82,66.35
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .turnin 3602 >>Turn in Azsharite
    .target Loramus Thalipedes
    .isOnQuest 3602
step
    .goto Azshara,60.82,66.35
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .accept 3621 >>Accept The Formation of Felbane
    .target Loramus Thalipedes
    *The Formation of Felbane: keep it, you turn it in when you go to Galvan the Ancient in Stranglethorn Vale
    .isQuestTurnedIn 3602
]])

-- Source: guides/horde/zones/57_60_Eastern_Plaguelands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 56-60
<< Horde
#name 57-60 Eastern Plaguelands (H)
#displayname 57-60 Eastern Plaguelands

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Eastern Plaguelands,71.63,50.09
    >>|cRXP_WARN_The quests in this guide are for level 57 and up. If you're lower, do another zone of your level first|r
    .xp 57
step
    .goto Eastern Plaguelands,71.63,50.09
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Dying, Ras Frostwhisper: from Magistrate Marduke in Western Plaguelands
    *Leonid Barthalomew: from Tinkee Steamboil in Burning Steppes
    +On my way
step
    .goto Eastern Plaguelands,71.63,50.09
    >>Talk to |cRXP_FRIENDLY_Duke Nicholas Zverenhoff|r
    .turnin -5262,1 >>Turn in The Truth Comes Crashing Down if you have it
    .accept 5251 >>Accept The Archivist
    .target Duke Nicholas Zverenhoff
    *The Archivist: done inside Stratholme. Pick it up now, finish it with a group
step
    .goto Eastern Plaguelands,71.63,50.09
    >>Talk to |cRXP_FRIENDLY_Duke Nicholas Zverenhoff|r
    .accept 5263 >>Accept Above and Beyond
    .target Duke Nicholas Zverenhoff
    *Above and Beyond: done inside Stratholme. Pick it up now, finish it with a group
    *Only if you have done The Truth Comes Crashing Down (5262)
    .isQuestTurnedIn 5262
step
    .goto Eastern Plaguelands,71.63,50.09
    >>Talk to |cRXP_FRIENDLY_Duke Nicholas Zverenhoff|r
    .accept 5264 >>Accept Lord Maxwell Tyrosus
    .target Duke Nicholas Zverenhoff
    .isQuestTurnedIn 5263
step
    .goto Eastern Plaguelands,70.88,48.43
    >>Talk to |cRXP_FRIENDLY_Smokey LaRue|r
    .accept 5214 >>Accept The Great Ezra Grimm
    .target Smokey LaRue
    *The Great Ezra Grimm: done inside Stratholme. Pick it up now, finish it with a group
step
    .goto Eastern Plaguelands,71.86,48.27
    >>Click |cRXP_PICK_Book|r
    .accept 84398 >>Accept A Study of the Light
step
    .goto Eastern Plaguelands,71.86,48.27
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_A Study of the Light|r (A Study of the Light)
    *A Study of the Light: keep it, you turn it in when you go to Oran Snakewrithe in Undercity
    .complete 84398,1
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    .turnin -5464,1 >>Turn in Menethil's Gift if you have it
    .accept 5243 >>Accept Houses of the Holy
    .target Leonid Barthalomew the Revered
    *Houses of the Holy: done inside Stratholme. Pick it up now, finish it with a group
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    .accept 5465 >>Accept Soulbound Keepsake
    .target Leonid Barthalomew the Revered
    *Soulbound Keepsake: keep it, you turn it in when you go to Magistrate Marduke in Western Plaguelands
    *Soulbound Keepsake: needed for quests in Scholomance
    *Only if you have done Menethil's Gift (5464)
    .isQuestTurnedIn 5464
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    .turnin -5462,1 >>Turn in The Dying, Ras Frostwhisper if you have it
    .target Leonid Barthalomew the Revered
    .isOnQuest 5462
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    .accept 5463 >>Accept Menethil's Gift
    .target Leonid Barthalomew the Revered
    *Menethil's Gift: keep it, you turn it in when you go to Menethil's Gift in Stratholme
    *Menethil's Gift: done inside Stratholme. Pick it up now, finish it with a group
    *Only if you have done The Dying, Ras Frostwhisper (5462, starts in Western Plaguelands)
    .isQuestTurnedIn 5462
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    .turnin -5522,1 >>Turn in Leonid Barthalomew if you have it
    .target Leonid Barthalomew the Revered
    .isOnQuest 5522
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    .accept 5531 >>Accept Betina Bigglezink
    .target Leonid Barthalomew the Revered
    *Betina Bigglezink: needed for quests in Scholomance
    *Only if you have done Leonid Barthalomew (5522, starts in Burning Steppes)
    .isQuestTurnedIn 5522
step
    .goto Eastern Plaguelands,71.90,48.41
    >>Talk to |cRXP_FRIENDLY_Lord Maxwell Tyrosus|r
    .turnin 5264 >>Turn in Lord Maxwell Tyrosus
    .target Lord Maxwell Tyrosus
    .isOnQuest 5264
step
    .goto Eastern Plaguelands,71.90,48.41
    >>Talk to |cRXP_FRIENDLY_Lord Maxwell Tyrosus|r
    .accept 5265 >>Accept The Argent Hold
    .target Lord Maxwell Tyrosus
    .isQuestTurnedIn 5264
step
    .goto Eastern Plaguelands,71.96,48.41
    >>Click |cRXP_PICK_The Argent Hold|r
    .turnin 5265 >>Turn in The Argent Hold
    .isOnQuest 5265
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r
    .accept 5212 >>Accept The Flesh Does Not Lie
    .target Betina Bigglezink
    *The Flesh Does Not Lie: done inside Stratholme. Pick it up now, finish it with a group
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r
    .accept 5213 >>Accept The Active Agent
    .target Betina Bigglezink
    *The Active Agent: done inside Stratholme. Pick it up now, finish it with a group
    .isQuestTurnedIn 5212
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r
    .turnin 5531 >>Turn in Betina Bigglezink
    .target Betina Bigglezink
    .isOnQuest 5531
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r
    .accept 4771 >>Accept Dawn's Gambit
    .target Betina Bigglezink
    *Dawn's Gambit: done inside Scholomance. Pick it up now, finish it with a group
    .isQuestTurnedIn 5531
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .accept 5206 >>Accept Marauders of Darrowshire
    .target Carlin Redpath
    *Only if you have done Heroes of Darrowshire (5168, in the 52-55 guide); Villains of Darrowshire (5181, in the 52-55 guide)
    .isQuestTurnedIn 5168
    .isQuestTurnedIn 5181
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Get |cRXP_LOOT_Resonating Skull|r. Check the quest log for where. You need |cRXP_LOOT_Mystic Crystal|r for this, which the quest gives you (Marauders of Darrowshire)
    *The arrow points to your next stop
    .complete 5206,1
    .use 13156
    .isOnQuest 5206
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .turnin 5206 >>Turn in Marauders of Darrowshire
    .target Carlin Redpath
    .isOnQuest 5206
step
    .goto Eastern Plaguelands,71.70,50.04
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .accept 5941 >>Accept Return to Chromie
    .target Carlin Redpath
    .isQuestTurnedIn 5206
step
    .goto Eastern Plaguelands,69.93,53.72
    >>Talk to |cRXP_FRIENDLY_Caretaker Alen|r
    .accept 5281 >>Accept The Restless Souls
    .target Caretaker Alen
    *The Restless Souls: needed for quests in Stratholme
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6133 >>Accept The Ranger Lord's Behest
    .target Nathanos Blightcaller
    *The Ranger Lord's Behest: needed for quests in Stratholme
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin -5848,1 >>Turn in Of Love and Family if you have it
    .target Tirion Fordring
    .isOnQuest 5848
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5861 >>Accept Find Myranda
    .target Tirion Fordring
    *Find Myranda: keep it, you turn it in when you go to Myranda the Hag in Western Plaguelands
    *Only if you have done Of Love and Family (5848, starts in Western Plaguelands)
    .isQuestTurnedIn 5848
step
    .goto Eastern Plaguelands,11.36,26.60
    >>Talk to |cRXP_FRIENDLY_Egan|r
    .turnin 5281 >>Turn in The Restless Souls
    .accept 5282 >>Accept The Restless Souls
    .target Egan
    *The Restless Souls: done inside Stratholme. Pick it up now, finish it with a group
step
    .goto Eastern Plaguelands,26.43,15.13
    >>Click |cRXP_PICK_Book|r
    .accept 84401 >>Accept Scourge: Undead Menace or Misunderstood?
step
    .goto Eastern Plaguelands,26.43,15.13
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Scourge: Undead Menace or Misunderstood?|r (Scourge: Undead Menace or Misunderstood?)
    *Scourge: Undead Menace or Misunderstood?: keep it, you turn it in when you go to Oran Snakewrithe in Undercity
    .complete 84401,1
step
    .goto Eastern Plaguelands,45.27,12.70
    >>Open |cRXP_PICK_Quel'Thalas Registry|r. Loot |cRXP_LOOT_Quel'Thalas Registry|r (The Ranger Lord's Behest)
    >>Kill |cRXP_ENEMY_Ranger|r (The Ranger Lord's Behest)
    >>Kill |cRXP_ENEMY_Woodsman|r (The Ranger Lord's Behest)
    >>Kill |cRXP_ENEMY_Pathstrider|r (The Ranger Lord's Behest)
    .complete 6133,1
    .complete 6133,2
    .complete 6133,3
    .complete 6133,4
    .mob Ranger
    .mob Woodsman
    .mob Pathstrider
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6133 >>Turn in The Ranger Lord's Behest
    .target Nathanos Blightcaller
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6135 >>Accept Duskwing, Oh How I Hate Thee...
    .target Nathanos Blightcaller
    *Duskwing, Oh How I Hate Thee...: needed for quests in Stratholme
    *Only if you have done To Kill With Purpose (6022, in the 52-55 guide); Un-Life's Little Annoyances (6042, in the 52-55 guide)
    .isQuestTurnedIn 6022
    .isQuestTurnedIn 6042
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6136 >>Accept The Corpulent One
    .target Nathanos Blightcaller
    *The Corpulent One: needed for quests in Stratholme
    *Only if you have done To Kill With Purpose (6022, in the 52-55 guide); Un-Life's Little Annoyances (6042, in the 52-55 guide)
    .isQuestTurnedIn 6022
    .isQuestTurnedIn 6042
step
    .goto Eastern Plaguelands,26.08,59.03
    >>Kill |cRXP_ENEMY_Duskwing|r (elite, bring help). Loot |cRXP_LOOT_Patch of Duskwing's Fur|r (Duskwing, Oh How I Hate Thee...)
    .complete 6135,1
    .mob Duskwing
    .isOnQuest 6135
step
    .goto Eastern Plaguelands,47.69,24.87
    >>Kill |cRXP_ENEMY_Borelgore|r (elite, bring help) (The Corpulent One)
    .complete 6136,1
    .mob Borelgore
    .isOnQuest 6136
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6135 >>Turn in Duskwing, Oh How I Hate Thee...
    .target Nathanos Blightcaller
    .isOnQuest 6135
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6136 >>Turn in The Corpulent One
    .target Nathanos Blightcaller
    .isOnQuest 6136
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6144 >>Accept The Call to Command
    .target Nathanos Blightcaller
    .isQuestTurnedIn 6135
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6163 >>Accept Ramstein
    .target Nathanos Blightcaller
    *Ramstein: done inside Stratholme. Pick it up now, finish it with a group
    .isQuestTurnedIn 6135
step
    .goto Eastern Plaguelands,22.90,72.96
    >>Click |cRXP_PICK_Torn Scroll|r
    .accept 6024 >>Accept Hameya's Plea
step
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .turnin 5941 >>Turn in Return to Chromie
    .target Chromie
    .isOnQuest 5941
step
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .accept 5721 >>Accept The Battle of Darrowshire
    .target Chromie
    .isQuestTurnedIn 5941
step
    .goto Undercity,56.25,92.20
    >>Talk to |cRXP_FRIENDLY_Varimathras|r
    .turnin 6144 >>Turn in The Call to Command
    .target Varimathras
    .isOnQuest 6144
step
    .goto Undercity,56.25,92.20
    >>Talk to |cRXP_FRIENDLY_Varimathras|r
    .accept 6145 >>Accept The Crimson Courier
    .target Varimathras
    .isQuestTurnedIn 6144
step
    .goto Eastern Plaguelands,61.96,11.11
    >>Kill |cRXP_ENEMY_Infiltrator Hameya|r. Loot |cRXP_LOOT_Hameya's Key|r (Hameya's Plea)
    .complete 6024,1
    .mob Infiltrator Hameya
step
    .goto Eastern Plaguelands,51.39,30.59
    >>Kill |cRXP_ENEMY_Crimson Courier|r (elite, bring help). Loot |cRXP_LOOT_The Grand Crusader's Command|r (The Crimson Courier)
    .complete 6145,1
    .mob Crimson Courier
    .isOnQuest 6145
step
    .goto Eastern Plaguelands,47.30,42.23
    >>Click |cRXP_PICK_Book|r
    .accept 84400 >>Accept The Knight and the Lady
step
    .goto Eastern Plaguelands,47.30,42.23
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_The Knight and the Lady|r (The Knight and the Lady)
    *The Knight and the Lady: keep it, you turn it in when you go to Oran Snakewrithe in Undercity
    .complete 84400,1
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6145 >>Turn in The Crimson Courier
    .target Nathanos Blightcaller
    .isOnQuest 6145
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6146 >>Accept Nathanos' Ruse
    .target Nathanos Blightcaller
    .isQuestTurnedIn 6145
step
    .goto Eastern Plaguelands,75.21,71.17
    >>Open |cRXP_LOOT_Nathanos' Chest|r, which the quest gives you: |cRXP_LOOT_The Grand Crusader's Command|r is in it (Nathanos' Ruse)
    *The arrow points to your next stop
    .complete 6146,1
    .use 15876
    .isOnQuest 6146
step
    .goto Eastern Plaguelands,75.21,71.17
    >>Talk to |cRXP_FRIENDLY_Crusader Lord Valdelmar|r
    .turnin 6146 >>Turn in Nathanos' Ruse
    .target Crusader Lord Valdelmar
    .isOnQuest 6146
step
    .goto Eastern Plaguelands,75.21,71.17
    >>Talk to |cRXP_FRIENDLY_Crusader Lord Valdelmar|r
    .accept 6147 >>Accept Return to Nathanos
    .target Crusader Lord Valdelmar
    .isQuestTurnedIn 6146
step
    .goto Eastern Plaguelands,33.62,78.46
    >>Go to |cRXP_PICK_Joseph Redpath|r and do what the quest asks (The Battle of Darrowshire)
    .complete 5721,1
    .use 15209
    .target Joseph Redpath
    .isOnQuest 5721
step
    .goto Eastern Plaguelands,31.15,77.98
    >>Talk to |cRXP_FRIENDLY_Pamela Redpath|r
    .turnin 5721 >>Turn in The Battle of Darrowshire
    .target Pamela Redpath
    .isOnQuest 5721
step
    .goto Eastern Plaguelands,31.15,77.98
    >>Talk to |cRXP_FRIENDLY_Pamela Redpath|r
    .accept 5942 >>Accept Hidden Treasures
    .target Pamela Redpath
    .isQuestTurnedIn 5721
step
    .goto Eastern Plaguelands,30.92,77.78
    >>Click |cRXP_PICK_Joseph's Chest|r
    .turnin 5942 >>Turn in Hidden Treasures
    .isOnQuest 5942
step
    .goto Eastern Plaguelands,23.58,73.79
    >>Click |cRXP_PICK_Mound of Dirt|r
    .turnin 6024 >>Turn in Hameya's Plea
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6147 >>Turn in Return to Nathanos
    .target Nathanos Blightcaller
    .isOnQuest 6147
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .accept 6148 >>Accept The Scarlet Oracle, Demetria
    .target Nathanos Blightcaller
    .isQuestTurnedIn 6147
step
    .goto Eastern Plaguelands,63.30,67.22
    >>Kill |cRXP_ENEMY_Demetria|r (elite, bring help) (The Scarlet Oracle, Demetria)
    .complete 6148,1
    .mob Demetria
    .isOnQuest 6148
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Talk to |cRXP_FRIENDLY_Nathanos Blightcaller|r
    .turnin 6148 >>Turn in The Scarlet Oracle, Demetria
    .target Nathanos Blightcaller
    .isOnQuest 6148
]])

-- Source: guides/horde/zones/57_60_Undercity.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 56-60
<< Horde
#name 57-60 Undercity (H)
#displayname 57-60 Undercity

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Undercity,56.25,92.20
    >>|cRXP_WARN_The quests in this guide are for level 57 and up. If you're lower, do another zone of your level first|r
    .xp 57
step
    .goto Undercity,56.25,92.20
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Sawyer's Legacy: from Old Wardrobe in Mount Hyjal
    +On my way
step
    .goto Undercity,56.25,92.20
    >>Talk to |cRXP_FRIENDLY_Varimathras|r
    .turnin -6144,1 >>Turn in The Call to Command if you have it
    .target Varimathras
    .isOnQuest 6144
step
    .goto Undercity,47.45,73.35
    >>Talk to |cRXP_FRIENDLY_Chemist Fuely|r
    .accept 97049 >>Accept Essence of Seeping Slimes
    .target Chemist Fuely
    *Essence of Seeping Slimes: done inside The Shaper's Terrace. Pick it up now, finish it with a group
step
    .goto Undercity,48.82,69.28
    >>Talk to |cRXP_FRIENDLY_Master Apothecary Faranell|r
    .turnin -2938,1 >>Turn in Venom to the Undercity if you have it
    .accept 95926 >>Accept The Dark Crystal
    .target Master Apothecary Faranell
    *The Dark Crystal: done inside The Shaper's Terrace. Pick it up now, finish it with a group
step
    .goto Undercity,50.14,67.97
    >>Talk to |cRXP_FRIENDLY_Apothecary Zinge|r
    .accept 4769 >>Accept Vivian Lagrave and the Darkstone Tablet
    .target Apothecary Zinge
    *Vivian Lagrave and the Darkstone Tablet: keep it, you turn it in when you go to Shadowmage Vivian Lagrave in Badlands
    *Vivian Lagrave and the Darkstone Tablet: a quest of Blackrock Spire, done there or close by
step
    .goto Undercity,54.70,38.76
    >>Talk to |cRXP_FRIENDLY_Abigail Sawyer|r
    .turnin -97001,1 >>Turn in Sawyer's Legacy if you have it
    .target Abigail Sawyer
    .isOnQuest 97001
step
    .goto Undercity,54.70,38.76
    >>Talk to |cRXP_FRIENDLY_Abigail Sawyer|r
    .accept 97006 >>Accept Notarized Claim
    .target Abigail Sawyer
    *Only if you have done Sawyer's Legacy (97001, starts in Mount Hyjal)
    .isQuestTurnedIn 97001
step
    .goto Undercity,69.79,43.16
    >>Talk to |cRXP_FRIENDLY_Royal Overseer Bauhaus|r
    .turnin 97006 >>Turn in Notarized Claim
    .target Royal Overseer Bauhaus
    .isOnQuest 97006
step
    .goto Undercity,69.79,43.16
    >>Talk to |cRXP_FRIENDLY_Royal Overseer Bauhaus|r
    .accept 97007 >>Accept Wood Remains
    .target Royal Overseer Bauhaus
    .isQuestTurnedIn 97006
step
    .goto Undercity,54.70,38.76
    >>Talk to |cRXP_FRIENDLY_Abigail Sawyer|r
    .turnin 97007 >>Turn in Wood Remains
    .target Abigail Sawyer
    .isOnQuest 97007
]])

-- Source: guides/horde/zones/57_60_Western_Plaguelands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 56-60
<< Horde
#name 57-60 Western Plaguelands (H)
#displayname 57-60 Western Plaguelands

step
    #completewith next
    .goto Durotar,50.80,13.79,-1
    .goto The Barrens,63.70,38.60,-1
    >>|cRXP_WARN_The next step is in the Eastern Kingdoms: take a zeppelin from the tower outside Orgrimmar (Durotar), or the boat from Ratchet (The Barrens), or any faster way you have|r
    .zoneskip Alterac Mountains/Arathi Highlands/Badlands/Blasted Lands/Burning Steppes/Deadwind Pass/Dun Morogh/Duskwood/Eastern Plaguelands/Elwynn Forest/Hillsbrad Foothills/Ironforge/Loch Modan/Redridge Mountains/Searing Gorge/Silverpine Forest/Stormwind City/Stranglethorn Vale/Swamp of Sorrows/The Hinterlands/Tirisfal Glades/Undercity/Western Plaguelands/Westfall/Wetlands
    +I'm in the Eastern Kingdoms
step
    .goto Western Plaguelands,70.22,73.71
    >>|cRXP_WARN_The quests in this guide are for level 57 and up. If you're lower, do another zone of your level first|r
    .xp 57
step
    .goto Western Plaguelands,70.22,73.71
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Last Barov: level 57, from Alexi Barov in Tirisfal Glades
    *Araj's Scarab: level 57, from Apothecary Dithers in Tirisfal Glades
    *Of Love and Family: from Tirion Fordring in Eastern Plaguelands
    *Wrath of the Blue Flight: from Haleh in Winterspring
    *Soulbound Keepsake: from Leonid Barthalomew the Revered in Eastern Plaguelands
    *Find Myranda: from Tirion Fordring in Eastern Plaguelands
    +On my way
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5382 >>Accept Doctor Theolen Krastinov, the Butcher
    .target Eva Sarkhoff
    *Doctor Theolen Krastinov, the Butcher: done inside Scholomance. Pick it up now, finish it with a group
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5515 >>Accept Krastinov's Bag of Horrors
    .target Eva Sarkhoff
    *Krastinov's Bag of Horrors: done inside Scholomance. Pick it up now, finish it with a group
    .isQuestTurnedIn 5382
step
    .goto Western Plaguelands,70.22,73.71
    >>Talk to |cRXP_FRIENDLY_Eva Sarkhoff|r
    .accept 5384 >>Accept Kirtonos the Herald
    .target Eva Sarkhoff
    *Kirtonos the Herald: done inside Scholomance. Pick it up now, finish it with a group
    .isQuestTurnedIn 5515
step
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r
    .accept 5461 >>Accept The Human, Ras Frostwhisper
    .target Magistrate Marduke
    *The Human, Ras Frostwhisper: needed for quests in Scholomance, Stratholme
    .isQuestTurnedIn 5384
step
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r
    .turnin -5465,1 >>Turn in Soulbound Keepsake if you have it
    .target Magistrate Marduke
    .isOnQuest 5465
step
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r
    .accept 5466 >>Accept The Lich, Ras Frostwhisper
    .target Magistrate Marduke
    *The Lich, Ras Frostwhisper: done inside Scholomance. Pick it up now, finish it with a group
    *Only if you have done Soulbound Keepsake (5465, starts in Eastern Plaguelands)
    .isQuestTurnedIn 5465
step
    .goto Western Plaguelands,65.77,75.37
    >>Talk to |cRXP_FRIENDLY_Artist Renfray|r
    .turnin -5846,1 >>Turn in Of Love and Family if you have it
    .target Artist Renfray
    .isOnQuest 5846
step
    .goto Western Plaguelands,65.77,75.37
    >>Talk to |cRXP_FRIENDLY_Artist Renfray|r
    .accept 5848 >>Accept Of Love and Family
    .target Artist Renfray
    *Of Love and Family: keep it, you turn it in when you go to Tirion Fordring in Eastern Plaguelands
    *Of Love and Family: done inside Stratholme. Pick it up now, finish it with a group
    *Only if you have done Of Love and Family (5846, starts in Eastern Plaguelands)
    .isQuestTurnedIn 5846
step
    .goto Western Plaguelands,50.79,77.85
    >>Talk to |cRXP_FRIENDLY_Myranda the Hag|r
    .turnin -5861,1 >>Turn in Find Myranda if you have it
    .target Myranda the Hag
    .isOnQuest 5861
step
    .goto Western Plaguelands,50.79,77.85
    >>Talk to |cRXP_FRIENDLY_Myranda the Hag|r
    .accept 5862 >>Accept Scarlet Subterfuge
    .target Myranda the Hag
    *Only if you have done Find Myranda (5861, starts in Eastern Plaguelands)
    .isQuestTurnedIn 5861
step
    .goto Western Plaguelands,43.45,83.73
    >>Kill |cRXP_ENEMY_Weldon Barov|r (elite, bring help). Loot |cRXP_LOOT_Head of Weldon Barov|r (The Last Barov)
    *The Last Barov: keep it, you turn it in when you go to Alexi Barov in Tirisfal Glades
    .complete 5342,1
    .mob Weldon Barov
    .isOnQuest 5342
step
    .goto Arathi Highlands,18.50,66.20
    >>Open |cRXP_PICK_Keepsake of Remembrance|r. Loot |cRXP_LOOT_Keepsake of Remembrance|r (The Human, Ras Frostwhisper)
    .complete 5461,1
    .isOnQuest 5461
step
    .goto Tirisfal Glades,83.13,68.94
    >>Talk to |cRXP_FRIENDLY_High Executor Derrington|r
    .turnin -5098,1 >>Turn in All Along the Watchtowers if you have it
    .target High Executor Derrington
    .isOnQuest 5098
step
    .goto Tirisfal Glades,83.13,68.94
    >>Talk to |cRXP_FRIENDLY_High Executor Derrington|r
    .accept 105 >>Accept Alas, Andorhal
    .target High Executor Derrington
    *Only if you have done All Along the Watchtowers (5098, in the 50-55 guide)
    .isQuestTurnedIn 5098
step
    .goto Western Plaguelands,42.02,14.79
    >>Talk to |cRXP_FRIENDLY_Highlord Taelan Fordring|r
    .turnin 5862 >>Turn in Scarlet Subterfuge
    .target Highlord Taelan Fordring
    .isOnQuest 5862
step
    .goto Western Plaguelands,42.02,14.79
    >>Talk to |cRXP_FRIENDLY_Highlord Taelan Fordring|r
    .accept 5944 >>Accept In Dreams
    .target Highlord Taelan Fordring
    .isQuestTurnedIn 5862
step
    .goto Western Plaguelands,53.86,24.32
    >>Redemption? (In Dreams)
    .complete 5944,1
    .isOnQuest 5944
step
    .goto Western Plaguelands,53.95,24.45
    >>Talk to |cRXP_FRIENDLY_Lord Tirion Fordring|r
    .turnin 5944 >>Turn in In Dreams
    .target Lord Tirion Fordring
    .isOnQuest 5944
step
    .goto Western Plaguelands,38.20,54.60
    >>Click |cRXP_PICK_Book|r
    .accept 84395 >>Accept Undead Potatoes
step
    .goto Western Plaguelands,38.20,54.60
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Undead Potatoes|r (Undead Potatoes)
    *Undead Potatoes: keep it, you turn it in when you go to Oran Snakewrithe in Undercity
    .complete 84395,1
step
    .goto Western Plaguelands,39.37,66.78
    >>Talk to |cRXP_FRIENDLY_Jeziba|r
    .turnin -5162,1 >>Turn in Wrath of the Blue Flight if you have it
    .target Jeziba
    .isOnQuest 5162
step
    .goto Western Plaguelands,39.37,66.78
    >>Talk to |cRXP_FRIENDLY_Jeziba|r
    .accept 5164 >>Accept Catalogue of the Wayward
    .target Jeziba
    *Catalogue of the Wayward: needed for quests in Blackrock Spire
    *Only if you have done Wrath of the Blue Flight (5162, starts in Winterspring)
    .isQuestTurnedIn 5162
step
    .goto Western Plaguelands,39.35,66.60
    >>Click |cRXP_PICK_Catalogue of the Wayward|r
    .turnin 5164 >>Turn in Catalogue of the Wayward
    .isOnQuest 5164
step
    .goto Western Plaguelands,39.35,66.60
    >>Click |cRXP_PICK_Catalogue of the Wayward|r
    .accept 5166 >>Accept Breastplate of the Chromatic Flight
    *Breastplate of the Chromatic Flight: done inside Blackrock Spire. Pick it up now, finish it with a group
    .isQuestTurnedIn 5164
step
    .goto Western Plaguelands,39.35,66.60
    >>Click |cRXP_PICK_Catalogue of the Wayward|r
    .accept 5167 >>Accept Legplates of the Chromatic Defier
    *Legplates of the Chromatic Defier: done inside Blackrock Spire. Pick it up now, finish it with a group
    .isQuestTurnedIn 5164
step
    .goto Western Plaguelands,45.27,69.21
    >>Open |cRXP_PICK_Araj's Phylactery|r. Loot |cRXP_LOOT_Araj's Scarab|r (Araj's Scarab)
    *Araj's Scarab: keep it, you turn it in when you go to Apothecary Dithers in Tirisfal Glades
    .complete 5804,1
    .isOnQuest 5804
step
    .goto Western Plaguelands,45.27,69.21
    >>Open |cRXP_PICK_Araj's Phylactery|r. Loot |cRXP_LOOT_Araj's Phylactery Shard|r (Alas, Andorhal)
    *Alas, Andorhal: keep it, you turn it in when you go to High Executor Derrington in Tirisfal Glades
    .complete 105,1
    .isOnQuest 105
step
    .goto Western Plaguelands,69.41,72.84
    >>Click |cRXP_PICK_Book|r
    .accept 84402 >>Accept Necromancy 101
step
    .goto Western Plaguelands,69.41,72.84
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Necromancy 101|r (Necromancy 101)
    *Necromancy 101: keep it, you turn it in when you go to Oran Snakewrithe in Undercity
    .complete 84402,1
step
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r
    .turnin 5461 >>Turn in The Human, Ras Frostwhisper
    .target Magistrate Marduke
    .isOnQuest 5461
step
    .goto Western Plaguelands,70.57,74.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Marduke|r
    .accept 5462 >>Accept The Dying, Ras Frostwhisper
    .target Magistrate Marduke
    *The Dying, Ras Frostwhisper: keep it, you turn it in when you go to Leonid Barthalomew the Revered in Eastern Plaguelands
    *The Dying, Ras Frostwhisper: needed for quests in Scholomance, Stratholme
    .isQuestTurnedIn 5461
]])
