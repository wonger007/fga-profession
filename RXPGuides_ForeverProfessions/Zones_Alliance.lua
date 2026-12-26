-- Auto-generated from guides/alliance/zones/*.txt by scripts/build_plugin.py
-- Do not edit directly; edit the .txt sources and re-run scripts/build_plugin.py.

if UnitFactionGroup("player") ~= "Alliance" then return end
if not RXPGuides or not RXPGuides.RegisterGuide then return end

-- Source: guides/alliance/zones/01_12_Teldrassil.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 1-10
<< Alliance
#name 01-12 Teldrassil (A)
#displayname 1-12 Teldrassil
#next 09-21 Darkshore (A)

step
    .goto Teldrassil,59.92,42.47
    >>Talk to |cRXP_FRIENDLY_Melithar Staghelm|r
    .accept 458 >>Accept The Woodland Protector
    .target Melithar Staghelm
step
    .goto Teldrassil,58.69,44.27
    >>Talk to |cRXP_FRIENDLY_Conservator Ilthalaine|r
    .accept 456 >>Accept The Balance of Nature
    .target Conservator Ilthalaine
step
    .goto Teldrassil,57.83,45.21
    >>Talk to |cRXP_FRIENDLY_Tarindrella|r
    .turnin 458 >>Turn in The Woodland Protector
    .accept 459 >>Accept The Woodland Protector
    .accept 97977 >>Accept Nature's Call
    .target Tarindrella
step
    .goto Teldrassil,54.52,43.73
    >>Open |cRXP_PICK_Gnarlpine Totem|r. Loot |cRXP_LOOT_Gnarlpine Totem|r (Nature's Call)
    >>Kill |cRXP_ENEMY_Grellkin|r or |cRXP_ENEMY_Grell|r. Loot |cRXP_LOOT_Fel Moss|r (The Woodland Protector)
    .complete 97977,1
    .complete 459,1
    .mob Grellkin
    .mob Grell
step
    .goto Teldrassil,56.68,44.25
    >>Kill |cRXP_ENEMY_Young Thistle Boar|r (The Balance of Nature)
    .complete 456,2
    .mob Young Thistle Boar
step
    .goto Teldrassil,57.83,45.21
    >>Talk to |cRXP_FRIENDLY_Tarindrella|r
    .turnin 97977 >>Turn in Nature's Call
    .turnin 459 >>Turn in The Woodland Protector
    .target Tarindrella
step
    .goto Teldrassil,62.02,42.89
    >>Kill |cRXP_ENEMY_Young Nightsaber|r (The Balance of Nature)
    .complete 456,1
    .mob Young Nightsaber
step
    .goto Teldrassil,58.69,44.27
    >>Talk to |cRXP_FRIENDLY_Conservator Ilthalaine|r
    .turnin 456 >>Turn in The Balance of Nature
    .accept 457 >>Accept The Balance of Nature
    .target Conservator Ilthalaine
step
    .goto Teldrassil,62.04,36.87
    >>Kill |cRXP_ENEMY_Mangy Nightsaber|r (The Balance of Nature)
    .complete 457,1
    .mob Mangy Nightsaber
step
    .goto Teldrassil,58.24,34.84
    >>Kill |cRXP_ENEMY_Thistle Boar|r (The Balance of Nature)
    .complete 457,2
    .mob Thistle Boar
step
    .goto Teldrassil,58.69,44.27
    >>Talk to |cRXP_FRIENDLY_Conservator Ilthalaine|r
    .turnin 457 >>Turn in The Balance of Nature
    .target Conservator Ilthalaine
step
    .goto Teldrassil,60.90,41.96,0
    >>|cRXP_WARN_The next quests are for level 2 and up. If you're lower, do another zone of your level first|r
    .xp 2
step
    .goto Teldrassil,60.90,41.96
    >>Talk to |cRXP_FRIENDLY_Dirania Silvershine|r
    .accept 4495 >>Accept A Good Friend
    .target Dirania Silvershine
step
    .goto Teldrassil,57.81,41.65
    >>Talk to |cRXP_FRIENDLY_Gilshalan Windwalker|r
    .accept 916 >>Accept Webwood Venom (level 3)
    .target Gilshalan Windwalker
step
    .goto Teldrassil,54.59,32.99
    >>Talk to |cRXP_FRIENDLY_Iverron|r
    .turnin 4495 >>Turn in A Good Friend
    .accept 3519 >>Accept A Friend in Need
    .target Iverron
step
    .goto Teldrassil,56.65,26.31
    >>Kill |cRXP_ENEMY_Githyiss the Vile|r until you get |cRXP_LOOT_Fang of Githyiss|r, then use it to start the quest
    .mob Githyiss the Vile
    .collect 277190,1,97236
    .use 277190
    .accept 97236 >>Accept Fang of Githyiss
step
    .goto Teldrassil,56.89,28.20
    >>Kill |cRXP_ENEMY_Webwood Spider|r. Loot |cRXP_LOOT_Webwood Venom Sac|r (Webwood Venom)
    .complete 916,1
    .mob Webwood Spider
step
    .goto Teldrassil,60.90,41.96
    >>Talk to |cRXP_FRIENDLY_Dirania Silvershine|r
    .turnin 3519 >>Turn in A Friend in Need
    .accept 3521 >>Accept Iverron's Antidote
    .target Dirania Silvershine
step
    .goto Teldrassil,57.81,41.65
    >>Talk to |cRXP_FRIENDLY_Gilshalan Windwalker|r
    .turnin 916 >>Turn in Webwood Venom
    .turnin 97236 >>Turn in Fang of Githyiss
    .accept 917 >>Accept Webwood Egg
    .target Gilshalan Windwalker
step
    .goto Teldrassil,54.39,39.74
    >>Open |cRXP_PICK_Hyacinth Mushroom|r. Loot |cRXP_LOOT_Hyacinth Mushroom|r (Iverron's Antidote)
    .complete 3521,1
step
    .goto Teldrassil,56.80,26.46
    >>Open |cRXP_PICK_Webwood Eggs|r. Loot |cRXP_LOOT_Webwood Egg|r (Webwood Egg)
    >>Kill |cRXP_ENEMY_Webwood Spider|r. Loot |cRXP_LOOT_Webwood Ichor|r (Iverron's Antidote)
    .complete 917,1
    .complete 3521,3
    .mob Webwood Spider
step
    .goto Teldrassil,57.73,37.53
    >>Open |cRXP_PICK_Moonpetal Lily|r. Loot |cRXP_LOOT_Moonpetal Lily|r (Iverron's Antidote)
    .complete 3521,2
step
    .goto Teldrassil,57.81,41.65
    >>Talk to |cRXP_FRIENDLY_Gilshalan Windwalker|r
    .turnin 917 >>Turn in Webwood Egg
    .accept 920 >>Accept Tenaron's Summons
    .target Gilshalan Windwalker
step
    .goto Teldrassil,60.90,41.96
    >>Talk to |cRXP_FRIENDLY_Dirania Silvershine|r
    .turnin 3521 >>Turn in Iverron's Antidote
    .accept 3522 >>Accept Iverron's Antidote
    .target Dirania Silvershine
step
    .goto Teldrassil,59.06,39.45
    >>Talk to |cRXP_FRIENDLY_Tenaron Stormgrip|r
    .turnin 920 >>Turn in Tenaron's Summons
    .accept 921 >>Accept Crown of the Earth
    .target Tenaron Stormgrip
step
    .goto Teldrassil,54.59,32.99
    >>Talk to |cRXP_FRIENDLY_Iverron|r
    .turnin 3522 >>Turn in Iverron's Antidote
    .target Iverron
step
    .goto Teldrassil,59.95,33.05
    >>Open |cRXP_PICK_Shadowglen Moonwell|r. Loot |cRXP_LOOT_Filled Crystal Phial|r. You need |cRXP_LOOT_Crystal Phial|r for this, which the quest gives you (Crown of the Earth)
    .complete 921,1
    .use 5185
step
    .goto Teldrassil,59.06,39.45
    >>Talk to |cRXP_FRIENDLY_Tenaron Stormgrip|r
    .turnin 921 >>Turn in Crown of the Earth
    .accept 928 >>Accept Crown of the Earth
    .target Tenaron Stormgrip
step
    .goto Teldrassil,61.16,47.64
    >>Talk to |cRXP_FRIENDLY_Porthannius|r
    .accept 2159 >>Accept Dolanaar Delivery
    .target Porthannius
step
    .goto Teldrassil,55.57,56.95
    >>Talk to |cRXP_FRIENDLY_Tallonkai Swiftroot|r
    .accept 2438 >>Accept The Emerald Dreamcatcher
    .target Tallonkai Swiftroot
step
    .goto Teldrassil,55.62,59.79
    >>Talk to |cRXP_FRIENDLY_Innkeeper Keldamyr|r
    .turnin 2159 >>Turn in Dolanaar Delivery
    .target Innkeeper Keldamyr
step
    .goto Teldrassil,56.14,61.71
    >>Talk to |cRXP_FRIENDLY_Corithras Moonrage|r
    .turnin 928 >>Turn in Crown of the Earth
    .accept 929 >>Accept Crown of the Earth
    .target Corithras Moonrage
step
    .goto Teldrassil,68.02,59.65
    >>Open |cRXP_PICK_Tallonkai's Dresser|r. Loot |cRXP_LOOT_Emerald Dreamcatcher|r (The Emerald Dreamcatcher)
    .complete 2438,1
step
    .goto Teldrassil,63.38,58.09
    >>Open |cRXP_PICK_Starbreeze Village Moonwell|r. Loot |cRXP_LOOT_Filled Jade Phial|r. You need |cRXP_LOOT_Jade Phial|r for this, which the quest gives you (Crown of the Earth)
    .complete 929,1
    .use 5619
step
    .goto Teldrassil,55.57,56.95
    >>Talk to |cRXP_FRIENDLY_Tallonkai Swiftroot|r
    .turnin 2438 >>Turn in The Emerald Dreamcatcher
    .target Tallonkai Swiftroot
step
    .goto Teldrassil,56.14,61.71
    >>Talk to |cRXP_FRIENDLY_Corithras Moonrage|r
    .turnin 929 >>Turn in Crown of the Earth
    .target Corithras Moonrage
step
    .goto Teldrassil,56.14,61.71,0
    >>|cRXP_WARN_The next quests are for level 4 and up. If you're lower, do another zone of your level first|r
    .xp 4
step
    .goto Teldrassil,56.14,61.71
    >>Talk to |cRXP_FRIENDLY_Corithras Moonrage|r
    .accept 933 >>Accept Crown of the Earth
    .target Corithras Moonrage
step
    .goto Teldrassil,56.00,59.52
    >>Talk to |cRXP_FRIENDLY_Sentinel Kyra Starsong|r
    .accept 99046 >>Accept The Lost Runner
    .target Sentinel Kyra Starsong
step
    .goto Teldrassil,56.08,57.72
    >>Talk to |cRXP_FRIENDLY_Syral Bladeleaf|r
    .accept 997 >>Accept Denalan's Earth
    .target Syral Bladeleaf
step
    .goto Teldrassil,55.96,57.27
    >>Talk to |cRXP_FRIENDLY_Athridas Bearmantle|r
    .accept 475 >>Accept A Troubling Breeze
    .target Athridas Bearmantle
step
    .goto Teldrassil,55.57,56.95
    >>Talk to |cRXP_FRIENDLY_Tallonkai Swiftroot|r
    .accept 2459 >>Accept Ferocitas the Dream Eater
    .accept 932 >>Accept Twisted Hatred
    .target Tallonkai Swiftroot
step
    .goto Teldrassil,60.35,56.16
    >>Talk to |cRXP_FRIENDLY_Zenn Foulhoof|r
    .accept 488 >>Accept Zenn's Bidding
    .target Zenn Foulhoof
step
    .goto Teldrassil,69.37,53.41
    >>Kill |cRXP_ENEMY_Ferocitas the Dream Eater|r. Loot |cRXP_LOOT_Tallonkai's Jewel|r (Ferocitas the Dream Eater)
    +Ferocitas the Dream Eater: part 2 done
    .mob Ferocitas the Dream Eater
step
    .goto Teldrassil,67.40,55.41
    >>Kill |cRXP_ENEMY_Gnarlpine Mystic|r (Ferocitas the Dream Eater)
    .complete 2459,1
    .complete 2459,2
    .mob Gnarlpine Mystic
step
    .goto Teldrassil,66.26,58.52
    >>Talk to |cRXP_FRIENDLY_Gaerolas Talvethren|r
    .turnin 475 >>Turn in A Troubling Breeze
    .accept 476 >>Accept Gnarlpine Corruption
    .target Gaerolas Talvethren
step
    .goto Teldrassil,60.90,68.49
    >>Talk to |cRXP_FRIENDLY_Denalan|r
    .turnin 997 >>Turn in Denalan's Earth
    .accept 918 >>Accept Timberling Seeds
    .accept 919 >>Accept Timberling Sprouts
    .target Denalan
step
    .goto Teldrassil,55.96,57.27
    >>Talk to |cRXP_FRIENDLY_Athridas Bearmantle|r
    .turnin 476 >>Turn in Gnarlpine Corruption
    .accept 483 >>Accept The Relics of Wakening
    .target Athridas Bearmantle
step
    .goto Teldrassil,55.51,57.15
    >>Talk to |cRXP_FRIENDLY_Aldia|r
    .accept 87288 >>Accept Soft Saber Pelts
    .target Aldia
step
    .goto Teldrassil,52.91,57.20
    >>Talk to |cRXP_FRIENDLY_Moon Priestess Amara|r
    .accept 487 >>Accept The Road to Darnassus (level 5)
    .target Moon Priestess Amara
step
    .goto Teldrassil,52.21,59.33
    >>Kill |cRXP_ENEMY_Strigid Owl|r. Loot |cRXP_LOOT_Strigid Owl Feather|r (Zenn's Bidding)
    >>Kill |cRXP_ENEMY_Nightsaber|r. Loot |cRXP_LOOT_Nightsaber Fang|r (Zenn's Bidding)
    >>Kill |cRXP_ENEMY_Nightsaber|r. Loot |cRXP_LOOT_Soft Nightsaber Pelt|r (Soft Saber Pelts)
    .complete 488,2
    .complete 488,1
    .complete 87288,1
    .mob Strigid Owl
    .mob Nightsaber
step
    .goto Teldrassil,44.94,61.59
    >>Talk to |cRXP_FRIENDLY_Oben Rageclaw|r
    .accept 2541 >>Accept The Sleeping Druid
    .target Oben Rageclaw
step
    .goto Teldrassil,44.70,62.44
    >>Open |cRXP_PICK_Chest of the Sky|r. Loot |cRXP_LOOT_Sapphire of Sky|r (The Relics of Wakening)
    .complete 483,3
step
    .goto Teldrassil,42.41,67.07
    >>Open |cRXP_PICK_Pools of Arlithrien Moonwell|r. Loot |cRXP_LOOT_Filled Tourmaline Phial|r. You need |cRXP_LOOT_Tourmaline Phial|r for this, which the quest gives you (Crown of the Earth)
    .complete 933,1
    .use 5621
step
    .goto Teldrassil,43.70,61.22
    >>Open |cRXP_PICK_Chest of the Black Feather|r. Loot |cRXP_LOOT_Black Feather Quill|r (The Relics of Wakening)
    >>Kill |cRXP_ENEMY_Gnarlpine Shaman|r. Loot |cRXP_LOOT_Shaman Voodoo Charm|r (The Sleeping Druid)
    >>Open |cRXP_PICK_Chest of Nesting|r. Loot |cRXP_LOOT_Rune of Nesting|r (The Relics of Wakening)
    .complete 483,2
    .complete 2541,1
    .complete 483,4
    .mob Gnarlpine Shaman
step
    .goto Teldrassil,44.94,61.59
    >>Talk to |cRXP_FRIENDLY_Oben Rageclaw|r
    .turnin 2541 >>Turn in The Sleeping Druid
    .target Oben Rageclaw
step
    .goto Teldrassil,45.65,57.44
    >>Open |cRXP_PICK_Chest of the Raven Claw|r. Loot |cRXP_LOOT_Raven Claw Talisman|r (The Relics of Wakening)
    .complete 483,1
step
    .goto Teldrassil,40.46,50.73
    >>Talk to |cRXP_FRIENDLY_Sentinel Shayla Nightbreeze|r
    .accept 490 >>Accept Bounty: Gnarlpine Furbolg (level 5)
    .target Sentinel Shayla Nightbreeze
step
    .goto Teldrassil,46.47,53.42
    >>Kill |cRXP_ENEMY_Gnarlpine Ambusher|r (The Road to Darnassus)
    >>Kill |cRXP_ENEMY_Gnarlpine Defender|r, |cRXP_ENEMY_Gnarlpine Shaman|r or |cRXP_ENEMY_Gnarlpine Augur|r. Loot |cRXP_LOOT_Gnarlpine Fang|r (Bounty: Gnarlpine Furbolg)
    .complete 487,1
    .complete 490,1
    .mob Gnarlpine Ambusher
    .mob Gnarlpine Defender
    .mob Gnarlpine Shaman
    .mob Gnarlpine Augur
step
    .goto Teldrassil,40.46,50.73
    >>Talk to |cRXP_FRIENDLY_Sentinel Shayla Nightbreeze|r
    .turnin 490 >>Turn in Bounty: Gnarlpine Furbolg
    .target Sentinel Shayla Nightbreeze
step
    .goto Teldrassil,37.54,36.81
    >>Talk to |cRXP_FRIENDLY_Sentinel Eralya Leafshadow|r
    .turnin 99046 >>Turn in The Lost Runner
    .accept 99047 >>Accept Not Dead Yet
    .target Sentinel Eralya Leafshadow
step
    .goto Teldrassil,42.48,38.68
    >>Kill |cRXP_ENEMY_Timberling Trampler|r, |cRXP_ENEMY_Timberling Mire Beast|r or |cRXP_ENEMY_Blackmoss the Fetid|r. Loot |cRXP_LOOT_Timberling Seed|r (Timberling Seeds)
    .complete 918,1
    .mob Timberling Trampler
    .mob Timberling Mire Beast
    .mob Blackmoss the Fetid
step
    .goto Teldrassil,49.71,44.59
    >>Kill |cRXP_ENEMY_Befouled Webwood|r, |cRXP_ENEMY_Webwood Silkspinner|r or |cRXP_ENEMY_Webwood Lurker|r. Loot |cRXP_LOOT_Webwood Spider Silk|r (Zenn's Bidding)
    .complete 488,3
    .mob Befouled Webwood
    .mob Webwood Silkspinner
    .mob Webwood Lurker
step
    .goto Teldrassil,51.31,50.19
    >>Kill |cRXP_ENEMY_Lord Melenas|r. Loot |cRXP_LOOT_Melenas' Head|r (Twisted Hatred)
    .complete 932,1
    .mob Lord Melenas
step
    .goto Teldrassil,52.91,57.20
    >>Talk to |cRXP_FRIENDLY_Moon Priestess Amara|r
    .turnin 487 >>Turn in The Road to Darnassus
    .target Moon Priestess Amara
step
    .goto Teldrassil,55.29,56.82
    >>Talk to |cRXP_FRIENDLY_Byancie|r
    .turnin 99047 >>Turn in Not Dead Yet
    .target Byancie
step
    .goto Teldrassil,55.51,57.15
    >>Talk to |cRXP_FRIENDLY_Aldia|r
    .turnin 87288 >>Turn in Soft Saber Pelts
    .target Aldia
step
    .goto Teldrassil,55.57,56.95
    >>Talk to |cRXP_FRIENDLY_Tallonkai Swiftroot|r
    .turnin 2459 >>Turn in Ferocitas the Dream Eater
    .turnin 932 >>Turn in Twisted Hatred
    .target Tallonkai Swiftroot
step
    .goto Teldrassil,60.35,56.16
    >>Talk to |cRXP_FRIENDLY_Zenn Foulhoof|r
    .turnin 488 >>Turn in Zenn's Bidding
    .target Zenn Foulhoof
step
    .goto Teldrassil,56.00,59.52
    >>Talk to |cRXP_FRIENDLY_Sentinel Kyra Starsong|r
    .accept 489 >>Accept Seek Redemption!
    .target Sentinel Kyra Starsong
step
    .goto Teldrassil,56.14,61.71
    >>Talk to |cRXP_FRIENDLY_Corithras Moonrage|r
    .turnin 933 >>Turn in Crown of the Earth
    .target Corithras Moonrage
step
    .goto Teldrassil,60.06,69.73
    >>Open |cRXP_PICK_Timberling Sprout|r. Loot |cRXP_LOOT_Timberling Sprout|r (Timberling Sprouts)
    .complete 919,1
step
    .goto Teldrassil,60.90,68.49
    >>Talk to |cRXP_FRIENDLY_Denalan|r
    .turnin 919 >>Turn in Timberling Sprouts
    .turnin 918 >>Turn in Timberling Seeds
    .accept 922 >>Accept Rellian Greenspyre
    .target Denalan
step
    .goto Teldrassil,59.04,62.23
    >>Open |cRXP_PICK_Fel Cone|r. Loot |cRXP_LOOT_Fel Cone|r (Seek Redemption!)
    .complete 489,1
step
    .goto Teldrassil,60.35,56.16
    >>Talk to |cRXP_FRIENDLY_Zenn Foulhoof|r
    .turnin 489 >>Turn in Seek Redemption!
    .target Zenn Foulhoof
step
    .goto Teldrassil,55.96,57.27
    >>Talk to |cRXP_FRIENDLY_Athridas Bearmantle|r
    .turnin 483 >>Turn in The Relics of Wakening
    .target Athridas Bearmantle
step
    .goto Teldrassil,55.96,57.27,0
    >>|cRXP_WARN_The next quests are for level 7 and up. If you're lower, do another zone of your level first|r
    .xp 7
step
    .goto Teldrassil,55.96,57.27
    >>Talk to |cRXP_FRIENDLY_Athridas Bearmantle|r
    .accept 486 >>Accept Ursal the Mauler
    .target Athridas Bearmantle
step
    .goto Teldrassil,55.57,56.95
    >>Talk to |cRXP_FRIENDLY_Tallonkai Swiftroot|r
    .accept 98403 >>Accept Twisted Hatred
    .target Tallonkai Swiftroot
step
    .goto Teldrassil,55.29,56.82
    >>Talk to |cRXP_FRIENDLY_Byancie|r
    .accept 99050 >>Accept The Great Tree Provides
    .target Byancie
step
    .goto Teldrassil,55.27,57.15
    >>Buy |cRXP_LOOT_Empty Vial|r from |cRXP_FRIENDLY_Narret Shadowgrove|r (The Great Tree Provides)
    .complete 99050,2
    .target Narret Shadowgrove
step
    .goto Teldrassil,54.90,68.89
    >>Kill |cRXP_ENEMY_Lasher Sproutling|r or |cRXP_ENEMY_Wrathvine|r. Loot |cRXP_LOOT_Dewy Lasher Frond|r (The Great Tree Provides)
    .complete 99050,1
    .mob Lasher Sproutling
    .mob Wrathvine
step
    .goto Teldrassil,56.14,61.71
    >>Talk to |cRXP_FRIENDLY_Corithras Moonrage|r
    .accept 7383 >>Accept Crown of the Earth
    .target Corithras Moonrage
step
    .goto Teldrassil,55.38,57.20
    >>Buy |cRXP_LOOT_Refreshing Spring Water|r from |cRXP_FRIENDLY_Aldia|r, |cRXP_FRIENDLY_Danlyia|r or |cRXP_FRIENDLY_Innkeeper Keldamyr|r (The Great Tree Provides)
    .complete 99050,3
    .target Aldia
    .target Danlyia
    .target Innkeeper Keldamyr
step
    .goto Teldrassil,55.29,56.82
    >>Talk to |cRXP_FRIENDLY_Byancie|r
    .turnin 99050 >>Turn in The Great Tree Provides
    .accept 99073 >>Accept Easing Suffering
    .target Byancie
step
    .goto Teldrassil,44.94,61.59
    >>Talk to |cRXP_FRIENDLY_Oben Rageclaw|r
    .accept 2561 >>Accept Druid of the Claw
    .target Oben Rageclaw
step
    .goto Teldrassil,45.53,58.58
    >>Kill |cRXP_ENEMY_Rageclaw|r. You need |cRXP_LOOT_Voodoo Charm|r for this, which the quest gives you (Druid of the Claw)
    .complete 2561,1
    .use 8149
    .mob Rageclaw
step
    .goto Teldrassil,44.94,61.59
    >>Talk to |cRXP_FRIENDLY_Oben Rageclaw|r
    .turnin 2561 >>Turn in Druid of the Claw
    .target Oben Rageclaw
step
    .goto Teldrassil,44.68,58.91
    >>Talk to |cRXP_FRIENDLY_Sentinel Lynessa Duskblossom|r
    .accept 99053 >>Accept Escaping Ban'ethil
    .target Sentinel Lynessa Duskblossom
step
    .goto Teldrassil,43.08,51.65
    >>Escort Lynessa Duskblossom out of Ban'ethil (Escaping Ban'ethil)
    .complete 99053,1
step
    .goto Teldrassil,42.61,76.19
    >>Click |cRXP_PICK_Strange Fruited Plant|r
    .accept 930 >>Accept The Glowing Fruit
step
    .goto Teldrassil,38.83,79.81
    >>Kill |cRXP_ENEMY_Ursal the Mauler|r (Ursal the Mauler)
    .complete 486,1
    .mob Ursal the Mauler
step
    .goto Darnassus,36.65,85.93
    >>Talk to |cRXP_FRIENDLY_Priestess A'moora|r
    .accept 2518 >>Accept Tears of the Moon
    .target Priestess A'moora
step
    .goto Darnassus,38.18,21.64
    >>Talk to |cRXP_FRIENDLY_Rellian Greenspyre|r
    .turnin 922 >>Turn in Rellian Greenspyre
    .accept 923 >>Accept Tumors
    .target Rellian Greenspyre
step
    .goto Teldrassil,37.54,36.81
    >>Talk to |cRXP_FRIENDLY_Sentinel Eralya Leafshadow|r
    .turnin 99073 >>Turn in Easing Suffering
    .target Sentinel Eralya Leafshadow
step
    .goto Teldrassil,38.32,34.36
    >>Talk to |cRXP_FRIENDLY_Sentinel Arynia Cloudsbreak|r
    .accept 937 >>Accept The Enchanted Glade
    .target Sentinel Arynia Cloudsbreak
step
    .goto Teldrassil,38.44,34.06
    >>Open |cRXP_PICK_Oracle Glade Moonwell|r. Loot |cRXP_LOOT_Filled Amethyst Phial|r. You need |cRXP_LOOT_Amethyst Phial|r for this, which the quest gives you (Crown of the Earth)
    .complete 7383,1
    .use 18152
step
    .goto Teldrassil,43.86,28.94
    >>Kill |cRXP_ENEMY_Elder Timberling|r or |cRXP_ENEMY_Timberling Mire Beast|r. Loot |cRXP_LOOT_Mossy Tumor|r (Tumors)
    .complete 923,1
    .mob Elder Timberling
    .mob Timberling Mire Beast
step
    .goto Teldrassil,42.81,28.39
    >>Kill |cRXP_ENEMY_Blackmoss the Fetid|r until you get |cRXP_LOOT_Moss-twined Heart|r, then use it to start the quest
    .mob Blackmoss the Fetid
    .collect 5179,1,927
    .use 5179
    .accept 927 >>Accept The Moss-twined Heart
step
    .goto Teldrassil,41.00,25.60
    >>Kill |cRXP_ENEMY_Lady Sathrah|r. Loot |cRXP_LOOT_Silvery Spinnerets|r (Tears of the Moon)
    .complete 2518,1
    .mob Lady Sathrah
step
    .goto Teldrassil,34.33,34.08
    >>Kill |cRXP_ENEMY_Bloodfeather Rogue|r, |cRXP_ENEMY_Bloodfeather Matriarch|r or |cRXP_ENEMY_Bloodfeather Wind Witch|r. Loot |cRXP_LOOT_Bloodfeather Belt|r (The Enchanted Glade)
    .complete 937,1
    .mob Bloodfeather Rogue
    .mob Bloodfeather Matriarch
    .mob Bloodfeather Wind Witch
step
    .goto Teldrassil,38.32,34.36
    >>Talk to |cRXP_FRIENDLY_Sentinel Arynia Cloudsbreak|r
    .turnin 937 >>Turn in The Enchanted Glade
    .accept 98392 >>Accept Darkness in the Glade
    .target Sentinel Arynia Cloudsbreak
step
    .goto Teldrassil,35.05,39.29
    >>Kill |cRXP_ENEMY_Hatescreech|r. Loot |cRXP_LOOT_Hatescreech's Amulet|r (Darkness in the Glade)
    .complete 98392,1
    .mob Hatescreech
step
    .goto Darnassus,38.18,21.64
    >>Talk to |cRXP_FRIENDLY_Rellian Greenspyre|r
    .turnin 923 >>Turn in Tumors
    .target Rellian Greenspyre
step
    .goto Teldrassil,33.18,36.13
    >>Kill |cRXP_ENEMY_Windmistress Gaedress|r. Loot |cRXP_LOOT_Windmistress Gaedress' Amulet|r (Darkness in the Glade)
    .complete 98392,2
    .mob Windmistress Gaedress
step
    .goto Teldrassil,34.61,28.76
    >>Click |cRXP_PICK_Strange Fronded Plant|r
    .accept 931 >>Accept The Shimmering Frond
step
    .goto Teldrassil,34.22,27.94
    >>Kill |cRXP_ENEMY_Witchmother Arysa|r. Loot |cRXP_LOOT_Witchmother Arysa's Amulet|r (Darkness in the Glade)
    .complete 98392,3
    .mob Witchmother Arysa
step
    .goto Teldrassil,31.54,31.61
    >>Talk to |cRXP_FRIENDLY_Mist|r
    .accept 938 >>Accept Mist
    .target Mist
step
    .goto Teldrassil,38.33,34.39
    >>Lead Mist safely to Sentinel Arynia Cloudsbreak (Mist)
    .complete 938,1
step
    .goto Teldrassil,38.32,34.36
    >>Talk to |cRXP_FRIENDLY_Sentinel Arynia Cloudsbreak|r
    .turnin 938 >>Turn in Mist
    .turnin 98392 >>Turn in Darkness in the Glade
    .accept 98398 >>Accept The Oracle Tree
    .target Sentinel Arynia Cloudsbreak
step
    .goto Teldrassil,36.97,34.04
    >>Click |cRXP_PICK_Oracle Tree Bark|r
    .turnin 98398 >>Turn in The Oracle Tree
    .accept 940 >>Accept Teldrassil
step
    .goto Teldrassil,49.71,44.59
    >>Kill |cRXP_ENEMY_Befouled Webwood|r (Twisted Hatred)
    >>Kill |cRXP_ENEMY_Xethorr the Wicked|r (elite, bring help). Loot |cRXP_LOOT_Mature Fel Moss|r (Twisted Hatred)
    .complete 98403,1
    .complete 98403,2
    .mob Befouled Webwood
    .mob Xethorr the Wicked
step
    .goto Teldrassil,55.57,56.95
    >>Talk to |cRXP_FRIENDLY_Tallonkai Swiftroot|r
    .turnin 98403 >>Turn in Twisted Hatred
    .target Tallonkai Swiftroot
step
    .goto Teldrassil,55.96,57.27
    >>Talk to |cRXP_FRIENDLY_Athridas Bearmantle|r
    .turnin 486 >>Turn in Ursal the Mauler
    .target Athridas Bearmantle
step
    .goto Teldrassil,56.00,59.52
    >>Talk to |cRXP_FRIENDLY_Sentinel Kyra Starsong|r
    .turnin 99053 >>Turn in Escaping Ban'ethil
    .target Sentinel Kyra Starsong
step
    .goto Teldrassil,56.14,61.71
    >>Talk to |cRXP_FRIENDLY_Corithras Moonrage|r
    .turnin 7383 >>Turn in Crown of the Earth
    .accept 935 >>Accept Crown of the Earth
    .target Corithras Moonrage
step
    .goto Teldrassil,60.90,68.49
    >>Talk to |cRXP_FRIENDLY_Denalan|r
    .turnin 927 >>Turn in The Moss-twined Heart
    .turnin 930 >>Turn in The Glowing Fruit
    .turnin 931 >>Turn in The Shimmering Frond
    .turnin -2498,1 >>Turn in Return to Denalan if you have it
    .accept 941 >>Accept Planting the Heart (level 9)
    .target Denalan
step
    .goto Teldrassil,60.90,68.49
    >>Talk to |cRXP_FRIENDLY_Denalan|r
    .accept 2499 >>Accept Oakenscowl
    .target Denalan
    *Only if you have done Return to Denalan (2498, starts in Darnassus)
    .isQuestTurnedIn 2498
step
    .goto Teldrassil,60.75,68.56
    >>Click |cRXP_PICK_Sprouted Frond|r
    .accept 2399 >>Accept The Sprouted Fronds
    .turnin 2399 >>Turn in The Sprouted Fronds
step
    .goto Teldrassil,53.44,70.69
    >>Kill |cRXP_ENEMY_Oakenscowl|r (elite, bring help). Loot |cRXP_LOOT_Gargantuan Tumor|r (Oakenscowl)
    .complete 2499,1
    .mob Oakenscowl
    .isOnQuest 2499
step
    .goto Teldrassil,60.77,68.63
    >>Click |cRXP_PICK_Denalan's Planter|r
    .turnin 941 >>Turn in Planting the Heart
step
    .goto Teldrassil,60.90,68.49
    >>Talk to |cRXP_FRIENDLY_Denalan|r
    .turnin 2499 >>Turn in Oakenscowl
    .target Denalan
    .isOnQuest 2499
step
    .goto Teldrassil,56.26,92.44,0
    >>|cRXP_WARN_The next quests are for level 10 and up. If you're lower, do another zone of your level first|r
    .xp 10
step << NightElf
    .goto Teldrassil,56.26,92.44
    >>Talk to |cRXP_FRIENDLY_Nessa Shadowsong|r
    .turnin -6344,1 >>Turn in Nessa Shadowsong if you have it << NightElf
    .turnin -6343,1 >>Turn in Return to Nessa if you have it << NightElf
    .accept 6341 >>Accept The Bounty of Teldrassil << NightElf
    .target Nessa Shadowsong
step << NightElf
    .goto Teldrassil,58.40,94.02
    >>Talk to |cRXP_FRIENDLY_Vesprystus|r
    .turnin 6341 >>Turn in The Bounty of Teldrassil << NightElf
    .accept 6342 >>Accept Flight to Auberdine << NightElf
    .target Vesprystus
    *Flight to Auberdine: keep it, you turn it in when you go to Laird in Darkshore
step
    .goto Darnassus,36.65,85.93
    >>Talk to |cRXP_FRIENDLY_Priestess A'moora|r
    .turnin 2518 >>Turn in Tears of the Moon
    .target Priestess A'moora
step
    .goto Darnassus,34.81,9.26
    >>Talk to |cRXP_FRIENDLY_Arch Druid Fandral Staghelm|r
    .turnin 940 >>Turn in Teldrassil
    .turnin 935 >>Turn in Crown of the Earth
    .target Arch Druid Fandral Staghelm
]])

-- Source: guides/alliance/zones/01_13_Zephras_Isle.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 1-10
<< Alliance
#name 01-13 Zephras Isle (A)
#displayname 1-13 Zephras Isle
#next 09-22 Westfall (A)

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
    .goto 2521,43.44,24.79,0
    >>|cRXP_WARN_The next quests are for level 2 and up. If you're lower, do another zone of your level first|r
    .xp 2
step
    .goto 2521,43.44,24.79
    >>Talk to |cRXP_FRIENDLY_Elatrell Featherlight|r
    .accept 92463 >>Accept The Cirrusfly Queen
    .target Elatrell Featherlight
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
step << Skyborne
    .goto 2521,43.33,24.92
    >>Talk to |cRXP_FRIENDLY_Falorne Fallwind|r
    .accept 92597 >>Accept Reading the Leylines << Skyborne
    .target Falorne Fallwind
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
    .goto 2521,46.29,17.87
    >>Go to |cRXP_PICK_Ley Line|r and do what the quest asks (Reading the Leylines)
    .complete 92597,1
step << Skyborne
    .goto 2521,43.68,24.10
    >>Talk to |cRXP_FRIENDLY_Myriaal Mistwake|r
    .accept 92474 >>Accept Falling With Style << Skyborne
    .target Myriaal Mistwake
step << Skyborne
    .goto 2521,43.33,24.92,0
    >>Do what the quest log asks (Falling With Style)
    .complete 92474,1
step << Skyborne
    .goto 2521,43.33,24.92
    >>Talk to |cRXP_FRIENDLY_Falorne Fallwind|r
    .turnin 92597 >>Turn in Reading the Leylines << Skyborne
    .target Falorne Fallwind
step
    .goto 2521,42.05,23.49
    >>Talk to |cRXP_FRIENDLY_Rorian the Dayseeker|r
    .turnin 92469 >>Turn in Return to Rorian
    .turnin 92474 >>Turn in Falling With Style << Skyborne
    .target Rorian the Dayseeker
step
    .goto 2521,42.05,23.49,0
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
    .accept 93461 >>Accept Welcome to Shen'dar Village
    .target Constable Aonda
step
    .goto 2521,44.98,46.36
    >>Talk to |cRXP_FRIENDLY_Rathiril Sunlance|r
    .accept 92596 >>Accept The High Order
    .target Rathiril Sunlance
step
    .goto 2521,44.98,46.36
    >>Talk to |cRXP_FRIENDLY_Rathiril Sunlance|r again (The High Order)
    .complete 92596,1
    .target Rathiril Sunlance
step
    .goto 2521,44.98,46.36
    >>Talk to |cRXP_FRIENDLY_Rathiril Sunlance|r
    .turnin 92596 >>Turn in The High Order
    .accept 94413 >>Accept A Magical Affront
    .target Rathiril Sunlance
step
    .goto 2521,44.98,46.36
    >>Talk to |cRXP_FRIENDLY_Rathiril Sunlance|r or do what the quest asks there (Welcome to Shen'dar Village)
    .complete 93461,1
    .target Rathiril Sunlance
step
    .goto 2521,43.01,43.23
    >>Go to |cRXP_PICK_Coriella Calmbreeze|r and do what the quest asks (Welcome to Shen'dar Village)
    .complete 93461,2
    .target Coriella Calmbreeze
step
    .goto 2521,45.67,45.50
    >>Talk to |cRXP_FRIENDLY_Constable Aonda|r
    .turnin 93461 >>Turn in Welcome to Shen'dar Village
    .accept 92517 >>Accept The Criminal Element
    .target Constable Aonda
step
    .goto 2521,44.46,44.96
    >>Talk to |cRXP_FRIENDLY_Teeri Wellwind|r
    .accept 92516 >>Accept Hippogryph Harassment
    .accept 93319 >>Accept Pilfered Windstones
    .target Teeri Wellwind
step
    .goto 2521,43.85,43.84
    >>Talk to |cRXP_FRIENDLY_Zerril Softbreeze|r
    .accept 92553 >>Accept Restocking the Larders
    .target Zerril Softbreeze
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
    .goto 2521,48.82,37.33
    >>Kill |cRXP_ENEMY_Highlands Bandit|r or |cRXP_ENEMY_"Badwind" Bennic|r. Loot |cRXP_LOOT_Pilfered Windstone|r (Pilfered Windstones)
    >>Kill |cRXP_ENEMY_Highlands Bandit|r (The Criminal Element)
    .complete 93319,1
    .complete 92517,1
    .mob Highlands Bandit
    .mob "Badwind" Bennic
step
    .goto 2521,50.62,34.27
    >>Kill |cRXP_ENEMY_"Badwind" Bennic|r (The Criminal Element)
    .complete 92517,2
    .mob "Badwind" Bennic
step
    .goto 2521,42.54,40.08
    >>Kill |cRXP_ENEMY_Galestrider|r. Loot |cRXP_LOOT_Strider Meat|r (Restocking the Larders)
    .complete 92553,2
    .mob Galestrider
step
    .goto 2521,39.96,44.69
    >>Kill |cRXP_ENEMY_Prideclaw|r. Loot |cRXP_LOOT_Prideclaw Pelt|r (The Problem With Prideclaws)
    >>Kill |cRXP_ENEMY_Windshaper Novice Seer|r (A Magical Affront)
    .complete 92515,1
    .complete 94413,1
    .mob Prideclaw
    .mob Windshaper Novice Seer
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
    .goto 2521,43.85,43.84
    >>Talk to |cRXP_FRIENDLY_Zerril Softbreeze|r
    .turnin 92553 >>Turn in Restocking the Larders
    .target Zerril Softbreeze
step
    .goto 2521,44.46,44.96
    >>Talk to |cRXP_FRIENDLY_Teeri Wellwind|r
    .turnin 92516 >>Turn in Hippogryph Harassment
    .turnin 93319 >>Turn in Pilfered Windstones
    .target Teeri Wellwind
step
    .goto 2521,44.68,44.52
    >>Talk to |cRXP_FRIENDLY_Indari Sunseam|r
    .turnin 92515 >>Turn in The Problem With Prideclaws
    .target Indari Sunseam
step
    .goto 2521,44.88,44.18
    >>Talk to |cRXP_FRIENDLY_Taleen Shimmerthread|r
    .turnin 93951 >>Turn in A Little Beauty
    .target Taleen Shimmerthread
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
    .goto 2521,44.98,46.36
    >>Talk to |cRXP_FRIENDLY_Rathiril Sunlance|r
    .turnin 94413 >>Turn in A Magical Affront
    .target Rathiril Sunlance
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
step
    .goto 2521,45.67,45.50,0
    >>|cRXP_WARN_The next quests are for level 6 and up. If you're lower, do another zone of your level first|r
    .xp 6
step
    .goto 2521,45.67,45.50
    >>Talk to |cRXP_FRIENDLY_Constable Aonda|r
    .accept 92701 >>Accept To Valanaar
    .accept 93948 >>Accept Deliver the Signet
    .target Constable Aonda
step
    .goto 2521,43.38,45.81
    >>Click |cRXP_PICK_Bounty Available: Vulgara the Insatiable!|r
    .accept 93318 >>Accept WANTED: Vulgara the Insatiable
step
    .goto 2521,42.66,52.80
    >>Kill |cRXP_ENEMY_Vulgara the Insatiable|r (elite, bring help). Loot |cRXP_LOOT_Vulgara's Head|r (WANTED: Vulgara the Insatiable)
    .complete 93318,1
    .mob Vulgara the Insatiable
step
    .goto 2521,45.24,45.18
    >>Talk to |cRXP_FRIENDLY_Danarii Bellowveil|r
    .turnin 93318 >>Turn in WANTED: Vulgara the Insatiable
    .target Danarii Bellowveil
step
    .goto 2521,56.81,61.11
    >>Talk to |cRXP_FRIENDLY_Fendaal Windstone|r
    .accept 98512 >>Accept Al'Aketh Assassins
    .target Fendaal Windstone
step
    .goto 2521,55.54,60.22
    >>Kill |cRXP_ENEMY_Al'Aketh Assassin|r (Al'Aketh Assassins)
    .complete 98512,1
    .mob Al'Aketh Assassin
step
    .goto 2521,56.81,61.11
    >>Talk to |cRXP_FRIENDLY_Fendaal Windstone|r
    .turnin 98512 >>Turn in Al'Aketh Assassins
    .target Fendaal Windstone
step
    .goto 2521,65.96,74.31
    >>Talk to |cRXP_FRIENDLY_Ealaane Nimbuswalker|r
    .accept 94897 >>Accept The Fate of a Loved One (level 8)
    .accept 94896 >>Accept Aid For The Refugees (level 8)
    .target Ealaane Nimbuswalker
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .turnin 93948 >>Turn in Deliver the Signet
    .target Talaanis Shadowsong
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 92701 >>Turn in To Valanaar
    .accept 93949 >>Accept Bugged
    .accept 92699 >>Accept The Supreme Magister
    .target Valennia Stormfist
step
    .goto 2521,66.63,79.94
    >>Talk to |cRXP_FRIENDLY_Elaadrin Evengale|r
    .turnin 92699 >>Turn in The Supreme Magister
    .target Elaadrin Evengale
step
    .goto 2521,66.28,79.83
    >>Talk to |cRXP_FRIENDLY_Dondallion Whisperwind|r
    .accept 92727 >>Accept The Missing Scholar
    .target Dondallion Whisperwind
step
    .goto 2521,63.99,75.08
    >>Talk to |cRXP_FRIENDLY_Lotheluum Starbreeze|r
    .accept 94484 >>Accept Unnerving Silence (level 8)
    .target Lotheluum Starbreeze
step
    .goto 2521,61.98,75.82
    >>Go to |cRXP_PICK_Skyhopper|r and do what the quest asks (Bugged)
    .complete 93949,1
    .target Skyhopper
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
    .goto 2521,60.64,72.66
    >>Talk to |cRXP_FRIENDLY_Nyalah Brightfire|r
    .accept 93317 >>Accept Crab Season
    .target Nyalah Brightfire
step
    .goto 2521,53.33,72.14
    >>Click |cRXP_PICK_Bloodstained Satchel|r
    .turnin 92727 >>Turn in The Missing Scholar
    .accept 92849 >>Accept The Missing Scholar
step
    .goto 2521,52.08,69.40
    >>Go to |cRXP_PICK_Dusty Bedroll|r and do what the quest asks (The Missing Scholar)
    +The Missing Scholar: part 2 done
step
    .goto 2521,50.63,65.40
    >>Go to |cRXP_PICK_Fillion Flamebreeze|r and do what the quest asks (The Missing Scholar)
    .complete 92849,1
    .complete 92849,2
    .target Fillion Flamebreeze
step
    .goto 2521,52.09,69.39
    >>Talk to |cRXP_FRIENDLY_Fillion Flamebreeze|r
    .turnin 92849 >>Turn in The Missing Scholar
    .accept 92850 >>Accept The Missing Scholar
    .target Fillion Flamebreeze
step
    .goto 2521,52.16,65.80
    >>Kill |cRXP_ENEMY_Shriekling Matriarch|r. Loot |cRXP_LOOT_Shriekling Matriarch's Head|r (The Missing Scholar)
    .complete 92850,1
    .mob Shriekling Matriarch
step
    .goto 2521,51.99,58.21
    >>Kill |cRXP_ENEMY_Windsong Crawler|r. Loot |cRXP_LOOT_Windsong Crawler Meat|r (Crab Season)
    .complete 93317,1
    .mob Windsong Crawler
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
    .goto 2521,65.96,74.31
    >>Talk to |cRXP_FRIENDLY_Ealaane Nimbuswalker|r
    .turnin 94897 >>Turn in The Fate of a Loved One
    .turnin 94896 >>Turn in Aid For The Refugees
    .target Ealaane Nimbuswalker
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 93949 >>Turn in Bugged
    .target Valennia Stormfist
step
    .goto 2521,66.22,79.93
    >>Talk to |cRXP_FRIENDLY_Fillion Flamebreeze|r
    .turnin 92850 >>Turn in The Missing Scholar
    .accept 99260 >>Accept Fillion's Mission
    .target Fillion Flamebreeze
step
    .goto 2521,66.63,79.94
    >>Talk to |cRXP_FRIENDLY_Elaadrin Evengale|r
    .turnin 99260 >>Turn in Fillion's Mission
    .accept 92840 >>Accept Catching Wind
    .target Elaadrin Evengale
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
    .turnin 92683 >>Turn in Flutterfly Dust
    .turnin 92684 >>Turn in Ornery Ornery Galestriders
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
    .goto 2521,47.50,68.60
    >>Go to |cRXP_PICK_Windstone Formation|r and do what the quest asks (Catching Wind)
    .complete 92840,1
    .use 254584
step
    .goto 2521,60.64,72.66
    >>Talk to |cRXP_FRIENDLY_Nyalah Brightfire|r
    .turnin 93317 >>Turn in Crab Season
    .target Nyalah Brightfire
step
    .goto 2521,62.10,73.34
    >>Talk to |cRXP_FRIENDLY_Alvarion Windfield|r
    .turnin 92703 >>Turn in Deliver the News
    .target Alvarion Windfield
step
    .goto 2521,66.63,79.94
    >>Talk to |cRXP_FRIENDLY_Elaadrin Evengale|r
    .turnin 92840 >>Turn in Catching Wind
    .accept 92834 >>Accept Avenged Tenfold
    .target Elaadrin Evengale
step
    .goto 2521,65.49,67.52
    >>Kill |cRXP_ENEMY_Al'Aketh Pillager|r, |cRXP_ENEMY_Al'Aketh Preacher|r or |cRXP_ENEMY_Al'Aketh Brawler|r. Loot |cRXP_LOOT_Al'Aketh Windstone Charm|r (Avenged Tenfold)
    .complete 92834,1
    .mob Al'Aketh Pillager
    .mob Al'Aketh Preacher
    .mob Al'Aketh Brawler
step
    .goto 2521,66.63,79.94
    >>Talk to |cRXP_FRIENDLY_Elaadrin Evengale|r
    .turnin 92834 >>Turn in Avenged Tenfold
    .target Elaadrin Evengale
step
    .goto 2521,66.63,79.94,0
    >>|cRXP_WARN_The next quests are for level 9 and up. If you're lower, do another zone of your level first|r
    .xp 9
step
    .goto 2521,66.63,79.94
    >>Talk to |cRXP_FRIENDLY_Elaadrin Evengale|r
    .accept 92709 >>Accept A Grand Adventure
    .accept 92860 >>Accept In Service of Zephras
    .target Elaadrin Evengale
step
    .goto 2521,66.63,79.94
    >>Talk to |cRXP_FRIENDLY_Elaadrin Evengale|r again (A Grand Adventure)
    .complete 92709,1
    .target Elaadrin Evengale
step
    .goto 2521,66.63,79.94
    >>Talk to |cRXP_FRIENDLY_Elaadrin Evengale|r
    .turnin 92709 >>Turn in A Grand Adventure
    .target Elaadrin Evengale
step
    .goto 2521,66.34,79.50
    >>Talk to |cRXP_FRIENDLY_Iaadaria Bitterwind|r
    .accept 92741 >>Accept Unwelcome Visitors
    .target Iaadaria Bitterwind
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 92860 >>Turn in In Service of Zephras
    .accept 93320 >>Accept Tower Defense
    .target Valennia Stormfist
step
    .goto 2521,69.65,67.07
    >>Talk to |cRXP_FRIENDLY_Yorana Windyreed|r
    .turnin 93320 >>Turn in Tower Defense
    .accept 92642 >>Accept Disrupting Logistics
    .accept 92645 >>Accept Breaking the Breaker
    .target Yorana Windyreed
step
    .goto 2521,65.75,66.93
    >>Kill |cRXP_ENEMY_Al'Aketh Brawler|r, |cRXP_ENEMY_Al'Aketh Healer|r or |cRXP_ENEMY_Commander Belguilos|r (Breaking the Breaker)
    >>Kill |cRXP_ENEMY_Al'Aketh Healer|r (Disrupting Logistics)
    >>Kill |cRXP_ENEMY_Al'Aketh Brawler|r (Disrupting Logistics)
    .complete 92645,1
    .complete 92642,1
    .complete 92642,2
    .mob Al'Aketh Brawler
    .mob Al'Aketh Healer
    .mob Commander Belguilos
step
    .goto 2521,69.65,67.07
    >>Talk to |cRXP_FRIENDLY_Yorana Windyreed|r
    .turnin 92645 >>Turn in Breaking the Breaker
    .turnin 92642 >>Turn in Disrupting Logistics
    .accept 92880 >>Accept Return to Valanaar
    .target Yorana Windyreed
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 92880 >>Turn in Return to Valanaar
    .accept 92881 >>Accept The High Elder's Request
    .target Valennia Stormfist
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .turnin 92881 >>Turn in The High Elder's Request
    .accept 92643 >>Accept The Turncoat
    .target Talaanis Shadowsong
step
    .goto 2521,56.16,60.59
    >>Do what the quest log asks here (The Turncoat)
    >>Talk to |cRXP_FRIENDLY_Dead Cultist|r or do what the quest asks there (The Turncoat)
    .complete 92643,1
    .complete 92643,2
    .target Dead Cultist
step
    .goto 2521,56.29,59.20
    >>Talk to |cRXP_FRIENDLY_Dead Cultist|r
    .turnin 92643 >>Turn in The Turncoat
    .accept 92644 >>Accept Unfortunate News
    .target Dead Cultist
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
    .goto 2521,57.95,32.19
    >>Kill |cRXP_ENEMY_Wind Hollow|r (Free the Hollows)
    .complete 93172,1
    .mob Wind Hollow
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
    .goto 2521,61.76,39.13
    >>Talk to |cRXP_FRIENDLY_Elegael Thornpaw|r
    .turnin 94490 >>Turn in Ripped Missive
    .turnin 94488 >>Turn in The Ties That Bind
    .turnin 94489 >>Turn in The Wounds of Betrayal
    .accept 94491 >>Accept The Fate of the Den
    .target Elegael Thornpaw
step
    .goto 2521,58.85,38.67
    >>Open |cRXP_PICK_Zephyrseed Cone|r. Loot |cRXP_LOOT_Zephyrseed|r (The Forest's Bounty)
    >>Kill |cRXP_ENEMY_Shadowgale Shriekling|r. Loot |cRXP_LOOT_Shriekling Talons|r (Unwelcome Visitors)
    .complete 93160,1
    .complete 92741,1
    .mob Shadowgale Shriekling
step
    .goto 2521,53.96,38.90
    >>Talk to |cRXP_FRIENDLY_Strange Hermit|r
    .turnin 93160 >>Turn in The Forest's Bounty
    .turnin 93172 >>Turn in Free the Hollows
    .target Strange Hermit
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .turnin 92644 >>Turn in Unfortunate News
    .accept 94568 >>Accept The Cult's True Plans
    .target Talaanis Shadowsong
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r again (The Cult's True Plans)
    .complete 94568,1
    .target Talaanis Shadowsong
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .turnin 94568 >>Turn in The Cult's True Plans
    .accept 92640 >>Accept Desperate Times
    .target Talaanis Shadowsong
step
    .goto 2521,59.15,79.78
    >>Talk to |cRXP_FRIENDLY_Ayessa Dawnsinger|r or do what the quest asks there (Desperate Times)
    .complete 92640,2
    .target Ayessa Dawnsinger
step
    .goto 2521,66.63,79.94
    >>Talk to |cRXP_FRIENDLY_Elaadrin Evengale|r or do what the quest asks there (Desperate Times)
    .complete 92640,3
    .target Elaadrin Evengale
step
    .goto 2521,66.34,79.50
    >>Talk to |cRXP_FRIENDLY_Iaadaria Bitterwind|r
    .turnin 92741 >>Turn in Unwelcome Visitors
    .target Iaadaria Bitterwind
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r or do what the quest asks there (Desperate Times)
    .complete 92640,1
    .target Valennia Stormfist
step
    .goto 2521,66.14,76.67
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 92640 >>Turn in Desperate Times
    .accept 93065 >>Accept Prepare for Battle
    .target Valennia Stormfist
step
    .goto 2521,63.99,75.08
    >>Talk to |cRXP_FRIENDLY_Lotheluum Starbreeze|r
    .turnin 94491 >>Turn in The Fate of the Den
    .target Lotheluum Starbreeze
step
    .goto 2521,61.15,70.93
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r again (Prepare for Battle)
    .complete 93065,1
    .target Valennia Stormfist
step
    .goto 2521,61.15,70.93
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 93065 >>Turn in Prepare for Battle
    .accept 92947 >>Accept Making Our Move
    .target Valennia Stormfist
step
    .goto 2521,62.27,51.10
    >>Kill |cRXP_ENEMY_Al'Aketh Guardian|r, |cRXP_ENEMY_Al'Aketh Spiritcaller|r or |cRXP_ENEMY_Al'Aketh Blademaster|r. Loot |cRXP_LOOT_Al'Aketh Cultist's Ear|r (Mercy Falls on Deaf Ears)
    >>Kill |cRXP_ENEMY_Al'Aketh Spiritcaller|r (Making Our Move)
    >>Kill |cRXP_ENEMY_Al'Aketh Guardian|r (Making Our Move)
    >>Kill |cRXP_ENEMY_Al'Aketh Blademaster|r (Making Our Move)
    >>Talk to |cRXP_FRIENDLY_Hyusaa Quickbreeze|r or do what the quest asks there (Making Our Move)
    .complete 93165,1
    .complete 92947,2
    .complete 92947,1
    .complete 92947,3
    .complete 92947,4
    .mob Al'Aketh Guardian
    .mob Al'Aketh Spiritcaller
    .mob Al'Aketh Blademaster
    .target Hyusaa Quickbreeze
step
    .goto 2521,63.79,50.54
    >>Talk to |cRXP_FRIENDLY_Hyusaa Quickbreeze|r
    .turnin 92947 >>Turn in Making Our Move
    .accept 93958 >>Accept The Inner Sanctum
    .target Hyusaa Quickbreeze
step
    .goto 2521,65.19,50.35
    >>Talk to |cRXP_FRIENDLY_Valennia Stormfist|r
    .turnin 93958 >>Turn in The Inner Sanctum
    .accept 93835 >>Accept Confront Lorthuna
    .target Valennia Stormfist
step
    .goto 2521,63.81,36.01
    >>Talk to |cRXP_FRIENDLY_Vayn Moongaze|r
    .turnin 93165 >>Turn in Mercy Falls on Deaf Ears
    .target Vayn Moongaze
step
    .goto 2521,74.87,53.02
    >>Confront Lorthuna (Confront Lorthuna)
    .complete 93835,1
step
    .goto 2521,66.63,79.94
    >>Talk to |cRXP_FRIENDLY_Elaadrin Evengale|r
    .turnin 93835 >>Turn in Confront Lorthuna
    .accept 94369 >>Accept The Fate of Zephras
    .target Elaadrin Evengale
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r or do what the quest asks there (The Fate of Zephras)
    .complete 94369,1
    .target Talaanis Shadowsong
step
    .goto 2521,66.17,76.51
    >>Talk to |cRXP_FRIENDLY_Talaanis Shadowsong|r
    .turnin 94369 >>Turn in The Fate of Zephras
    .accept 93089 >>Accept What Comes Next
    .target Talaanis Shadowsong
step
    .goto 2521,66.63,79.94
    >>Talk to |cRXP_FRIENDLY_Elaadrin Evengale|r
    .turnin 93089 >>Turn in What Comes Next
    .accept 94946 >>Accept The Magical City of Dalaran
    .target Elaadrin Evengale
    *The Magical City of Dalaran: keep it, you turn it in when you go to Denaaris Stargale in Alterac Mountains
]])

-- Source: guides/alliance/zones/01_16_Dun_Morogh.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 1-10
<< Alliance
#name 01-16 Dun Morogh (A)
#displayname 1-16 Dun Morogh
#next 10-22 Loch Modan (A)

step
    .goto Dun Morogh,29.71,71.25,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Fishin' Time: level 9, from Gilbert Gray in Stormwind City
    +On my way
step
    .goto Dun Morogh,29.93,71.20
    >>Talk to |cRXP_FRIENDLY_Sten Stoutarm|r
    .accept 179 >>Accept Dwarven Outfitters
    .target Sten Stoutarm
step
    .goto Dun Morogh,28.48,75.06
    >>Kill |cRXP_ENEMY_Ragged Young Wolf|r or |cRXP_ENEMY_Ragged Timber Wolf|r. Loot |cRXP_LOOT_Tough Wolf Meat|r (Dwarven Outfitters)
    .complete 179,1
    .mob Ragged Young Wolf
    .mob Ragged Timber Wolf
step
    .goto Dun Morogh,29.93,71.20
    >>Talk to |cRXP_FRIENDLY_Sten Stoutarm|r
    .turnin 179 >>Turn in Dwarven Outfitters
    .accept 233 >>Accept Coldridge Valley Mail Delivery
    .target Sten Stoutarm
step
    .goto Dun Morogh,29.71,71.25
    >>Talk to |cRXP_FRIENDLY_Balir Frosthammer|r
    .accept 170 >>Accept A New Threat
    .target Balir Frosthammer
step
    .goto Dun Morogh,25.37,73.10
    >>Kill |cRXP_ENEMY_Burly Rockjaw Trogg|r (A New Threat)
    .complete 170,2
    .mob Burly Rockjaw Trogg
step
    .goto Dun Morogh,22.60,71.43
    >>Talk to |cRXP_FRIENDLY_Talin Keeneye|r
    .turnin 233 >>Turn in Coldridge Valley Mail Delivery
    .accept 183 >>Accept The Boar Hunter
    .accept 234 >>Accept Coldridge Valley Mail Delivery
    .target Talin Keeneye
step
    .goto Dun Morogh,21.92,70.12
    >>Kill |cRXP_ENEMY_Small Crag Boar|r (The Boar Hunter)
    .complete 183,1
    .mob Small Crag Boar
step
    .goto Dun Morogh,22.60,71.43
    >>Talk to |cRXP_FRIENDLY_Talin Keeneye|r
    .turnin 183 >>Turn in The Boar Hunter
    .target Talin Keeneye
step
    .goto Dun Morogh,25.08,75.71
    >>Talk to |cRXP_FRIENDLY_Grelin Whitebeard|r
    .turnin 234 >>Turn in Coldridge Valley Mail Delivery
    .accept 182 >>Accept The Troll Cave
    .target Grelin Whitebeard
step
    .goto Dun Morogh,28.76,80.09
    >>Kill |cRXP_ENEMY_Frostmane Troll Whelp|r (The Troll Cave)
    .complete 182,1
    .mob Frostmane Troll Whelp
step
    .goto Dun Morogh,30.68,75.71
    >>Kill |cRXP_ENEMY_Rockjaw Trogg|r (A New Threat)
    .complete 170,1
    .mob Rockjaw Trogg
step
    .goto Dun Morogh,29.71,71.25
    >>Talk to |cRXP_FRIENDLY_Balir Frosthammer|r
    .turnin 170 >>Turn in A New Threat
    .target Balir Frosthammer
step
    .goto Dun Morogh,25.08,75.71
    >>Talk to |cRXP_FRIENDLY_Grelin Whitebeard|r
    .turnin 182 >>Turn in The Troll Cave
    .target Grelin Whitebeard
step
    .goto Dun Morogh,25.08,75.71,0
    >>|cRXP_WARN_The next quests are for level 2 and up. If you're lower, do another zone of your level first|r
    .xp 2
step
    .goto Dun Morogh,25.08,75.71
    >>Talk to |cRXP_FRIENDLY_Grelin Whitebeard|r
    .accept 218 >>Accept The Stolen Journal
    .target Grelin Whitebeard
step
    .goto Dun Morogh,28.55,67.64
    >>Talk to |cRXP_FRIENDLY_Felix Whindlebolt|r
    .accept 3361 >>Accept A Refugee's Quandary (level 3)
    .target Felix Whindlebolt
step
    .goto Dun Morogh,30.48,80.15
    >>Kill |cRXP_ENEMY_Grik'nir the Cold|r. Loot |cRXP_LOOT_Grelin Whitebeard's Journal|r (The Stolen Journal)
    .complete 218,1
    .mob Grik'nir the Cold
step
    .goto Dun Morogh,26.33,79.28
    >>Open |cRXP_PICK_Felix's Bucket of Bolts|r. Loot |cRXP_LOOT_Felix's Bucket of Bolts|r (A Refugee's Quandary)
    .complete 3361,3
step
    .goto Dun Morogh,22.78,80.00
    >>Open |cRXP_PICK_Felix's Chest|r. Loot |cRXP_LOOT_Felix's Chest|r (A Refugee's Quandary)
    .complete 3361,2
step
    .goto Dun Morogh,20.88,76.07
    >>Open |cRXP_PICK_Felix's Box|r. Loot |cRXP_LOOT_Felix's Box|r (A Refugee's Quandary)
    .complete 3361,1
step
    .goto Dun Morogh,25.08,75.71
    >>Talk to |cRXP_FRIENDLY_Grelin Whitebeard|r
    .turnin 218 >>Turn in The Stolen Journal
    .accept 282 >>Accept Senir's Observations
    .target Grelin Whitebeard
step
    .goto Dun Morogh,33.85,72.24
    >>Talk to |cRXP_FRIENDLY_Hands Springsprocket|r
    .accept 2160 >>Accept Supplies to Tannok
    .target Hands Springsprocket
step
    .goto Dun Morogh,33.48,71.84
    >>Talk to |cRXP_FRIENDLY_Mountaineer Thalos|r
    .turnin 282 >>Turn in Senir's Observations
    .accept 420 >>Accept Senir's Observations
    .target Mountaineer Thalos
step
    .goto Dun Morogh,28.55,67.64
    >>Talk to |cRXP_FRIENDLY_Felix Whindlebolt|r
    .turnin 3361 >>Turn in A Refugee's Quandary
    .target Felix Whindlebolt
step
    .goto Dun Morogh,30.19,45.53
    >>Talk to |cRXP_FRIENDLY_Marleth Barleybrew|r
    .accept 310 >>Accept Bitter Rivals
    .target Marleth Barleybrew
step
    .goto Dun Morogh,49.43,48.41
    >>Talk to |cRXP_FRIENDLY_Pilot Bellowfiz|r
    .accept 317 >>Accept Stocking Jetsteam
    .target Pilot Bellowfiz
step
    .goto Dun Morogh,47.22,52.19
    >>Talk to |cRXP_FRIENDLY_Tannok Frosthammer|r
    .turnin 2160 >>Turn in Supplies to Tannok
    .target Tannok Frosthammer
step
    .goto Dun Morogh,47.38,61.23
    >>Kill |cRXP_ENEMY_Crag Boar|r or |cRXP_ENEMY_Large Crag Boar|r. Loot |cRXP_LOOT_Chunk of Boar Meat|r (Stocking Jetsteam)
    .complete 317,1
    .mob Crag Boar
    .mob Large Crag Boar
step
    .goto Dun Morogh,46.73,53.83
    >>Talk to |cRXP_FRIENDLY_Senir Whitebeard|r
    .turnin 420 >>Turn in Senir's Observations
    .target Senir Whitebeard
step
    .goto Dun Morogh,46.02,51.68
    >>Talk to |cRXP_FRIENDLY_Tharek Blackstone|r
    .accept 400 >>Accept Tools for Steelgrill
    .target Tharek Blackstone
step
    .goto Dun Morogh,45.39,49.35
    >>Kill |cRXP_ENEMY_Young Black Bear|r. Loot |cRXP_LOOT_Thick Bear Fur|r (Stocking Jetsteam)
    .complete 317,2
    .mob Young Black Bear
step
    .goto Dun Morogh,49.43,48.41
    >>Talk to |cRXP_FRIENDLY_Pilot Bellowfiz|r
    .turnin 317 >>Turn in Stocking Jetsteam
    .target Pilot Bellowfiz
step
    .goto Dun Morogh,50.44,49.09
    >>Talk to |cRXP_FRIENDLY_Beldin Steelgrill|r
    .turnin 400 >>Turn in Tools for Steelgrill
    .target Beldin Steelgrill
step
    .goto Dun Morogh,47.72,52.70
    >>Click |cRXP_PICK_Unguarded Thunder Ale Barrel|r
    .turnin 310 >>Turn in Bitter Rivals
step
    .goto Dun Morogh,47.72,52.70,0
    >>|cRXP_WARN_The next quests are for level 4 and up. If you're lower, do another zone of your level first|r
    .xp 4
step
    .goto Dun Morogh,47.72,52.70
    >>Click |cRXP_PICK_Unguarded Thunder Ale Barrel|r
    .accept 311 >>Accept Return to Marleth
step
    .goto Dun Morogh,49.43,48.41
    >>Talk to |cRXP_FRIENDLY_Pilot Bellowfiz|r
    .accept 318 >>Accept Evershine
    .target Pilot Bellowfiz
step
    .goto Dun Morogh,49.62,48.61
    >>Talk to |cRXP_FRIENDLY_Pilot Stonegear|r
    .accept 313 >>Accept The Grizzled Den
    .target Pilot Stonegear
step
    .goto Dun Morogh,50.08,49.42
    >>Talk to |cRXP_FRIENDLY_Loslor Rudge|r
    .accept 5541 >>Accept Ammo for Rumbleshot (level 5)
    .target Loslor Rudge
step
    .goto Dun Morogh,47.34,52.19
    >>Talk to |cRXP_FRIENDLY_Maxan Anvol|r
    .accept 99158 >>Accept Dawn in the Mountains (level 5)
    .target Maxan Anvol
step
    .goto Dun Morogh,46.73,53.83
    >>Talk to |cRXP_FRIENDLY_Senir Whitebeard|r
    .accept 98322 >>Accept Secure the Mountain
    .target Senir Whitebeard
step
    .goto Dun Morogh,44.13,56.95
    >>Open |cRXP_PICK_Ammo Crate|r. Loot |cRXP_LOOT_Rumbleshot's Ammo|r (Ammo for Rumbleshot)
    .complete 5541,1
step
    .goto Dun Morogh,44.10,57.07
    >>Talk to |cRXP_FRIENDLY_Mountaineer Gretchen|r
    .turnin 98322 >>Turn in Secure the Mountain
    .accept 98319 >>Accept Secure the Mountain
    .target Mountaineer Gretchen
step
    .goto Dun Morogh,40.68,65.13
    >>Talk to |cRXP_FRIENDLY_Hegnar Rumbleshot|r
    .turnin 5541 >>Turn in Ammo for Rumbleshot
    .target Hegnar Rumbleshot
step
    .goto Dun Morogh,24.98,75.96
    >>Talk to |cRXP_FRIENDLY_Nori Pridedrift|r
    .accept 3364 >>Accept Scalding Mornbrew Delivery
    .target Nori Pridedrift
step
    .goto Dun Morogh,28.67,67.52
    >>Talk to |cRXP_FRIENDLY_Grund Drokda|r
    .accept 97277 >>Accept Grund and Gozwin
    .target Grund Drokda
step
    .goto Dun Morogh,28.77,66.37
    >>Talk to |cRXP_FRIENDLY_Durnan Furcutter|r
    .turnin 3364 >>Turn in Scalding Mornbrew Delivery
    .accept 3365 >>Accept Bring Back the Mug
    .target Durnan Furcutter
step
    .goto Dun Morogh,27.37,62.86
    >>Kill |cRXP_ENEMY_Snow Leopard Prowler|r (Grund and Gozwin)
    >>Open |cRXP_PICK_Gozwin's Mechanic's Log|r. Loot |cRXP_LOOT_Gozwin's Mechanic's Log|r (Grund and Gozwin)
    .complete 97277,1
    .complete 97277,2
    .mob Snow Leopard Prowler
step
    .goto Dun Morogh,24.98,75.96
    >>Talk to |cRXP_FRIENDLY_Nori Pridedrift|r
    .turnin 3365 >>Turn in Bring Back the Mug
    .target Nori Pridedrift
step
    .goto Dun Morogh,28.67,67.52
    >>Talk to |cRXP_FRIENDLY_Grund Drokda|r
    .turnin 97277 >>Turn in Grund and Gozwin
    .target Grund Drokda
step
    .goto Dun Morogh,30.19,45.73
    >>Talk to |cRXP_FRIENDLY_Rejold Barleybrew|r
    .turnin 318 >>Turn in Evershine
    .accept 315 >>Accept The Perfect Stout (level 5)
    .accept 319 >>Accept A Favor for Evershine
    .target Rejold Barleybrew
step
    .goto Dun Morogh,31.53,44.65
    >>Talk to |cRXP_FRIENDLY_Gretta Ganter|r
    .accept 98326 >>Accept Frosthowl (level 5)
    .target Gretta Ganter
step
    .goto Dun Morogh,39.33,48.79
    >>Kill |cRXP_ENEMY_Frosthowl|r. Loot |cRXP_LOOT_Sack of Fish|r (Frosthowl)
    .complete 98326,1
    .mob Frosthowl
step
    .goto Dun Morogh,41.79,49.25
    >>Kill |cRXP_ENEMY_Wendigo|r, |cRXP_ENEMY_Elder Wendigo|r or |cRXP_ENEMY_Wendigo Shaman|r. Loot |cRXP_LOOT_Wendigo Mane|r (The Grizzled Den)
    >>Go to |cRXP_PICK_Mountaineer Cornelius|r and do what the quest asks (Secure the Mountain)
    .complete 313,1
    .complete 98319,1
    .mob Wendigo
    .mob Elder Wendigo
    .mob Wendigo Shaman
    .target Mountaineer Cornelius
step
    .goto Dun Morogh,49.62,48.61
    >>Talk to |cRXP_FRIENDLY_Pilot Stonegear|r
    .turnin 313 >>Turn in The Grizzled Den
    .target Pilot Stonegear
step
    .goto Dun Morogh,57.73,44.88
    >>Talk to |cRXP_FRIENDLY_Father Gavin|r
    .turnin 99158 >>Turn in Dawn in the Mountains
    .accept 99159 >>Accept Finding Warmth (level 5)
    .target Father Gavin
step
    .goto Dun Morogh,54.04,47.00
    >>Open |cRXP_PICK_Fallen Log|r. Loot |cRXP_LOOT_Mostly Dry Firewood|r (Finding Warmth)
    .complete 99159,1
step
    .goto Dun Morogh,57.73,44.88
    >>Talk to |cRXP_FRIENDLY_Father Gavin|r
    .turnin 99159 >>Turn in Finding Warmth
    .accept 99160 >>Accept Rime's Wrath (level 5)
    .accept 99162 >>Accept Treacherous Cold (level 5)
    .target Father Gavin
step
    .goto Dun Morogh,59.87,50.12
    >>Open |cRXP_PICK_Sunhammer's Rifle|r. Loot |cRXP_LOOT_Sunhammer's Rifle|r (Treacherous Cold)
    .complete 99162,2
step
    .goto Dun Morogh,58.72,54.08
    >>Kill |cRXP_ENEMY_Elder Crag Boar|r (A Favor for Evershine)
    .complete 319,2
    .mob Elder Crag Boar
step
    .goto Dun Morogh,57.07,56.26
    >>Kill |cRXP_ENEMY_Snow Leopard|r (A Favor for Evershine)
    .complete 319,3
    .mob Snow Leopard
step
    .goto Dun Morogh,53.16,58.78
    >>Open |cRXP_PICK_Stoneanvil's Rifle|r. Loot |cRXP_LOOT_Stoneanvil's Rifle|r (Treacherous Cold)
    .complete 99162,1
step
    .goto Dun Morogh,44.10,57.07
    >>Talk to |cRXP_FRIENDLY_Mountaineer Gretchen|r
    .turnin 98319 >>Turn in Secure the Mountain
    .accept 98323 >>Accept Secure the Mountain
    .target Mountaineer Gretchen
step
    .goto Dun Morogh,46.73,53.83
    >>Talk to |cRXP_FRIENDLY_Senir Whitebeard|r
    .turnin 98323 >>Turn in Secure the Mountain
    .target Senir Whitebeard
step
    .goto Dun Morogh,45.34,51.94
    >>Talk to |cRXP_FRIENDLY_Tognus Flintfire|r
    .accept 98321 >>Accept Flintfire's Shipment
    .target Tognus Flintfire
step
    .goto Dun Morogh,41.40,44.22
    >>Open |cRXP_PICK_Shimmerweed Basket|r. Loot |cRXP_LOOT_Shimmerweed|r (The Perfect Stout)
    .complete 315,1
step
    .goto Dun Morogh,38.12,42.91
    >>Kill |cRXP_ENEMY_Ice Claw Bear|r (A Favor for Evershine)
    .complete 319,1
    .mob Ice Claw Bear
step
    .goto Dun Morogh,31.53,44.65
    >>Talk to |cRXP_FRIENDLY_Gretta Ganter|r
    .turnin 98326 >>Turn in Frosthowl
    .target Gretta Ganter
step
    .goto Dun Morogh,30.19,45.53
    >>Talk to |cRXP_FRIENDLY_Marleth Barleybrew|r
    .turnin 311 >>Turn in Return to Marleth
    .target Marleth Barleybrew
step
    .goto Dun Morogh,30.19,45.73
    >>Talk to |cRXP_FRIENDLY_Rejold Barleybrew|r
    .turnin 315 >>Turn in The Perfect Stout
    .turnin 319 >>Turn in A Favor for Evershine
    .accept 320 >>Accept Return to Bellowfiz
    .target Rejold Barleybrew
step
    .goto Dun Morogh,40.56,46.76
    >>Open |cRXP_PICK_Flintfire's Shipment|r. Loot |cRXP_LOOT_Flintfire's Shipment|r (Flintfire's Shipment)
    .complete 98321,1
step
    .goto Dun Morogh,45.34,51.94
    >>Talk to |cRXP_FRIENDLY_Tognus Flintfire|r
    .turnin 98321 >>Turn in Flintfire's Shipment
    .target Tognus Flintfire
step
    .goto Dun Morogh,49.43,48.41
    >>Talk to |cRXP_FRIENDLY_Pilot Bellowfiz|r
    .turnin 320 >>Turn in Return to Bellowfiz
    .target Pilot Bellowfiz
step
    .goto Dun Morogh,52.10,44.04
    >>Open |cRXP_PICK_Coalbeard's Rifle|r. Loot |cRXP_LOOT_Coalbeard's Rifle|r (Treacherous Cold)
    .complete 99162,3
step
    .goto Dun Morogh,54.83,44.76
    >>Kill |cRXP_ENEMY_Minor Ice Elemental|r (Rime's Wrath)
    .complete 99160,1
    .mob Minor Ice Elemental
step
    .goto Dun Morogh,57.73,44.88
    >>Talk to |cRXP_FRIENDLY_Father Gavin|r
    .turnin 99160 >>Turn in Rime's Wrath
    .accept 99161 >>Accept Rime's Wrath (level 5)
    .target Father Gavin
step
    .goto Dun Morogh,58.34,42.06
    >>Kill |cRXP_ENEMY_Avala|r. Loot |cRXP_LOOT_Avala's Core|r (Rime's Wrath)
    .complete 99161,1
    .mob Avala
step
    .goto Dun Morogh,57.73,44.88
    >>Talk to |cRXP_FRIENDLY_Father Gavin|r
    .turnin 99161 >>Turn in Rime's Wrath
    .turnin 99162 >>Turn in Treacherous Cold
    .target Father Gavin
step
    .goto Dun Morogh,69.08,56.33
    >>Talk to |cRXP_FRIENDLY_Foreman Stonebrow|r
    .accept 432 >>Accept Those Blasted Troggs! (level 5)
    .target Foreman Stonebrow
step
    .goto Dun Morogh,71.14,53.90
    >>Kill |cRXP_ENEMY_Rockjaw Skullthumper|r (Those Blasted Troggs!)
    .complete 432,1
    .mob Rockjaw Skullthumper
step
    .goto Dun Morogh,69.08,56.33
    >>Talk to |cRXP_FRIENDLY_Foreman Stonebrow|r
    .turnin 432 >>Turn in Those Blasted Troggs!
    .target Foreman Stonebrow
step
    .goto Dun Morogh,68.67,55.97,0
    >>|cRXP_WARN_The next quests are for level 7 and up. If you're lower, do another zone of your level first|r
    .xp 7
step
    .goto Dun Morogh,68.67,55.97
    >>Talk to |cRXP_FRIENDLY_Senator Mehr Stonehallow|r
    .accept 433 >>Accept The Public Servant
    .target Senator Mehr Stonehallow
step
    .goto Dun Morogh,71.14,53.90
    >>Kill |cRXP_ENEMY_Rockjaw Skullthumper|r, |cRXP_ENEMY_Rockjaw Bonesnapper|r or |cRXP_ENEMY_Rockjaw Ambusher|r until you get |cRXP_LOOT_Empty Powder Keg|r, then use it to start the quest
    .mob Rockjaw Skullthumper
    .mob Rockjaw Bonesnapper
    .mob Rockjaw Ambusher
    .collect 268548,1,95213
    .use 268548
    .accept 95213 >>Accept Stolen Blasting Powder
step
    .goto Dun Morogh,69.16,54.80,0
    >>You already carry |cRXP_LOOT_Empty Powder Keg|r (Stolen Blasting Powder)
    .complete 95213,1
step
    .goto Dun Morogh,69.16,54.80
    >>Talk to |cRXP_FRIENDLY_Quarrymaster Thesten|r
    .turnin 95213 >>Turn in Stolen Blasting Powder
    .accept 95214 >>Accept Stolen Blasting Powder
    .target Quarrymaster Thesten
step
    .goto Dun Morogh,63.08,49.85
    >>Talk to |cRXP_FRIENDLY_Rudra Amberstill|r
    .accept 95212 >>Accept Never Saddle on Quality
    .accept 314 >>Accept Protecting the Herd
    .target Rudra Amberstill
step
    .goto Dun Morogh,62.62,46.05
    >>Kill |cRXP_ENEMY_Vagash|r (elite, bring help). Loot |cRXP_LOOT_Fang of Vagash|r (Protecting the Herd)
    .complete 314,1
    .mob Vagash
step
    .goto Dun Morogh,49.43,48.41
    >>Talk to |cRXP_FRIENDLY_Pilot Bellowfiz|r
    .accept 415 >>Accept Rejold's New Brew (level 8)
    .target Pilot Bellowfiz
step
    .goto Dun Morogh,45.85,49.37
    >>Talk to |cRXP_FRIENDLY_Razzle Sprysprocket|r
    .accept 412 >>Accept Operation Recombobulation
    .target Razzle Sprysprocket
step
    .goto Dun Morogh,34.57,51.65
    >>Talk to |cRXP_FRIENDLY_Tundra MacGrann|r
    .accept 312 >>Accept Tundra MacGrann's Stolen Stash
    .target Tundra MacGrann
step
    .goto Dun Morogh,30.19,45.73
    >>Talk to |cRXP_FRIENDLY_Rejold Barleybrew|r
    .turnin 415 >>Turn in Rejold's New Brew
    .accept 413 >>Accept Shimmer Stout (level 8)
    .target Rejold Barleybrew
step
    .goto Dun Morogh,31.53,44.65
    >>Buy |cRXP_LOOT_Nightcrawlers|r from |cRXP_FRIENDLY_Gretta Ganter|r (Fishin' Time)
    >>Buy |cRXP_LOOT_Shiny Bauble|r from |cRXP_FRIENDLY_Gretta Ganter|r (Fishin' Time)
    *Fishin' Time: keep it, you turn it in when you go to Gilbert Gray in Stormwind City
    .complete 95065,2
    .complete 95065,1
    .target Gretta Ganter
    .isOnQuest 95065
step
    .goto Ironforge,67.66,44.21
    >>Talk to |cRXP_FRIENDLY_Jemma Quikswitch|r
    .accept 95041 >>Accept Data Hoarders
    .target Jemma Quikswitch
step
    .goto Dun Morogh,83.89,39.19
    >>Talk to |cRXP_FRIENDLY_Pilot Hammerfoot|r
    .accept 419 >>Accept The Lost Pilot (level 8)
    .target Pilot Hammerfoot
step
    .goto Dun Morogh,79.67,36.17
    >>Click |cRXP_PICK_A Dwarven Corpse|r
    .turnin 419 >>Turn in The Lost Pilot
    .accept 417 >>Accept A Pilot's Revenge (level 8)
step
    .goto Dun Morogh,78.31,37.76
    >>Kill |cRXP_ENEMY_Mangeclaw|r. Loot |cRXP_LOOT_Mangy Claw|r (A Pilot's Revenge)
    .complete 417,1
    .mob Mangeclaw
step
    .goto Dun Morogh,83.89,39.19
    >>Talk to |cRXP_FRIENDLY_Pilot Hammerfoot|r
    .turnin 417 >>Turn in A Pilot's Revenge
    .target Pilot Hammerfoot
step
    .goto Dun Morogh,86.28,48.81
    >>Talk to |cRXP_FRIENDLY_Mountaineer Barleybrew|r
    .turnin 413 >>Turn in Shimmer Stout
    .accept 414 >>Accept Stout to Kadrell (level 8)
    .target Mountaineer Barleybrew
    *Stout to Kadrell: keep it, you turn it in when you go to Mountaineer Kadrell in Loch Modan
step
    .goto Dun Morogh,74.87,56.74
    >>Kill |cRXP_ENEMY_Elder Snow Leopard|r. Loot |cRXP_LOOT_Pristine Leopard Pelt|r (Never Saddle on Quality)
    .complete 95212,1
    .mob Elder Snow Leopard
step
    .goto Dun Morogh,72.58,53.85
    >>Kill |cRXP_ENEMY_Rockjaw Ambusher|r. Loot |cRXP_LOOT_Stolen Blasting Powder|r (Stolen Blasting Powder)
    >>Kill |cRXP_ENEMY_Rockjaw Bonesnapper|r (The Public Servant)
    .complete 95214,1
    .complete 433,1
    .mob Rockjaw Ambusher
    .mob Rockjaw Bonesnapper
step
    .goto Dun Morogh,69.16,54.80
    >>Talk to |cRXP_FRIENDLY_Quarrymaster Thesten|r
    .turnin 95214 >>Turn in Stolen Blasting Powder
    .target Quarrymaster Thesten
step
    .goto Dun Morogh,68.67,55.97
    >>Talk to |cRXP_FRIENDLY_Senator Mehr Stonehallow|r
    .turnin 433 >>Turn in The Public Servant
    .target Senator Mehr Stonehallow
step
    .goto Dun Morogh,63.08,49.85
    >>Talk to |cRXP_FRIENDLY_Rudra Amberstill|r
    .turnin 314 >>Turn in Protecting the Herd
    .turnin 95212 >>Turn in Never Saddle on Quality
    .target Rudra Amberstill
step
    .goto Dun Morogh,46.73,53.83
    >>Talk to |cRXP_FRIENDLY_Senir Whitebeard|r
    .turnin -287,1 >>Turn in Frostmane Hold if you have it
    .target Senir Whitebeard
    .isOnQuest 287
step
    .goto Dun Morogh,46.73,53.83
    >>Talk to |cRXP_FRIENDLY_Senir Whitebeard|r
    .accept 291 >>Accept The Reports
    .target Senir Whitebeard
    *Only if you have done Frostmane Hold (287, starts in Dun Morogh)
    .isQuestTurnedIn 287
step
    .goto Dun Morogh,38.51,53.93
    >>Open |cRXP_PICK_MacGrann's Meat Locker|r. Loot |cRXP_LOOT_MacGrann's Dried Meats|r (Tundra MacGrann's Stolen Stash)
    .complete 312,1
step
    .goto Dun Morogh,34.57,51.65
    >>Talk to |cRXP_FRIENDLY_Tundra MacGrann|r
    .turnin 312 >>Turn in Tundra MacGrann's Stolen Stash
    .target Tundra MacGrann
step
    .goto Dun Morogh,25.69,42.98
    >>Kill |cRXP_ENEMY_Leper Gnome|r or |cRXP_ENEMY_Gibblewilt|r. Loot |cRXP_LOOT_Gyromechanic Gear|r (Operation Recombobulation)
    >>Kill |cRXP_ENEMY_Leper Gnome|r or |cRXP_ENEMY_Gibblewilt|r. Loot |cRXP_LOOT_Restabilization Cog|r (Operation Recombobulation)
    >>Open |cRXP_PICK_Snowdrift|r. Loot |cRXP_LOOT_Gnomeregan Archival Data|r (Data Hoarders)
    .complete 412,2
    .complete 412,1
    .complete 95041,1
    .mob Leper Gnome
    .mob Gibblewilt
step
    .goto Dun Morogh,45.85,49.37
    >>Talk to |cRXP_FRIENDLY_Razzle Sprysprocket|r
    .turnin 412 >>Turn in Operation Recombobulation
    .target Razzle Sprysprocket
step
    .goto Dun Morogh,50.44,49.09,0
    >>|cRXP_WARN_The next quests are for level 10 and up. If you're lower, do another zone of your level first|r
    .xp 10
step
    .goto Dun Morogh,50.44,49.09
    >>Talk to |cRXP_FRIENDLY_Beldin Steelgrill|r
    .accept 96408 >>Accept A Visitor to Dun Morogh
    .target Beldin Steelgrill
step
    .goto Dun Morogh,64.87,58.47
    >>Talk to |cRXP_FRIENDLY_Earthseer Farsen|r
    .turnin 96408 >>Turn in A Visitor to Dun Morogh
    .accept 96392 >>Accept Farsen's Watch
    .target Earthseer Farsen
step
    .goto Dun Morogh,64.87,58.47
    >>Talk to |cRXP_FRIENDLY_Earthseer Farsen|r again (Farsen's Watch)
    .complete 96392,1
    .target Earthseer Farsen
step
    .goto Dun Morogh,64.87,58.47
    >>Talk to |cRXP_FRIENDLY_Earthseer Farsen|r
    .turnin 96392 >>Turn in Farsen's Watch
    .accept 96390 >>Accept Nip 'Em in the Bud
    .target Earthseer Farsen
step
    .goto Dun Morogh,77.36,61.31
    >>Kill |cRXP_ENEMY_Dark Iron Spy|r (Nip 'Em in the Bud)
    .complete 96390,1
    .mob Dark Iron Spy
step
    .goto Dun Morogh,77.36,61.31
    >>Kill |cRXP_ENEMY_Dark Iron Spy|r or |cRXP_ENEMY_Captain Beld|r until you get |cRXP_LOOT_Dark Iron Map|r, then use it to start the quest
    .mob Dark Iron Spy
    .mob Captain Beld
    .collect 274268,1,96391
    .use 274268
    .accept 96391 >>Accept Underground Map
    *Underground Map: needed for quests in The Hall of Thanes
step
    .goto Dun Morogh,64.87,58.47
    >>Talk to |cRXP_FRIENDLY_Earthseer Farsen|r
    .turnin 96391 >>Turn in Underground Map
    .turnin 96390 >>Turn in Nip 'Em in the Bud
    .accept 96393 >>Accept Old Ironforge Incursion
    .target Earthseer Farsen
    *Old Ironforge Incursion: done inside The Hall of Thanes. Pick it up now, finish it with a group
step
    .goto Ironforge,39.55,57.49
    >>Talk to |cRXP_FRIENDLY_Senator Barin Redstone|r
    .turnin 291 >>Turn in The Reports
    .target Senator Barin Redstone
    .isOnQuest 291
step
    .goto Ironforge,39.09,56.20
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .turnin 98423 >>Turn in The Treaty of Understanding
    .target King Magni Bronzebeard
    .isOnQuest 98423
step
    .goto Ironforge,67.66,44.21
    >>Talk to |cRXP_FRIENDLY_Jemma Quikswitch|r
    .turnin 95041 >>Turn in Data Hoarders
    .target Jemma Quikswitch
step
    .goto Ironforge,69.55,50.33,0
    >>|cRXP_WARN_The next quests are for level 20 and up. If you're lower, do another zone of your level first|r
    .xp 20
step
    .goto Ironforge,69.55,50.33
    >>Talk to |cRXP_FRIENDLY_Tinkmaster Overspark|r
    .turnin -2923,1 >>Turn in Tinkmaster Overspark if you have it
    .accept 2922 >>Accept Save Techbot's Brain!
    .target Tinkmaster Overspark
    *Save Techbot's Brain!: a quest of Gnomeregan, done there or close by
step
    .goto Dun Morogh,49.62,48.61
    >>Talk to |cRXP_FRIENDLY_Pilot Stonegear|r
    .turnin -467,1 >>Turn in Stonegear's Search if you have it
    .accept 466 >>Accept Search for Incendicite
    .target Pilot Stonegear
step
    .goto Dun Morogh,19.78,31.93
    >>Kill |cRXP_ENEMY_Techbot|r. Loot |cRXP_LOOT_Techbot's Memory Core|r (Save Techbot's Brain!)
    .complete 2922,1
    .mob Techbot
step
    .goto Wetlands,48.40,62.15
    >>Open |cRXP_PICK_Incendicite Mineral Vein|r. Loot |cRXP_LOOT_Incendicite Ore|r (Search for Incendicite)
    .complete 466,1
step
    .goto Ironforge,69.55,50.33
    >>Talk to |cRXP_FRIENDLY_Tinkmaster Overspark|r
    .turnin 2922 >>Turn in Save Techbot's Brain!
    .target Tinkmaster Overspark
step
    .goto Dun Morogh,49.62,48.61
    >>Talk to |cRXP_FRIENDLY_Pilot Stonegear|r
    .turnin 466 >>Turn in Search for Incendicite
    .target Pilot Stonegear
]])

-- Source: guides/alliance/zones/01_20_Elwynn_Forest.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 1-10
<< Alliance
#name 01-20 Elwynn Forest (A)
#displayname 1-20 Elwynn Forest
#next 09-22 Westfall (A)

step
    .goto Elwynn Forest,48.17,42.94,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Price of Shoes: from Verner Osgood in Redridge Mountains
    *Rethban Ore: from Foreman Oslow in Redridge Mountains
    +On my way
step
    .goto Elwynn Forest,48.17,42.94
    >>Talk to |cRXP_FRIENDLY_Deputy Willem|r
    .accept 783 >>Accept A Threat Within
    .target Deputy Willem
step
    .goto Elwynn Forest,48.92,41.61
    >>Talk to |cRXP_FRIENDLY_Marshal McBride|r
    .turnin 783 >>Turn in A Threat Within
    .accept 7 >>Accept Kobold Camp Cleanup
    .target Marshal McBride
step
    .goto Elwynn Forest,48.17,42.94
    >>Talk to |cRXP_FRIENDLY_Deputy Willem|r
    .accept 5261 >>Accept Eagan Peltskinner
    .target Deputy Willem
step
    .goto Elwynn Forest,48.94,40.16
    >>Talk to |cRXP_FRIENDLY_Eagan Peltskinner|r
    .turnin 5261 >>Turn in Eagan Peltskinner
    .accept 33 >>Accept Wolves Across the Border
    .target Eagan Peltskinner
step
    .goto Elwynn Forest,48.83,38.33
    >>Kill |cRXP_ENEMY_Timber Wolf|r or |cRXP_ENEMY_Young Wolf|r. Loot |cRXP_LOOT_Tough Wolf Meat|r (Wolves Across the Border)
    .complete 33,1
    .mob Timber Wolf
    .mob Young Wolf
step
    .goto Elwynn Forest,48.87,35.14
    >>Kill |cRXP_ENEMY_Kobold Worker|r, |cRXP_ENEMY_Kobold Vermin|r or |cRXP_ENEMY_Kobold Laborer|r until you get |cRXP_LOOT_Nibbled-On Book|r, then use it to start the quest
    .mob Kobold Worker
    .mob Kobold Vermin
    .mob Kobold Laborer
    .collect 247834,1,91741
    .use 247834
    .accept 91741 >>Accept Nibbled-On Book
step
    .goto Elwynn Forest,49.61,40.41
    >>Talk to |cRXP_FRIENDLY_Brother Paxton|r
    .turnin 91741 >>Turn in Nibbled-On Book
    .accept 92124 >>Accept Book Inventory
    .target Brother Paxton
step
    .goto Elwynn Forest,49.48,40.67
    >>Talk to |cRXP_FRIENDLY_Daniel|r
    .turnin 92124 >>Turn in Book Inventory
    .target Daniel
step
    .goto Elwynn Forest,49.61,40.41
    >>Talk to |cRXP_FRIENDLY_Brother Paxton|r
    .accept 91743 >>Accept Rascally Rodents
    .target Brother Paxton
step
    .goto Elwynn Forest,49.17,36.55
    >>Kill |cRXP_ENEMY_Kobold Vermin|r (Kobold Camp Cleanup)
    >>Kill |cRXP_ENEMY_Kobold Worker|r, |cRXP_ENEMY_Kobold Vermin|r or |cRXP_ENEMY_Kobold Laborer|r. Loot |cRXP_LOOT_Stolen Book|r (Rascally Rodents)
    .complete 7,1
    .complete 91743,1
    .mob Kobold Vermin
    .mob Kobold Worker
    .mob Kobold Laborer
step
    .goto Elwynn Forest,49.61,40.41
    >>Talk to |cRXP_FRIENDLY_Brother Paxton|r
    .turnin 91743 >>Turn in Rascally Rodents
    .accept 91745 >>Accept Mining Consultant
    .target Brother Paxton
step
    .goto Elwynn Forest,48.92,41.61
    >>Talk to |cRXP_FRIENDLY_Marshal McBride|r
    .turnin 7 >>Turn in Kobold Camp Cleanup
    .accept 15 >>Accept Investigate Echo Ridge
    .target Marshal McBride
step
    .goto Elwynn Forest,47.18,32.16
    >>Talk to |cRXP_FRIENDLY_Kelsey Fargo|r
    .turnin 91745 >>Turn in Mining Consultant
    .accept 91752 >>Accept The Big Picture
    .target Kelsey Fargo
step
    .goto Elwynn Forest,49.22,28.01
    >>Kill |cRXP_ENEMY_Shinyfinder Narf|r (elite, bring help). Loot |cRXP_LOOT_Sack of "Picture" Books|r (The Big Picture)
    .complete 91752,1
    .mob Shinyfinder Narf
step
    .goto Elwynn Forest,49.31,34.68
    >>Kill |cRXP_ENEMY_Kobold Worker|r (Investigate Echo Ridge)
    .complete 15,1
    .mob Kobold Worker
step
    .goto Elwynn Forest,48.94,40.16
    >>Talk to |cRXP_FRIENDLY_Eagan Peltskinner|r
    .turnin 33 >>Turn in Wolves Across the Border
    .target Eagan Peltskinner
step
    .goto Elwynn Forest,48.92,41.61
    >>Talk to |cRXP_FRIENDLY_Marshal McBride|r
    .turnin 15 >>Turn in Investigate Echo Ridge
    .turnin 91752 >>Turn in The Big Picture
    .accept 91758 >>Accept Follow That Kobold!
    .target Marshal McBride
step
    .goto Elwynn Forest,51.21,40.80
    >>Talk to |cRXP_FRIENDLY_Tordrin Sternblade|r
    .turnin 91758 >>Turn in Follow That Kobold!
    .accept 91772 >>Accept Shhh! We're Hunting Kobolds
    .target Tordrin Sternblade
step
    .goto Elwynn Forest,44.81,59.61
    >>Go to |cRXP_PICK_Kobold Tracks|r and do what the quest asks (Shhh! We're Hunting Kobolds)
    .complete 91772,1
    .use 247970
step
    .goto Elwynn Forest,42.11,65.93
    >>Talk to |cRXP_FRIENDLY_Marshal Dughan|r
    .turnin 91772 >>Turn in Shhh! We're Hunting Kobolds
    .target Marshal Dughan
step
    .goto Elwynn Forest,42.11,65.93,0
    >>|cRXP_WARN_The next quests are for level 2 and up. If you're lower, do another zone of your level first|r
    .xp 2
step
    .goto Elwynn Forest,42.11,65.93
    >>Talk to |cRXP_FRIENDLY_Marshal Dughan|r
    .accept 91775 >>Accept Book Return
    .target Marshal Dughan
step
    .goto Elwynn Forest,45.56,47.74
    >>Talk to |cRXP_FRIENDLY_Falkhaan Isenstrider|r
    .accept 2158 >>Accept Rest and Relaxation
    .target Falkhaan Isenstrider
step
    .goto Elwynn Forest,48.17,42.94
    >>Talk to |cRXP_FRIENDLY_Deputy Willem|r
    .accept 18 >>Accept Brotherhood of Thieves
    .target Deputy Willem
step
    .goto Elwynn Forest,53.62,48.33
    >>Kill |cRXP_ENEMY_Defias Thug|r. Loot |cRXP_LOOT_Red Burlap Bandana|r (Brotherhood of Thieves)
    .complete 18,1
    .mob Defias Thug
step
    .goto Elwynn Forest,48.17,42.94
    >>Talk to |cRXP_FRIENDLY_Deputy Willem|r
    .turnin 18 >>Turn in Brotherhood of Thieves
    .accept 6 >>Accept Bounty on Garrick Padfoot
    .accept 3903 >>Accept Milly Osworth
    .target Deputy Willem
step
    .goto Elwynn Forest,48.92,41.61
    >>Talk to |cRXP_FRIENDLY_Marshal McBride|r
    .accept 21 >>Accept Skirmish at Echo Ridge
    .target Marshal McBride
step
    .goto Elwynn Forest,49.00,28.35
    >>Kill |cRXP_ENEMY_Kobold Laborer|r (Skirmish at Echo Ridge)
    .complete 21,1
    .mob Kobold Laborer
step
    .goto Elwynn Forest,50.69,39.35
    >>Talk to |cRXP_FRIENDLY_Milly Osworth|r
    .turnin 3903 >>Turn in Milly Osworth
    .accept 3904 >>Accept Milly's Harvest
    .target Milly Osworth
step
    .goto Elwynn Forest,53.93,48.78
    >>Open |cRXP_PICK_Milly's Harvest|r. Loot |cRXP_LOOT_Milly's Harvest|r (Milly's Harvest)
    .complete 3904,1
step
    .goto Elwynn Forest,57.52,48.25
    >>Kill |cRXP_ENEMY_Garrick Padfoot|r. Loot |cRXP_LOOT_Garrick's Head|r (Bounty on Garrick Padfoot)
    .complete 6,1
    .mob Garrick Padfoot
step
    .goto Elwynn Forest,50.69,39.35
    >>Talk to |cRXP_FRIENDLY_Milly Osworth|r
    .turnin 3904 >>Turn in Milly's Harvest
    .accept 3905 >>Accept Grape Manifest
    .target Milly Osworth
step
    .goto Elwynn Forest,49.47,41.59
    >>Talk to |cRXP_FRIENDLY_Brother Neals|r
    .turnin 3905 >>Turn in Grape Manifest
    .target Brother Neals
step
    .goto Elwynn Forest,48.92,41.61
    >>Talk to |cRXP_FRIENDLY_Marshal McBride|r
    .turnin 21 >>Turn in Skirmish at Echo Ridge
    .accept 54 >>Accept Report to Goldshire
    .target Marshal McBride
step
    .goto Elwynn Forest,48.17,42.94
    >>Talk to |cRXP_FRIENDLY_Deputy Willem|r
    .turnin 6 >>Turn in Bounty on Garrick Padfoot
    .target Deputy Willem
step
    .goto Elwynn Forest,43.77,65.80
    >>Talk to |cRXP_FRIENDLY_Innkeeper Farley|r
    .turnin 2158 >>Turn in Rest and Relaxation
    .target Innkeeper Farley
step
    .goto Elwynn Forest,39.85,81.06
    >>Kill |cRXP_ENEMY_Kobold Tunneler|r or |cRXP_ENEMY_Kobold Miner|r. Loot |cRXP_LOOT_Lost Book|r (Book Return)
    >>Kill |cRXP_ENEMY_Nimsy|r (elite, bring help). Loot |cRXP_LOOT_Picture Book: Fun with Elementals|r (Book Return)
    .complete 91775,2
    .complete 91775,1
    .mob Kobold Tunneler
    .mob Kobold Miner
    .mob Nimsy
step
    .goto Elwynn Forest,42.11,65.93
    >>Talk to |cRXP_FRIENDLY_Marshal Dughan|r
    .turnin 54 >>Turn in Report to Goldshire
    .turnin 91775 >>Turn in Book Return
    .target Marshal Dughan
step
    .goto Elwynn Forest,42.11,65.93,0
    >>|cRXP_WARN_The next quests are for level 4 and up. If you're lower, do another zone of your level first|r
    .xp 4
step
    .goto Elwynn Forest,42.11,65.93
    >>Talk to |cRXP_FRIENDLY_Marshal Dughan|r
    .accept 62 >>Accept The Fargodeep Mine
    .target Marshal Dughan
step
    .goto Elwynn Forest,47.46,62.18
    >>Talk to |cRXP_FRIENDLY_Jason Mathers|r
    .accept 99127 >>Accept A Net Disaster
    .target Jason Mathers
step
    .goto Elwynn Forest,47.61,62.32
    >>Talk to |cRXP_FRIENDLY_Lee Brown|r
    .accept 99143 >>Accept Bottles and Baubles
    .target Lee Brown
step
    .goto Elwynn Forest,48.56,63.77
    >>Open |cRXP_PICK_Fishing Trap|r. Loot |cRXP_LOOT_Half-Eaten Fish|r (A Net Disaster)
    .complete 99127,1
step
    .goto Elwynn Forest,47.46,62.18
    >>Talk to |cRXP_FRIENDLY_Jason Mathers|r
    .turnin 99127 >>Turn in A Net Disaster
    .accept 99128 >>Accept Slimy Menace
    .target Jason Mathers
step
    .goto Elwynn Forest,53.97,66.36
    >>Kill |cRXP_ENEMY_Murloc Streamrunner|r (Slimy Menace)
    >>Kill |cRXP_ENEMY_Murloc|r (Slimy Menace)
    >>Open |cRXP_PICK_Junk Pile|r. Loot |cRXP_LOOT_Shiny Junk|r (Bottles and Baubles)
    .complete 99128,2
    .complete 99128,1
    .complete 99143,1
    .mob Murloc Streamrunner
    .mob Murloc
step
    .goto Elwynn Forest,47.61,62.32
    >>Talk to |cRXP_FRIENDLY_Lee Brown|r
    .turnin 99143 >>Turn in Bottles and Baubles
    .target Lee Brown
step
    .goto Elwynn Forest,47.46,62.18
    >>Talk to |cRXP_FRIENDLY_Jason Mathers|r
    .turnin 99128 >>Turn in Slimy Menace
    .accept 99129 >>Accept A Man About a Murloc
    .target Jason Mathers
step
    .goto Elwynn Forest,43.32,65.70
    >>Talk to |cRXP_FRIENDLY_William Pestle|r
    .accept 60 >>Accept Kobold Candles
    .target William Pestle
step
    .goto Elwynn Forest,42.14,67.26
    >>Talk to |cRXP_FRIENDLY_Remy "Two Times"|r
    .turnin 99129 >>Turn in A Man About a Murloc
    .accept 47 >>Accept Gold Dust Exchange
    .accept 99130 >>Accept An Enticing Offer
    .target Remy "Two Times"
step
    .goto Elwynn Forest,34.49,84.25
    >>Talk to |cRXP_FRIENDLY_"Auntie" Bernice Stonefield|r
    .accept 85 >>Accept Lost Necklace (level 5)
    .target "Auntie" Bernice Stonefield
step
    .goto Elwynn Forest,39.85,81.06
    >>Kill |cRXP_ENEMY_Kobold Tunneler|r, |cRXP_ENEMY_Kobold Miner|r or |cRXP_ENEMY_Goldtooth|r. Loot |cRXP_LOOT_Large Candle|r (Kobold Candles)
    >>Kill |cRXP_ENEMY_Kobold Tunneler|r, |cRXP_ENEMY_Kobold Miner|r or |cRXP_ENEMY_Goldtooth|r. Loot |cRXP_LOOT_Gold Dust|r (Gold Dust Exchange)
    >>Scout through the Fargodeep Mine (The Fargodeep Mine)
    .complete 60,1
    .complete 47,1
    .complete 62,1
    .mob Kobold Tunneler
    .mob Kobold Miner
    .mob Goldtooth
step
    .goto Elwynn Forest,43.13,85.72
    >>Talk to |cRXP_FRIENDLY_Billy Maclure|r
    .turnin 85 >>Turn in Lost Necklace
    .accept 86 >>Accept Pie for Billy (level 5)
    .target Billy Maclure
step
    .goto Elwynn Forest,43.15,89.62
    >>Talk to |cRXP_FRIENDLY_Maybell Maclure|r
    .accept 106 >>Accept Young Lovers (level 5)
    .target Maybell Maclure
step
    .goto Elwynn Forest,41.47,87.17
    >>Open |cRXP_PICK_Overgrown Duskweed|r. Loot |cRXP_LOOT_Duskweed Petal|r (An Enticing Offer)
    .complete 99130,2
step
    .goto Elwynn Forest,35.34,87.78
    >>Kill |cRXP_ENEMY_Stonetusk Boar|r or |cRXP_ENEMY_Young Forest Bear|r. Loot |cRXP_LOOT_Vial of Animal Blood|r (An Enticing Offer)
    .complete 99130,1
    .mob Stonetusk Boar
    .mob Young Forest Bear
step
    .goto Elwynn Forest,29.84,86.00
    >>Talk to |cRXP_FRIENDLY_Tommy Joe Stonefield|r
    .turnin 106 >>Turn in Young Lovers
    .accept 111 >>Accept Speak with Gramma (level 5)
    .target Tommy Joe Stonefield
step
    .goto Elwynn Forest,34.94,83.86
    >>Talk to |cRXP_FRIENDLY_Gramma Stonefield|r
    .turnin 111 >>Turn in Speak with Gramma
    .accept 107 >>Accept Note to William (level 5)
    .target Gramma Stonefield
step
    .goto Elwynn Forest,42.14,67.26
    >>Talk to |cRXP_FRIENDLY_Remy "Two Times"|r
    .turnin 99130 >>Turn in An Enticing Offer
    .turnin 47 >>Turn in Gold Dust Exchange
    .accept 99131 >>Accept Baited for Success
    .target Remy "Two Times"
step
    .goto Elwynn Forest,42.11,65.93
    >>Talk to |cRXP_FRIENDLY_Marshal Dughan|r
    .turnin 62 >>Turn in The Fargodeep Mine
    .accept 91777 >>Accept Rare Books
    .target Marshal Dughan
step
    .goto Elwynn Forest,43.32,65.70
    >>Talk to |cRXP_FRIENDLY_William Pestle|r
    .turnin 60 >>Turn in Kobold Candles
    .turnin 107 >>Turn in Note to William
    .accept 61 >>Accept Shipment to Stormwind
    .accept 112 >>Accept Collecting Kelp (level 5)
    .target William Pestle
step
    .goto Elwynn Forest,47.46,62.18
    >>Talk to |cRXP_FRIENDLY_Jason Mathers|r
    .turnin 99131 >>Turn in Baited for Success
    .target Jason Mathers
step
    .goto Elwynn Forest,53.97,66.36
    >>Kill |cRXP_ENEMY_Murloc|r or |cRXP_ENEMY_Murloc Streamrunner|r. Loot |cRXP_LOOT_Crystal Kelp Frond|r (Collecting Kelp)
    .complete 112,1
    .mob Murloc
    .mob Murloc Streamrunner
step
    .goto Elwynn Forest,57.17,76.38
    >>Kill |cRXP_ENEMY_Rockhide Boar|r. Loot |cRXP_LOOT_Chunk of Boar Meat|r (Pie for Billy)
    .complete 86,1
    .mob Rockhide Boar
step
    .goto Elwynn Forest,62.04,55.31
    >>Kill |cRXP_ENEMY_Geosculptor Yip|r (elite, bring help). Loot |cRXP_LOOT_Geomancy for Curious Young Wizards|r (Rare Books)
    .complete 91777,1
    .mob Geosculptor Yip
step
    .goto Elwynn Forest,62.14,48.05
    >>Kill |cRXP_ENEMY_Mother Fang|r (elite, bring help). Loot |cRXP_LOOT_Arcane Explainer: Magical Stuff in Simple Words|r (Rare Books)
    .complete 91777,2
    .mob Mother Fang
step
    .goto Elwynn Forest,49.61,40.41
    >>Talk to |cRXP_FRIENDLY_Brother Paxton|r
    .turnin 91777 >>Turn in Rare Books
    .target Brother Paxton
step
    .goto Elwynn Forest,43.32,65.70
    >>Talk to |cRXP_FRIENDLY_William Pestle|r
    .turnin 112 >>Turn in Collecting Kelp
    .accept 114 >>Accept The Escape (level 5)
    .target William Pestle
step
    .goto Elwynn Forest,34.49,84.25
    >>Talk to |cRXP_FRIENDLY_"Auntie" Bernice Stonefield|r
    .turnin 86 >>Turn in Pie for Billy
    .accept 84 >>Accept Back to Billy (level 5)
    .target "Auntie" Bernice Stonefield
step
    .goto Elwynn Forest,43.15,89.62
    >>Talk to |cRXP_FRIENDLY_Maybell Maclure|r
    .turnin 114 >>Turn in The Escape
    .target Maybell Maclure
step
    .goto Elwynn Forest,43.13,85.72
    >>Talk to |cRXP_FRIENDLY_Billy Maclure|r
    .turnin 84 >>Turn in Back to Billy
    .accept 87 >>Accept Goldtooth (level 5)
    .target Billy Maclure
step
    .goto Elwynn Forest,39.85,81.06
    >>Kill |cRXP_ENEMY_Goldtooth|r. Loot |cRXP_LOOT_Bernice's Necklace|r (Goldtooth)
    .complete 87,1
    .mob Goldtooth
step
    .goto Elwynn Forest,34.49,84.25
    >>Talk to |cRXP_FRIENDLY_"Auntie" Bernice Stonefield|r
    .turnin 87 >>Turn in Goldtooth
    .target "Auntie" Bernice Stonefield
step
    .goto Elwynn Forest,34.66,84.48,0
    >>|cRXP_WARN_The next quests are for level 6 and up. If you're lower, do another zone of your level first|r
    .xp 6
step
    .goto Elwynn Forest,34.66,84.48
    >>Talk to |cRXP_FRIENDLY_Ma Stonefield|r
    .accept 88 >>Accept Princess Must Die!
    .target Ma Stonefield
step
    .goto Elwynn Forest,26.50,86.84
    >>Kill |cRXP_ENEMY_Riverpaw Outrunner|r, |cRXP_ENEMY_Riverpaw Runt|r or |cRXP_ENEMY_Gruff Swiftbite|r until you get |cRXP_LOOT_Gold Pickup Schedule|r, then use it to start the quest
    .mob Riverpaw Outrunner
    .mob Riverpaw Runt
    .mob Gruff Swiftbite
    .collect 1307,1,123
    .use 1307
    .accept 123 >>Accept The Collector (level 7)
step
    .goto Elwynn Forest,42.14,67.26
    >>Talk to |cRXP_FRIENDLY_Remy "Two Times"|r
    .accept 40 >>Accept A Fishy Peril (level 7)
    .target Remy "Two Times"
step
    .goto Elwynn Forest,42.11,65.93
    >>Talk to |cRXP_FRIENDLY_Marshal Dughan|r
    .turnin 123 >>Turn in The Collector
    .turnin 40 >>Turn in A Fishy Peril
    .accept 76 >>Accept The Jasperlode Mine
    .accept 147 >>Accept Manhunt (level 7)
    .accept 35 >>Accept Further Concerns (level 7)
    .target Marshal Dughan
step
    .goto Elwynn Forest,63.20,72.60
    >>Talk to |cRXP_FRIENDLY_Blixie Fitzwink|r
    .accept 91725 >>Accept Stolen Enchanting Supplies (level 7)
    .target Blixie Fitzwink
step
    .goto Elwynn Forest,65.10,69.84
    >>Talk to |cRXP_FRIENDLY_Hamish Bergwort|r
    .accept 91723 >>Accept Delicate Instruments
    .target Hamish Bergwort
step
    .goto Elwynn Forest,62.04,55.31
    >>Kill |cRXP_ENEMY_Kobold Geomancer|r (Delicate Instruments)
    .complete 91723,1
    .mob Kobold Geomancer
step
    .goto Elwynn Forest,65.10,69.84
    >>Talk to |cRXP_FRIENDLY_Hamish Bergwort|r
    .turnin 91723 >>Turn in Delicate Instruments
    .accept 91724 >>Accept Delicate Instruments (level 7)
    .target Hamish Bergwort
step
    .goto Elwynn Forest,66.93,79.86
    >>Kill |cRXP_ENEMY_Princess|r. Loot |cRXP_LOOT_Brass Collar|r (Princess Must Die!)
    .complete 88,1
    .mob Princess
step
    .goto Elwynn Forest,70.67,78.95
    >>Kill |cRXP_ENEMY_Morgan the Collector|r. Loot |cRXP_LOOT_The Collector's Ring|r (Manhunt)
    .complete 147,1
    .mob Morgan the Collector
step
    .goto Elwynn Forest,73.97,72.18
    >>Talk to |cRXP_FRIENDLY_Guard Thomas|r
    .turnin 35 >>Turn in Further Concerns
    .accept 52 >>Accept Protect the Frontier (level 7)
    .accept 37 >>Accept Find the Lost Guards (level 7)
    .target Guard Thomas
step
    .goto Elwynn Forest,72.66,60.34
    >>Click |cRXP_PICK_A half-eaten body|r
    .turnin 37 >>Turn in Find the Lost Guards
    .accept 45 >>Accept Discover Rolf's Fate (level 7)
step
    .goto Elwynn Forest,79.80,55.50
    >>Click |cRXP_PICK_Rolf's corpse|r
    .turnin 45 >>Turn in Discover Rolf's Fate
    .accept 71 >>Accept Report to Thomas (level 7)
step
    .goto Elwynn Forest,79.46,68.79
    >>Talk to |cRXP_FRIENDLY_Sara Timberlain|r
    .accept 83 >>Accept Red Linen Goods
    .target Sara Timberlain
step
    .goto Elwynn Forest,76.54,71.92
    >>Talk to |cRXP_FRIENDLY_Ormin Pelford|r
    .accept 91733 >>Accept Downstream (level 7)
    .target Ormin Pelford
step
    .goto Elwynn Forest,73.97,72.18
    >>Talk to |cRXP_FRIENDLY_Guard Thomas|r
    .turnin 71 >>Turn in Report to Thomas
    .accept 39 >>Accept Deliver Thomas' Report (level 7)
    .target Guard Thomas
step
    .goto Elwynn Forest,74.25,76.34
    >>Open |cRXP_PICK_Waterlogged Saw|r. Loot |cRXP_LOOT_Waterlogged Saw|r (Downstream)
    .complete 91733,2
step
    .goto Elwynn Forest,76.71,82.42
    >>Open |cRXP_PICK_Waterlogged Axe|r. Loot |cRXP_LOOT_Waterlogged Axe|r (Downstream)
    .complete 91733,1
step
    .goto Elwynn Forest,76.41,84.80
    >>Kill |cRXP_ENEMY_Croaky|r until you get |cRXP_LOOT_Croaky's Head|r, then use it to start the quest
    .mob Croaky
    .collect 247826,1,91740
    .use 247826
    .accept 91740 >>Accept Croaky's Head (level 7)
step
    .goto Elwynn Forest,77.29,86.77
    >>Open |cRXP_PICK_Waterlogged Toolbox|r. Loot |cRXP_LOOT_Waterlogged Toolbox|r (Downstream)
    .complete 91733,3
step
    .goto Elwynn Forest,82.06,83.82
    >>Kill |cRXP_ENEMY_Prowler|r (Protect the Frontier)
    .complete 52,1
    .mob Prowler
step
    .goto Elwynn Forest,84.75,79.30
    >>Talk to |cRXP_FRIENDLY_Merell Ross|r
    .turnin 91740 >>Turn in Croaky's Head
    .target Merell Ross
step
    .goto Elwynn Forest,81.38,66.11
    >>Talk to |cRXP_FRIENDLY_Supervisor Raelen|r
    .accept 5545 >>Accept A Bundle of Trouble
    .target Supervisor Raelen
step
    .goto Elwynn Forest,82.47,63.83
    >>Talk to |cRXP_FRIENDLY_Hagar Lowe|r
    .accept 91732 >>Accept Good Steel
    .target Hagar Lowe
step
    .goto Elwynn Forest,80.15,60.03
    >>Open |cRXP_PICK_Bundle of Wood|r. Loot |cRXP_LOOT_Bundle of Wood|r (A Bundle of Trouble)
    .complete 5545,1
step
    .goto Elwynn Forest,74.16,50.94
    >>Kill |cRXP_ENEMY_Defias Rogue Wizard|r (Delicate Instruments)
    .complete 91724,1
    .mob Defias Rogue Wizard
step
    .goto Elwynn Forest,67.99,41.53
    >>Open |cRXP_PICK_Stolen Enchanting Supplies|r. Loot |cRXP_LOOT_Stolen Enchanting Supplies|r (Stolen Enchanting Supplies)
    .complete 91725,1
step
    .goto Elwynn Forest,61.46,51.43
    >>Open |cRXP_PICK_Mining Tools|r. Loot |cRXP_LOOT_Mining Tools|r (Good Steel)
    >>Scout through the Jasperlode Mine (The Jasperlode Mine)
    .complete 91732,1
    .complete 76,1
step
    .goto Elwynn Forest,42.11,65.93
    >>Talk to |cRXP_FRIENDLY_Marshal Dughan|r
    .turnin 39 >>Turn in Deliver Thomas' Report
    .turnin 76 >>Turn in The Jasperlode Mine
    .turnin 147 >>Turn in Manhunt
    .accept 59 >>Accept Cloth and Leather Armor (level 7)
    .accept 239 >>Accept Westbrook Garrison Needs Help!
    .target Marshal Dughan
step
    .goto Elwynn Forest,34.66,84.48
    >>Talk to |cRXP_FRIENDLY_Ma Stonefield|r
    .turnin 88 >>Turn in Princess Must Die!
    .target Ma Stonefield
step
    .goto Elwynn Forest,24.55,74.69
    >>Click |cRXP_PICK_Wanted Poster|r
    .accept 176 >>Accept WANTED: "Hogger"
step
    .goto Elwynn Forest,24.23,74.45
    >>Talk to |cRXP_FRIENDLY_Deputy Rainer|r
    .turnin 239 >>Turn in Westbrook Garrison Needs Help!
    .accept 11 >>Accept Riverpaw Gnoll Bounty
    .target Deputy Rainer
step
    .goto Elwynn Forest,25.80,85.20
    >>Kill |cRXP_ENEMY_Young Forest Bear|r (Protect the Frontier)
    >>Kill |cRXP_ENEMY_Riverpaw Outrunner|r or |cRXP_ENEMY_Riverpaw Runt|r. Loot |cRXP_LOOT_Painted Gnoll Armband|r (Riverpaw Gnoll Bounty)
    .complete 52,2
    .complete 11,1
    .mob Young Forest Bear
    .mob Riverpaw Outrunner
    .mob Riverpaw Runt
step
    .goto Elwynn Forest,25.02,92.90
    >>Kill |cRXP_ENEMY_Hogger|r (elite, bring help). Loot |cRXP_LOOT_Huge Gnoll Claw|r (WANTED: "Hogger")
    .complete 176,1
    .mob Hogger
step
    .goto Elwynn Forest,24.23,74.45
    >>Talk to |cRXP_FRIENDLY_Deputy Rainer|r
    .turnin 11 >>Turn in Riverpaw Gnoll Bounty
    .target Deputy Rainer
step
    .goto Elwynn Forest,24.08,73.20
    >>Talk to |cRXP_FRIENDLY_Sergeant De Vries|r
    .accept 91738 >>Accept An Apple Treat (level 7)
    .target Sergeant De Vries
step
    .goto Elwynn Forest,24.08,73.20,0
    >>Get |cRXP_LOOT_Thunder Applejack|r. Check the quest log for where (An Apple Treat)
    .complete 91738,1
step
    .goto Elwynn Forest,24.08,73.20
    >>Talk to |cRXP_FRIENDLY_Sergeant De Vries|r
    .turnin 91738 >>Turn in An Apple Treat
    .target Sergeant De Vries
step
    .goto Elwynn Forest,26.22,58.72
    >>Kill |cRXP_ENEMY_Defias Bandit|r or |cRXP_ENEMY_Defias Rogue Wizard|r until you get |cRXP_LOOT_Westfall Deed|r, then use it to start the quest
    .mob Defias Bandit
    .mob Defias Rogue Wizard
    .collect 1972,1,184
    .use 1972
    .accept 184 >>Accept Furlbrow's Deed (level 8)
    *Furlbrow's Deed: keep it, you turn it in when you go to Farmer Furlbrow in Westfall
step
    .goto Elwynn Forest,26.22,58.72
    >>Kill |cRXP_ENEMY_Defias Bandit|r or |cRXP_ENEMY_Defias Rogue Wizard|r. Loot |cRXP_LOOT_Red Linen Bandana|r (Red Linen Goods)
    .complete 83,1
    .mob Defias Bandit
    .mob Defias Rogue Wizard
step
    .goto Stormwind City,63.16,74.41
    >>Talk to |cRXP_FRIENDLY_Morgan Pestle|r
    .turnin 61 >>Turn in Shipment to Stormwind
    .target Morgan Pestle
step
    .goto Elwynn Forest,42.11,65.93
    >>Talk to |cRXP_FRIENDLY_Marshal Dughan|r
    .turnin 176 >>Turn in WANTED: "Hogger"
    .target Marshal Dughan
step
    .goto Elwynn Forest,63.20,72.60
    >>Talk to |cRXP_FRIENDLY_Blixie Fitzwink|r
    .turnin 91725 >>Turn in Stolen Enchanting Supplies
    .target Blixie Fitzwink
step
    .goto Elwynn Forest,65.10,69.84
    >>Talk to |cRXP_FRIENDLY_Hamish Bergwort|r
    .turnin 91724 >>Turn in Delicate Instruments
    .target Hamish Bergwort
step
    .goto Elwynn Forest,73.97,72.18
    >>Talk to |cRXP_FRIENDLY_Guard Thomas|r
    .turnin 52 >>Turn in Protect the Frontier
    .accept 46 >>Accept Bounty on Murlocs (level 7)
    .target Guard Thomas
step
    .goto Elwynn Forest,76.54,71.92
    >>Talk to |cRXP_FRIENDLY_Ormin Pelford|r
    .turnin 91733 >>Turn in Downstream
    .target Ormin Pelford
step
    .goto Elwynn Forest,79.46,68.79
    >>Talk to |cRXP_FRIENDLY_Sara Timberlain|r
    .turnin 59 >>Turn in Cloth and Leather Armor
    .turnin 83 >>Turn in Red Linen Goods
    .target Sara Timberlain
step
    .goto Elwynn Forest,81.38,66.11
    >>Talk to |cRXP_FRIENDLY_Supervisor Raelen|r
    .turnin 5545 >>Turn in A Bundle of Trouble
    .target Supervisor Raelen
step
    .goto Elwynn Forest,82.47,63.83
    >>Talk to |cRXP_FRIENDLY_Hagar Lowe|r
    .turnin 91732 >>Turn in Good Steel
    .target Hagar Lowe
step
    .goto Elwynn Forest,79.08,55.79
    >>Kill |cRXP_ENEMY_Elder Finseer|r, |cRXP_ENEMY_Murloc Lurker|r or |cRXP_ENEMY_Murloc Forager|r. Loot |cRXP_LOOT_Torn Murloc Fin|r (Bounty on Murlocs)
    .complete 46,1
    .mob Elder Finseer
    .mob Murloc Lurker
    .mob Murloc Forager
step
    .goto Elwynn Forest,73.97,72.18
    >>Talk to |cRXP_FRIENDLY_Guard Thomas|r
    .turnin 46 >>Turn in Bounty on Murlocs
    .target Guard Thomas
step
    .goto Elwynn Forest,83.38,84.46,0
    >>|cRXP_WARN_The next quests are for level 9 and up. If you're lower, do another zone of your level first|r
    .xp 9
step
    .goto Elwynn Forest,83.38,84.46
    >>Kill |cRXP_ENEMY_Elmpaw|r until you get |cRXP_LOOT_Elmpaw's Head|r, then use it to start the quest
    .mob Elmpaw
    .collect 247862,1,91746
    .use 247862
    .accept 91746 >>Accept Elmpaw's Head
step
    .goto Elwynn Forest,46.24,62.24
    >>Talk to |cRXP_FRIENDLY_Helene Peltskinner|r
    .turnin 91746 >>Turn in Elmpaw's Head
    .target Helene Peltskinner
step
    .goto Elwynn Forest,42.11,65.93
    >>Talk to |cRXP_FRIENDLY_Marshal Dughan|r
    .accept 109 >>Accept Report to Gryan Stoutmantle
    .target Marshal Dughan
    *Report to Gryan Stoutmantle: keep it, you turn it in when you go to Gryan Stoutmantle in Westfall
step
    .goto Elwynn Forest,41.71,65.54,0
    >>|cRXP_WARN_The next quests are for level 15 and up. If you're lower, do another zone of your level first|r
    .xp 15
step
    .goto Elwynn Forest,41.71,65.54
    >>Talk to |cRXP_FRIENDLY_Smith Argus|r
    .turnin -118,1 >>Turn in The Price of Shoes if you have it
    .target Smith Argus
    .isOnQuest 118
step
    .goto Elwynn Forest,41.71,65.54
    >>Talk to |cRXP_FRIENDLY_Smith Argus|r
    .accept 119 >>Accept Return to Verner
    .target Smith Argus
    *Return to Verner: keep it, you turn it in when you go to Verner Osgood in Redridge Mountains
    *Only if you have done The Price of Shoes (118, starts in Redridge Mountains)
    .isQuestTurnedIn 118
step
    .goto Elwynn Forest,65.40,70.10
    >>Click |cRXP_PICK_Library Book|r
    .accept 79092 >>Accept Archmage Theocritus' Research Journal
step
    .goto Elwynn Forest,65.40,70.10
    >>Open |cRXP_PICK_Library Book|r. Loot |cRXP_LOOT_Archmage Theocritus' Research Journal|r (Archmage Theocritus' Research Journal)
    .complete 79092,1
step
    .goto Elwynn Forest,65.22,69.71,0
    >>|cRXP_WARN_The next quests are for level 20 and up. If you're lower, do another zone of your level first|r
    .xp 20
step
    .goto Elwynn Forest,65.22,69.71
    >>Talk to |cRXP_FRIENDLY_Theocritus|r
    .turnin -178,1 >>Turn in Theocritus' Retrieval if you have it
    .accept 94 >>Accept A Watchful Eye
    .target Theocritus
    *A Watchful Eye: keep it, you turn it in when you go to Old Lion Statue in Redridge Mountains
step
    .goto Elwynn Forest,43.77,65.80
    >>Talk to |cRXP_FRIENDLY_Innkeeper Farley|r
    .turnin -69,1 >>Turn in The Legend of Stalvan if you have it
    .target Innkeeper Farley
    .isOnQuest 69
step
    .goto Elwynn Forest,49.61,40.41
    >>Talk to |cRXP_FRIENDLY_Brother Paxton|r
    .turnin -347,1 >>Turn in Rethban Ore if you have it
    .target Brother Paxton
    .isOnQuest 347
step
    .goto Elwynn Forest,49.61,40.41
    >>Talk to |cRXP_FRIENDLY_Brother Paxton|r
    .accept 346 >>Accept Return to Kristoff
    .target Brother Paxton
    *Only if you have done Rethban Ore (347, starts in Redridge Mountains)
    .isQuestTurnedIn 347
step
    .goto Elwynn Forest,49.61,40.41
    >>Talk to |cRXP_FRIENDLY_Brother Paxton|r
    .turnin -344,1 >>Turn in Brother Paxton if you have it
    .target Brother Paxton
    .isOnQuest 344
step
    .goto Elwynn Forest,49.61,40.41
    >>Talk to |cRXP_FRIENDLY_Brother Paxton|r
    .accept 345 >>Accept Ink Supplies
    .target Brother Paxton
    *Ink Supplies: keep it, you turn it in when you go to Foreman Oslow in Redridge Mountains
    *Only if you have done Brother Paxton (344, starts in Stormwind City)
    .isQuestTurnedIn 344
step
    .goto Stormwind City,55.04,54.16
    >>Talk to |cRXP_FRIENDLY_Brother Kristoff|r
    .turnin 346 >>Turn in Return to Kristoff
    .target Brother Kristoff
    .isOnQuest 346
step
    .goto Stormwind City,48.94,86.54
    >>Talk to |cRXP_FRIENDLY_Garion Wendell|r
    .turnin 79092 >>Turn in Archmage Theocritus' Research Journal
    .target Garion Wendell
]])

-- Source: guides/alliance/zones/06_40_Darnassus.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 1-10
<< Alliance
#name 06-40 Darnassus (A)
#displayname 6-40 Darnassus
#next 17-35 Duskwood (A)

step
    .goto Darnassus,31.24,84.51,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Absent Minded Prospector: from Archaeologist Hollee in Darkshore
    *Velinde Starsong: from Sentinel Melyria Frostshadow in Ashenvale
    +On my way
step
    .goto Darnassus,39.65,89.54
    >>Talk to |cRXP_FRIENDLY_Sentinel Dalia Sunblade|r
    .accept 98067 >>Accept Eyes of the Sentinels
    .target Sentinel Dalia Sunblade
step
    .goto Darnassus,28.94,45.80
    >>Talk to |cRXP_FRIENDLY_Sister Aquinne|r
    .turnin -98391,1 >>Turn in The Sisterhood of Elune if you have it
    .accept 2519 >>Accept The Temple of the Moon
    .target Sister Aquinne
step
    .goto Darnassus,41.04,43.55
    >>Do what the quest log asks here (Eyes of the Sentinels)
    .complete 98067,2
    .use 279378
step
    .goto Darnassus,38.18,21.64
    >>Talk to |cRXP_FRIENDLY_Rellian Greenspyre|r
    .turnin -923,1 >>Turn in Tumors if you have it
    .target Rellian Greenspyre
    .isOnQuest 923
step
    .goto Darnassus,38.18,21.64
    >>Talk to |cRXP_FRIENDLY_Rellian Greenspyre|r
    .accept 2498 >>Accept Return to Denalan
    .target Rellian Greenspyre
    *Only if you have done Tumors (923, starts in Darnassus)
    .isQuestTurnedIn 923
step
    .goto Darnassus,33.39,16.77
    >>Do what the quest log asks here (Eyes of the Sentinels)
    .complete 98067,1
    .use 279378
step
    .goto Darnassus,34.81,9.26
    >>Talk to |cRXP_FRIENDLY_Arch Druid Fandral Staghelm|r
    .turnin -935,1 >>Turn in Crown of the Earth if you have it
    .target Arch Druid Fandral Staghelm
    .isOnQuest 935
step
    .goto Darnassus,34.81,9.26
    >>Talk to |cRXP_FRIENDLY_Arch Druid Fandral Staghelm|r
    .accept 98046 >>Accept Crown of the Earth
    .target Arch Druid Fandral Staghelm
    *Only if you have done Crown of the Earth (935, starts in Teldrassil)
    .isQuestTurnedIn 935
step
    .goto Darnassus,66.46,15.35
    >>Do what the quest log asks here (Eyes of the Sentinels)
    .complete 98067,3
    .use 279378
step
    .goto Darnassus,89.14,34.76
    >>Do what the quest log asks here (Eyes of the Sentinels)
    .complete 98067,4
    .use 279378
step
    .goto Teldrassil,60.90,68.49
    >>Talk to |cRXP_FRIENDLY_Denalan|r
    .turnin 2498 >>Turn in Return to Denalan
    .target Denalan
    .isOnQuest 2498
step
    .goto Darnassus,40.35,88.68
    >>Talk to |cRXP_FRIENDLY_Lariia|r
    .turnin 98046 >>Turn in Crown of the Earth
    .target Lariia
    .isOnQuest 98046
step
    .goto Darnassus,40.35,88.68
    >>Talk to |cRXP_FRIENDLY_Lariia|r
    .accept 98065 >>Accept Crown of the Earth
    .target Lariia
    .isQuestTurnedIn 98046
step
    .goto Darnassus,39.65,89.54
    >>Talk to |cRXP_FRIENDLY_Sentinel Dalia Sunblade|r
    .turnin 98067 >>Turn in Eyes of the Sentinels
    .target Sentinel Dalia Sunblade
step
    .goto Darnassus,39.10,81.59
    >>Talk to |cRXP_FRIENDLY_Tyrande Whisperwind|r
    .turnin 98065 >>Turn in Crown of the Earth
    .target Tyrande Whisperwind
    .isOnQuest 98065
step
    .goto Darnassus,36.65,85.93
    >>Talk to |cRXP_FRIENDLY_Priestess A'moora|r
    .turnin 2519 >>Turn in The Temple of the Moon
    .target Priestess A'moora
step
    .goto Darnassus,36.65,85.93,0
    >>|cRXP_WARN_The next quests are for level 9 and up. If you're lower, do another zone of your level first|r
    .xp 9
step
    .goto Darnassus,36.65,85.93
    >>Talk to |cRXP_FRIENDLY_Priestess A'moora|r
    .turnin -2518,1 >>Turn in Tears of the Moon if you have it
    .target Priestess A'moora
    .isOnQuest 2518
step
    .goto Darnassus,36.65,85.93
    >>Talk to |cRXP_FRIENDLY_Priestess A'moora|r
    .accept 2520 >>Accept Sathrah's Sacrifice
    .target Priestess A'moora
    *Only if you have done Tears of the Moon (2518, starts in Darnassus)
    .isQuestTurnedIn 2518
step
    .goto Darnassus,39.18,85.59
    >>Go to |cRXP_PICK_Temple of the Moon Fountain|r and do what the quest asks (Sathrah's Sacrifice)
    .complete 2520,1
    .use 8155
    .isOnQuest 2520
step << NightElf
    .goto Darnassus,70.68,45.38
    >>Talk to |cRXP_FRIENDLY_Mydrannul|r
    .accept 6344 >>Accept Nessa Shadowsong (level 10) << NightElf
    .target Mydrannul
step << NightElf
    .goto Teldrassil,56.26,92.44
    >>Talk to |cRXP_FRIENDLY_Nessa Shadowsong|r
    .turnin 6344 >>Turn in Nessa Shadowsong << NightElf
    .turnin -6343,1 >>Turn in Return to Nessa if you have it << NightElf
    .target Nessa Shadowsong
step
    .goto Darnassus,36.65,85.93
    >>Talk to |cRXP_FRIENDLY_Priestess A'moora|r
    .turnin 2520 >>Turn in Sathrah's Sacrifice
    .target Priestess A'moora
    .isOnQuest 2520
step
    .goto Darnassus,31.24,84.51,0
    >>|cRXP_WARN_The next quests are for level 14 and up. If you're lower, do another zone of your level first|r
    .xp 14
step
    .goto Darnassus,31.24,84.51
    >>Talk to |cRXP_FRIENDLY_Chief Archaeologist Greywhisker|r
    .turnin -741,1 >>Turn in The Absent Minded Prospector if you have it
    .accept 730 >>Accept Trouble In Darkshore?
    .target Chief Archaeologist Greywhisker
    *Trouble In Darkshore?: keep it, you turn it in when you go to Archaeologist Hollee in Darkshore
step
    .goto Darnassus,31.24,84.51
    >>Talk to |cRXP_FRIENDLY_Chief Archaeologist Greywhisker|r
    .accept 942 >>Accept The Absent Minded Prospector (level 15)
    .target Chief Archaeologist Greywhisker
    *The Absent Minded Prospector: keep it, you turn it in when you go to Archaeologist Flagongut in Wetlands
    *Only if you have done The Absent Minded Prospector (741, starts in Darkshore)
    .isQuestTurnedIn 741
step
    .goto Darnassus,34.81,9.26
    >>Talk to |cRXP_FRIENDLY_Arch Druid Fandral Staghelm|r
    .turnin -940,1 >>Turn in Teldrassil if you have it
    .target Arch Druid Fandral Staghelm
    .isOnQuest 940
step
    .goto Darnassus,34.81,9.26
    >>Talk to |cRXP_FRIENDLY_Arch Druid Fandral Staghelm|r
    .accept 952 >>Accept Grove of the Ancients
    .target Arch Druid Fandral Staghelm
    *Grove of the Ancients: keep it, you turn it in when you go to Onu in Darkshore
    *Only if you have done Teldrassil (940, starts in Teldrassil)
    .isQuestTurnedIn 940
step
    .goto Darnassus,55.24,23.99,0
    >>|cRXP_WARN_The next quests are for level 21 and up. If you're lower, do another zone of your level first|r
    .xp 21
step
    .goto Darnassus,55.24,23.99
    >>Talk to |cRXP_FRIENDLY_Argent Guard Manados|r
    .accept 1199 >>Accept Twilight Falls
    .target Argent Guard Manados
    *Twilight Falls: done inside Blackfathom Deeps. Pick it up now, finish it with a group
step
    .goto Darnassus,55.36,25.03
    >>Talk to |cRXP_FRIENDLY_Dawnwatcher Shaedlass|r
    .accept 1198 >>Accept In Search of Thaelrid
    .target Dawnwatcher Shaedlass
    *In Search of Thaelrid: keep it, you turn it in when you go to Argent Guard Thaelrid in Blackfathom Deeps
    *In Search of Thaelrid: a quest of Blackfathom Deeps, done there or close by
step
    .goto Darnassus,39.10,81.59
    >>Talk to |cRXP_FRIENDLY_Tyrande Whisperwind|r
    .turnin -1081,1 >>Turn in Reception from Tyrande if you have it
    .target Tyrande Whisperwind
    .isOnQuest 1081
step
    .goto Darnassus,59.51,45.38,0
    >>|cRXP_WARN_The next quests are for level 27 and up. If you're lower, do another zone of your level first|r
    .xp 27
step
    .goto Darnassus,59.51,45.38
    >>Talk to |cRXP_FRIENDLY_Mathiel|r
    .accept 2925 >>Accept Klockmort's Essentials
    .target Mathiel
    *Klockmort's Essentials: keep it, you turn it in when you go to Klockmort Spannerspan in Ironforge
    *Klockmort's Essentials: a quest of Gnomeregan, done there or close by
step
    .goto Darnassus,61.77,39.18
    >>Talk to |cRXP_FRIENDLY_Thyn'tel Bladeweaver|r
    .turnin -1037,1 >>Turn in Velinde Starsong if you have it
    .target Thyn'tel Bladeweaver
    .isOnQuest 1037
step
    .goto Darnassus,61.77,39.18
    >>Talk to |cRXP_FRIENDLY_Thyn'tel Bladeweaver|r
    .accept 1038 >>Accept Velinde's Effects
    .target Thyn'tel Bladeweaver
    *Only if you have done Velinde Starsong (1037, starts in Ashenvale)
    .isQuestTurnedIn 1037
step
    .goto Darnassus,61.77,39.18
    >>Talk to |cRXP_FRIENDLY_Thyn'tel Bladeweaver|r
    .turnin -1044,1 >>Turn in Answered Questions if you have it
    .target Thyn'tel Bladeweaver
    .isOnQuest 1044
step
    .goto Darnassus,62.29,83.29
    >>Open |cRXP_PICK_Velinde's Locker|r. Loot |cRXP_LOOT_Velinde's Journal|r (Velinde's Effects)
    .complete 1038,1
    .isOnQuest 1038
step
    .goto Darnassus,61.77,39.18
    >>Talk to |cRXP_FRIENDLY_Thyn'tel Bladeweaver|r
    .turnin 1038 >>Turn in Velinde's Effects
    .target Thyn'tel Bladeweaver
    .isOnQuest 1038
step
    .goto Darnassus,61.77,39.18
    >>Talk to |cRXP_FRIENDLY_Thyn'tel Bladeweaver|r
    .accept 1039 >>Accept The Barrens Port
    .target Thyn'tel Bladeweaver
    *The Barrens Port: keep it, you turn it in when you go to Wharfmaster Dizzywig in The Barrens
    .isQuestTurnedIn 1038
step
    .goto Darnassus,38.69,15.84,0
    >>|cRXP_WARN_The next quests are for level 40 and up. If you're lower, do another zone of your level first|r
    .xp 40
step << NightElf
    .goto Darnassus,38.69,15.84
    >>Talk to |cRXP_FRIENDLY_Jartsam|r
    .accept 97074 >>Accept Learning to Ride << NightElf
    .target Jartsam
step << NightElf
    .goto Darnassus,38.69,15.84
    >>Talk to |cRXP_FRIENDLY_Jartsam|r again (Learning to Ride)
    .complete 97074,1
    .target Jartsam
step << NightElf
    .goto Darnassus,38.28,15.36
    >>Talk to |cRXP_FRIENDLY_Lelanai|r
    .turnin 97074 >>Turn in Learning to Ride << NightElf
    .target Lelanai
step
    .goto Darnassus,39.10,81.59
    >>Talk to |cRXP_FRIENDLY_Tyrande Whisperwind|r
    .turnin -2972,1 >>Turn in Doling Justice if you have it
    .target Tyrande Whisperwind
    .isOnQuest 2972
]])

-- Source: guides/alliance/zones/09_21_Darkshore.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 1-10
<< Alliance
#name 09-21 Darkshore (A)
#displayname 9-21 Darkshore
#next 18-32 Ashenvale (A)

step
    .goto Darkshore,37.44,41.84,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Trouble In Darkshore?: from Chief Archaeologist Greywhisker in Darnassus
    *Business in Auberdine: from Borgus Steelhand in Stormwind City
    *The Tower of Althalaxx: from Delgren the Purifier in Ashenvale
    +On my way
step
    .goto Darkshore,37.40,40.13
    >>Talk to |cRXP_FRIENDLY_Thundris Windweaver|r
    .accept 954 >>Accept Bashal'Aran
    .accept 958 >>Accept Tools of the Highborne
    .target Thundris Windweaver
step
    .goto Darkshore,36.97,44.13
    >>Talk to |cRXP_FRIENDLY_Wizbang Cranktoggle|r
    .accept 983 >>Accept Buzzbox 827
    .target Wizbang Cranktoggle
step
    .goto Darkshore,40.30,59.73
    >>Talk to |cRXP_FRIENDLY_Sentinel Tysha Moonblade|r
    .accept 953 >>Accept The Fall of Ameth'Aran
    .target Sentinel Tysha Moonblade
step
    .goto Darkshore,43.30,58.68
    >>Go to |cRXP_PICK_The Lay of Ameth'Aran|r and do what the quest asks (The Fall of Ameth'Aran)
    >>Kill |cRXP_ENEMY_Writhing Highborne|r, |cRXP_ENEMY_Wailing Highborne|r or |cRXP_ENEMY_Cursed Highborne|r. Loot |cRXP_LOOT_Highborne Relic|r (Tools of the Highborne)
    .complete 953,1
    .complete 958,1
    .mob Writhing Highborne
    .mob Wailing Highborne
    .mob Cursed Highborne
step
    .goto Darkshore,42.65,63.14
    >>Go to |cRXP_PICK_The Fall of Ameth'Aran|r and do what the quest asks (The Fall of Ameth'Aran)
    .complete 953,2
step
    .goto Darkshore,40.30,59.73
    >>Talk to |cRXP_FRIENDLY_Sentinel Tysha Moonblade|r
    .turnin 953 >>Turn in The Fall of Ameth'Aran
    .target Sentinel Tysha Moonblade
step
    .goto Darkshore,35.56,50.73
    >>Kill |cRXP_ENEMY_Pygmy Tide Crawler|r or |cRXP_ENEMY_Young Reef Crawler|r. Loot |cRXP_LOOT_Crawler Leg|r (Buzzbox 827)
    .complete 983,1
    .mob Pygmy Tide Crawler
    .mob Young Reef Crawler
step
    .goto Darkshore,36.64,46.26
    >>Click |cRXP_PICK_Buzzbox 827|r
    .turnin 983 >>Turn in Buzzbox 827
    .accept 1001 >>Accept Buzzbox 411
step
    .goto Darkshore,37.40,40.13
    >>Talk to |cRXP_FRIENDLY_Thundris Windweaver|r
    .turnin 958 >>Turn in Tools of the Highborne
    .target Thundris Windweaver
step
    .goto Darkshore,33.64,35.74
    >>Kill |cRXP_ENEMY_Darkshore Thresher|r. Loot |cRXP_LOOT_Thresher Eye|r (Buzzbox 411)
    .complete 1001,1
    .mob Darkshore Thresher
step
    .goto Darkshore,41.96,28.62
    >>Click |cRXP_PICK_Buzzbox 411|r
    .turnin 1001 >>Turn in Buzzbox 411
step
    .goto Darkshore,44.28,36.37
    >>Find the source of the strange blue aura in the ruins of Bashal'Aran. (Bashal'Aran)
    .complete 954,1
step
    .goto Darkshore,44.17,36.29
    >>Talk to |cRXP_FRIENDLY_Asterion|r
    .turnin 954 >>Turn in Bashal'Aran
    .accept 955 >>Accept Bashal'Aran
    .target Asterion
step
    .goto Darkshore,46.00,38.32
    >>Kill |cRXP_ENEMY_Wild Grell|r or |cRXP_ENEMY_Vile Sprite|r. Loot |cRXP_LOOT_Grell Earring|r (Bashal'Aran)
    .complete 955,1
    .mob Wild Grell
    .mob Vile Sprite
step
    .goto Darkshore,44.17,36.29
    >>Talk to |cRXP_FRIENDLY_Asterion|r
    .turnin 955 >>Turn in Bashal'Aran
    .target Asterion
step
    .goto Darkshore,44.17,36.29,0
    >>|cRXP_WARN_The next quests are for level 10 and up. If you're lower, do another zone of your level first|r
    .xp 10
step
    .goto Darkshore,44.17,36.29
    >>Talk to |cRXP_FRIENDLY_Asterion|r
    .accept 956 >>Accept Bashal'Aran
    .target Asterion
step
    .goto Darkshore,47.28,37.68
    >>Kill |cRXP_ENEMY_Deth'ryll Satyr|r. Loot |cRXP_LOOT_Ancient Moonstone Seal|r (Bashal'Aran)
    .complete 956,1
    .mob Deth'ryll Satyr
step
    .goto Darkshore,44.17,36.29
    >>Talk to |cRXP_FRIENDLY_Asterion|r
    .turnin 956 >>Turn in Bashal'Aran
    .accept 957 >>Accept Bashal'Aran
    .target Asterion
step
    .goto Darkshore,41.96,28.62
    >>Click |cRXP_PICK_Buzzbox 411|r
    .accept 1002 >>Accept Buzzbox 323
step
    .goto Darkshore,37.70,43.41
    >>Talk to |cRXP_FRIENDLY_Sentinel Glynda Nal'Shea|r
    .accept 4811 >>Accept The Red Crystal (level 12)
    .target Sentinel Glynda Nal'Shea
step
    .goto Darkshore,37.22,44.22
    >>Click |cRXP_PICK_WANTED: Murkdeep!|r
    .accept 98025 >>Accept WANTED: Jai'vhanel
step
    .goto Darkshore,36.62,45.59
    >>Talk to |cRXP_FRIENDLY_Gwennyth Bly'Leggonde|r
    .accept 3524 >>Accept Washed Ashore (level 11)
    .target Gwennyth Bly'Leggonde
step
    .goto Darkshore,39.37,43.48
    >>Talk to |cRXP_FRIENDLY_Terenthis|r
    .accept 984 >>Accept How Big a Threat?
    .target Terenthis
step
    .goto Darkshore,47.24,48.68
    >>Locate the large, red crystal on Darkshore's eastern mountain range (The Red Crystal)
    >>Go to |cRXP_PICK_Mysterious Red Crystal|r and do what the quest asks (The Red Crystal)
    .complete 4811,1
    .complete 4811,2
step
    .goto Darkshore,44.59,55.68
    >>Kill |cRXP_ENEMY_Moonstalker Runt|r. Loot |cRXP_LOOT_Moonstalker Fang|r (Buzzbox 323)
    .complete 1002,1
    .mob Moonstalker Runt
step
    .goto Darkshore,44.64,58.61
    >>Kill |cRXP_ENEMY_Jai'vhanel|r. Loot |cRXP_LOOT_Feather of Jai'vhanel|r (WANTED: Jai'vhanel)
    .complete 98025,1
    .mob Jai'vhanel
step
    .goto Darkshore,42.37,61.82
    >>Go to |cRXP_PICK_Ancient Flame|r and do what the quest asks (Bashal'Aran)
    .complete 957,1
    .use 5338
step
    .goto Darkshore,39.86,53.89
    >>Find a corrupt furbolg camp (How Big a Threat?)
    .complete 984,1
step
    .goto Darkshore,36.37,50.92
    >>Open |cRXP_PICK_Beached Sea Creature|r. Loot |cRXP_LOOT_Sea Creature Bones|r (Washed Ashore)
    .complete 3524,1
step
    .goto Darkshore,36.62,45.59
    >>Talk to |cRXP_FRIENDLY_Gwennyth Bly'Leggonde|r
    .turnin 3524 >>Turn in Washed Ashore
    .accept 4681 >>Accept Washed Ashore (level 11)
    .target Gwennyth Bly'Leggonde
step
    .goto Darkshore,36.10,44.93
    >>Talk to |cRXP_FRIENDLY_Gubber Blump|r
    .accept 1141 >>Accept The Family and the Fishing Pole
    .target Gubber Blump
step
    .goto Darkshore,31.82,46.31
    >>Open |cRXP_PICK_Skeletal Sea Turtle|r. Loot |cRXP_LOOT_Sea Turtle Remains|r (Washed Ashore)
    .complete 4681,1
step
    .goto Darkshore,35.71,44.68
    >>Bring |cRXP_LOOT_Darkshore Grouper|r: from the auction house, a vendor or a profession (The Family and the Fishing Pole)
    .complete 1141,1
step
    .goto Darkshore,36.10,44.93
    >>Talk to |cRXP_FRIENDLY_Gubber Blump|r
    .turnin 1141 >>Turn in The Family and the Fishing Pole
    .target Gubber Blump
step
    .goto Darkshore,36.62,45.59
    >>Talk to |cRXP_FRIENDLY_Gwennyth Bly'Leggonde|r
    .turnin 4681 >>Turn in Washed Ashore
    .target Gwennyth Bly'Leggonde
step
    .goto Darkshore,37.70,43.41
    >>Talk to |cRXP_FRIENDLY_Sentinel Glynda Nal'Shea|r
    .turnin 4811 >>Turn in The Red Crystal
    .turnin 98025 >>Turn in WANTED: Jai'vhanel
    .accept 4812 >>Accept As Water Cascades (level 12)
    .target Sentinel Glynda Nal'Shea
step
    .goto Darkshore,37.78,44.03
    >>Open |cRXP_PICK_Auberdine Moonwell|r. Loot |cRXP_LOOT_Moonwell Water Tube|r. You need |cRXP_LOOT_Empty Water Tube|r for this, which the quest gives you (As Water Cascades)
    .complete 4812,1
    .use 14338
step
    .goto Darkshore,38.84,43.42
    >>Talk to |cRXP_FRIENDLY_Tharnariun Treetender|r
    .accept 2118 >>Accept Plagued Lands
    .target Tharnariun Treetender
step
    .goto Darkshore,39.37,43.48
    >>Talk to |cRXP_FRIENDLY_Terenthis|r
    .turnin 984 >>Turn in How Big a Threat?
    .accept 985 >>Accept How Big a Threat?
    .accept 4761 >>Accept Thundris Windweaver (level 11)
    .target Terenthis
step
    .goto Darkshore,37.40,40.13
    >>Talk to |cRXP_FRIENDLY_Thundris Windweaver|r
    .turnin 4761 >>Turn in Thundris Windweaver
    .accept 4762 >>Accept The Cliffspring River (level 11)
    .target Thundris Windweaver
step
    .goto Darkshore,41.93,31.53
    >>Click |cRXP_PICK_Beached Sea Creature|r
    .accept 4723 >>Accept Beached Sea Creature (level 11)
step
    .goto Darkshore,44.19,20.60
    >>Click |cRXP_PICK_Beached Sea Turtle|r
    .accept 4725 >>Accept Beached Sea Turtle (level 12)
step
    .goto Darkshore,53.11,18.08
    >>Click |cRXP_PICK_Beached Sea Turtle|r
    .accept 4727 >>Accept Beached Sea Turtle (level 12)
step
    .goto Darkshore,51.29,24.57
    >>Click |cRXP_PICK_Buzzbox 323|r
    .turnin 1002 >>Turn in Buzzbox 323
step
    .goto Darkshore,50.84,25.63
    >>Open |cRXP_PICK_Cliffspring River Waterfall|r. Loot |cRXP_LOOT_Cliffspring River Sample|r. You need |cRXP_LOOT_Empty Sampling Tube|r for this, which the quest gives you (The Cliffspring River)
    .complete 4762,1
    .use 12350
step
    .goto Darkshore,44.17,36.29
    >>Talk to |cRXP_FRIENDLY_Asterion|r
    .turnin 957 >>Turn in Bashal'Aran
    .target Asterion
step
    .goto Darkshore,47.32,48.68
    >>Click |cRXP_PICK_Mysterious Red Crystal|r
    .turnin 4812 >>Turn in As Water Cascades
    .accept 4813 >>Accept The Fragments Within (level 12)
step
    .goto Darkshore,45.94,90.29
    >>Talk to |cRXP_FRIENDLY_Sentinel Aynasha|r
    .accept 5713 >>Accept One Shot. One Kill.
    .target Sentinel Aynasha
step
    .goto Darkshore,45.87,90.42
    >>Protect Aynasha (One Shot. One Kill.)
    *One Shot. One Kill.: keep it, you turn it in when you go to Sentinel Onaeya in Ashenvale
    .complete 5713,1
step
    .goto Darkshore,38.66,72.84
    >>Go to |cRXP_PICK_Rabid Thistle Bear|r and do what the quest asks (Plagued Lands)
    .complete 2118,1
    .use 7586
    .target Rabid Thistle Bear
step
    .goto Darkshore,36.01,70.88
    >>Click |cRXP_PICK_Beached Sea Creature|r
    .accept 4728 >>Accept Beached Sea Creature (level 12)
step
    .goto Darkshore,37.09,62.18
    >>Click |cRXP_PICK_Beached Sea Turtle|r
    .accept 4722 >>Accept Beached Sea Turtle (level 11)
step
    .goto Darkshore,39.94,54.61
    >>Kill |cRXP_ENEMY_Blackwood Windtalker|r (How Big a Threat?)
    >>Kill |cRXP_ENEMY_Blackwood Pathfinder|r (How Big a Threat?)
    .complete 985,2
    .complete 985,1
    .mob Blackwood Windtalker
    .mob Blackwood Pathfinder
step
    .goto Darkshore,36.62,45.59
    >>Talk to |cRXP_FRIENDLY_Gwennyth Bly'Leggonde|r
    .turnin 4722 >>Turn in Beached Sea Turtle
    .turnin 4728 >>Turn in Beached Sea Creature
    .turnin 4723 >>Turn in Beached Sea Creature
    .turnin 4725 >>Turn in Beached Sea Turtle
    .turnin 4727 >>Turn in Beached Sea Turtle
    .target Gwennyth Bly'Leggonde
step << NightElf
    .goto Darkshore,36.77,44.28
    >>Talk to |cRXP_FRIENDLY_Laird|r
    .turnin -6342,1 >>Turn in Flight to Auberdine if you have it << NightElf
    .target Laird
    .isOnQuest 6342
step << NightElf
    .goto Darkshore,36.77,44.28
    >>Talk to |cRXP_FRIENDLY_Laird|r
    .accept 6343 >>Accept Return to Nessa << NightElf
    .target Laird
    *Return to Nessa: keep it, you turn it in when you go to Nessa Shadowsong in Teldrassil
    *Only if you have done Flight to Auberdine (6342, starts in Teldrassil)
    .isQuestTurnedIn 6342
step
    .goto Darkshore,37.70,43.41
    >>Talk to |cRXP_FRIENDLY_Sentinel Glynda Nal'Shea|r
    .turnin 4813 >>Turn in The Fragments Within
    .target Sentinel Glynda Nal'Shea
step
    .goto Darkshore,38.84,43.42
    >>Talk to |cRXP_FRIENDLY_Tharnariun Treetender|r
    .turnin 2118 >>Turn in Plagued Lands
    .target Tharnariun Treetender
step
    .goto Darkshore,39.37,43.48
    >>Talk to |cRXP_FRIENDLY_Terenthis|r
    .turnin 985 >>Turn in How Big a Threat?
    .target Terenthis
step
    .goto Darkshore,37.40,40.13
    >>Talk to |cRXP_FRIENDLY_Thundris Windweaver|r
    .turnin 4762 >>Turn in The Cliffspring River
    .target Thundris Windweaver
step
    .goto Darkshore,37.40,40.13,0
    >>|cRXP_WARN_The next quests are for level 13 and up. If you're lower, do another zone of your level first|r
    .xp 13
step
    .goto Darkshore,37.40,40.13
    >>Talk to |cRXP_FRIENDLY_Thundris Windweaver|r
    .turnin -97926,1 >>Turn in Making Do if you have it
    .accept 4763 >>Accept The Blackwood Corrupted (level 15)
    .accept 97914 >>Accept Expanding Horizons
    .target Thundris Windweaver
    *Expanding Horizons: keep it, you turn it in when you go to Baros Alexston in Stormwind City
step
    .goto Darkshore,38.11,41.17
    >>Talk to |cRXP_FRIENDLY_Gorbold Steelhand|r
    .turnin -97894,1 >>Turn in Business in Auberdine if you have it
    .accept 982 >>Accept Deep Ocean, Vast Sea
    .target Gorbold Steelhand
step
    .goto Darkshore,38.84,43.42
    >>Talk to |cRXP_FRIENDLY_Tharnariun Treetender|r
    .accept 2138 >>Accept Cleansing of the Infected
    .target Tharnariun Treetender
step
    .goto Darkshore,37.22,44.22
    >>Click |cRXP_PICK_WANTED: Murkdeep!|r
    .accept 4740 >>Accept WANTED: Murkdeep! (level 15)
step
    .goto Darkshore,38.66,72.84
    >>Kill |cRXP_ENEMY_Rabid Thistle Bear|r (Cleansing of the Infected)
    .complete 2138,1
    .mob Rabid Thistle Bear
step
    .goto Darkshore,36.44,76.51
    >>Kill |cRXP_ENEMY_Murkdeep|r (WANTED: Murkdeep!)
    .complete 4740,1
    .mob Murkdeep
step
    .goto Darkshore,32.69,80.79
    >>Click |cRXP_PICK_Beached Sea Creature|r
    .accept 4730 >>Accept Beached Sea Creature
step
    .goto Darkshore,36.10,44.93
    >>Talk to |cRXP_FRIENDLY_Gubber Blump|r
    .accept 1138 >>Accept Fruit of the Sea (level 15)
    .target Gubber Blump
step
    .goto Darkshore,35.74,43.71
    >>Talk to |cRXP_FRIENDLY_Cerellean Whiteclaw|r
    .accept 963 >>Accept For Love Eternal
    .target Cerellean Whiteclaw
step
    .goto Darkshore,37.32,43.64
    >>Talk to |cRXP_FRIENDLY_Barithras Moonshade|r
    .accept 947 >>Accept Cave Mushrooms
    .target Barithras Moonshade
step
    .goto Darkshore,37.70,43.41
    >>Talk to |cRXP_FRIENDLY_Sentinel Glynda Nal'Shea|r
    .turnin 4740 >>Turn in WANTED: Murkdeep!
    .target Sentinel Glynda Nal'Shea
step
    .goto Darkshore,38.84,43.42
    >>Talk to |cRXP_FRIENDLY_Tharnariun Treetender|r
    .turnin 2138 >>Turn in Cleansing of the Infected
    .accept 2139 >>Accept Tharnariun's Hope
    .target Tharnariun Treetender
step
    .goto Darkshore,39.05,43.55
    >>Talk to |cRXP_FRIENDLY_Sentinel Elissa Starbreeze|r
    .accept 965 >>Accept The Tower of Althalaxx
    .target Sentinel Elissa Starbreeze
step
    .goto Darkshore,51.48,38.26
    >>Kill |cRXP_ENEMY_Den Mother|r (Tharnariun's Hope)
    .complete 2139,1
    .mob Den Mother
step
    .goto Darkshore,52.48,33.39
    >>Open |cRXP_PICK_Xabraxxis' Demon Bag|r. Loot |cRXP_LOOT_Talisman of Corruption|r. You need |cRXP_LOOT_Empty Cleansing Bowl|r for this, which the quest gives you (The Blackwood Corrupted)
    .complete 4763,1
    .use 12346
step
    .goto Darkshore,55.58,36.05
    >>Open |cRXP_PICK_Death Cap|r. Loot |cRXP_LOOT_Death Cap|r (Cave Mushrooms)
    >>Open |cRXP_PICK_Scaber Stalk|r. Loot |cRXP_LOOT_Scaber Stalk|r (Cave Mushrooms)
    .complete 947,2
    .complete 947,1
step
    .goto Darkshore,54.97,24.89
    >>Talk to |cRXP_FRIENDLY_Balthule Shadowstrike|r
    .turnin 965 >>Turn in The Tower of Althalaxx
    .accept 966 >>Accept The Tower of Althalaxx
    .target Balthule Shadowstrike
step
    .goto Darkshore,56.52,26.87
    >>Kill |cRXP_ENEMY_Dark Strand Fanatic|r. Loot |cRXP_LOOT_Worn Parchment|r (The Tower of Althalaxx)
    .complete 966,1
    .mob Dark Strand Fanatic
step
    .goto Darkshore,54.97,24.89
    >>Talk to |cRXP_FRIENDLY_Balthule Shadowstrike|r
    .turnin 966 >>Turn in The Tower of Althalaxx
    .accept 967 >>Accept The Tower of Althalaxx
    .target Balthule Shadowstrike
    *The Tower of Althalaxx: keep it, you turn it in when you go to Delgren the Purifier in Ashenvale
step
    .goto Darkshore,54.03,18.94
    >>Kill |cRXP_ENEMY_Encrusted Tide Crawler|r or |cRXP_ENEMY_Reef Crawler|r. Loot |cRXP_LOOT_Fine Crab Chunks|r (Fruit of the Sea)
    .complete 1138,1
    .mob Encrusted Tide Crawler
    .mob Reef Crawler
step
    .goto Darkshore,51.29,24.57
    >>Click |cRXP_PICK_Buzzbox 323|r
    .accept 1003 >>Accept Buzzbox 525
step
    .goto Darkshore,39.63,27.46
    >>Open |cRXP_PICK_Mist Veil's Lockbox|r. Loot |cRXP_LOOT_Mist Veil's Lockbox|r (Deep Ocean, Vast Sea)
    .complete 982,2
step
    .goto Darkshore,38.24,28.80
    >>Open |cRXP_PICK_Silver Dawning's Lockbox|r. Loot |cRXP_LOOT_Silver Dawning's Lockbox|r (Deep Ocean, Vast Sea)
    .complete 982,1
step
    .goto Darkshore,38.11,41.17
    >>Talk to |cRXP_FRIENDLY_Gorbold Steelhand|r
    .turnin 982 >>Turn in Deep Ocean, Vast Sea
    .target Gorbold Steelhand
step
    .goto Darkshore,37.32,43.64
    >>Talk to |cRXP_FRIENDLY_Barithras Moonshade|r
    .turnin 947 >>Turn in Cave Mushrooms
    .accept 948 >>Accept Onu
    .target Barithras Moonshade
step
    .goto Darkshore,38.84,43.42
    >>Talk to |cRXP_FRIENDLY_Tharnariun Treetender|r
    .turnin 2139 >>Turn in Tharnariun's Hope
    .target Tharnariun Treetender
step
    .goto Darkshore,41.81,60.73
    >>Kill |cRXP_ENEMY_Anaya Dawnrunner|r. Loot |cRXP_LOOT_Anaya's Pendant|r (For Love Eternal)
    .complete 963,1
    .mob Anaya Dawnrunner
step
    .goto Darkshore,43.55,76.29
    >>Talk to |cRXP_FRIENDLY_Onu|r
    .turnin -952,1 >>Turn in Grove of the Ancients if you have it
    .turnin 948 >>Turn in Onu
    .accept 944 >>Accept The Master's Glaive
    .target Onu
step
    .goto Darkshore,39.30,81.36
    >>Kill |cRXP_ENEMY_Grizzled Thistle Bear|r. Loot |cRXP_LOOT_Grizzled Scalp|r (Buzzbox 525)
    .complete 1003,1
    .mob Grizzled Thistle Bear
step
    .goto Darkshore,38.48,86.45
    >>Enter the Master's Glaive (The Master's Glaive)
    .complete 944,1
    .use 5251
step
    .goto Darkshore,38.60,86.20
    >>Click |cRXP_PICK_Scrying Bowl|r
    .turnin 944 >>Turn in The Master's Glaive
    .accept 949 >>Accept The Twilight Camp
step
    .goto Darkshore,38.54,86.05
    >>Click |cRXP_PICK_Twilight Tome|r
    .turnin 949 >>Turn in The Twilight Camp
    .accept 950 >>Accept Return to Onu
    .accept 98042 >>Accept It's All Fun and Games Until...
step
    .goto Darkshore,38.55,86.28
    >>Kill |cRXP_ENEMY_Twilight Thug|r or |cRXP_ENEMY_Twilight Disciple|r until you get |cRXP_LOOT_Book: The Powers Below|r, then use it to start the quest
    .mob Twilight Thug
    .mob Twilight Disciple
    .collect 5352,1,968
    .use 5352
    .accept 968 >>Accept The Powers Below
    *The Powers Below: keep it, you turn it in when you go to Gerrig Bonegrip in Ironforge
step
    .goto Darkshore,38.55,86.28
    >>Kill |cRXP_ENEMY_Twilight Thug|r or |cRXP_ENEMY_Twilight Disciple|r. Loot |cRXP_LOOT_Peerless Eye|r (It's All Fun and Games Until...)
    .complete 98042,1
    .mob Twilight Thug
    .mob Twilight Disciple
step
    .goto Darkshore,38.64,87.33
    >>Talk to |cRXP_FRIENDLY_Therylune|r
    .accept 945 >>Accept Therylune's Escape
    .target Therylune
step
    .goto Darkshore,40.51,87.08
    >>Escort Therylune away from the Master's Glaive (Therylune's Escape)
    *Therylune's Escape: keep it, you turn it in when you go to Therysil in Ashenvale
    .complete 945,1
step
    .goto Darkshore,41.39,80.56
    >>Click |cRXP_PICK_Buzzbox 525|r
    .turnin 1003 >>Turn in Buzzbox 525
step
    .goto Darkshore,43.55,76.29
    >>Talk to |cRXP_FRIENDLY_Onu|r
    .turnin 950 >>Turn in Return to Onu
    .target Onu
step
    .goto Darkshore,36.62,45.59
    >>Talk to |cRXP_FRIENDLY_Gwennyth Bly'Leggonde|r
    .turnin 4730 >>Turn in Beached Sea Creature
    .target Gwennyth Bly'Leggonde
step
    .goto Darkshore,36.10,44.93
    >>Talk to |cRXP_FRIENDLY_Gubber Blump|r
    .turnin 1138 >>Turn in Fruit of the Sea
    .target Gubber Blump
step
    .goto Darkshore,35.74,43.71
    >>Talk to |cRXP_FRIENDLY_Cerellean Whiteclaw|r
    .turnin 963 >>Turn in For Love Eternal
    .target Cerellean Whiteclaw
step
    .goto Darkshore,37.40,40.13
    >>Talk to |cRXP_FRIENDLY_Thundris Windweaver|r
    .turnin 4763 >>Turn in The Blackwood Corrupted
    .turnin 98042 >>Turn in It's All Fun and Games Until...
    .target Thundris Windweaver
step
    .goto Darkshore,37.44,41.84,0
    >>|cRXP_WARN_The next quests are for level 16 and up. If you're lower, do another zone of your level first|r
    .xp 16
step
    .goto Darkshore,37.44,41.84
    >>Talk to |cRXP_FRIENDLY_Archaeologist Hollee|r
    .turnin -730,1 >>Turn in Trouble In Darkshore? if you have it
    .accept 98461 >>Accept Unrequited Love (level 18)
    .accept 729 >>Accept The Absent Minded Prospector
    .target Archaeologist Hollee
    *Unrequited Love: keep it, you turn it in when you go to Tarrel Rockweaver in Wetlands
step
    .goto Darkshore,39.37,43.48
    >>Talk to |cRXP_FRIENDLY_Terenthis|r
    .accept 986 >>Accept A Lost Master
    .target Terenthis
step
    .goto Darkshore,43.55,76.29
    >>Talk to |cRXP_FRIENDLY_Onu|r
    .accept 951 >>Accept Mathystra Relics
    .target Onu
step
    .goto Darkshore,43.75,76.50
    >>Talk to |cRXP_FRIENDLY_Arbal|r
    .accept 98013 >>Accept Swelling Forces
    .target Arbal
step
    .goto Darkshore,44.40,76.43
    >>Talk to |cRXP_FRIENDLY_Kerlonian Evershade|r
    .accept 5321 >>Accept The Sleeper Has Awakened (level 17)
    .target Kerlonian Evershade
step
    .goto Darkshore,42.00,90.50
    >>Escort Kerlonian Evershade on the road south to his bag (The Sleeper Has Awakened)
    *The Sleeper Has Awakened: keep it, you turn it in when you go to Liladris Moonriver in Ashenvale
    .complete 5321,1
step
    .goto Darkshore,36.59,91.50
    >>Kill |cRXP_ENEMY_Moonstalker Matriarch|r or |cRXP_ENEMY_Moonstalker Sire|r. Loot |cRXP_LOOT_Fine Moonstalker Pelt|r (A Lost Master)
    .complete 986,1
    .mob Moonstalker Matriarch
    .mob Moonstalker Sire
step
    .goto Darkshore,31.26,87.44
    >>Click |cRXP_PICK_Beached Sea Creature|r
    .accept 4733 >>Accept Beached Sea Creature
step
    .goto Darkshore,31.23,85.60
    >>Click |cRXP_PICK_Beached Sea Turtle|r
    .accept 4732 >>Accept Beached Sea Turtle
step
    .goto Darkshore,31.67,83.68
    >>Click |cRXP_PICK_Beached Sea Turtle|r
    .accept 4731 >>Accept Beached Sea Turtle
step
    .goto Darkshore,35.73,83.70
    >>Talk to |cRXP_FRIENDLY_Prospector Remtravel|r
    .turnin 729 >>Turn in The Absent Minded Prospector
    .accept 731 >>Accept The Absent Minded Prospector
    .target Prospector Remtravel
step
    .goto Darkshore,35.67,84.03
    >>Escort Prospector Remtravel (The Absent Minded Prospector)
    .complete 731,1
step
    .goto Darkshore,36.62,45.59
    >>Talk to |cRXP_FRIENDLY_Gwennyth Bly'Leggonde|r
    .turnin 4731 >>Turn in Beached Sea Turtle
    .turnin 4732 >>Turn in Beached Sea Turtle
    .turnin 4733 >>Turn in Beached Sea Creature
    .accept 87760 >>Accept Holy Diver
    .target Gwennyth Bly'Leggonde
step
    .goto Darkshore,39.37,43.48
    >>Talk to |cRXP_FRIENDLY_Terenthis|r
    .turnin 986 >>Turn in A Lost Master
    .accept 993 >>Accept A Lost Master
    .target Terenthis
step
    .goto Darkshore,58.53,24.25
    >>Open |cRXP_PICK_Mathystra Relic|r. Loot |cRXP_LOOT_Mathystra Relic|r (Mathystra Relics)
    >>Kill |cRXP_ENEMY_Stormscale Myrmidon|r (Swelling Forces)
    .complete 951,1
    .complete 98013,1
    .mob Stormscale Myrmidon
step
    .goto Darkshore,59.12,22.77
    >>Kill |cRXP_ENEMY_Baron Marinous|r until you get |cRXP_LOOT_Clouded Water Globe|r, then use it to start the quest
    .mob Baron Marinous
    .collect 279275,1,98028
    .use 279275
    .accept 98028 >>Accept Baron Marinous (level 17)
step
    .goto Darkshore,59.60,22.20
    >>Click |cRXP_PICK_Scrolls|r
    .accept 78124 >>Accept Nar'thalas Almanac
step
    .goto Darkshore,59.60,22.20
    >>Open |cRXP_PICK_Scrolls|r. Loot |cRXP_LOOT_Nar'thalas Almanac, Vol. 74|r (Nar'thalas Almanac)
    *Nar'thalas Almanac: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 78124,1
step
    .goto Darkshore,61.28,20.81
    >>Kill |cRXP_ENEMY_Stormscale Warrior|r (Swelling Forces)
    .complete 98013,3
    .mob Stormscale Warrior
step
    .goto Darkshore,59.93,19.86
    >>Kill |cRXP_ENEMY_Stormscale Sorceress|r (Swelling Forces)
    .complete 98013,2
    .mob Stormscale Sorceress
step
    .goto Darkshore,56.66,13.48
    >>Talk to |cRXP_FRIENDLY_Gelkak Gyromast|r
    .accept 2098 >>Accept Gyromast's Retrieval
    .target Gelkak Gyromast
step
    .goto Darkshore,49.24,12.73
    >>Kill |cRXP_ENEMY_Stormscale Beastmistress|r. Loot |cRXP_LOOT_Rod of Deep Dominion|r (Holy Diver)
    .complete 87760,1
    .mob Stormscale Beastmistress
step
    .goto Darkshore,39.27,27.79
    >>Kill |cRXP_ENEMY_Greymist Seer|r or |cRXP_ENEMY_Greymist Coastrunner|r. Loot |cRXP_LOOT_Middle of Gelkak's Key|r (Gyromast's Retrieval)
    .complete 2098,2
    .mob Greymist Seer
    .mob Greymist Coastrunner
step
    .goto Darkshore,37.44,41.84
    >>Talk to |cRXP_FRIENDLY_Archaeologist Hollee|r
    .turnin 731 >>Turn in The Absent Minded Prospector
    .accept 741 >>Accept The Absent Minded Prospector
    .target Archaeologist Hollee
    *The Absent Minded Prospector: keep it, you turn it in when you go to Chief Archaeologist Greywhisker in Darnassus
step
    .goto Darkshore,36.62,45.59
    >>Talk to |cRXP_FRIENDLY_Gwennyth Bly'Leggonde|r
    .turnin 87760 >>Turn in Holy Diver
    .target Gwennyth Bly'Leggonde
step
    .goto Darkshore,43.55,76.29
    >>Talk to |cRXP_FRIENDLY_Onu|r
    .turnin 951 >>Turn in Mathystra Relics
    .turnin 98028 >>Turn in Baron Marinous
    .target Onu
step
    .goto Darkshore,43.75,76.50
    >>Talk to |cRXP_FRIENDLY_Arbal|r
    .turnin 98013 >>Turn in Swelling Forces
    .target Arbal
step
    .goto Darkshore,45.01,85.30
    >>Talk to |cRXP_FRIENDLY_Volcor|r
    .turnin 993 >>Turn in A Lost Master
    .target Volcor
step
    .goto Darkshore,38.13,81.22
    >>Kill |cRXP_ENEMY_Giant Foreststrider|r. Loot |cRXP_LOOT_Top of Gelkak's Key|r (Gyromast's Retrieval)
    .complete 2098,1
    .mob Giant Foreststrider
step
    .goto Darkshore,39.37,43.48
    >>Talk to |cRXP_FRIENDLY_Terenthis|r
    .turnin -995,1 >>Turn in Escape Through Stealth if you have it
    .target Terenthis
    .isOnQuest 995
step
    .goto Darkshore,54.03,18.94
    >>Kill |cRXP_ENEMY_Encrusted Tide Crawler|r or |cRXP_ENEMY_Raging Reef Crawler|r. Loot |cRXP_LOOT_Bottom of Gelkak's Key|r (Gyromast's Retrieval)
    .complete 2098,3
    .mob Encrusted Tide Crawler
    .mob Raging Reef Crawler
step
    .goto Darkshore,56.66,13.48
    >>Talk to |cRXP_FRIENDLY_Gelkak Gyromast|r
    .turnin 2098 >>Turn in Gyromast's Retrieval
    .accept 2078 >>Accept Gyromast's Revenge
    .target Gelkak Gyromast
step
    .goto Darkshore,55.81,18.29
    >>Go to |cRXP_PICK_The Threshwackonator 4100|r and do what the quest asks (Gyromast's Revenge)
    .complete 2078,1
    .use 7442
    .target The Threshwackonator 4100
step
    .goto Darkshore,56.66,13.48
    >>Talk to |cRXP_FRIENDLY_Gelkak Gyromast|r
    .turnin 2078 >>Turn in Gyromast's Revenge
    .target Gelkak Gyromast
step
    .goto Darkshore,54.97,24.89,0
    >>|cRXP_WARN_The next quests are for level 19 and up. If you're lower, do another zone of your level first|r
    .xp 19
step
    .goto Darkshore,54.97,24.89
    >>Talk to |cRXP_FRIENDLY_Balthule Shadowstrike|r
    .turnin -1167,1 >>Turn in The Tower of Althalaxx if you have it
    .target Balthule Shadowstrike
    .isOnQuest 1167
step
    .goto Darkshore,54.97,24.89
    >>Talk to |cRXP_FRIENDLY_Balthule Shadowstrike|r
    .accept 1143 >>Accept The Tower of Althalaxx
    .target Balthule Shadowstrike
    *Only if you have done The Tower of Althalaxx (1167, starts in Ashenvale)
    .isQuestTurnedIn 1167
step
    .goto Darkshore,56.02,26.33
    >>Kill |cRXP_ENEMY_Athrikus Narassin|r. Loot |cRXP_LOOT_Athrikus Narassin's Head|r (The Tower of Althalaxx)
    .complete 1143,1
    .mob Athrikus Narassin
    .isOnQuest 1143
step
    .goto Darkshore,54.97,24.89
    >>Talk to |cRXP_FRIENDLY_Balthule Shadowstrike|r
    .turnin 1143 >>Turn in The Tower of Althalaxx
    .target Balthule Shadowstrike
    .isOnQuest 1143
step
    .goto Darkshore,54.97,24.89
    >>Talk to |cRXP_FRIENDLY_Balthule Shadowstrike|r
    .accept 981 >>Accept The Tower of Althalaxx
    .target Balthule Shadowstrike
    *The Tower of Althalaxx: keep it, you turn it in when you go to Delgren the Purifier in Ashenvale
    .isQuestTurnedIn 1143
step
    .goto Darkshore,45.01,85.30
    >>Talk to |cRXP_FRIENDLY_Volcor|r
    .accept 994 >>Accept Escape Through Force
    .target Volcor
step
    .goto Darkshore,41.92,81.76
    >>Help Volcor to the road (Escape Through Force)
    .complete 994,1
step
    .goto Darkshore,39.37,43.48
    >>Talk to |cRXP_FRIENDLY_Terenthis|r
    .turnin 994 >>Turn in Escape Through Force
    .target Terenthis
step
    .goto Darkshore,39.28,43.46
    >>Talk to |cRXP_FRIENDLY_Sentinel Selarin|r
    .accept 990 >>Accept Trek to Ashenvale
    .target Sentinel Selarin
    *Trek to Ashenvale: keep it, you turn it in when you go to Raene Wolfrunner in Ashenvale
step
    .goto Darkshore,37.40,40.13
    >>Talk to |cRXP_FRIENDLY_Thundris Windweaver|r
    .turnin -98209,1 >>Turn in Bloom of the Heavens if you have it
    .target Thundris Windweaver
    .isOnQuest 98209
]])

-- Source: guides/alliance/zones/09_22_Westfall.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 1-10
<< Alliance
#name 09-22 Westfall (A)
#displayname 9-22 Westfall
#next 17-35 Duskwood (A)

step
    .goto Westfall,56.04,31.23,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Humble Beginnings: level 12, from Baros Alexston in Stormwind City
    *Collecting Memories: level 15, from Wilder Thistlenettle in Stormwind City
    *Oh Brother...: level 17, from Wilder Thistlenettle in Stormwind City
    *Devils in Westfall: level 18, from Collin Mauren in Stormwind City
    *Explosive Consultation: from Sprite Jumpsprocket in Stormwind City
    *Messenger to Westfall: from Magistrate Solomon in Redridge Mountains
    *The Defias Brotherhood: from Wiley the Black in Redridge Mountains
    *The Defias Brotherhood: from Master Mathias Shaw in Stormwind City
    *The Legend of Stalvan: from Clerk Daltry in Duskwood
    +On my way
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .accept 92742 >>Accept Testing the Wells
    .accept 92744 >>Accept Murloc Gills
    .target Alba Fairmoon
    *Testing the Wells: needed for quests in The Deadmines
    *Murloc Gills: needed for quests in The Deadmines
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .accept 12 >>Accept The People's Militia
    .target Gryan Stoutmantle
step << Human
    .goto Westfall,57.00,47.17
    >>Talk to |cRXP_FRIENDLY_Quartermaster Lewis|r
    .turnin -6285,1 >>Turn in Return to Lewis if you have it << Human
    .accept 6181 >>Accept A Swift Message (level 10) << Human
    .target Quartermaster Lewis
step
    .goto Westfall,59.92,19.42
    >>Talk to |cRXP_FRIENDLY_Verna Furlbrow|r
    .accept 151 >>Accept Poor Old Blanchy
    .accept 36 >>Accept Westfall Stew
    .target Verna Furlbrow
step
    .goto Westfall,59.95,19.36
    >>Talk to |cRXP_FRIENDLY_Farmer Furlbrow|r
    .turnin -184,1 >>Turn in Furlbrow's Deed if you have it
    .accept 64 >>Accept The Forgotten Heirloom
    .target Farmer Furlbrow
step
    .goto Westfall,56.62,18.69
    >>Open |cRXP_PICK_Jansen Stead Water Well|r. Loot |cRXP_LOOT_Jansen Stead Water Sample|r. You need |cRXP_LOOT_Well Water Sample Kit|r for this, which the quest gives you (Testing the Wells)
    .complete 92742,1
    .use 254545
step
    .goto Westfall,49.33,19.28
    >>Open |cRXP_PICK_Furlbrow's Wardrobe|r. Loot |cRXP_LOOT_Furlbrow's Pocket Watch|r (The Forgotten Heirloom)
    >>Open |cRXP_PICK_Sack of Oats|r. Loot |cRXP_LOOT_Handful of Oats|r (Poor Old Blanchy)
    .complete 64,1
    .complete 151,1
step
    .goto Westfall,59.92,19.42
    >>Talk to |cRXP_FRIENDLY_Verna Furlbrow|r
    .turnin 151 >>Turn in Poor Old Blanchy
    .target Verna Furlbrow
step
    .goto Westfall,59.95,19.36
    >>Talk to |cRXP_FRIENDLY_Farmer Furlbrow|r
    .turnin 64 >>Turn in The Forgotten Heirloom
    .target Farmer Furlbrow
step
    .goto Westfall,56.42,30.52
    >>Talk to |cRXP_FRIENDLY_Salma Saldean|r
    .turnin 36 >>Turn in Westfall Stew
    .accept 22 >>Accept Goretusk Liver Pie
    .accept 38 >>Accept Westfall Stew
    .target Salma Saldean
step
    .goto Westfall,54.01,30.98
    >>Kill |cRXP_ENEMY_Harvest Watcher|r, |cRXP_ENEMY_Rusty Harvest Golem|r or |cRXP_ENEMY_Harvest Golem|r. Loot |cRXP_LOOT_Okra|r (Westfall Stew)
    .complete 38,4
    .mob Harvest Watcher
    .mob Rusty Harvest Golem
    .mob Harvest Golem
step
    .goto Westfall,34.67,18.42
    >>Kill |cRXP_ENEMY_Murloc Netter|r, |cRXP_ENEMY_Murloc Minor Oracle|r or |cRXP_ENEMY_Murloc Warrior|r. Loot |cRXP_LOOT_Longshore Murloc Gill|r (Murloc Gills)
    >>Kill |cRXP_ENEMY_Murloc Netter|r, |cRXP_ENEMY_Murloc Minor Oracle|r or |cRXP_ENEMY_Murloc Warrior|r. Loot |cRXP_LOOT_Murloc Eye|r (Westfall Stew)
    .complete 92744,1
    .complete 38,2
    .mob Murloc Netter
    .mob Murloc Minor Oracle
    .mob Murloc Warrior
step
    .goto Westfall,46.08,38.14
    >>Open |cRXP_PICK_Molsen Farm Water Well|r. Loot |cRXP_LOOT_Molsen Farm Water Sample|r. You need |cRXP_LOOT_Well Water Sample Kit|r for this, which the quest gives you (Testing the Wells)
    .complete 92742,2
    .use 254545
step
    .goto Westfall,47.73,43.36
    >>Kill |cRXP_ENEMY_Defias Trapper|r (The People's Militia)
    >>Kill |cRXP_ENEMY_Defias Smuggler|r (The People's Militia)
    .complete 12,1
    .complete 12,2
    .mob Defias Trapper
    .mob Defias Smuggler
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .turnin 12 >>Turn in The People's Militia
    .accept 13 >>Accept The People's Militia
    .target Gryan Stoutmantle
step
    .goto Westfall,56.42,47.62
    >>Talk to |cRXP_FRIENDLY_Captain Danuvin|r
    .accept 102 >>Accept Patrolling Westfall
    .target Captain Danuvin
step << Human
    .goto Westfall,56.55,52.64
    >>Talk to |cRXP_FRIENDLY_Thor|r
    .turnin 6181 >>Turn in A Swift Message << Human
    .accept 6281 >>Accept Continue to Stormwind (level 10) << Human
    .target Thor
    *Continue to Stormwind: keep it, you turn it in when you go to Osric Strang in Stormwind City
step
    .goto Westfall,60.42,70.85
    >>Kill |cRXP_ENEMY_Riverpaw Bandit|r, |cRXP_ENEMY_Riverpaw Taskmaster|r or |cRXP_ENEMY_Riverpaw Mystic|r. Loot |cRXP_LOOT_Gnoll Paw|r (Patrolling Westfall)
    .complete 102,1
    .mob Riverpaw Bandit
    .mob Riverpaw Taskmaster
    .mob Riverpaw Mystic
step
    .goto Westfall,44.04,69.24
    >>Kill |cRXP_ENEMY_Defias Looter|r (The People's Militia)
    >>Kill |cRXP_ENEMY_Defias Pillager|r (The People's Militia)
    .complete 13,2
    .complete 13,1
    .mob Defias Looter
    .mob Defias Pillager
step
    .goto Westfall,46.12,57.69
    >>Kill |cRXP_ENEMY_Fleshripper|r or |cRXP_ENEMY_Vultros|r. Loot |cRXP_LOOT_Stringy Vulture Meat|r (Westfall Stew)
    .complete 38,1
    .mob Fleshripper
    .mob Vultros
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .turnin 92742 >>Turn in Testing the Wells
    .turnin 92744 >>Turn in Murloc Gills
    .accept 92745 >>Accept The State of the Mines
    .target Alba Fairmoon
    *The State of the Mines: needed for quests in The Deadmines
step
    .goto Westfall,56.42,47.62
    >>Talk to |cRXP_FRIENDLY_Captain Danuvin|r
    .turnin 102 >>Turn in Patrolling Westfall
    .target Captain Danuvin
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .turnin 13 >>Turn in The People's Militia
    .target Gryan Stoutmantle
step << Skyborne
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .turnin -98021,1 >>Turn in Journey to Sentinel Hill if you have it << Skyborne
    .target Gryan Stoutmantle
    .isOnQuest 98021
step
    .goto Westfall,55.22,43.72
    >>Kill |cRXP_ENEMY_Young Goretusk|r or |cRXP_ENEMY_Goretusk|r. Loot |cRXP_LOOT_Goretusk Snout|r (Westfall Stew)
    >>Kill |cRXP_ENEMY_Young Goretusk|r or |cRXP_ENEMY_Goretusk|r. Loot |cRXP_LOOT_Goretusk Liver|r (Goretusk Liver Pie)
    .complete 38,3
    .complete 22,1
    .mob Young Goretusk
    .mob Goretusk
step
    .goto Westfall,56.42,30.52
    >>Talk to |cRXP_FRIENDLY_Salma Saldean|r
    .turnin 38 >>Turn in Westfall Stew
    .turnin 22 >>Turn in Goretusk Liver Pie
    .target Salma Saldean
step
    .goto Westfall,45.32,20.46
    >>Kill |cRXP_ENEMY_Kobold Digger|r (The State of the Mines)
    .complete 92745,1
    .mob Kobold Digger
step
    .goto Westfall,30.18,49.86
    >>Kill |cRXP_ENEMY_Riverpaw Miner|r (The State of the Mines)
    .complete 92745,2
    .mob Riverpaw Miner
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .turnin 92745 >>Turn in The State of the Mines
    .target Alba Fairmoon
step
    .goto Westfall,52.48,52.97,0
    >>|cRXP_WARN_The next quests are for level 12 and up. If you're lower, do another zone of your level first|r
    .xp 12
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .accept 92747 >>Accept Moonbrook Espionage
    .target Alba Fairmoon
    *Moonbrook Espionage: needed for quests in The Deadmines
step
    .goto Westfall,53.98,52.98
    >>Talk to |cRXP_FRIENDLY_Scout Galiaan|r
    .accept 153 >>Accept Red Leather Bandanas
    .target Scout Galiaan
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .turnin -143,1 >>Turn in Messenger to Westfall if you have it
    .accept 14 >>Accept The People's Militia
    .target Gryan Stoutmantle
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .accept 144 >>Accept Messenger to Westfall (level 14)
    .target Gryan Stoutmantle
    *Messenger to Westfall: keep it, you turn it in when you go to Magistrate Solomon in Redridge Mountains
    *Only if you have done Messenger to Westfall (143, starts in Redridge Mountains)
    .isQuestTurnedIn 143
step
    .goto Westfall,56.04,31.23
    >>Talk to |cRXP_FRIENDLY_Farmer Saldean|r
    .accept 9 >>Accept The Killing Fields
    .target Farmer Saldean
step
    .goto Westfall,51.53,32.31
    >>Talk to |cRXP_FRIENDLY_Ozwin Ironsprocket|r
    .accept 92909 >>Accept Harvesting the Harvesters
    .target Ozwin Ironsprocket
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
    .goto Westfall,40.52,47.79
    >>Click |cRXP_PICK_Broken Barrel|r
    .turnin 138 >>Turn in Captain Sander's Hidden Treasure
    .accept 139 >>Accept Captain Sander's Hidden Treasure
step
    .goto Westfall,39.14,52.09
    >>Kill |cRXP_ENEMY_Harvest Watcher|r or |cRXP_ENEMY_Harvest Golem|r. Loot |cRXP_LOOT_Harvester Gyrostabilizer|r (Harvesting the Harvesters)
    >>Kill |cRXP_ENEMY_Harvest Watcher|r (The Killing Fields)
    .complete 92909,2
    .complete 9,1
    .mob Harvest Watcher
    .mob Harvest Golem
step
    .goto Westfall,36.24,54.52
    >>Open |cRXP_PICK_Alexston's Chest|r. Loot |cRXP_LOOT_A Simple Compass|r (Humble Beginnings)
    *Humble Beginnings: keep it, you turn it in when you go to Baros Alexston in Stormwind City
    .complete 399,1
    .isOnQuest 399
step
    .goto Westfall,37.41,75.38
    >>Kill |cRXP_ENEMY_Defias Pathstalker|r (The People's Militia)
    >>Kill |cRXP_ENEMY_Defias Knuckleduster|r (The People's Militia)
    .complete 14,2
    .complete 14,3
    .mob Defias Pathstalker
    .mob Defias Knuckleduster
step
    .goto Westfall,30.01,86.02
    >>Talk to |cRXP_FRIENDLY_Captain Grayson|r
    .accept 103 >>Accept Keeper of the Flame
    .target Captain Grayson
step
    .goto Westfall,41.01,79.47
    >>Kill |cRXP_ENEMY_Defias Highwayman|r (The People's Militia)
    .complete 14,1
    .mob Defias Highwayman
step
    .goto Westfall,43.39,68.83
    >>Kill |cRXP_ENEMY_Defias Pillager|r, |cRXP_ENEMY_Defias Looter|r or |cRXP_ENEMY_Defias Pathstalker|r. Loot |cRXP_LOOT_Red Leather Bandana|r (Red Leather Bandanas)
    >>Open |cRXP_PICK_Suspicious Crate|r. Loot |cRXP_LOOT_Suspicious Industrial Supplies|r (Moonbrook Espionage)
    .complete 153,1
    .complete 92747,1
    .mob Defias Pillager
    .mob Defias Looter
    .mob Defias Pathstalker
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .turnin 92747 >>Turn in Moonbrook Espionage
    .accept 92748 >>Accept Explosive Consultation
    .target Alba Fairmoon
    *Explosive Consultation: keep it, you turn it in when you go to Sprite Jumpsprocket in Stormwind City
    *Explosive Consultation: needed for quests in The Deadmines
step
    .goto Westfall,53.98,52.98
    >>Talk to |cRXP_FRIENDLY_Scout Galiaan|r
    .turnin 153 >>Turn in Red Leather Bandanas
    .target Scout Galiaan
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .turnin 14 >>Turn in The People's Militia
    .target Gryan Stoutmantle
step
    .goto Westfall,56.04,31.23
    >>Talk to |cRXP_FRIENDLY_Farmer Saldean|r
    .turnin 9 >>Turn in The Killing Fields
    .target Farmer Saldean
step
    .goto Westfall,54.01,30.98
    >>Kill |cRXP_ENEMY_Harvest Watcher|r, |cRXP_ENEMY_Rusty Harvest Golem|r or |cRXP_ENEMY_Harvest Golem|r. Loot |cRXP_LOOT_Golem Isospring|r (Harvesting the Harvesters)
    >>Kill |cRXP_ENEMY_Harvest Watcher|r, |cRXP_ENEMY_Rusty Harvest Golem|r or |cRXP_ENEMY_Harvest Golem|r. Loot |cRXP_LOOT_Flask of Oil|r (Keeper of the Flame)
    .complete 92909,1
    .complete 103,1
    .mob Harvest Watcher
    .mob Rusty Harvest Golem
    .mob Harvest Golem
step
    .goto Westfall,51.53,32.31
    >>Talk to |cRXP_FRIENDLY_Ozwin Ironsprocket|r
    .turnin 92909 >>Turn in Harvesting the Harvesters
    .target Ozwin Ironsprocket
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
step
    .goto Westfall,30.01,86.02,0
    >>|cRXP_WARN_The next quests are for level 15 and up. If you're lower, do another zone of your level first|r
    .xp 15
step
    .goto Westfall,30.01,86.02
    >>Talk to |cRXP_FRIENDLY_Captain Grayson|r
    .accept 104 >>Accept The Coastal Menace
    .accept 152 >>Accept The Coast Isn't Clear
    .target Captain Grayson
step
    .goto Westfall,41.75,59.40
    >>Kill |cRXP_ENEMY_Dust Devil|r. Loot |cRXP_LOOT_Dust Devil Debris|r (Devils in Westfall)
    *Devils in Westfall: keep it, you turn it in when you go to Collin Mauren in Stormwind City
    .complete 1076,1
    .mob Dust Devil
    .isOnQuest 1076
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .turnin -141,1 >>Turn in The Defias Brotherhood if you have it
    .accept 65 >>Accept The Defias Brotherhood
    .target Gryan Stoutmantle
    *The Defias Brotherhood: keep it, you turn it in when you go to Wiley the Black in Redridge Mountains
    *The Defias Brotherhood: needed for quests in The Deadmines
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .accept 142 >>Accept The Defias Brotherhood
    .target Gryan Stoutmantle
    *The Defias Brotherhood: needed for quests in The Deadmines
    *Only if you have done The Defias Brotherhood (141, starts in Stormwind City)
    .isQuestTurnedIn 141
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .turnin -132,1 >>Turn in The Defias Brotherhood if you have it
    .target Gryan Stoutmantle
    .isOnQuest 132
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .accept 135 >>Accept The Defias Brotherhood
    .target Gryan Stoutmantle
    *The Defias Brotherhood: keep it, you turn it in when you go to Master Mathias Shaw in Stormwind City
    *The Defias Brotherhood: needed for quests in The Deadmines
    *Only if you have done The Defias Brotherhood (132, starts in Redridge Mountains)
    .isQuestTurnedIn 132
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .turnin -92752,1 >>Turn in Explosive Consultation if you have it
    .target Alba Fairmoon
    .isOnQuest 92752
step
    .goto Westfall,52.48,52.97
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .accept 92753 >>Accept Destruction in Deadmines
    .target Alba Fairmoon
    *Destruction in Deadmines: done inside The Deadmines. Pick it up now, finish it with a group
    *Only if you have done Explosive Consultation (92752, starts in Stormwind City)
    .isQuestTurnedIn 92752
step
    .goto Westfall,45.10,69.33
    >>Kill |cRXP_ENEMY_Defias Messenger|r. Loot |cRXP_LOOT_A Mysterious Message|r (The Defias Brotherhood)
    .complete 142,1
    .mob Defias Messenger
    .isOnQuest 142
step
    .goto Westfall,52.70,53.80
    >>Click |cRXP_PICK_Gnomish Tome|r
    .accept 79093 >>Accept Rumi of Gnomeregan: The Collected Works
step
    .goto Westfall,52.70,53.80
    >>Open |cRXP_PICK_Gnomish Tome|r. Loot |cRXP_LOOT_Rumi of Gnomeregan: The Collected Works|r (Rumi of Gnomeregan: The Collected Works)
    *Rumi of Gnomeregan: The Collected Works: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 79093,1
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .turnin 142 >>Turn in The Defias Brotherhood
    .target Gryan Stoutmantle
    .isOnQuest 142
step
    .goto Westfall,55.68,47.50
    >>Talk to |cRXP_FRIENDLY_The Defias Traitor|r
    .accept 155 >>Accept The Defias Brotherhood
    .target The Defias Traitor
    *The Defias Brotherhood: needed for quests in The Deadmines
    .isQuestTurnedIn 142
step
    .goto Westfall,42.55,71.53
    >>Escort The Defias Traitor to discover where VanCleef is hiding (The Defias Brotherhood)
    .complete 155,1
    .isOnQuest 155
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .turnin 155 >>Turn in The Defias Brotherhood
    .target Gryan Stoutmantle
    .isOnQuest 155
step
    .goto Westfall,56.33,47.52
    >>Talk to |cRXP_FRIENDLY_Gryan Stoutmantle|r
    .accept 166 >>Accept The Defias Brotherhood
    .target Gryan Stoutmantle
    *The Defias Brotherhood: done inside The Deadmines. Pick it up now, finish it with a group
    .isQuestTurnedIn 155
step
    .goto Westfall,56.67,47.35
    >>Talk to |cRXP_FRIENDLY_Scout Riell|r
    .accept 214 >>Accept Red Silk Bandanas
    .target Scout Riell
    *Red Silk Bandanas: a quest of The Deadmines, done there or close by
    .isQuestTurnedIn 155
step
    .goto Westfall,42.54,11.38
    >>Kill |cRXP_ENEMY_Murloc Coastrunner|r (The Coast Isn't Clear)
    .complete 152,1
    .mob Murloc Coastrunner
step
    .goto Westfall,37.41,50.70
    >>Click |cRXP_PICK_Burned-Out Remains|r
    .accept 79008 >>Accept ... and that note you found
    *... and that note you found: keep it, you turn it in when you go to Burned-Out Remains in The Barrens
step
    .goto Westfall,26.92,54.21
    >>Kill |cRXP_ENEMY_Murloc Warrior|r (The Coast Isn't Clear)
    >>Kill |cRXP_ENEMY_Murloc Oracle|r (The Coast Isn't Clear)
    .complete 152,2
    .complete 152,4
    .mob Murloc Warrior
    .mob Murloc Oracle
step
    .goto Westfall,27.11,72.74
    >>Kill |cRXP_ENEMY_Murloc Tidehunter|r (The Coast Isn't Clear)
    .complete 152,3
    .mob Murloc Tidehunter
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
step
    .goto Westfall,38.68,83.70
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .accept 92819 >>Accept Destruction in Deadmines
    .target Alba Fairmoon
    .isQuestTurnedIn 92753
step
    .goto Westfall,38.72,83.60
    >>Go to |cRXP_PICK_Detonator|r and do what the quest asks (Destruction in Deadmines)
    >>Detonator used (Destruction in Deadmines)
    .complete 92819,1
    .complete 92819,2
    .isOnQuest 92819
step
    .goto Westfall,38.68,83.70
    >>Talk to |cRXP_FRIENDLY_Alba Fairmoon|r
    .turnin 92819 >>Turn in Destruction in Deadmines
    .target Alba Fairmoon
    .isOnQuest 92819
step
    .goto Westfall,41.55,82.54
    >>Kill |cRXP_ENEMY_Skeletal Miner|r, |cRXP_ENEMY_Undead Dynamiter|r or |cRXP_ENEMY_Undead Excavator|r (elite, bring help). Loot |cRXP_LOOT_Miners' Union Card|r (Collecting Memories)
    *Collecting Memories: keep it, you turn it in when you go to Wilder Thistlenettle in Stormwind City
    .complete 168,1
    .mob Skeletal Miner
    .mob Undead Dynamiter
    .mob Undead Excavator
    .isOnQuest 168
step
    .goto Westfall,42.22,82.61
    >>Kill |cRXP_ENEMY_Foreman Thistlenettle|r (elite, bring help). Loot |cRXP_LOOT_Thistlenettle's Badge|r (Oh Brother...)
    *Oh Brother...: keep it, you turn it in when you go to Wilder Thistlenettle in Stormwind City
    .complete 167,1
    .mob Foreman Thistlenettle
    .isOnQuest 167
step
    .goto Westfall,42.19,76.83
    >>Kill |cRXP_ENEMY_Defias Digger|r, |cRXP_ENEMY_Defias Worker|r or |cRXP_ENEMY_Defias Watchman|r (elite, bring help). Loot |cRXP_LOOT_Red Silk Bandana|r (Red Silk Bandanas)
    .complete 214,1
    .mob Defias Digger
    .mob Defias Worker
    .mob Defias Watchman
    .isOnQuest 214
step
    .goto Westfall,45.40,70.40
    >>Click |cRXP_PICK_Spellbook|r
    .accept 78142 >>Accept Bewitchments and Glamours
step
    .goto Westfall,45.40,70.40
    >>Open |cRXP_PICK_Spellbook|r. Loot |cRXP_LOOT_Bewitchments and Glamours|r (Bewitchments and Glamours)
    *Bewitchments and Glamours: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 78142,1
step
    .goto Westfall,56.67,47.35
    >>Talk to |cRXP_FRIENDLY_Scout Riell|r
    .turnin 214 >>Turn in Red Silk Bandanas
    .target Scout Riell
    .isOnQuest 214
step
    .goto Westfall,41.51,66.73,0
    >>|cRXP_WARN_The next quests are for level 25 and up. If you're lower, do another zone of your level first|r
    .xp 25
step
    .goto Westfall,41.51,66.73
    >>Click |cRXP_PICK_Old Footlocker|r
    .turnin -67,1 >>Turn in The Legend of Stalvan if you have it
    .isOnQuest 67
step
    .goto Westfall,41.51,66.73
    >>Click |cRXP_PICK_Old Footlocker|r
    .accept 68 >>Accept The Legend of Stalvan
    *The Legend of Stalvan: keep it, you turn it in when you go to Clerk Daltry in Duskwood
    *Only if you have done The Legend of Stalvan (67, starts in Duskwood)
    .isQuestTurnedIn 67
]])

-- Source: guides/alliance/zones/10_22_Loch_Modan.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 1-10
<< Alliance
#name 10-22 Loch Modan (A)
#displayname 10-22 Loch Modan
#next 19-34 Wetlands (A)

step
    .goto Loch Modan,46.05,13.61,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Powder to Ironband: from Prospector Stormpike in Ironforge
    *Find Bingles: from Gnoarn in Ironforge
    *A Dark Threat Looms: from Ashlan Stonesmirk in Wetlands
    *Wet Job: from Mound of Dirt in Stonetalon Mountains
    +On my way
step
    .goto Loch Modan,22.07,73.13
    >>Talk to |cRXP_FRIENDLY_Mountaineer Cobbleflint|r
    .accept 224 >>Accept In Defense of the King's Lands
    .target Mountaineer Cobbleflint
step
    .goto Loch Modan,23.23,73.68
    >>Talk to |cRXP_FRIENDLY_Captain Rugelfuss|r
    .accept 267 >>Accept The Trogg Threat
    .target Captain Rugelfuss
step
    .goto Loch Modan,31.65,75.35
    >>Kill |cRXP_ENEMY_Stonesplinter Trogg|r (In Defense of the King's Lands)
    >>Kill |cRXP_ENEMY_Stonesplinter Trogg|r, |cRXP_ENEMY_Stonesplinter Seer|r or |cRXP_ENEMY_Stonesplinter Scout|r. Loot |cRXP_LOOT_Trogg Stone Tooth|r (The Trogg Threat)
    >>Kill |cRXP_ENEMY_Stonesplinter Scout|r (In Defense of the King's Lands)
    .complete 224,1
    .complete 267,1
    .complete 224,2
    .mob Stonesplinter Trogg
    .mob Stonesplinter Seer
    .mob Stonesplinter Scout
step
    .goto Loch Modan,23.23,73.68
    >>Talk to |cRXP_FRIENDLY_Captain Rugelfuss|r
    .turnin 267 >>Turn in The Trogg Threat
    .target Captain Rugelfuss
step
    .goto Loch Modan,22.07,73.13
    >>Talk to |cRXP_FRIENDLY_Mountaineer Cobbleflint|r
    .turnin 224 >>Turn in In Defense of the King's Lands
    .target Mountaineer Cobbleflint
step
    .goto Loch Modan,36.50,48.30
    >>Talk to |cRXP_FRIENDLY_Grenhild Darktalon|r
    .accept 86667 >>Accept Snowbound
    .target Grenhild Darktalon
step
    .goto Loch Modan,34.83,49.28,0
    >>Get |cRXP_LOOT_Jar of Snow|r. Check the quest log for where (Snowbound)
    .complete 86667,1
step
    .goto Loch Modan,34.83,49.28
    >>Talk to |cRXP_FRIENDLY_Vidra Hearthstove|r
    .accept 418 >>Accept Thelsamar Blood Sausages
    .target Vidra Hearthstove
step
    .goto Loch Modan,32.63,49.74
    >>Talk to |cRXP_FRIENDLY_Mountaineer Kadrell|r
    .turnin -414,1 >>Turn in Stout to Kadrell if you have it
    .accept 416 >>Accept Rat Catching
    .target Mountaineer Kadrell
step
    .goto Loch Modan,29.58,46.82
    >>Kill |cRXP_ENEMY_Forest Lurker|r. Loot |cRXP_LOOT_Spider Ichor|r (Thelsamar Blood Sausages)
    .complete 418,3
    .mob Forest Lurker
step
    .goto Loch Modan,36.42,20.53
    >>Kill |cRXP_ENEMY_Tunnel Rat Vermin|r, |cRXP_ENEMY_Tunnel Rat Digger|r or |cRXP_ENEMY_Tunnel Rat Geomancer|r. Loot |cRXP_LOOT_Tunnel Rat Ear|r (Rat Catching)
    .complete 416,1
    .mob Tunnel Rat Vermin
    .mob Tunnel Rat Digger
    .mob Tunnel Rat Geomancer
step
    .goto Loch Modan,41.77,19.05
    >>Talk to |cRXP_FRIENDLY_Norric Lochthane|r
    .turnin 86667 >>Turn in Snowbound
    .target Norric Lochthane
step
    .goto Loch Modan,64.94,38.83
    >>Kill |cRXP_ENEMY_Elder Mountain Boar|r or |cRXP_ENEMY_Mangy Mountain Boar|r. Loot |cRXP_LOOT_Boar Intestines|r (Thelsamar Blood Sausages)
    .complete 418,1
    .mob Elder Mountain Boar
    .mob Mangy Mountain Boar
step
    .goto Loch Modan,68.29,42.79
    >>Kill |cRXP_ENEMY_Black Bear Patriarch|r or |cRXP_ENEMY_Grizzled Black Bear|r. Loot |cRXP_LOOT_Bear Meat|r (Thelsamar Blood Sausages)
    .complete 418,2
    .mob Black Bear Patriarch
    .mob Grizzled Black Bear
step << Dwarf/Gnome
    .goto Loch Modan,37.02,47.81
    >>Talk to |cRXP_FRIENDLY_Brock Stoneseeker|r
    .turnin -6392,1 >>Turn in Return to Brock if you have it << Dwarf/Gnome
    .accept 6387 >>Accept Honor Students << Dwarf/Gnome
    .target Brock Stoneseeker
step
    .goto Loch Modan,34.83,49.28
    >>Talk to |cRXP_FRIENDLY_Vidra Hearthstove|r
    .turnin 418 >>Turn in Thelsamar Blood Sausages
    .target Vidra Hearthstove
step << Dwarf/Gnome
    .goto Loch Modan,33.94,50.95
    >>Talk to |cRXP_FRIENDLY_Thorgrum Borrelson|r
    .turnin 6387 >>Turn in Honor Students << Dwarf/Gnome
    .accept 6391 >>Accept Ride to Ironforge << Dwarf/Gnome
    .target Thorgrum Borrelson
    *Ride to Ironforge: keep it, you turn it in when you go to Golnir Bouldertoe in Ironforge
step
    .goto Loch Modan,32.63,49.74
    >>Talk to |cRXP_FRIENDLY_Mountaineer Kadrell|r
    .turnin 416 >>Turn in Rat Catching
    .target Mountaineer Kadrell
step
    .goto Loch Modan,32.63,49.74,0
    >>|cRXP_WARN_The next quests are for level 12 and up. If you're lower, do another zone of your level first|r
    .xp 12
step
    .goto Loch Modan,32.63,49.74
    >>Talk to |cRXP_FRIENDLY_Mountaineer Kadrell|r
    .accept 1339 >>Accept Mountaineer Stormpike's Task
    .target Mountaineer Kadrell
step
    .goto Loch Modan,37.24,47.38
    >>Talk to |cRXP_FRIENDLY_Jern Hornhelm|r
    .turnin -302,1 >>Turn in Powder to Ironband if you have it
    .target Jern Hornhelm
    .isOnQuest 302
step
    .goto Loch Modan,37.24,47.38
    >>Talk to |cRXP_FRIENDLY_Jern Hornhelm|r
    .accept 273 >>Accept Resupplying the Excavation
    .target Jern Hornhelm
    *Only if you have done Powder to Ironband (302, starts in Ironforge)
    .isQuestTurnedIn 302
step
    .goto Loch Modan,24.76,18.40
    >>Talk to |cRXP_FRIENDLY_Mountaineer Stormpike|r
    .turnin -353,1 >>Turn in Stormpike's Delivery if you have it
    .turnin 1339 >>Turn in Mountaineer Stormpike's Task
    .accept 307 >>Accept Filthy Paws
    .accept 1338 >>Accept Stormpike's Order
    .target Mountaineer Stormpike
    *Stormpike's Order: keep it, you turn it in when you go to Furen Longbeard in Stormwind City
step
    .goto Loch Modan,35.30,24.38
    >>Open |cRXP_PICK_Miners' League Crates|r. Loot |cRXP_LOOT_Miners' Gear|r (Filthy Paws)
    .complete 307,1
step
    .goto Loch Modan,24.76,18.40
    >>Talk to |cRXP_FRIENDLY_Mountaineer Stormpike|r
    .turnin 307 >>Turn in Filthy Paws
    .target Mountaineer Stormpike
step
    .goto Loch Modan,23.54,76.40
    >>Talk to |cRXP_FRIENDLY_Mountaineer Gravelgaw|r
    .accept 237 >>Accept In Defense of the King's Lands
    .target Mountaineer Gravelgaw
step
    .goto Loch Modan,34.63,84.87
    >>Kill |cRXP_ENEMY_Stonesplinter Seer|r (In Defense of the King's Lands)
    >>Kill |cRXP_ENEMY_Stonesplinter Skullthumper|r (In Defense of the King's Lands)
    .complete 237,2
    .complete 237,1
    .mob Stonesplinter Seer
    .mob Stonesplinter Skullthumper
step
    .goto Loch Modan,23.54,76.40
    >>Talk to |cRXP_FRIENDLY_Mountaineer Gravelgaw|r
    .turnin 237 >>Turn in In Defense of the King's Lands
    .target Mountaineer Gravelgaw
step
    .goto Loch Modan,23.47,74.51
    >>Talk to |cRXP_FRIENDLY_Mountaineer Wallbang|r
    .accept 263 >>Accept In Defense of the King's Lands
    .target Mountaineer Wallbang
step
    .goto Loch Modan,31.77,86.26
    >>Talk to |cRXP_FRIENDLY_Mountaineer Ylva|r
    .accept 86585 >>Accept Banner of the Fallen
    .target Mountaineer Ylva
step
    .goto Loch Modan,31.81,86.48
    >>Go to |cRXP_PICK_Headsplitter|r and do what the quest asks (Banner of the Fallen)
    .complete 86585,1
    .use 253247
    .target Headsplitter
step
    .goto Loch Modan,35.85,92.09
    >>Kill |cRXP_ENEMY_Stonesplinter Bonesnapper|r (In Defense of the King's Lands)
    >>Kill |cRXP_ENEMY_Stonesplinter Shaman|r (In Defense of the King's Lands)
    .complete 263,2
    .complete 263,1
    .mob Stonesplinter Bonesnapper
    .mob Stonesplinter Shaman
step
    .goto Loch Modan,23.47,74.51
    >>Talk to |cRXP_FRIENDLY_Mountaineer Wallbang|r
    .turnin 263 >>Turn in In Defense of the King's Lands
    .target Mountaineer Wallbang
step
    .goto Loch Modan,23.23,73.68
    >>Talk to |cRXP_FRIENDLY_Captain Rugelfuss|r
    .turnin 86585 >>Turn in Banner of the Fallen
    .accept 217 >>Accept In Defense of the King's Lands
    .target Captain Rugelfuss
step
    .goto Loch Modan,34.64,90.55
    >>Kill |cRXP_ENEMY_Brawler|r (In Defense of the King's Lands)
    >>Kill |cRXP_ENEMY_Gnasher|r (In Defense of the King's Lands)
    >>Kill |cRXP_ENEMY_Grawmug|r (In Defense of the King's Lands)
    .complete 217,3
    .complete 217,2
    .complete 217,1
    .mob Brawler
    .mob Gnasher
    .mob Grawmug
step
    .goto Loch Modan,23.23,73.68
    >>Talk to |cRXP_FRIENDLY_Captain Rugelfuss|r
    .turnin 217 >>Turn in In Defense of the King's Lands
    .target Captain Rugelfuss
step
    .goto Loch Modan,52.19,69.32
    >>Go to |cRXP_PICK_Miran|r or |cRXP_PICK_Huldar|r and do what the quest asks (Resupplying the Excavation)
    .complete 273,1
    .target Miran
    .target Huldar
    .isOnQuest 273
step
    .goto Loch Modan,52.19,69.32
    >>Talk to |cRXP_FRIENDLY_Huldar|r
    .turnin 273 >>Turn in Resupplying the Excavation
    .target Huldar
    .isOnQuest 273
step
    .goto Loch Modan,52.19,69.32
    >>Talk to |cRXP_FRIENDLY_Huldar|r
    .accept 454 >>Accept After the Ambush
    .target Huldar
    .isQuestTurnedIn 273
step
    .goto Loch Modan,52.21,69.43
    >>Talk to |cRXP_FRIENDLY_Miran|r
    .turnin 454 >>Turn in After the Ambush
    .target Miran
    .isOnQuest 454
step
    .goto Loch Modan,52.21,69.43
    >>Talk to |cRXP_FRIENDLY_Miran|r
    .accept 309 >>Accept Protecting the Shipment
    .target Miran
    .isQuestTurnedIn 454
step
    .goto Loch Modan,65.12,65.77
    >>Escort Miran to the excavation site (Protecting the Shipment)
    .complete 309,1
    .isOnQuest 309
step
    .goto Loch Modan,65.93,65.62
    >>Talk to |cRXP_FRIENDLY_Prospector Ironband|r
    .accept 298 >>Accept Excavation Progress Report
    .target Prospector Ironband
step
    .goto Loch Modan,65.93,65.62
    >>Talk to |cRXP_FRIENDLY_Prospector Ironband|r
    .turnin 309 >>Turn in Protecting the Shipment
    .target Prospector Ironband
    .isOnQuest 309
step
    .goto Loch Modan,83.47,65.46
    >>Talk to |cRXP_FRIENDLY_Daryl the Youngling|r
    .accept 257 >>Accept A Hunter's Boast
    .target Daryl the Youngling
step
    .goto Loch Modan,75.79,70.46
    >>Kill |cRXP_ENEMY_Mountain Buzzard|r (A Hunter's Boast)
    .complete 257,1
    .mob Mountain Buzzard
step
    .goto Loch Modan,83.47,65.46
    >>Talk to |cRXP_FRIENDLY_Daryl the Youngling|r
    .turnin 257 >>Turn in A Hunter's Boast
    .accept 258 >>Accept A Hunter's Challenge
    .target Daryl the Youngling
step
    .goto Loch Modan,81.76,61.66
    >>Talk to |cRXP_FRIENDLY_Marek Ironheart|r
    .accept 86758 >>Accept Twisting the Knife
    .accept 385 >>Accept Crocolisk Hunting
    .target Marek Ironheart
step
    .goto Loch Modan,63.56,47.92
    >>Talk to |cRXP_FRIENDLY_Bingles Blastenheimer|r
    .turnin -2039,1 >>Turn in Find Bingles if you have it
    .accept 2038 >>Accept Bingles' Missing Supplies
    .target Bingles Blastenheimer
step
    .goto Loch Modan,64.94,38.83
    >>Kill |cRXP_ENEMY_Elder Mountain Boar|r (A Hunter's Challenge)
    .complete 258,1
    .mob Elder Mountain Boar
step
    .goto Loch Modan,54.21,26.60
    >>Open |cRXP_PICK_Bingles's Blastencapper|r. Loot |cRXP_LOOT_Bingles' Blastencapper|r (Bingles' Missing Supplies)
    >>Open |cRXP_PICK_Bingles's Toolbucket|r. Loot |cRXP_LOOT_Bingles' Hammer|r (Bingles' Missing Supplies)
    .complete 2038,4
    .complete 2038,3
step
    .goto Loch Modan,48.38,20.51
    >>Open |cRXP_PICK_Bingles's Toolbucket|r. Loot |cRXP_LOOT_Bingles' Screwdriver|r (Bingles' Missing Supplies)
    .complete 2038,2
step
    .goto Loch Modan,48.73,30.09
    >>Open |cRXP_PICK_Bingles's Toolbucket|r. Loot |cRXP_LOOT_Bingles' Wrench|r (Bingles' Missing Supplies)
    .complete 2038,1
step
    .goto Loch Modan,37.24,47.38
    >>Talk to |cRXP_FRIENDLY_Jern Hornhelm|r
    .turnin 298 >>Turn in Excavation Progress Report
    .accept 301 >>Accept Report to Ironforge
    .target Jern Hornhelm
    *Report to Ironforge: keep it, you turn it in when you go to Prospector Stormpike in Ironforge
step
    .goto Loch Modan,61.93,44.39
    >>Kill |cRXP_ENEMY_Daggerfang|r, |cRXP_ENEMY_Loch Crocolisk|r or |cRXP_ENEMY_Large Loch Crocolisk|r. Loot |cRXP_LOOT_Crocolisk Skin|r (Crocolisk Hunting)
    >>Kill |cRXP_ENEMY_Daggerfang|r, |cRXP_ENEMY_Loch Crocolisk|r or |cRXP_ENEMY_Large Loch Crocolisk|r. Loot |cRXP_LOOT_Crocolisk Meat|r (Crocolisk Hunting)
    >>Kill |cRXP_ENEMY_Daggerfang|r. Loot |cRXP_LOOT_Marek's Croc-Hunting Knife|r (Twisting the Knife)
    .complete 385,2
    .complete 385,1
    .complete 86758,1
    .mob Daggerfang
    .mob Loch Crocolisk
    .mob Large Loch Crocolisk
step
    .goto Loch Modan,63.56,47.92
    >>Talk to |cRXP_FRIENDLY_Bingles Blastenheimer|r
    .turnin 2038 >>Turn in Bingles' Missing Supplies
    .target Bingles Blastenheimer
step
    .goto Loch Modan,81.76,61.66
    >>Talk to |cRXP_FRIENDLY_Marek Ironheart|r
    .turnin 86758 >>Turn in Twisting the Knife
    .turnin 385 >>Turn in Crocolisk Hunting
    .target Marek Ironheart
step
    .goto Loch Modan,83.47,65.46
    >>Talk to |cRXP_FRIENDLY_Daryl the Youngling|r
    .turnin 258 >>Turn in A Hunter's Challenge
    .target Daryl the Youngling
step
    .goto Loch Modan,81.73,64.14,0
    >>|cRXP_WARN_The next quests are for level 15 and up. If you're lower, do another zone of your level first|r
    .xp 15
step
    .goto Loch Modan,81.73,64.14
    >>Talk to |cRXP_FRIENDLY_Vyrin Swiftwind|r
    .accept 271 >>Accept Vyrin's Revenge
    .target Vyrin Swiftwind
step
    .goto Loch Modan,68.69,62.43
    >>Open |cRXP_PICK_Excavation Tools|r until you get |cRXP_LOOT_Excavation Tools|r, then use it to start the quest
    .collect 278049,1,86613
    .use 278049
    .accept 86613 >>Accept Excavation Tools
step
    .goto Loch Modan,48.10,39.40,0
    >>You already carry |cRXP_LOOT_Excavation Tools|r (Excavation Tools)
    .complete 86613,1
step
    .goto Loch Modan,48.10,39.40
    >>Click |cRXP_PICK_Discarded Fishing Toolbox|r
    .accept 86614 >>Accept Silver of the Waves
step
    .goto Loch Modan,46.05,13.61
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Hinderweir VII|r
    .turnin -274,1 >>Turn in A Dark Threat Looms if you have it
    .accept 250 >>Accept A Dark Threat Looms (level 16)
    .target Chief Engineer Hinderweir VII
step
    .goto Loch Modan,46.05,13.61
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Hinderweir VII|r
    .accept 278 >>Accept A Dark Threat Looms (level 16)
    .target Chief Engineer Hinderweir VII
    *Only if you have done A Dark Threat Looms (274, starts in Wetlands)
    .isQuestTurnedIn 274
step
    .goto Loch Modan,32.81,30.61
    >>Kill |cRXP_ENEMY_Forest Lurker|r. Loot |cRXP_LOOT_Lurker Venom|r (A Dark Threat Looms)
    .complete 278,1
    .mob Forest Lurker
    .isOnQuest 278
step
    .goto Loch Modan,34.60,44.47
    >>Talk to |cRXP_FRIENDLY_Magistrate Bluntnose|r
    .accept 255 >>Accept Mercenaries
    .target Magistrate Bluntnose
step
    .goto Loch Modan,37.24,47.38
    >>Talk to |cRXP_FRIENDLY_Jern Hornhelm|r
    .accept 436 >>Accept Ironband's Excavation
    .target Jern Hornhelm
step
    .goto Loch Modan,37.92,63.38
    >>Kill |cRXP_ENEMY_Ol' Sooty|r (elite, bring help). Loot |cRXP_LOOT_Ol' Sooty's Head|r (Vyrin's Revenge)
    .complete 271,1
    .mob Ol' Sooty
step
    .goto Loch Modan,64.90,66.66
    >>Talk to |cRXP_FRIENDLY_Magmar Fellhew|r
    .turnin 436 >>Turn in Ironband's Excavation
    .accept 297 >>Accept Gathering Idols
    .target Magmar Fellhew
step
    .goto Loch Modan,65.93,65.62
    >>Talk to |cRXP_FRIENDLY_Prospector Ironband|r
    .turnin 86613 >>Turn in Excavation Tools
    .target Prospector Ironband
step
    .goto Loch Modan,70.63,64.78
    >>Kill |cRXP_ENEMY_Stonesplinter Digger|r, |cRXP_ENEMY_Stonesplinter Geomancer|r or |cRXP_ENEMY_Berserk Trogg|r. Loot |cRXP_LOOT_Carved Stone Idol|r (Gathering Idols)
    .complete 297,1
    .mob Stonesplinter Digger
    .mob Stonesplinter Geomancer
    .mob Berserk Trogg
step
    .goto Loch Modan,83.47,65.46
    >>Talk to |cRXP_FRIENDLY_Daryl the Youngling|r
    .turnin 271 >>Turn in Vyrin's Revenge
    .accept 531 >>Accept Vyrin's Revenge
    .target Daryl the Youngling
step
    .goto Loch Modan,81.73,64.14
    >>Talk to |cRXP_FRIENDLY_Vyrin Swiftwind|r
    .turnin 531 >>Turn in Vyrin's Revenge
    .target Vyrin Swiftwind
step
    .goto Loch Modan,64.90,66.66
    >>Talk to |cRXP_FRIENDLY_Magmar Fellhew|r
    .turnin 297 >>Turn in Gathering Idols
    .target Magmar Fellhew
step
    .goto Loch Modan,61.93,44.39
    >>Kill |cRXP_ENEMY_Daggerfang|r, |cRXP_ENEMY_Loch Crocolisk|r or |cRXP_ENEMY_Large Loch Crocolisk|r. Loot |cRXP_LOOT_Crocolisk Tear|r (A Dark Threat Looms)
    .complete 278,3
    .mob Daggerfang
    .mob Loch Crocolisk
    .mob Large Loch Crocolisk
    .isOnQuest 278
step
    .goto Loch Modan,69.67,25.54
    >>Kill |cRXP_ENEMY_Mo'grosh Ogre|r (elite, bring help) (Mercenaries)
    .complete 255,1
    .mob Mo'grosh Ogre
step
    .goto Loch Modan,69.67,25.54
    >>Kill |cRXP_ENEMY_Mo'grosh Shaman|r, |cRXP_ENEMY_Mo'grosh Enforcer|r or |cRXP_ENEMY_Mo'grosh Ogre|r (elite, bring help). Loot |cRXP_LOOT_Mo'grosh Crystal|r (A Dark Threat Looms)
    .complete 278,2
    .mob Mo'grosh Shaman
    .mob Mo'grosh Enforcer
    .mob Mo'grosh Ogre
    .isOnQuest 278
step
    .goto Loch Modan,70.83,23.85
    >>Kill |cRXP_ENEMY_Mo'grosh Enforcer|r (elite, bring help) (Mercenaries)
    .complete 255,3
    .mob Mo'grosh Enforcer
step
    .goto Loch Modan,75.84,17.51
    >>Kill |cRXP_ENEMY_Mo'grosh Brute|r (elite, bring help) (Mercenaries)
    .complete 255,2
    .mob Mo'grosh Brute
step
    .goto Loch Modan,77.40,14.00
    >>Click |cRXP_PICK_Scrolls|r
    .accept 78148 >>Accept Runes of the Sorcerer-Kings
step
    .goto Loch Modan,77.40,14.00
    >>Open |cRXP_PICK_Scrolls|r. Loot |cRXP_LOOT_Runes of the Sorcerer-Kings|r (Runes of the Sorcerer-Kings)
    *Runes of the Sorcerer-Kings: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 78148,1
step
    .goto Loch Modan,56.05,13.24
    >>Click |cRXP_PICK_Suspicious Barrel|r
    .turnin 250 >>Turn in A Dark Threat Looms
    .accept 199 >>Accept A Dark Threat Looms (level 16)
step
    .goto Loch Modan,46.05,13.61
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Hinderweir VII|r
    .turnin 199 >>Turn in A Dark Threat Looms
    .accept 161 >>Accept A Dark Threat Looms (level 16)
    .target Chief Engineer Hinderweir VII
    *A Dark Threat Looms: keep it, you turn it in when you go to Ashlan Stonesmirk in Wetlands
step
    .goto Loch Modan,46.05,13.61
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Hinderweir VII|r
    .turnin 278 >>Turn in A Dark Threat Looms
    .target Chief Engineer Hinderweir VII
    .isOnQuest 278
step
    .goto Loch Modan,46.05,13.61
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Hinderweir VII|r
    .accept 280 >>Accept A Dark Threat Looms (level 16)
    .target Chief Engineer Hinderweir VII
    .isQuestTurnedIn 278
step
    .goto Loch Modan,50.58,14.30
    >>Click |cRXP_PICK_Explosive Charge|r
    .turnin 280 >>Turn in A Dark Threat Looms
    .isOnQuest 280
step
    .goto Loch Modan,50.58,14.30
    >>Click |cRXP_PICK_Explosive Charge|r
    .accept 283 >>Accept A Dark Threat Looms (level 16)
    .isQuestTurnedIn 280
step
    .goto Loch Modan,46.05,13.61
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Hinderweir VII|r
    .turnin 283 >>Turn in A Dark Threat Looms
    .target Chief Engineer Hinderweir VII
    .isOnQuest 283
step
    .goto Loch Modan,40.28,39.28
    >>Talk to |cRXP_FRIENDLY_Khara Deepwater|r
    .turnin 86614 >>Turn in Silver of the Waves
    .target Khara Deepwater
step
    .goto Loch Modan,34.60,44.47
    >>Talk to |cRXP_FRIENDLY_Magistrate Bluntnose|r
    .turnin 255 >>Turn in Mercenaries
    .target Magistrate Bluntnose
step
    .goto Loch Modan,37.30,46.52,0
    >>|cRXP_WARN_The next quests are for level 19 and up. If you're lower, do another zone of your level first|r
    .xp 19
step
    .goto Loch Modan,37.30,46.52
    >>Click |cRXP_PICK_WANTED|r
    .accept 256 >>Accept WANTED: Chok'sul
step
    .goto Loch Modan,49.45,12.86
    >>Click |cRXP_PICK_Carved Figurine|r
    .turnin -79974,1 >>Turn in Wet Job if you have it
    .isOnQuest 79974
step
    .goto Loch Modan,49.45,12.86
    >>Click |cRXP_PICK_Carved Figurine|r
    .accept 79975 >>Accept Eagle's Fist
    *Eagle's Fist: keep it, you turn it in when you go to Messenger Bag in Arathi Highlands
    *Only if you have done Wet Job (79974, starts in Stonetalon Mountains)
    .isQuestTurnedIn 79974
step
    .goto Loch Modan,79.59,14.70
    >>Kill |cRXP_ENEMY_Chok'sul|r (elite, bring help). Loot |cRXP_LOOT_Chok'sul's Head|r (WANTED: Chok'sul)
    .complete 256,1
    .mob Chok'sul
step
    .goto Loch Modan,65.93,65.62
    >>Talk to |cRXP_FRIENDLY_Prospector Ironband|r
    .turnin -707,1 >>Turn in Ironband Wants You! if you have it
    .target Prospector Ironband
    .isOnQuest 707
step
    .goto Loch Modan,32.63,49.74
    >>Talk to |cRXP_FRIENDLY_Mountaineer Kadrell|r
    .accept 467 >>Accept Stonegear's Search (level 20)
    .accept 468 >>Accept Report to Mountaineer Rockgar
    .target Mountaineer Kadrell
    *Stonegear's Search: keep it, you turn it in when you go to Pilot Stonegear in Dun Morogh
step
    .goto Loch Modan,34.60,44.47
    >>Talk to |cRXP_FRIENDLY_Magistrate Bluntnose|r
    .turnin 256 >>Turn in WANTED: Chok'sul
    .target Magistrate Bluntnose
step
    .goto Loch Modan,25.44,10.38
    >>Talk to |cRXP_FRIENDLY_Mountaineer Rockgar|r
    .turnin 468 >>Turn in Report to Mountaineer Rockgar
    .target Mountaineer Rockgar
]])

-- Source: guides/alliance/zones/10_41_Stormwind_City.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 1-10
<< Alliance
#name 10-41 Stormwind City (A)
#displayname 10-41 Stormwind City
#next 29-50 Stranglethorn Vale (A)

step
    .goto Stormwind City,42.53,72.36,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Explosive Consultation: from Alba Fairmoon in Westfall
    *Messenger to Stormwind: from Magistrate Solomon in Redridge Mountains
    *Expanding Horizons: from Thundris Windweaver in Darkshore
    *The Defias Brotherhood: from Gryan Stoutmantle in Westfall
    *Speak with Shoni: from Gnoarn in Ironforge
    *An Old History Book: from Flesh Eater in Duskwood
    *A Friend of the Family: from Captain Stoutfist in Wetlands
    *Seeking Wisdom: from Sven Yorgen in Duskwood
    *Blessed Arm: from Glorin Steelbrow in Wetlands
    *The Missing Diplomat: from Watcher Backus in Duskwood
    +On my way
step
    .goto Stormwind City,63.76,73.59
    >>Talk to |cRXP_FRIENDLY_Renato Gallina|r
    .accept 332 >>Accept Wine Shop Advert
    .target Renato Gallina
step
    .goto Stormwind City,62.32,67.95
    >>Talk to |cRXP_FRIENDLY_Harlan Bagley|r
    .accept 333 >>Accept Harlan Needs a Resupply
    .target Harlan Bagley
step
    .goto Stormwind City,58.09,67.49
    >>Talk to |cRXP_FRIENDLY_Rema Schneider|r
    .turnin 333 >>Turn in Harlan Needs a Resupply
    .accept 334 >>Accept Package for Thurman
    .target Rema Schneider
step
    .goto Stormwind City,60.28,76.75
    >>Talk to |cRXP_FRIENDLY_Suzetta Gallina|r
    .turnin 332 >>Turn in Wine Shop Advert
    .target Suzetta Gallina
step
    .goto Stormwind City,52.59,83.40
    >>Talk to |cRXP_FRIENDLY_Thurman Schneider|r
    .turnin 334 >>Turn in Package for Thurman
    .target Thurman Schneider
step
    .goto Stormwind City,30.49,28.75,0
    >>|cRXP_WARN_The next quests are for level 10 and up. If you're lower, do another zone of your level first|r
    .xp 10
step
    .goto Stormwind City,30.49,28.75
    >>Talk to |cRXP_FRIENDLY_Manifest Clerk Philmor|r
    .accept 97220 >>Accept Philmor's Favor
    .target Manifest Clerk Philmor
step << Skyborne
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r
    .turnin -94947,1 >>Turn in Welcome to Azeroth if you have it << Skyborne
    .target Highlord Bolvar Fordragon
    .isOnQuest 94947
step << Skyborne
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r
    .accept 98021 >>Accept Journey to Sentinel Hill << Skyborne
    .target Highlord Bolvar Fordragon
    *Journey to Sentinel Hill: keep it, you turn it in when you go to Gryan Stoutmantle in Westfall
    *Only if you have done Welcome to Azeroth (94947, starts in Alterac Mountains)
    .isQuestTurnedIn 94947
step << Skyborne
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r
    .accept 93963 >>Accept Exploring the Alliance << Skyborne
    .target Highlord Bolvar Fordragon
    *Only if you have done Welcome to Azeroth (94947, starts in Alterac Mountains)
    .isQuestTurnedIn 94947
step << Skyborne
    .goto Stormwind City,78.98,45.00
    >>Go to |cRXP_PICK_Randal Emerson|r and do what the quest asks (Exploring the Alliance)
    .complete 93963,1
    .target Randal Emerson
    .isOnQuest 93963
step << Human
    .goto Stormwind City,77.17,60.99
    >>Talk to |cRXP_FRIENDLY_Osric Strang|r
    .turnin -6281,1 >>Turn in Continue to Stormwind if you have it << Human
    .target Osric Strang
    .isOnQuest 6281
step << Human
    .goto Stormwind City,77.17,60.99
    >>Talk to |cRXP_FRIENDLY_Osric Strang|r
    .accept 6261 >>Accept Dungar Longdrink << Human
    .target Osric Strang
    *Only if you have done Continue to Stormwind (6281, starts in Westfall)
    .isQuestTurnedIn 6281
step << Human
    .goto Stormwind City,71.29,72.23
    >>Talk to |cRXP_FRIENDLY_Dungar Longdrink|r
    .turnin 6261 >>Turn in Dungar Longdrink << Human
    .target Dungar Longdrink
    .isOnQuest 6261
step << Human
    .goto Stormwind City,71.29,72.23
    >>Talk to |cRXP_FRIENDLY_Dungar Longdrink|r
    .accept 6285 >>Accept Return to Lewis << Human
    .target Dungar Longdrink
    *Return to Lewis: keep it, you turn it in when you go to Quartermaster Lewis in Westfall
    .isQuestTurnedIn 6261
step
    .goto Stormwind City,66.56,73.37
    >>Talk to |cRXP_FRIENDLY_Elaine Trias|r
    .turnin 97220 >>Turn in Philmor's Favor
    .accept 97222 >>Accept Gatehouse Goods
    .target Elaine Trias
step
    .goto Stormwind City,66.48,74.80
    >>Go to |cRXP_PICK_Gatehouse Door|r and do what the quest asks (Gatehouse Goods)
    .complete 97222,1
    .use 277198
step
    .goto Stormwind City,66.56,73.37
    >>Talk to |cRXP_FRIENDLY_Elaine Trias|r
    .turnin 97222 >>Turn in Gatehouse Goods
    .target Elaine Trias
step << Skyborne
    .goto Darnassus,39.10,81.59
    >>Talk to |cRXP_FRIENDLY_Tyrande Whisperwind|r or do what the quest asks there (Exploring the Alliance)
    .complete 93963,4
    .target Tyrande Whisperwind
    .isOnQuest 93963
step << Skyborne
    .goto Ironforge,68.75,48.97
    >>Talk to |cRXP_FRIENDLY_High Tinker Mekkatorque|r or do what the quest asks there (Exploring the Alliance)
    .complete 93963,2
    .target High Tinker Mekkatorque
    .isOnQuest 93963
step << Skyborne
    .goto Ironforge,39.09,56.20
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r or do what the quest asks there (Exploring the Alliance)
    .complete 93963,3
    .target King Magni Bronzebeard
    .isOnQuest 93963
step << Skyborne
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r
    .turnin 93963 >>Turn in Exploring the Alliance << Skyborne
    .target Highlord Bolvar Fordragon
    .isOnQuest 93963
step
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r
    .turnin -1097,1 >>Turn in Elmore's Task if you have it
    .accept 353 >>Accept Stormpike's Delivery
    .target Grimand Elmore
    *Stormpike's Delivery: keep it, you turn it in when you go to Mountaineer Stormpike in Loch Modan
step
    .goto Stormwind City,61.88,30.56,0
    >>|cRXP_WARN_The next quests are for level 13 and up. If you're lower, do another zone of your level first|r
    .xp 13
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r
    .turnin -92748,1 >>Turn in Explosive Consultation if you have it
    .target Sprite Jumpsprocket
    .isOnQuest 92748
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r
    .accept 92749 >>Accept A Dynamite Plan
    .target Sprite Jumpsprocket
    *A Dynamite Plan: needed for quests in The Deadmines
    *Only if you have done Explosive Consultation (92748, starts in Westfall)
    .isQuestTurnedIn 92748
step
    .goto Stormwind City,61.88,30.56,0
    >>Bring |cRXP_LOOT_Rough Dynamite|r: from the auction house, a vendor or a profession (A Dynamite Plan)
    .complete 92749,1
    .isOnQuest 92749
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r
    .turnin 92749 >>Turn in A Dynamite Plan
    .target Sprite Jumpsprocket
    .isOnQuest 92749
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r
    .accept 92750 >>Accept Detonation at a Distance
    .target Sprite Jumpsprocket
    *Detonation at a Distance: needed for quests in The Deadmines
    *Only if you have done Explosive Consultation (92748, starts in Westfall)
    .isQuestTurnedIn 92748
step
    .goto Stormwind City,59.40,34.26
    >>Talk to |cRXP_FRIENDLY_Borgus Steelhand|r
    .accept 97894 >>Accept Business in Auberdine
    .target Borgus Steelhand
    *Business in Auberdine: keep it, you turn it in when you go to Gorbold Steelhand in Darkshore
step
    .goto Stormwind City,38.84,62.35
    >>Talk to |cRXP_FRIENDLY_Roy Lewells|r
    .accept 97234 >>Accept Reading Room
    .target Roy Lewells
step
    .goto Stormwind City,69.17,82.72
    >>Talk to |cRXP_FRIENDLY_General Marcus Jonathan|r
    .turnin -120,1 >>Turn in Messenger to Stormwind if you have it
    .target General Marcus Jonathan
    .isOnQuest 120
step
    .goto Stormwind City,69.17,82.72
    >>Talk to |cRXP_FRIENDLY_General Marcus Jonathan|r
    .accept 121 >>Accept Messenger to Stormwind (level 14)
    .target General Marcus Jonathan
    *Messenger to Stormwind: keep it, you turn it in when you go to Magistrate Solomon in Redridge Mountains
    *Only if you have done Messenger to Stormwind (120, starts in Redridge Mountains)
    .isQuestTurnedIn 120
step
    .goto Stormwind City,78.31,70.74
    >>Talk to |cRXP_FRIENDLY_Master Mathias Shaw|r
    .turnin -135,1 >>Turn in The Defias Brotherhood if you have it
    .target Master Mathias Shaw
    .isOnQuest 135
step
    .goto Stormwind City,78.31,70.74
    >>Talk to |cRXP_FRIENDLY_Master Mathias Shaw|r
    .accept 141 >>Accept The Defias Brotherhood (level 14)
    .target Master Mathias Shaw
    *The Defias Brotherhood: keep it, you turn it in when you go to Gryan Stoutmantle in Westfall
    *The Defias Brotherhood: needed for quests in The Deadmines
    *Only if you have done The Defias Brotherhood (135, starts in Westfall)
    .isQuestTurnedIn 135
step
    .goto Stormwind City,80.28,70.07
    >>Talk to |cRXP_FRIENDLY_Jasper Fel|r
    .turnin 92750 >>Turn in Detonation at a Distance
    .target Jasper Fel
    .isOnQuest 92750
step
    .goto Stormwind City,80.28,70.07
    >>Talk to |cRXP_FRIENDLY_Jasper Fel|r
    .accept 92751 >>Accept Detonation at a Distance
    .target Jasper Fel
    *Detonation at a Distance: needed for quests in The Deadmines
    .isQuestTurnedIn 92750
step
    .goto Stormwind City,75.05,30.12
    >>Talk to |cRXP_FRIENDLY_Donyal Tovald|r
    .turnin 97234 >>Turn in Reading Room
    .accept 97237 >>Accept Shelf Picked
    .target Donyal Tovald
step
    .goto Stormwind City,75.62,30.49
    >>Open |cRXP_PICK_Trollbane Conquests|r. Loot |cRXP_LOOT_Trollbane Conquests|r (Shelf Picked)
    >>Open |cRXP_PICK_Field Accounts of Horde Razings|r. Loot |cRXP_LOOT_Field Accounts of Horde Razings|r (Shelf Picked)
    >>Open |cRXP_PICK_The Forsaken Ally|r. Loot |cRXP_LOOT_The Forsaken Ally|r (Shelf Picked)
    >>Open |cRXP_PICK_Cycles of Morality|r. Loot |cRXP_LOOT_Cycles of Morality|r (Shelf Picked)
    .complete 97237,2
    .complete 97237,1
    .complete 97237,3
    .complete 97237,4
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r
    .turnin 92751 >>Turn in Detonation at a Distance
    .target Sprite Jumpsprocket
    .isOnQuest 92751
step
    .goto Stormwind City,61.88,30.56
    >>Talk to |cRXP_FRIENDLY_Sprite Jumpsprocket|r
    .accept 92752 >>Accept Explosive Consultation
    .target Sprite Jumpsprocket
    *Explosive Consultation: keep it, you turn it in when you go to Alba Fairmoon in Westfall
    *Explosive Consultation: needed for quests in The Deadmines
    .isQuestTurnedIn 92749
step
    .goto Stormwind City,38.84,62.35
    >>Talk to |cRXP_FRIENDLY_Roy Lewells|r
    .turnin 97237 >>Turn in Shelf Picked
    .target Roy Lewells
step
    .goto Stormwind City,57.74,47.86
    >>Talk to |cRXP_FRIENDLY_Baros Alexston|r
    .turnin -97914,1 >>Turn in Expanding Horizons if you have it
    .target Baros Alexston
    .isOnQuest 97914
step
    .goto Stormwind City,57.74,47.86
    >>Talk to |cRXP_FRIENDLY_Baros Alexston|r
    .accept 97926 >>Accept Making Do
    .target Baros Alexston
    *Making Do: keep it, you turn it in when you go to Thundris Windweaver in Darkshore
    *Only if you have done Expanding Horizons (97914, starts in Darkshore)
    .isQuestTurnedIn 97914
step
    .goto Stormwind City,57.74,47.86,0
    >>|cRXP_WARN_The next quests are for level 17 and up. If you're lower, do another zone of your level first|r
    .xp 17
step
    .goto Stormwind City,57.74,47.86
    >>Talk to |cRXP_FRIENDLY_Baros Alexston|r
    .turnin 373 >>Turn in The Unsent Letter
    .target Baros Alexston
    .isOnQuest 373
step
    .goto Stormwind City,57.74,47.86
    >>Talk to |cRXP_FRIENDLY_Baros Alexston|r
    .accept 389 >>Accept Bazil Thredd
    .target Baros Alexston
    *Bazil Thredd: needed for quests in The Stockade
    .isQuestTurnedIn 373
step
    .goto Stormwind City,62.63,34.11
    >>Talk to |cRXP_FRIENDLY_Shoni the Shilent|r
    .turnin -2041,1 >>Turn in Speak with Shoni if you have it
    .accept 2040 >>Accept Underground Assault
    .target Shoni the Shilent
    *Underground Assault: done inside The Deadmines. Pick it up now, finish it with a group
step
    .goto Stormwind City,56.31,53.99
    >>Talk to |cRXP_FRIENDLY_Orphan Matron Nightingale|r
    .turnin -92415,1 >>Turn in Remember That I Love You if you have it
    .target Orphan Matron Nightingale
    .isOnQuest 92415
step
    .goto Stormwind City,56.31,53.99
    >>Talk to |cRXP_FRIENDLY_Orphan Matron Nightingale|r
    .accept 95161 >>Accept Remember That I Love You
    .target Orphan Matron Nightingale
    *Remember That I Love You: keep it, you turn it in when you go to Avette Fellwood in Duskwood
    *Only if you have done Remember That I Love You (92415)
    .isQuestTurnedIn 92415
step
    .goto Stormwind City,69.17,82.72
    >>Talk to |cRXP_FRIENDLY_General Marcus Jonathan|r
    .turnin -95195,1 >>Turn in Bloodied Insignia if you have it
    .target General Marcus Jonathan
    .isOnQuest 95195
step
    .goto Stormwind City,53.02,86.64
    >>Talk to |cRXP_FRIENDLY_Collin Mauren|r
    .turnin -1075,1 >>Turn in A Scroll from Mauren if you have it
    .turnin -1076,1 >>Turn in Devils in Westfall if you have it
    .target Collin Mauren
    .isOnQuest 1075,1076
step
    .goto Stormwind City,53.02,86.64
    >>Talk to |cRXP_FRIENDLY_Collin Mauren|r
    .accept 1077 >>Accept Special Delivery for Gaxim
    .target Collin Mauren
    *Special Delivery for Gaxim: keep it, you turn it in when you go to Gaxim Rustfizzle in Stonetalon Mountains
    *Only if you have done Devils in Westfall (1076, starts in Stormwind City)
    .isQuestTurnedIn 1076
step
    .goto Stormwind City,48.94,86.54
    >>Talk to |cRXP_FRIENDLY_Garion Wendell|r
    .accept 79091 >>Accept Archmage Antonidas: The Unabridged Autobiography
    .target Garion Wendell
step
    .goto Stormwind City,51.49,69.38
    >>Talk to |cRXP_FRIENDLY_Warden Thelwater|r
    .turnin 389 >>Turn in Bazil Thredd
    .target Warden Thelwater
    .isOnQuest 389
step
    .goto Stormwind City,51.49,69.38,0
    >>|cRXP_WARN_The next quests are for level 21 and up. If you're lower, do another zone of your level first|r
    .xp 21
step
    .goto Stormwind City,51.49,69.38
    >>Talk to |cRXP_FRIENDLY_Warden Thelwater|r
    .accept 387 >>Accept Quell the Uprising (level 22)
    .target Warden Thelwater
    *Quell the Uprising: done inside The Stockade. Pick it up now, finish it with a group
step
    .goto Stormwind City,55.04,54.16
    >>Talk to |cRXP_FRIENDLY_Brother Kristoff|r
    .accept 343 >>Accept Speaking of Fortitude
    .target Brother Kristoff
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r
    .turnin -98190,1 >>Turn in A Friend of the Family if you have it
    .target Highlord Bolvar Fordragon
    .isOnQuest 98190
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r
    .accept 98191 >>Accept A Friend of the Family
    .target Highlord Bolvar Fordragon
    *Only if you have done A Friend of the Family (98190, starts in Wetlands)
    .isQuestTurnedIn 98190
step
    .goto Stormwind City,77.07,30.21
    >>Talk to |cRXP_FRIENDLY_Milton Sheaf|r
    .turnin 343 >>Turn in Speaking of Fortitude
    .accept 344 >>Accept Brother Paxton
    .target Milton Sheaf
step
    .goto Ironforge,76.00,10.40
    >>Open |cRXP_PICK_Library Book|r. Loot |cRXP_LOOT_Archmage Antonidas: The Unabridged Autobiography|r (Archmage Antonidas: The Unabridged Autobiography)
    .complete 79091,1
step
    .goto Elwynn Forest,49.61,40.41
    >>Talk to |cRXP_FRIENDLY_Brother Paxton|r
    .turnin 344 >>Turn in Brother Paxton
    .turnin -347,1 >>Turn in Rethban Ore if you have it
    .target Brother Paxton
step
    .goto Stormwind City,76.42,63.67
    >>Talk to |cRXP_FRIENDLY_Nikova Raskol|r
    .accept 388 >>Accept The Color of Blood (level 22)
    .target Nikova Raskol
    *The Color of Blood: done inside The Stockade. Pick it up now, finish it with a group
step
    .goto Stormwind City,51.05,48.39
    >>Talk to |cRXP_FRIENDLY_Brother Sarno|r
    .accept 2923 >>Accept Tinkmaster Overspark
    .target Brother Sarno
    *Tinkmaster Overspark: keep it, you turn it in when you go to Tinkmaster Overspark in Ironforge
    *Tinkmaster Overspark: a quest of Gnomeregan, done there or close by
step
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r
    .turnin 98191 >>Turn in A Friend of the Family
    .target Lord Grayson Shadowbreaker
    .isOnQuest 98191
step
    .goto Stormwind City,36.24,67.61
    >>Talk to |cRXP_FRIENDLY_Argos Nightwhisper|r
    .accept 3765 >>Accept The Corruption Abroad
    .target Argos Nightwhisper
    *The Corruption Abroad: keep it, you turn it in when you go to Gershala Nightwhisper in Darkshore
step
    .goto Stormwind City,48.94,86.54
    >>Talk to |cRXP_FRIENDLY_Garion Wendell|r
    .turnin 79091 >>Turn in Archmage Antonidas: The Unabridged Autobiography
    .target Garion Wendell
step
    .goto Stormwind City,40.14,85.31,0
    >>|cRXP_WARN_The next quests are for level 25 and up. If you're lower, do another zone of your level first|r
    .xp 25
step
    .goto Stormwind City,40.14,85.31
    >>Talk to |cRXP_FRIENDLY_Zardeth of the Black Claw|r
    .turnin -335,1 >>Turn in A Noble Brew if you have it
    .target Zardeth of the Black Claw
    .isOnQuest 335
step
    .goto Stormwind City,40.14,85.31
    >>Talk to |cRXP_FRIENDLY_Zardeth of the Black Claw|r
    .accept 336 >>Accept A Noble Brew
    .target Zardeth of the Black Claw
    *Only if you have done A Noble Brew (335, starts in Stormwind City)
    .isQuestTurnedIn 335
step
    .goto Stormwind City,42.53,72.36
    >>Talk to |cRXP_FRIENDLY_Caretaker Folsom|r
    .turnin -70,1 >>Turn in The Legend of Stalvan if you have it
    .target Caretaker Folsom
    .isOnQuest 70
step
    .goto Stormwind City,42.53,72.36
    >>Talk to |cRXP_FRIENDLY_Caretaker Folsom|r
    .accept 72 >>Accept The Legend of Stalvan
    .target Caretaker Folsom
    *Only if you have done The Legend of Stalvan (70, starts in Elwynn Forest)
    .isQuestTurnedIn 70
step
    .goto Stormwind City,42.47,72.05
    >>Click |cRXP_PICK_Sealed Crate|r
    .turnin 72 >>Turn in The Legend of Stalvan
    .isOnQuest 72
step
    .goto Stormwind City,42.47,72.05
    >>Click |cRXP_PICK_Sealed Crate|r
    .accept 74 >>Accept The Legend of Stalvan
    .isQuestTurnedIn 72
step
    .goto Stormwind City,51.49,69.38
    >>Talk to |cRXP_FRIENDLY_Warden Thelwater|r
    .accept 391 >>Accept The Stockade Riots
    .target Warden Thelwater
    *The Stockade Riots: done inside The Stockade. Pick it up now, finish it with a group
    .isQuestTurnedIn 389
step
    .goto Stormwind City,51.49,69.38
    >>Talk to |cRXP_FRIENDLY_Warden Thelwater|r
    .accept 392 >>Accept The Curious Visitor
    .target Warden Thelwater
    .isQuestTurnedIn 391
step
    .goto Stormwind City,48.43,50.22
    >>Talk to |cRXP_FRIENDLY_Lord Grayson Shadowbreaker|r
    .accept 98219 >>Accept The Shamed Lieutenant
    .target Lord Grayson Shadowbreaker
    *The Shamed Lieutenant: keep it, you turn it in when you go to Lieutenant Farren Orinelle in Hillsbrad Foothills
    .isQuestTurnedIn 98191
step
    .goto Stormwind City,49.93,45.99
    >>Talk to |cRXP_FRIENDLY_Bishop Farthing|r
    .turnin -269,1 >>Turn in Seeking Wisdom if you have it
    .target Bishop Farthing
    .isOnQuest 269
step
    .goto Stormwind City,49.93,45.99
    >>Talk to |cRXP_FRIENDLY_Bishop Farthing|r
    .accept 270 >>Accept The Doomed Fleet
    .target Bishop Farthing
    *The Doomed Fleet: keep it, you turn it in when you go to Glorin Steelbrow in Wetlands
    *Only if you have done Seeking Wisdom (269, starts in Duskwood)
    .isQuestTurnedIn 269
step
    .goto Stormwind City,50.31,45.47
    >>Talk to |cRXP_FRIENDLY_Archbishop Benedictus|r
    .turnin -293,1 >>Turn in Cleansing the Eye if you have it
    .target Archbishop Benedictus
    .isOnQuest 293
step
    .goto Stormwind City,57.74,47.86
    >>Talk to |cRXP_FRIENDLY_Baros Alexston|r
    .turnin 392 >>Turn in The Curious Visitor
    .target Baros Alexston
    .isOnQuest 392
step
    .goto Stormwind City,57.74,47.86
    >>Talk to |cRXP_FRIENDLY_Baros Alexston|r
    .accept 393 >>Accept Shadow of the Past
    .target Baros Alexston
    .isQuestTurnedIn 392
step
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r
    .turnin -322,1 >>Turn in Blessed Arm if you have it
    .target Grimand Elmore
    .isOnQuest 322
step
    .goto Stormwind City,59.73,33.78
    >>Talk to |cRXP_FRIENDLY_Grimand Elmore|r
    .accept 325 >>Accept Armed and Ready
    .target Grimand Elmore
    *Armed and Ready: keep it, you turn it in when you go to Sven Yorgen in Duskwood
    *Only if you have done Blessed Arm (322, starts in Wetlands)
    .isQuestTurnedIn 322
step
    .goto Stormwind City,77.88,48.95
    >>Talk to |cRXP_FRIENDLY_Lord Baurles K. Wishock|r
    .turnin 336 >>Turn in A Noble Brew
    .target Lord Baurles K. Wishock
    .isOnQuest 336
step
    .goto Stormwind City,78.31,70.74
    >>Talk to |cRXP_FRIENDLY_Master Mathias Shaw|r
    .turnin 393 >>Turn in Shadow of the Past
    .target Master Mathias Shaw
    .isOnQuest 393
step
    .goto Stormwind City,78.31,70.74,0
    >>|cRXP_WARN_The next quests are for level 28 and up. If you're lower, do another zone of your level first|r
    .xp 28
step
    .goto Stormwind City,78.31,70.74
    >>Talk to |cRXP_FRIENDLY_Master Mathias Shaw|r
    .accept 350 >>Accept Look to an Old Friend
    .target Master Mathias Shaw
    .isQuestTurnedIn 393
step
    .goto Stormwind City,66.03,74.10
    >>Talk to |cRXP_FRIENDLY_Elling Trias|r
    .turnin 350 >>Turn in Look to an Old Friend
    .target Elling Trias
    .isOnQuest 350
step
    .goto Stormwind City,66.03,74.10
    >>Talk to |cRXP_FRIENDLY_Elling Trias|r
    .accept 2745 >>Accept Infiltrating the Castle
    .target Elling Trias
    .isQuestTurnedIn 350
step
    .goto Stormwind City,66.03,74.10
    >>Talk to |cRXP_FRIENDLY_Elling Trias|r
    .turnin -1245,1 >>Turn in The Missing Diplomat if you have it
    .target Elling Trias
    .isOnQuest 1245
step
    .goto Stormwind City,66.03,74.10
    >>Talk to |cRXP_FRIENDLY_Elling Trias|r
    .accept 1246 >>Accept The Missing Diplomat
    .target Elling Trias
    *Only if you have done The Missing Diplomat (1245, starts in Duskwood)
    .isQuestTurnedIn 1245
step
    .goto Stormwind City,50.50,87.47
    >>Talk to |cRXP_FRIENDLY_Archmage Malin|r
    .accept 690 >>Accept Malin's Request (level 30)
    .target Archmage Malin
    *Malin's Request: keep it, you turn it in when you go to Skuerto in Arathi Highlands
step
    .goto Stormwind City,48.71,87.62
    >>Talk to |cRXP_FRIENDLY_High Sorcerer Andromath|r
    .accept 92489 >>Accept Power Overwhelming
    .target High Sorcerer Andromath
    *Power Overwhelming: done inside City of Dalaran. Pick it up now, finish it with a group
step
    .goto Stormwind City,31.50,62.61
    >>Talk to |cRXP_FRIENDLY_Shylamiir|r
    .accept 92456 >>Accept A Green Sample
    .target Shylamiir
    *A Green Sample: done inside City of Dalaran. Pick it up now, finish it with a group
step
    .goto Stormwind City,49.64,44.48
    >>Talk to |cRXP_FRIENDLY_Thomas|r
    .accept 1274 >>Accept The Missing Diplomat
    .target Thomas
step
    .goto Stormwind City,74.26,59.17
    >>Talk to |cRXP_FRIENDLY_Dashel Stonefist|r
    .turnin 1246 >>Turn in The Missing Diplomat
    .target Dashel Stonefist
    .isOnQuest 1246
step
    .goto Stormwind City,74.26,59.17
    >>Talk to |cRXP_FRIENDLY_Dashel Stonefist|r
    .accept 1447 >>Accept The Missing Diplomat
    .target Dashel Stonefist
    .isQuestTurnedIn 1246
step
    .goto Stormwind City,74.26,59.17
    >>Talk to |cRXP_FRIENDLY_Dashel Stonefist|r again (The Missing Diplomat)
    .complete 1447,1
    .target Dashel Stonefist
    .isOnQuest 1447
step
    .goto Stormwind City,74.26,59.17
    >>Talk to |cRXP_FRIENDLY_Dashel Stonefist|r
    .turnin 1447 >>Turn in The Missing Diplomat
    .target Dashel Stonefist
    .isOnQuest 1447
step
    .goto Stormwind City,74.26,59.17
    >>Talk to |cRXP_FRIENDLY_Dashel Stonefist|r
    .accept 1247 >>Accept The Missing Diplomat
    .target Dashel Stonefist
    .isQuestTurnedIn 1447
step
    .goto Stormwind City,73.23,35.58
    >>Talk to |cRXP_FRIENDLY_Tyrion|r
    .turnin 2745 >>Turn in Infiltrating the Castle
    .target Tyrion
    .isOnQuest 2745
step
    .goto Stormwind City,73.23,35.58
    >>Talk to |cRXP_FRIENDLY_Tyrion|r
    .turnin -2746,1 >>Turn in Items of Some Consequence if you have it
    .target Tyrion
    .isOnQuest 2746
step
    .goto Stormwind City,73.23,35.58
    >>Talk to |cRXP_FRIENDLY_Tyrion|r
    .accept 434 >>Accept The Attack!
    .target Tyrion
    *Only if you have done Items of Some Consequence (2746, starts in Stormwind City)
    .isQuestTurnedIn 2746
step
    .goto Stormwind City,72.80,35.61
    >>Overhear Lescovar and Marzon's Conversation (The Attack!)
    >>Go to |cRXP_PICK_Lord Gregor Lescovar|r and do what the quest asks (The Attack!)
    >>Go to |cRXP_PICK_Marzon the Silent Blade|r and do what the quest asks (The Attack!)
    .complete 434,1
    .complete 434,2
    .complete 434,3
    .target Lord Gregor Lescovar
    .target Marzon the Silent Blade
    .isOnQuest 434
step
    .goto Stormwind City,80.24,44.07
    >>Talk to |cRXP_FRIENDLY_Bishop DeLavey|r
    .turnin 1274 >>Turn in The Missing Diplomat
    .accept 1241 >>Accept The Missing Diplomat
    .target Bishop DeLavey
step
    .goto Elwynn Forest,84.61,69.38
    >>Talk to |cRXP_FRIENDLY_Marshal Haggard|r
    .turnin 74 >>Turn in The Legend of Stalvan
    .target Marshal Haggard
    .isOnQuest 74
step
    .goto Stormwind City,76.29,85.12
    >>Talk to |cRXP_FRIENDLY_Jorgen|r
    .turnin 1241 >>Turn in The Missing Diplomat
    .accept 1242 >>Accept The Missing Diplomat
    .target Jorgen
step
    .goto Stormwind City,66.03,74.10
    >>Talk to |cRXP_FRIENDLY_Elling Trias|r
    .turnin 1242 >>Turn in The Missing Diplomat
    .accept 1243 >>Accept The Missing Diplomat
    .target Elling Trias
    *The Missing Diplomat: keep it, you turn it in when you go to Watcher Backus in Duskwood
step
    .goto Stormwind City,66.03,74.10
    >>Talk to |cRXP_FRIENDLY_Elling Trias|r
    .turnin 1247 >>Turn in The Missing Diplomat
    .target Elling Trias
    .isOnQuest 1247
step
    .goto Stormwind City,66.03,74.10
    >>Talk to |cRXP_FRIENDLY_Elling Trias|r
    .accept 1248 >>Accept The Missing Diplomat
    .target Elling Trias
    *The Missing Diplomat: keep it, you turn it in when you go to Mikhail in Wetlands
    .isQuestTurnedIn 1247
step
    .goto Stormwind City,66.03,74.10
    >>Talk to |cRXP_FRIENDLY_Elling Trias|r
    .turnin 434 >>Turn in The Attack!
    .target Elling Trias
    .isOnQuest 434
step
    .goto Stormwind City,66.03,74.10
    >>Talk to |cRXP_FRIENDLY_Elling Trias|r
    .accept 394 >>Accept The Head of the Beast
    .target Elling Trias
    .isQuestTurnedIn 434
step
    .goto Stormwind City,78.31,70.74
    >>Talk to |cRXP_FRIENDLY_Master Mathias Shaw|r
    .turnin 394 >>Turn in The Head of the Beast
    .target Master Mathias Shaw
    .isOnQuest 394
step
    .goto Stormwind City,78.31,70.74
    >>Talk to |cRXP_FRIENDLY_Master Mathias Shaw|r
    .accept 395 >>Accept Brotherhood's End
    .target Master Mathias Shaw
    .isQuestTurnedIn 394
step
    .goto Stormwind City,57.74,47.86
    >>Talk to |cRXP_FRIENDLY_Baros Alexston|r
    .turnin 395 >>Turn in Brotherhood's End
    .target Baros Alexston
    .isOnQuest 395
step
    .goto Stormwind City,57.74,47.86
    >>Talk to |cRXP_FRIENDLY_Baros Alexston|r
    .accept 396 >>Accept An Audience with the King
    .target Baros Alexston
    .isQuestTurnedIn 395
step
    .goto Stormwind City,80.10,38.17
    >>Talk to |cRXP_FRIENDLY_Lady Katrana Prestor|r
    .turnin 396 >>Turn in An Audience with the King
    .target Lady Katrana Prestor
    .isOnQuest 396
step
    .goto Stormwind City,77.07,30.21,0
    >>|cRXP_WARN_The next quests are for level 32 and up. If you're lower, do another zone of your level first|r
    .xp 32
step
    .goto Stormwind City,77.07,30.21
    >>Talk to |cRXP_FRIENDLY_Milton Sheaf|r
    .turnin -337,1 >>Turn in An Old History Book if you have it
    .target Milton Sheaf
    .isOnQuest 337
step
    .goto Stormwind City,77.07,30.21
    >>Talk to |cRXP_FRIENDLY_Milton Sheaf|r
    .accept 538 >>Accept Southshore
    .target Milton Sheaf
    *Southshore: keep it, you turn it in when you go to Loremaster Dibbs in Hillsbrad Foothills
    *Only if you have done An Old History Book (337, starts in Duskwood)
    .isQuestTurnedIn 337
step
    .goto Stormwind City,77.07,30.21
    >>Talk to |cRXP_FRIENDLY_Milton Sheaf|r
    .turnin -542,1 >>Turn in Return to Milton if you have it
    .target Milton Sheaf
    .isOnQuest 542
step
    .goto Stormwind City,52.62,43.18
    >>Talk to |cRXP_FRIENDLY_Brother Crowley|r
    .accept 6141 >>Accept Brother Anton (level 34)
    .target Brother Crowley
    *Brother Anton: keep it, you turn it in when you go to Brother Anton in Desolace
step
    .goto Stormwind City,50.50,87.47
    >>Talk to |cRXP_FRIENDLY_Archmage Malin|r
    .turnin -697,1 >>Turn in Malin's Request if you have it
    .target Archmage Malin
    .isOnQuest 697
step
    .goto Stormwind City,51.79,93.64
    >>Talk to |cRXP_FRIENDLY_Angus Stern|r
    .accept 1260 >>Accept Morgan Stern (level 33)
    .target Angus Stern
    *Morgan Stern: keep it, you turn it in when you go to Morgan Stern in Dustwallow Marsh
step
    .goto Stormwind City,51.79,93.64
    >>Talk to |cRXP_FRIENDLY_Angus Stern|r
    .accept 1271 >>Accept Feast at the Blue Recluse
    .target Angus Stern
    *Only if you have done Stinky's Escape (1222, starts in Dustwallow Marsh)
    .isQuestTurnedIn 1222
step
    .goto Stormwind City,51.79,93.64
    >>Talk to |cRXP_FRIENDLY_Angus Stern|r
    .turnin 1271 >>Turn in Feast at the Blue Recluse
    .target Angus Stern
    .isOnQuest 1271
step
    .goto Stormwind City,51.12,95.52
    >>Talk to |cRXP_FRIENDLY_Connor Rivers|r
    .accept 1301 >>Accept James Hyal
    .target Connor Rivers
    *James Hyal: keep it, you turn it in when you go to Vincent Hyal in Wetlands
step
    .goto Stormwind City,48.71,87.62,0
    >>|cRXP_WARN_The next quests are for level 38 and up. If you're lower, do another zone of your level first|r
    .xp 38
step
    .goto Stormwind City,48.71,87.62
    >>Talk to |cRXP_FRIENDLY_High Sorcerer Andromath|r
    .accept 1477 >>Accept Vital Supplies (level 40)
    .target High Sorcerer Andromath
    *Vital Supplies: keep it, you turn it in when you go to Watchmaster Sorigal in Duskwood
step
    .goto Stormwind City,51.80,74.24
    >>Talk to |cRXP_FRIENDLY_Mazen Mac'Nadir|r
    .accept 1363 >>Accept Mazen's Behest
    .target Mazen Mac'Nadir
step
    .goto Stormwind City,51.40,73.81
    >>Talk to |cRXP_FRIENDLY_Acolyte Dellis|r
    .turnin 1363 >>Turn in Mazen's Behest
    .target Acolyte Dellis
step
    .goto Stormwind City,50.31,45.47
    >>Talk to |cRXP_FRIENDLY_Archbishop Benedictus|r
    .accept 3636 >>Accept Bring the Light (level 39)
    .target Archbishop Benedictus
    *Bring the Light: done inside Razorfen Downs. Pick it up now, finish it with a group
step
    .goto Stormwind City,69.45,40.40
    >>Talk to |cRXP_FRIENDLY_Brohann Caskbelly|r
    .turnin -1448,1 >>Turn in In Search of The Temple if you have it
    .target Brohann Caskbelly
    .isOnQuest 1448
step
    .goto Stormwind City,69.45,40.40
    >>Talk to |cRXP_FRIENDLY_Brohann Caskbelly|r
    .accept 1449 >>Accept To The Hinterlands
    .target Brohann Caskbelly
    *To The Hinterlands: keep it, you turn it in when you go to Falstad Wildhammer in The Hinterlands
    *To The Hinterlands: needed for quests in The Temple of Atal'Hakkar
    *Only if you have done In Search of The Temple (1448, starts in Stormwind City)
    .isQuestTurnedIn 1448
step
    .goto Stormwind City,69.45,40.40
    >>Talk to |cRXP_FRIENDLY_Brohann Caskbelly|r
    .turnin -1469,1 >>Turn in Rhapsody's Tale if you have it
    .target Brohann Caskbelly
    .isOnQuest 1469
step
    .goto Stormwind City,80.21,38.35
    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r
    .turnin -94894,1 >>Turn in The Twilight Threat if you have it
    .target Highlord Bolvar Fordragon
    .isOnQuest 94894
]])

-- Source: guides/alliance/zones/10_52_Ironforge.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 1-10
<< Alliance
#name 10-52 Ironforge (A)
#displayname 10-52 Ironforge
#next 49-60 Burning Steppes (A)

step
    .goto Ironforge,74.64,11.74,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Report to Ironforge: from Jern Hornhelm in Loch Modan
    *An Old Colleague: from Gaxim Rustfizzle in Stonetalon Mountains
    *Sully Balloo's Letter: from Waterlogged Letter in Arathi Highlands
    *Letter to Stormpike: from Loremaster Dibbs in Hillsbrad Foothills
    *Myzrael's Allies: from Keystone in Arathi Highlands
    *Prospect of Faith: from Prospector Ryedol in Badlands
    *Proof of Deed: from Mountaineer Pebblebitty in Loch Modan
    *Suntara Stones: from Singed Letter in Searing Gorge
    *Return to Ironforge: from Uldum Pedestal in Tanaris
    +On my way
step
    .goto Ironforge,72.30,48.53
    >>Click |cRXP_PICK_Misplaced Packages|r
    .accept 97263 >>Accept Your Package Has Arrived
step
    .goto Ironforge,47.10,13.79
    >>Talk to |cRXP_FRIENDLY_Eldrun Stormbreaker|r
    .turnin 97263 >>Turn in Your Package Has Arrived
    .target Eldrun Stormbreaker
step
    .goto Ironforge,32.18,44.50,0
    >>|cRXP_WARN_The next quests are for level 10 and up. If you're lower, do another zone of your level first|r
    .xp 10
step
    .goto Ironforge,32.18,44.50
    >>Talk to |cRXP_FRIENDLY_Thom Filch|r
    .accept 96403 >>Accept Important Heirlooms
    .target Thom Filch
    *Important Heirlooms: done inside The Hall of Thanes. Pick it up now, finish it with a group
step
    .goto Ironforge,33.01,48.23
    >>Talk to |cRXP_FRIENDLY_Afadra Dunwall|r
    .accept 96394 >>Accept The Restless Dead
    .target Afadra Dunwall
    *The Restless Dead: done inside The Hall of Thanes. Pick it up now, finish it with a group
step
    .goto Ironforge,39.09,56.20
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .turnin -98423,1 >>Turn in The Treaty of Understanding if you have it
    .target King Magni Bronzebeard
    .isOnQuest 98423
step << Dwarf/Gnome
    .goto Ironforge,51.52,26.31
    >>Talk to |cRXP_FRIENDLY_Golnir Bouldertoe|r
    .turnin -6391,1 >>Turn in Ride to Ironforge if you have it << Dwarf/Gnome
    .target Golnir Bouldertoe
    .isOnQuest 6391
step << Dwarf/Gnome
    .goto Ironforge,51.52,26.31
    >>Talk to |cRXP_FRIENDLY_Golnir Bouldertoe|r
    .accept 6388 >>Accept Gryth Thurden << Dwarf/Gnome
    .target Golnir Bouldertoe
    *Only if you have done Ride to Ironforge (6391, starts in Loch Modan)
    .isQuestTurnedIn 6391
step
    .goto Ironforge,74.64,11.74
    >>Talk to |cRXP_FRIENDLY_Prospector Stormpike|r
    .turnin -301,1 >>Turn in Report to Ironforge if you have it
    .target Prospector Stormpike
    .isOnQuest 301
step
    .goto Ironforge,74.64,11.74
    >>Talk to |cRXP_FRIENDLY_Prospector Stormpike|r
    .accept 302 >>Accept Powder to Ironband
    .target Prospector Stormpike
    *Powder to Ironband: keep it, you turn it in when you go to Jern Hornhelm in Loch Modan
    *Only if you have done Report to Ironforge (301, starts in Loch Modan)
    .isQuestTurnedIn 301
step << Dwarf/Gnome
    .goto Ironforge,55.50,47.74
    >>Talk to |cRXP_FRIENDLY_Gryth Thurden|r
    .turnin 6388 >>Turn in Gryth Thurden << Dwarf/Gnome
    .target Gryth Thurden
    .isOnQuest 6388
step << Dwarf/Gnome
    .goto Ironforge,55.50,47.74
    >>Talk to |cRXP_FRIENDLY_Gryth Thurden|r
    .accept 6392 >>Accept Return to Brock << Dwarf/Gnome
    .target Gryth Thurden
    *Return to Brock: keep it, you turn it in when you go to Brock Stoneseeker in Loch Modan
    .isQuestTurnedIn 6388
step
    .goto Ironforge,69.18,50.55
    >>Talk to |cRXP_FRIENDLY_Gnoarn|r
    .accept 2039 >>Accept Find Bingles (level 12)
    .target Gnoarn
    *Find Bingles: keep it, you turn it in when you go to Bingles Blastenheimer in Loch Modan
step
    .goto Ironforge,69.18,50.55,0
    >>|cRXP_WARN_The next quests are for level 15 and up. If you're lower, do another zone of your level first|r
    .xp 15
step
    .goto Ironforge,69.18,50.55
    >>Talk to |cRXP_FRIENDLY_Gnoarn|r
    .accept 2041 >>Accept Speak with Shoni
    .target Gnoarn
    *Speak with Shoni: keep it, you turn it in when you go to Shoni the Shilent in Stormwind City
step
    .goto Ironforge,72.08,51.88
    >>Talk to |cRXP_FRIENDLY_Lomac Gearstrip|r
    .turnin -1072,1 >>Turn in An Old Colleague if you have it
    .target Lomac Gearstrip
    .isOnQuest 1072
step
    .goto Ironforge,72.08,51.88
    >>Talk to |cRXP_FRIENDLY_Lomac Gearstrip|r
    .accept 1073 >>Accept Ineptitude + Chemicals = Fun (level 17)
    .target Lomac Gearstrip
    *Only if you have done An Old Colleague (1072, starts in Stonetalon Mountains)
    .isQuestTurnedIn 1072
step
    .goto Ironforge,72.08,51.88,0
    >>Bring |cRXP_LOOT_Elixir of Minor Fortitude|r: from the auction house, a vendor or a profession (Ineptitude + Chemicals = Fun)
    >>Bring |cRXP_LOOT_Minor Mana Potion|r: from the auction house, a vendor or a profession (Ineptitude + Chemicals = Fun)
    .complete 1073,2
    .complete 1073,1
    .isOnQuest 1073
step
    .goto Ironforge,72.08,51.88
    >>Talk to |cRXP_FRIENDLY_Lomac Gearstrip|r
    .turnin 1073 >>Turn in Ineptitude + Chemicals = Fun
    .target Lomac Gearstrip
    .isOnQuest 1073
step
    .goto Ironforge,72.08,51.88
    >>Talk to |cRXP_FRIENDLY_Lomac Gearstrip|r
    .accept 1074 >>Accept Ineptitude + Chemicals = Fun (level 17)
    .target Lomac Gearstrip
    *Ineptitude + Chemicals = Fun: keep it, you turn it in when you go to Gaxim Rustfizzle in Stonetalon Mountains
    .isQuestTurnedIn 1073
step
    .goto Ironforge,50.83,5.62
    >>Talk to |cRXP_FRIENDLY_Gerrig Bonegrip|r
    .turnin -968,1 >>Turn in The Powers Below if you have it
    .target Gerrig Bonegrip
    .isOnQuest 968
step
    .goto Ironforge,50.83,5.62,0
    >>|cRXP_WARN_The next quests are for level 20 and up. If you're lower, do another zone of your level first|r
    .xp 20
step
    .goto Ironforge,50.83,5.62
    >>Talk to |cRXP_FRIENDLY_Gerrig Bonegrip|r
    .accept 971 >>Accept Knowledge in the Deeps
    .target Gerrig Bonegrip
    *Knowledge in the Deeps: done inside Blackfathom Deeps. Pick it up now, finish it with a group
step
    .goto Ironforge,69.83,48.10
    >>Talk to |cRXP_FRIENDLY_Master Mechanic Castpipe|r
    .turnin -2931,1 >>Turn in Castpipe's Task if you have it
    .target Master Mechanic Castpipe
    .isOnQuest 2931
step
    .goto Ironforge,69.18,50.55
    >>Talk to |cRXP_FRIENDLY_Gnoarn|r
    .accept 2927 >>Accept The Day After
    .target Gnoarn
    *The Day After: a quest of Gnomeregan, done there or close by
step
    .goto Dun Morogh,45.89,49.39
    >>Talk to |cRXP_FRIENDLY_Ozzie Togglevolt|r
    .turnin 2927 >>Turn in The Day After
    .target Ozzie Togglevolt
step
    .goto Ironforge,72.73,94.01,0
    >>|cRXP_WARN_The next quests are for level 27 and up. If you're lower, do another zone of your level first|r
    .xp 27
step
    .goto Ironforge,72.73,94.01
    >>Talk to |cRXP_FRIENDLY_Pilot Longbeard|r
    .accept 1179 >>Accept The Brassbolts Brothers (level 28)
    .target Pilot Longbeard
    *The Brassbolts Brothers: keep it, you turn it in when you go to Wizzle Brassbolts in Thousand Needles
step
    .goto Ironforge,63.50,67.30
    >>Talk to |cRXP_FRIENDLY_Sara Balloo|r
    .turnin -637,1 >>Turn in Sully Balloo's Letter if you have it
    .target Sara Balloo
    .isOnQuest 637
step
    .goto Ironforge,63.50,67.30
    >>Talk to |cRXP_FRIENDLY_Sara Balloo|r
    .accept 683 >>Accept Sara Balloo's Plea
    .target Sara Balloo
    *Only if you have done Sully Balloo's Letter (637, starts in Arathi Highlands)
    .isQuestTurnedIn 637
step
    .goto Ironforge,69.83,48.10
    >>Talk to |cRXP_FRIENDLY_Master Mechanic Castpipe|r
    .accept 2930 >>Accept Data Rescue
    .target Master Mechanic Castpipe
    *Data Rescue: done inside Gnomeregan. Pick it up now, finish it with a group
step
    .goto Ironforge,67.92,46.10
    >>Talk to |cRXP_FRIENDLY_Klockmort Spannerspan|r
    .turnin -2925,1 >>Turn in Klockmort's Essentials if you have it
    .accept 2924 >>Accept Essential Artificials
    .target Klockmort Spannerspan
    *Essential Artificials: done inside Gnomeregan. Pick it up now, finish it with a group
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r
    .turnin -98313,1 >>Turn in For Further Study if you have it
    .target Historian Karnik
    .isOnQuest 98313
step
    .goto Ironforge,69.93,18.55
    >>Talk to |cRXP_FRIENDLY_High Explorer Magellas|r
    .turnin -98824,1 >>Turn in Prehistoric Prism if you have it
    .target High Explorer Magellas
    .isOnQuest 98824
step
    .goto Ironforge,39.09,56.20
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .turnin 683 >>Turn in Sara Balloo's Plea
    .target King Magni Bronzebeard
    .isOnQuest 683
step
    .goto Ironforge,39.09,56.20
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .accept 686 >>Accept A King's Tribute
    .target King Magni Bronzebeard
    .isQuestTurnedIn 683
step
    .goto Ironforge,39.04,88.05
    >>Talk to |cRXP_FRIENDLY_Grand Mason Marblesten|r
    .turnin 686 >>Turn in A King's Tribute
    .target Grand Mason Marblesten
    .isOnQuest 686
step
    .goto Ironforge,39.04,88.05
    >>Talk to |cRXP_FRIENDLY_Grand Mason Marblesten|r
    .turnin -689,1 >>Turn in A King's Tribute if you have it
    .target Grand Mason Marblesten
    .isOnQuest 689
step
    .goto Ironforge,39.04,88.05
    >>Talk to |cRXP_FRIENDLY_Grand Mason Marblesten|r
    .accept 700 >>Accept A King's Tribute
    .target Grand Mason Marblesten
    *Only if you have done A King's Tribute (689, starts in Ironforge)
    .isQuestTurnedIn 689
step
    .goto Ironforge,39.09,56.20
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .turnin 700 >>Turn in A King's Tribute
    .target King Magni Bronzebeard
    .isOnQuest 700
step
    .goto Ironforge,39.09,56.20,0
    >>|cRXP_WARN_The next quests are for level 30 and up. If you're lower, do another zone of your level first|r
    .xp 30
step
    .goto Ironforge,39.09,56.20
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .turnin -98300,1 >>Turn in Word to Ironforge if you have it
    .target King Magni Bronzebeard
    .isOnQuest 98300
step
    .goto Ironforge,68.75,48.97
    >>Talk to |cRXP_FRIENDLY_High Tinker Mekkatorque|r
    .accept 2929 >>Accept The Grand Betrayal
    .target High Tinker Mekkatorque
    *The Grand Betrayal: done inside Gnomeregan. Pick it up now, finish it with a group
step
    .goto Ironforge,69.95,21.26
    >>Talk to |cRXP_FRIENDLY_Roetten Stonehammer|r
    .accept 1453 >>Accept Reclaimers' Business in Desolace
    .target Roetten Stonehammer
    *Reclaimers' Business in Desolace: keep it, you turn it in when you go to Kreldig Ungor in Desolace
step
    .goto Ironforge,74.64,11.74
    >>Talk to |cRXP_FRIENDLY_Prospector Stormpike|r
    .turnin -514,1 >>Turn in Letter to Stormpike if you have it
    .accept 707 >>Accept Ironband Wants You!
    .target Prospector Stormpike
    *Ironband Wants You!: keep it, you turn it in when you go to Prospector Ironband in Loch Modan
step
    .goto Ironforge,74.64,11.74
    >>Talk to |cRXP_FRIENDLY_Prospector Stormpike|r
    .accept 525 >>Accept Further Mysteries
    .target Prospector Stormpike
    *Further Mysteries: keep it, you turn it in when you go to Magistrate Henry Maleb in Hillsbrad Foothills
    *Only if you have done Letter to Stormpike (514, starts in Hillsbrad Foothills)
    .isQuestTurnedIn 514
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin -2947,1 >>Turn in Return of the Ring if you have it
    .target Talvash del Kissel
    .isOnQuest 2947
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .accept 2948 >>Accept Gnome Improvement
    .target Talvash del Kissel
    *Only if you have done Return of the Ring (2947)
    .isQuestTurnedIn 2947
step
    .goto Ironforge,36.38,3.61,0
    >>Bring |cRXP_LOOT_Moss Agate|r: from the auction house, a vendor or a profession (Gnome Improvement)
    >>Bring |cRXP_LOOT_Silver Bar|r: from the auction house, a vendor or a profession (Gnome Improvement)
    .complete 2948,2
    .complete 2948,1
    .isOnQuest 2948
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin 2948 >>Turn in Gnome Improvement
    .target Talvash del Kissel
    .isOnQuest 2948
step
    .goto Ironforge,36.38,3.61,0
    >>|cRXP_WARN_The next quests are for level 35 and up. If you're lower, do another zone of your level first|r
    .xp 35
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin -2198,1 >>Turn in The Shattered Necklace if you have it
    .target Talvash del Kissel
    .isOnQuest 2198
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .accept 2199 >>Accept Lore for a Price (level 37)
    .target Talvash del Kissel
    *Lore for a Price: needed for quests in Uldaman
    *Only if you have done The Shattered Necklace (2198, starts in Badlands)
    .isQuestTurnedIn 2198
step
    .goto Ironforge,36.38,3.61,0
    >>Bring |cRXP_LOOT_Silver Bar|r: from the auction house, a vendor or a profession (Lore for a Price)
    .complete 2199,1
    .isOnQuest 2199
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin 2199 >>Turn in Lore for a Price
    .target Talvash del Kissel
    .isOnQuest 2199
step
    .goto Ironforge,50.83,5.62
    >>Talk to |cRXP_FRIENDLY_Gerrig Bonegrip|r
    .turnin -653,1 >>Turn in Myzrael's Allies if you have it
    .target Gerrig Bonegrip
    .isOnQuest 653
step
    .goto Ironforge,50.83,5.62
    >>Talk to |cRXP_FRIENDLY_Gerrig Bonegrip|r
    .accept 687 >>Accept Theldurin the Lost
    .target Gerrig Bonegrip
    *Theldurin the Lost: keep it, you turn it in when you go to Theldurin the Lost in Badlands
    *Only if you have done Myzrael's Allies (653, starts in Arathi Highlands)
    .isQuestTurnedIn 653
step
    .goto Ironforge,50.83,5.62
    >>Talk to |cRXP_FRIENDLY_Gerrig Bonegrip|r
    .turnin -727,1 >>Turn in To Ironforge for Yagyin's Digest if you have it
    .turnin -735,1 >>Turn in The Star, the Hand and the Heart if you have it
    .target Gerrig Bonegrip
    .isOnQuest 727,735
step
    .goto Ironforge,50.83,5.62
    >>Talk to |cRXP_FRIENDLY_Gerrig Bonegrip|r
    .accept 737 >>Accept Forbidden Knowledge
    .target Gerrig Bonegrip
    *Forbidden Knowledge: keep it, you turn it in when you go to Theldurin the Lost in Badlands
    *Only if you have done The Star, the Hand and the Heart (735, starts in Ironforge)
    .isQuestTurnedIn 735
step
    .goto Ironforge,69.95,21.26
    >>Talk to |cRXP_FRIENDLY_Roetten Stonehammer|r
    .turnin -1457,1 >>Turn in The Karnitol Shipwreck if you have it
    .turnin -1467,1 >>Turn in Reagents for Reclaimers Inc. if you have it
    .target Roetten Stonehammer
    .isOnQuest 1457,1467
step
    .goto Ironforge,74.97,12.48
    >>Talk to |cRXP_FRIENDLY_Librarian Mae Paledust|r
    .accept 1050 >>Accept Mythology of the Titans
    .target Librarian Mae Paledust
    *Mythology of the Titans: done inside Scarlet Monastery. Pick it up now, finish it with a group
step
    .goto Ironforge,74.64,11.74
    >>Talk to |cRXP_FRIENDLY_Prospector Stormpike|r
    .turnin -554,1 >>Turn in Stormpike's Deciphering if you have it
    .turnin -2240,1 >>Turn in The Hidden Chamber if you have it
    .accept 2398 >>Accept The Lost Dwarves
    .target Prospector Stormpike
    *The Lost Dwarves: keep it, you turn it in when you go to Baelog in Uldaman
    *The Lost Dwarves: a quest of Uldaman, done there or close by
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r
    .turnin -724,1 >>Turn in Prospect of Faith if you have it
    .target Historian Karnik
    .isOnQuest 724
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r
    .accept 725 >>Accept Passing Word of a Threat
    .target Historian Karnik
    *Passing Word of a Threat: needed for quests in Uldaman
    *Only if you have done Prospect of Faith (724, starts in Badlands)
    .isQuestTurnedIn 724
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r
    .turnin -95799,1 >>Turn in Findings for the Explorer's League if you have it
    .target Historian Karnik
    .isOnQuest 95799
step
    .goto Ironforge,77.34,9.71
    >>Talk to |cRXP_FRIENDLY_Advisor Belgrum|r
    .turnin 725 >>Turn in Passing Word of a Threat
    .target Advisor Belgrum
    .isOnQuest 725
step
    .goto Ironforge,77.34,9.71
    >>Talk to |cRXP_FRIENDLY_Advisor Belgrum|r
    .accept 726 >>Accept Passing Word of a Threat
    .target Advisor Belgrum
    *Passing Word of a Threat: needed for quests in Uldaman
    .isQuestTurnedIn 725
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r
    .turnin 726 >>Turn in Passing Word of a Threat
    .target Historian Karnik
    .isOnQuest 726
step
    .goto Ironforge,77.34,9.71,0
    >>|cRXP_WARN_The next quests are for level 39 and up. If you're lower, do another zone of your level first|r
    .xp 39
step
    .goto Ironforge,77.34,9.71
    >>Talk to |cRXP_FRIENDLY_Advisor Belgrum|r
    .turnin -762,1 >>Turn in An Ambassador of Evil if you have it
    .target Advisor Belgrum
    .isOnQuest 762
step
    .goto Ironforge,77.34,9.71
    >>Talk to |cRXP_FRIENDLY_Advisor Belgrum|r
    .accept 1139 >>Accept The Lost Tablets of Will
    .target Advisor Belgrum
    *The Lost Tablets of Will: done inside Uldaman. Pick it up now, finish it with a group
    *Only if you have done An Ambassador of Evil (762, starts in Ironforge)
    .isQuestTurnedIn 762
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin -2204,1 >>Turn in Restoring the Necklace if you have it
    .target Talvash del Kissel
    .isOnQuest 2204
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .accept 2200 >>Accept Back to Uldaman
    .target Talvash del Kissel
    *Back to Uldaman: keep it, you turn it in when you go to Remains of a Paladin in Uldaman
    *Back to Uldaman: needed for quests in Uldaman
    .isQuestTurnedIn 2199
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .accept 2361 >>Accept Restoring the Necklace
    .target Talvash del Kissel
    *Restoring the Necklace: a quest of Uldaman, done there or close by
    *Only if you have done Restoring the Necklace (2204)
    .isQuestTurnedIn 2204
step
    .goto Ironforge,36.38,3.61
    >>Talk to |cRXP_FRIENDLY_Talvash del Kissel|r
    .turnin 2361 >>Turn in Restoring the Necklace
    .target Talvash del Kissel
    .isOnQuest 2361
step
    .goto Ironforge,27.25,8.30
    >>Talk to |cRXP_FRIENDLY_Bink|r
    .accept 2861 >>Accept Tabetha's Task (level 40)
    .target Bink
    *Tabetha's Task: keep it, you turn it in when you go to Tabetha in Dustwallow Marsh
    *Tabetha's Task: a quest of Zul'Farrak, done there or close by
step
    .goto Ironforge,67.92,46.10
    >>Talk to |cRXP_FRIENDLY_Klockmort Spannerspan|r
    .accept 2769 >>Accept The Brassbolts Brothers (level 40)
    .target Klockmort Spannerspan
    *The Brassbolts Brothers: keep it, you turn it in when you go to Wizzle Brassbolts in Thousand Needles
step
    .goto Ironforge,71.50,15.74,0
    >>|cRXP_WARN_The next quests are for level 44 and up. If you're lower, do another zone of your level first|r
    .xp 44
step
    .goto Ironforge,71.50,15.74
    >>Talk to |cRXP_FRIENDLY_Curator Thorius|r
    .turnin -3182,1 >>Turn in Proof of Deed if you have it
    .target Curator Thorius
    .isOnQuest 3182
step
    .goto Ironforge,71.50,15.74
    >>Talk to |cRXP_FRIENDLY_Curator Thorius|r
    .accept 3201 >>Accept At Last!
    .target Curator Thorius
    *At Last!: keep it, you turn it in when you go to Mountaineer Pebblebitty in Loch Modan
    *Only if you have done Proof of Deed (3182, starts in Loch Modan)
    .isQuestTurnedIn 3182
step
    .goto Ironforge,69.93,18.55
    >>Talk to |cRXP_FRIENDLY_High Explorer Magellas|r
    .turnin -2279,1 >>Turn in The Platinum Discs if you have it
    .target High Explorer Magellas
    .isOnQuest 2279
step
    .goto Ironforge,69.93,18.55
    >>Talk to |cRXP_FRIENDLY_High Explorer Magellas|r
    .accept 2439 >>Accept The Platinum Discs
    .target High Explorer Magellas
    *Only if you have done The Platinum Discs (2279)
    .isQuestTurnedIn 2279
step
    .goto Ironforge,33.88,59.15
    >>Talk to |cRXP_FRIENDLY_Dinita Stonemantle|r
    .turnin 2439 >>Turn in The Platinum Discs
    .target Dinita Stonemantle
    .isOnQuest 2439
step
    .goto Ironforge,69.93,18.55,0
    >>|cRXP_WARN_The next quests are for level 47 and up. If you're lower, do another zone of your level first|r
    .xp 47
step
    .goto Ironforge,69.93,18.55
    >>Talk to |cRXP_FRIENDLY_High Explorer Magellas|r
    .accept 2963 >>Accept Portents of Uldum
    .target High Explorer Magellas
    .isQuestTurnedIn 2439
step
    .goto Ironforge,71.50,15.74
    >>Talk to |cRXP_FRIENDLY_Curator Thorius|r
    .turnin -3566,1 >>Turn in Rise, Obsidion! if you have it
    .target Curator Thorius
    .isOnQuest 3566
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r
    .turnin 2963 >>Turn in Portents of Uldum
    .target Historian Karnik
    .isOnQuest 2963
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r
    .accept 2946 >>Accept Seeing What Happens
    .target Historian Karnik
    *Seeing What Happens: keep it, you turn it in when you go to Uldum Pedestal in Tanaris
    .isQuestTurnedIn 2963
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r
    .turnin -2977,1 >>Turn in Return to Ironforge if you have it
    .accept 3448 >>Accept Passing the Burden
    .target Historian Karnik
step
    .goto Ironforge,77.54,11.82
    >>Talk to |cRXP_FRIENDLY_Historian Karnik|r
    .accept 2964 >>Accept A Future Task
    .target Historian Karnik
    *Only if you have done Return to Ironforge (2977, starts in Tanaris)
    .isQuestTurnedIn 2977
step
    .goto Ironforge,69.93,18.55
    >>Talk to |cRXP_FRIENDLY_High Explorer Magellas|r
    .turnin 2964 >>Turn in A Future Task
    .target High Explorer Magellas
    .isOnQuest 2964
step
    .goto Ironforge,30.96,4.83
    >>Talk to |cRXP_FRIENDLY_Tymor|r
    .turnin -3461,1 >>Turn in Return to Tymor if you have it
    .turnin 3448 >>Turn in Passing the Burden
    .accept 3450 >>Accept An Easy Pickup
    .target Tymor
step
    .goto Ironforge,18.15,51.45
    >>Talk to |cRXP_FRIENDLY_Innkeeper Firebrew|r
    .accept 3790 >>Accept Assisting Arch Druid Staghelm
    .target Innkeeper Firebrew
    *Assisting Arch Druid Staghelm: keep it, you turn it in when you go to Arch Druid Fandral Staghelm in Darnassus
step
    .goto Ironforge,70.87,94.56
    >>Talk to |cRXP_FRIENDLY_Xiggs Fuselighter|r
    .turnin 3450 >>Turn in An Easy Pickup
    .accept 3451 >>Accept Signal for Pickup
    .turnin 3451 >>Turn in Signal for Pickup
    .target Xiggs Fuselighter
step
    .goto Ironforge,55.92,81.39,0
    >>|cRXP_WARN_The next quests are for level 50 and up. If you're lower, do another zone of your level first|r
    .xp 50
step
    .goto Ironforge,55.92,81.39
    >>Talk to |cRXP_FRIENDLY_Courier Hammerfall|r
    .accept 5090 >>Accept A Call to Arms: The Plaguelands!
    .target Courier Hammerfall
    *A Call to Arms: The Plaguelands!: keep it, you turn it in when you go to Commander Ashlam Valorfist in Western Plaguelands
step
    .goto Ironforge,39.09,56.20
    >>Talk to |cRXP_FRIENDLY_King Magni Bronzebeard|r
    .turnin -4363,1 >>Turn in The Princess's Surprise if you have it
    .turnin -4361,1 >>Turn in The Bearer of Bad News if you have it
    .target King Magni Bronzebeard
    .isOnQuest 4363,4361
step
    .goto Ironforge,38.37,55.31
    >>Talk to |cRXP_FRIENDLY_Royal Historian Archesonus|r
    .accept 3702 >>Accept The Smoldering Ruins of Thaurissan
    .target Royal Historian Archesonus
    *The Smoldering Ruins of Thaurissan: needed for quests in Blackrock Depths
step
    .goto Ironforge,38.37,55.31
    >>Talk to |cRXP_FRIENDLY_Royal Historian Archesonus|r again (The Smoldering Ruins of Thaurissan)
    .complete 3702,1
    .target Royal Historian Archesonus
step
    .goto Ironforge,38.37,55.31
    >>Talk to |cRXP_FRIENDLY_Royal Historian Archesonus|r
    .turnin 3702 >>Turn in The Smoldering Ruins of Thaurissan
    .target Royal Historian Archesonus
step
    .goto Ironforge,71.50,15.74
    >>Talk to |cRXP_FRIENDLY_Curator Thorius|r
    .turnin -3368,1 >>Turn in Suntara Stones if you have it
    .target Curator Thorius
    .isOnQuest 3368
step
    .goto Ironforge,71.50,15.74
    >>Talk to |cRXP_FRIENDLY_Curator Thorius|r
    .accept 3371 >>Accept Dwarven Justice
    .target Curator Thorius
    *Dwarven Justice: keep it, you turn it in when you go to Dying Archaeologist in Searing Gorge
    *Only if you have done Suntara Stones (3368, starts in Searing Gorge)
    .isQuestTurnedIn 3368
]])

-- Source: guides/alliance/zones/11_35_The_Barrens.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-20
<< Alliance
#name 11-35 The Barrens (A)
#displayname 11-35 The Barrens
#next 18-32 Ashenvale (A)

step
    .goto The Barrens,56.52,7.45,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Further Instructions: from Ziz Fizziks in Stonetalon Mountains
    *... and that note you found: from Burned-Out Remains in Westfall
    *The Barrens Port: from Thyn'tel Bladeweaver in Darnassus
    *Wharfmaster Dizzywig: from Kravel Koalbeard in Thousand Needles
    +On my way
step
    .goto The Barrens,63.07,36.32
    >>Talk to |cRXP_FRIENDLY_Wrenix the Wretched|r
    .accept 97253 >>Accept Parts and Pieces
    .target Wrenix the Wretched
step
    .goto The Barrens,62.68,36.23
    >>Talk to |cRXP_FRIENDLY_Gazlowe|r
    .accept 887 >>Accept Southsea Freebooters
    .target Gazlowe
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
    .goto The Barrens,62.68,36.23
    >>Talk to |cRXP_FRIENDLY_Gazlowe|r
    .turnin 887 >>Turn in Southsea Freebooters
    .turnin 895 >>Turn in WANTED: Baron Longshore
    .accept 890 >>Accept The Missing Shipment
    .target Gazlowe
step
    .goto The Barrens,62.98,37.22
    >>Talk to |cRXP_FRIENDLY_Sputtervalve|r
    .accept 894 >>Accept Samophlange
    .target Sputtervalve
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
    .goto The Barrens,63.58,49.25
    >>Open |cRXP_PICK_Fragile - Do Not Drop|r. Loot |cRXP_LOOT_Telescopic Lens|r (Stolen Booty)
    .complete 888,2
step
    .goto The Barrens,62.63,49.63
    >>Open |cRXP_PICK_Drizzlik's Emporium|r. Loot |cRXP_LOOT_Shipment of Boots|r (Stolen Booty)
    .complete 888,1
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
    .goto The Barrens,62.68,36.23
    >>Talk to |cRXP_FRIENDLY_Gazlowe|r
    .turnin 888 >>Turn in Stolen Booty
    .target Gazlowe
step
    .goto The Barrens,62.98,37.22
    >>Talk to |cRXP_FRIENDLY_Sputtervalve|r
    .turnin 902 >>Turn in Samophlange
    .target Sputtervalve
step
    .goto The Barrens,63.09,37.61,0
    >>|cRXP_WARN_The next quests are for level 14 and up. If you're lower, do another zone of your level first|r
    .xp 14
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
    *Smart Drinks: a quest of Wailing Caverns, done there or close by
step
    .goto The Barrens,61.06,3.95
    >>Kill |cRXP_ENEMY_Venture Co. Enforcer|r, |cRXP_ENEMY_Venture Co. Overseer|r or |cRXP_ENEMY_Boss Copperplug|r. Loot |cRXP_LOOT_Cats Eye Emerald|r (Miner's Fortune)
    .complete 896,1
    .mob Venture Co. Enforcer
    .mob Venture Co. Overseer
    .mob Boss Copperplug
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
    .goto The Barrens,48.25,32.24
    >>Kill |cRXP_ENEMY_Devouring Ectoplasm|r (elite, bring help). Loot |cRXP_LOOT_Wailing Essence|r (Smart Drinks)
    .complete 1491,1
    .mob Devouring Ectoplasm
step
    .goto The Barrens,46.83,34.66
    >>Kill |cRXP_ENEMY_Mad Magglish|r (elite, bring help). Loot |cRXP_LOOT_99-Year-Old Port|r (Trouble at the Docks)
    .complete 959,1
    .mob Mad Magglish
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
    .goto The Barrens,45.99,35.66
    >>Talk to |cRXP_FRIENDLY_Nalpak|r
    .turnin 1486 >>Turn in Deviate Hides
    .target Nalpak
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .turnin 1491 >>Turn in Smart Drinks
    .target Mebok Mizzyrix
step
    .goto The Barrens,63.35,38.45
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Dizzywig|r
    .turnin 896 >>Turn in Miner's Fortune
    .target Wharfmaster Dizzywig
step
    .goto The Barrens,63.09,37.61
    >>Talk to |cRXP_FRIENDLY_Crane Operator Bigglefuzz|r
    .turnin 959 >>Turn in Trouble at the Docks
    .target Crane Operator Bigglefuzz
step
    .goto The Barrens,62.98,37.22
    >>Talk to |cRXP_FRIENDLY_Sputtervalve|r
    .turnin 863 >>Turn in The Escape
    .target Sputtervalve
step
    .goto The Barrens,62.98,37.22,0
    >>|cRXP_WARN_The next quests are for level 17 and up. If you're lower, do another zone of your level first|r
    .xp 17
step
    .goto The Barrens,62.98,37.22
    >>Talk to |cRXP_FRIENDLY_Sputtervalve|r
    .accept 1483 >>Accept Ziz Fizziks
    .target Sputtervalve
    *Ziz Fizziks: keep it, you turn it in when you go to Ziz Fizziks in Stonetalon Mountains
step
    .goto The Barrens,62.59,37.47
    >>Click |cRXP_PICK_WANTED|r
    .accept 92706 >>Accept WANTED: Bruuz
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .accept 1069 >>Accept Deepmoss Spider Eggs
    .target Mebok Mizzyrix
step
    .goto The Barrens,61.88,39.44
    >>Talk to |cRXP_FRIENDLY_Bainham|r
    .accept 97005 >>Accept Chol'aruk the Ravener
    .target Bainham
step
    .goto The Barrens,49.30,33.04
    >>Click |cRXP_PICK_Scrolls|r
    .accept 78143 >>Accept Secrets of the Dreamers
step
    .goto The Barrens,49.30,33.04
    >>Open |cRXP_PICK_Scrolls|r. Loot |cRXP_LOOT_Secrets of the Dreamers|r (Secrets of the Dreamers)
    *Secrets of the Dreamers: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 78143,1
step
    .goto The Barrens,46.01,35.74
    >>Talk to |cRXP_FRIENDLY_Ebru|r
    .accept 1487 >>Accept Deviate Eradication
    .target Ebru
    *Deviate Eradication: done inside Wailing Caverns. Pick it up now, finish it with a group
step
    .goto Stonetalon Mountains,76.35,43.65
    >>Open |cRXP_PICK_Deepmoss Eggs|r. Loot |cRXP_LOOT_Deepmoss Egg|r (Deepmoss Spider Eggs)
    .complete 1069,1
step
    .goto The Barrens,56.30,8.80
    >>Click |cRXP_PICK_Manual|r
    .accept 78145 >>Accept Arcanic Systems Manual
step
    .goto The Barrens,56.30,8.80
    >>Open |cRXP_PICK_Manual|r. Loot |cRXP_LOOT_Arcanic Systems Manual|r (Arcanic Systems Manual)
    *Arcanic Systems Manual: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 78145,1
step
    .goto The Barrens,57.53,27.06
    >>Kill |cRXP_ENEMY_Chol'aruk|r (elite, bring help). Loot |cRXP_LOOT_Chol'aruk's Head|r (Chol'aruk the Ravener)
    .complete 97005,1
    .mob Chol'aruk
step
    .goto The Barrens,61.88,39.44
    >>Talk to |cRXP_FRIENDLY_Bainham|r
    .turnin 97005 >>Turn in Chol'aruk the Ravener
    .target Bainham
step
    .goto The Barrens,65.32,39.24
    >>Kill |cRXP_ENEMY_Bruuz|r (elite, bring help). Loot |cRXP_LOOT_Bruuz's Dorsal Fin|r (WANTED: Bruuz)
    .complete 92706,1
    .mob Bruuz
step
    .goto The Barrens,62.70,36.30
    >>Click |cRXP_PICK_Goblin Tome|r
    .accept 79097 >>Accept Baxtan: On Destructive Magics
step
    .goto The Barrens,62.70,36.30
    >>Open |cRXP_PICK_Goblin Tome|r. Loot |cRXP_LOOT_Baxtan: On Destructive Magics|r (Baxtan: On Destructive Magics)
    *Baxtan: On Destructive Magics: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 79097,1
step
    .goto The Barrens,62.68,36.23
    >>Talk to |cRXP_FRIENDLY_Gazlowe|r
    .turnin 92706 >>Turn in WANTED: Bruuz
    .target Gazlowe
step
    .goto The Barrens,62.37,37.62
    >>Talk to |cRXP_FRIENDLY_Mebok Mizzyrix|r
    .turnin 1069 >>Turn in Deepmoss Spider Eggs
    .target Mebok Mizzyrix
step
    .goto The Barrens,62.37,37.62,0
    >>|cRXP_WARN_The next quests are for level 21 and up. If you're lower, do another zone of your level first|r
    .xp 21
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
    .goto The Barrens,62.98,37.22
    >>Talk to |cRXP_FRIENDLY_Sputtervalve|r or do what the quest asks there (The Glowing Shard)
    .complete 6981,1
    .use 10441
    .target Sputtervalve
    .isOnQuest 6981
step
    .goto The Barrens,48.18,32.78
    >>Talk to |cRXP_FRIENDLY_Falla Sagewind|r
    .turnin 6981 >>Turn in The Glowing Shard
    .target Falla Sagewind
    .isOnQuest 6981
step
    .goto The Barrens,48.18,32.78
    >>Talk to |cRXP_FRIENDLY_Falla Sagewind|r
    .accept 3370 >>Accept In Nightmares
    .target Falla Sagewind
    *In Nightmares: keep it, you turn it in when you go to Mathrengyl Bearwalker in Darnassus
    .isQuestTurnedIn 6981
step
    .goto The Barrens,46.39,73.82
    >>Click |cRXP_PICK_Nailed Plank|r
    .turnin -79008,1 >>Turn in ... and that note you found if you have it
    .isOnQuest 79008
step
    .goto The Barrens,46.39,73.82
    >>Click |cRXP_PICK_Nailed Plank|r
    .accept 79192 >>Accept Stepping Stones
    *Stepping Stones: keep it, you turn it in when you go to Pocket Litter in Stonetalon Mountains
    *Only if you have done ... and that note you found (79008, starts in Westfall)
    .isQuestTurnedIn 79008
step
    .goto The Barrens,49.01,94.94,0
    >>|cRXP_WARN_The next quests are for level 27 and up. If you're lower, do another zone of your level first|r
    .xp 27
step
    .goto The Barrens,49.01,94.94
    >>Talk to |cRXP_FRIENDLY_Myriam Moonsinger|r
    .accept 6626 >>Accept A Host of Evil (level 28)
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
step
    .goto The Barrens,63.35,38.45
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Dizzywig|r
    .turnin -1039,1 >>Turn in The Barrens Port if you have it
    .target Wharfmaster Dizzywig
    .isOnQuest 1039
step
    .goto The Barrens,63.35,38.45
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Dizzywig|r
    .accept 1040 >>Accept Passage to Booty Bay
    .target Wharfmaster Dizzywig
    *Passage to Booty Bay: keep it, you turn it in when you go to Caravaneer Ruzzgot in Stranglethorn Vale
    *Only if you have done The Barrens Port (1039, starts in Darnassus)
    .isQuestTurnedIn 1039
step
    .goto The Barrens,63.35,38.45,0
    >>|cRXP_WARN_The next quests are for level 33 and up. If you're lower, do another zone of your level first|r
    .xp 33
step
    .goto The Barrens,63.35,38.45
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Dizzywig|r
    .turnin -1111,1 >>Turn in Wharfmaster Dizzywig if you have it
    .target Wharfmaster Dizzywig
    .isOnQuest 1111
step
    .goto The Barrens,63.35,38.45
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Dizzywig|r
    .accept 1112 >>Accept Parts for Kravel
    .target Wharfmaster Dizzywig
    *Parts for Kravel: keep it, you turn it in when you go to Kravel Koalbeard in Thousand Needles
    *Only if you have done Wharfmaster Dizzywig (1111, starts in Thousand Needles)
    .isQuestTurnedIn 1111
step
    .goto The Barrens,62.68,36.23
    >>Talk to |cRXP_FRIENDLY_Gazlowe|r
    .turnin -1178,1 >>Turn in Goblin Sponsorship if you have it
    .target Gazlowe
    .isOnQuest 1178
]])

-- Source: guides/alliance/zones/12_26_Redridge_Mountains.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-20
<< Alliance
#name 12-26 Redridge Mountains (A)
#displayname 12-26 Redridge Mountains
#next 17-35 Duskwood (A)

step
    .goto Redridge Mountains,28.41,48.97,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Messenger to Stormwind: from General Marcus Jonathan in Stormwind City
    *Messenger to Westfall: from Gryan Stoutmantle in Westfall
    *The Defias Brotherhood: from Gryan Stoutmantle in Westfall
    *Return to Verner: from Smith Argus in Elwynn Forest
    *A Watchful Eye: from Theocritus in Elwynn Forest
    *Ink Supplies: from Brother Paxton in Elwynn Forest
    +On my way
step
    .goto Redridge Mountains,21.39,43.96
    >>Talk to |cRXP_FRIENDLY_Barkeep Daniels|r
    .accept 116 >>Accept Dry Times
    .target Barkeep Daniels
step
    .goto Redridge Mountains,21.53,44.30
    >>Talk to |cRXP_FRIENDLY_Darcy|r
    .accept 129 >>Accept A Free Lunch
    .target Darcy
step
    .goto Redridge Mountains,24.90,44.45
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r
    .turnin -121,1 >>Turn in Messenger to Stormwind if you have it
    .accept 120 >>Accept Messenger to Stormwind (level 14)
    .target Magistrate Solomon
    *Messenger to Stormwind: keep it, you turn it in when you go to General Marcus Jonathan in Stormwind City
step
    .goto Redridge Mountains,24.90,44.45
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r
    .accept 143 >>Accept Messenger to Westfall (level 14)
    .target Magistrate Solomon
    *Messenger to Westfall: keep it, you turn it in when you go to Gryan Stoutmantle in Westfall
    *Only if you have done Messenger to Stormwind (121, starts in Stormwind City)
    .isQuestTurnedIn 121
step
    .goto Redridge Mountains,25.88,47.27
    >>Talk to |cRXP_FRIENDLY_Verner Osgood|r
    .accept 1097 >>Accept Elmore's Task
    .target Verner Osgood
    *Elmore's Task: keep it, you turn it in when you go to Grimand Elmore in Stormwind City
step
    .goto Redridge Mountains,24.23,53.64
    >>Talk to |cRXP_FRIENDLY_Shawn|r
    .accept 3741 >>Accept Hilary's Necklace
    .target Shawn
step
    .goto Redridge Mountains,10.37,71.26
    >>Talk to |cRXP_FRIENDLY_Guard Parker|r
    .turnin 129 >>Turn in A Free Lunch
    .accept 130 >>Accept Visit the Herbalist
    .accept 244 >>Accept Encroaching Gnolls
    .target Guard Parker
step
    .goto Redridge Mountains,25.64,60.00
    >>Talk to |cRXP_FRIENDLY_Deputy Feldon|r
    .turnin 244 >>Turn in Encroaching Gnolls
    .accept 246 >>Accept Assessing the Threat
    .accept 98407 >>Accept Show of Force
    .target Deputy Feldon
step
    .goto Redridge Mountains,10.21,63.92
    >>Kill |cRXP_ENEMY_Redridge Mongrel|r (Assessing the Threat)
    >>Kill |cRXP_ENEMY_Redridge Thrasher|r. Loot |cRXP_LOOT_Spiked Collar|r (Show of Force)
    .complete 246,1
    .complete 98407,1
    .mob Redridge Mongrel
    .mob Redridge Thrasher
step
    .goto Elwynn Forest,44.00,65.69
    >>Get |cRXP_LOOT_Skin of Sweet Rum|r from |cRXP_FRIENDLY_Barkeep Dobbins|r. You may have to buy it or do something for it (Dry Times)
    .complete 116,4
    .target Barkeep Dobbins
step
    .goto Stormwind City,60.03,76.86
    >>Get |cRXP_LOOT_Cask of Merlot|r from |cRXP_FRIENDLY_Roberto Pupellyverbos|r. You may have to buy it or do something for it (Dry Times)
    .complete 116,2
    .target Roberto Pupellyverbos
step
    .goto Westfall,44.62,80.25
    >>Buy |cRXP_LOOT_Keg of Thunderbrew|r from |cRXP_FRIENDLY_Grimbooze Thunderbrew|r (Dry Times)
    .complete 116,1
    .target Grimbooze Thunderbrew
step
    .goto Duskwood,73.66,44.05
    >>Get |cRXP_LOOT_Bottle of Moonshine|r from |cRXP_FRIENDLY_Barkeep Hann|r. You may have to buy it or do something for it (Dry Times)
    .complete 116,3
    .target Barkeep Hann
step
    .goto Redridge Mountains,26.92,82.73
    >>Kill |cRXP_ENEMY_Redridge Poacher|r (Assessing the Threat)
    .complete 246,2
    .mob Redridge Poacher
step
    .goto Redridge Mountains,25.64,60.00
    >>Talk to |cRXP_FRIENDLY_Deputy Feldon|r
    .turnin 98407 >>Turn in Show of Force
    .turnin 246 >>Turn in Assessing the Threat
    .target Deputy Feldon
step
    .goto Redridge Mountains,25.71,54.30
    >>Open |cRXP_PICK_Glinting Mud|r. Loot |cRXP_LOOT_Hilary's Necklace|r (Hilary's Necklace)
    .complete 3741,1
step
    .goto Redridge Mountains,24.15,53.63
    >>Talk to |cRXP_FRIENDLY_Hilary|r
    .turnin 3741 >>Turn in Hilary's Necklace
    .target Hilary
step
    .goto Redridge Mountains,16.77,46.33
    >>Talk to |cRXP_FRIENDLY_Martie Jainrose|r
    .turnin 130 >>Turn in Visit the Herbalist
    .accept 131 >>Accept Delivering Daffodils
    .target Martie Jainrose
step
    .goto Redridge Mountains,21.53,44.30
    >>Talk to |cRXP_FRIENDLY_Darcy|r
    .turnin 131 >>Turn in Delivering Daffodils
    .target Darcy
step
    .goto Redridge Mountains,21.39,43.96
    >>Talk to |cRXP_FRIENDLY_Barkeep Daniels|r
    .turnin 116 >>Turn in Dry Times
    .target Barkeep Daniels
step
    .goto Redridge Mountains,17.59,43.84,0
    >>|cRXP_WARN_The next quests are for level 15 and up. If you're lower, do another zone of your level first|r
    .xp 15
step
    .goto Redridge Mountains,17.59,43.84
    >>Talk to |cRXP_FRIENDLY_Chef Breanna|r
    .accept 92 >>Accept Redridge Goulash
    .target Chef Breanna
step
    .goto Redridge Mountains,21.39,45.35
    >>Talk to |cRXP_FRIENDLY_Wiley the Black|r
    .turnin -65,1 >>Turn in The Defias Brotherhood if you have it
    .target Wiley the Black
    .isOnQuest 65
step
    .goto Redridge Mountains,21.39,45.35
    >>Talk to |cRXP_FRIENDLY_Wiley the Black|r
    .accept 132 >>Accept The Defias Brotherhood
    .target Wiley the Black
    *The Defias Brotherhood: keep it, you turn it in when you go to Gryan Stoutmantle in Westfall
    *The Defias Brotherhood: needed for quests in The Deadmines
    *Only if you have done The Defias Brotherhood (65, starts in Westfall)
    .isQuestTurnedIn 65
step
    .goto Redridge Mountains,25.88,47.27
    >>Talk to |cRXP_FRIENDLY_Verner Osgood|r
    .turnin -119,1 >>Turn in Return to Verner if you have it
    .accept 118 >>Accept The Price of Shoes
    .target Verner Osgood
    *The Price of Shoes: keep it, you turn it in when you go to Smith Argus in Elwynn Forest
step
    .goto Redridge Mountains,25.88,47.27
    >>Talk to |cRXP_FRIENDLY_Verner Osgood|r
    .accept 122 >>Accept Underbelly Scales
    .target Verner Osgood
    *Only if you have done Return to Verner (119, starts in Elwynn Forest)
    .isQuestTurnedIn 119
step
    .goto Redridge Mountains,25.88,47.27
    >>Talk to |cRXP_FRIENDLY_Verner Osgood|r
    .accept 124 >>Accept A Baying of Gnolls
    .target Verner Osgood
    *Only if you have done Return to Verner (119, starts in Elwynn Forest)
    .isQuestTurnedIn 119
step
    .goto Redridge Mountains,27.05,48.64
    >>Talk to |cRXP_FRIENDLY_Foreman Oslow|r
    .accept 125 >>Accept The Lost Tools
    .target Foreman Oslow
step
    .goto Redridge Mountains,39.14,33.34
    >>Kill |cRXP_ENEMY_Snarlflare|r or |cRXP_ENEMY_Black Dragon Whelp|r. Loot |cRXP_LOOT_Underbelly Whelp Scale|r (Underbelly Scales)
    .complete 122,1
    .mob Snarlflare
    .mob Black Dragon Whelp
    .isOnQuest 122
step
    .goto Redridge Mountains,47.32,38.79
    >>Kill |cRXP_ENEMY_Dire Condor|r. Loot |cRXP_LOOT_Tough Condor Meat|r (Redridge Goulash)
    >>Kill |cRXP_ENEMY_Greater Tarantula|r or |cRXP_ENEMY_Chatter|r. Loot |cRXP_LOOT_Crisp Spider Meat|r (Redridge Goulash)
    .complete 92,2
    .complete 92,3
    .mob Dire Condor
    .mob Greater Tarantula
    .mob Chatter
step
    .goto Redridge Mountains,36.43,54.66
    >>Open |cRXP_PICK_Sunken Chest|r. Loot |cRXP_LOOT_Oslow's Toolbox|r (The Lost Tools)
    .complete 125,1
step
    .goto Redridge Mountains,26.30,72.22
    >>Kill |cRXP_ENEMY_Great Goretusk|r. Loot |cRXP_LOOT_Great Goretusk Snout|r (Redridge Goulash)
    .complete 92,1
    .mob Great Goretusk
step
    .goto Redridge Mountains,27.05,48.64
    >>Talk to |cRXP_FRIENDLY_Foreman Oslow|r
    .turnin 125 >>Turn in The Lost Tools
    .accept 89 >>Accept The Everstill Bridge
    .target Foreman Oslow
step
    .goto Redridge Mountains,23.38,27.93
    >>Kill |cRXP_ENEMY_Redridge Brute|r (A Baying of Gnolls)
    >>Kill |cRXP_ENEMY_Redridge Mystic|r (A Baying of Gnolls)
    .complete 124,1
    .complete 124,2
    .mob Redridge Brute
    .mob Redridge Mystic
    .isOnQuest 124
step
    .goto Redridge Mountains,23.38,27.93
    >>Kill |cRXP_ENEMY_Redridge Basher|r, |cRXP_ENEMY_Redridge Mystic|r or |cRXP_ENEMY_Redridge Brute|r. Loot |cRXP_LOOT_Iron Rivet|r (The Everstill Bridge)
    >>Kill |cRXP_ENEMY_Redridge Basher|r, |cRXP_ENEMY_Redridge Mystic|r or |cRXP_ENEMY_Redridge Brute|r. Loot |cRXP_LOOT_Iron Pike|r (The Everstill Bridge)
    .complete 89,2
    .complete 89,1
    .mob Redridge Basher
    .mob Redridge Mystic
    .mob Redridge Brute
step
    .goto Redridge Mountains,17.59,43.84
    >>Talk to |cRXP_FRIENDLY_Chef Breanna|r
    .turnin 92 >>Turn in Redridge Goulash
    .target Chef Breanna
step
    .goto Redridge Mountains,25.88,47.27
    >>Talk to |cRXP_FRIENDLY_Verner Osgood|r
    .turnin 124 >>Turn in A Baying of Gnolls
    .target Verner Osgood
    .isOnQuest 124
step
    .goto Redridge Mountains,25.88,47.27
    >>Talk to |cRXP_FRIENDLY_Verner Osgood|r
    .turnin 122 >>Turn in Underbelly Scales
    .target Verner Osgood
    .isOnQuest 122
step
    .goto Redridge Mountains,27.05,48.64
    >>Talk to |cRXP_FRIENDLY_Foreman Oslow|r
    .turnin 89 >>Turn in The Everstill Bridge
    .target Foreman Oslow
step
    .goto Redridge Mountains,27.05,48.64,0
    >>|cRXP_WARN_The next quests are for level 18 and up. If you're lower, do another zone of your level first|r
    .xp 18
step
    .goto Redridge Mountains,27.05,48.64
    >>Talk to |cRXP_FRIENDLY_Foreman Oslow|r
    .accept 98386 >>Accept Alther's Mill
    .target Foreman Oslow
step
    .goto Redridge Mountains,22.63,47.38
    >>Talk to |cRXP_FRIENDLY_Dockmaster Baren|r
    .accept 150 >>Accept Murloc Poachers (level 20)
    .accept 127 >>Accept Selling Fish
    .target Dockmaster Baren
step
    .goto Redridge Mountains,24.63,44.26
    >>Talk to |cRXP_FRIENDLY_Bailiff Conacher|r
    .accept 91 >>Accept Solomon's Law
    .target Bailiff Conacher
step
    .goto Redridge Mountains,24.90,44.45
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r
    .turnin -146,1 >>Turn in Messenger to Darkshire if you have it
    .turnin -144,1 >>Turn in Messenger to Westfall if you have it
    .target Magistrate Solomon
    .isOnQuest 146,144
step
    .goto Redridge Mountains,24.90,44.45
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r
    .accept 145 >>Accept Messenger to Darkshire
    .target Magistrate Solomon
    *Messenger to Darkshire: keep it, you turn it in when you go to Lord Ello Ebonlocke in Duskwood
    *Only if you have done Messenger to Westfall (144, starts in Westfall)
    .isQuestTurnedIn 144
step
    .goto Redridge Mountains,28.41,48.97
    >>Talk to |cRXP_FRIENDLY_Marshal Marris|r
    .accept 98387 >>Accept Blackrock Blockade
    .accept 20 >>Accept Blackrock Menace
    .target Marshal Marris
step
    .goto Redridge Mountains,61.99,54.10
    >>Kill |cRXP_ENEMY_Blackrock Sentry|r, |cRXP_ENEMY_Blackrock Shadowcaster|r or |cRXP_ENEMY_Blackrock Scout|r (elite, bring help). Loot |cRXP_LOOT_Battleworn Axe|r (Blackrock Menace)
    .complete 20,1
    .mob Blackrock Sentry
    .mob Blackrock Shadowcaster
    .mob Blackrock Scout
step
    .goto Redridge Mountains,73.96,48.69
    >>Kill |cRXP_ENEMY_Shadowhide Darkweaver|r, |cRXP_ENEMY_Shadowhide Gnoll|r or |cRXP_ENEMY_Shadowhide Warrior|r until you get |cRXP_LOOT_Glowing Shadowhide Pendant|r, then use it to start the quest
    .mob Shadowhide Darkweaver
    .mob Shadowhide Gnoll
    .mob Shadowhide Warrior
    .collect 1962,1,178
    .use 1962
    .accept 178 >>Accept Theocritus' Retrieval
    *Theocritus' Retrieval: keep it, you turn it in when you go to Theocritus in Elwynn Forest
step
    .goto Redridge Mountains,73.96,48.69
    >>Kill |cRXP_ENEMY_Shadowhide Darkweaver|r, |cRXP_ENEMY_Shadowhide Gnoll|r or |cRXP_ENEMY_Shadowhide Warrior|r. Loot |cRXP_LOOT_Shadowhide Pendant|r (Solomon's Law)
    .complete 91,1
    .mob Shadowhide Darkweaver
    .mob Shadowhide Gnoll
    .mob Shadowhide Warrior
step
    .goto Redridge Mountains,79.40,46.83
    >>Click |cRXP_PICK_Old Lion Statue|r
    .turnin -94,1 >>Turn in A Watchful Eye if you have it
    .isOnQuest 94
step
    .goto Redridge Mountains,79.40,46.83
    >>Click |cRXP_PICK_Old Lion Statue|r
    .accept 248 >>Accept Looking Further (level 20)
    *Only if you have done A Watchful Eye (94, starts in Elwynn Forest)
    .isQuestTurnedIn 94
step
    .goto Redridge Mountains,69.70,80.90
    >>Open |cRXP_PICK_Blackrock Supplies|r, |cRXP_PICK_Water Barrel|r or |cRXP_PICK_Meat Haunch|r. Loot |cRXP_LOOT_Blackrock Supplies|r (Blackrock Blockade)
    >>Open |cRXP_PICK_Stolen Weapon|r or |cRXP_PICK_Weapon Rack|r. Loot |cRXP_LOOT_Stolen Weapon|r (Blackrock Blockade)
    .complete 98387,2
    .complete 98387,1
step
    .goto Redridge Mountains,53.42,59.45
    >>Kill |cRXP_ENEMY_Murloc Flesheater|r, |cRXP_ENEMY_Murloc Minor Tidecaller|r or |cRXP_ENEMY_Murloc Tidecaller|r. Loot |cRXP_LOOT_Spotted Sunfish|r (Selling Fish)
    >>Kill |cRXP_ENEMY_Murloc Flesheater|r, |cRXP_ENEMY_Murloc Minor Tidecaller|r or |cRXP_ENEMY_Murloc Tidecaller|r. Loot |cRXP_LOOT_Murloc Fin|r (Murloc Poachers)
    .complete 127,1
    .complete 150,1
    .mob Murloc Flesheater
    .mob Murloc Minor Tidecaller
    .mob Murloc Tidecaller
step
    .goto Redridge Mountains,28.41,48.97
    >>Talk to |cRXP_FRIENDLY_Marshal Marris|r
    .turnin 98387 >>Turn in Blackrock Blockade
    .turnin 20 >>Turn in Blackrock Menace
    .accept 115 >>Accept Shadow Magic
    .target Marshal Marris
step
    .goto Redridge Mountains,61.99,54.10
    >>Kill |cRXP_ENEMY_Blackrock Shadowcaster|r (elite, bring help). Loot |cRXP_LOOT_Midnight Orb|r (Shadow Magic)
    .complete 115,1
    .mob Blackrock Shadowcaster
step
    .goto Redridge Mountains,58.16,49.84
    >>Click |cRXP_PICK_An Empty Jar|r
    .turnin 248 >>Turn in Looking Further
    .isOnQuest 248
step
    .goto Redridge Mountains,49.60,39.00
    >>Go to |cRXP_PICK_Tarantula Egg|r and do what the quest asks (Alther's Mill)
    >>Kill |cRXP_ENEMY_Greater Tarantula|r (Alther's Mill)
    .complete 98386,1
    .complete 98386,2
    .mob Greater Tarantula
step
    .goto Redridge Mountains,24.63,44.26
    >>Talk to |cRXP_FRIENDLY_Bailiff Conacher|r
    .turnin 91 >>Turn in Solomon's Law
    .target Bailiff Conacher
step
    .goto Redridge Mountains,22.63,47.38
    >>Talk to |cRXP_FRIENDLY_Dockmaster Baren|r
    .turnin 127 >>Turn in Selling Fish
    .turnin 150 >>Turn in Murloc Poachers
    .target Dockmaster Baren
step
    .goto Redridge Mountains,27.05,48.64
    >>Talk to |cRXP_FRIENDLY_Foreman Oslow|r
    .turnin 98386 >>Turn in Alther's Mill
    .target Foreman Oslow
step
    .goto Redridge Mountains,28.41,48.97
    >>Talk to |cRXP_FRIENDLY_Marshal Marris|r
    .turnin 115 >>Turn in Shadow Magic
    .target Marshal Marris
step
    .goto Redridge Mountains,28.41,48.97,0
    >>|cRXP_WARN_The next quests are for level 21 and up. If you're lower, do another zone of your level first|r
    .xp 21
step
    .goto Redridge Mountains,28.41,48.97
    >>Talk to |cRXP_FRIENDLY_Marshal Marris|r
    .accept 19 >>Accept Tharil'zun
    .target Marshal Marris
step
    .goto Redridge Mountains,26.45,57.85
    >>Talk to |cRXP_FRIENDLY_Guard Howe|r
    .accept 128 >>Accept Blackrock Bounty
    .target Guard Howe
step
    .goto Redridge Mountains,27.05,48.64
    >>Talk to |cRXP_FRIENDLY_Foreman Oslow|r
    .turnin -345,1 >>Turn in Ink Supplies if you have it
    .target Foreman Oslow
    .isOnQuest 345
step
    .goto Redridge Mountains,27.05,48.64
    >>Talk to |cRXP_FRIENDLY_Foreman Oslow|r
    .accept 347 >>Accept Rethban Ore
    .target Foreman Oslow
    *Only if you have done Ink Supplies (345, starts in Elwynn Forest)
    .isQuestTurnedIn 345
step
    .goto Redridge Mountains,25.88,47.27
    >>Talk to |cRXP_FRIENDLY_Verner Osgood|r
    .accept 126 >>Accept Howling in the Hills
    .target Verner Osgood
    .isQuestTurnedIn 124
step
    .goto Redridge Mountains,24.53,46.16
    >>Click |cRXP_PICK_Wanted: Gath'Ilzogg|r
    .accept 169 >>Accept WANTED: Gath'Ilzogg
step
    .goto Redridge Mountains,24.29,46.18
    >>Click |cRXP_PICK_Wanted: Incinerator Gar'im|r
    .accept 95999 >>Accept WANTED: Incinerator Gar'im
step
    .goto Redridge Mountains,21.66,46.44
    >>Click |cRXP_PICK_Wanted: Lieutenant Fangore|r
    .accept 180 >>Accept WANTED: Lieutenant Fangore
step
    .goto Redridge Mountains,21.17,46.58
    >>Talk to |cRXP_FRIENDLY_Guard Berton|r
    .accept 386 >>Accept What Comes Around... (level 22)
    .target Guard Berton
    *What Comes Around...: done inside The Stockade. Pick it up now, finish it with a group
step
    .goto Redridge Mountains,16.77,46.33
    >>Talk to |cRXP_FRIENDLY_Martie Jainrose|r
    .accept 34 >>Accept An Unwelcome Guest
    .target Martie Jainrose
step
    .goto Redridge Mountains,10.59,49.31
    >>Kill |cRXP_ENEMY_Bellygrub|r. Loot |cRXP_LOOT_Bellygrub's Tusk|r (An Unwelcome Guest)
    .complete 34,1
    .mob Bellygrub
step
    .goto Redridge Mountains,16.77,46.33
    >>Talk to |cRXP_FRIENDLY_Martie Jainrose|r
    .turnin 34 >>Turn in An Unwelcome Guest
    .target Martie Jainrose
step
    .goto Redridge Mountains,15.20,21.05
    >>Kill |cRXP_ENEMY_Redridge Drudger|r. Loot |cRXP_LOOT_Rethban Ore|r (Rethban Ore)
    *Rethban Ore: keep it, you turn it in when you go to Brother Paxton in Elwynn Forest
    .complete 347,1
    .mob Redridge Drudger
    .isOnQuest 347
step
    .goto Redridge Mountains,22.56,21.38
    >>Kill |cRXP_ENEMY_Yowler|r. Loot |cRXP_LOOT_Yowler's Paw|r (Howling in the Hills)
    .complete 126,1
    .mob Yowler
    .isOnQuest 126
step
    .goto Redridge Mountains,26.02,10.62
    >>Kill |cRXP_ENEMY_Blackrock Champion|r (Blackrock Bounty)
    .complete 128,1
    .mob Blackrock Champion
step
    .goto Redridge Mountains,23.30,12.55
    >>Talk to |cRXP_FRIENDLY_Corporal Keeshan|r
    .accept 219 >>Accept Missing In Action
    .target Corporal Keeshan
step
    .goto Redridge Mountains,28.27,48.70
    >>Escort Corporal Keeshan back to Redridge (Missing In Action)
    .complete 219,1
step
    .goto Redridge Mountains,26.45,57.85
    >>Talk to |cRXP_FRIENDLY_Guard Howe|r
    .turnin 128 >>Turn in Blackrock Bounty
    .target Guard Howe
step
    .goto Redridge Mountains,72.82,86.33
    >>Kill |cRXP_ENEMY_Incinerator Gar'im|r (elite, bring help). Loot |cRXP_LOOT_Broken Staff of Incinerator Gar'im|r (WANTED: Incinerator Gar'im)
    .complete 95999,1
    .mob Incinerator Gar'im
step
    .goto Redridge Mountains,79.40,46.83
    >>Click |cRXP_PICK_Old Lion Statue|r
    .accept 249 >>Accept Morganth
    .isQuestTurnedIn 248
step
    .goto Redridge Mountains,75.09,37.06
    >>Kill |cRXP_ENEMY_Lieutenant Fangore|r. Loot |cRXP_LOOT_Fangore's Paw|r (WANTED: Lieutenant Fangore)
    .complete 180,1
    .mob Lieutenant Fangore
step
    .goto Redridge Mountains,75.02,49.49
    >>Kill |cRXP_ENEMY_Morganth|r (elite, bring help). Loot |cRXP_LOOT_Pendant of Shadow|r (Morganth)
    *Morganth: keep it, you turn it in when you go to Theocritus in Elwynn Forest
    .complete 249,1
    .mob Morganth
    .isOnQuest 249
step
    .goto Redridge Mountains,64.52,55.79
    >>Kill |cRXP_ENEMY_Gath'Ilzogg|r (elite, bring help). Loot |cRXP_LOOT_Head of Gath'Ilzogg|r (WANTED: Gath'Ilzogg)
    >>Kill |cRXP_ENEMY_Tharil'zun|r (elite, bring help). Loot |cRXP_LOOT_Tharil'zun's Head|r (Tharil'zun)
    .complete 169,1
    .complete 19,1
    .mob Gath'Ilzogg
    .mob Tharil'zun
step
    .goto Redridge Mountains,28.41,48.97
    >>Talk to |cRXP_FRIENDLY_Marshal Marris|r
    .turnin 219 >>Turn in Missing In Action
    .turnin 19 >>Turn in Tharil'zun
    .target Marshal Marris
step
    .goto Redridge Mountains,25.88,47.27
    >>Talk to |cRXP_FRIENDLY_Verner Osgood|r
    .turnin 126 >>Turn in Howling in the Hills
    .target Verner Osgood
    .isOnQuest 126
step
    .goto Redridge Mountains,24.90,44.45
    >>Talk to |cRXP_FRIENDLY_Magistrate Solomon|r
    .turnin 169 >>Turn in WANTED: Gath'Ilzogg
    .turnin 180 >>Turn in WANTED: Lieutenant Fangore
    .turnin 95999 >>Turn in WANTED: Incinerator Gar'im
    .target Magistrate Solomon
step
    .goto Redridge Mountains,25.79,46.44,0
    >>|cRXP_WARN_The next quests are for level 28 and up. If you're lower, do another zone of your level first|r
    .xp 28
step
    .goto Redridge Mountains,25.79,46.44
    >>Talk to |cRXP_FRIENDLY_Dorin Songblade|r
    .turnin -95795,1 >>Turn in Fallen in the Fen if you have it
    .accept 95772 >>Accept Songblade Search
    .target Dorin Songblade
    *Songblade Search: keep it, you turn it in when you go to Daewyn Songblade in Excavation Site: Wetlands
    *Songblade Search: needed for quests in Excavation Site: Wetlands
]])

-- Source: guides/alliance/zones/17_33_Silverpine_Forest.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-20
<< Alliance
#name 17-33 Silverpine Forest (A)
#displayname 17-33 Silverpine Forest
#next 24-40 Hillsbrad Foothills (A)

step
    .goto Silverpine Forest,63.50,63.20,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *An Alarming Request: from Emissary Jacques in Hillsbrad Foothills
    +On my way
step
    .goto Silverpine Forest,43.40,41.20
    >>Click |cRXP_PICK_Arcane Secrets|r
    .accept 79096 >>Accept Ataeric: On Arcane Curiosities
step
    .goto Silverpine Forest,43.40,41.20
    >>Open |cRXP_PICK_Arcane Secrets|r. Loot |cRXP_LOOT_Ataeric: On Arcane Curiosities|r (Ataeric: On Arcane Curiosities)
    *Ataeric: On Arcane Curiosities: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 79096,1
step
    .goto Silverpine Forest,63.50,63.20
    >>Click |cRXP_PICK_Dalaran Digest|r
    .accept 78127 >>Accept The Dalaran Digest
step
    .goto Silverpine Forest,63.50,63.20
    >>Open |cRXP_PICK_Dalaran Digest|r. Loot |cRXP_LOOT_The Dalaran Digest, Vol. 23|r (The Dalaran Digest)
    *The Dalaran Digest: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 78127,1
step
    .goto Silverpine Forest,58.66,71.29,0
    >>|cRXP_WARN_The next quests are for level 20 and up. If you're lower, do another zone of your level first|r
    .xp 20
step
    .goto Silverpine Forest,58.66,71.29
    >>Kill |cRXP_ENEMY_Ravenclaw Guardian|r or |cRXP_ENEMY_Ravenclaw Drudger|r until you get |cRXP_LOOT_Note Scrap|r, then use it to start the quest
    .mob Ravenclaw Guardian
    .mob Ravenclaw Drudger
    .collect 271343,1,95884
    .use 271343
    .accept 95884 >>Accept The Offering Stone
step
    .goto Silverpine Forest,58.12,69.77,0
    >>You already carry |cRXP_LOOT_Note Scrap|r (The Offering Stone)
    .complete 95884,1
step
    .goto Silverpine Forest,58.12,69.77
    >>Click |cRXP_PICK_Offering Stone|r
    .turnin 95884 >>Turn in The Offering Stone
    .accept 95883 >>Accept The Tortured Soul
step
    .goto Silverpine Forest,58.66,71.29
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
step
    .goto Silverpine Forest,68.62,45.13,0
    >>|cRXP_WARN_The next quests are for level 30 and up. If you're lower, do another zone of your level first|r
    .xp 30
step
    .goto Silverpine Forest,68.62,45.13
    >>Talk to |cRXP_FRIENDLY_Image of Archmage Modera|r
    .turnin -92432,1 >>Turn in An Alarming Request if you have it
    .target Image of Archmage Modera
    .isOnQuest 92432
step
    .goto Silverpine Forest,68.62,45.13
    >>Talk to |cRXP_FRIENDLY_Image of Archmage Modera|r
    .accept 92457 >>Accept Starving Arcane
    .target Image of Archmage Modera
    *Starving Arcane: done inside City of Dalaran. Pick it up now, finish it with a group
    *Only if you have done An Alarming Request (92432, starts in Hillsbrad Foothills)
    .isQuestTurnedIn 92432
step
    .goto Silverpine Forest,68.62,45.13
    >>Talk to |cRXP_FRIENDLY_Image of Archmage Modera|r
    .accept 92458 >>Accept Heart of Disruption
    .target Image of Archmage Modera
    *Heart of Disruption: done inside City of Dalaran. Pick it up now, finish it with a group
    *Only if you have done An Alarming Request (92432, starts in Hillsbrad Foothills)
    .isQuestTurnedIn 92432
step
    .goto Silverpine Forest,68.62,45.13
    >>Talk to |cRXP_FRIENDLY_Image of Archmage Modera|r
    .accept 92459 >>Accept Friend of the Kirin Tor
    .target Image of Archmage Modera
    *Friend of the Kirin Tor: keep it, you turn it in when you go to Archmage Celindra in Alterac Mountains
    .isQuestTurnedIn 92458
]])

-- Source: guides/alliance/zones/17_35_Duskwood.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-20
<< Alliance
#name 17-35 Duskwood (A)
#displayname 17-35 Duskwood
#next 29-50 Stranglethorn Vale (A)

step
    .goto Duskwood,18.38,56.37,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *A Noble Brew: level 27, from Zardeth of the Black Claw in Stormwind City
    *Messenger to Darkshire: from Magistrate Solomon in Redridge Mountains
    *The Legend of Stalvan: from Old Footlocker in Westfall
    *The Legend of Stalvan: from Marshal Haggard in Elwynn Forest
    *Armed and Ready: from Grimand Elmore in Stormwind City
    *The Caravan Road: from Caravaneer Ruzzgot in Stranglethorn Vale
    *The Missing Diplomat: from Elling Trias in Stormwind City
    +On my way
step
    .goto Duskwood,75.34,48.75
    >>Talk to |cRXP_FRIENDLY_Elaine Carevin|r
    .accept 163 >>Accept Raven Hill
    .target Elaine Carevin
step
    .goto Duskwood,45.12,67.03
    >>Talk to |cRXP_FRIENDLY_Watcher Dodds|r
    .accept 245 >>Accept Eight-Legged Menaces
    .target Watcher Dodds
step
    .goto Duskwood,18.38,56.37
    >>Talk to |cRXP_FRIENDLY_Jitters|r
    .turnin 163 >>Turn in Raven Hill
    .accept 5 >>Accept Jitters' Growling Gut
    .target Jitters
step
    .goto Duskwood,10.76,46.63
    >>Kill |cRXP_ENEMY_Pygmy Venom Web Spider|r (Eight-Legged Menaces)
    .complete 245,1
    .mob Pygmy Venom Web Spider
step
    .goto Duskwood,7.71,33.20
    >>Talk to |cRXP_FRIENDLY_Lars|r
    .accept 226 >>Accept Wolves at Our Heels (level 19)
    .target Lars
step
    .goto Duskwood,16.14,29.69
    >>Kill |cRXP_ENEMY_Rabid Dire Wolf|r (Wolves at Our Heels)
    .complete 226,2
    .mob Rabid Dire Wolf
step
    .goto Duskwood,16.70,28.40
    >>Click |cRXP_PICK_Spellbook|r
    .accept 78147 >>Accept Crimes Against Anatomy
step
    .goto Duskwood,16.70,28.40
    >>Open |cRXP_PICK_Spellbook|r. Loot |cRXP_LOOT_Crimes Against Anatomy|r (Crimes Against Anatomy)
    *Crimes Against Anatomy: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 78147,1
step
    .goto Duskwood,31.55,24.37
    >>Kill |cRXP_ENEMY_Starving Dire Wolf|r (Wolves at Our Heels)
    .complete 226,1
    .mob Starving Dire Wolf
step
    .goto Duskwood,73.75,43.48
    >>Talk to |cRXP_FRIENDLY_Chef Grual|r
    .turnin 5 >>Turn in Jitters' Growling Gut
    .accept 93 >>Accept Dusky Crab Cakes
    .target Chef Grual
step
    .goto Duskwood,66.70,20.77
    >>Kill |cRXP_ENEMY_Green Recluse|r, |cRXP_ENEMY_Venom Web Spider|r or |cRXP_ENEMY_Pygmy Venom Web Spider|r. Loot |cRXP_LOOT_Gooey Spider Leg|r (Dusky Crab Cakes)
    .complete 93,1
    .mob Green Recluse
    .mob Venom Web Spider
    .mob Pygmy Venom Web Spider
step
    .goto Duskwood,73.75,43.48
    >>Talk to |cRXP_FRIENDLY_Chef Grual|r
    .turnin 93 >>Turn in Dusky Crab Cakes
    .accept 240 >>Accept Return to Jitters
    .target Chef Grual
step
    .goto Duskwood,71.93,46.42
    >>Talk to |cRXP_FRIENDLY_Lord Ello Ebonlocke|r
    .turnin -145,1 >>Turn in Messenger to Darkshire if you have it
    .target Lord Ello Ebonlocke
    .isOnQuest 145
step
    .goto Duskwood,71.93,46.42
    >>Talk to |cRXP_FRIENDLY_Lord Ello Ebonlocke|r
    .accept 146 >>Accept Messenger to Darkshire (level 18)
    .target Lord Ello Ebonlocke
    *Messenger to Darkshire: keep it, you turn it in when you go to Magistrate Solomon in Redridge Mountains
    *Only if you have done Messenger to Darkshire (145, starts in Redridge Mountains)
    .isQuestTurnedIn 145
step
    .goto Duskwood,45.12,67.03
    >>Talk to |cRXP_FRIENDLY_Watcher Dodds|r
    .turnin 245 >>Turn in Eight-Legged Menaces
    .target Watcher Dodds
step
    .goto Duskwood,18.38,56.37
    >>Talk to |cRXP_FRIENDLY_Jitters|r
    .turnin 240 >>Turn in Return to Jitters
    .target Jitters
step
    .goto Duskwood,7.71,33.20
    >>Talk to |cRXP_FRIENDLY_Lars|r
    .turnin 226 >>Turn in Wolves at Our Heels
    .target Lars
step
    .goto Duskwood,19.67,37.19,0
    >>|cRXP_WARN_The next quests are for level 20 and up. If you're lower, do another zone of your level first|r
    .xp 20
step
    .goto Duskwood,19.67,37.19
    >>Kill |cRXP_ENEMY_Lost Knight|r until you get |cRXP_LOOT_Grant's Shield|r, then use it to start the quest
    .mob Lost Knight
    .collect 281147,1,79362
    .use 281147
    .accept 79362 >>Accept Grant's Shield
step
    .goto Duskwood,22.39,43.04
    >>Kill |cRXP_ENEMY_Skeletal Horror|r, |cRXP_ENEMY_Skeletal Fiend|r or |cRXP_ENEMY_Skeletal Healer|r. Loot |cRXP_LOOT_Grant's Mace|r (Grant's Shield)
    .complete 79362,1
    .mob Skeletal Horror
    .mob Skeletal Fiend
    .mob Skeletal Healer
step
    .goto Duskwood,30.44,48.85
    >>Kill |cRXP_ENEMY_Lost Stalker|r until you get |cRXP_LOOT_Ira's Dagger|r, then use it to start the quest
    .mob Lost Stalker
    .collect 281143,1,96137
    .use 281143
    .accept 96137 >>Accept Ira's Dagger
step
    .goto Duskwood,71.92,47.79
    >>Talk to |cRXP_FRIENDLY_Councilman Millstipe|r
    .accept 377 >>Accept Crime and Punishment (level 22)
    .target Councilman Millstipe
    *Crime and Punishment: done inside The Stockade. Pick it up now, finish it with a group
step
    .goto Duskwood,72.62,47.62
    >>Talk to |cRXP_FRIENDLY_Sirra Von'Indi|r
    .turnin 79362 >>Turn in Grant's Shield
    .accept 96139 >>Accept The Valor Family
    .target Sirra Von'Indi
step
    .goto Duskwood,73.54,46.82
    >>Talk to |cRXP_FRIENDLY_Commander Althea Ebonlocke|r
    .accept 56 >>Accept The Night Watch
    .target Commander Althea Ebonlocke
step
    .goto Duskwood,75.79,45.32
    >>Talk to |cRXP_FRIENDLY_Madame Eva|r
    .accept 101 >>Accept The Totem of Infliction
    .target Madame Eva
step
    .goto Duskwood,79.80,48.02
    >>Talk to |cRXP_FRIENDLY_Viktori Prism'Antras|r
    .accept 174 >>Accept Look to the Stars
    .target Viktori Prism'Antras
step
    .goto Duskwood,77.99,48.33
    >>Buy |cRXP_LOOT_Bronze Tube|r from |cRXP_FRIENDLY_Herble Baubbletump|r (Look to the Stars)
    .complete 174,1
    .target Herble Baubbletump
step
    .goto Duskwood,79.80,48.02
    >>Talk to |cRXP_FRIENDLY_Viktori Prism'Antras|r
    .turnin 174 >>Turn in Look to the Stars
    .accept 175 >>Accept Look to the Stars
    .target Viktori Prism'Antras
step
    .goto Duskwood,81.99,59.09
    >>Talk to |cRXP_FRIENDLY_Blind Mary|r
    .turnin 175 >>Turn in Look to the Stars
    .accept 177 >>Accept Look to the Stars
    .target Blind Mary
step
    .goto Duskwood,80.90,71.96
    >>Kill |cRXP_ENEMY_Insane Ghoul|r. Loot |cRXP_LOOT_Mary's Looking Glass|r (Look to the Stars)
    >>Kill |cRXP_ENEMY_Skeletal Mage|r (The Night Watch)
    >>Kill |cRXP_ENEMY_Skeletal Warrior|r (The Night Watch)
    .complete 177,1
    .complete 56,2
    .complete 56,1
    .mob Insane Ghoul
    .mob Skeletal Mage
    .mob Skeletal Warrior
step
    .goto Duskwood,75.34,48.75
    >>Talk to |cRXP_FRIENDLY_Elaine Carevin|r
    .accept 164 >>Accept Deliveries to Sven
    .accept 165 >>Accept The Hermit
    .target Elaine Carevin
step
    .goto Duskwood,73.54,46.82
    >>Talk to |cRXP_FRIENDLY_Commander Althea Ebonlocke|r
    .turnin 56 >>Turn in The Night Watch
    .accept 57 >>Accept The Night Watch
    .target Commander Althea Ebonlocke
step
    .goto Duskwood,67.34,31.79
    >>Kill |cRXP_ENEMY_Black Ravager|r (Ira's Dagger)
    .complete 96137,2
    .mob Black Ravager
step
    .goto Duskwood,28.11,31.46
    >>Talk to |cRXP_FRIENDLY_Abercrombie|r
    .turnin 165 >>Turn in The Hermit
    .accept 148 >>Accept Supplies from Darkshire
    .target Abercrombie
step
    .goto Duskwood,23.71,34.07
    >>Kill |cRXP_ENEMY_Plague Spreader|r, |cRXP_ENEMY_Brain Eater|r or |cRXP_ENEMY_Bone Chewer|r. Loot |cRXP_LOOT_Ghoul Fang|r (The Totem of Infliction)
    .complete 101,1
    .mob Plague Spreader
    .mob Brain Eater
    .mob Bone Chewer
step
    .goto Duskwood,22.39,43.04
    >>Kill |cRXP_ENEMY_Skeletal Fiend|r (The Night Watch)
    >>Kill |cRXP_ENEMY_Skeletal Warder|r, |cRXP_ENEMY_Skeletal Raider|r or |cRXP_ENEMY_Skeletal Healer|r. Loot |cRXP_LOOT_Skeleton Finger|r (The Totem of Infliction)
    .complete 57,1
    .complete 101,3
    .mob Skeletal Fiend
    .mob Skeletal Warder
    .mob Skeletal Raider
    .mob Skeletal Healer
step
    .goto Duskwood,7.78,34.07
    >>Talk to |cRXP_FRIENDLY_Sven Yorgen|r
    .turnin 164 >>Turn in Deliveries to Sven
    .accept 95 >>Accept Sven's Revenge
    .target Sven Yorgen
step
    .goto Duskwood,17.65,47.14
    >>Kill |cRXP_ENEMY_Skeletal Horror|r (The Night Watch)
    .complete 57,2
    .mob Skeletal Horror
step
    .goto Duskwood,21.14,55.62
    >>Open |cRXP_PICK_Memory of Valor|r. Loot |cRXP_LOOT_Raven Hill Tome|r (The Valor Family)
    .complete 96139,1
step
    .goto Duskwood,32.82,51.72
    >>Kill |cRXP_ENEMY_Black Widow Hatchling|r. Loot |cRXP_LOOT_Vial of Spider Venom|r (The Totem of Infliction)
    .complete 101,2
    .mob Black Widow Hatchling
step
    .goto Duskwood,49.97,69.14
    >>Kill |cRXP_ENEMY_Young Black Ravager|r (Ira's Dagger)
    .complete 96137,1
    .mob Young Black Ravager
step
    .goto Duskwood,49.85,77.71
    >>Click |cRXP_PICK_Mound of loose dirt|r
    .turnin 95 >>Turn in Sven's Revenge
    .accept 230 >>Accept Sven's Camp
step
    .goto Duskwood,72.62,47.62
    >>Talk to |cRXP_FRIENDLY_Sirra Von'Indi|r
    .turnin 96137 >>Turn in Ira's Dagger
    .turnin 96139 >>Turn in The Valor Family
    .target Sirra Von'Indi
step
    .goto Duskwood,73.54,46.82
    >>Talk to |cRXP_FRIENDLY_Commander Althea Ebonlocke|r
    .turnin 57 >>Turn in The Night Watch
    .target Commander Althea Ebonlocke
step
    .goto Duskwood,75.79,45.32
    >>Talk to |cRXP_FRIENDLY_Madame Eva|r
    .turnin 101 >>Turn in The Totem of Infliction
    .turnin 148 >>Turn in Supplies from Darkshire
    .accept 149 >>Accept Ghost Hair Thread
    .target Madame Eva
step
    .goto Duskwood,79.80,48.02
    >>Talk to |cRXP_FRIENDLY_Viktori Prism'Antras|r
    .turnin 177 >>Turn in Look to the Stars
    .target Viktori Prism'Antras
step
    .goto Duskwood,81.99,59.09
    >>Talk to |cRXP_FRIENDLY_Blind Mary|r
    .turnin 149 >>Turn in Ghost Hair Thread
    .accept 154 >>Accept Return the Comb
    .target Blind Mary
step
    .goto Duskwood,75.79,45.32
    >>Talk to |cRXP_FRIENDLY_Madame Eva|r
    .turnin 154 >>Turn in Return the Comb
    .accept 157 >>Accept Deliver the Thread
    .target Madame Eva
step
    .goto Duskwood,28.11,31.46
    >>Talk to |cRXP_FRIENDLY_Abercrombie|r
    .turnin 157 >>Turn in Deliver the Thread
    .accept 158 >>Accept Zombie Juice
    .target Abercrombie
step
    .goto Duskwood,23.22,32.79
    >>Kill |cRXP_ENEMY_Plague Spreader|r, |cRXP_ENEMY_Brain Eater|r or |cRXP_ENEMY_Bone Chewer|r until you get |cRXP_LOOT_An Old History Book|r, then use it to start the quest
    .mob Plague Spreader
    .mob Brain Eater
    .mob Bone Chewer
    .collect 2794,1,337
    .use 2794
    .accept 337 >>Accept An Old History Book
    *An Old History Book: keep it, you turn it in when you go to Milton Sheaf in Stormwind City
step
    .goto Duskwood,7.78,34.07
    >>Talk to |cRXP_FRIENDLY_Sven Yorgen|r
    .turnin 230 >>Turn in Sven's Camp
    .accept 262 >>Accept The Shadowy Figure
    .target Sven Yorgen
step
    .goto Duskwood,75.79,45.32
    >>Talk to |cRXP_FRIENDLY_Madame Eva|r
    .turnin 262 >>Turn in The Shadowy Figure
    .accept 265 >>Accept The Shadowy Search Continues
    .target Madame Eva
step
    .goto Duskwood,72.54,46.87
    >>Talk to |cRXP_FRIENDLY_Clerk Daltry|r
    .turnin 265 >>Turn in The Shadowy Search Continues
    .accept 266 >>Accept Inquire at the Inn
    .target Clerk Daltry
step
    .goto Duskwood,73.78,44.49
    >>Talk to |cRXP_FRIENDLY_Tavernkeep Smitts|r
    .turnin 158 >>Turn in Zombie Juice
    .turnin 266 >>Turn in Inquire at the Inn
    .accept 156 >>Accept Gather Rot Blossoms
    .accept 453 >>Accept Finding the Shadowy Figure
    .target Tavernkeep Smitts
step
    .goto Duskwood,18.38,56.37
    >>Talk to |cRXP_FRIENDLY_Jitters|r
    .turnin 453 >>Turn in Finding the Shadowy Figure
    .accept 268 >>Accept Return to Sven
    .target Jitters
step
    .goto Duskwood,7.78,34.07
    >>Talk to |cRXP_FRIENDLY_Sven Yorgen|r
    .turnin 268 >>Turn in Return to Sven
    .target Sven Yorgen
step
    .goto Duskwood,22.39,43.04
    >>Kill |cRXP_ENEMY_Skeletal Horror|r or |cRXP_ENEMY_Skeletal Fiend|r. Loot |cRXP_LOOT_Rot Blossom|r (Gather Rot Blossoms)
    .complete 156,1
    .mob Skeletal Horror
    .mob Skeletal Fiend
step
    .goto Duskwood,73.78,44.49
    >>Talk to |cRXP_FRIENDLY_Tavernkeep Smitts|r
    .turnin 156 >>Turn in Gather Rot Blossoms
    .accept 159 >>Accept Juice Delivery
    .target Tavernkeep Smitts
step
    .goto Duskwood,28.11,31.46
    >>Talk to |cRXP_FRIENDLY_Abercrombie|r
    .turnin 159 >>Turn in Juice Delivery
    .target Abercrombie
step
    .goto Duskwood,28.11,31.46,0
    >>|cRXP_WARN_The next quests are for level 24 and up. If you're lower, do another zone of your level first|r
    .xp 24
step
    .goto Duskwood,28.11,31.46
    >>Talk to |cRXP_FRIENDLY_Abercrombie|r
    .accept 133 >>Accept Ghoulish Effigy
    .target Abercrombie
step
    .goto Duskwood,23.71,34.07
    >>Kill |cRXP_ENEMY_Plague Spreader|r, |cRXP_ENEMY_Brain Eater|r or |cRXP_ENEMY_Bone Chewer|r. Loot |cRXP_LOOT_Ghoul Rib|r (Ghoulish Effigy)
    .complete 133,1
    .mob Plague Spreader
    .mob Brain Eater
    .mob Bone Chewer
step
    .goto Duskwood,28.11,31.46
    >>Talk to |cRXP_FRIENDLY_Abercrombie|r
    .turnin 133 >>Turn in Ghoulish Effigy
    .accept 134 >>Accept Ogre Thieves
    .target Abercrombie
step
    .goto Duskwood,7.78,34.07
    >>Talk to |cRXP_FRIENDLY_Sven Yorgen|r
    .accept 323 >>Accept Proving Your Worth
    .target Sven Yorgen
step
    .goto Duskwood,15.96,34.65
    >>Kill |cRXP_ENEMY_Skeletal Warder|r (Proving Your Worth)
    >>Kill |cRXP_ENEMY_Skeletal Raider|r (Proving Your Worth)
    >>Kill |cRXP_ENEMY_Skeletal Healer|r (Proving Your Worth)
    .complete 323,3
    .complete 323,1
    .complete 323,2
    .mob Skeletal Warder
    .mob Skeletal Raider
    .mob Skeletal Healer
step
    .goto Duskwood,7.78,34.07
    >>Talk to |cRXP_FRIENDLY_Sven Yorgen|r
    .turnin 323 >>Turn in Proving Your Worth
    .accept 269 >>Accept Seeking Wisdom
    .target Sven Yorgen
    *Seeking Wisdom: keep it, you turn it in when you go to Bishop Farthing in Stormwind City
step
    .goto Duskwood,21.52,67.75
    >>Kill |cRXP_ENEMY_Lost Defender|r until you get |cRXP_LOOT_Silvia's Sword|r, then use it to start the quest
    .mob Lost Defender
    .collect 281145,1,79363
    .use 281145
    .accept 79363 >>Accept Silvia's Sword
step
    .goto Duskwood,21.81,71.94
    >>Kill |cRXP_ENEMY_Defias Night Blade|r (Silvia's Sword)
    >>Kill |cRXP_ENEMY_Defias Enchanter|r (Silvia's Sword)
    .complete 79363,1
    .complete 79363,2
    .mob Defias Night Blade
    .mob Defias Enchanter
step
    .goto Duskwood,33.42,76.35
    >>Open |cRXP_PICK_Abercrombie's Crate|r. Loot |cRXP_LOOT_Abercrombie's Crate|r (Ogre Thieves)
    .complete 134,1
step
    .goto Duskwood,41.61,68.88
    >>Kill |cRXP_ENEMY_Lost Watcher|r until you get |cRXP_LOOT_Merrick's Bow|r, then use it to start the quest
    .mob Lost Watcher
    .collect 281142,1,96138
    .use 281142
    .accept 96138 >>Accept Merrick's Bow
step
    .goto Duskwood,36.57,72.44
    >>Kill |cRXP_ENEMY_Splinter Fist Taskmaster|r (Merrick's Bow)
    >>Kill |cRXP_ENEMY_Splinter Fist Warrior|r (Merrick's Bow)
    .complete 96138,2
    .complete 96138,1
    .mob Splinter Fist Taskmaster
    .mob Splinter Fist Warrior
step
    .goto Duskwood,28.11,31.46
    >>Talk to |cRXP_FRIENDLY_Abercrombie|r
    .turnin 134 >>Turn in Ogre Thieves
    .accept 160 >>Accept Note to the Mayor
    .target Abercrombie
step
    .goto Duskwood,71.93,46.42
    >>Talk to |cRXP_FRIENDLY_Lord Ello Ebonlocke|r
    .turnin 160 >>Turn in Note to the Mayor
    .accept 251 >>Accept Translate Abercrombie's Note
    .target Lord Ello Ebonlocke
step
    .goto Duskwood,72.54,46.87
    >>Talk to |cRXP_FRIENDLY_Clerk Daltry|r
    .turnin -68,1 >>Turn in The Legend of Stalvan if you have it
    .target Clerk Daltry
    .isOnQuest 68
step
    .goto Duskwood,72.54,46.87
    >>Talk to |cRXP_FRIENDLY_Clerk Daltry|r
    .accept 69 >>Accept The Legend of Stalvan
    .target Clerk Daltry
    *The Legend of Stalvan: keep it, you turn it in when you go to Innkeeper Farley in Elwynn Forest
    *Only if you have done The Legend of Stalvan (68, starts in Westfall)
    .isQuestTurnedIn 68
step
    .goto Duskwood,72.54,46.87
    >>Talk to |cRXP_FRIENDLY_Clerk Daltry|r
    .turnin -1041,1 >>Turn in The Caravan Road if you have it
    .target Clerk Daltry
    .isOnQuest 1041
step
    .goto Duskwood,72.54,46.87
    >>Talk to |cRXP_FRIENDLY_Clerk Daltry|r
    .accept 1042 >>Accept The Carevin Family (level 25)
    .target Clerk Daltry
    *Only if you have done The Caravan Road (1041, starts in Stranglethorn Vale)
    .isQuestTurnedIn 1041
step
    .goto Duskwood,72.62,47.62
    >>Talk to |cRXP_FRIENDLY_Sirra Von'Indi|r
    .turnin 251 >>Turn in Translate Abercrombie's Note
    .turnin 79363 >>Turn in Silvia's Sword
    .turnin 96138 >>Turn in Merrick's Bow
    .accept 401 >>Accept Wait for Sirra to Finish
    .turnin 401 >>Turn in Wait for Sirra to Finish
    .accept 252 >>Accept Translation to Ello
    .target Sirra Von'Indi
step
    .goto Duskwood,73.78,44.49
    >>Talk to |cRXP_FRIENDLY_Tavernkeep Smitts|r
    .turnin -78,1 >>Turn in The Legend of Stalvan if you have it
    .target Tavernkeep Smitts
    .isOnQuest 78
step
    .goto Duskwood,73.78,44.49
    >>Talk to |cRXP_FRIENDLY_Tavernkeep Smitts|r
    .accept 79 >>Accept The Legend of Stalvan
    .target Tavernkeep Smitts
    *Only if you have done The Legend of Stalvan (78, starts in Elwynn Forest)
    .isQuestTurnedIn 78
step
    .goto Duskwood,75.79,45.32
    >>Talk to |cRXP_FRIENDLY_Madame Eva|r
    .accept 66 >>Accept The Legend of Stalvan
    .target Madame Eva
step
    .goto Duskwood,78.35,35.95
    >>Open |cRXP_PICK_Tear of Tilloa|r. Loot |cRXP_LOOT_Tear of Tilloa|r (A Noble Brew)
    *A Noble Brew: keep it, you turn it in when you go to Zardeth of the Black Claw in Stormwind City
    .complete 335,1
    .isOnQuest 335
step
    .goto Duskwood,79.80,48.02
    >>Talk to |cRXP_FRIENDLY_Viktori Prism'Antras|r
    .accept 181 >>Accept Look to the Stars
    .target Viktori Prism'Antras
step
    .goto Duskwood,75.75,47.57
    >>Talk to |cRXP_FRIENDLY_Calor|r
    .accept 173 >>Accept Worgen in the Woods
    .target Calor
step
    .goto Duskwood,75.32,49.02
    >>Talk to |cRXP_FRIENDLY_Jonathan Carevin|r
    .turnin 1042 >>Turn in The Carevin Family
    .target Jonathan Carevin
    .isOnQuest 1042
step
    .goto Duskwood,75.32,49.02
    >>Talk to |cRXP_FRIENDLY_Jonathan Carevin|r
    .accept 1043 >>Accept The Scythe of Elune (level 25)
    .target Jonathan Carevin
    .isQuestTurnedIn 1042
step
    .goto Duskwood,73.53,79.14
    >>Go to |cRXP_PICK_Mound of Dirt|r and do what the quest asks (The Scythe of Elune)
    .complete 1043,1
    .isOnQuest 1043
step
    .goto Duskwood,63.30,70.26
    >>Kill |cRXP_ENEMY_Nightbane Shadow Weaver|r (Worgen in the Woods)
    .complete 173,1
    .mob Nightbane Shadow Weaver
step
    .goto Duskwood,75.32,49.02
    >>Talk to |cRXP_FRIENDLY_Jonathan Carevin|r
    .turnin 1043 >>Turn in The Scythe of Elune
    .target Jonathan Carevin
    .isOnQuest 1043
step
    .goto Duskwood,75.32,49.02
    >>Talk to |cRXP_FRIENDLY_Jonathan Carevin|r
    .accept 1044 >>Accept Answered Questions (level 25)
    .target Jonathan Carevin
    *Answered Questions: keep it, you turn it in when you go to Thyn'tel Bladeweaver in Darnassus
    .isQuestTurnedIn 1043
step
    .goto Duskwood,75.75,47.57
    >>Talk to |cRXP_FRIENDLY_Calor|r
    .turnin 173 >>Turn in Worgen in the Woods
    .accept 221 >>Accept Worgen in the Woods
    .target Calor
step
    .goto Duskwood,73.54,46.82
    >>Talk to |cRXP_FRIENDLY_Commander Althea Ebonlocke|r
    .accept 58 >>Accept The Night Watch
    .target Commander Althea Ebonlocke
step
    .goto Duskwood,73.54,46.82
    >>Talk to |cRXP_FRIENDLY_Commander Althea Ebonlocke|r
    .turnin 79 >>Turn in The Legend of Stalvan
    .target Commander Althea Ebonlocke
    .isOnQuest 79
step
    .goto Duskwood,73.54,46.82
    >>Talk to |cRXP_FRIENDLY_Commander Althea Ebonlocke|r
    .accept 80 >>Accept The Legend of Stalvan
    .target Commander Althea Ebonlocke
    .isQuestTurnedIn 79
step
    .goto Duskwood,72.54,46.87
    >>Talk to |cRXP_FRIENDLY_Clerk Daltry|r
    .turnin 80 >>Turn in The Legend of Stalvan
    .target Clerk Daltry
    .isOnQuest 80
step
    .goto Duskwood,72.54,46.87
    >>Talk to |cRXP_FRIENDLY_Clerk Daltry|r
    .accept 97 >>Accept The Legend of Stalvan
    .target Clerk Daltry
    .isQuestTurnedIn 80
step
    .goto Duskwood,72.54,46.87
    >>Talk to |cRXP_FRIENDLY_Clerk Daltry|r
    .turnin 66 >>Turn in The Legend of Stalvan
    .accept 67 >>Accept The Legend of Stalvan
    .target Clerk Daltry
    *The Legend of Stalvan: keep it, you turn it in when you go to Old Footlocker in Westfall
step
    .goto Duskwood,71.93,46.42
    >>Talk to |cRXP_FRIENDLY_Lord Ello Ebonlocke|r
    .turnin 252 >>Turn in Translation to Ello
    .accept 253 >>Accept Bride of the Embalmer
    .target Lord Ello Ebonlocke
step
    .goto Duskwood,63.98,49.83
    >>Kill |cRXP_ENEMY_Nightbane Dark Runner|r (Worgen in the Woods)
    .complete 221,1
    .mob Nightbane Dark Runner
step
    .goto Duskwood,38.00,80.00
    >>Kill |cRXP_ENEMY_Zzarc' Vul|r. Loot |cRXP_LOOT_Ogre's Monocle|r (Look to the Stars)
    .complete 181,1
    .mob Zzarc' Vul
step
    .goto Duskwood,23.71,34.07
    >>Kill |cRXP_ENEMY_Plague Spreader|r (The Night Watch)
    .complete 58,1
    .mob Plague Spreader
step
    .goto Duskwood,28.82,30.91
    >>Kill |cRXP_ENEMY_Eliza|r (elite, bring help). Loot |cRXP_LOOT_The Embalmer's Heart|r (Bride of the Embalmer)
    .complete 253,1
    .mob Eliza
step
    .goto Duskwood,71.93,46.42
    >>Talk to |cRXP_FRIENDLY_Lord Ello Ebonlocke|r
    .turnin 253 >>Turn in Bride of the Embalmer
    .target Lord Ello Ebonlocke
step
    .goto Duskwood,73.54,46.82
    >>Talk to |cRXP_FRIENDLY_Commander Althea Ebonlocke|r
    .turnin 97 >>Turn in The Legend of Stalvan
    .target Commander Althea Ebonlocke
    .isOnQuest 97
step
    .goto Duskwood,73.54,46.82
    >>Talk to |cRXP_FRIENDLY_Commander Althea Ebonlocke|r
    .turnin 58 >>Turn in The Night Watch
    .target Commander Althea Ebonlocke
step
    .goto Duskwood,79.80,48.02
    >>Talk to |cRXP_FRIENDLY_Viktori Prism'Antras|r
    .turnin 181 >>Turn in Look to the Stars
    .target Viktori Prism'Antras
step
    .goto Duskwood,75.75,47.57
    >>Talk to |cRXP_FRIENDLY_Calor|r
    .turnin 221 >>Turn in Worgen in the Woods
    .target Calor
step
    .goto Duskwood,75.75,47.57,0
    >>|cRXP_WARN_The next quests are for level 28 and up. If you're lower, do another zone of your level first|r
    .xp 28
step
    .goto Duskwood,75.75,47.57
    >>Talk to |cRXP_FRIENDLY_Calor|r
    .accept 222 >>Accept Worgen in the Woods
    .target Calor
step
    .goto Duskwood,74.83,44.22
    >>Talk to |cRXP_FRIENDLY_Watcher Backus|r
    .turnin -1243,1 >>Turn in The Missing Diplomat if you have it
    .target Watcher Backus
    .isOnQuest 1243
step
    .goto Duskwood,74.83,44.22
    >>Talk to |cRXP_FRIENDLY_Watcher Backus|r
    .accept 1244 >>Accept The Missing Diplomat
    .target Watcher Backus
    *Only if you have done The Missing Diplomat (1243, starts in Stormwind City)
    .isQuestTurnedIn 1243
step
    .goto Duskwood,23.92,72.07
    >>Open |cRXP_PICK_Defias Strongbox|r. Loot |cRXP_LOOT_Defias Docket|r (The Missing Diplomat)
    .complete 1244,1
    .isOnQuest 1244
step
    .goto Duskwood,62.33,82.20
    >>Kill |cRXP_ENEMY_Nightbane Tainted One|r (Worgen in the Woods)
    .complete 222,2
    .mob Nightbane Tainted One
step
    .goto Duskwood,72.32,70.19
    >>Kill |cRXP_ENEMY_Nightbane Vile Fang|r (Worgen in the Woods)
    .complete 222,1
    .mob Nightbane Vile Fang
step
    .goto Duskwood,75.75,47.57
    >>Talk to |cRXP_FRIENDLY_Calor|r
    .turnin 222 >>Turn in Worgen in the Woods
    .accept 223 >>Accept Worgen in the Woods
    .target Calor
step
    .goto Duskwood,75.32,49.02
    >>Talk to |cRXP_FRIENDLY_Jonathan Carevin|r
    .turnin 223 >>Turn in Worgen in the Woods
    .target Jonathan Carevin
step
    .goto Duskwood,74.83,44.22
    >>Talk to |cRXP_FRIENDLY_Watcher Backus|r
    .turnin 1244 >>Turn in The Missing Diplomat
    .target Watcher Backus
    .isOnQuest 1244
step
    .goto Duskwood,74.83,44.22
    >>Talk to |cRXP_FRIENDLY_Watcher Backus|r
    .accept 1245 >>Accept The Missing Diplomat
    .target Watcher Backus
    *The Missing Diplomat: keep it, you turn it in when you go to Elling Trias in Stormwind City
    .isQuestTurnedIn 1244
step
    .goto Duskwood,7.78,34.07
    >>Talk to |cRXP_FRIENDLY_Sven Yorgen|r
    .turnin -325,1 >>Turn in Armed and Ready if you have it
    .target Sven Yorgen
    .isOnQuest 325
step
    .goto Duskwood,7.78,34.07
    >>Talk to |cRXP_FRIENDLY_Sven Yorgen|r
    .accept 55 >>Accept Morbent Fel
    .target Sven Yorgen
    *Only if you have done Armed and Ready (325, starts in Stormwind City)
    .isQuestTurnedIn 325
step
    .goto Duskwood,16.90,33.40
    >>Kill |cRXP_ENEMY_Morbent Fel|r (elite, bring help). You need |cRXP_LOOT_Morbent's Bane|r for this, which the quest gives you (Morbent Fel)
    .complete 55,1
    .use 7297
    .mob Morbent Fel
    .isOnQuest 55
step
    .goto Duskwood,7.78,34.07
    >>Talk to |cRXP_FRIENDLY_Sven Yorgen|r
    .turnin 55 >>Turn in Morbent Fel
    .target Sven Yorgen
    .isOnQuest 55
step
    .goto Duskwood,17.73,29.08,0
    >>|cRXP_WARN_The next quests are for level 32 and up. If you're lower, do another zone of your level first|r
    .xp 32
step
    .goto Duskwood,17.73,29.08
    >>Click |cRXP_PICK_A Weathered Grave|r
    .accept 225 >>Accept The Weathered Grave
step
    .goto Duskwood,72.62,47.62
    >>Talk to |cRXP_FRIENDLY_Sirra Von'Indi|r
    .turnin 225 >>Turn in The Weathered Grave
    .accept 227 >>Accept Morgan Ladimore
    .target Sirra Von'Indi
step
    .goto Duskwood,73.54,46.82
    >>Talk to |cRXP_FRIENDLY_Commander Althea Ebonlocke|r
    .turnin 227 >>Turn in Morgan Ladimore
    .accept 228 >>Accept Mor'Ladim
    .target Commander Althea Ebonlocke
step
    .goto Duskwood,73.54,46.82
    >>Talk to |cRXP_FRIENDLY_Commander Althea Ebonlocke|r
    .accept 98 >>Accept The Legend of Stalvan
    .target Commander Althea Ebonlocke
    .isQuestTurnedIn 97
step
    .goto Duskwood,77.35,36.19
    >>Kill |cRXP_ENEMY_Stalvan Mistmantle|r. Loot |cRXP_LOOT_Mistmantle Family Ring|r (The Legend of Stalvan)
    .complete 98,1
    .mob Stalvan Mistmantle
    .isOnQuest 98
step
    .goto Duskwood,16.67,37.35
    >>Kill |cRXP_ENEMY_Mor'Ladim|r (elite, bring help). Loot |cRXP_LOOT_Mor'Ladim's Skull|r (Mor'Ladim)
    .complete 228,1
    .mob Mor'Ladim
step
    .goto Duskwood,73.54,46.82
    >>Talk to |cRXP_FRIENDLY_Commander Althea Ebonlocke|r
    .turnin 228 >>Turn in Mor'Ladim
    .accept 229 >>Accept The Daughter Who Lived
    .target Commander Althea Ebonlocke
step
    .goto Duskwood,74.02,47.82
    >>Talk to |cRXP_FRIENDLY_Watcher Ladimore|r
    .turnin 229 >>Turn in The Daughter Who Lived
    .accept 231 >>Accept A Daughter's Love
    .target Watcher Ladimore
step
    .goto Duskwood,75.79,45.32
    >>Talk to |cRXP_FRIENDLY_Madame Eva|r
    .turnin 98 >>Turn in The Legend of Stalvan
    .target Madame Eva
    .isOnQuest 98
step
    .goto Duskwood,17.73,29.08
    >>Click |cRXP_PICK_A Weathered Grave|r
    .turnin 231 >>Turn in A Daughter's Love
]])

-- Source: guides/alliance/zones/18_28_Stonetalon_Mountains.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-20
<< Alliance
#name 18-28 Stonetalon Mountains (A)
#displayname 18-28 Stonetalon Mountains
#next 24-40 Hillsbrad Foothills (A)

step
    .goto Stonetalon Mountains,37.10,8.10,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Retrieval for Mauren: level 23, from Collin Mauren in Stormwind City
    *Journey to Stonetalon Peak: from Faldreas Goeth'Shael in Ashenvale
    *On Guard in Stonetalon: from Sentinel Thenysil in Ashenvale
    *Ineptitude + Chemicals = Fun: from Lomac Gearstrip in Ironforge
    *Special Delivery for Gaxim: from Collin Mauren in Stormwind City
    *Ziz Fizziks: from Sputtervalve in The Barrens
    *Stepping Stones: from Nailed Plank in The Barrens
    *Further Instructions: from Sputtervalve in The Barrens
    +On my way
step
    .goto Stonetalon Mountains,74.40,85.70
    >>Click |cRXP_PICK_Scrolls|r
    .accept 78149 >>Accept Fury of the Land
step
    .goto Stonetalon Mountains,74.40,85.70
    >>Open |cRXP_PICK_Scrolls|r. Loot |cRXP_LOOT_Fury of the Land|r (Fury of the Land)
    *Fury of the Land: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 78149,1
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
    .goto Stonetalon Mountains,59.90,66.85
    >>Talk to |cRXP_FRIENDLY_Kaela Shadowspear|r
    .turnin -1070,1 >>Turn in On Guard in Stonetalon if you have it
    .target Kaela Shadowspear
    .isOnQuest 1070
step
    .goto Stonetalon Mountains,59.90,66.85
    >>Talk to |cRXP_FRIENDLY_Kaela Shadowspear|r
    .accept 1085 >>Accept On Guard in Stonetalon
    .target Kaela Shadowspear
    *Only if you have done On Guard in Stonetalon (1070, starts in Ashenvale)
    .isQuestTurnedIn 1070
step
    .goto Stonetalon Mountains,59.52,67.15
    >>Talk to |cRXP_FRIENDLY_Gaxim Rustfizzle|r
    .turnin 1085 >>Turn in On Guard in Stonetalon
    .target Gaxim Rustfizzle
    .isOnQuest 1085
step
    .goto Stonetalon Mountains,59.52,67.15
    >>Talk to |cRXP_FRIENDLY_Gaxim Rustfizzle|r
    .accept 1071 >>Accept A Gnome's Respite
    .target Gaxim Rustfizzle
    .isQuestTurnedIn 1085
step
    .goto Stonetalon Mountains,59.52,67.15
    >>Talk to |cRXP_FRIENDLY_Gaxim Rustfizzle|r
    .turnin -1074,1 >>Turn in Ineptitude + Chemicals = Fun if you have it
    .turnin -1077,1 >>Turn in Special Delivery for Gaxim if you have it
    .target Gaxim Rustfizzle
    .isOnQuest 1074,1077
step
    .goto Stonetalon Mountains,59.52,67.15
    >>Talk to |cRXP_FRIENDLY_Gaxim Rustfizzle|r
    .accept 1079 >>Accept Covert Ops - Alpha
    .target Gaxim Rustfizzle
    *Only if you have done Special Delivery for Gaxim (1077, starts in Stormwind City); Ineptitude + Chemicals = Fun (1074, starts in Ironforge)
    .isQuestTurnedIn 1077
    .isQuestTurnedIn 1074
step
    .goto Stonetalon Mountains,59.52,67.15
    >>Talk to |cRXP_FRIENDLY_Gaxim Rustfizzle|r
    .accept 1080 >>Accept Covert Ops - Beta
    .target Gaxim Rustfizzle
    *Only if you have done Special Delivery for Gaxim (1077, starts in Stormwind City); Ineptitude + Chemicals = Fun (1074, starts in Ironforge)
    .isQuestTurnedIn 1077
    .isQuestTurnedIn 1074
step
    .goto Stonetalon Mountains,58.99,62.60
    >>Talk to |cRXP_FRIENDLY_Ziz Fizziks|r
    .turnin 1092 >>Turn in Gerenzo's Orders
    .turnin -1483,1 >>Turn in Ziz Fizziks if you have it
    .accept 1093 >>Accept Super Reaper 6000
    .target Ziz Fizziks
step
    .goto Stonetalon Mountains,65.58,51.65
    >>Kill |cRXP_ENEMY_Venture Co. Operator|r. Loot |cRXP_LOOT_Super Reaper 6000 Blueprints|r (Super Reaper 6000)
    .complete 1093,1
    .mob Venture Co. Operator
step
    .goto Stonetalon Mountains,66.09,51.33
    >>Open |cRXP_PICK_Venture Co. Engineering Plans|r. Loot |cRXP_LOOT_Venture Co. Engineering Plans|r (Covert Ops - Alpha)
    .complete 1079,1
    .isOnQuest 1079
step
    .goto Stonetalon Mountains,66.84,51.26
    >>Kill |cRXP_ENEMY_Venture Co. Logger|r (A Gnome's Respite)
    .complete 1071,1
    .mob Venture Co. Logger
    .isOnQuest 1071
step
    .goto Stonetalon Mountains,68.11,55.31
    >>Kill |cRXP_ENEMY_Venture Co. Deforester|r (A Gnome's Respite)
    .complete 1071,2
    .mob Venture Co. Deforester
    .isOnQuest 1071
step
    .goto Stonetalon Mountains,74.46,59.30
    >>Open |cRXP_PICK_Venture Co. Documents|r. Loot |cRXP_LOOT_Venture Co. Letters|r (Covert Ops - Beta)
    .complete 1080,1
    .isOnQuest 1080
step
    .goto Stonetalon Mountains,58.99,62.60
    >>Talk to |cRXP_FRIENDLY_Ziz Fizziks|r
    .turnin 1093 >>Turn in Super Reaper 6000
    .accept 1094 >>Accept Further Instructions
    .target Ziz Fizziks
    *Further Instructions: keep it, you turn it in when you go to Sputtervalve in The Barrens
step
    .goto Stonetalon Mountains,59.52,67.15
    >>Talk to |cRXP_FRIENDLY_Gaxim Rustfizzle|r
    .turnin 1071 >>Turn in A Gnome's Respite
    .target Gaxim Rustfizzle
    .isOnQuest 1071
step
    .goto Stonetalon Mountains,59.52,67.15
    >>Talk to |cRXP_FRIENDLY_Gaxim Rustfizzle|r
    .accept 1072 >>Accept An Old Colleague
    .target Gaxim Rustfizzle
    *An Old Colleague: keep it, you turn it in when you go to Lomac Gearstrip in Ironforge
    .isQuestTurnedIn 1071
step
    .goto Stonetalon Mountains,59.52,67.15
    >>Talk to |cRXP_FRIENDLY_Gaxim Rustfizzle|r
    .accept 1075 >>Accept A Scroll from Mauren
    .target Gaxim Rustfizzle
    *A Scroll from Mauren: keep it, you turn it in when you go to Collin Mauren in Stormwind City
    .isQuestTurnedIn 1071
step
    .goto Stonetalon Mountains,59.52,67.15
    >>Talk to |cRXP_FRIENDLY_Gaxim Rustfizzle|r
    .turnin 1079 >>Turn in Covert Ops - Alpha
    .target Gaxim Rustfizzle
    .isOnQuest 1079
step
    .goto Stonetalon Mountains,59.52,67.15
    >>Talk to |cRXP_FRIENDLY_Gaxim Rustfizzle|r
    .turnin 1080 >>Turn in Covert Ops - Beta
    .target Gaxim Rustfizzle
    .isOnQuest 1080
step
    .goto Stonetalon Mountains,59.52,67.15
    >>Talk to |cRXP_FRIENDLY_Gaxim Rustfizzle|r
    .accept 1091 >>Accept Kaela's Update
    .target Gaxim Rustfizzle
    .isQuestTurnedIn 1079
step
    .goto Stonetalon Mountains,59.90,66.85
    >>Talk to |cRXP_FRIENDLY_Kaela Shadowspear|r
    .turnin 1091 >>Turn in Kaela's Update
    .target Kaela Shadowspear
    .isOnQuest 1091
step
    .goto Stonetalon Mountains,59.90,66.85,0
    >>|cRXP_WARN_The next quests are for level 21 and up. If you're lower, do another zone of your level first|r
    .xp 21
step
    .goto Stonetalon Mountains,59.90,66.85
    >>Talk to |cRXP_FRIENDLY_Kaela Shadowspear|r
    .accept 1083 >>Accept Enraged Spirits
    .target Kaela Shadowspear
    .isQuestTurnedIn 1091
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
    .goto Stonetalon Mountains,63.37,39.70
    >>Kill |cRXP_ENEMY_Gerenzo Wrenchwhistle|r. Loot |cRXP_LOOT_Gerenzo's Mechanical Arm|r (Gerenzo Wrenchwhistle)
    .complete 1096,1
    .mob Gerenzo Wrenchwhistle
    .isOnQuest 1096
step
    .goto Stonetalon Mountains,48.68,39.86
    >>Talk to |cRXP_FRIENDLY_Night Elf Courier|r
    .accept 86574 >>Accept Stonetalon Supply Run
    .target Night Elf Courier
step
    .goto Stonetalon Mountains,53.03,39.69
    >>Kill |cRXP_ENEMY_Pridewing Skyhunter|r, |cRXP_ENEMY_Pridewing Wyvern|r or |cRXP_ENEMY_Pridewing Consort|r. Loot |cRXP_LOOT_Stonetalon Supply Bundle|r (Stonetalon Supply Run)
    .complete 86574,1
    .mob Pridewing Skyhunter
    .mob Pridewing Wyvern
    .mob Pridewing Consort
step
    .goto Stonetalon Mountains,37.10,8.10
    >>Talk to |cRXP_FRIENDLY_Keeper Albagorm|r
    .turnin -1056,1 >>Turn in Journey to Stonetalon Peak if you have it
    .accept 1057 >>Accept Reclaiming the Charred Vale
    .target Keeper Albagorm
step
    .goto Stonetalon Mountains,35.79,5.74
    >>Talk to |cRXP_FRIENDLY_Innkeeper Faralia|r
    .turnin 86574 >>Turn in Stonetalon Supply Run
    .target Innkeeper Faralia
step
    .goto Stonetalon Mountains,30.80,61.32
    >>Kill |cRXP_ENEMY_Bloodfury Ambusher|r (Reclaiming the Charred Vale)
    .complete 1057,2
    .mob Bloodfury Ambusher
step
    .goto Stonetalon Mountains,32.84,64.18
    >>Kill |cRXP_ENEMY_Bloodfury Harpy|r (Reclaiming the Charred Vale)
    .complete 1057,1
    .mob Bloodfury Harpy
step
    .goto Stonetalon Mountains,35.33,67.64
    >>Kill |cRXP_ENEMY_Bloodfury Roguefeather|r (Reclaiming the Charred Vale)
    .complete 1057,4
    .mob Bloodfury Roguefeather
step
    .goto Stonetalon Mountains,32.64,73.51
    >>Kill |cRXP_ENEMY_Burning Destroyer|r. Loot |cRXP_LOOT_Smoldering Embers|r (Enraged Spirits)
    .complete 1083,1
    .mob Burning Destroyer
    .isOnQuest 1083
step
    .goto Stonetalon Mountains,34.64,72.55
    >>Kill |cRXP_ENEMY_Scorched Basilisk|r. Loot |cRXP_LOOT_Crystalized Scales|r (Retrieval for Mauren)
    *Retrieval for Mauren: keep it, you turn it in when you go to Collin Mauren in Stormwind City
    .complete 1078,1
    .mob Scorched Basilisk
    .isOnQuest 1078
step
    .goto Stonetalon Mountains,36.98,69.00
    >>Kill |cRXP_ENEMY_Bloodfury Slayer|r (Reclaiming the Charred Vale)
    .complete 1057,3
    .mob Bloodfury Slayer
step
    .goto Stonetalon Mountains,59.90,66.85
    >>Talk to |cRXP_FRIENDLY_Kaela Shadowspear|r
    .turnin 1083 >>Turn in Enraged Spirits
    .target Kaela Shadowspear
    .isOnQuest 1083
step
    .goto Stonetalon Mountains,58.99,62.60
    >>Talk to |cRXP_FRIENDLY_Ziz Fizziks|r
    .turnin 1096 >>Turn in Gerenzo Wrenchwhistle
    .target Ziz Fizziks
    .isOnQuest 1096
step
    .goto Stonetalon Mountains,37.10,8.10
    >>Talk to |cRXP_FRIENDLY_Keeper Albagorm|r
    .turnin 1057 >>Turn in Reclaiming the Charred Vale
    .accept 1059 >>Accept Reclaiming the Charred Vale
    .target Keeper Albagorm
    *Reclaiming the Charred Vale: keep it, you turn it in when you go to Falfindel Waywarder in Feralas
step
    .goto Stonetalon Mountains,40.75,52.57
    >>Click |cRXP_PICK_Pocket Litter|r
    .turnin -79192,1 >>Turn in Stepping Stones if you have it
    .isOnQuest 79192
step
    .goto Stonetalon Mountains,40.75,52.57
    >>Click |cRXP_PICK_Pocket Litter|r
    .accept 79980 >>Accept Scramble
    *Only if you have done Stepping Stones (79192, starts in The Barrens)
    .isQuestTurnedIn 79192
step
    .goto Stonetalon Mountains,39.62,49.82
    >>Click |cRXP_PICK_Mound of Dirt|r
    .turnin 79980 >>Turn in Scramble
    .isOnQuest 79980
step
    .goto Stonetalon Mountains,39.62,49.82,0
    >>|cRXP_WARN_The next quests are for level 25 and up. If you're lower, do another zone of your level first|r
    .xp 25
step
    .goto Stonetalon Mountains,39.62,49.82
    >>Click |cRXP_PICK_Mound of Dirt|r
    .accept 79974 >>Accept Wet Job
    *Wet Job: keep it, you turn it in when you go to Carved Figurine in Loch Modan
    .isQuestTurnedIn 79980
step
    .goto Stonetalon Mountains,59.90,66.85
    >>Talk to |cRXP_FRIENDLY_Kaela Shadowspear|r
    .accept 1084 >>Accept Wounded Ancients
    .target Kaela Shadowspear
    .isQuestTurnedIn 1091
step
    .goto Stonetalon Mountains,59.52,67.15
    >>Talk to |cRXP_FRIENDLY_Gaxim Rustfizzle|r
    .accept 2931 >>Accept Castpipe's Task
    .target Gaxim Rustfizzle
    *Castpipe's Task: keep it, you turn it in when you go to Master Mechanic Castpipe in Ironforge
    *Castpipe's Task: a quest of Gnomeregan, done there or close by
step
    .goto Stonetalon Mountains,32.80,63.45
    >>Kill |cRXP_ENEMY_Charred Ancient|r or |cRXP_ENEMY_Blackened Ancient|r. Loot |cRXP_LOOT_Corroded Shrapnel|r (Wounded Ancients)
    .complete 1084,1
    .mob Charred Ancient
    .mob Blackened Ancient
    .isOnQuest 1084
step
    .goto Stonetalon Mountains,59.90,66.85
    >>Talk to |cRXP_FRIENDLY_Kaela Shadowspear|r
    .turnin 1084 >>Turn in Wounded Ancients
    .target Kaela Shadowspear
    .isOnQuest 1084
step
    .goto Stonetalon Mountains,59.90,66.85
    >>Talk to |cRXP_FRIENDLY_Kaela Shadowspear|r
    .accept 1082 >>Accept Update for Sentinel Thenysil
    .target Kaela Shadowspear
    *Update for Sentinel Thenysil: keep it, you turn it in when you go to Sentinel Thenysil in Ashenvale
    .isQuestTurnedIn 1083
]])

-- Source: guides/alliance/zones/18_32_Ashenvale.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-20
<< Alliance
#name 18-32 Ashenvale (A)
#displayname 18-32 Ashenvale
#next 28-44 Arathi Highlands (A)

step
    .goto Ashenvale,26.20,38.70,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Researching the Corruption: level 21, from Gershala Nightwhisper in Darkshore
    *The Tower of Althalaxx: from Balthule Shadowstrike in Darkshore
    *Update for Sentinel Thenysil: from Kaela Shadowspear in Stonetalon Mountains
    +On my way
step
    .goto Ashenvale,36.62,49.58
    >>Talk to |cRXP_FRIENDLY_Raene Wolfrunner|r
    .turnin -990,1 >>Turn in Trek to Ashenvale if you have it
    .accept 991 >>Accept Raene's Cleansing
    .target Raene Wolfrunner
step
    .goto Ashenvale,34.89,49.79
    >>Talk to |cRXP_FRIENDLY_Sentinel Thenysil|r
    .accept 1070 >>Accept On Guard in Stonetalon
    .target Sentinel Thenysil
    *On Guard in Stonetalon: keep it, you turn it in when you go to Kaela Shadowspear in Stonetalon Mountains
step
    .goto Ashenvale,34.67,48.84
    >>Talk to |cRXP_FRIENDLY_Shindrell Swiftfire|r
    .turnin -1133,1 >>Turn in Journey to Astranaar if you have it
    .accept 1008 >>Accept The Zoram Strand
    .target Shindrell Swiftfire
step
    .goto Ashenvale,26.20,38.70
    >>Talk to |cRXP_FRIENDLY_Delgren the Purifier|r
    .turnin -967,1 >>Turn in The Tower of Althalaxx if you have it
    .target Delgren the Purifier
    .isOnQuest 967
step
    .goto Ashenvale,26.20,38.70
    >>Talk to |cRXP_FRIENDLY_Delgren the Purifier|r
    .accept 970 >>Accept The Tower of Althalaxx
    .target Delgren the Purifier
    *Only if you have done The Tower of Althalaxx (967, starts in Darkshore)
    .isQuestTurnedIn 967
step
    .goto Ashenvale,11.18,29.25
    >>Kill |cRXP_ENEMY_Wrathtail Razortail|r, |cRXP_ENEMY_Wrathtail Sea Witch|r or |cRXP_ENEMY_Wrathtail Sorceress|r. Loot |cRXP_LOOT_Wrathtail Head|r (The Zoram Strand)
    .complete 1008,1
    .mob Wrathtail Razortail
    .mob Wrathtail Sea Witch
    .mob Wrathtail Sorceress
step
    .goto Ashenvale,20.31,42.33
    >>Talk to |cRXP_FRIENDLY_Teronis' Corpse|r
    .turnin 991 >>Turn in Raene's Cleansing
    .accept 1023 >>Accept Raene's Cleansing
    .target Teronis' Corpse
step
    .goto Ashenvale,20.48,43.25
    >>Kill |cRXP_ENEMY_Saltspittle Warrior|r, |cRXP_ENEMY_Saltspittle Puddlejumper|r or |cRXP_ENEMY_Saltspittle Oracle|r. Loot |cRXP_LOOT_Glowing Gem|r (Raene's Cleansing)
    .complete 1023,1
    .mob Saltspittle Warrior
    .mob Saltspittle Puddlejumper
    .mob Saltspittle Oracle
step
    .goto Ashenvale,34.67,48.84
    >>Talk to |cRXP_FRIENDLY_Shindrell Swiftfire|r
    .turnin 1008 >>Turn in The Zoram Strand
    .accept 1134 >>Accept Pridewings of Stonetalon
    .target Shindrell Swiftfire
step
    .goto Ashenvale,35.77,49.10
    >>Talk to |cRXP_FRIENDLY_Faldreas Goeth'Shael|r
    .accept 1056 >>Accept Journey to Stonetalon Peak
    .target Faldreas Goeth'Shael
    *Journey to Stonetalon Peak: keep it, you turn it in when you go to Keeper Albagorm in Stonetalon Mountains
step
    .goto Ashenvale,36.62,49.58
    >>Talk to |cRXP_FRIENDLY_Raene Wolfrunner|r
    .turnin 1023 >>Turn in Raene's Cleansing
    .accept 1024 >>Accept Raene's Cleansing
    .target Raene Wolfrunner
step
    .goto Ashenvale,53.54,46.22
    >>Talk to |cRXP_FRIENDLY_Shael'dryn|r
    .turnin 1024 >>Turn in Raene's Cleansing
    .target Shael'dryn
step
    .goto Ashenvale,31.62,30.68
    >>Kill |cRXP_ENEMY_Dark Strand Cultist|r, |cRXP_ENEMY_Dark Strand Excavator|r or |cRXP_ENEMY_Dark Strand Adept|r. Loot |cRXP_LOOT_Glowing Soul Gem|r (The Tower of Althalaxx)
    .complete 970,1
    .mob Dark Strand Cultist
    .mob Dark Strand Excavator
    .mob Dark Strand Adept
    .isOnQuest 970
step
    .goto Ashenvale,26.20,38.70
    >>Talk to |cRXP_FRIENDLY_Delgren the Purifier|r
    .turnin 970 >>Turn in The Tower of Althalaxx
    .target Delgren the Purifier
    .isOnQuest 970
step
    .goto Ashenvale,26.20,38.70,0
    >>|cRXP_WARN_The next quests are for level 19 and up. If you're lower, do another zone of your level first|r
    .xp 19
step
    .goto Ashenvale,26.20,38.70
    >>Talk to |cRXP_FRIENDLY_Delgren the Purifier|r
    .accept 973 >>Accept The Tower of Althalaxx
    .target Delgren the Purifier
    .isQuestTurnedIn 970
step
    .goto Ashenvale,26.44,38.59
    >>Talk to |cRXP_FRIENDLY_Orendil Broadleaf|r
    .accept 1010 >>Accept Bathran's Hair (level 20)
    .target Orendil Broadleaf
step
    .goto Ashenvale,31.86,22.94
    >>Open |cRXP_PICK_Plant Bundle|r. Loot |cRXP_LOOT_Bathran's Hair|r (Bathran's Hair)
    .complete 1010,1
step
    .goto Ashenvale,26.44,38.59
    >>Talk to |cRXP_FRIENDLY_Orendil Broadleaf|r
    .turnin 1010 >>Turn in Bathran's Hair
    .accept 1020 >>Accept Orendil's Cure (level 20)
    .target Orendil Broadleaf
step
    .goto Ashenvale,36.62,49.58
    >>Talk to |cRXP_FRIENDLY_Raene Wolfrunner|r
    .accept 1025 >>Accept An Aggressive Defense
    .target Raene Wolfrunner
step
    .goto Ashenvale,37.37,51.79
    >>Talk to |cRXP_FRIENDLY_Pelturas Whitemoon|r
    .turnin 1020 >>Turn in Orendil's Cure
    .accept 1033 >>Accept Elune's Tear (level 20)
    .target Pelturas Whitemoon
step
    .goto Ashenvale,46.12,46.28
    >>Open |cRXP_PICK_Elune's Tear|r. Loot |cRXP_LOOT_Elune's Tear|r (Elune's Tear)
    .complete 1033,1
step
    .goto Ashenvale,50.24,60.07
    >>Kill |cRXP_ENEMY_Foulweald Ursa|r (An Aggressive Defense)
    >>Kill |cRXP_ENEMY_Foulweald Den Watcher|r (An Aggressive Defense)
    .complete 1025,2
    .complete 1025,1
    .mob Foulweald Ursa
    .mob Foulweald Den Watcher
step
    .goto Ashenvale,54.58,63.00
    >>Kill |cRXP_ENEMY_Foulweald Warrior|r (An Aggressive Defense)
    >>Kill |cRXP_ENEMY_Foulweald Totemic|r (An Aggressive Defense)
    .complete 1025,4
    .complete 1025,3
    .mob Foulweald Warrior
    .mob Foulweald Totemic
step
    .goto Ashenvale,49.80,67.21
    >>Talk to |cRXP_FRIENDLY_Sentinel Velene Starstrike|r
    .accept 1016 >>Accept Elemental Bracers (level 20)
    .target Sentinel Velene Starstrike
step
    .goto Ashenvale,49.80,67.21,0
    >>Get |cRXP_LOOT_Divined Scroll|r. Check the quest log for where (Elemental Bracers)
    .complete 1016,1
step
    .goto Ashenvale,49.80,67.21
    >>Talk to |cRXP_FRIENDLY_Sentinel Velene Starstrike|r
    .turnin 1016 >>Turn in Elemental Bracers
    .target Sentinel Velene Starstrike
step
    .goto Ashenvale,37.37,51.79
    >>Talk to |cRXP_FRIENDLY_Pelturas Whitemoon|r
    .turnin 1033 >>Turn in Elune's Tear
    .accept 1034 >>Accept The Ruins of Stardust (level 20)
    .target Pelturas Whitemoon
step
    .goto Ashenvale,33.33,67.98
    >>Open |cRXP_PICK_Stardust Covered Bush|r. Loot |cRXP_LOOT_Handful of Stardust|r (The Ruins of Stardust)
    .complete 1034,1
step
    .goto Stonetalon Mountains,53.03,39.69
    >>Kill |cRXP_ENEMY_Pridewing Skyhunter|r, |cRXP_ENEMY_Pridewing Wyvern|r or |cRXP_ENEMY_Pridewing Consort|r. Loot |cRXP_LOOT_Pridewing Venom Sac|r (Pridewings of Stonetalon)
    .complete 1134,1
    .mob Pridewing Skyhunter
    .mob Pridewing Wyvern
    .mob Pridewing Consort
step
    .goto Ashenvale,25.28,60.69
    >>Kill |cRXP_ENEMY_Ilkrud Magthrull|r. Loot |cRXP_LOOT_Ilkrud Magthrull's Tome|r (The Tower of Althalaxx)
    .complete 973,1
    .mob Ilkrud Magthrull
    .isOnQuest 973
step
    .goto Ashenvale,26.20,38.70
    >>Talk to |cRXP_FRIENDLY_Delgren the Purifier|r
    .turnin 973 >>Turn in The Tower of Althalaxx
    .target Delgren the Purifier
    .isOnQuest 973
step
    .goto Ashenvale,26.21,38.88
    >>Talk to |cRXP_FRIENDLY_Feero Ironhand|r
    .accept 976 >>Accept Supplies to Auberdine
    .target Feero Ironhand
    .isQuestTurnedIn 973
step
    .goto Ashenvale,29.50,16.80
    >>Protect Feero Ironhand (Supplies to Auberdine)
    .complete 976,1
    .isOnQuest 976
step
    .goto Ashenvale,14.79,31.29
    >>Talk to |cRXP_FRIENDLY_Talen|r
    .accept 1007 >>Accept The Ancient Statuette
    .target Talen
step
    .goto Ashenvale,14.20,20.64
    >>Open |cRXP_PICK_Ancient Statuette|r. Loot |cRXP_LOOT_Ancient Statuette|r (The Ancient Statuette)
    .complete 1007,1
step
    .goto Ashenvale,13.55,12.06
    >>Kill |cRXP_ENEMY_Fallenroot Satyr|r or |cRXP_ENEMY_Blackfathom Tide Priestess|r (elite, bring help). Loot |cRXP_LOOT_Corrupted Brain Stem|r (Researching the Corruption)
    *Researching the Corruption: keep it, you turn it in when you go to Gershala Nightwhisper in Darkshore
    .complete 1275,1
    .mob Fallenroot Satyr
    .mob Blackfathom Tide Priestess
    .isOnQuest 1275
step
    .goto Ashenvale,14.79,31.29
    >>Talk to |cRXP_FRIENDLY_Talen|r
    .turnin 1007 >>Turn in The Ancient Statuette
    .target Talen
step
    .goto Ashenvale,26.20,38.70
    >>Talk to |cRXP_FRIENDLY_Delgren the Purifier|r
    .turnin 976 >>Turn in Supplies to Auberdine
    .target Delgren the Purifier
    .isOnQuest 976
step
    .goto Ashenvale,34.67,48.84
    >>Talk to |cRXP_FRIENDLY_Shindrell Swiftfire|r
    .turnin 1134 >>Turn in Pridewings of Stonetalon
    .target Shindrell Swiftfire
step
    .goto Ashenvale,37.37,51.79
    >>Talk to |cRXP_FRIENDLY_Pelturas Whitemoon|r
    .turnin 1034 >>Turn in The Ruins of Stardust
    .target Pelturas Whitemoon
step
    .goto Ashenvale,36.62,49.58
    >>Talk to |cRXP_FRIENDLY_Raene Wolfrunner|r
    .turnin 1025 >>Turn in An Aggressive Defense
    .target Raene Wolfrunner
step
    .goto Ashenvale,36.62,49.58,0
    >>|cRXP_WARN_The next quests are for level 22 and up. If you're lower, do another zone of your level first|r
    .xp 22
step
    .goto Ashenvale,36.62,49.58
    >>Talk to |cRXP_FRIENDLY_Raene Wolfrunner|r
    .accept 1054 >>Accept Culling the Threat
    .target Raene Wolfrunner
step
    .goto Ashenvale,26.20,38.70
    >>Talk to |cRXP_FRIENDLY_Delgren the Purifier|r
    .accept 1140 >>Accept The Tower of Althalaxx
    .target Delgren the Purifier
    .isQuestTurnedIn 973
step
    .goto Ashenvale,53.54,46.22
    >>Talk to |cRXP_FRIENDLY_Shael'dryn|r
    .accept 1026 >>Accept Raene's Cleansing
    .target Shael'dryn
step
    .goto Ashenvale,54.42,35.40
    >>Open |cRXP_PICK_Worn Chest|r. Loot |cRXP_LOOT_Iron Shaft|r (Raene's Cleansing)
    .complete 1026,1
step
    .goto Ashenvale,53.54,46.22
    >>Talk to |cRXP_FRIENDLY_Shael'dryn|r
    .turnin 1026 >>Turn in Raene's Cleansing
    .accept 1027 >>Accept Raene's Cleansing
    .target Shael'dryn
step
    .goto Ashenvale,62.99,71.56
    >>Click |cRXP_PICK_Gleaming Crescent Pendant|r
    .accept 98027 >>Accept Gleaming Crescent Necklace
step
    .goto Ashenvale,76.62,70.67
    >>Open |cRXP_PICK_Rusty Chest|r. Loot |cRXP_LOOT_Iron Pommel|r (Raene's Cleansing)
    .complete 1027,1
step
    .goto Ashenvale,86.24,45.86
    >>Talk to |cRXP_FRIENDLY_Maseara Autumnmoon|r
    .accept 98417 >>Accept Vengeful Trail (level 23)
    .target Maseara Autumnmoon
step
    .goto Ashenvale,81.13,49.08
    >>Open |cRXP_PICK_Kurothel's Knapsack|r. Loot |cRXP_LOOT_Vine-Wrapped Scroll|r (Vengeful Trail)
    .complete 98417,1
step
    .goto Ashenvale,86.24,45.86
    >>Talk to |cRXP_FRIENDLY_Maseara Autumnmoon|r
    .turnin 98417 >>Turn in Vengeful Trail
    .target Maseara Autumnmoon
step
    .goto Ashenvale,81.60,48.57
    >>Go to |cRXP_PICK_Circle of Imprisonment|r and do what the quest asks (The Tower of Althalaxx)
    .complete 1140,2
    .isOnQuest 1140
step
    .goto Ashenvale,66.62,57.00
    >>Go to |cRXP_PICK_Circle of Imprisonment|r and do what the quest asks (The Tower of Althalaxx)
    .complete 1140,1
    .isOnQuest 1140
step
    .goto Ashenvale,53.54,46.22
    >>Talk to |cRXP_FRIENDLY_Shael'dryn|r
    .turnin 1027 >>Turn in Raene's Cleansing
    .accept 1028 >>Accept Raene's Cleansing
    .target Shael'dryn
step
    .goto Ashenvale,56.35,49.20
    >>Click |cRXP_PICK_Hidden Shrine|r
    .turnin 1028 >>Turn in Raene's Cleansing
    .accept 1055 >>Accept Raene's Cleansing
step
    .goto Ashenvale,53.54,46.22
    >>Talk to |cRXP_FRIENDLY_Shael'dryn|r
    .turnin 1055 >>Turn in Raene's Cleansing
    .accept 1029 >>Accept Raene's Cleansing
    .target Shael'dryn
step
    .goto Ashenvale,39.61,36.31
    >>Kill |cRXP_ENEMY_Dal Bloodclaw|r. Loot |cRXP_LOOT_Dal Bloodclaw's Skull|r (Culling the Threat)
    .complete 1054,1
    .mob Dal Bloodclaw
step
    .goto Ashenvale,14.79,31.29
    >>Talk to |cRXP_FRIENDLY_Talen|r
    .accept 1009 >>Accept Ruuzel
    .target Talen
step
    .goto Ashenvale,7.22,13.06
    >>Kill |cRXP_ENEMY_Ruuzel|r. Loot |cRXP_LOOT_Ring of Zoram|r (Ruuzel)
    .complete 1009,1
    .mob Ruuzel
step
    .goto Ashenvale,14.79,31.29
    >>Talk to |cRXP_FRIENDLY_Talen|r
    .turnin 1009 >>Turn in Ruuzel
    .target Talen
step
    .goto Ashenvale,26.20,38.70
    >>Talk to |cRXP_FRIENDLY_Delgren the Purifier|r
    .turnin 1140 >>Turn in The Tower of Althalaxx
    .target Delgren the Purifier
    .isOnQuest 1140
step
    .goto Ashenvale,26.20,38.70
    >>Talk to |cRXP_FRIENDLY_Delgren the Purifier|r
    .accept 1167 >>Accept The Tower of Althalaxx
    .target Delgren the Purifier
    *The Tower of Althalaxx: keep it, you turn it in when you go to Balthule Shadowstrike in Darkshore
    .isQuestTurnedIn 1140
step
    .goto Ashenvale,34.89,49.79
    >>Talk to |cRXP_FRIENDLY_Sentinel Thenysil|r
    .turnin -1082,1 >>Turn in Update for Sentinel Thenysil if you have it
    .target Sentinel Thenysil
    .isOnQuest 1082
step
    .goto Ashenvale,34.89,49.79
    >>Talk to |cRXP_FRIENDLY_Sentinel Thenysil|r
    .accept 1081 >>Accept Reception from Tyrande
    .target Sentinel Thenysil
    *Reception from Tyrande: keep it, you turn it in when you go to Tyrande Whisperwind in Darnassus
    *Only if you have done Update for Sentinel Thenysil (1082, starts in Stonetalon Mountains)
    .isQuestTurnedIn 1082
step
    .goto Ashenvale,36.62,49.58
    >>Talk to |cRXP_FRIENDLY_Raene Wolfrunner|r
    .turnin 1054 >>Turn in Culling the Threat
    .turnin 1029 >>Turn in Raene's Cleansing
    .accept 1030 >>Accept Raene's Cleansing
    .target Raene Wolfrunner
step
    .goto Ashenvale,36.62,49.98
    >>Talk to |cRXP_FRIENDLY_Maliynn|r
    .turnin 98027 >>Turn in Gleaming Crescent Necklace
    .target Maliynn
step
    .goto Ashenvale,49.80,67.21
    >>Talk to |cRXP_FRIENDLY_Sentinel Velene Starstrike|r
    .accept 1017 >>Accept Mage Summoner
    .target Sentinel Velene Starstrike
step
    .goto Ashenvale,50.84,75.08
    >>Talk to |cRXP_FRIENDLY_Krolg|r
    .turnin 1030 >>Turn in Raene's Cleansing
    .target Krolg
step
    .goto Ashenvale,50.84,75.08,0
    >>|cRXP_WARN_The next quests are for level 26 and up. If you're lower, do another zone of your level first|r
    .xp 26
step
    .goto Ashenvale,50.84,75.08
    >>Talk to |cRXP_FRIENDLY_Krolg|r
    .accept 1045 >>Accept Raene's Cleansing
    .target Krolg
step
    .goto Ashenvale,54.76,77.69
    >>Kill |cRXP_ENEMY_Bloodtooth Guard|r (Raene's Cleansing)
    >>Kill |cRXP_ENEMY_Ran Bloodtooth|r. Loot |cRXP_LOOT_Ran Bloodtooth's Skull|r (Raene's Cleansing)
    .complete 1045,1
    .complete 1045,2
    .mob Bloodtooth Guard
    .mob Ran Bloodtooth
step
    .goto Ashenvale,50.84,75.08
    >>Talk to |cRXP_FRIENDLY_Krolg|r
    .turnin 1045 >>Turn in Raene's Cleansing
    .accept 1046 >>Accept Raene's Cleansing
    .target Krolg
step
    .goto Ashenvale,49.48,67.09,0
    >>You already carry |cRXP_LOOT_Dartol's Rod of Transformation|r (Raene's Cleansing)
    .complete 1046,1
step
    .goto Ashenvale,49.48,67.09
    >>Talk to |cRXP_FRIENDLY_Shandrina|r
    .accept 86757 >>Accept Slowing the Orc Advance
    .target Shandrina
step
    .goto Ashenvale,37.37,51.79
    >>Talk to |cRXP_FRIENDLY_Pelturas Whitemoon|r
    .accept 1035 >>Accept Fallen Sky Lake
    .target Pelturas Whitemoon
step
    .goto Ashenvale,36.62,49.58
    >>Talk to |cRXP_FRIENDLY_Raene Wolfrunner|r
    .turnin 1046 >>Turn in Raene's Cleansing
    .target Raene Wolfrunner
step
    .goto Ashenvale,34.98,48.46
    >>Talk to |cRXP_FRIENDLY_Llana|r
    .accept 95737 >>Accept Seeking Caitlin
    .target Llana
    *Seeking Caitlin: keep it, you turn it in when you go to Caitlin Grassman in Wetlands
    *Seeking Caitlin: a quest of Excavation Site: Wetlands, done there or close by
step
    .goto Ashenvale,34.67,48.84
    >>Talk to |cRXP_FRIENDLY_Shindrell Swiftfire|r
    .accept 4581 >>Accept Kayneth Stillwind
    .target Shindrell Swiftfire
step
    .goto Ashenvale,22.23,52.98
    >>Talk to |cRXP_FRIENDLY_Sentinel Melyria Frostshadow|r
    .accept 1022 >>Accept The Howling Vale
    .target Sentinel Melyria Frostshadow
step
    .goto Ashenvale,21.73,53.34
    >>Talk to |cRXP_FRIENDLY_Illiyana|r
    .accept 1021 >>Accept Vile Satyr! Dryads in Danger!
    .target Illiyana
step
    .goto Ashenvale,26.20,38.70
    >>Talk to |cRXP_FRIENDLY_Delgren the Purifier|r
    .turnin -981,1 >>Turn in The Tower of Althalaxx if you have it
    .target Delgren the Purifier
    .isOnQuest 981
step
    .goto Ashenvale,50.49,39.13
    >>Go to |cRXP_PICK_Tome of Mel'Thandris|r and do what the quest asks (The Howling Vale)
    .complete 1022,1
step
    .goto Ashenvale,78.33,44.82
    >>Talk to |cRXP_FRIENDLY_Anilia|r
    .turnin 1021 >>Turn in Vile Satyr! Dryads in Danger!
    .accept 1031 >>Accept The Branch of Cenarius
    .target Anilia
step
    .goto Ashenvale,77.99,42.42
    >>Kill |cRXP_ENEMY_Geltharis|r. Loot |cRXP_LOOT_Branch of Cenarius|r (The Branch of Cenarius)
    .complete 1031,1
    .mob Geltharis
step
    .goto Ashenvale,85.24,44.71
    >>Talk to |cRXP_FRIENDLY_Kayneth Stillwind|r
    .turnin 4581 >>Turn in Kayneth Stillwind
    .accept 1011 >>Accept Forsaken Diseases
    .target Kayneth Stillwind
step
    .goto Ashenvale,86.24,45.86
    >>Talk to |cRXP_FRIENDLY_Maseara Autumnmoon|r
    .accept 98418 >>Accept Shared Fury
    .target Maseara Autumnmoon
step
    .goto Ashenvale,75.31,71.93
    >>Open |cRXP_PICK_Bottle of Disease|r. Loot |cRXP_LOOT_Bottle of Disease|r (Forsaken Diseases)
    .complete 1011,1
step
    .goto Ashenvale,78.27,46.40
    >>Kill |cRXP_ENEMY_Xavian Betrayer|r (Shared Fury)
    >>Kill |cRXP_ENEMY_Xavian Felsworn|r (Shared Fury)
    >>Kill |cRXP_ENEMY_Xavian Hellcaller|r (Shared Fury)
    >>Kill |cRXP_ENEMY_Xavian Rogue|r (Shared Fury)
    .complete 98418,1
    .complete 98418,2
    .complete 98418,3
    .complete 98418,4
    .mob Xavian Betrayer
    .mob Xavian Felsworn
    .mob Xavian Hellcaller
    .mob Xavian Rogue
step
    .goto Ashenvale,85.24,44.71
    >>Talk to |cRXP_FRIENDLY_Kayneth Stillwind|r
    .turnin 1011 >>Turn in Forsaken Diseases
    .accept 1012 >>Accept Insane Druids
    .target Kayneth Stillwind
step
    .goto Ashenvale,86.24,45.86
    >>Talk to |cRXP_FRIENDLY_Maseara Autumnmoon|r
    .turnin 98418 >>Turn in Shared Fury
    .target Maseara Autumnmoon
step
    .goto Ashenvale,89.17,57.67
    >>Kill |cRXP_ENEMY_Horde Grunt|r. Loot |cRXP_LOOT_Jagged Orcish Sword|r (Slowing the Orc Advance)
    .complete 86757,1
    .mob Horde Grunt
step
    .goto Ashenvale,86.98,59.38
    >>Kill |cRXP_ENEMY_Horde Scout|r. Loot |cRXP_LOOT_Curved Orcish Dagger|r (Slowing the Orc Advance)
    .complete 86757,2
    .mob Horde Scout
step
    .goto Ashenvale,77.96,72.74
    >>Kill |cRXP_ENEMY_Uthil Mooncall|r (Insane Druids)
    >>Kill |cRXP_ENEMY_Taneel Darkwood|r (Insane Druids)
    .complete 1012,2
    .complete 1012,1
    .mob Uthil Mooncall
    .mob Taneel Darkwood
step
    .goto Ashenvale,75.05,74.20
    >>Kill |cRXP_ENEMY_Mavoris Cloudsbreak|r (Insane Druids)
    .complete 1012,3
    .mob Mavoris Cloudsbreak
step
    .goto Ashenvale,66.66,82.17
    >>Kill |cRXP_ENEMY_Shadethicket Oracle|r. Loot |cRXP_LOOT_Fallen Moonstone|r (Fallen Sky Lake)
    .complete 1035,1
    .mob Shadethicket Oracle
step
    .goto The Barrens,48.22,19.15
    >>Kill |cRXP_ENEMY_Sarilus Foulborne|r. Loot |cRXP_LOOT_Sarilus Foulborne's Head|r (Mage Summoner)
    .complete 1017,1
    .mob Sarilus Foulborne
step
    .goto Ashenvale,21.73,53.34
    >>Talk to |cRXP_FRIENDLY_Illiyana|r
    .turnin 1031 >>Turn in The Branch of Cenarius
    .accept 1032 >>Accept Satyr Slaying!
    .target Illiyana
step
    .goto Ashenvale,85.24,44.71
    >>Talk to |cRXP_FRIENDLY_Kayneth Stillwind|r
    .turnin 1012 >>Turn in Insane Druids
    .target Kayneth Stillwind
step
    .goto Ashenvale,79.29,47.35
    >>Kill |cRXP_ENEMY_Bleakheart Shadowstalker|r, |cRXP_ENEMY_Xavian Felsworn|r or |cRXP_ENEMY_Xavian Rogue|r. Loot |cRXP_LOOT_Satyr Horns|r (Satyr Slaying!)
    .complete 1032,1
    .mob Bleakheart Shadowstalker
    .mob Xavian Felsworn
    .mob Xavian Rogue
step
    .goto Ashenvale,49.80,67.21
    >>Talk to |cRXP_FRIENDLY_Sentinel Velene Starstrike|r
    .turnin 1017 >>Turn in Mage Summoner
    .target Sentinel Velene Starstrike
step
    .goto Ashenvale,49.48,67.09
    >>Talk to |cRXP_FRIENDLY_Shandrina|r
    .turnin 86757 >>Turn in Slowing the Orc Advance
    .target Shandrina
step
    .goto Ashenvale,37.37,51.79
    >>Talk to |cRXP_FRIENDLY_Pelturas Whitemoon|r
    .turnin 1035 >>Turn in Fallen Sky Lake
    .target Pelturas Whitemoon
step
    .goto Ashenvale,22.23,52.98
    >>Talk to |cRXP_FRIENDLY_Sentinel Melyria Frostshadow|r
    .turnin 1022 >>Turn in The Howling Vale
    .accept 1037 >>Accept Velinde Starsong
    .target Sentinel Melyria Frostshadow
    *Velinde Starsong: keep it, you turn it in when you go to Thyn'tel Bladeweaver in Darnassus
step
    .goto Ashenvale,21.73,53.34
    >>Talk to |cRXP_FRIENDLY_Illiyana|r
    .turnin 1032 >>Turn in Satyr Slaying!
    .target Illiyana
]])

-- Source: guides/alliance/zones/19_34_Wetlands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 11-20
<< Alliance
#name 19-34 Wetlands (A)
#displayname 19-34 Wetlands
#next 28-44 Arathi Highlands (A)

step
    .goto Wetlands,50.05,18.17,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Algaz Gauntlet: level 19, from Mountaineer Rockgar in Loch Modan
    *A Dark Threat Looms: from Chief Engineer Hinderweir VII in Loch Modan
    *The Absent Minded Prospector: from Chief Archaeologist Greywhisker in Darnassus
    *Unrequited Love: from Archaeologist Hollee in Darkshore
    *The Doomed Fleet: from Bishop Farthing in Stormwind City
    *The Missing Diplomat: from Elling Trias in Stormwind City
    *James Hyal: from Connor Rivers in Stormwind City
    +On my way
step
    .goto Wetlands,50.05,18.17
    >>Talk to |cRXP_FRIENDLY_Ashlan Stonesmirk|r
    .turnin -161,1 >>Turn in A Dark Threat Looms if you have it
    .target Ashlan Stonesmirk
    .isOnQuest 161
step
    .goto Wetlands,50.05,18.17
    >>Talk to |cRXP_FRIENDLY_Ashlan Stonesmirk|r
    .accept 274 >>Accept A Dark Threat Looms
    .target Ashlan Stonesmirk
    *A Dark Threat Looms: keep it, you turn it in when you go to Chief Engineer Hinderweir VII in Loch Modan
    *Only if you have done A Dark Threat Looms (161, starts in Loch Modan)
    .isQuestTurnedIn 161
step
    .goto Wetlands,49.92,39.37
    >>Talk to |cRXP_FRIENDLY_Einar Stonegrip|r
    .accept 469 >>Accept Daily Delivery
    .target Einar Stonegrip
step
    .goto Wetlands,53.72,70.33
    >>Traverse Dun Algaz (The Algaz Gauntlet)
    +The Algaz Gauntlet: part 3 done
    .isOnQuest 455
step
    .goto Wetlands,49.30,76.95
    >>Kill |cRXP_ENEMY_Dragonmaw Scout|r (The Algaz Gauntlet)
    >>Kill |cRXP_ENEMY_Dragonmaw Grunt|r (The Algaz Gauntlet)
    .complete 455,1
    .complete 455,2
    .complete 455,3
    .mob Dragonmaw Scout
    .mob Dragonmaw Grunt
    .isOnQuest 455
step
    .goto Wetlands,33.60,47.90
    >>Click |cRXP_PICK_Scrolls|r
    .accept 78146 >>Accept Goaz Scrolls
step
    .goto Wetlands,33.60,47.90
    >>Open |cRXP_PICK_Scrolls|r. Loot |cRXP_LOOT_Goaz Scrolls|r (Goaz Scrolls)
    *Goaz Scrolls: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 78146,1
step
    .goto Wetlands,10.10,56.90
    >>Talk to |cRXP_FRIENDLY_Valstag Ironjaw|r
    .accept 98197 >>Accept Spoils of War
    .target Valstag Ironjaw
step
    .goto Wetlands,8.55,55.74
    >>Talk to |cRXP_FRIENDLY_James Halloran|r
    .turnin 469 >>Turn in Daily Delivery
    .accept 484 >>Accept Young Crocolisk Skins
    .target James Halloran
    *Young Crocolisk Skins: needed for quests in Excavation Site: Wetlands
step
    .goto Wetlands,14.05,52.68
    >>Open |cRXP_PICK_Khaz Modan Iron|r. Loot |cRXP_LOOT_Khaz Modan Iron|r (Spoils of War)
    .complete 98197,2
step
    .goto Wetlands,19.15,47.12
    >>Kill |cRXP_ENEMY_Young Wetlands Crocolisk|r. Loot |cRXP_LOOT_Young Crocolisk Skin|r (Young Crocolisk Skins)
    .complete 484,1
    .mob Young Wetlands Crocolisk
step
    .goto Wetlands,14.02,53.73
    >>Open |cRXP_PICK_Khaz Modan Timber|r. Loot |cRXP_LOOT_Khaz Modan Timber|r (Spoils of War)
    .complete 98197,1
step
    .goto Wetlands,10.10,56.90
    >>Talk to |cRXP_FRIENDLY_Valstag Ironjaw|r
    .turnin 98197 >>Turn in Spoils of War
    .target Valstag Ironjaw
step
    .goto Wetlands,10.10,56.90
    >>Talk to |cRXP_FRIENDLY_Valstag Ironjaw|r
    .turnin 455 >>Turn in The Algaz Gauntlet
    .target Valstag Ironjaw
    .isOnQuest 455
step
    .goto Wetlands,8.55,55.74
    >>Talk to |cRXP_FRIENDLY_James Halloran|r
    .turnin 484 >>Turn in Young Crocolisk Skins
    .target James Halloran
step
    .goto Wetlands,8.55,55.74,0
    >>|cRXP_WARN_The next quests are for level 20 and up. If you're lower, do another zone of your level first|r
    .xp 20
step
    .goto Wetlands,8.55,55.74
    >>Talk to |cRXP_FRIENDLY_James Halloran|r
    .accept 471 >>Accept Apprentice's Duties
    .target James Halloran
step
    .goto Wetlands,8.32,58.57
    >>Talk to |cRXP_FRIENDLY_Karl Boran|r
    .accept 279 >>Accept Claws from the Deep
    .target Karl Boran
step
    .goto Wetlands,10.84,60.43
    >>Talk to |cRXP_FRIENDLY_Archaeologist Flagongut|r
    .turnin -942,1 >>Turn in The Absent Minded Prospector if you have it
    .target Archaeologist Flagongut
    .isOnQuest 942
step
    .goto Wetlands,10.84,60.43
    >>Talk to |cRXP_FRIENDLY_Archaeologist Flagongut|r
    .accept 943 >>Accept The Absent Minded Prospector
    .target Archaeologist Flagongut
    *Only if you have done The Absent Minded Prospector (942, starts in Darnassus)
    .isQuestTurnedIn 942
step
    .goto Wetlands,10.90,59.64
    >>Talk to |cRXP_FRIENDLY_First Mate Fitzsimmons|r
    .accept 463 >>Accept The Greenwarden
    .target First Mate Fitzsimmons
step
    .goto Wetlands,11.88,58.82
    >>Talk to |cRXP_FRIENDLY_Caitlin Grassman|r
    .accept 98282 >>Accept Alchemical Hazards
    .target Caitlin Grassman
step
    .goto Wetlands,11.80,57.99
    >>Talk to |cRXP_FRIENDLY_Sida|r
    .accept 470 >>Accept Digging Through the Ooze
    .target Sida
step
    .goto Wetlands,11.50,52.17
    >>Talk to |cRXP_FRIENDLY_Tarrel Rockweaver|r
    .turnin -98461,1 >>Turn in Unrequited Love if you have it
    .accept 305 >>Accept In Search of the Excavation Team (level 21)
    .target Tarrel Rockweaver
step
    .goto Wetlands,16.94,39.92
    >>Kill |cRXP_ENEMY_Bluegill Murloc|r (Claws from the Deep)
    >>Kill |cRXP_ENEMY_Gobbler|r. Loot |cRXP_LOOT_Gobbler's Head|r (Claws from the Deep)
    .complete 279,1
    .complete 279,2
    .mob Bluegill Murloc
    .mob Gobbler
step
    .goto Wetlands,38.18,50.89
    >>Talk to |cRXP_FRIENDLY_Ormer Ironbraid|r
    .accept 294 >>Accept Ormer's Revenge (level 22)
    .target Ormer Ironbraid
step
    .goto Wetlands,38.86,52.21
    >>Open |cRXP_PICK_Flagongut's Fossil|r. Loot |cRXP_LOOT_Flagongut's Fossil|r (The Absent Minded Prospector)
    .complete 943,2
    .isOnQuest 943
step
    .goto Wetlands,38.91,52.34
    >>Talk to |cRXP_FRIENDLY_Merrin Rockweaver|r
    .turnin 305 >>Turn in In Search of the Excavation Team
    .accept 306 >>Accept In Search of the Excavation Team (level 21)
    .target Merrin Rockweaver
step
    .goto Wetlands,49.26,60.37
    >>Kill |cRXP_ENEMY_Leech Stalker|r or |cRXP_ENEMY_Cave Stalker|r. Loot |cRXP_LOOT_Unruptured Stalker Gland|r (Alchemical Hazards)
    .complete 98282,1
    .mob Leech Stalker
    .mob Cave Stalker
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r
    .turnin 463 >>Turn in The Greenwarden
    .accept 276 >>Accept Tramping Paws
    .target Rethiel the Greenwarden
    *Tramping Paws: needed for quests in Excavation Site: Wetlands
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
    *Fire Taboo: needed for quests in Excavation Site: Wetlands
step
    .goto Wetlands,43.06,32.88
    >>Kill |cRXP_ENEMY_Mosshide Fenrunner|r, |cRXP_ENEMY_Mosshide Trapper|r or |cRXP_ENEMY_Mosshide Brute|r. Loot |cRXP_LOOT_Crude Flint|r (Fire Taboo)
    .complete 277,1
    .mob Mosshide Fenrunner
    .mob Mosshide Trapper
    .mob Mosshide Brute
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r
    .turnin 277 >>Turn in Fire Taboo
    .accept 275 >>Accept Blisters on the Land
    .target Rethiel the Greenwarden
    *Blisters on the Land: needed for quests in Excavation Site: Wetlands
step
    .goto Wetlands,44.73,25.38
    >>Kill |cRXP_ENEMY_Black Ooze|r, |cRXP_ENEMY_Crimson Ooze|r or |cRXP_ENEMY_Monstrous Ooze|r. Loot |cRXP_LOOT_Sida's Bag|r (Digging Through the Ooze)
    .complete 470,1
    .mob Black Ooze
    .mob Crimson Ooze
    .mob Monstrous Ooze
step
    .goto Wetlands,19.03,24.79
    >>Kill |cRXP_ENEMY_Giant Wetlands Crocolisk|r. Loot |cRXP_LOOT_Giant Crocolisk Skin|r (Apprentice's Duties)
    .complete 471,1
    .mob Giant Wetlands Crocolisk
step
    .goto Wetlands,23.58,32.00
    >>Kill |cRXP_ENEMY_Fen Creeper|r (Blisters on the Land)
    .complete 275,1
    .mob Fen Creeper
step
    .goto Wetlands,24.16,48.27
    >>Kill |cRXP_ENEMY_Mottled Raptor|r or |cRXP_ENEMY_Mottled Screecher|r. Loot |cRXP_LOOT_Stone of Relu|r (The Absent Minded Prospector)
    .complete 943,1
    .mob Mottled Raptor
    .mob Mottled Screecher
    .isOnQuest 943
step
    .goto Wetlands,24.16,48.27
    >>Kill |cRXP_ENEMY_Mottled Raptor|r (Ormer's Revenge)
    .complete 294,1
    .mob Mottled Raptor
step
    .goto Wetlands,11.88,58.82
    >>Talk to |cRXP_FRIENDLY_Caitlin Grassman|r
    .turnin 98282 >>Turn in Alchemical Hazards
    .target Caitlin Grassman
step
    .goto Wetlands,10.84,60.43
    >>Talk to |cRXP_FRIENDLY_Archaeologist Flagongut|r
    .turnin 943 >>Turn in The Absent Minded Prospector
    .target Archaeologist Flagongut
    .isOnQuest 943
step
    .goto Wetlands,8.32,58.57
    >>Talk to |cRXP_FRIENDLY_Karl Boran|r
    .turnin 279 >>Turn in Claws from the Deep
    .accept 281 >>Accept Reclaiming Goods
    .target Karl Boran
step
    .goto Wetlands,11.50,52.17
    >>Talk to |cRXP_FRIENDLY_Tarrel Rockweaver|r
    .turnin 306 >>Turn in In Search of the Excavation Team
    .target Tarrel Rockweaver
step
    .goto Wetlands,13.52,41.38
    >>Click |cRXP_PICK_Damaged Crate|r
    .turnin 281 >>Turn in Reclaiming Goods
    .accept 284 >>Accept The Search Continues
step
    .goto Wetlands,13.60,38.22
    >>Click |cRXP_PICK_Sealed Barrel|r
    .turnin 284 >>Turn in The Search Continues
    .accept 285 >>Accept Search More Hovels
step
    .goto Wetlands,13.94,34.81
    >>Click |cRXP_PICK_Half-buried Barrel|r
    .turnin 285 >>Turn in Search More Hovels
    .accept 286 >>Accept Return the Statuette
step
    .goto Wetlands,8.55,55.74
    >>Talk to |cRXP_FRIENDLY_James Halloran|r
    .turnin 471 >>Turn in Apprentice's Duties
    .target James Halloran
step
    .goto Wetlands,8.32,58.57
    >>Talk to |cRXP_FRIENDLY_Karl Boran|r
    .turnin 286 >>Turn in Return the Statuette
    .accept 98189 >>Accept Return the Statuette
    .target Karl Boran
step
    .goto Wetlands,9.86,57.49
    >>Talk to |cRXP_FRIENDLY_Captain Stoutfist|r
    .turnin 98189 >>Turn in Return the Statuette
    .accept 98190 >>Accept A Friend of the Family
    .target Captain Stoutfist
    *A Friend of the Family: keep it, you turn it in when you go to Highlord Bolvar Fordragon in Stormwind City
step
    .goto Wetlands,11.80,57.99
    >>Talk to |cRXP_FRIENDLY_Sida|r
    .turnin 470 >>Turn in Digging Through the Ooze
    .target Sida
step
    .goto Wetlands,24.22,52.53
    >>Kill |cRXP_ENEMY_Mottled Screecher|r (Ormer's Revenge)
    .complete 294,2
    .mob Mottled Screecher
step
    .goto Wetlands,38.18,50.89
    >>Talk to |cRXP_FRIENDLY_Ormer Ironbraid|r
    .turnin 294 >>Turn in Ormer's Revenge
    .target Ormer Ironbraid
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r
    .turnin 275 >>Turn in Blisters on the Land
    .target Rethiel the Greenwarden
step
    .goto Wetlands,56.37,40.40,0
    >>|cRXP_WARN_The next quests are for level 24 and up. If you're lower, do another zone of your level first|r
    .xp 24
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r
    .accept 98283 >>Accept Carnage
    .target Rethiel the Greenwarden
step
    .goto Wetlands,58.84,45.16
    >>Click |cRXP_PICK_Dragonmaw Armaments|r
    .accept 98293 >>Accept Forced Disarmament
step
    .goto Wetlands,62.33,44.62
    >>Open |cRXP_PICK_Dragonmaw Armaments|r. Loot |cRXP_LOOT_Dragonmaw Armaments|r (Forced Disarmament)
    .complete 98293,1
step
    .goto Wetlands,59.85,36.32
    >>Kill |cRXP_ENEMY_Maddened Rotclaw|r. Loot |cRXP_LOOT_Malignant Rotclaw Flesh|r (Carnage)
    .complete 98283,1
    .mob Maddened Rotclaw
step
    .goto Wetlands,49.36,42.13
    >>Talk to |cRXP_FRIENDLY_Howin Kindfeather|r
    .accept 98246 >>Accept Trying Times
    .target Howin Kindfeather
step
    .goto Wetlands,38.81,52.39
    >>Talk to |cRXP_FRIENDLY_Prospector Whelgar|r
    .accept 299 >>Accept Uncovering the Past
    .target Prospector Whelgar
step
    .goto Wetlands,38.18,50.89
    >>Talk to |cRXP_FRIENDLY_Ormer Ironbraid|r
    .accept 295 >>Accept Ormer's Revenge
    .target Ormer Ironbraid
step
    .goto Wetlands,35.30,49.49
    >>Kill |cRXP_ENEMY_Mottled Scytheclaw|r (Ormer's Revenge)
    >>Open |cRXP_PICK_Loose Soil|r. Loot |cRXP_LOOT_Neru Fragment|r (Uncovering the Past)
    >>Open |cRXP_PICK_Ancient Relic|r. Loot |cRXP_LOOT_Ados Fragment|r (Uncovering the Past)
    >>Open |cRXP_PICK_Ancient Relic|r. Loot |cRXP_LOOT_Modr Fragment|r (Uncovering the Past)
    >>Open |cRXP_PICK_Ancient Relic|r. Loot |cRXP_LOOT_Golm Fragment|r (Uncovering the Past)
    .complete 295,1
    .complete 299,4
    .complete 299,1
    .complete 299,2
    .complete 299,3
    .mob Mottled Scytheclaw
step
    .goto Wetlands,33.85,48.27
    >>Kill |cRXP_ENEMY_Mottled Razormaw|r (Ormer's Revenge)
    .complete 295,2
    .mob Mottled Razormaw
step
    .goto Wetlands,10.10,56.90
    >>Talk to |cRXP_FRIENDLY_Valstag Ironjaw|r
    .accept 473 >>Accept Report to Captain Stoutfist
    .target Valstag Ironjaw
    .isQuestTurnedIn 455
step
    .goto Wetlands,9.86,57.49
    >>Talk to |cRXP_FRIENDLY_Captain Stoutfist|r
    .accept 98221 >>Accept From the Ashes
    .target Captain Stoutfist
step
    .goto Wetlands,9.86,57.49,0
    >>Do what the quest log asks (From the Ashes)
    +From the Ashes: done
step
    .goto Wetlands,9.86,57.49
    >>Talk to |cRXP_FRIENDLY_Captain Stoutfist|r
    .turnin 98221 >>Turn in From the Ashes
    .turnin 98293 >>Turn in Forced Disarmament
    .target Captain Stoutfist
step
    .goto Wetlands,9.86,57.49
    >>Talk to |cRXP_FRIENDLY_Captain Stoutfist|r
    .turnin 473 >>Turn in Report to Captain Stoutfist
    .target Captain Stoutfist
    .isOnQuest 473
step
    .goto Wetlands,9.86,57.49
    >>Talk to |cRXP_FRIENDLY_Captain Stoutfist|r
    .accept 464 >>Accept War Banners
    .target Captain Stoutfist
step
    .goto Wetlands,10.90,59.64
    >>Talk to |cRXP_FRIENDLY_First Mate Fitzsimmons|r
    .accept 288 >>Accept The Third Fleet
    .target First Mate Fitzsimmons
step
    .goto Wetlands,10.58,60.59
    >>Talk to |cRXP_FRIENDLY_Glorin Steelbrow|r
    .turnin -270,1 >>Turn in The Doomed Fleet if you have it
    .target Glorin Steelbrow
    .isOnQuest 270
step
    .goto Wetlands,10.58,60.59
    >>Talk to |cRXP_FRIENDLY_Glorin Steelbrow|r
    .accept 321 >>Accept Lightforge Iron
    .target Glorin Steelbrow
    *Only if you have done The Doomed Fleet (270, starts in Stormwind City)
    .isQuestTurnedIn 270
step
    .goto Wetlands,10.70,60.95
    >>Buy |cRXP_LOOT_Flagon of Dwarven Honeymead|r from |cRXP_FRIENDLY_Innkeeper Helbrek|r (The Third Fleet)
    .complete 288,1
    .target Innkeeper Helbrek
step
    .goto Wetlands,10.90,59.64
    >>Talk to |cRXP_FRIENDLY_First Mate Fitzsimmons|r
    .turnin 288 >>Turn in The Third Fleet
    .accept 289 >>Accept The Cursed Crew
    .target First Mate Fitzsimmons
step
    .goto Wetlands,8.55,55.74
    >>Talk to |cRXP_FRIENDLY_James Halloran|r
    .accept 98072 >>Accept Crocs of the Sky
    .accept 98815 >>Accept Highland Hides
    .target James Halloran
    *Highland Hides: done inside Excavation Site: Wetlands. Pick it up now, finish it with a group
step
    .goto Wetlands,7.92,55.80
    >>Talk to |cRXP_FRIENDLY_Sylessa Duskwhisper|r
    .accept 98208 >>Accept Bloom of the Heavens
    .target Sylessa Duskwhisper
step
    .goto Wetlands,13.79,30.18
    >>Kill |cRXP_ENEMY_First Mate Snellig|r. Loot |cRXP_LOOT_Snellig's Snuffbox|r (The Cursed Crew)
    +The Cursed Crew: part 3 done
    .mob First Mate Snellig
step
    .goto Wetlands,14.07,24.90
    >>Kill |cRXP_ENEMY_Cursed Marine|r (The Cursed Crew)
    +The Cursed Crew: part 2 done
    .mob Cursed Marine
step
    .goto Wetlands,13.99,30.18
    >>Kill |cRXP_ENEMY_Cursed Sailor|r (The Cursed Crew)
    .complete 289,1
    .complete 289,2
    .complete 289,3
    .mob Cursed Sailor
step
    .goto Wetlands,10.85,55.90
    >>Talk to |cRXP_FRIENDLY_Harlo Barnaby|r
    .accept 472 >>Accept Fall of Dun Modr (level 25)
    .target Harlo Barnaby
step
    .goto Wetlands,10.90,59.64
    >>Talk to |cRXP_FRIENDLY_First Mate Fitzsimmons|r
    .turnin 289 >>Turn in The Cursed Crew
    .accept 290 >>Accept Lifting the Curse
    .target First Mate Fitzsimmons
step
    .goto Wetlands,15.45,23.61
    >>Kill |cRXP_ENEMY_Captain Halyndor|r. Loot |cRXP_LOOT_Intrepid Strongbox Key|r (Lifting the Curse)
    .complete 290,1
    .mob Captain Halyndor
step
    .goto Wetlands,14.38,24.04
    >>Click |cRXP_PICK_Intrepid's Locked Strongbox|r
    .turnin 290 >>Turn in Lifting the Curse
    .accept 292 >>Accept The Eye of Paleth
step
    .goto Wetlands,37.60,20.11
    >>Open |cRXP_PICK_Razormaw Egg|r or |cRXP_PICK_Razormaw Eggs|r. Loot |cRXP_LOOT_Perfect Razormaw Egg|r (Trying Times)
    .complete 98246,1
step
    .goto Wetlands,45.67,16.68
    >>Talk to |cRXP_FRIENDLY_Renegade Fire Elemental|r
    .accept 87491 >>Accept Spark of Freedom (level 25)
    .target Renegade Fire Elemental
step
    .goto Wetlands,49.67,18.23
    >>Talk to |cRXP_FRIENDLY_Motley Garmason|r
    .accept 303 >>Accept The Dark Iron War
    .target Motley Garmason
    *The Dark Iron War: needed for quests in The Stockade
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
    .accept 378 >>Accept The Fury Runs Deep
    .target Motley Garmason
    *The Fury Runs Deep: done inside The Stockade. Pick it up now, finish it with a group
step
    .goto Wetlands,49.80,18.26
    >>Talk to |cRXP_FRIENDLY_Longbraid the Grim|r
    .turnin 472 >>Turn in Fall of Dun Modr
    .target Longbraid the Grim
step
    .goto Wetlands,49.85,18.09
    >>Talk to |cRXP_FRIENDLY_Roggo Harlbarrow|r
    .turnin 87491 >>Turn in Spark of Freedom
    .target Roggo Harlbarrow
step
    .goto Wetlands,69.59,29.00
    >>Kill |cRXP_ENEMY_Carnage|r (elite, bring help). Loot |cRXP_LOOT_Carnage's Head|r (Carnage)
    .complete 98283,2
    .mob Carnage
step
    .goto Wetlands,66.02,46.20
    >>Kill |cRXP_ENEMY_Dragonmaw Reclaimer|r, |cRXP_ENEMY_Dragonmaw Infiltrator|r or |cRXP_ENEMY_Dragonmaw Soulbinder|r (elite, bring help). Loot |cRXP_LOOT_Dragonmaw War Banner|r (War Banners)
    >>Kill |cRXP_ENEMY_Crimson Whelp|r, |cRXP_ENEMY_Lost Whelp|r or |cRXP_ENEMY_Red Whelp|r. Loot |cRXP_LOOT_Pristine Crimson Scale|r (Crocs of the Sky)
    .complete 464,1
    .complete 98072,1
    .mob Dragonmaw Reclaimer
    .mob Dragonmaw Infiltrator
    .mob Dragonmaw Soulbinder
    .mob Crimson Whelp
    .mob Lost Whelp
    .mob Red Whelp
step
    .goto Wetlands,38.81,52.39
    >>Talk to |cRXP_FRIENDLY_Prospector Whelgar|r
    .turnin 299 >>Turn in Uncovering the Past
    .target Prospector Whelgar
step
    .goto Wetlands,38.18,50.89
    >>Talk to |cRXP_FRIENDLY_Ormer Ironbraid|r
    .turnin 295 >>Turn in Ormer's Revenge
    .accept 296 >>Accept Ormer's Revenge
    .target Ormer Ironbraid
step
    .goto Wetlands,12.15,63.79
    >>Open |cRXP_PICK_Nord'el|r. Loot |cRXP_LOOT_Nord'el|r (Bloom of the Heavens)
    .complete 98208,1
step
    .goto Wetlands,12.11,64.19
    >>Click |cRXP_PICK_Waterlogged Chest|r
    .turnin 321 >>Turn in Lightforge Iron
    .isOnQuest 321
step
    .goto Wetlands,12.11,64.19
    >>Click |cRXP_PICK_Waterlogged Chest|r
    .accept 324 >>Accept The Lost Ingots
    .isQuestTurnedIn 321
step
    .goto Wetlands,10.22,66.31
    >>Kill |cRXP_ENEMY_Bluegill Raider|r. Loot |cRXP_LOOT_Lightforge Ingot|r (The Lost Ingots)
    .complete 324,1
    .mob Bluegill Raider
    .isOnQuest 324
step
    .goto Wetlands,10.58,60.59
    >>Talk to |cRXP_FRIENDLY_Glorin Steelbrow|r
    .turnin 324 >>Turn in The Lost Ingots
    .target Glorin Steelbrow
    .isOnQuest 324
step
    .goto Wetlands,10.58,60.59
    >>Talk to |cRXP_FRIENDLY_Glorin Steelbrow|r
    .accept 322 >>Accept Blessed Arm
    .target Glorin Steelbrow
    *Blessed Arm: keep it, you turn it in when you go to Grimand Elmore in Stormwind City
    .isQuestTurnedIn 324
step
    .goto Wetlands,10.58,60.59
    >>Talk to |cRXP_FRIENDLY_Glorin Steelbrow|r
    .turnin 292 >>Turn in The Eye of Paleth
    .accept 293 >>Accept Cleansing the Eye
    .target Glorin Steelbrow
    *Cleansing the Eye: keep it, you turn it in when you go to Archbishop Benedictus in Stormwind City
step
    .goto Wetlands,9.86,57.49
    >>Talk to |cRXP_FRIENDLY_Captain Stoutfist|r
    .turnin 464 >>Turn in War Banners
    .target Captain Stoutfist
step
    .goto Wetlands,7.92,55.80
    >>Talk to |cRXP_FRIENDLY_Sylessa Duskwhisper|r
    .turnin 98208 >>Turn in Bloom of the Heavens
    .accept 98209 >>Accept Bloom of the Heavens
    .target Sylessa Duskwhisper
    *Bloom of the Heavens: keep it, you turn it in when you go to Thundris Windweaver in Darkshore
step
    .goto Wetlands,8.55,55.74
    >>Talk to |cRXP_FRIENDLY_James Halloran|r
    .turnin 98072 >>Turn in Crocs of the Sky
    .accept 98240 >>Accept Crimson Crate Delivery
    .target James Halloran
step
    .goto Wetlands,33.26,51.51
    >>Kill |cRXP_ENEMY_Sarltooth|r. Loot |cRXP_LOOT_Sarltooth's Talon|r (Ormer's Revenge)
    .complete 296,1
    .mob Sarltooth
step
    .goto Wetlands,38.18,50.89
    >>Talk to |cRXP_FRIENDLY_Ormer Ironbraid|r
    .turnin 296 >>Turn in Ormer's Revenge
    .target Ormer Ironbraid
step
    .goto Wetlands,49.36,42.13
    >>Talk to |cRXP_FRIENDLY_Howin Kindfeather|r
    .turnin 98246 >>Turn in Trying Times
    .turnin 98240 >>Turn in Crimson Crate Delivery
    .accept 98245 >>Accept Razormaw Needling
    .target Howin Kindfeather
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r
    .turnin 98283 >>Turn in Carnage
    .target Rethiel the Greenwarden
step
    .goto Wetlands,68.68,31.29
    >>Kill |cRXP_ENEMY_Highland Razormaw|r or |cRXP_ENEMY_Elder Razormaw|r. Loot |cRXP_LOOT_Razormaw Incisor|r (Razormaw Needling)
    .complete 98245,1
    .mob Highland Razormaw
    .mob Elder Razormaw
step
    .goto Wetlands,49.36,42.13
    >>Talk to |cRXP_FRIENDLY_Howin Kindfeather|r
    .turnin 98245 >>Turn in Razormaw Needling
    .accept 98291 >>Accept Death to the Dragonmaw
    .target Howin Kindfeather
step
    .goto Wetlands,66.02,46.20
    >>Kill |cRXP_ENEMY_Dragonmaw Soulbinder|r (elite, bring help) (Death to the Dragonmaw)
    >>Kill |cRXP_ENEMY_Dragonmaw Reclaimer|r (elite, bring help) (Death to the Dragonmaw)
    >>Kill |cRXP_ENEMY_Dragonmaw Infiltrator|r (elite, bring help) (Death to the Dragonmaw)
    .complete 98291,2
    .complete 98291,1
    .complete 98291,3
    .mob Dragonmaw Soulbinder
    .mob Dragonmaw Reclaimer
    .mob Dragonmaw Infiltrator
step
    .goto Wetlands,49.36,42.13
    >>Talk to |cRXP_FRIENDLY_Howin Kindfeather|r
    .turnin 98291 >>Turn in Death to the Dragonmaw
    .target Howin Kindfeather
step
    .goto Wetlands,49.36,42.13,0
    >>|cRXP_WARN_The next quests are for level 28 and up. If you're lower, do another zone of your level first|r
    .xp 28
step
    .goto Wetlands,49.36,42.13
    >>Talk to |cRXP_FRIENDLY_Howin Kindfeather|r
    .accept 98297 >>Accept Stopping the Cycle
    .target Howin Kindfeather
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r
    .accept 95646 >>Accept Horrors in the Highland
    .target Rethiel the Greenwarden
    *Horrors in the Highland: a quest of Excavation Site: Wetlands, done there or close by
step
    .goto Wetlands,49.20,60.54
    >>Kill |cRXP_ENEMY_Highland Horror|r (elite, bring help). Loot |cRXP_LOOT_Horrible Rootcore|r (Horrors in the Highland)
    .complete 95646,1
    .mob Highland Horror
step
    .goto Wetlands,38.81,52.39
    >>Talk to |cRXP_FRIENDLY_Prospector Whelgar|r
    .turnin -95810,1 >>Turn in Lost Relic Carry if you have it
    .accept 98216 >>Accept Understanding Our Present
    .target Prospector Whelgar
step
    .goto Wetlands,38.81,52.39
    >>Talk to |cRXP_FRIENDLY_Prospector Whelgar|r
    .accept 98824 >>Accept Prehistoric Prism
    .target Prospector Whelgar
    *Prehistoric Prism: keep it, you turn it in when you go to High Explorer Magellas in Ironforge
    *Prehistoric Prism: a quest of Excavation Site: Wetlands, done there or close by
    *Only if you have done Lost Relic Carry (95810)
    .isQuestTurnedIn 95810
step
    .goto Wetlands,34.36,50.06
    >>Kill |cRXP_ENEMY_Goaz Warder|r (elite, bring help). Loot |cRXP_LOOT_Titanic Keystone|r. You need |cRXP_LOOT_Goaz Stone|r for this, which the quest gives you (Understanding Our Present)
    .complete 98216,1
    .use 279996
    .mob Goaz Warder
step
    .goto Wetlands,9.86,57.49
    >>Talk to |cRXP_FRIENDLY_Captain Stoutfist|r
    .accept 465 >>Accept Nek'rosh's Gambit
    .target Captain Stoutfist
step
    .goto Wetlands,38.81,52.39
    >>Talk to |cRXP_FRIENDLY_Prospector Whelgar|r
    .turnin 98216 >>Turn in Understanding Our Present
    .accept 98310 >>Accept Gleaning Our Future
    .target Prospector Whelgar
step
    .goto Wetlands,47.46,47.01
    >>Click |cRXP_PICK_Dragonmaw Catapult|r
    .turnin 465 >>Turn in Nek'rosh's Gambit
    .accept 474 >>Accept Defeat Nek'rosh
step
    .goto Wetlands,56.37,40.40
    >>Talk to |cRXP_FRIENDLY_Rethiel the Greenwarden|r
    .turnin 95646 >>Turn in Horrors in the Highland
    .target Rethiel the Greenwarden
step
    .goto Wetlands,49.80,18.26
    >>Talk to |cRXP_FRIENDLY_Longbraid the Grim|r
    .accept 304 >>Accept A Grim Task
    .target Longbraid the Grim
step
    .goto Wetlands,49.90,18.24
    >>Talk to |cRXP_FRIENDLY_Rhag Garmason|r
    .accept 631 >>Accept The Thandol Span
    .target Rhag Garmason
step
    .goto Wetlands,51.28,7.95
    >>Click |cRXP_PICK_Ebenezer Rustlocke's Corpse|r
    .turnin 631 >>Turn in The Thandol Span
    .accept 632 >>Accept The Thandol Span
step
    .goto Wetlands,49.90,18.24
    >>Talk to |cRXP_FRIENDLY_Rhag Garmason|r
    .turnin 632 >>Turn in The Thandol Span
    .accept 633 >>Accept The Thandol Span
    .target Rhag Garmason
step
    .goto Wetlands,50.05,18.17
    >>Talk to |cRXP_FRIENDLY_Ashlan Stonesmirk|r
    .accept 88756 >>Accept Bring Back a Bang
    .target Ashlan Stonesmirk
step
    .goto Wetlands,50.44,17.19
    >>Kill |cRXP_ENEMY_Modr|r (elite, bring help). Loot |cRXP_LOOT_Heart of Modr|r. You need |cRXP_LOOT_Goaz Stone|r for this, which the quest gives you (Gleaning Our Future)
    .complete 98310,2
    .use 280394
    .mob Modr
step
    .goto Arathi Highlands,48.79,88.05
    >>Go to |cRXP_PICK_Cache of Explosives|r and do what the quest asks (The Thandol Span)
    .complete 633,1
step
    .goto Wetlands,60.21,23.57
    >>Kill |cRXP_ENEMY_Neru|r (elite, bring help). Loot |cRXP_LOOT_Heart of Neru|r. You need |cRXP_LOOT_Goaz Stone|r for this, which the quest gives you (Gleaning Our Future)
    .complete 98310,4
    .use 280394
    .mob Neru
step
    .goto Wetlands,61.89,26.05
    >>Open |cRXP_PICK_Stolen Explosives|r. Loot |cRXP_LOOT_Stolen Explosives|r (Bring Back a Bang)
    >>Kill |cRXP_ENEMY_Balgaras the Foul|r (elite, bring help). Loot |cRXP_LOOT_Ear of Balgaras|r (A Grim Task)
    .complete 88756,1
    .complete 304,1
    .mob Balgaras the Foul
step
    .goto Wetlands,76.08,45.44
    >>Kill |cRXP_ENEMY_Subdued Dragonspawn|r (elite, bring help) (Stopping the Cycle)
    >>Kill |cRXP_ENEMY_Ados|r (elite, bring help). Loot |cRXP_LOOT_Heart of Ados|r. You need |cRXP_LOOT_Goaz Stone|r for this, which the quest gives you (Gleaning Our Future)
    .complete 98297,1
    .complete 98310,1
    .use 280394
    .mob Subdued Dragonspawn
    .mob Ados
step
    .goto Wetlands,65.96,71.43
    >>Kill |cRXP_ENEMY_Golm|r (elite, bring help). Loot |cRXP_LOOT_Heart of Golm|r. You need |cRXP_LOOT_Goaz Stone|r for this, which the quest gives you (Gleaning Our Future)
    .complete 98310,3
    .use 280394
    .mob Golm
step
    .goto Wetlands,53.51,54.67
    >>Kill |cRXP_ENEMY_Chieftain Nek'rosh|r (elite, bring help). Loot |cRXP_LOOT_Nek'rosh's Head|r (Defeat Nek'rosh)
    .complete 474,1
    .mob Chieftain Nek'rosh
step
    .goto Wetlands,53.49,54.53
    >>Click |cRXP_PICK_Tattered Spellbook|r
    .accept 98223 >>Accept Old Habits
step
    .goto Wetlands,38.81,52.39
    >>Talk to |cRXP_FRIENDLY_Prospector Whelgar|r
    .turnin 98310 >>Turn in Gleaning Our Future
    .accept 98313 >>Accept For Further Study
    .target Prospector Whelgar
    *For Further Study: keep it, you turn it in when you go to Historian Karnik in Ironforge
step
    .goto Wetlands,11.88,58.82
    >>Talk to |cRXP_FRIENDLY_Caitlin Grassman|r
    .turnin -95737,1 >>Turn in Seeking Caitlin if you have it
    .turnin -95809,1 >>Turn in Heartwoven if you have it
    .accept 95647 >>Accept Lost in the Thicket Things
    .target Caitlin Grassman
    *Lost in the Thicket Things: keep it, you turn it in when you go to Ardin Grassman in Excavation Site: Wetlands
    *Lost in the Thicket Things: done inside Excavation Site: Wetlands. Pick it up now, finish it with a group
step
    .goto Wetlands,10.80,60.40
    >>Talk to |cRXP_FRIENDLY_Vincent Hyal|r
    .turnin -1301,1 >>Turn in James Hyal if you have it
    .accept 1302 >>Accept James Hyal (level 30)
    .target Vincent Hyal
    *James Hyal: keep it, you turn it in when you go to Clerk Lendry in Dustwallow Marsh
step
    .goto Wetlands,10.60,60.77
    >>Talk to |cRXP_FRIENDLY_Mikhail|r
    .turnin -1248,1 >>Turn in The Missing Diplomat if you have it
    .target Mikhail
    .isOnQuest 1248
step
    .goto Wetlands,10.60,60.77
    >>Talk to |cRXP_FRIENDLY_Mikhail|r
    .accept 1249 >>Accept The Missing Diplomat
    .target Mikhail
    *Only if you have done The Missing Diplomat (1248, starts in Stormwind City)
    .isQuestTurnedIn 1248
step
    .goto Wetlands,10.54,60.26
    >>Talk to |cRXP_FRIENDLY_Tapoke "Slim" Jahn|r or do what the quest asks there (The Missing Diplomat)
    .complete 1249,1
    .target Tapoke "Slim" Jahn
    .isOnQuest 1249
step
    .goto Wetlands,10.60,60.77
    >>Talk to |cRXP_FRIENDLY_Mikhail|r
    .turnin 1249 >>Turn in The Missing Diplomat
    .target Mikhail
    .isOnQuest 1249
step
    .goto Wetlands,10.54,60.26
    >>Talk to |cRXP_FRIENDLY_Tapoke "Slim" Jahn|r
    .accept 1250 >>Accept The Missing Diplomat
    .target Tapoke "Slim" Jahn
    .isQuestTurnedIn 1249
step
    .goto Wetlands,10.60,60.77
    >>Talk to |cRXP_FRIENDLY_Mikhail|r
    .turnin 1250 >>Turn in The Missing Diplomat
    .target Mikhail
    .isOnQuest 1250
step
    .goto Wetlands,10.60,60.77
    >>Talk to |cRXP_FRIENDLY_Mikhail|r
    .accept 1264 >>Accept The Missing Diplomat
    .target Mikhail
    *The Missing Diplomat: keep it, you turn it in when you go to Commander Samaul in Dustwallow Marsh
    .isQuestTurnedIn 1250
step
    .goto Wetlands,9.96,57.96
    >>Talk to |cRXP_FRIENDLY_Red Jack Flint|r
    .accept 1132 >>Accept Fiora Longears (level 30)
    .target Red Jack Flint
    *Fiora Longears: keep it, you turn it in when you go to Fiora Longears in Dustwallow Marsh
step
    .goto Wetlands,9.86,57.49
    >>Talk to |cRXP_FRIENDLY_Captain Stoutfist|r
    .turnin 98223 >>Turn in Old Habits
    .turnin 474 >>Turn in Defeat Nek'rosh
    .accept 98230 >>Accept This Land Was Their Land
    .target Captain Stoutfist
step
    .goto Wetlands,49.36,42.13
    >>Talk to |cRXP_FRIENDLY_Howin Kindfeather|r
    .turnin 98297 >>Turn in Stopping the Cycle
    .turnin 98230 >>Turn in This Land Was Their Land
    .accept 98300 >>Accept Word to Ironforge
    .target Howin Kindfeather
    *Word to Ironforge: keep it, you turn it in when you go to King Magni Bronzebeard in Ironforge
step
    .goto Wetlands,50.05,18.17
    >>Talk to |cRXP_FRIENDLY_Ashlan Stonesmirk|r
    .turnin 88756 >>Turn in Bring Back a Bang
    .target Ashlan Stonesmirk
step
    .goto Wetlands,49.90,18.24
    >>Talk to |cRXP_FRIENDLY_Rhag Garmason|r
    .turnin 633 >>Turn in The Thandol Span
    .accept 634 >>Accept Plea to the Alliance
    .target Rhag Garmason
    *Plea to the Alliance: keep it, you turn it in when you go to Captain Nials in Arathi Highlands
step
    .goto Wetlands,49.80,18.26
    >>Talk to |cRXP_FRIENDLY_Longbraid the Grim|r
    .turnin 304 >>Turn in A Grim Task
    .target Longbraid the Grim
]])

-- Source: guides/alliance/zones/24_40_Hillsbrad_Foothills.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 21-30
<< Alliance
#name 24-40 Hillsbrad Foothills (A)
#displayname 24-40 Hillsbrad Foothills
#next 30-53 Alterac Mountains (A)

step
    .goto Hillsbrad Foothills,50.57,57.09,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *A King's Tribute: level 28, from Grand Mason Marblesten in Ironforge
    *The Shamed Lieutenant: from Lord Grayson Shadowbreaker in Stormwind City
    *Encrypted Letter: from Syndicate Documents in Alterac Mountains
    *The Ensorcelled Parchment: from Worn Wooden Chest in Alterac Mountains
    *Down the Scarlet Path: from Brother Anton in Desolace
    *An Acquaintance in Southshore: from Brother Nimetz in Stranglethorn Vale
    +On my way
step
    .goto Hillsbrad Foothills,51.19,66.45
    >>Talk to |cRXP_FRIENDLY_Tom "Half-fish" Wilson|r
    .accept 98459 >>Accept A Lack of Virtue
    .target Tom "Half-fish" Wilson
    *A Lack of Virtue: keep it, you turn it in when you go to Bart Tidewater in Wetlands
step
    .goto Hillsbrad Foothills,52.13,58.74,0
    >>|cRXP_WARN_The next quests are for level 24 and up. If you're lower, do another zone of your level first|r
    .xp 24
step
    .goto Hillsbrad Foothills,52.13,58.74
    >>Talk to |cRXP_FRIENDLY_Brewmeister Bilger|r
    .accept 98071 >>Accept Brewer's Trade
    .target Brewmeister Bilger
step
    .goto Hillsbrad Foothills,51.46,58.39
    >>Talk to |cRXP_FRIENDLY_Lieutenant Farren Orinelle|r
    .turnin -98219,1 >>Turn in The Shamed Lieutenant if you have it
    .accept 536 >>Accept Down the Coast (level 25)
    .target Lieutenant Farren Orinelle
step
    .goto Hillsbrad Foothills,46.43,50.20
    >>Talk to |cRXP_FRIENDLY_Captain McManus|r
    .accept 98059 >>Accept Hillsbrad's Hoard
    .target Captain McManus
step
    .goto Hillsbrad Foothills,29.57,42.63
    >>Sealed Company Request delivered to Hillsbrad council (Hillsbrad's Hoard)
    .complete 98059,1
    .use 279386
step
    .goto Hillsbrad Foothills,46.43,50.20
    >>Talk to |cRXP_FRIENDLY_Captain McManus|r
    .turnin 98059 >>Turn in Hillsbrad's Hoard
    .target Captain McManus
step
    .goto Hillsbrad Foothills,41.02,69.49
    >>Kill |cRXP_ENEMY_Torn Fin Tidehunter|r (Down the Coast)
    .complete 536,1
    .mob Torn Fin Tidehunter
step
    .goto Hillsbrad Foothills,43.95,68.65
    >>Kill |cRXP_ENEMY_Torn Fin Oracle|r (Down the Coast)
    .complete 536,2
    .mob Torn Fin Oracle
step
    .goto Hillsbrad Foothills,72.03,80.45
    >>Open |cRXP_PICK_Homebrew Hops|r. Loot |cRXP_LOOT_Sack of Homebrew Hops|r (Brewer's Trade)
    >>Fallrook Varietal delivered to Dun Garok (Brewer's Trade)
    .complete 98071,1
    .complete 98071,2
    .use 279390
step
    .goto Hillsbrad Foothills,52.13,58.74
    >>Talk to |cRXP_FRIENDLY_Brewmeister Bilger|r
    .turnin 98071 >>Turn in Brewer's Trade
    .target Brewmeister Bilger
step
    .goto Hillsbrad Foothills,51.46,58.39
    >>Talk to |cRXP_FRIENDLY_Lieutenant Farren Orinelle|r
    .turnin 536 >>Turn in Down the Coast
    .target Lieutenant Farren Orinelle
step
    .goto Hillsbrad Foothills,51.46,58.39,0
    >>|cRXP_WARN_The next quests are for level 28 and up. If you're lower, do another zone of your level first|r
    .xp 28
step
    .goto Hillsbrad Foothills,51.46,58.39
    >>Talk to |cRXP_FRIENDLY_Lieutenant Farren Orinelle|r
    .accept 559 >>Accept Farren's Proof
    .target Lieutenant Farren Orinelle
step
    .goto Hillsbrad Foothills,48.14,59.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Henry Maleb|r
    .turnin -525,1 >>Turn in Further Mysteries if you have it
    .turnin -510,1 >>Turn in Foreboding Plans if you have it
    .target Magistrate Henry Maleb
    .isOnQuest 525,510
step
    .goto Hillsbrad Foothills,41.02,69.49
    >>Kill |cRXP_ENEMY_Torn Fin Tidehunter|r or |cRXP_ENEMY_Torn Fin Oracle|r. Loot |cRXP_LOOT_Murloc Head|r (Farren's Proof)
    .complete 559,1
    .mob Torn Fin Tidehunter
    .mob Torn Fin Oracle
step
    .goto Hillsbrad Foothills,48.33,60.03
    >>Talk to |cRXP_FRIENDLY_Emissary Jacques|r
    .accept 92432 >>Accept An Alarming Request (level 30)
    .target Emissary Jacques
    *An Alarming Request: keep it, you turn it in when you go to Image of Archmage Modera in Silverpine Forest
    *An Alarming Request: needed for quests in City of Dalaran
step
    .goto Hillsbrad Foothills,50.35,59.05
    >>Talk to |cRXP_FRIENDLY_Phin Odelic|r
    .turnin -661,1 >>Turn in Hints of a New Plague? if you have it
    .accept 659 >>Accept Hints of a New Plague? (level 30)
    .target Phin Odelic
    *Hints of a New Plague?: keep it, you turn it in when you go to Quae in Arathi Highlands
step
    .goto Hillsbrad Foothills,51.46,58.39
    >>Talk to |cRXP_FRIENDLY_Lieutenant Farren Orinelle|r
    .turnin 559 >>Turn in Farren's Proof
    .accept 560 >>Accept Farren's Proof
    .target Lieutenant Farren Orinelle
step
    .goto Hillsbrad Foothills,49.47,58.73
    >>Talk to |cRXP_FRIENDLY_Marshal Redpath|r
    .turnin 560 >>Turn in Farren's Proof
    .accept 561 >>Accept Farren's Proof
    .target Marshal Redpath
step
    .goto Hillsbrad Foothills,51.46,58.39
    >>Talk to |cRXP_FRIENDLY_Lieutenant Farren Orinelle|r
    .turnin 561 >>Turn in Farren's Proof
    .accept 562 >>Accept Stormwind Ho!
    .target Lieutenant Farren Orinelle
step
    .goto Hillsbrad Foothills,51.57,58.57
    >>Talk to |cRXP_FRIENDLY_Barkeep Kelly|r
    .accept 98463 >>Accept Talk of the Town
    .target Barkeep Kelly
    *Talk of the Town: keep it, you turn it in when you go to Nixxrax Fillamug in Stranglethorn Vale
step
    .goto Hillsbrad Foothills,51.89,58.68
    >>Talk to |cRXP_FRIENDLY_Chef Jessen|r
    .accept 555 >>Accept Soothing Turtle Bisque
    .target Chef Jessen
step
    .goto Hillsbrad Foothills,52.13,58.74
    >>Talk to |cRXP_FRIENDLY_Brewmeister Bilger|r
    .turnin -647,1 >>Turn in MacKreel's Moonshine if you have it
    .target Brewmeister Bilger
    .isOnQuest 647
step
    .goto Hillsbrad Foothills,57.24,68.35
    >>Kill |cRXP_ENEMY_Daggerspine Siren|r (Stormwind Ho!)
    >>Kill |cRXP_ENEMY_Daggerspine Shorehunter|r (Stormwind Ho!)
    .complete 562,2
    .complete 562,1
    .mob Daggerspine Siren
    .mob Daggerspine Shorehunter
step
    .goto Hillsbrad Foothills,55.91,57.08
    >>Kill |cRXP_ENEMY_Snapjaw|r. Loot |cRXP_LOOT_Turtle Meat|r (Soothing Turtle Bisque)
    .complete 555,1
    .mob Snapjaw
step
    .goto Hillsbrad Foothills,52.42,55.96
    >>Talk to |cRXP_FRIENDLY_Darren Malvew|r
    .accept 564 >>Accept Costly Menace (level 30)
    .target Darren Malvew
step
    .goto Hillsbrad Foothills,49.43,55.53
    >>Talk to |cRXP_FRIENDLY_Bartolo Ginsetti|r
    .accept 565 >>Accept Bartolo's Yeti Fur Cloak (level 29)
    .target Bartolo Ginsetti
step
    .goto Hillsbrad Foothills,48.94,55.03,0
    >>Bring |cRXP_LOOT_Hillman's Cloak|r: from the auction house, a vendor or a profession (Bartolo's Yeti Fur Cloak)
    >>Bring |cRXP_LOOT_Bolt of Woolen Cloth|r: from the auction house, a vendor or a profession (Bartolo's Yeti Fur Cloak)
    .complete 565,3
    .complete 565,1
step
    .goto Hillsbrad Foothills,48.94,55.03
    >>Buy |cRXP_LOOT_Soothing Spices|r from |cRXP_FRIENDLY_Micha Yance|r (Soothing Turtle Bisque)
    >>Buy |cRXP_LOOT_Fine Thread|r from |cRXP_FRIENDLY_Micha Yance|r (Bartolo's Yeti Fur Cloak)
    .complete 555,2
    .complete 565,2
    .target Micha Yance
step
    .goto Hillsbrad Foothills,38.80,24.62
    >>Kill |cRXP_ENEMY_Mountain Lion|r (Costly Menace)
    .complete 564,1
    .mob Mountain Lion
step
    .goto Alterac Mountains,37.12,90.07
    >>Kill |cRXP_ENEMY_Hulking Mountain Lion|r (Costly Menace)
    .complete 564,2
    .mob Hulking Mountain Lion
step
    .goto Hillsbrad Foothills,43.54,30.19
    >>Open |cRXP_PICK_Alterac Granite|r. Loot |cRXP_LOOT_Alterac Granite|r (A King's Tribute)
    *A King's Tribute: keep it, you turn it in when you go to Grand Mason Marblesten in Ironforge
    .complete 689,1
    .isOnQuest 689
step
    .goto Hillsbrad Foothills,44.55,29.36
    >>Kill |cRXP_ENEMY_Cave Yeti|r or |cRXP_ENEMY_Ferocious Yeti|r. Loot |cRXP_LOOT_Yeti Fur|r (Bartolo's Yeti Fur Cloak)
    .complete 565,4
    .mob Cave Yeti
    .mob Ferocious Yeti
step
    .goto Hillsbrad Foothills,49.43,55.53
    >>Talk to |cRXP_FRIENDLY_Bartolo Ginsetti|r
    .turnin 565 >>Turn in Bartolo's Yeti Fur Cloak
    .target Bartolo Ginsetti
step
    .goto Hillsbrad Foothills,52.42,55.96
    >>Talk to |cRXP_FRIENDLY_Darren Malvew|r
    .turnin 564 >>Turn in Costly Menace
    .target Darren Malvew
step
    .goto Hillsbrad Foothills,51.89,58.68
    >>Talk to |cRXP_FRIENDLY_Chef Jessen|r
    .turnin 555 >>Turn in Soothing Turtle Bisque
    .target Chef Jessen
step
    .goto Hillsbrad Foothills,51.46,58.39
    >>Talk to |cRXP_FRIENDLY_Lieutenant Farren Orinelle|r
    .turnin 562 >>Turn in Stormwind Ho!
    .accept 563 >>Accept Reassignment
    .target Lieutenant Farren Orinelle
    *Reassignment: keep it, you turn it in when you go to Major Samuelson in Stormwind City
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r
    .turnin -511,1 >>Turn in Encrypted Letter if you have it
    .target Loremaster Dibbs
    .isOnQuest 511
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r
    .accept 514 >>Accept Letter to Stormpike (level 30)
    .target Loremaster Dibbs
    *Letter to Stormpike: keep it, you turn it in when you go to Prospector Stormpike in Ironforge
    *Only if you have done Encrypted Letter (511, starts in Alterac Mountains)
    .isQuestTurnedIn 511
step
    .goto Hillsbrad Foothills,50.57,57.09,0
    >>|cRXP_WARN_The next quests are for level 35 and up. If you're lower, do another zone of your level first|r
    .xp 35
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r
    .turnin -538,1 >>Turn in Southshore if you have it
    .turnin -540,1 >>Turn in Preserving Knowledge if you have it
    .target Loremaster Dibbs
    .isOnQuest 538,540
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r
    .accept 542 >>Accept Return to Milton
    .target Loremaster Dibbs
    *Return to Milton: keep it, you turn it in when you go to Milton Sheaf in Stormwind City
    *Only if you have done Preserving Knowledge (540, starts in Hillsbrad Foothills)
    .isQuestTurnedIn 540
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r
    .turnin -551,1 >>Turn in The Ensorcelled Parchment if you have it
    .target Loremaster Dibbs
    .isOnQuest 551
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r
    .accept 554 >>Accept Stormpike's Deciphering
    .target Loremaster Dibbs
    *Stormpike's Deciphering: keep it, you turn it in when you go to Prospector Stormpike in Ironforge
    *Only if you have done The Ensorcelled Parchment (551, starts in Alterac Mountains)
    .isQuestTurnedIn 551
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r
    .turnin -95786,1 >>Turn in An Acquaintance in Southshore if you have it
    .target Loremaster Dibbs
    .isOnQuest 95786
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r
    .accept 95787 >>Accept Take Two With Water
    .target Loremaster Dibbs
    *Take Two With Water: done inside The Drowned City. Pick it up now, finish it with a group
    *Only if you have done An Acquaintance in Southshore (95786, starts in Stranglethorn Vale)
    .isQuestTurnedIn 95786
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r
    .accept 95788 >>Accept Magics of the Drowned City
    .target Loremaster Dibbs
    *Magics of the Drowned City: done inside The Drowned City. Pick it up now, finish it with a group
    *Only if you have done An Acquaintance in Southshore (95786, starts in Stranglethorn Vale)
    .isQuestTurnedIn 95786
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r
    .accept 95798 >>Accept The Web of Magic
    .target Loremaster Dibbs
    *The Web of Magic: keep it, you turn it in when you go to Abra Cadabra in Alterac Mountains
    .isQuestTurnedIn 95788
step
    .goto Hillsbrad Foothills,50.57,57.09
    >>Talk to |cRXP_FRIENDLY_Loremaster Dibbs|r
    .accept 95799 >>Accept Findings for the Explorer's League
    .target Loremaster Dibbs
    *Findings for the Explorer's League: keep it, you turn it in when you go to Historian Karnik in Ironforge
    .isQuestTurnedIn 95787
step
    .goto Hillsbrad Foothills,51.47,58.35
    >>Talk to |cRXP_FRIENDLY_Raleigh the Devout|r
    .turnin -1052,1 >>Turn in Down the Scarlet Path if you have it
    .target Raleigh the Devout
    .isOnQuest 1052
step
    .goto Hillsbrad Foothills,51.47,58.35
    >>Talk to |cRXP_FRIENDLY_Raleigh the Devout|r
    .accept 1053 >>Accept In the Name of the Light
    .target Raleigh the Devout
    *In the Name of the Light: done inside Scarlet Monastery. Pick it up now, finish it with a group
    *Only if you have done Down the Scarlet Path (1052, starts in Desolace)
    .isQuestTurnedIn 1052
step
    .goto Hillsbrad Foothills,50.06,57.91
    >>Kill |cRXP_ENEMY_Shadowy Assassin|r until you get |cRXP_LOOT_Assassin's Contract|r, then use it to start the quest
    .mob Shadowy Assassin
    .collect 3668,1,522
    .use 3668
    .accept 522 >>Accept Assassin's Contract
step
    .goto Hillsbrad Foothills,48.14,59.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Henry Maleb|r
    .turnin 522 >>Turn in Assassin's Contract
    .target Magistrate Henry Maleb
]])

-- Source: guides/alliance/zones/27_53_Dustwallow_Marsh.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 21-30
<< Alliance
#name 27-53 Dustwallow Marsh (A)
#displayname 27-53 Dustwallow Marsh
#next 40-51 The Hinterlands (A)

step
    .goto Dustwallow Marsh,31.11,66.14,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Our Man in Theramore: level 50, from Master Mathias Shaw in Stormwind City
    *Fiora Longears: from Red Jack Flint in Wetlands
    *The Missing Diplomat: from Mikhail in Wetlands
    *James Hyal: from Vincent Hyal in Wetlands
    *Morgan Stern: from Angus Stern in Stormwind City
    *Cortello's Riddle: from A Soggy Scroll in Swamp of Sorrows
    +On my way
step
    .goto Dustwallow Marsh,66.46,45.15
    >>Talk to |cRXP_FRIENDLY_Fiora Longears|r
    .turnin -1132,1 >>Turn in Fiora Longears if you have it
    .accept 1133 >>Accept Journey to Astranaar
    .target Fiora Longears
    *Journey to Astranaar: keep it, you turn it in when you go to Shindrell Swiftfire in Ashenvale
step
    .goto Dustwallow Marsh,66.46,45.15,0
    >>|cRXP_WARN_The next quests are for level 27 and up. If you're lower, do another zone of your level first|r
    .xp 27
step
    .goto Dustwallow Marsh,66.46,45.15
    >>Talk to |cRXP_FRIENDLY_Fiora Longears|r
    .accept 1135 >>Accept Highperch Venom
    .target Fiora Longears
step
    .goto Dustwallow Marsh,66.34,45.47,0
    >>|cRXP_WARN_The next quests are for level 32 and up. If you're lower, do another zone of your level first|r
    .xp 32
step
    .goto Dustwallow Marsh,66.34,45.47
    >>Talk to |cRXP_FRIENDLY_Morgan Stern|r
    .turnin -1260,1 >>Turn in Morgan Stern if you have it
    .accept 1204 >>Accept Mudrock Soup and Bugs (level 33)
    .target Morgan Stern
step
    .goto Dustwallow Marsh,66.15,46.07
    >>Talk to |cRXP_FRIENDLY_Guard Byron|r
    .accept 1282 >>Accept They Call Him Smiling Jim
    .target Guard Byron
step
    .goto Dustwallow Marsh,68.02,48.71
    >>Talk to |cRXP_FRIENDLY_Commander Samaul|r
    .turnin -1264,1 >>Turn in The Missing Diplomat if you have it
    .target Commander Samaul
    .isOnQuest 1264
step
    .goto Dustwallow Marsh,68.02,48.71
    >>Talk to |cRXP_FRIENDLY_Commander Samaul|r
    .accept 1265 >>Accept The Missing Diplomat
    .target Commander Samaul
    *Only if you have done The Missing Diplomat (1264, starts in Wetlands)
    .isQuestTurnedIn 1264
step
    .goto Dustwallow Marsh,68.21,48.62
    >>Talk to |cRXP_FRIENDLY_Captain Garran Vimes|r
    .turnin 1282 >>Turn in They Call Him Smiling Jim
    .target Captain Garran Vimes
step
    .goto Dustwallow Marsh,67.88,48.24
    >>Talk to |cRXP_FRIENDLY_Clerk Lendry|r
    .turnin -1302,1 >>Turn in James Hyal if you have it
    .target Clerk Lendry
    .isOnQuest 1302
step
    .goto Dustwallow Marsh,59.92,40.90
    >>Sentry Point explored (The Missing Diplomat)
    .complete 1265,1
    .isOnQuest 1265
step
    .goto Dustwallow Marsh,55.44,26.27
    >>Talk to |cRXP_FRIENDLY_"Swamp Eye" Jarl|r
    .accept 1218 >>Accept Soothing Spices
    .target "Swamp Eye" Jarl
step
    .goto Dustwallow Marsh,55.44,25.92
    >>Click |cRXP_PICK_Loose Dirt|r
    .accept 1219 >>Accept The Orc Report
step
    .goto Dustwallow Marsh,35.15,38.26
    >>Talk to |cRXP_FRIENDLY_Mudcrush Durtfeet|r
    .accept 1177 >>Accept Hungry!
    .target Mudcrush Durtfeet
step
    .goto Dustwallow Marsh,29.70,47.64
    >>Click |cRXP_PICK_Hoofprints|r
    .accept 1284 >>Accept Suspicious Hoofprints
step
    .goto Dustwallow Marsh,29.63,48.62
    >>Click |cRXP_PICK_Black Shield|r
    .accept 1253 >>Accept The Black Shield
step
    .goto Thousand Needles,16.21,41.61
    >>Kill |cRXP_ENEMY_Highperch Wyvern|r, |cRXP_ENEMY_Highperch Consort|r or |cRXP_ENEMY_Heartrazor|r (elite, bring help). Loot |cRXP_LOOT_Highperch Venom Sac|r (Highperch Venom)
    .complete 1135,1
    .mob Highperch Wyvern
    .mob Highperch Consort
    .mob Heartrazor
step
    .goto Dustwallow Marsh,59.40,53.20
    >>Kill |cRXP_ENEMY_Mudrock Snapjaw|r, |cRXP_ENEMY_Mudrock Borer|r or |cRXP_ENEMY_Mudrock Burrower|r. Loot |cRXP_LOOT_Forked Mudrock Tongue|r (Mudrock Soup and Bugs)
    .complete 1204,1
    .mob Mudrock Snapjaw
    .mob Mudrock Borer
    .mob Mudrock Burrower
step
    .goto Dustwallow Marsh,65.00,47.00
    >>Talk to |cRXP_FRIENDLY_Theramore Lieutenant|r
    .turnin 1219 >>Turn in The Orc Report
    .accept 1220 >>Accept Captain Vimes
    .target Theramore Lieutenant
step
    .goto Dustwallow Marsh,68.21,48.62
    >>Talk to |cRXP_FRIENDLY_Captain Garran Vimes|r
    .turnin 1284 >>Turn in Suspicious Hoofprints
    .turnin 1220 >>Turn in Captain Vimes
    .turnin 1253 >>Turn in The Black Shield
    .accept 1319 >>Accept The Black Shield
    .target Captain Garran Vimes
step
    .goto Dustwallow Marsh,66.42,49.26
    >>Talk to |cRXP_FRIENDLY_Archmage Tervosh|r
    .turnin 1265 >>Turn in The Missing Diplomat
    .target Archmage Tervosh
    .isOnQuest 1265
step
    .goto Dustwallow Marsh,66.42,49.26
    >>Talk to |cRXP_FRIENDLY_Archmage Tervosh|r
    .accept 1266 >>Accept The Missing Diplomat
    .target Archmage Tervosh
    .isQuestTurnedIn 1265
step
    .goto Dustwallow Marsh,64.75,50.43
    >>Talk to |cRXP_FRIENDLY_Caz Twosprocket|r
    .turnin 1319 >>Turn in The Black Shield
    .accept 1320 >>Accept The Black Shield
    .target Caz Twosprocket
step
    .goto Dustwallow Marsh,66.44,51.46
    >>Buy |cRXP_LOOT_Soothing Spices|r from |cRXP_FRIENDLY_Helenia Olden|r (Soothing Spices)
    .complete 1218,1
    .target Helenia Olden
step
    .goto Dustwallow Marsh,68.21,48.62
    >>Talk to |cRXP_FRIENDLY_Captain Garran Vimes|r
    .turnin 1320 >>Turn in The Black Shield
    .target Captain Garran Vimes
step
    .goto Dustwallow Marsh,66.46,45.15
    >>Talk to |cRXP_FRIENDLY_Fiora Longears|r
    .turnin 1135 >>Turn in Highperch Venom
    .target Fiora Longears
step
    .goto Dustwallow Marsh,57.40,20.20
    >>Kill |cRXP_ENEMY_Mirefin Murloc|r, |cRXP_ENEMY_Mirefin Puddlejumper|r or |cRXP_ENEMY_Mirefin Coastrunner|r. Loot |cRXP_LOOT_Mirefin Head|r (Hungry!)
    .complete 1177,1
    .mob Mirefin Murloc
    .mob Mirefin Puddlejumper
    .mob Mirefin Coastrunner
step
    .goto Dustwallow Marsh,57.20,20.80
    >>Click |cRXP_PICK_Waterlogged Book|r
    .accept 79952 >>Accept RwlRwlRwlRwl!
step
    .goto Dustwallow Marsh,57.20,20.80
    >>Open |cRXP_PICK_Waterlogged Book|r. Loot |cRXP_LOOT_RwlRwlRwlRwl!|r (RwlRwlRwlRwl!)
    *RwlRwlRwlRwl!: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 79952,1
step
    .goto Dustwallow Marsh,55.44,26.27
    >>Talk to |cRXP_FRIENDLY_"Swamp Eye" Jarl|r
    .turnin 1218 >>Turn in Soothing Spices
    .accept 1206 >>Accept Jarl Needs Eyes
    .target "Swamp Eye" Jarl
step
    .goto Dustwallow Marsh,45.24,24.65
    >>Talk to |cRXP_FRIENDLY_Private Hendel|r
    .turnin 1266 >>Turn in The Missing Diplomat
    .target Private Hendel
    .isOnQuest 1266
step
    .goto Dustwallow Marsh,45.24,24.65
    >>Talk to |cRXP_FRIENDLY_Private Hendel|r
    .accept 1324 >>Accept The Missing Diplomat
    .target Private Hendel
    .isQuestTurnedIn 1266
step
    .goto Dustwallow Marsh,45.24,24.65
    >>Talk to |cRXP_FRIENDLY_Private Hendel|r again (The Missing Diplomat)
    .complete 1324,1
    .target Private Hendel
    .isOnQuest 1324
step
    .goto Dustwallow Marsh,35.15,38.26
    >>Talk to |cRXP_FRIENDLY_Mudcrush Durtfeet|r
    .turnin 1177 >>Turn in Hungry!
    .target Mudcrush Durtfeet
step
    .goto Dustwallow Marsh,32.32,22.29
    >>Kill |cRXP_ENEMY_Darkmist Silkspinner|r, |cRXP_ENEMY_Darkmist Spider|r or |cRXP_ENEMY_Darkmist Lurker|r. Loot |cRXP_LOOT_Unpopped Darkmist Eye|r (Jarl Needs Eyes)
    .complete 1206,1
    .mob Darkmist Silkspinner
    .mob Darkmist Spider
    .mob Darkmist Lurker
step
    .goto Dustwallow Marsh,46.88,17.52
    >>Talk to |cRXP_FRIENDLY_"Stinky" Ignatz|r
    .accept 1222 >>Accept Stinky's Escape
    .target "Stinky" Ignatz
step
    .goto Dustwallow Marsh,48.87,24.58
    >>Help Stinky find Bogbean Leaves (Stinky's Escape)
    .complete 1222,1
step
    .goto Dustwallow Marsh,55.44,26.27
    >>Talk to |cRXP_FRIENDLY_"Swamp Eye" Jarl|r
    .turnin 1206 >>Turn in Jarl Needs Eyes
    .accept 1203 >>Accept Jarl Needs a Blade
    .target "Swamp Eye" Jarl
step
    .goto Dustwallow Marsh,55.44,26.27,0
    >>Bring |cRXP_LOOT_Moonsteel Broadsword|r: from the auction house, a vendor or a profession (Jarl Needs a Blade)
    .complete 1203,1
step
    .goto Dustwallow Marsh,55.44,26.27
    >>Talk to |cRXP_FRIENDLY_"Swamp Eye" Jarl|r
    .turnin 1203 >>Turn in Jarl Needs a Blade
    .target "Swamp Eye" Jarl
step
    .goto Dustwallow Marsh,66.42,49.26
    >>Talk to |cRXP_FRIENDLY_Archmage Tervosh|r
    .turnin 1324 >>Turn in The Missing Diplomat
    .target Archmage Tervosh
    .isOnQuest 1324
step
    .goto Dustwallow Marsh,66.27,49.04
    >>Talk to |cRXP_FRIENDLY_Lady Jaina Proudmoore|r
    .accept 1267 >>Accept The Missing Diplomat
    .target Lady Jaina Proudmoore
    .isQuestTurnedIn 1324
step
    .goto Dustwallow Marsh,66.27,49.04
    >>Talk to |cRXP_FRIENDLY_Lady Jaina Proudmoore|r
    .turnin 1267 >>Turn in The Missing Diplomat
    .target Lady Jaina Proudmoore
    .isOnQuest 1267
step
    .goto Dustwallow Marsh,66.34,45.47
    >>Talk to |cRXP_FRIENDLY_Morgan Stern|r
    .turnin 1204 >>Turn in Mudrock Soup and Bugs
    .turnin 1222 >>Turn in Stinky's Escape
    .target Morgan Stern
step
    .goto Dustwallow Marsh,66.34,45.47,0
    >>|cRXP_WARN_The next quests are for level 37 and up. If you're lower, do another zone of your level first|r
    .xp 37
step
    .goto Dustwallow Marsh,66.34,45.47
    >>Talk to |cRXP_FRIENDLY_Morgan Stern|r
    .accept 1258 >>Accept ... and Bugs
    .target Morgan Stern
step
    .goto Dustwallow Marsh,65.50,45.39
    >>Talk to |cRXP_FRIENDLY_Guard Jameson|r
    .accept 98233 >>Accept Sword in the Slime
    .target Guard Jameson
step
    .goto Dustwallow Marsh,51.81,54.62
    >>Kill |cRXP_ENEMY_Corrosive Swamp Ooze|r. Loot |cRXP_LOOT_Jameson's Training Sword|r (Sword in the Slime)
    .complete 98233,1
    .mob Corrosive Swamp Ooze
step
    .goto Dustwallow Marsh,29.83,48.24
    >>Click |cRXP_PICK_Theramore Guard Badge|r
    .accept 1252 >>Accept Lieutenant Paval Reethe
step
    .goto Dustwallow Marsh,65.50,45.39
    >>Talk to |cRXP_FRIENDLY_Guard Jameson|r
    .turnin 98233 >>Turn in Sword in the Slime
    .target Guard Jameson
step
    .goto Dustwallow Marsh,68.21,48.62
    >>Talk to |cRXP_FRIENDLY_Captain Garran Vimes|r
    .turnin 1252 >>Turn in Lieutenant Paval Reethe
    .accept 1259 >>Accept Lieutenant Paval Reethe
    .target Captain Garran Vimes
step
    .goto Dustwallow Marsh,68.05,48.11
    >>Talk to |cRXP_FRIENDLY_Adjutant Tesoran|r
    .turnin 1259 >>Turn in Lieutenant Paval Reethe
    .accept 1285 >>Accept Daelin's Men
    .target Adjutant Tesoran
step
    .goto Dustwallow Marsh,68.21,48.62
    >>Talk to |cRXP_FRIENDLY_Captain Garran Vimes|r
    .turnin 1285 >>Turn in Daelin's Men
    .accept 1286 >>Accept The Deserters
    .target Captain Garran Vimes
step
    .goto Dustwallow Marsh,36.09,54.31
    >>Talk to |cRXP_FRIENDLY_Balos Jacken|r
    .turnin 1286 >>Turn in The Deserters
    .accept 1287 >>Accept The Deserters
    .target Balos Jacken
step
    .goto Dustwallow Marsh,68.21,48.62
    >>Talk to |cRXP_FRIENDLY_Captain Garran Vimes|r
    .turnin 1287 >>Turn in The Deserters
    .target Captain Garran Vimes
step
    .goto Dustwallow Marsh,46.06,57.09,0
    >>|cRXP_WARN_The next quests are for level 41 and up. If you're lower, do another zone of your level first|r
    .xp 41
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
    .goto Swamp of Sorrows,91.20,89.80
    >>Kill |cRXP_ENEMY_Monstrous Crawler|r or |cRXP_ENEMY_Silt Crawler|r. Loot |cRXP_LOOT_Pristine Crawler Leg|r (... and Bugs)
    .complete 1258,1
    .mob Monstrous Crawler
    .mob Silt Crawler
step
    .goto Dustwallow Marsh,66.34,45.47
    >>Talk to |cRXP_FRIENDLY_Morgan Stern|r
    .turnin 1258 >>Turn in ... and Bugs
    .target Morgan Stern
step
    .goto Dustwallow Marsh,66.21,45.08,0
    >>|cRXP_WARN_The next quests are for level 50 and up. If you're lower, do another zone of your level first|r
    .xp 50
step
    .goto Dustwallow Marsh,66.21,45.08
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r or do what the quest asks there (Our Man in Theramore)
    .complete 95194,1
    .target Sully McCleary
    .isOnQuest 95194
step
    .goto Dustwallow Marsh,66.21,45.08
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .turnin 95194 >>Turn in Our Man in Theramore
    .target Sully McCleary
    .isOnQuest 95194
step
    .goto Dustwallow Marsh,66.21,45.08
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .accept 95196 >>Accept Watch Yer Back
    .target Sully McCleary
    *Watch Yer Back: needed for quests in Alcaz Prison
    .isQuestTurnedIn 95194
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .turnin -95263,1 >>Turn in Somber News if you have it
    .target Sully McCleary
    .isOnQuest 95263
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .accept 95264 >>Accept Shaw Needs To Know
    .target Sully McCleary
    *Shaw Needs To Know: keep it, you turn it in when you go to Master Mathias Shaw in Stormwind City
    *Only if you have done Somber News (95263)
    .isQuestTurnedIn 95263
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r again (Watch Yer Back)
    .complete 95196,1
    .target Sully McCleary
    .isOnQuest 95196
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .turnin 95196 >>Turn in Watch Yer Back
    .target Sully McCleary
    .isOnQuest 95196
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .accept 95198 >>Accept The Return of the King?
    .target Sully McCleary
    *The Return of the King?: needed for quests in Alcaz Prison
    .isQuestTurnedIn 95196
step
    .goto Dustwallow Marsh,66.34,49.44
    >>Go to |cRXP_PICK_Theramore Guard|r and do what the quest asks (The Return of the King?)
    .complete 95198,1
    .use 269000
    .target Theramore Guard
    .isOnQuest 95198
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .turnin 95198 >>Turn in The Return of the King?
    .target Sully McCleary
    .isOnQuest 95198
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .accept 95262 >>Accept The Secret Prison
    .target Sully McCleary
    *The Secret Prison: keep it, you turn it in when you go to Perfumed Note in Alcaz Prison
    *The Secret Prison: done inside Alcaz Prison. Pick it up now, finish it with a group
    .isQuestTurnedIn 95198
step
    .goto Dustwallow Marsh,63.45,42.33
    >>Talk to |cRXP_FRIENDLY_Sully McCleary|r
    .accept 96381 >>Accept A Bit of Wet Work
    .target Sully McCleary
    *A Bit of Wet Work: done inside Alcaz Prison. Pick it up now, finish it with a group
    .isQuestTurnedIn 95198
]])

-- Source: guides/alliance/zones/28_44_Arathi_Highlands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 21-30
<< Alliance
#name 28-44 Arathi Highlands (A)
#displayname 28-44 Arathi Highlands
#next 40-51 The Hinterlands (A)

step
    .goto Arathi Highlands,32.27,28.30,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *No Honor Among Thieves: level 37, from Tokal in Stranglethorn Vale
    *Summoning the Princess: level 47, from Theldurin the Lost in Badlands
    *Eagle's Fist: from Carved Figurine in Loch Modan
    *Hints of a New Plague?: from Phin Odelic in Hillsbrad Foothills
    *Malin's Request: from Archmage Malin in Stormwind City
    *Sunken Treasure: from Fleet Master Seahorn in Stranglethorn Vale
    +On my way
step
    .goto Arathi Highlands,44.29,92.88
    >>Open |cRXP_PICK_Waterlogged Letter|r until you get |cRXP_LOOT_Waterlogged Envelope|r, then use it to start the quest
    .collect 4433,1,637
    .use 4433
    .accept 637 >>Accept Sully Balloo's Letter
    *Sully Balloo's Letter: keep it, you turn it in when you go to Sara Balloo in Ironforge
step
    .goto Arathi Highlands,43.24,92.64
    >>Talk to |cRXP_FRIENDLY_Foggy MacKreel|r
    .accept 647 >>Accept MacKreel's Moonshine
    .target Foggy MacKreel
    *MacKreel's Moonshine: keep it, you turn it in when you go to Brewmeister Bilger in Hillsbrad Foothills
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
    .goto Arathi Highlands,45.83,47.56
    >>Talk to |cRXP_FRIENDLY_Captain Nials|r
    .turnin -634,1 >>Turn in Plea to the Alliance if you have it
    .target Captain Nials
    .isOnQuest 634
step
    .goto Arathi Highlands,45.83,47.56,0
    >>|cRXP_WARN_The next quests are for level 30 and up. If you're lower, do another zone of your level first|r
    .xp 30
step
    .goto Arathi Highlands,45.83,47.56
    >>Talk to |cRXP_FRIENDLY_Captain Nials|r
    .accept 681 >>Accept Northfold Manor
    .target Captain Nials
step
    .goto Arathi Highlands,46.65,47.01
    >>Talk to |cRXP_FRIENDLY_Skuerto|r
    .turnin -690,1 >>Turn in Malin's Request if you have it
    .target Skuerto
    .isOnQuest 690
step
    .goto Arathi Highlands,46.20,47.75
    >>Talk to |cRXP_FRIENDLY_Apprentice Kryten|r
    .accept 691 >>Accept Worth Its Weight in Gold
    .target Apprentice Kryten
step
    .goto Arathi Highlands,30.97,29.79
    >>Kill |cRXP_ENEMY_Syndicate Highwayman|r (Northfold Manor)
    .complete 681,1
    .mob Syndicate Highwayman
step
    .goto Arathi Highlands,32.27,28.30
    >>Kill |cRXP_ENEMY_Syndicate Highwayman|r, |cRXP_ENEMY_Syndicate Mercenary|r or |cRXP_ENEMY_Syndicate Pathstalker|r until you get |cRXP_LOOT_Pendant of Myzrael|r, then use it to start the quest
    .mob Syndicate Highwayman
    .mob Syndicate Mercenary
    .mob Syndicate Pathstalker
    .collect 4614,1,635
    .use 4614
    .accept 635 >>Accept Crystal in the Mountains
step
    .goto Arathi Highlands,32.47,26.75
    >>Kill |cRXP_ENEMY_Syndicate Mercenary|r (Northfold Manor)
    .complete 681,2
    .mob Syndicate Mercenary
step
    .goto Arathi Highlands,62.50,33.73
    >>Click |cRXP_PICK_Shards of Myzrael|r
    .turnin 635 >>Turn in Crystal in the Mountains
step
    .goto Arathi Highlands,60.18,53.85
    >>Talk to |cRXP_FRIENDLY_Quae|r
    .turnin -659,1 >>Turn in Hints of a New Plague? if you have it
    .target Quae
    .isOnQuest 659
step
    .goto Arathi Highlands,60.18,53.85
    >>Talk to |cRXP_FRIENDLY_Quae|r
    .accept 658 >>Accept Hints of a New Plague?
    .target Quae
    *Only if you have done Hints of a New Plague? (659, starts in Hillsbrad Foothills)
    .isQuestTurnedIn 659
step
    .goto Arathi Highlands,71.20,65.91
    >>Kill |cRXP_ENEMY_Witherbark Witch Doctor|r. Loot |cRXP_LOOT_Witherbark Medicine Pouch|r (Worth Its Weight in Gold)
    .complete 691,2
    .mob Witherbark Witch Doctor
step
    .goto Arathi Highlands,73.60,65.20
    >>Click |cRXP_PICK_Scrolls|r
    .accept 79949 >>Accept A Web of Lies: Debunking Myths and Legends
step
    .goto Arathi Highlands,73.60,65.20
    >>Open |cRXP_PICK_Scrolls|r. Loot |cRXP_LOOT_A Web of Lies: Debunking Myths and Legends|r (A Web of Lies: Debunking Myths and Legends)
    *A Web of Lies: Debunking Myths and Legends: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 79949,1
step
    .goto Arathi Highlands,68.29,80.06
    >>Kill |cRXP_ENEMY_Witherbark Headhunter|r, |cRXP_ENEMY_Witherbark Shadow Hunter|r or |cRXP_ENEMY_Zalas Witherbark|r. Loot |cRXP_LOOT_Witherbark Tusk|r (Worth Its Weight in Gold)
    >>Kill |cRXP_ENEMY_Witherbark Shadow Hunter|r. Loot |cRXP_LOOT_Shadow Hunter Knife|r (Worth Its Weight in Gold)
    .complete 691,1
    .complete 691,3
    .mob Witherbark Headhunter
    .mob Witherbark Shadow Hunter
    .mob Zalas Witherbark
step
    .goto Arathi Highlands,52.47,61.53
    >>Kill |cRXP_ENEMY_Forsaken Courier|r. Loot |cRXP_LOOT_Sealed Folder|r (Hints of a New Plague?)
    .complete 658,1
    .mob Forsaken Courier
    .isOnQuest 658
step
    .goto Arathi Highlands,60.18,53.85
    >>Talk to |cRXP_FRIENDLY_Quae|r
    .turnin 658 >>Turn in Hints of a New Plague?
    .target Quae
    .isOnQuest 658
step
    .goto Arathi Highlands,60.18,53.85
    >>Talk to |cRXP_FRIENDLY_Quae|r
    .accept 657 >>Accept Hints of a New Plague?
    .target Quae
    .isQuestTurnedIn 658
step
    .goto Arathi Highlands,60.24,53.92
    >>Talk to |cRXP_FRIENDLY_Kinelory|r
    .turnin 657 >>Turn in Hints of a New Plague?
    .target Kinelory
    .isOnQuest 657
step
    .goto Arathi Highlands,46.20,47.75
    >>Talk to |cRXP_FRIENDLY_Apprentice Kryten|r
    .turnin 691 >>Turn in Worth Its Weight in Gold
    .target Apprentice Kryten
step
    .goto Arathi Highlands,45.83,47.56
    >>Talk to |cRXP_FRIENDLY_Captain Nials|r
    .turnin 681 >>Turn in Northfold Manor
    .target Captain Nials
step
    .goto Arathi Highlands,45.83,47.56,0
    >>|cRXP_WARN_The next quests are for level 34 and up. If you're lower, do another zone of your level first|r
    .xp 34
step
    .goto Arathi Highlands,45.83,47.56
    >>Talk to |cRXP_FRIENDLY_Captain Nials|r
    .accept 682 >>Accept Stromgarde Badges
    .accept 95315 >>Accept The Riverglades Report (level 36)
    .target Captain Nials
    *The Riverglades Report: keep it, you turn it in when you go to Demar Brant in Riverglades
step
    .goto Arathi Highlands,46.65,47.01
    >>Talk to |cRXP_FRIENDLY_Skuerto|r
    .accept 693 >>Accept Wand over Fist
    .target Skuerto
step
    .goto Arathi Highlands,53.10,75.93
    >>Kill |cRXP_ENEMY_Boulderfist Brute|r or |cRXP_ENEMY_Boulderfist Magus|r until you get |cRXP_LOOT_Illegible Recipe|r, then use it to start the quest
    .mob Boulderfist Brute
    .mob Boulderfist Magus
    .collect 213422,1,79624
    .use 213422
    .accept 79624 >>Accept Anyone Can Cook
step
    .goto Arathi Highlands,54.75,81.87,0
    >>You already carry |cRXP_LOOT_Illegible Recipe|r (Anyone Can Cook)
    .complete 79624,1
step
    .goto Arathi Highlands,54.75,81.87
    >>Kill |cRXP_ENEMY_Kor'gresh Coldrage|r. Loot |cRXP_LOOT_Trelane's Wand of Invocation|r (Wand over Fist)
    .complete 693,1
    .mob Kor'gresh Coldrage
step
    .goto Arathi Highlands,57.68,74.65
    >>Talk to |cRXP_FRIENDLY_Skonk|r
    .turnin 79624 >>Turn in Anyone Can Cook
    .accept 79677 >>Accept A Quick Grocery Run
    .target Skonk
step
    .goto Arathi Highlands,60.24,53.92
    >>Talk to |cRXP_FRIENDLY_Kinelory|r
    .accept 660 >>Accept Hints of a New Plague?
    .target Kinelory
    .isQuestTurnedIn 657
step
    .goto Arathi Highlands,60.10,53.83
    >>Protect Kinelory (Hints of a New Plague?)
    .complete 660,1
    .isOnQuest 660
step
    .goto Arathi Highlands,60.18,53.85
    >>Talk to |cRXP_FRIENDLY_Quae|r
    .turnin 660 >>Turn in Hints of a New Plague?
    .target Quae
    .isOnQuest 660
step
    .goto Arathi Highlands,60.18,53.85
    >>Talk to |cRXP_FRIENDLY_Quae|r
    .accept 661 >>Accept Hints of a New Plague?
    .target Quae
    *Hints of a New Plague?: keep it, you turn it in when you go to Phin Odelic in Hillsbrad Foothills
    .isQuestTurnedIn 660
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
    .accept 642 >>Accept The Princess Trapped
step
    .goto Arathi Highlands,62.50,33.73
    >>Click |cRXP_PICK_Shards of Myzrael|r
    .turnin 656 >>Turn in Summoning the Princess
    .isOnQuest 656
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
    .accept 651 >>Accept Stones of Binding
step
    .goto Arathi Highlands,66.70,29.72
    >>Open |cRXP_PICK_Stone of East Binding|r. Loot |cRXP_LOOT_Cresting Key|r (Stones of Binding)
    .complete 651,2
step
    .goto Arathi Highlands,52.04,50.73
    >>Open |cRXP_PICK_Stone of Outer Binding|r. Loot |cRXP_LOOT_Thundering Key|r (Stones of Binding)
    .complete 651,3
step
    .goto Arathi Highlands,46.65,47.01
    >>Talk to |cRXP_FRIENDLY_Skuerto|r
    .turnin 693 >>Turn in Wand over Fist
    .accept 694 >>Accept Trelane's Defenses
    .target Skuerto
step
    .goto Arathi Highlands,46.04,47.76
    >>Click |cRXP_PICK_Wanted Board|r
    .accept 684 >>Accept WANTED: Marez Cowl
    .accept 685 >>Accept WANTED: Otto and Falconcrest
step
    .goto Arathi Highlands,27.00,57.20
    >>Talk to |cRXP_FRIENDLY_Groundskeeper Lomar|r
    .accept 92867 >>Accept Ground to Keep
    .target Groundskeeper Lomar
step
    .goto Arathi Highlands,28.98,59.68
    >>Talk to |cRXP_FRIENDLY_Caretaker Alaric|r
    .accept 92872 >>Accept Dutiful Steps
    .target Caretaker Alaric
step
    .goto Arathi Highlands,29.62,62.97
    >>Kill |cRXP_ENEMY_Marez Cowl|r (elite, bring help). Loot |cRXP_LOOT_Marez's Head|r (WANTED: Marez Cowl)
    .complete 684,1
    .mob Marez Cowl
step
    .goto Arathi Highlands,31.78,82.68
    >>Talk to |cRXP_FRIENDLY_Lolo the Lookout|r
    .accept 663 >>Accept Land Ho! (level 35)
    .target Lolo the Lookout
step
    .goto Arathi Highlands,32.28,81.38
    >>Talk to |cRXP_FRIENDLY_Shakes O'Breen|r
    .turnin 663 >>Turn in Land Ho!
    .turnin -670,1 >>Turn in Sunken Treasure if you have it
    .target Shakes O'Breen
step
    .goto Arathi Highlands,32.28,81.38
    >>Talk to |cRXP_FRIENDLY_Shakes O'Breen|r
    .accept 667 >>Accept Death From Below (level 35)
    .target Shakes O'Breen
    *Only if you have done Sunken Treasure (670, starts in Stranglethorn Vale)
    .isQuestTurnedIn 670
step
    .goto Arathi Highlands,31.93,81.82
    >>Defend Shakes O'Breen (Death From Below)
    .complete 667,1
    .isOnQuest 667
step
    .goto Arathi Highlands,32.80,81.48
    >>Talk to |cRXP_FRIENDLY_First Mate Nilzlix|r
    .accept 662 >>Accept Deep Sea Salvage (level 35)
    .target First Mate Nilzlix
step
    .goto Arathi Highlands,34.00,80.80
    >>Talk to |cRXP_FRIENDLY_Captain Steelgut|r
    .accept 664 >>Accept Drowned Sorrows (level 35)
    .target Captain Steelgut
step
    .goto Arathi Highlands,33.87,80.55
    >>Talk to |cRXP_FRIENDLY_Professor Phizzlethorpe|r
    .accept 665 >>Accept Sunken Treasure (level 35)
    .target Professor Phizzlethorpe
step
    .goto Arathi Highlands,33.87,80.60
    >>Defend Professor Phizzlethorpe (Sunken Treasure)
    .complete 665,1
step
    .goto Arathi Highlands,33.86,80.45
    >>Talk to |cRXP_FRIENDLY_Doctor Draxlegauge|r
    .turnin 665 >>Turn in Sunken Treasure
    .accept 666 >>Accept Sunken Treasure (level 35)
    .target Doctor Draxlegauge
step
    .goto Arathi Highlands,23.39,85.09
    >>Open |cRXP_PICK_Maiden's Folly Log|r. Loot |cRXP_LOOT_Maiden's Folly Log|r (Deep Sea Salvage)
    >>Open |cRXP_PICK_Maiden's Folly Charts|r. Loot |cRXP_LOOT_Maiden's Folly Charts|r (Deep Sea Salvage)
    >>Open |cRXP_PICK_Sealed Barrel|r. Loot |cRXP_LOOT_Smuggler's Spice Blend|r (A Quick Grocery Run)
    .complete 662,2
    .complete 662,1
    .complete 79677,2
step
    .goto Arathi Highlands,20.65,85.00
    >>Kill |cRXP_ENEMY_Daggerspine Sorceress|r (Drowned Sorrows)
    >>Open |cRXP_PICK_Spirit of Silverpine Log|r. Loot |cRXP_LOOT_Spirit of Silverpine Log|r (Deep Sea Salvage)
    >>Open |cRXP_PICK_Spirit of Silverpine Charts|r. Loot |cRXP_LOOT_Spirit of Silverpine Charts|r (Deep Sea Salvage)
    >>Kill |cRXP_ENEMY_Daggerspine Raider|r (Drowned Sorrows)
    .complete 664,2
    .complete 662,4
    .complete 662,3
    .complete 664,1
    .mob Daggerspine Sorceress
    .mob Daggerspine Raider
step
    .goto Arathi Highlands,23.00,88.00
    >>Open |cRXP_PICK_Calcified Elven Gem|r. Loot |cRXP_LOOT_Elven Gem|r (Sunken Treasure)
    .complete 666,1
step
    .goto Arathi Highlands,32.80,81.48
    >>Talk to |cRXP_FRIENDLY_First Mate Nilzlix|r
    .turnin 662 >>Turn in Deep Sea Salvage
    .target First Mate Nilzlix
step
    .goto Arathi Highlands,34.00,80.80
    >>Talk to |cRXP_FRIENDLY_Captain Steelgut|r
    .turnin 664 >>Turn in Drowned Sorrows
    .target Captain Steelgut
step
    .goto Arathi Highlands,33.86,80.45
    >>Talk to |cRXP_FRIENDLY_Doctor Draxlegauge|r
    .turnin 666 >>Turn in Sunken Treasure
    .accept 668 >>Accept Sunken Treasure (level 35)
    .target Doctor Draxlegauge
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
    .accept 669 >>Accept Sunken Treasure (level 35)
    .target Shakes O'Breen
    *Sunken Treasure: keep it, you turn it in when you go to Fleet Master Seahorn in Stranglethorn Vale
step
    .goto Arathi Highlands,19.97,67.51
    >>Kill |cRXP_ENEMY_Boulderfist Shaman|r (elite, bring help). Loot |cRXP_LOOT_Azure Agate|r (Trelane's Defenses)
    >>Kill |cRXP_ENEMY_Boulderfist Mauler|r (elite, bring help) (Ground to Keep)
    .complete 694,1
    .complete 92867,1
    .mob Boulderfist Shaman
    .mob Boulderfist Mauler
step
    .goto Arathi Highlands,24.04,65.18
    >>Kill |cRXP_ENEMY_Witherbark Berserker|r (elite, bring help) (Ground to Keep)
    >>Kill |cRXP_ENEMY_Lord Falconcrest|r (elite, bring help). Loot |cRXP_LOOT_Falconcrest's Head|r (WANTED: Otto and Falconcrest)
    >>Kill |cRXP_ENEMY_Otto|r (elite, bring help). Loot |cRXP_LOOT_Otto's Head|r (WANTED: Otto and Falconcrest)
    .complete 92867,4
    .complete 685,2
    .complete 685,1
    .mob Witherbark Berserker
    .mob Lord Falconcrest
    .mob Otto
step
    .goto Arathi Highlands,28.33,63.36
    >>Kill |cRXP_ENEMY_Syndicate Prowler|r (elite, bring help) (Ground to Keep)
    >>Kill |cRXP_ENEMY_Syndicate Conjuror|r (elite, bring help) (Ground to Keep)
    >>Kill |cRXP_ENEMY_Syndicate Prowler|r, |cRXP_ENEMY_Syndicate Conjuror|r or |cRXP_ENEMY_Syndicate Magus|r (elite, bring help). Loot |cRXP_LOOT_Stromgarde Badge|r (Stromgarde Badges)
    .complete 92867,3
    .complete 92867,2
    .complete 682,1
    .mob Syndicate Prowler
    .mob Syndicate Conjuror
    .mob Syndicate Magus
step
    .goto Arathi Highlands,46.20,47.75
    >>Talk to |cRXP_FRIENDLY_Apprentice Kryten|r
    .turnin 694 >>Turn in Trelane's Defenses
    .accept 695 >>Accept An Apprentice's Enchantment
    .target Apprentice Kryten
step
    .goto Arathi Highlands,46.65,47.01
    >>Talk to |cRXP_FRIENDLY_Skuerto|r
    .turnin 695 >>Turn in An Apprentice's Enchantment
    .accept 696 >>Accept Attack on the Tower
    .target Skuerto
step
    .goto Hillsbrad Foothills,87.30,41.70
    >>Kill |cRXP_ENEMY_Wild Gryphon|r. Loot |cRXP_LOOT_Hybrid Haunch|r (A Quick Grocery Run)
    .complete 79677,1
    .mob Wild Gryphon
step
    .goto Arathi Highlands,25.46,30.11
    >>Open |cRXP_PICK_Stone of West Binding|r. Loot |cRXP_LOOT_Burning Key|r (Stones of Binding)
    .complete 651,1
step
    .goto Arathi Highlands,14.97,67.70
    >>Pouch of Tomb Dust thrown into the sea behind Stromgarde (Dutiful Steps)
    .complete 92872,1
    .use 278543
step
    .goto Arathi Highlands,18.03,67.87
    >>Open |cRXP_PICK_Trelane's Lockbox|r. Loot |cRXP_LOOT_Trelane's Ember Agate|r (Attack on the Tower)
    >>Open |cRXP_PICK_Trelane's Footlocker|r. Loot |cRXP_LOOT_Trelane's Phylactery|r (Attack on the Tower)
    >>Open |cRXP_PICK_Trelane's Chest|r. Loot |cRXP_LOOT_Trelane's Orb|r (Attack on the Tower)
    .complete 696,3
    .complete 696,1
    .complete 696,2
step
    .goto Arathi Highlands,27.00,57.20
    >>Talk to |cRXP_FRIENDLY_Groundskeeper Lomar|r
    .turnin 92867 >>Turn in Ground to Keep
    .target Groundskeeper Lomar
step
    .goto Arathi Highlands,28.98,59.68
    >>Talk to |cRXP_FRIENDLY_Caretaker Alaric|r
    .turnin 92872 >>Turn in Dutiful Steps
    .target Caretaker Alaric
step
    .goto Arathi Highlands,36.23,57.38
    >>Click |cRXP_PICK_Stone of Inner Binding|r
    .turnin 651 >>Turn in Stones of Binding
    .accept 652 >>Accept Breaking the Keystone
step
    .goto Arathi Highlands,57.68,74.65
    >>Talk to |cRXP_FRIENDLY_Skonk|r
    .turnin 79677 >>Turn in A Quick Grocery Run
    .accept 79678 >>Accept Taste Testing
    .turnin 79678 >>Turn in Taste Testing
    .target Skonk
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
    .goto Arathi Highlands,63.90,30.00
    >>Kill |cRXP_ENEMY_Fozruk|r (elite, bring help). Loot |cRXP_LOOT_Rod of Order|r (Breaking the Keystone)
    .complete 652,1
    .mob Fozruk
step
    .goto Arathi Highlands,46.65,47.01
    >>Talk to |cRXP_FRIENDLY_Skuerto|r
    .turnin 696 >>Turn in Attack on the Tower
    .accept 697 >>Accept Malin's Request
    .target Skuerto
    *Malin's Request: keep it, you turn it in when you go to Archmage Malin in Stormwind City
step
    .goto Arathi Highlands,45.83,47.56
    >>Talk to |cRXP_FRIENDLY_Captain Nials|r
    .turnin 685 >>Turn in WANTED: Otto and Falconcrest
    .turnin 682 >>Turn in Stromgarde Badges
    .turnin 684 >>Turn in WANTED: Marez Cowl
    .target Captain Nials
step
    .goto Arathi Highlands,36.08,58.09
    >>Click |cRXP_PICK_Keystone|r
    .turnin 652 >>Turn in Breaking the Keystone
    .accept 653 >>Accept Myzrael's Allies
    *Myzrael's Allies: keep it, you turn it in when you go to Gerrig Bonegrip in Ironforge
]])

-- Source: guides/alliance/zones/28_47_Thousand_Needles.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 21-30
<< Alliance
#name 28-47 Thousand Needles (A)
#displayname 28-47 Thousand Needles
#next 37-60 Tanaris (A)

step
    .goto Thousand Needles,31.30,28.10,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Pristine Pesterhide Pelts: level 26, from Kristy Grant in Feralas
    *Parts for Kravel: from Wharfmaster Dizzywig in The Barrens
    *Rumors for Kravel: from Krazek in Stranglethorn Vale
    *Goblin Sponsorship: from Baron Revilgaz in Stranglethorn Vale
    *News for Fizzle: from Martek the Exiled in Badlands
    *Zanzil's Mixture and a Fool's Stout: from Crank Fizzlebub in Stranglethorn Vale
    *The Brassbolts Brothers: from Klockmort Spannerspan in Ironforge
    *An Orphan Looking For a Home: from Kindal Moonweaver in Feralas
    +On my way
step
    .goto Thousand Needles,31.30,28.10
    >>Open |cRXP_PICK_Henrig Lonebrow's Journal|r until you get |cRXP_LOOT_Henrig Lonebrow's Journal|r, then use it to start the quest
    .collect 5791,1,1100
    .use 5791
    .accept 1100 >>Accept Lonebrow's Journal (level 29)
    *Lonebrow's Journal: keep it, you turn it in when you go to Falfindel Waywarder in Feralas
    *Lonebrow's Journal: needed for quests in Razorfen Kraul
step
    .goto Thousand Needles,65.26,51.30
    >>Kill |cRXP_ENEMY_Pesterhide Snarler|r. Loot |cRXP_LOOT_Pristine Pesterhide Pelt|r (Pristine Pesterhide Pelts)
    *Pristine Pesterhide Pelts: keep it, you turn it in when you go to Kristy Grant in Feralas
    .complete 98155,1
    .mob Pesterhide Snarler
    .isOnQuest 98155
step
    .goto Thousand Needles,78.06,77.13
    >>Talk to |cRXP_FRIENDLY_Fizzle Brassbolts|r
    .accept 1104 >>Accept Salt Flat Venom
    .target Fizzle Brassbolts
step
    .goto Thousand Needles,78.14,77.12
    >>Talk to |cRXP_FRIENDLY_Wizzle Brassbolts|r
    .turnin -1179,1 >>Turn in The Brassbolts Brothers if you have it
    .accept 1105 >>Accept Hardened Shells
    .target Wizzle Brassbolts
step
    .goto Thousand Needles,80.18,75.88
    >>Talk to |cRXP_FRIENDLY_Pozzik|r
    .accept 1176 >>Accept Load Lightening (level 29)
    .target Pozzik
step
    .goto Thousand Needles,81.63,77.95
    >>Talk to |cRXP_FRIENDLY_Trackmaster Zherin|r
    .accept 1175 >>Accept A Bump in the Road
    .target Trackmaster Zherin
step
    .goto Thousand Needles,84.20,70.73
    >>Kill |cRXP_ENEMY_Salt Flats Vulture|r. Loot |cRXP_LOOT_Hollow Vulture Bone|r (Load Lightening)
    >>Kill |cRXP_ENEMY_Scorpid Reaver|r or |cRXP_ENEMY_Scorpid Terror|r. Loot |cRXP_LOOT_Salty Scorpid Venom|r (Salt Flat Venom)
    .complete 1176,1
    .complete 1104,1
    .mob Salt Flats Vulture
    .mob Scorpid Reaver
    .mob Scorpid Terror
step
    .goto Thousand Needles,76.20,58.61
    >>Kill |cRXP_ENEMY_Sparkleshell Tortoise|r. Loot |cRXP_LOOT_Hardened Tortoise Shell|r (Hardened Shells)
    >>Kill |cRXP_ENEMY_Saltstone Basilisk|r (A Bump in the Road)
    .complete 1105,1
    .complete 1175,1
    .mob Sparkleshell Tortoise
    .mob Saltstone Basilisk
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .accept 1110 >>Accept Rocket Car Parts
    .accept 5762 >>Accept Hemet Nesingwary
    .target Kravel Koalbeard
    *Hemet Nesingwary: keep it, you turn it in when you go to Hemet Nesingwary in Stranglethorn Vale
step
    .goto Thousand Needles,77.95,89.18
    >>Kill |cRXP_ENEMY_Saltstone Gazer|r (A Bump in the Road)
    >>Kill |cRXP_ENEMY_Saltstone Crystalhide|r (A Bump in the Road)
    .complete 1175,3
    .complete 1175,2
    .mob Saltstone Gazer
    .mob Saltstone Crystalhide
step
    .goto Thousand Needles,79.34,86.64
    >>Open |cRXP_PICK_Rocket Car Rubble|r. Loot |cRXP_LOOT_Rocket Car Parts|r (Rocket Car Parts)
    .complete 1110,1
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .turnin 1110 >>Turn in Rocket Car Parts
    .target Kravel Koalbeard
step
    .goto Thousand Needles,78.06,77.13
    >>Talk to |cRXP_FRIENDLY_Fizzle Brassbolts|r
    .turnin 1104 >>Turn in Salt Flat Venom
    .target Fizzle Brassbolts
step
    .goto Thousand Needles,78.14,77.12
    >>Talk to |cRXP_FRIENDLY_Wizzle Brassbolts|r
    .turnin 1105 >>Turn in Hardened Shells
    .target Wizzle Brassbolts
step
    .goto Thousand Needles,81.63,77.95
    >>Talk to |cRXP_FRIENDLY_Trackmaster Zherin|r
    .turnin 1175 >>Turn in A Bump in the Road
    .target Trackmaster Zherin
step
    .goto Thousand Needles,80.18,75.88
    >>Talk to |cRXP_FRIENDLY_Pozzik|r
    .turnin 1176 >>Turn in Load Lightening
    .target Pozzik
step
    .goto Thousand Needles,80.18,75.88,0
    >>|cRXP_WARN_The next quests are for level 32 and up. If you're lower, do another zone of your level first|r
    .xp 32
step
    .goto Thousand Needles,80.18,75.88
    >>Talk to |cRXP_FRIENDLY_Pozzik|r
    .turnin -1183,1 >>Turn in Goblin Sponsorship if you have it
    .accept 1178 >>Accept Goblin Sponsorship
    .target Pozzik
    *Goblin Sponsorship: keep it, you turn it in when you go to Gazlowe in The Barrens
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
    .goto Thousand Needles,34.40,40.10
    >>Click |cRXP_PICK_Scrolls|r
    .accept 79947 >>Accept Geomancy: The Stone-Cold Truth
step
    .goto Thousand Needles,34.40,40.10
    >>Open |cRXP_PICK_Scrolls|r. Loot |cRXP_LOOT_Geomancy: The Stone-Cold Truth|r (Geomancy: The Stone-Cold Truth)
    *Geomancy: The Stone-Cold Truth: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 79947,1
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
    .goto Thousand Needles,78.14,77.12
    >>Talk to |cRXP_FRIENDLY_Wizzle Brassbolts|r
    .accept 1107 >>Accept Encrusted Tail Fins
    .target Wizzle Brassbolts
step
    .goto Thousand Needles,78.06,77.13
    >>Talk to |cRXP_FRIENDLY_Fizzle Brassbolts|r
    .accept 1106 >>Accept Martek the Exiled
    .target Fizzle Brassbolts
    *Martek the Exiled: keep it, you turn it in when you go to Martek the Exiled in Badlands
step
    .goto Thousand Needles,78.06,77.13
    >>Talk to |cRXP_FRIENDLY_Fizzle Brassbolts|r
    .turnin 1114 >>Turn in Delivery to the Gnomes
    .target Fizzle Brassbolts
    .isOnQuest 1114
step
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .accept 1115 >>Accept The Rumormonger
    .target Kravel Koalbeard
    *The Rumormonger: keep it, you turn it in when you go to Krazek in Stranglethorn Vale
    .isQuestTurnedIn 1114
step
    .goto Thousand Needles,77.79,77.27,0
    >>|cRXP_WARN_The next quests are for level 38 and up. If you're lower, do another zone of your level first|r
    .xp 38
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
    .turnin -1189,1 >>Turn in Safety First if you have it
    .target Razzeric
    .isOnQuest 1189
step
    .goto Thousand Needles,80.33,76.09
    >>Talk to |cRXP_FRIENDLY_Razzeric|r
    .accept 1187 >>Accept Razzeric's Tweaking
    .target Razzeric
    .isQuestTurnedIn 1186
step
    .goto Thousand Needles,80.18,75.88
    >>Talk to |cRXP_FRIENDLY_Pozzik|r
    .accept 1190 >>Accept Keeping Pace
    .target Pozzik
    *Only if you have done News for Fizzle (1137, starts in Badlands)
    .isQuestTurnedIn 1137
step
    .goto Stranglethorn Vale,25.00,25.20
    >>Kill |cRXP_ENEMY_Saltscale Warrior|r, |cRXP_ENEMY_Saltscale Forager|r or |cRXP_ENEMY_Saltscale Hunter|r (elite, bring help). Loot |cRXP_LOOT_Encrusted Tail Fin|r (Encrusted Tail Fins)
    .complete 1107,1
    .mob Saltscale Warrior
    .mob Saltscale Forager
    .mob Saltscale Hunter
step
    .goto Dustwallow Marsh,54.07,56.49
    >>Open |cRXP_PICK_Gizmorium Shipping Crate|r. Loot |cRXP_LOOT_Seaforium Booster|r (Razzeric's Tweaking)
    .complete 1187,1
    .isOnQuest 1187
step
    .goto Thousand Needles,78.35,74.72
    >>Talk to |cRXP_FRIENDLY_Quentin|r
    .turnin -3841,1 >>Turn in An Orphan Looking For a Home if you have it
    .target Quentin
    .isOnQuest 3841
step
    .goto Thousand Needles,78.35,74.72
    >>Talk to |cRXP_FRIENDLY_Quentin|r
    .accept 3842 >>Accept A Short Incubation
    .target Quentin
    *Only if you have done An Orphan Looking For a Home (3841, starts in Feralas)
    .isQuestTurnedIn 3841
step
    .goto Thousand Needles,78.35,74.72,0
    >>Bring |cRXP_LOOT_Elixir of Lesser Fortitude|r: from the auction house, a vendor or a profession (A Short Incubation)
    .complete 3842,1
    .isOnQuest 3842
step
    .goto Thousand Needles,78.35,74.72
    >>Talk to |cRXP_FRIENDLY_Quentin|r
    .turnin 3842 >>Turn in A Short Incubation
    .target Quentin
    .isOnQuest 3842
step
    .goto Thousand Needles,78.35,74.72
    >>Talk to |cRXP_FRIENDLY_Quentin|r
    .accept 3843 >>Accept The Newest Member of the Family
    .target Quentin
    *The Newest Member of the Family: keep it, you turn it in when you go to Agnar Beastamer in The Hinterlands
    .isQuestTurnedIn 3842
step
    .goto Thousand Needles,77.56,76.94
    >>Talk to |cRXP_FRIENDLY_Gnome Pit Boss|r
    .turnin 1120 >>Turn in Get the Gnomes Drunk
    .target Gnome Pit Boss
    .isOnQuest 1120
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
    .goto Thousand Needles,77.79,77.27
    >>Talk to |cRXP_FRIENDLY_Kravel Koalbeard|r
    .accept 1122 >>Accept Report Back to Fizzlebub
    .target Kravel Koalbeard
    *Report Back to Fizzlebub: keep it, you turn it in when you go to Crank Fizzlebub in Stranglethorn Vale
    .isQuestTurnedIn 1120
step
    .goto Thousand Needles,78.14,77.12
    >>Talk to |cRXP_FRIENDLY_Wizzle Brassbolts|r
    .turnin -2769,1 >>Turn in The Brassbolts Brothers if you have it
    .turnin 1107 >>Turn in Encrusted Tail Fins
    .accept 2770 >>Accept Gahz'rilla (level 40)
    .target Wizzle Brassbolts
    *Gahz'rilla: done inside Zul'Farrak. Pick it up now, finish it with a group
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

-- Source: guides/alliance/zones/29_50_Stranglethorn_Vale.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 21-30
<< Alliance
#name 29-50 Stranglethorn Vale (A)
#displayname 29-50 Stranglethorn Vale
#next 39-60 Feralas (A)

step
    .goto Stranglethorn Vale,35.62,10.62,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *A Meal Served Cold: level 37, from Angus Stern in Stormwind City
    *Passage to Booty Bay: from Wharfmaster Dizzywig in The Barrens
    *Ansirem's Key: from Archmage Ansirem Runeweaver in Alterac Mountains
    *Goblin Sponsorship: from Gazlowe in The Barrens
    *Sunken Treasure: from Shakes O'Breen in Arathi Highlands
    *On the Lam: from Bibbly F'utzbuckle in Desolace
    *I Know a Guy: from Friz Frazzlespark in Riverglades
    *Back to Booty Bay: from Kravel Koalbeard in Thousand Needles
    *Rescue OOX-22/FE!: from Homing Robot OOX-22/FE in Feralas
    *Rescue OOX-17/TN!: from Homing Robot OOX-17/TN in Tanaris
    *Rescue OOX-09/HL!: from Homing Robot OOX-09/HL in The Hinterlands
    +On my way
step
    .goto Stranglethorn Vale,28.29,77.59
    >>Talk to |cRXP_FRIENDLY_Drizzlik|r
    .accept 575 >>Accept Supply and Demand
    .target Drizzlik
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .accept 201 >>Accept Investigate the Camp
    .target Krazek
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .turnin -1040,1 >>Turn in Passage to Booty Bay if you have it
    .target Caravaneer Ruzzgot
    .isOnQuest 1040
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .accept 1041 >>Accept The Caravan Road
    .target Caravaneer Ruzzgot
    *The Caravan Road: keep it, you turn it in when you go to Clerk Daltry in Duskwood
    *Only if you have done Passage to Booty Bay (1040, starts in The Barrens)
    .isQuestTurnedIn 1040
step
    .goto Stranglethorn Vale,35.66,10.53
    >>Talk to |cRXP_FRIENDLY_Barnil Stonepot|r
    .accept 583 >>Accept Welcome to the Jungle
    .target Barnil Stonepot
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 583 >>Turn in Welcome to the Jungle
    .turnin -5762,1 >>Turn in Hemet Nesingwary if you have it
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
    .goto Stranglethorn Vale,37.60,13.20
    >>Kill |cRXP_ENEMY_Young Stranglethorn Tiger|r (Tiger Mastery)
    .complete 185,1
    .mob Young Stranglethorn Tiger
step
    .goto Stranglethorn Vale,41.78,12.75
    >>Kill |cRXP_ENEMY_Young Panther|r (Panther Mastery)
    .complete 190,1
    .mob Young Panther
step
    .goto Stranglethorn Vale,40.39,12.26
    >>Kill |cRXP_ENEMY_River Crocolisk|r. Loot |cRXP_LOOT_Large River Crocolisk Skin|r (Supply and Demand)
    .complete 575,1
    .mob River Crocolisk
step
    .goto Stranglethorn Vale,35.65,10.59
    >>Locate the hunters' camp (Investigate the Camp)
    .complete 201,1
step
    .goto Stranglethorn Vale,35.62,10.62
    >>Talk to |cRXP_FRIENDLY_Ajeck Rouack|r
    .turnin 185 >>Turn in Tiger Mastery
    .target Ajeck Rouack
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Talk to |cRXP_FRIENDLY_Sir S. J. Erlgadin|r
    .turnin 190 >>Turn in Panther Mastery
    .target Sir S. J. Erlgadin
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .turnin 201 >>Turn in Investigate the Camp
    .target Krazek
step
    .goto Stranglethorn Vale,28.29,77.59
    >>Talk to |cRXP_FRIENDLY_Drizzlik|r
    .turnin 575 >>Turn in Supply and Demand
    .target Drizzlik
step
    .goto Stranglethorn Vale,28.29,77.59,0
    >>|cRXP_WARN_The next quests are for level 30 and up. If you're lower, do another zone of your level first|r
    .xp 30
step
    .goto Stranglethorn Vale,28.29,77.59
    >>Talk to |cRXP_FRIENDLY_Drizzlik|r
    .accept 577 >>Accept Some Assembly Required (level 31)
    .target Drizzlik
step
    .goto Stranglethorn Vale,27.12,77.21
    >>Talk to |cRXP_FRIENDLY_Crank Fizzlebub|r
    .accept 605 >>Accept Singing Blue Shards
    .target Crank Fizzlebub
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .turnin -1115,1 >>Turn in The Rumormonger if you have it
    .turnin -1116,1 >>Turn in Dream Dust in the Swamp if you have it
    .accept 198 >>Accept Supplies to Private Thorsen
    .target Krazek
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .accept 1117 >>Accept Rumors for Kravel
    .target Krazek
    *Rumors for Kravel: keep it, you turn it in when you go to Kravel Koalbeard in Thousand Needles
    *Only if you have done Dream Dust in the Swamp (1116, starts in Stranglethorn Vale)
    .isQuestTurnedIn 1116
step
    .goto Stranglethorn Vale,27.00,77.13
    >>Talk to |cRXP_FRIENDLY_Kebok|r
    .accept 189 >>Accept Bloodscalp Ears
    .accept 213 >>Accept Hostile Takeover (level 31)
    .target Kebok
step
    .goto Stranglethorn Vale,41.50,50.86
    >>Click |cRXP_PICK_Research Notes|r
    .accept 79535 >>Accept Basilisks: Should Petrification be Feared?
step
    .goto Stranglethorn Vale,41.50,50.86
    >>Open |cRXP_PICK_Research Notes|r. Loot |cRXP_LOOT_Basilisks: Should Petrification be Feared?|r (Basilisks: Should Petrification be Feared?)
    *Basilisks: Should Petrification be Feared?: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 79535,1
step
    .goto Stranglethorn Vale,42.67,47.82
    >>Kill |cRXP_ENEMY_Ironjaw Basilisk|r or |cRXP_ENEMY_Thrashtail Basilisk|r. Loot |cRXP_LOOT_Singing Crystal Shard|r (Singing Blue Shards)
    .complete 605,1
    .mob Ironjaw Basilisk
    .mob Thrashtail Basilisk
step
    .goto Stranglethorn Vale,50.98,35.21
    >>Talk to |cRXP_FRIENDLY_Gnaz Blunderflame|r
    .accept 97420 >>Accept Reduce, Reuse, Reconcile (level 31)
    .target Gnaz Blunderflame
step
    .goto Stranglethorn Vale,44.23,20.09
    >>Kill |cRXP_ENEMY_Venture Co. Geologist|r. Loot |cRXP_LOOT_Tumbled Crystal|r (Hostile Takeover)
    .complete 213,1
    .mob Venture Co. Geologist
step
    .goto Stranglethorn Vale,42.16,18.66
    >>Open |cRXP_PICK_Drum of Crude Oil|r. Loot |cRXP_LOOT_Drum of Crude Oil|r (Reduce, Reuse, Reconcile)
    .complete 97420,1
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .accept 194 >>Accept Raptor Mastery
    .target Hemet Nesingwary
step
    .goto Stranglethorn Vale,35.62,10.62
    >>Talk to |cRXP_FRIENDLY_Ajeck Rouack|r
    .accept 186 >>Accept Tiger Mastery
    .target Ajeck Rouack
step
    .goto Stranglethorn Vale,40.34,8.44
    >>Talk to |cRXP_FRIENDLY_Private Thorsen|r
    .turnin 198 >>Turn in Supplies to Private Thorsen
    .accept 215 >>Accept Jungle Secrets
    .target Private Thorsen
step
    .goto Stranglethorn Vale,38.02,3.33
    >>Talk to |cRXP_FRIENDLY_Sergeant Yohwa|r
    .accept 203 >>Accept The Second Rebellion
    .accept 204 >>Accept Bad Medicine
    .target Sergeant Yohwa
    *The Second Rebellion: needed for quests in The Drowned City
    *Bad Medicine: needed for quests in The Drowned City
step
    .goto Stranglethorn Vale,38.04,3.01,0
    >>Bring |cRXP_LOOT_Jungle Remedy|r: from the auction house, a vendor or a profession (Bad Medicine)
    .complete 204,1
step
    .goto Stranglethorn Vale,38.04,3.01
    >>Talk to |cRXP_FRIENDLY_Lieutenant Doren|r
    .turnin 215 >>Turn in Jungle Secrets
    .accept 200 >>Accept Bookie Herod
    .target Lieutenant Doren
step
    .goto Stranglethorn Vale,43.67,9.37
    >>Click |cRXP_PICK_Bookie Herod's Records|r
    .turnin 200 >>Turn in Bookie Herod
step
    .goto Stranglethorn Vale,44.10,9.54
    >>Open |cRXP_PICK_Kurzen Supplies|r. Loot |cRXP_LOOT_Venom Fern Extract|r (Bad Medicine)
    >>Kill |cRXP_ENEMY_Kurzen Jungle Fighter|r (The Second Rebellion)
    .complete 204,2
    .complete 203,1
    .mob Kurzen Jungle Fighter
step
    .goto Stranglethorn Vale,46.08,15.32
    >>Kill |cRXP_ENEMY_Stranglethorn Tiger|r (Tiger Mastery)
    .complete 186,1
    .mob Stranglethorn Tiger
step
    .goto Stranglethorn Vale,38.02,3.33
    >>Talk to |cRXP_FRIENDLY_Sergeant Yohwa|r
    .turnin 203 >>Turn in The Second Rebellion
    .turnin 204 >>Turn in Bad Medicine
    .target Sergeant Yohwa
step
    .goto Stranglethorn Vale,35.62,10.62
    >>Talk to |cRXP_FRIENDLY_Ajeck Rouack|r
    .turnin 186 >>Turn in Tiger Mastery
    .accept 187 >>Accept Tiger Mastery
    .target Ajeck Rouack
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Talk to |cRXP_FRIENDLY_Sir S. J. Erlgadin|r
    .accept 191 >>Accept Panther Mastery
    .target Sir S. J. Erlgadin
step
    .goto Stranglethorn Vale,31.47,12.88
    >>Click |cRXP_PICK_Thoroughly Scavenged Supplies|r
    .accept 97328 >>Accept Anything of Value
step
    .goto Stranglethorn Vale,24.76,16.07
    >>Kill |cRXP_ENEMY_Stranglethorn Raptor|r (Raptor Mastery)
    .complete 194,1
    .mob Stranglethorn Raptor
step
    .goto Stranglethorn Vale,23.46,12.79
    >>Talk to |cRXP_FRIENDLY_Zimmix Sputterspark|r
    .accept 97329 >>Accept Where's the Key?
    .target Zimmix Sputterspark
step
    .goto Stranglethorn Vale,24.79,10.98
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Primitive Key|r (Where's the Key?)
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Bloodscalp Ear|r (Bloodscalp Ears)
    >>Open |cRXP_PICK_Stolen Shipment|r. Loot |cRXP_LOOT_Stolen Shipment|r (Anything of Value)
    .complete 97329,1
    .complete 189,1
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
    .goto Stranglethorn Vale,28.60,11.80
    >>Kill |cRXP_ENEMY_Panther|r (Panther Mastery)
    .complete 191,1
    .mob Panther
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 194 >>Turn in Raptor Mastery
    .accept 195 >>Accept Raptor Mastery
    .target Hemet Nesingwary
step
    .goto Stranglethorn Vale,32.06,23.79
    >>Kill |cRXP_ENEMY_Lashtail Raptor|r (Raptor Mastery)
    .complete 195,1
    .mob Lashtail Raptor
step
    .goto Stranglethorn Vale,33.53,18.31
    >>Kill |cRXP_ENEMY_Elder Stranglethorn Tiger|r (Tiger Mastery)
    .complete 187,1
    .mob Elder Stranglethorn Tiger
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Talk to |cRXP_FRIENDLY_Sir S. J. Erlgadin|r
    .turnin 191 >>Turn in Panther Mastery
    .target Sir S. J. Erlgadin
step
    .goto Stranglethorn Vale,35.62,10.62
    >>Talk to |cRXP_FRIENDLY_Ajeck Rouack|r
    .turnin 187 >>Turn in Tiger Mastery
    .target Ajeck Rouack
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 195 >>Turn in Raptor Mastery
    .target Hemet Nesingwary
step
    .goto Stranglethorn Vale,41.35,19.11
    >>Kill |cRXP_ENEMY_Snapjaw Crocolisk|r. Loot |cRXP_LOOT_Snapjaw Crocolisk Skin|r (Some Assembly Required)
    .complete 577,1
    .mob Snapjaw Crocolisk
step
    .goto Stranglethorn Vale,50.98,35.21
    >>Talk to |cRXP_FRIENDLY_Gnaz Blunderflame|r
    .turnin 97420 >>Turn in Reduce, Reuse, Reconcile
    .target Gnaz Blunderflame
step
    .goto Stranglethorn Vale,28.29,77.59
    >>Talk to |cRXP_FRIENDLY_Drizzlik|r
    .turnin 577 >>Turn in Some Assembly Required
    .target Drizzlik
step
    .goto Stranglethorn Vale,27.12,77.21
    >>Talk to |cRXP_FRIENDLY_Crank Fizzlebub|r
    .turnin 605 >>Turn in Singing Blue Shards
    .target Crank Fizzlebub
step
    .goto Stranglethorn Vale,27.00,77.13
    >>Talk to |cRXP_FRIENDLY_Kebok|r
    .turnin 213 >>Turn in Hostile Takeover
    .turnin 189 >>Turn in Bloodscalp Ears
    .target Kebok
step
    .goto Stranglethorn Vale,26.35,73.56
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Lozgil|r
    .turnin 97328 >>Turn in Anything of Value
    .turnin 97331 >>Turn in Zimmix's Great Escape
    .target Wharfmaster Lozgil
step
    .goto Stranglethorn Vale,26.35,73.56,0
    >>|cRXP_WARN_The next quests are for level 34 and up. If you're lower, do another zone of your level first|r
    .xp 34
step
    .goto Stranglethorn Vale,26.35,73.56
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Lozgil|r
    .turnin -1180,1 >>Turn in Goblin Sponsorship if you have it
    .target Wharfmaster Lozgil
    .isOnQuest 1180
step
    .goto Stranglethorn Vale,26.35,73.56
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Lozgil|r
    .accept 1181 >>Accept Goblin Sponsorship
    .target Wharfmaster Lozgil
    *Only if you have done Goblin Sponsorship (1180, starts in The Barrens)
    .isQuestTurnedIn 1180
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .accept 95789 >>Accept Shady Saltseers
    .accept 616 >>Accept The Haunted Isle
    .accept 95791 >>Accept The Saltseer Captain
    .target Krazek
    *Shady Saltseers: done inside The Drowned City. Pick it up now, finish it with a group
    *The Saltseer Captain: done inside The Drowned City. Pick it up now, finish it with a group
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
    .goto Stranglethorn Vale,27.28,77.53
    >>Talk to |cRXP_FRIENDLY_Catelyn the Blade|r
    .turnin -603,1 >>Turn in Ansirem's Key if you have it
    .target Catelyn the Blade
    .isOnQuest 603
step
    .goto Stranglethorn Vale,27.28,77.53
    >>Talk to |cRXP_FRIENDLY_Catelyn the Blade|r
    .accept 610 >>Accept "Pretty Boy" Duncan
    .target Catelyn the Blade
    *Only if you have done Ansirem's Key (603, starts in Alterac Mountains)
    .isQuestTurnedIn 603
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .turnin -95295,1 >>Turn in I Know a Guy if you have it
    .target Caravaneer Ruzzgot
    .isOnQuest 95295
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .accept 95322 >>Accept Get the Goods (level 36)
    .target Caravaneer Ruzzgot
    *Only if you have done I Know a Guy (95295, starts in Riverglades)
    .isQuestTurnedIn 95295
step
    .goto Stranglethorn Vale,29.85,71.00
    >>Go to |cRXP_PICK_Bloodsail Trunk|r and do what the quest asks (Get the Goods)
    .complete 95322,1
    .isOnQuest 95322
step
    .goto Stranglethorn Vale,27.39,69.42
    >>Kill |cRXP_ENEMY_"Pretty Boy" Duncan|r. Loot |cRXP_LOOT_Catelyn's Blade|r ("Pretty Boy" Duncan)
    .complete 610,1
    .mob "Pretty Boy" Duncan
    .isOnQuest 610
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .turnin 95322 >>Turn in Get the Goods
    .target Caravaneer Ruzzgot
    .isOnQuest 95322
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .accept 95325 >>Accept We've Been Robbed! (level 36)
    .target Caravaneer Ruzzgot
    .isQuestTurnedIn 95322
step
    .goto Stranglethorn Vale,27.23,76.87
    >>Talk to |cRXP_FRIENDLY_Baron Revilgaz|r
    .turnin 1181 >>Turn in Goblin Sponsorship
    .target Baron Revilgaz
    .isOnQuest 1181
step
    .goto Stranglethorn Vale,27.23,76.87
    >>Talk to |cRXP_FRIENDLY_Baron Revilgaz|r
    .turnin 616 >>Turn in The Haunted Isle
    .accept 578 >>Accept The Stone of the Tides
    .target Baron Revilgaz
step
    .goto Stranglethorn Vale,27.23,76.87
    >>Talk to |cRXP_FRIENDLY_Baron Revilgaz|r
    .accept 1182 >>Accept Goblin Sponsorship
    .target Baron Revilgaz
    .isQuestTurnedIn 1181
step
    .goto Stranglethorn Vale,27.28,77.53
    >>Talk to |cRXP_FRIENDLY_Catelyn the Blade|r
    .turnin 610 >>Turn in "Pretty Boy" Duncan
    .target Catelyn the Blade
    .isOnQuest 610
step
    .goto Stranglethorn Vale,27.28,77.53
    >>Talk to |cRXP_FRIENDLY_Catelyn the Blade|r
    .accept 611 >>Accept The Curse of the Tides
    .target Catelyn the Blade
    .isQuestTurnedIn 610
step
    .goto Stranglethorn Vale,28.29,77.59
    >>Talk to |cRXP_FRIENDLY_Drizzlik|r
    .accept 628 >>Accept Excelsior
    .target Drizzlik
step
    .goto Stranglethorn Vale,36.46,41.15
    >>Kill |cRXP_ENEMY_Cold Eye Basilisk|r. Loot |cRXP_LOOT_Chilled Basilisk Haunch|r (A Meal Served Cold)
    *A Meal Served Cold: keep it, you turn it in when you go to Angus Stern in Stormwind City
    .complete 212,1
    .mob Cold Eye Basilisk
    .isOnQuest 212
step
    .goto Stranglethorn Vale,33.43,32.53
    >>Kill |cRXP_ENEMY_Elder Saltwater Crocolisk|r (elite, bring help). Loot |cRXP_LOOT_Elder Crocolisk Skin|r (Excelsior)
    .complete 628,1
    .mob Elder Saltwater Crocolisk
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Talk to |cRXP_FRIENDLY_Sir S. J. Erlgadin|r
    .accept 192 >>Accept Panther Mastery
    .target Sir S. J. Erlgadin
step
    .goto Stranglethorn Vale,35.66,10.53
    >>Talk to |cRXP_FRIENDLY_Barnil Stonepot|r
    .accept 338 >>Accept The Green Hills of Stranglethorn
    .accept 339 >>Accept Chapter I
    .accept 340 >>Accept Chapter II
    .accept 341 >>Accept Chapter III
    .accept 342 >>Accept Chapter IV
    .target Barnil Stonepot
step
    .goto Stranglethorn Vale,37.83,3.56
    >>Talk to |cRXP_FRIENDLY_Brother Nimetz|r
    .accept 207 >>Accept Kurzen's Mystery
    .target Brother Nimetz
    *Kurzen's Mystery: needed for quests in The Drowned City
step
    .goto Stranglethorn Vale,38.02,3.33
    >>Talk to |cRXP_FRIENDLY_Sergeant Yohwa|r
    .accept 574 >>Accept Special Forces
    .target Sergeant Yohwa
step
    .goto Stranglethorn Vale,43.67,9.37
    >>Click |cRXP_PICK_Bookie Herod's Records|r
    .accept 328 >>Accept The Hidden Key
step
    .goto Stranglethorn Vale,44.27,7.90
    >>Talk to |cRXP_FRIENDLY_Wendel Mathers|r
    .accept 97047 >>Accept The Cook in the Cage
    .target Wendel Mathers
step
    .goto Stranglethorn Vale,46.94,7.29
    >>Kill |cRXP_ENEMY_Kurzen Headshrinker|r (Special Forces)
    >>Kill |cRXP_ENEMY_Kurzen Elite|r or |cRXP_ENEMY_Kurzen Subchief|r. Loot |cRXP_LOOT_Compound Cage Key|r (The Cook in the Cage)
    .complete 574,2
    .complete 97047,1
    .mob Kurzen Headshrinker
    .mob Kurzen Elite
    .mob Kurzen Subchief
step
    .goto Stranglethorn Vale,49.62,7.56
    >>Click |cRXP_PICK_Bookie Herod's Strongbox|r
    .turnin 328 >>Turn in The Hidden Key
    .accept 329 >>Accept The Spy Revealed!
step
    .goto Stranglethorn Vale,49.58,7.77
    >>Open |cRXP_PICK_Kurzen Supply Crate|r. Loot |cRXP_LOOT_Kurzen Fighter's Uniform|r (The Cook in the Cage)
    .complete 97047,2
step
    .goto Stranglethorn Vale,45.73,8.10
    >>Kill |cRXP_ENEMY_Kurzen Commando|r (Special Forces)
    .complete 574,1
    .mob Kurzen Commando
step
    .goto Stranglethorn Vale,44.27,7.90
    >>Talk to |cRXP_FRIENDLY_Wendel Mathers|r
    .turnin 97047 >>Turn in The Cook in the Cage
    .accept 97048 >>Accept Returning to Port
    .target Wendel Mathers
step
    .goto Stranglethorn Vale,38.04,3.01
    >>Talk to |cRXP_FRIENDLY_Lieutenant Doren|r
    .turnin 574 >>Turn in Special Forces
    .turnin 329 >>Turn in The Spy Revealed!
    .accept 202 >>Accept Colonel Kurzen
    .accept 330 >>Accept Patrol Schedules
    .target Lieutenant Doren
step
    .goto Stranglethorn Vale,49.94,3.95
    >>Kill |cRXP_ENEMY_Colonel Kurzen|r (elite, bring help). Loot |cRXP_LOOT_Kurzen's Head|r (Colonel Kurzen)
    +Colonel Kurzen: part 3 done
    .mob Colonel Kurzen
step
    .goto Stranglethorn Vale,49.13,5.73
    >>Kill |cRXP_ENEMY_Kurzen Subchief|r (Colonel Kurzen)
    +Colonel Kurzen: part 2 done
    .mob Kurzen Subchief
step
    .goto Stranglethorn Vale,47.88,6.86
    >>Kill |cRXP_ENEMY_Kurzen Elite|r (Colonel Kurzen)
    .complete 202,1
    .complete 202,2
    .complete 202,3
    .mob Kurzen Elite
step
    .goto Stranglethorn Vale,48.07,23.01
    >>Kill |cRXP_ENEMY_Shadowmaw Panther|r (Panther Mastery)
    .complete 192,1
    .mob Shadowmaw Panther
step
    .goto Stranglethorn Vale,46.48,39.09
    >>Kill |cRXP_ENEMY_Skullsplitter Mystic|r until you get |cRXP_LOOT_Partial Mystical Notes|r, then use it to start the quest
    .mob Skullsplitter Mystic
    .collect 213127,1,95384
    .use 213127
    .accept 95384 >>Accept Partial Mystical Notes
step
    .goto Stranglethorn Vale,46.48,39.09
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 4|r (Chapter I)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 6|r (Chapter I)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 10|r (Chapter II)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 11|r (Chapter II)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 14|r (Chapter II)
    .complete 339,2
    .complete 339,3
    .complete 340,1
    .complete 340,2
    .complete 340,3
    .mob Skullsplitter Warrior
    .mob Skullsplitter Axe Thrower
    .mob Skullsplitter Mystic
step
    .goto Stranglethorn Vale,46.48,39.09
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 16|r (Chapter II)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 18|r (Chapter III)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 21|r (Chapter III)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 24|r (Chapter III)
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 25|r (Chapter IV)
    .complete 340,4
    .complete 341,1
    .complete 341,3
    .complete 341,4
    .complete 342,1
    .mob Skullsplitter Warrior
    .mob Skullsplitter Axe Thrower
    .mob Skullsplitter Mystic
step
    .goto Stranglethorn Vale,46.48,39.09
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 26|r (Chapter IV)
    .complete 342,2
    .mob Skullsplitter Warrior
    .mob Skullsplitter Axe Thrower
    .mob Skullsplitter Mystic
step
    .goto Stranglethorn Vale,35.62,10.62,0
    >>You already carry |cRXP_LOOT_Partial Mystical Notes|r (Partial Mystical Notes)
    .complete 95384,1
step
    .goto Stranglethorn Vale,35.62,10.62
    >>Talk to |cRXP_FRIENDLY_Ajeck Rouack|r
    .accept 188 >>Accept Tiger Mastery
    .target Ajeck Rouack
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Talk to |cRXP_FRIENDLY_Sir S. J. Erlgadin|r
    .turnin 192 >>Turn in Panther Mastery
    .accept 193 >>Accept Panther Mastery
    .target Sir S. J. Erlgadin
step
    .goto Stranglethorn Vale,24.70,8.93
    >>Open |cRXP_PICK_The Emperor's Tomb|r. Loot |cRXP_LOOT_The Fourth Troll Legend|r (Kurzen's Mystery)
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 1|r (Chapter I)
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 8|r (Chapter I)
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 20|r (Chapter III)
    >>Kill |cRXP_ENEMY_Bloodscalp Mystic|r, |cRXP_ENEMY_Bloodscalp Scout|r or |cRXP_ENEMY_Bloodscalp Hunter|r. Loot |cRXP_LOOT_Green Hills of Stranglethorn - Page 27|r (Chapter IV)
    .complete 207,4
    .complete 339,1
    .complete 339,4
    .complete 341,2
    .complete 342,3
    .mob Bloodscalp Mystic
    .mob Bloodscalp Scout
    .mob Bloodscalp Hunter
step
    .goto Stranglethorn Vale,22.95,12.02
    >>Open |cRXP_PICK_Fall of Gurubashi|r. Loot |cRXP_LOOT_The Third Troll Legend|r (Kurzen's Mystery)
    .complete 207,3
step
    .goto Stranglethorn Vale,19.84,22.52
    >>Kill |cRXP_ENEMY_Gazban|r. Loot |cRXP_LOOT_Stone of the Tides|r. You need |cRXP_LOOT_Catelyn's Blade|r for this, which the quest gives you (The Curse of the Tides)
    .complete 611,1
    .use 4027
    .mob Gazban
    .isOnQuest 611
step
    .goto Stranglethorn Vale,20.79,23.15
    >>Locate the haunted island (The Stone of the Tides)
    .complete 578,1
    .use 3898
step
    .goto Stranglethorn Vale,24.82,23.03
    >>Open |cRXP_PICK_Gri'lek the Wanderer|r. Loot |cRXP_LOOT_The Second Troll Legend|r (Kurzen's Mystery)
    .complete 207,2
step
    .goto Stranglethorn Vale,29.48,19.14
    >>Open |cRXP_PICK_Moon Over the Vale|r. Loot |cRXP_LOOT_The First Troll Legend|r (Kurzen's Mystery)
    .complete 207,1
step
    .goto Stranglethorn Vale,31.47,15.50
    >>Kill |cRXP_ENEMY_Sin'Dall|r. Loot |cRXP_LOOT_Paw of Sin'Dall|r (Tiger Mastery)
    .complete 188,1
    .mob Sin'Dall
step
    .goto Stranglethorn Vale,35.62,10.62
    >>Talk to |cRXP_FRIENDLY_Ajeck Rouack|r
    .turnin 188 >>Turn in Tiger Mastery
    .target Ajeck Rouack
step
    .goto Stranglethorn Vale,35.66,10.53
    >>Talk to |cRXP_FRIENDLY_Barnil Stonepot|r
    .turnin 340 >>Turn in Chapter II
    .turnin 342 >>Turn in Chapter IV
    .turnin 339 >>Turn in Chapter I
    .turnin 341 >>Turn in Chapter III
    .target Barnil Stonepot
step
    .goto Stranglethorn Vale,35.66,10.53,0
    >>You got |cRXP_LOOT_Green Hills of Stranglethorn - Chapter IV|r for turning in Chapter IV (The Green Hills of Stranglethorn)
    >>You got |cRXP_LOOT_Green Hills of Stranglethorn - Chapter III|r for turning in Chapter III (The Green Hills of Stranglethorn)
    >>You got |cRXP_LOOT_Green Hills of Stranglethorn - Chapter II|r for turning in Chapter II (The Green Hills of Stranglethorn)
    >>You got |cRXP_LOOT_Green Hills of Stranglethorn - Chapter I|r for turning in Chapter I (The Green Hills of Stranglethorn)
    .complete 338,4
    .complete 338,3
    .complete 338,2
    .complete 338,1
step
    .goto Stranglethorn Vale,35.66,10.53
    >>Talk to |cRXP_FRIENDLY_Barnil Stonepot|r
    .turnin 338 >>Turn in The Green Hills of Stranglethorn
    .target Barnil Stonepot
step
    .goto Stranglethorn Vale,37.66,3.39
    >>Talk to |cRXP_FRIENDLY_Corporal Sethman|r
    .turnin 330 >>Turn in Patrol Schedules
    .accept 331 >>Accept Report to Doren
    .target Corporal Sethman
step
    .goto Stranglethorn Vale,37.74,3.30
    >>Talk to |cRXP_FRIENDLY_Corporal Kaleb|r
    .accept 210 >>Accept Krazek's Cookery
    .target Corporal Kaleb
step
    .goto Stranglethorn Vale,37.83,3.56
    >>Talk to |cRXP_FRIENDLY_Brother Nimetz|r
    .turnin 207 >>Turn in Kurzen's Mystery
    .accept 205 >>Accept Troll Witchery
    .target Brother Nimetz
    *Troll Witchery: needed for quests in The Drowned City
step
    .goto Stranglethorn Vale,42.77,18.54
    >>Click |cRXP_PICK_Venture Co. Ledger|r
    .turnin 95325 >>Turn in We've Been Robbed!
    .isOnQuest 95325
step
    .goto Stranglethorn Vale,42.77,18.54
    >>Click |cRXP_PICK_Venture Co. Ledger|r
    .accept 95326 >>Accept The Big Payback (level 36)
    .isQuestTurnedIn 95325
step
    .goto Stranglethorn Vale,43.33,20.33
    >>Open |cRXP_PICK_Cozzle's Footlocker|r. Loot |cRXP_LOOT_Fuel Regulator Blueprints|r (Goblin Sponsorship)
    .complete 1182,1
    .isOnQuest 1182
step
    .goto Stranglethorn Vale,43.36,20.43
    >>Kill |cRXP_ENEMY_Venture Co. Agent|r. Loot |cRXP_LOOT_Ruzzgot's Shipment|r (The Big Payback)
    .complete 95326,1
    .mob Venture Co. Agent
    .isOnQuest 95326
step
    .goto Stranglethorn Vale,47.20,28.80
    >>Kill |cRXP_ENEMY_Bhag'thera|r (elite, bring help). Loot |cRXP_LOOT_Fang of Bhag'thera|r (Panther Mastery)
    .complete 193,1
    .mob Bhag'thera
step
    .goto Stranglethorn Vale,46.48,39.09
    >>Kill |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Skullsplitter Fetish|r (Troll Witchery)
    .complete 205,1
    .mob Skullsplitter Mystic
step
    .goto Stranglethorn Vale,28.38,76.25
    >>Talk to |cRXP_FRIENDLY_Dudd Fizzlescroll|r
    .turnin 95384 >>Turn in Partial Mystical Notes
    .target Dudd Fizzlescroll
step
    .goto Stranglethorn Vale,28.29,77.59
    >>Talk to |cRXP_FRIENDLY_Drizzlik|r
    .turnin 628 >>Turn in Excelsior
    .target Drizzlik
step
    .goto Stranglethorn Vale,27.69,76.66
    >>Talk to |cRXP_FRIENDLY_Captain Aransas|r
    .turnin 97048 >>Turn in Returning to Port
    .target Captain Aransas
step
    .goto Stranglethorn Vale,27.23,76.87
    >>Talk to |cRXP_FRIENDLY_Baron Revilgaz|r
    .turnin 1182 >>Turn in Goblin Sponsorship
    .target Baron Revilgaz
    .isOnQuest 1182
step
    .goto Stranglethorn Vale,27.23,76.87
    >>Talk to |cRXP_FRIENDLY_Baron Revilgaz|r
    .turnin 578 >>Turn in The Stone of the Tides
    .accept 601 >>Accept Water Elementals
    .target Baron Revilgaz
step
    .goto Stranglethorn Vale,27.23,76.87
    >>Talk to |cRXP_FRIENDLY_Baron Revilgaz|r
    .turnin 611 >>Turn in The Curse of the Tides
    .target Baron Revilgaz
    .isOnQuest 611
step
    .goto Stranglethorn Vale,27.23,76.87
    >>Talk to |cRXP_FRIENDLY_Baron Revilgaz|r
    .accept 1183 >>Accept Goblin Sponsorship
    .target Baron Revilgaz
    *Goblin Sponsorship: keep it, you turn it in when you go to Pozzik in Thousand Needles
    .isQuestTurnedIn 1182
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Talk to |cRXP_FRIENDLY_Fleet Master Seahorn|r
    .turnin -669,1 >>Turn in Sunken Treasure if you have it
    .target Fleet Master Seahorn
    .isOnQuest 669
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Talk to |cRXP_FRIENDLY_Fleet Master Seahorn|r
    .accept 670 >>Accept Sunken Treasure (level 35)
    .target Fleet Master Seahorn
    *Sunken Treasure: keep it, you turn it in when you go to Shakes O'Breen in Arathi Highlands
    *Only if you have done Sunken Treasure (669, starts in Arathi Highlands)
    .isQuestTurnedIn 669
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
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .turnin 210 >>Turn in Krazek's Cookery
    .accept 627 >>Accept Favor for Krazek
    .target Krazek
step
    .goto Arathi Highlands,84.59,31.28
    >>Open |cRXP_PICK_Lesser Bloodstone Deposit|r. Loot |cRXP_LOOT_Lesser Bloodstone Ore|r (Favor for Krazek)
    .complete 627,1
step
    .goto Stranglethorn Vale,21.01,23.32
    >>Kill |cRXP_ENEMY_Lesser Water Elemental|r. Loot |cRXP_LOOT_Water Elemental Bracers|r (Water Elementals)
    .complete 601,1
    .mob Lesser Water Elemental
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .turnin 95326 >>Turn in The Big Payback
    .target Caravaneer Ruzzgot
    .isOnQuest 95326
step
    .goto Stranglethorn Vale,27.37,74.08
    >>Talk to |cRXP_FRIENDLY_Caravaneer Ruzzgot|r
    .accept 95327 >>Accept All's Well That Ends Well (level 36)
    .target Caravaneer Ruzzgot
    *All's Well That Ends Well: keep it, you turn it in when you go to Friz Frazzlespark in Riverglades
    .isQuestTurnedIn 95326
step
    .goto Stranglethorn Vale,27.23,76.87
    >>Talk to |cRXP_FRIENDLY_Baron Revilgaz|r
    .turnin 601 >>Turn in Water Elementals
    .accept 602 >>Accept Magical Analysis
    .target Baron Revilgaz
    *Magical Analysis: keep it, you turn it in when you go to Archmage Ansirem Runeweaver in Alterac Mountains
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .turnin 627 >>Turn in Favor for Krazek
    .accept 622 >>Accept Return to Corporal Kaleb
    .target Krazek
step
    .goto Stranglethorn Vale,38.04,3.01
    >>Talk to |cRXP_FRIENDLY_Lieutenant Doren|r
    .turnin 331 >>Turn in Report to Doren
    .turnin 202 >>Turn in Colonel Kurzen
    .target Lieutenant Doren
step
    .goto Stranglethorn Vale,38.00,3.01
    >>Click |cRXP_PICK_Lost Shipping Crate|r
    .accept 93443 >>Accept Lost Shipping Crate (level 36)
    *Lost Shipping Crate: keep it, you turn it in when you go to Friz Frazzlespark in Riverglades
step
    .goto Stranglethorn Vale,37.74,3.30
    >>Talk to |cRXP_FRIENDLY_Corporal Kaleb|r
    .turnin 622 >>Turn in Return to Corporal Kaleb
    .target Corporal Kaleb
step
    .goto Stranglethorn Vale,37.83,3.56
    >>Talk to |cRXP_FRIENDLY_Brother Nimetz|r
    .turnin 205 >>Turn in Troll Witchery
    .accept 95786 >>Accept An Acquaintance in Southshore
    .target Brother Nimetz
    *An Acquaintance in Southshore: keep it, you turn it in when you go to Loremaster Dibbs in Hillsbrad Foothills
    *An Acquaintance in Southshore: needed for quests in The Drowned City
step
    .goto Stranglethorn Vale,35.55,10.55
    >>Talk to |cRXP_FRIENDLY_Sir S. J. Erlgadin|r
    .turnin 193 >>Turn in Panther Mastery
    .target Sir S. J. Erlgadin
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin -78823,1 >>Turn in Terror of the Desert Skies if you have it
    .target Hemet Nesingwary
    .isOnQuest 78823
step
    .goto Stranglethorn Vale,35.66,10.81,0
    >>|cRXP_WARN_The next quests are for level 38 and up. If you're lower, do another zone of your level first|r
    .xp 38
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .accept 196 >>Accept Raptor Mastery
    .target Hemet Nesingwary
step
    .goto Stranglethorn Vale,30.64,44.10
    >>Kill |cRXP_ENEMY_Jungle Stalker|r (Raptor Mastery)
    .complete 196,1
    .mob Jungle Stalker
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Talk to |cRXP_FRIENDLY_"Sea Wolf" MacKinley|r
    .accept 606 >>Accept Scaring Shaky
    .target "Sea Wolf" MacKinley
step
    .goto Stranglethorn Vale,28.10,76.22
    >>Talk to |cRXP_FRIENDLY_First Mate Crazz|r
    .accept 595 >>Accept The Bloodsail Buccaneers
    .target First Mate Crazz
step
    .goto Stranglethorn Vale,32.57,66.64
    >>Kill |cRXP_ENEMY_Elder Mistvale Gorilla|r. Loot |cRXP_LOOT_Mistvale Giblets|r (Scaring Shaky)
    .complete 606,1
    .mob Elder Mistvale Gorilla
step
    .goto Stranglethorn Vale,27.28,69.52
    >>Click |cRXP_PICK_Bloodsail Correspondence|r
    .turnin 595 >>Turn in The Bloodsail Buccaneers
    .accept 597 >>Accept The Bloodsail Buccaneers
step
    .goto Stranglethorn Vale,26.90,73.59
    >>Talk to |cRXP_FRIENDLY_"Shaky" Phillipe|r
    .turnin 606 >>Turn in Scaring Shaky
    .accept 607 >>Accept Return to MacKinley
    .target "Shaky" Phillipe
step
    .goto Stranglethorn Vale,28.10,76.22
    >>Talk to |cRXP_FRIENDLY_First Mate Crazz|r
    .turnin 597 >>Turn in The Bloodsail Buccaneers
    .accept 599 >>Accept The Bloodsail Buccaneers
    .target First Mate Crazz
step
    .goto Stranglethorn Vale,28.59,75.90
    >>Talk to |cRXP_FRIENDLY_Dizzy One-Eye|r
    .accept 576 >>Accept Keep An Eye Out
    .target Dizzy One-Eye
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Talk to |cRXP_FRIENDLY_"Sea Wolf" MacKinley|r
    .turnin 607 >>Turn in Return to MacKinley
    .accept 609 >>Accept Voodoo Dues
    .target "Sea Wolf" MacKinley
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Talk to |cRXP_FRIENDLY_Fleet Master Seahorn|r
    .turnin 599 >>Turn in The Bloodsail Buccaneers
    .accept 604 >>Accept The Bloodsail Buccaneers
    .target Fleet Master Seahorn
step
    .goto Stranglethorn Vale,27.12,77.21
    >>Talk to |cRXP_FRIENDLY_Crank Fizzlebub|r
    .turnin -1122,1 >>Turn in Report Back to Fizzlebub if you have it
    .turnin -1118,1 >>Turn in Back to Booty Bay if you have it
    .accept 600 >>Accept Venture Company Mining
    .accept 621 >>Accept Zanzil's Secret
    .target Crank Fizzlebub
step
    .goto Stranglethorn Vale,26.92,77.35
    >>Talk to |cRXP_FRIENDLY_Deeg|r
    .accept 587 >>Accept Up to Snuff
    .target Deeg
step
    .goto Stranglethorn Vale,28.23,82.40
    >>Kill |cRXP_ENEMY_Bloodsail Swashbuckler|r (The Bloodsail Buccaneers)
    +The Bloodsail Buccaneers: part 1 done
    .mob Bloodsail Swashbuckler
step
    .goto Stranglethorn Vale,30.64,90.17
    >>Open |cRXP_PICK_Cortello's Riddle|r until you get |cRXP_LOOT_Cortello's Riddle|r, then use it to start the quest
    .collect 4056,1,624
    .use 4056
    .accept 624 >>Accept Cortello's Riddle
    *Cortello's Riddle: keep it, you turn it in when you go to A Soggy Scroll in Swamp of Sorrows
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
    .goto Stranglethorn Vale,27.15,82.68
    >>Open |cRXP_PICK_Bloodsail Charts|r. Loot |cRXP_LOOT_Bloodsail Charts|r (The Bloodsail Buccaneers)
    >>Open |cRXP_PICK_Bloodsail Orders|r. Loot |cRXP_LOOT_Bloodsail Orders|r (The Bloodsail Buccaneers)
    .complete 604,1
    .complete 604,2
    .complete 604,3
step
    .goto Stranglethorn Vale,26.92,77.35
    >>Talk to |cRXP_FRIENDLY_Deeg|r
    .turnin 587 >>Turn in Up to Snuff
    .target Deeg
step
    .goto Stranglethorn Vale,27.00,77.13
    >>Talk to |cRXP_FRIENDLY_Kebok|r
    .accept 209 >>Accept Skullsplitter Tusks
    .target Kebok
step
    .goto Stranglethorn Vale,26.76,76.38
    >>Talk to |cRXP_FRIENDLY_Privateer Bloads|r
    .accept 617 >>Accept Akiris by the Bundle
    .target Privateer Bloads
step
    .goto Stranglethorn Vale,26.35,73.56
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Lozgil|r
    .accept 97332 >>Accept Twice Misplaced Trust
    .target Wharfmaster Lozgil
    *Twice Misplaced Trust: keep it, you turn it in when you go to Wharfmaster Whizzbuzz in Riverglades
step
    .goto Stranglethorn Vale,27.05,62.46
    >>Kill |cRXP_ENEMY_Naga Explorer|r. Loot |cRXP_LOOT_Akiris Reed|r (Akiris by the Bundle)
    .complete 617,1
    .mob Naga Explorer
step
    .goto Stranglethorn Vale,34.92,51.84
    >>Kill |cRXP_ENEMY_Jon-Jon the Crow|r. Loot |cRXP_LOOT_Jon-Jon's Golden Spyglass|r (Voodoo Dues)
    >>Kill |cRXP_ENEMY_Maury "Club Foot" Wilkins|r. Loot |cRXP_LOOT_Maury's Clubbed Foot|r (Voodoo Dues)
    .complete 609,2
    .complete 609,1
    .mob Jon-Jon the Crow
    .mob Maury "Club Foot" Wilkins
step
    .goto Stranglethorn Vale,41.67,43.91
    >>Kill |cRXP_ENEMY_Venture Co. Strip Miner|r, |cRXP_ENEMY_Venture Co. Tinkerer|r or |cRXP_ENEMY_Venture Co. Surveyor|r. Loot |cRXP_LOOT_Singing Blue Crystal|r (Venture Company Mining)
    .complete 600,1
    .mob Venture Co. Strip Miner
    .mob Venture Co. Tinkerer
    .mob Venture Co. Surveyor
step
    .goto Stranglethorn Vale,46.48,39.09
    >>Kill |cRXP_ENEMY_Skullsplitter Mystic|r until you get |cRXP_LOOT_Torn Mystical Scroll|r, then use it to start the quest
    .mob Skullsplitter Mystic
    .collect 217161,1,95385
    .use 217161
    .accept 95385 >>Accept Torn Mystical Scroll
step
    .goto Stranglethorn Vale,46.48,39.09
    >>Kill |cRXP_ENEMY_Skullsplitter Warrior|r, |cRXP_ENEMY_Skullsplitter Axe Thrower|r or |cRXP_ENEMY_Skullsplitter Mystic|r. Loot |cRXP_LOOT_Skullsplitter Tusk|r (Skullsplitter Tusks)
    .complete 209,1
    .mob Skullsplitter Warrior
    .mob Skullsplitter Axe Thrower
    .mob Skullsplitter Mystic
step
    .goto Stranglethorn Vale,51.05,35.23
    >>Talk to |cRXP_FRIENDLY_Knaz Blunderflame|r
    .accept 97405 >>Accept Noise Complaints
    .target Knaz Blunderflame
step
    .goto Stranglethorn Vale,51.23,27.87
    >>Kill |cRXP_ENEMY_Mosh'Ogg Spellcrafter|r (elite, bring help) (Noise Complaints)
    >>Kill |cRXP_ENEMY_Mosh'Ogg Warmonger|r (elite, bring help) (Noise Complaints)
    >>Kill |cRXP_ENEMY_Mosh'Ogg Mauler|r (elite, bring help) (Noise Complaints)
    >>Kill |cRXP_ENEMY_Mosh'Ogg Shaman|r (elite, bring help) (Noise Complaints)
    .complete 97405,1
    .complete 97405,2
    .complete 97405,3
    .complete 97405,4
    .mob Mosh'Ogg Spellcrafter
    .mob Mosh'Ogg Warmonger
    .mob Mosh'Ogg Mauler
    .mob Mosh'Ogg Shaman
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 196 >>Turn in Raptor Mastery
    .accept 197 >>Accept Raptor Mastery
    .target Hemet Nesingwary
step
    .goto Stranglethorn Vale,31.50,41.20
    >>Kill |cRXP_ENEMY_Tethis|r (elite, bring help). Loot |cRXP_LOOT_Talon of Tethis|r (Raptor Mastery)
    .complete 197,1
    .mob Tethis
step
    .goto Stranglethorn Vale,40.00,58.24
    >>Kill |cRXP_ENEMY_Chucky "Ten Thumbs"|r. Loot |cRXP_LOOT_Chucky's Huge Ring|r (Voodoo Dues)
    >>Kill |cRXP_ENEMY_Zanzil Naga|r, |cRXP_ENEMY_Zanzil Zombie|r or |cRXP_ENEMY_Zanzil Witch Doctor|r. Loot |cRXP_LOOT_Zanzil's Mixture|r (Zanzil's Secret)
    .complete 609,3
    .complete 621,1
    .mob Chucky "Ten Thumbs"
    .mob Zanzil Naga
    .mob Zanzil Zombie
    .mob Zanzil Witch Doctor
step
    .goto Stranglethorn Vale,26.76,76.38
    >>Talk to |cRXP_FRIENDLY_Privateer Bloads|r
    .turnin 617 >>Turn in Akiris by the Bundle
    .accept 623 >>Accept Akiris by the Bundle
    .target Privateer Bloads
    *Akiris by the Bundle: keep it, you turn it in when you go to Privateer Groy in Dustwallow Marsh
step
    .goto Stranglethorn Vale,27.00,77.13
    >>Talk to |cRXP_FRIENDLY_Kebok|r
    .turnin 209 >>Turn in Skullsplitter Tusks
    .target Kebok
step
    .goto Stranglethorn Vale,27.12,77.21
    >>Talk to |cRXP_FRIENDLY_Crank Fizzlebub|r
    .turnin 621 >>Turn in Zanzil's Secret
    .turnin 600 >>Turn in Venture Company Mining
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
    .turnin 604 >>Turn in The Bloodsail Buccaneers
    .target Fleet Master Seahorn
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Talk to |cRXP_FRIENDLY_"Sea Wolf" MacKinley|r
    .turnin 609 >>Turn in Voodoo Dues
    .accept 613 >>Accept Cracking Maury's Foot
    .target "Sea Wolf" MacKinley
step
    .goto Stranglethorn Vale,28.38,76.25
    >>Talk to |cRXP_FRIENDLY_Dudd Fizzlescroll|r
    .turnin 95385 >>Turn in Torn Mystical Scroll
    .target Dudd Fizzlescroll
step
    .goto Stranglethorn Vale,28.59,75.90
    >>Talk to |cRXP_FRIENDLY_Dizzy One-Eye|r
    .turnin 576 >>Turn in Keep An Eye Out
    .target Dizzy One-Eye
step
    .goto Stranglethorn Vale,51.05,35.23
    >>Talk to |cRXP_FRIENDLY_Knaz Blunderflame|r
    .turnin 97405 >>Turn in Noise Complaints
    .target Knaz Blunderflame
step
    .goto Stranglethorn Vale,51.23,27.87
    >>Kill |cRXP_ENEMY_Mosh'Ogg Shaman|r, |cRXP_ENEMY_Mosh'Ogg Mauler|r or |cRXP_ENEMY_Mosh'Ogg Spellcrafter|r (elite, bring help). Loot |cRXP_LOOT_Maury's Key|r (Cracking Maury's Foot)
    .complete 613,1
    .mob Mosh'Ogg Shaman
    .mob Mosh'Ogg Mauler
    .mob Mosh'Ogg Spellcrafter
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 197 >>Turn in Raptor Mastery
    .accept 208 >>Accept Big Game Hunter
    .target Hemet Nesingwary
step
    .goto Stranglethorn Vale,38.21,35.58
    >>Kill |cRXP_ENEMY_King Bangalash|r (elite, bring help). Loot |cRXP_LOOT_Head of Bangalash|r (Big Game Hunter)
    .complete 208,1
    .mob King Bangalash
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 208 >>Turn in Big Game Hunter
    .target Hemet Nesingwary
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Talk to |cRXP_FRIENDLY_"Sea Wolf" MacKinley|r
    .turnin 613 >>Turn in Cracking Maury's Foot
    .target "Sea Wolf" MacKinley
step
    .goto Stranglethorn Vale,27.78,77.07,0
    >>|cRXP_WARN_The next quests are for level 42 and up. If you're lower, do another zone of your level first|r
    .xp 42
step
    .goto Stranglethorn Vale,27.78,77.07
    >>Talk to |cRXP_FRIENDLY_"Sea Wolf" MacKinley|r
    .turnin -2874,1 >>Turn in Deliver to MacKinley if you have it
    .accept 2872 >>Accept Stoley's Debt
    .target "Sea Wolf" MacKinley
    *Stoley's Debt: keep it, you turn it in when you go to Stoley in Tanaris
step
    .goto Stranglethorn Vale,27.61,76.74
    >>Talk to |cRXP_FRIENDLY_Fin Fizracket|r
    .accept 348 >>Accept Stranglethorn Fever
    .target Fin Fizracket
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Talk to |cRXP_FRIENDLY_Fleet Master Seahorn|r
    .accept 608 >>Accept The Bloodsail Buccaneers
    .target Fleet Master Seahorn
step
    .goto Stranglethorn Vale,32.87,88.20
    >>Kill |cRXP_ENEMY_Captain Stillwater|r (The Bloodsail Buccaneers)
    .complete 608,1
    .mob Captain Stillwater
step
    .goto Stranglethorn Vale,30.58,90.63
    >>Kill |cRXP_ENEMY_Fleet Master Firallon|r (The Bloodsail Buccaneers)
    .complete 608,3
    .mob Fleet Master Firallon
step
    .goto Stranglethorn Vale,29.32,88.29
    >>Kill |cRXP_ENEMY_Captain Keelhaul|r (The Bloodsail Buccaneers)
    .complete 608,2
    .mob Captain Keelhaul
step
    .goto Stranglethorn Vale,26.95,77.21
    >>Talk to |cRXP_FRIENDLY_Krazek|r
    .accept 2864 >>Accept Tran'rek
    .target Krazek
    *Tran'rek: keep it, you turn it in when you go to Tran'rek in Tanaris
    *Tran'rek: a quest of Zul'Farrak, done there or close by
step
    .goto Stranglethorn Vale,27.17,77.01
    >>Talk to |cRXP_FRIENDLY_Fleet Master Seahorn|r
    .turnin 608 >>Turn in The Bloodsail Buccaneers
    .target Fleet Master Seahorn
step
    .goto Stranglethorn Vale,26.69,73.61
    >>Talk to |cRXP_FRIENDLY_Captain Hecklebury Smotts|r
    .accept 8551 >>Accept The Captain's Chest
    .target Captain Hecklebury Smotts
step
    .goto Stranglethorn Vale,36.95,69.73
    >>Kill |cRXP_ENEMY_Gorlash|r (elite, bring help). Loot |cRXP_LOOT_Smotts' Chest|r (The Captain's Chest)
    .complete 8551,1
    .mob Gorlash
step
    .goto Stranglethorn Vale,35.05,60.88
    >>Kill |cRXP_ENEMY_Mokk the Savage|r. Loot |cRXP_LOOT_Heart of Mokk|r (Stranglethorn Fever)
    .complete 348,1
    .mob Mokk the Savage
step
    .goto Stranglethorn Vale,37.83,3.56
    >>Talk to |cRXP_FRIENDLY_Brother Nimetz|r
    .accept 206 >>Accept Mai'Zoth
    .target Brother Nimetz
step
    .goto Stranglethorn Vale,52.93,27.60
    >>Kill |cRXP_ENEMY_Mai'Zoth|r (elite, bring help). Loot |cRXP_LOOT_Mind's Eye|r (Mai'Zoth)
    .complete 206,1
    .mob Mai'Zoth
step
    .goto Stranglethorn Vale,37.83,3.56
    >>Talk to |cRXP_FRIENDLY_Brother Nimetz|r
    .turnin 206 >>Turn in Mai'Zoth
    .target Brother Nimetz
step
    .goto Stranglethorn Vale,27.61,76.74
    >>Talk to |cRXP_FRIENDLY_Fin Fizracket|r
    .turnin 348 >>Turn in Stranglethorn Fever
    .target Fin Fizracket
step
    .goto Stranglethorn Vale,26.69,73.61
    >>Talk to |cRXP_FRIENDLY_Captain Hecklebury Smotts|r
    .turnin 8551 >>Turn in The Captain's Chest
    .target Captain Hecklebury Smotts
step
    .goto Stranglethorn Vale,23.25,72.10,0
    >>|cRXP_WARN_The next quests are for level 45 and up. If you're lower, do another zone of your level first|r
    .xp 45
step
    .goto Stranglethorn Vale,23.25,72.10
    >>Kill |cRXP_ENEMY_Mok'rash|r until you get |cRXP_LOOT_Monogrammed Sash|r, then use it to start the quest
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
    .goto Stranglethorn Vale,28.36,76.35
    >>Talk to |cRXP_FRIENDLY_Oglethorpe Obnoticus|r
    .turnin -836,1 >>Turn in Rescue OOX-09/HL! if you have it
    .turnin -648,1 >>Turn in Rescue OOX-17/TN! if you have it
    .turnin -2767,1 >>Turn in Rescue OOX-22/FE! if you have it
    .target Oglethorpe Obnoticus
    .isOnQuest 836,648,2767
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
    .goto Stranglethorn Vale,33.79,77.68
    >>Open |cRXP_PICK_Half-Buried Bottle|r until you get |cRXP_LOOT_Carefully Folded Note|r, then use it to start the quest
    .collect 4098,1,594
    .use 4098
    .accept 594 >>Accept Message in a Bottle
step
    .goto Stranglethorn Vale,38.53,80.58
    >>Talk to |cRXP_FRIENDLY_Princess Poobah|r
    .turnin 594 >>Turn in Message in a Bottle
    .accept 630 >>Accept Message in a Bottle
    .target Princess Poobah
step
    .goto Stranglethorn Vale,40.95,83.90
    >>Kill |cRXP_ENEMY_King Mukla|r (elite, bring help). Loot |cRXP_LOOT_Shackle Key|r (Message in a Bottle)
    .complete 630,1
    .mob King Mukla
step
    .goto Stranglethorn Vale,38.53,80.58
    >>Talk to |cRXP_FRIENDLY_Princess Poobah|r
    .turnin 630 >>Turn in Message in a Bottle
    .target Princess Poobah
step
    .goto Stranglethorn Vale,32.45,81.57
    >>Kill |cRXP_ENEMY_Negolash|r (elite, bring help). Loot |cRXP_LOOT_Smotts' Cutlass|r (Facing Negolash)
    .complete 8554,1
    .mob Negolash
step
    .goto Stranglethorn Vale,27.14,77.45
    >>Talk to |cRXP_FRIENDLY_Whiskey Slim|r
    .accept 580 >>Accept Whiskey Slim's Lost Grog
    .target Whiskey Slim
step
    .goto Stranglethorn Vale,26.69,73.61
    >>Talk to |cRXP_FRIENDLY_Captain Hecklebury Smotts|r
    .turnin 8554 >>Turn in Facing Negolash
    .target Captain Hecklebury Smotts
step
    .goto Stranglethorn Vale,30.52,47.87,0
    >>|cRXP_WARN_The next quests are for level 50 and up. If you're lower, do another zone of your level first|r
    .xp 50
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
    .goto The Hinterlands,77.35,83.27
    >>Open |cRXP_PICK_Pupellyverbos Port|r. Loot |cRXP_LOOT_Pupellyverbos Port|r (Whiskey Slim's Lost Grog)
    .complete 580,1
step
    .goto Stranglethorn Vale,28.51,75.77
    >>Talk to |cRXP_FRIENDLY_Rix Xizzix|r
    .accept 96379 >>Accept State Secrets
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
    .goto Stranglethorn Vale,27.14,77.45
    >>Talk to |cRXP_FRIENDLY_Whiskey Slim|r
    .turnin 580 >>Turn in Whiskey Slim's Lost Grog
    .target Whiskey Slim
]])

-- Source: guides/alliance/zones/30_48_Desolace.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 21-30
<< Alliance
#name 30-48 Desolace (A)
#displayname 30-48 Desolace
#next 39-60 Feralas (A)

step
    .goto Desolace,66.52,7.91,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Shadowshard Fragments: level 39, from Archmage Tervosh in Dustwallow Marsh
    *Reclaimers' Business in Desolace: from Roetten Stonehammer in Ironforge
    *The Visiting Mage: from Magtoor in Swamp of Sorrows
    *Brother Anton: from Brother Crowley in Stormwind City
    +On my way
step
    .goto Desolace,66.20,9.63
    >>Talk to |cRXP_FRIENDLY_Kreldig Ungor|r
    .turnin -1453,1 >>Turn in Reclaimers' Business in Desolace if you have it
    .target Kreldig Ungor
    .isOnQuest 1453
step
    .goto Desolace,66.20,9.63
    >>Talk to |cRXP_FRIENDLY_Kreldig Ungor|r
    .accept 1458 >>Accept Reagents for Reclaimers Inc.
    .target Kreldig Ungor
    *Only if you have done Reclaimers' Business in Desolace (1453, starts in Ironforge)
    .isQuestTurnedIn 1453
step
    .goto Desolace,66.44,11.82
    >>Talk to |cRXP_FRIENDLY_Vahlarriel Demonslayer|r
    .accept 1437 >>Accept Vahlarriel's Search
    .target Vahlarriel Demonslayer
step
    .goto Desolace,56.52,17.84
    >>Click |cRXP_PICK_Malem Chest|r
    .turnin 1437 >>Turn in Vahlarriel's Search
    .accept 1465 >>Accept Vahlarriel's Search
step
    .goto Desolace,77.34,20.35
    >>Kill |cRXP_ENEMY_Hatefury Hellcaller|r, |cRXP_ENEMY_Hatefury Rogue|r or |cRXP_ENEMY_Hatefury Shadowstalker|r. Loot |cRXP_LOOT_Hatefury Horn|r (Reagents for Reclaimers Inc.)
    >>Kill |cRXP_ENEMY_Hatefury Hellcaller|r, |cRXP_ENEMY_Hatefury Rogue|r or |cRXP_ENEMY_Hatefury Shadowstalker|r. Loot |cRXP_LOOT_Hatefury Claw|r (Reagents for Reclaimers Inc.)
    .complete 1458,2
    .complete 1458,1
    .mob Hatefury Hellcaller
    .mob Hatefury Rogue
    .mob Hatefury Shadowstalker
    .isOnQuest 1458
step
    .goto Desolace,66.74,10.87
    >>Talk to |cRXP_FRIENDLY_Corporal Melkins|r
    .accept 1387 >>Accept Centaur Bounty
    .target Corporal Melkins
step
    .goto Desolace,66.20,9.63
    >>Talk to |cRXP_FRIENDLY_Kreldig Ungor|r
    .turnin 1458 >>Turn in Reagents for Reclaimers Inc.
    .target Kreldig Ungor
    .isOnQuest 1458
step
    .goto Desolace,66.20,9.63
    >>Talk to |cRXP_FRIENDLY_Kreldig Ungor|r
    .accept 1459 >>Accept Reagents for Reclaimers Inc.
    .target Kreldig Ungor
    .isQuestTurnedIn 1458
step
    .goto Desolace,66.44,11.82
    >>Talk to |cRXP_FRIENDLY_Vahlarriel Demonslayer|r
    .turnin 1465 >>Turn in Vahlarriel's Search
    .accept 1438 >>Accept Vahlarriel's Search
    .accept 97284 >>Accept Vahlarriel's Vengeance
    .target Vahlarriel Demonslayer
step
    .goto Desolace,67.84,25.63
    >>Kill |cRXP_ENEMY_Scorpashi Snapper|r. Loot |cRXP_LOOT_Scorpashi Venom|r (Reagents for Reclaimers Inc.)
    .complete 1459,1
    .mob Scorpashi Snapper
    .isOnQuest 1459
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
    .accept 5561 >>Accept Kodo Roundup
    .target Smeed Scrabblescrew
step
    .goto Desolace,51.47,59.16
    >>Go to |cRXP_PICK_Aged Kodo|r, |cRXP_PICK_Dying Kodo|r or |cRXP_PICK_Ancient Kodo|r and do what the quest asks (Kodo Roundup)
    .complete 5561,1
    .use 13892
    .target Aged Kodo
    .target Dying Kodo
    .target Ancient Kodo
step
    .goto Desolace,52.61,57.46
    >>Kill |cRXP_ENEMY_Aged Kodo|r. Loot |cRXP_LOOT_Aged Kodo Hide|r (Reagents for Reclaimers Inc.)
    .complete 1459,2
    .mob Aged Kodo
    .isOnQuest 1459
step
    .goto Desolace,60.86,61.86
    >>Talk to |cRXP_FRIENDLY_Smeed Scrabblescrew|r
    .turnin 5561 >>Turn in Kodo Roundup
    .turnin 5821 >>Turn in Bodyguard for Hire
    .target Smeed Scrabblescrew
step
    .goto Desolace,70.06,45.53
    >>Kill |cRXP_ENEMY_Kolkar Mauler|r, |cRXP_ENEMY_Kolkar Scout|r or |cRXP_ENEMY_Kolkar Windchaser|r. Loot |cRXP_LOOT_Centaur Ear|r (Centaur Bounty)
    .complete 1387,1
    .mob Kolkar Mauler
    .mob Kolkar Scout
    .mob Kolkar Windchaser
step
    .goto Desolace,56.09,29.16
    >>Kill |cRXP_ENEMY_Burning Blade Reaver|r (Vahlarriel's Vengeance)
    .complete 97284,2
    .mob Burning Blade Reaver
step
    .goto Desolace,55.00,26.20
    >>Click |cRXP_PICK_Mysterious Book|r
    .accept 79950 >>Accept Demons and You
step
    .goto Desolace,55.00,26.20
    >>Open |cRXP_PICK_Mysterious Book|r. Loot |cRXP_LOOT_Demons and You|r (Demons and You)
    *Demons and You: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 79950,1
step
    .goto Desolace,54.86,26.13
    >>Talk to |cRXP_FRIENDLY_Dalinda Malem|r
    .turnin 1438 >>Turn in Vahlarriel's Search
    .accept 1439 >>Accept Search for Tyranis
    .target Dalinda Malem
step
    .goto Desolace,54.80,27.79
    >>Kill |cRXP_ENEMY_Burning Blade Felsworn|r (Vahlarriel's Vengeance)
    >>Kill |cRXP_ENEMY_Burning Blade Augur|r (Vahlarriel's Vengeance)
    >>Kill |cRXP_ENEMY_Tyranis Malem|r. Loot |cRXP_LOOT_Tyranis' Pendant|r (Search for Tyranis)
    .complete 97284,4
    .complete 97284,1
    .complete 1439,1
    .mob Burning Blade Felsworn
    .mob Burning Blade Augur
    .mob Tyranis Malem
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .accept 5741 >>Accept Sceptre of Light
    .target Azore Aldamort
step
    .goto Desolace,53.17,27.35
    >>Kill |cRXP_ENEMY_Burning Blade Adept|r (Vahlarriel's Vengeance)
    .complete 97284,3
    .mob Burning Blade Adept
step
    .goto Desolace,54.86,26.13
    >>Talk to |cRXP_FRIENDLY_Dalinda Malem|r
    .turnin 1439 >>Turn in Search for Tyranis
    .accept 1440 >>Accept Return to Vahlarriel
    .target Dalinda Malem
step
    .goto Desolace,58.27,30.91
    >>Rescue Dalinda Malem (Return to Vahlarriel)
    .complete 1440,1
step
    .goto Desolace,55.17,30.15
    >>Kill |cRXP_ENEMY_Burning Blade Seer|r. Loot |cRXP_LOOT_Sceptre of Light|r (Sceptre of Light)
    .complete 5741,1
    .mob Burning Blade Seer
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .turnin 5741 >>Turn in Sceptre of Light
    .target Azore Aldamort
step
    .goto Desolace,36.07,30.41
    >>Click |cRXP_PICK_Rackmore's Log|r
    .accept 6161 >>Accept Claim Rackmore's Treasure!
step
    .goto Desolace,33.02,31.10
    >>Kill |cRXP_ENEMY_Drysnap Crawler|r or |cRXP_ENEMY_Drysnap Pincer|r. Loot |cRXP_LOOT_Rackmore's Silver Key|r (Claim Rackmore's Treasure!)
    .complete 6161,1
    .mob Drysnap Crawler
    .mob Drysnap Pincer
step
    .goto Desolace,34.55,23.24
    >>Kill |cRXP_ENEMY_Slitherblade Naga|r, |cRXP_ENEMY_Slitherblade Warrior|r or |cRXP_ENEMY_Slitherblade Myrmidon|r. Loot |cRXP_LOOT_Rackmore's Golden Key|r (Claim Rackmore's Treasure!)
    .complete 6161,2
    .mob Slitherblade Naga
    .mob Slitherblade Warrior
    .mob Slitherblade Myrmidon
step
    .goto Desolace,30.00,8.71
    >>Click |cRXP_PICK_Rackmore's Chest|r
    .turnin 6161 >>Turn in Claim Rackmore's Treasure!
step
    .goto Desolace,66.44,11.82
    >>Talk to |cRXP_FRIENDLY_Vahlarriel Demonslayer|r
    .turnin 1440 >>Turn in Return to Vahlarriel
    .turnin 97284 >>Turn in Vahlarriel's Vengeance
    .target Vahlarriel Demonslayer
step
    .goto Desolace,66.74,10.87
    >>Talk to |cRXP_FRIENDLY_Corporal Melkins|r
    .turnin 1387 >>Turn in Centaur Bounty
    .target Corporal Melkins
step
    .goto Desolace,66.20,9.63
    >>Talk to |cRXP_FRIENDLY_Kreldig Ungor|r
    .turnin 1459 >>Turn in Reagents for Reclaimers Inc.
    .target Kreldig Ungor
    .isOnQuest 1459
step
    .goto Desolace,66.20,9.63,0
    >>|cRXP_WARN_The next quests are for level 35 and up. If you're lower, do another zone of your level first|r
    .xp 35
step
    .goto Desolace,66.20,9.63
    >>Talk to |cRXP_FRIENDLY_Kreldig Ungor|r
    .accept 1454 >>Accept The Karnitol Shipwreck
    .target Kreldig Ungor
    *Only if you have done Reclaimers' Business in Desolace (1453, starts in Ironforge)
    .isQuestTurnedIn 1453
step
    .goto Desolace,66.20,9.63
    >>Talk to |cRXP_FRIENDLY_Kreldig Ungor|r
    .accept 1466 >>Accept Reagents for Reclaimers Inc.
    .target Kreldig Ungor
    .isQuestTurnedIn 1459
step
    .goto Desolace,66.52,7.91
    >>Talk to |cRXP_FRIENDLY_Brother Anton|r
    .turnin -6141,1 >>Turn in Brother Anton if you have it
    .accept 261 >>Accept Down the Scarlet Path
    .target Brother Anton
    *Down the Scarlet Path: needed for quests in Scarlet Monastery
step
    .goto Desolace,66.66,10.93
    >>Talk to |cRXP_FRIENDLY_Captain Pentigast|r
    .accept 93224 >>Accept Carved Centaur Totems
    .target Captain Pentigast
step
    .goto Desolace,62.33,38.99
    >>Talk to |cRXP_FRIENDLY_Bibbly F'utzbuckle|r
    .accept 5501 >>Accept Bone Collector
    .target Bibbly F'utzbuckle
step
    .goto Desolace,52.18,58.57
    >>Open |cRXP_PICK_Kodo Bones|r. Loot |cRXP_LOOT_Kodo Bone|r (Bone Collector)
    .complete 5501,1
step
    .goto Desolace,47.83,61.83
    >>Talk to |cRXP_FRIENDLY_Hornizz Brimbuzzle|r
    .accept 6134 >>Accept Ghost-o-plasm Round Up
    .target Hornizz Brimbuzzle
step
    .goto Desolace,56.88,75.49
    >>Kill |cRXP_ENEMY_Mage Hunter|r. Loot |cRXP_LOOT_Felhound Brain|r (Reagents for Reclaimers Inc.)
    .complete 1466,1
    .mob Mage Hunter
    .isOnQuest 1466
step
    .goto Desolace,63.86,88.83
    >>Kill |cRXP_ENEMY_Undead Ravager|r (Down the Scarlet Path)
    >>Kill |cRXP_ENEMY_Centaur Spectre|r. Loot |cRXP_LOOT_Ghost-o-plasm|r. You need |cRXP_LOOT_Crate of Ghost Magnets|r for this, which the quest gives you (Ghost-o-plasm Round Up)
    .complete 261,1
    .complete 6134,1
    .use 15848
    .mob Undead Ravager
    .mob Centaur Spectre
step
    .goto Desolace,51.79,83.52
    >>Kill |cRXP_ENEMY_Doomwarder Captain|r or |cRXP_ENEMY_Kaskk|r. Loot |cRXP_LOOT_Doomwarder Blood|r (Reagents for Reclaimers Inc.)
    .complete 1466,3
    .mob Doomwarder Captain
    .mob Kaskk
    .isOnQuest 1466
step
    .goto Desolace,50.35,77.12
    >>Kill |cRXP_ENEMY_Nether Maiden|r. Loot |cRXP_LOOT_Nether Wing|r (Reagents for Reclaimers Inc.)
    .complete 1466,2
    .mob Nether Maiden
    .isOnQuest 1466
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
    .goto Desolace,47.51,54.62
    >>Click |cRXP_PICK_Extinguished Campfire|r
    .accept 79229 >>Accept Highway Robbery
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .turnin -93464,1 >>Turn in The Visiting Mage if you have it
    .accept 6027 >>Accept Book of the Ancients
    .target Azore Aldamort
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .accept 93465 >>Accept Notes on Draenethyst
    .target Azore Aldamort
    *Only if you have done The Visiting Mage (93464, starts in Swamp of Sorrows)
    .isQuestTurnedIn 93464
step
    .goto Desolace,36.11,30.45
    >>Click |cRXP_PICK_Karnitol's Chest|r
    .turnin 1454 >>Turn in The Karnitol Shipwreck
    .isOnQuest 1454
step
    .goto Desolace,36.11,30.45
    >>Click |cRXP_PICK_Karnitol's Chest|r
    .accept 1455 >>Accept The Karnitol Shipwreck
    .isQuestTurnedIn 1454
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
    .goto Desolace,47.83,61.83
    >>Talk to |cRXP_FRIENDLY_Hornizz Brimbuzzle|r
    .turnin 6132 >>Turn in Get Me Out of Here!
    .turnin 6134 >>Turn in Ghost-o-plasm Round Up
    .target Hornizz Brimbuzzle
step
    .goto Desolace,60.86,61.86
    >>Talk to |cRXP_FRIENDLY_Smeed Scrabblescrew|r
    .turnin 5943 >>Turn in Gizelton Caravan
    .target Smeed Scrabblescrew
step
    .goto Desolace,69.28,76.40
    >>Kill |cRXP_ENEMY_Magram Guardian|r, |cRXP_ENEMY_Magram Stormer|r or |cRXP_ENEMY_Magram Wrangler|r. Loot |cRXP_LOOT_Carved Centaur Totem|r (Carved Centaur Totems)
    .complete 93224,1
    .mob Magram Guardian
    .mob Magram Stormer
    .mob Magram Wrangler
step
    .goto Desolace,80.87,76.54
    >>Kill |cRXP_ENEMY_Gimashi|r. Loot |cRXP_LOOT_Gimashi's Findings|r (Notes on Draenethyst)
    .complete 93465,1
    .mob Gimashi
    .isOnQuest 93465
step
    .goto Desolace,62.33,38.99
    >>Talk to |cRXP_FRIENDLY_Bibbly F'utzbuckle|r
    .turnin 79229 >>Turn in Highway Robbery
    .turnin 5501 >>Turn in Bone Collector
    .accept 79235 >>Accept On the Lam
    .target Bibbly F'utzbuckle
    *On the Lam: keep it, you turn it in when you go to Tokal in Stranglethorn Vale
step
    .goto Desolace,66.66,10.93
    >>Talk to |cRXP_FRIENDLY_Captain Pentigast|r
    .turnin 93224 >>Turn in Carved Centaur Totems
    .target Captain Pentigast
step
    .goto Desolace,66.20,9.63
    >>Talk to |cRXP_FRIENDLY_Kreldig Ungor|r
    .turnin 1466 >>Turn in Reagents for Reclaimers Inc.
    .target Kreldig Ungor
    .isOnQuest 1466
step
    .goto Desolace,66.20,9.63
    >>Talk to |cRXP_FRIENDLY_Kreldig Ungor|r
    .accept 1467 >>Accept Reagents for Reclaimers Inc.
    .target Kreldig Ungor
    *Reagents for Reclaimers Inc.: keep it, you turn it in when you go to Roetten Stonehammer in Ironforge
    .isQuestTurnedIn 1466
step
    .goto Desolace,66.20,9.63
    >>Talk to |cRXP_FRIENDLY_Kreldig Ungor|r
    .turnin 1455 >>Turn in The Karnitol Shipwreck
    .target Kreldig Ungor
    .isOnQuest 1455
step
    .goto Desolace,66.20,9.63
    >>Talk to |cRXP_FRIENDLY_Kreldig Ungor|r
    .accept 1456 >>Accept The Karnitol Shipwreck
    .target Kreldig Ungor
    .isQuestTurnedIn 1455
step
    .goto Desolace,28.24,6.67
    >>Kill |cRXP_ENEMY_Lord Kragaru|r. Loot |cRXP_LOOT_Book of the Ancients|r. You need |cRXP_LOOT_Gem of the Serpent|r for this, which the quest gives you (Book of the Ancients)
    .complete 6027,1
    .use 15766
    .mob Lord Kragaru
step
    .goto Desolace,29.16,11.34
    >>Kill |cRXP_ENEMY_Slitherblade Sea Witch|r or |cRXP_ENEMY_Slitherblade Tidehunter|r. Loot |cRXP_LOOT_Karnitol's Satchel|r (The Karnitol Shipwreck)
    .complete 1456,1
    .mob Slitherblade Sea Witch
    .mob Slitherblade Tidehunter
    .isOnQuest 1456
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
step
    .goto Desolace,38.88,27.16
    >>Talk to |cRXP_FRIENDLY_Azore Aldamort|r
    .turnin 6027 >>Turn in Book of the Ancients
    .target Azore Aldamort
step
    .goto Desolace,64.58,10.35
    >>Click |cRXP_PICK_Lost Shipping Crate|r
    .accept 94841 >>Accept Lost Shipping Crate (level 36)
    *Lost Shipping Crate: keep it, you turn it in when you go to Friz Frazzlespark in Riverglades
step
    .goto Desolace,66.20,9.63
    >>Talk to |cRXP_FRIENDLY_Kreldig Ungor|r
    .turnin 1456 >>Turn in The Karnitol Shipwreck
    .target Kreldig Ungor
    .isOnQuest 1456
step
    .goto Desolace,66.20,9.63
    >>Talk to |cRXP_FRIENDLY_Kreldig Ungor|r
    .accept 1457 >>Accept The Karnitol Shipwreck
    .target Kreldig Ungor
    *The Karnitol Shipwreck: keep it, you turn it in when you go to Roetten Stonehammer in Ironforge
    .isQuestTurnedIn 1456
step
    .goto Desolace,66.52,7.91
    >>Talk to |cRXP_FRIENDLY_Brother Anton|r
    .turnin 261 >>Turn in Down the Scarlet Path
    .accept 1052 >>Accept Down the Scarlet Path
    .target Brother Anton
    *Down the Scarlet Path: keep it, you turn it in when you go to Raleigh the Devout in Hillsbrad Foothills
    *Down the Scarlet Path: needed for quests in Scarlet Monastery
step
    .goto Desolace,68.50,8.88,0
    >>|cRXP_WARN_The next quests are for level 39 and up. If you're lower, do another zone of your level first|r
    .xp 39
step
    .goto Desolace,68.50,8.88
    >>Talk to |cRXP_FRIENDLY_Talendria|r
    .accept 7041 >>Accept Vyletongue Corruption (level 41)
    .target Talendria
    *Vyletongue Corruption: done inside Maraudon. Pick it up now, finish it with a group
step
    .goto Desolace,62.20,39.63
    >>Talk to |cRXP_FRIENDLY_Willow|r
    .accept 7028 >>Accept Twisted Evils (level 41)
    .target Willow
    *Twisted Evils: a quest of Maraudon, done there or close by
step
    .goto Desolace,50.42,86.65
    >>Talk to |cRXP_FRIENDLY_Centaur Pariah|r
    .accept 7067 >>Accept The Pariah's Instructions
    .target Centaur Pariah
    *The Pariah's Instructions: done inside Maraudon. Pick it up now, finish it with a group
step
    .goto Desolace,43.47,78.93
    >>Talk to |cRXP_FRIENDLY_Umarak|r
    .accept 96222 >>Accept Khan Hratha
    .target Umarak
step
    .goto Desolace,29.55,52.00
    >>Kill |cRXP_ENEMY_Khan Hratha|r (elite, bring help). Loot |cRXP_LOOT_Maraudine Key Fragment|r (Khan Hratha)
    .complete 96222,1
    .mob Khan Hratha
step
    .goto Desolace,28.13,55.59
    >>Kill |cRXP_ENEMY_Shadowshard Smasher|r or |cRXP_ENEMY_Shadowshard Rumbler|r (elite, bring help). Loot |cRXP_LOOT_Shadowshard Fragment|r (Shadowshard Fragments)
    *Shadowshard Fragments: keep it, you turn it in when you go to Archmage Tervosh in Dustwallow Marsh
    .complete 7070,1
    .mob Shadowshard Smasher
    .mob Shadowshard Rumbler
    .isOnQuest 7070
step
    .goto Desolace,29.66,60.48
    >>Kill |cRXP_ENEMY_The Nameless Prophet|r, |cRXP_ENEMY_Cursed Centaur|r or |cRXP_ENEMY_Spirit of Gelk|r (elite, bring help). Loot |cRXP_LOOT_Theradric Crystal Carving|r (Twisted Evils)
    .complete 7028,1
    .mob The Nameless Prophet
    .mob Cursed Centaur
    .mob Spirit of Gelk
step
    .goto Desolace,31.90,63.80
    >>Talk to |cRXP_FRIENDLY_Cavindra|r
    .accept 7044 >>Accept Legends of Maraudon (level 41)
    .target Cavindra
    *Legends of Maraudon: keep it, you turn it in when you go to Celebras the Redeemed in Maraudon
    *Legends of Maraudon: done inside Maraudon. Pick it up now, finish it with a group
step
    .goto Desolace,43.47,78.93
    >>Talk to |cRXP_FRIENDLY_Umarak|r
    .turnin 96222 >>Turn in Khan Hratha
    .target Umarak
step
    .goto Desolace,62.20,39.63
    >>Talk to |cRXP_FRIENDLY_Willow|r
    .turnin 7028 >>Turn in Twisted Evils
    .target Willow
step
    .goto Desolace,63.83,10.67,0
    >>|cRXP_WARN_The next quests are for level 48 and up. If you're lower, do another zone of your level first|r
    .xp 48
step
    .goto Desolace,63.83,10.67
    >>Talk to |cRXP_FRIENDLY_Keeper Marandis|r
    .accept 7065 >>Accept Corruption of Earth and Seed
    .target Keeper Marandis
    *Corruption of Earth and Seed: done inside Maraudon. Pick it up now, finish it with a group
]])

-- Source: guides/alliance/zones/30_53_Alterac_Mountains.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 21-30
<< Alliance
#name 30-53 Alterac Mountains (A)
#displayname 30-53 Alterac Mountains
#next 40-51 The Hinterlands (A)

step
    .goto Alterac Mountains,48.49,57.30,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Syndicate Assassins: level 30, from Magistrate Henry Maleb in Hillsbrad Foothills
    *Crushridge Bounty: level 33, from Marshal Redpath in Hillsbrad Foothills
    *Preserving Knowledge: level 35, from Loremaster Dibbs in Hillsbrad Foothills
    *Baron's Demise: level 37, from Magistrate Henry Maleb in Hillsbrad Foothills
    *Dark Council: level 37, from Magistrate Henry Maleb in Hillsbrad Foothills
    *The Perenolde Tiara: level 37, from Count Remington Ridgewell in Stormwind City
    *The Star, the Hand and the Heart: level 41, from Gerrig Bonegrip in Ironforge
    *Magical Analysis: from Baron Revilgaz in Stranglethorn Vale
    +On my way
step
    .goto Alterac Mountains,12.30,56.30
    >>Talk to |cRXP_FRIENDLY_Denaaris Stargale|r
    .turnin -94946,1 >>Turn in The Magical City of Dalaran if you have it
    .target Denaaris Stargale
    .isOnQuest 94946
step << Skyborne
    .goto Alterac Mountains,12.30,56.30
    >>Talk to |cRXP_FRIENDLY_Denaaris Stargale|r
    .accept 94947 >>Accept Welcome to Azeroth << Skyborne
    .target Denaaris Stargale
step << Skyborne
    .goto Alterac Mountains,12.04,56.21
    >>Go to |cRXP_PICK_Skyborne Portal to Stormwind|r and do what the quest asks (Welcome to Azeroth)
    *Welcome to Azeroth: keep it, you turn it in when you go to Highlord Bolvar Fordragon in Stormwind City
    .complete 94947,1
step
    .goto Alterac Mountains,58.35,66.70
    >>Kill |cRXP_ENEMY_Syndicate Footpad|r (Syndicate Assassins)
    >>Kill |cRXP_ENEMY_Syndicate Thief|r (Syndicate Assassins)
    *Syndicate Assassins: keep it, you turn it in when you go to Magistrate Henry Maleb in Hillsbrad Foothills
    .complete 505,1
    .complete 505,2
    .mob Syndicate Footpad
    .mob Syndicate Thief
    .isOnQuest 505
step
    .goto Alterac Mountains,58.32,67.92,0
    >>|cRXP_WARN_The next quests are for level 31 and up. If you're lower, do another zone of your level first|r
    .xp 31
step
    .goto Alterac Mountains,58.32,67.92
    >>Click |cRXP_PICK_Syndicate Documents|r
    .accept 510 >>Accept Foreboding Plans
    .accept 511 >>Accept Encrypted Letter
    *Encrypted Letter: keep it, you turn it in when you go to Loremaster Dibbs in Hillsbrad Foothills
step
    .goto Alterac Mountains,61.33,43.96
    >>Kill |cRXP_ENEMY_Syndicate Wizard|r or |cRXP_ENEMY_Argus Shadow Mage|r until you get |cRXP_LOOT_Singed Note|r, then use it to start the quest
    .mob Syndicate Wizard
    .mob Argus Shadow Mage
    .collect 213421,1,95534
    .use 213421
    .accept 95534 >>Accept Strahnbrad Mystery
step
    .goto Alterac Mountains,60.10,45.58
    >>Kill |cRXP_ENEMY_Ancient Fire Elemental|r (Strahnbrad Mystery)
    *Strahnbrad Mystery: keep it, you turn it in when you go to Kundric Zanden in Hillsbrad Foothills
    .complete 95534,1
    .mob Ancient Fire Elemental
step
    .goto Alterac Mountains,48.49,57.30
    >>Kill |cRXP_ENEMY_Crushridge Ogre|r or |cRXP_ENEMY_Crushridge Brute|r. Loot |cRXP_LOOT_Dirty Knucklebones|r (Crushridge Bounty)
    .complete 500,1
    .mob Crushridge Ogre
    .mob Crushridge Brute
    .isOnQuest 500
step
    .goto Alterac Mountains,48.40,57.60
    >>Click |cRXP_PICK_Manual|r
    .accept 79948 >>Accept Defensive Magics 101
step
    .goto Alterac Mountains,48.40,57.60
    >>Open |cRXP_PICK_Manual|r. Loot |cRXP_LOOT_Defensive Magics 101|r (Defensive Magics 101)
    *Defensive Magics 101: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 79948,1
step
    .goto Alterac Mountains,14.16,59.73
    >>Talk to |cRXP_FRIENDLY_Archmage Ansirem Runeweaver|r
    .turnin -602,1 >>Turn in Magical Analysis if you have it
    .target Archmage Ansirem Runeweaver
    .isOnQuest 602
step
    .goto Alterac Mountains,14.16,59.73
    >>Talk to |cRXP_FRIENDLY_Archmage Ansirem Runeweaver|r
    .accept 603 >>Accept Ansirem's Key (level 32)
    .target Archmage Ansirem Runeweaver
    *Ansirem's Key: keep it, you turn it in when you go to Catelyn the Blade in Stranglethorn Vale
    *Only if you have done Magical Analysis (602, starts in Stranglethorn Vale)
    .isQuestTurnedIn 602
step
    .goto Alterac Mountains,9.51,62.25,0
    >>|cRXP_WARN_The next quests are for level 35 and up. If you're lower, do another zone of your level first|r
    .xp 35
step
    .goto Alterac Mountains,9.51,62.25
    >>Talk to |cRXP_FRIENDLY_Magus Olvek|r
    .accept 96800 >>Accept Past Due
    .target Magus Olvek
    *Past Due: done inside Scarlet Monastery. Pick it up now, finish it with a group
step
    .goto Alterac Mountains,15.30,73.93
    >>Talk to |cRXP_FRIENDLY_Archmage Lan'dalock|r
    .accept 96773 >>Accept The Coldbringer's Eye
    .target Archmage Lan'dalock
    *The Coldbringer's Eye: done inside Razorfen Downs. Pick it up now, finish it with a group
step
    .goto Alterac Mountains,15.37,74.09
    >>Talk to |cRXP_FRIENDLY_Archmage Timear|r
    .accept 97130 >>Accept Ancient Gurubashi Secrets
    .target Archmage Timear
    *Ancient Gurubashi Secrets: done inside The Drowned City. Pick it up now, finish it with a group
step
    .goto Hillsbrad Foothills,48.14,59.11
    >>Talk to |cRXP_FRIENDLY_Magistrate Henry Maleb|r
    .turnin 510 >>Turn in Foreboding Plans
    .accept 512 >>Accept Noble Deaths
    .target Magistrate Henry Maleb
step
    .goto Hillsbrad Foothills,49.47,58.73
    >>Talk to |cRXP_FRIENDLY_Marshal Redpath|r
    .turnin 500 >>Turn in Crushridge Bounty
    .target Marshal Redpath
    .isOnQuest 500
step
    .goto Hillsbrad Foothills,49.47,58.73
    >>Talk to |cRXP_FRIENDLY_Marshal Redpath|r
    .accept 504 >>Accept Crushridge Warmongers
    .target Marshal Redpath
    .isQuestTurnedIn 500
step
    .goto Alterac Mountains,60.26,43.98
    >>Kill |cRXP_ENEMY_Argus Shadow Mage|r (Dark Council)
    +Dark Council: part 1 done
    .mob Argus Shadow Mage
    .isOnQuest 537
step
    .goto Alterac Mountains,51.10,40.31
    >>Kill |cRXP_ENEMY_Crushridge Ogre|r or |cRXP_ENEMY_Crushridge Brute|r. Loot |cRXP_LOOT_Recovered Tome|r (Preserving Knowledge)
    .complete 540,1
    .mob Crushridge Ogre
    .mob Crushridge Brute
    .isOnQuest 540
step
    .goto Alterac Mountains,56.28,26.70
    >>Kill |cRXP_ENEMY_Baron Vardus|r. Loot |cRXP_LOOT_Head of Baron Vardus|r (Baron's Demise)
    *Baron's Demise: keep it, you turn it in when you go to Magistrate Henry Maleb in Hillsbrad Foothills
    .complete 523,1
    .mob Baron Vardus
    .isOnQuest 523
step
    .goto Alterac Mountains,41.26,17.92
    >>Kill |cRXP_ENEMY_Syndicate Assassin|r, |cRXP_ENEMY_Syndicate Enforcer|r or |cRXP_ENEMY_Syndicate Sentry|r. Loot |cRXP_LOOT_Alterac Signet Ring|r (Noble Deaths)
    *Noble Deaths: keep it, you turn it in when you go to Magistrate Henry Maleb in Hillsbrad Foothills
    .complete 512,1
    .mob Syndicate Assassin
    .mob Syndicate Enforcer
    .mob Syndicate Sentry
step
    .goto Alterac Mountains,39.22,14.31
    >>Kill |cRXP_ENEMY_Nagaz|r. Loot |cRXP_LOOT_Head of Nagaz|r (Dark Council)
    *Dark Council: keep it, you turn it in when you go to Magistrate Henry Maleb in Hillsbrad Foothills
    .complete 537,1
    .complete 537,2
    .mob Nagaz
    .isOnQuest 537
step
    .goto Alterac Mountains,39.18,14.66
    >>Open |cRXP_PICK_Worn Wooden Chest|r until you get |cRXP_LOOT_Ensorcelled Parchment|r, then use it to start the quest
    .collect 3706,1,551
    .use 3706
    .accept 551 >>Accept The Ensorcelled Parchment
    *The Ensorcelled Parchment: keep it, you turn it in when you go to Loremaster Dibbs in Hillsbrad Foothills
step
    .goto Alterac Mountains,38.42,46.38
    >>Open |cRXP_PICK_Weathered Bookcase|r. Loot |cRXP_LOOT_Worn Leather Book|r (Preserving Knowledge)
    *Preserving Knowledge: keep it, you turn it in when you go to Loremaster Dibbs in Hillsbrad Foothills
    .complete 540,2
    .isOnQuest 540
step
    .goto Alterac Mountains,37.04,54.46
    >>Kill |cRXP_ENEMY_Crushridge Warmonger|r (elite, bring help) (Crushridge Warmongers)
    *Crushridge Warmongers: keep it, you turn it in when you go to Marshal Redpath in Hillsbrad Foothills
    .complete 504,1
    .mob Crushridge Warmonger
    .isOnQuest 504
step
    .goto Alterac Mountains,35.58,54.42
    >>Kill |cRXP_ENEMY_Grel'borg the Miser|r (elite, bring help). Loot |cRXP_LOOT_Perenolde Tiara|r (The Perenolde Tiara)
    *The Perenolde Tiara: keep it, you turn it in when you go to Count Remington Ridgewell in Stormwind City
    .complete 543,1
    .mob Grel'borg the Miser
    .isOnQuest 543
step
    .goto Alterac Mountains,35.58,54.42
    >>Kill |cRXP_ENEMY_Grel'borg the Miser|r (elite, bring help). Loot |cRXP_LOOT_Star of Xil'yeh|r (The Star, the Hand and the Heart)
    *The Star, the Hand and the Heart: keep it, you turn it in when you go to Gerrig Bonegrip in Ironforge
    .complete 735,1
    .mob Grel'borg the Miser
    .isOnQuest 735
step
    .goto Alterac Mountains,17.80,65.95,0
    >>|cRXP_WARN_The next quests are for level 42 and up. If you're lower, do another zone of your level first|r
    .xp 42
step
    .goto Alterac Mountains,17.80,65.95
    >>Talk to |cRXP_FRIENDLY_Ranath Nightstride|r
    .accept 96771 >>Accept Vengeance of the Highborne
    .target Ranath Nightstride
    *Vengeance of the Highborne: done inside Krol'dok Stronghold. Pick it up now, finish it with a group
step
    .goto Alterac Mountains,15.30,73.93
    >>Talk to |cRXP_FRIENDLY_Archmage Lan'dalock|r
    .accept 96770 >>Accept The Witch Doctor's Head
    .target Archmage Lan'dalock
    *The Witch Doctor's Head: done inside Zul'Farrak. Pick it up now, finish it with a group
step
    .goto Alterac Mountains,15.30,73.93,0
    >>|cRXP_WARN_The next quests are for level 50 and up. If you're lower, do another zone of your level first|r
    .xp 50
step
    .goto Alterac Mountains,15.30,73.93
    >>Talk to |cRXP_FRIENDLY_Archmage Lan'dalock|r
    .accept 96772 >>Accept The Dragon's Journal
    .target Archmage Lan'dalock
    *The Dragon's Journal: done inside Alcaz Prison. Pick it up now, finish it with a group
step
    .goto Alterac Mountains,21.62,73.18
    >>Talk to |cRXP_FRIENDLY_Orphan Matron Aria|r
    .turnin -96812,1 >>Turn in Thicker Than Water if you have it
    .accept 96797 >>Accept The Orphan
    .target Orphan Matron Aria
    *The Orphan: keep it, you turn it in when you go to Lieutenant Connar in Blasted Lands
]])

-- Source: guides/alliance/zones/32_57_Swamp_of_Sorrows.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-40
<< Alliance
#name 32-57 Swamp of Sorrows (A)
#displayname 32-57 Swamp of Sorrows
#next 49-60 Burning Steppes (A)

step
    .goto Swamp of Sorrows,22.87,48.19,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Dream Dust in the Swamp: level 33, from Krazek in Stranglethorn Vale
    *Mazen's Behest: level 38, from Acolyte Dellis in Stormwind City
    *In Search of The Temple: level 40, from Brohann Caskbelly in Stormwind City
    *Into The Temple of Atal'Hakkar: level 47, from Brohann Caskbelly in Stormwind City
    *Abridged Notes on Draenethyst: from Azore Aldamort in Desolace
    *Cortello's Riddle: from Cortello's Riddle in Stranglethorn Vale
    *Petty Squabbles: from Ambassador Ardalan in Blasted Lands
    +On my way
step
    .goto Swamp of Sorrows,14.31,61.27
    >>Kill |cRXP_ENEMY_Adolescent Whelp|r or |cRXP_ENEMY_Dreaming Whelp|r. Loot |cRXP_LOOT_Speck of Dream Dust|r (Dream Dust in the Swamp)
    *Dream Dust in the Swamp: keep it, you turn it in when you go to Krazek in Stranglethorn Vale
    .complete 1116,1
    .mob Adolescent Whelp
    .mob Dreaming Whelp
    .isOnQuest 1116
step
    .goto Swamp of Sorrows,26.74,59.83
    >>Talk to |cRXP_FRIENDLY_Watcher Biggs|r
    .accept 1396 >>Accept Encroaching Wildlife
    .target Watcher Biggs
step
    .goto Swamp of Sorrows,25.38,59.33
    >>Kill |cRXP_ENEMY_Sorrow Spinner|r (Encroaching Wildlife)
    .complete 1396,2
    .mob Sorrow Spinner
step
    .goto Swamp of Sorrows,22.30,50.41
    >>Talk to |cRXP_FRIENDLY_Father Tuttle|r
    .accept 93585 >>Accept This Light of Mine
    .target Father Tuttle
step
    .goto Swamp of Sorrows,24.72,32.64
    >>Talk to |cRXP_FRIENDLY_Karana|r
    .accept 93429 >>Accept Blood of My Blood
    .target Karana
step
    .goto Swamp of Sorrows,26.00,31.50
    >>Confront Lorthuna (This Light of Mine)
    .complete 93585,1
step
    .goto Swamp of Sorrows,25.98,31.40
    >>Talk to |cRXP_FRIENDLY_Magtoor|r
    .turnin 93585 >>Turn in This Light of Mine
    .accept 1389 >>Accept Draenethyst Crystals
    .target Magtoor
step
    .goto Swamp of Sorrows,26.51,30.35
    >>Talk to |cRXP_FRIENDLY_Pelluk|r
    .accept 93430 >>Accept Taking the Bait Back
    .target Pelluk
step
    .goto Swamp of Sorrows,30.44,38.94
    >>Kill |cRXP_ENEMY_Young Sawtooth Crocolisk|r (Encroaching Wildlife)
    >>Kill |cRXP_ENEMY_Swamp Jaguar|r (Encroaching Wildlife)
    .complete 1396,1
    .complete 1396,3
    .mob Young Sawtooth Crocolisk
    .mob Swamp Jaguar
step
    .goto Swamp of Sorrows,26.74,59.83
    >>Talk to |cRXP_FRIENDLY_Watcher Biggs|r
    .turnin 1396 >>Turn in Encroaching Wildlife
    .accept 1421 >>Accept The Lost Caravan
    .target Watcher Biggs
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
    .goto Swamp of Sorrows,64.46,18.30
    >>Open |cRXP_PICK_Caravan Chest|r. Loot |cRXP_LOOT_Wizards' Reagents|r (The Lost Caravan)
    .complete 1421,1
step
    .goto Swamp of Sorrows,26.51,30.35
    >>Talk to |cRXP_FRIENDLY_Pelluk|r
    .turnin 93430 >>Turn in Taking the Bait Back
    .target Pelluk
step
    .goto Swamp of Sorrows,25.98,31.40
    >>Talk to |cRXP_FRIENDLY_Magtoor|r
    .turnin 1389 >>Turn in Draenethyst Crystals
    .target Magtoor
step
    .goto Swamp of Sorrows,24.72,32.64
    >>Talk to |cRXP_FRIENDLY_Karana|r
    .turnin 93429 >>Turn in Blood of My Blood
    .target Karana
step
    .goto Swamp of Sorrows,25.16,54.03
    >>Talk to |cRXP_FRIENDLY_Amaryllis Webb|r
    .accept 93176 >>Accept My Little Friends
    .target Amaryllis Webb
step
    .goto Swamp of Sorrows,26.74,59.83
    >>Talk to |cRXP_FRIENDLY_Watcher Biggs|r
    .turnin 1421 >>Turn in The Lost Caravan
    .target Watcher Biggs
step
    .goto Swamp of Sorrows,26.74,59.83,0
    >>|cRXP_WARN_The next quests are for level 35 and up. If you're lower, do another zone of your level first|r
    .xp 35
step
    .goto Swamp of Sorrows,26.74,59.83
    >>Talk to |cRXP_FRIENDLY_Watcher Biggs|r
    .accept 1398 >>Accept Driftwood
    .target Watcher Biggs
step
    .goto Stranglethorn Vale,45.15,19.54
    >>Kill |cRXP_ENEMY_Arbor Tarantula|r. Loot |cRXP_LOOT_Arbor Tarantula Specimen|r. You need |cRXP_LOOT_Entomology Starter Kit|r for this, which the quest gives you (My Little Friends)
    .complete 93176,1
    .use 213565
    .mob Arbor Tarantula
step
    .goto Desolace,50.99,58.18
    >>Kill |cRXP_ENEMY_Flesh Picker|r. Loot |cRXP_LOOT_Flesh Picker Specimen|r. You need |cRXP_LOOT_Entomology Starter Kit|r for this, which the quest gives you (My Little Friends)
    .complete 93176,3
    .use 213565
    .mob Flesh Picker
step
    .goto Arathi Highlands,61.17,55.34
    >>Kill |cRXP_ENEMY_Hay Weevil|r. Loot |cRXP_LOOT_Hay Weevil Specimen|r. You need |cRXP_LOOT_Entomology Starter Kit|r for this, which the quest gives you (My Little Friends)
    .complete 93176,2
    .use 213565
    .mob Hay Weevil
step
    .goto Swamp of Sorrows,83.51,13.78
    >>Open |cRXP_PICK_Sundried Driftwood|r. Loot |cRXP_LOOT_Sundried Driftwood|r (Driftwood)
    .complete 1398,1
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
    .goto Swamp of Sorrows,54.90,34.10
    >>Kill |cRXP_ENEMY_Noboru the Cudgel|r until you get |cRXP_LOOT_Noboru's Cudgel|r, then use it to start the quest
    .mob Noboru the Cudgel
    .collect 6196,1,1392
    .use 6196
    .accept 1392 >>Accept Noboru the Cudgel
step
    .goto Swamp of Sorrows,47.81,39.76
    >>Click |cRXP_PICK_Galen's Strongbox|r
    .turnin 1393 >>Turn in Galen's Escape
step
    .goto Swamp of Sorrows,25.98,31.40
    >>Talk to |cRXP_FRIENDLY_Magtoor|r
    .turnin 1392 >>Turn in Noboru the Cudgel
    .accept 93464 >>Accept The Visiting Mage
    .target Magtoor
    *The Visiting Mage: keep it, you turn it in when you go to Azore Aldamort in Desolace
step
    .goto Swamp of Sorrows,11.49,34.74
    >>Kill |cRXP_ENEMY_Swampwalker|r, |cRXP_ENEMY_Tangled Horror|r or |cRXP_ENEMY_Swampwalker Elder|r. Loot |cRXP_LOOT_Khadgar's Essays on Dimensional Convergence|r (Mazen's Behest)
    *Mazen's Behest: keep it, you turn it in when you go to Watcher Mahar Ba in Blasted Lands
    .complete 1364,1
    .mob Swampwalker
    .mob Tangled Horror
    .mob Swampwalker Elder
    .isOnQuest 1364
step
    .goto Swamp of Sorrows,26.74,59.83
    >>Talk to |cRXP_FRIENDLY_Watcher Biggs|r
    .turnin 1398 >>Turn in Driftwood
    .accept 1425 >>Accept Deliver the First Shipment
    .accept 94929 >>Accept Deliver the Second Shipment (level 36)
    .target Watcher Biggs
    *Deliver the First Shipment: keep it, you turn it in when you go to Quartermaster Lungertz in Blasted Lands
    *Deliver the Second Shipment: keep it, you turn it in when you go to Demar Brant in Riverglades
step
    .goto Swamp of Sorrows,25.16,54.03
    >>Talk to |cRXP_FRIENDLY_Amaryllis Webb|r
    .turnin 93176 >>Turn in My Little Friends
    .target Amaryllis Webb
step
    .goto Swamp of Sorrows,22.87,48.19,0
    >>|cRXP_WARN_The next quests are for level 40 and up. If you're lower, do another zone of your level first|r
    .xp 40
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
    .goto Swamp of Sorrows,70.00,51.00
    >>Click |cRXP_PICK_Book|r
    .accept 81947 >>Accept Sanguine Sorcery
step
    .goto Swamp of Sorrows,70.00,51.00
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Sanguine Sorcery|r (Sanguine Sorcery)
    *Sanguine Sorcery: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 81947,1
step
    .goto Swamp of Sorrows,74.77,46.71
    >>Open |cRXP_PICK_Atal'ai Tablet|r. Loot |cRXP_LOOT_Atal'ai Tablet|r (Into The Temple of Atal'Hakkar)
    *Into The Temple of Atal'Hakkar: keep it, you turn it in when you go to Brohann Caskbelly in Stormwind City
    .complete 1475,1
    .isOnQuest 1475
step
    .goto Swamp of Sorrows,66.60,48.10
    >>Search for the Temple of Atal'Hakkar (In Search of The Temple)
    *In Search of The Temple: keep it, you turn it in when you go to Brohann Caskbelly in Stormwind City
    .complete 1448,1
    .isOnQuest 1448
step
    .goto Swamp of Sorrows,34.29,66.14,0
    >>|cRXP_WARN_The next quests are for level 52 and up. If you're lower, do another zone of your level first|r
    .xp 52
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin -2743,1 >>Turn in The Cover of Darkness if you have it
    .turnin -2783,1 >>Turn in Petty Squabbles if you have it
    .target Fallen Hero of the Horde
    .isOnQuest 2743,2783
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .accept 2801 >>Accept A Tale of Sorrow
    .target Fallen Hero of the Horde
    *Only if you have done Petty Squabbles (2783, starts in Blasted Lands)
    .isQuestTurnedIn 2783
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin -3626,1 >>Turn in Return to the Blasted Lands if you have it
    .target Fallen Hero of the Horde
    .isOnQuest 3626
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
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin -2681,1 >>Turn in The Stones That Bind Us if you have it
    .target Fallen Hero of the Horde
    .isOnQuest 2681
step
    .goto Swamp of Sorrows,34.29,66.14
    >>Talk to |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .accept 2702 >>Accept Heroes of Old
    .target Fallen Hero of the Horde
    *Only if you have done The Stones That Bind Us (2681, starts in Swamp of Sorrows)
    .isQuestTurnedIn 2681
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
    .goto Swamp of Sorrows,13.67,71.72
    >>Talk to |cRXP_FRIENDLY_Itharius|r until you get |cRXP_LOOT_Oathstone of Ysera's Dragonflight|r, then use it to start the quest
    .target Itharius
    .collect 10589,1,3374
    .use 10589
    .accept 3374 >>Accept The Essence of Eranikus
    *Only if you have done The Essence of Eranikus (3373)
    .isQuestTurnedIn 3373
step
    .goto Swamp of Sorrows,13.67,71.72,0
    >>You already carry |cRXP_LOOT_Chained Essence of Eranikus|r (The Essence of Eranikus)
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
]])

-- Source: guides/alliance/zones/34_45_Badlands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-40
<< Alliance
#name 34-45 Badlands (A)
#displayname 34-45 Badlands
#next 43-58 Searing Gorge (A)

step
    .goto Badlands,37.57,15.26,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Uldaman Reagent Run: level 39, from Ghak Healtouch in Loch Modan
    *Reclaimed Treasures: level 40, from Krom Stoutarm in Ironforge
    *An Ambassador of Evil: level 41, from Historian Karnik in Ironforge
    *Martek the Exiled: from Fizzle Brassbolts in Thousand Needles
    *Find Agmond: from Prospector Ironband in Loch Modan
    *Theldurin the Lost: from Gerrig Bonegrip in Ironforge
    +On my way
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
    *Mummies: A Guide to the Unsavory Undead: keep it, you turn it in when you go to Garion Wendell in Stormwind City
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
    .goto Badlands,42.39,52.93
    >>Talk to |cRXP_FRIENDLY_Rigglefuzz|r
    .turnin 2418 >>Turn in Power Stones
    .target Rigglefuzz
step
    .goto Badlands,42.39,52.93,0
    >>|cRXP_WARN_The next quests are for level 35 and up. If you're lower, do another zone of your level first|r
    .xp 35
step
    .goto Badlands,42.39,52.93
    >>Talk to |cRXP_FRIENDLY_Rigglefuzz|r
    .accept 703 >>Accept Barbecued Buzzard Wings
    .target Rigglefuzz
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
    .goto Badlands,53.80,43.30
    >>Talk to |cRXP_FRIENDLY_Sigrun Ironhew|r
    .accept 718 >>Accept Mirages
    .target Sigrun Ironhew
step
    .goto Badlands,66.60,22.00
    >>Open |cRXP_PICK_Excavation Supply Crate|r. Loot |cRXP_LOOT_Supply Crate|r (Mirages)
    .complete 718,1
step
    .goto Badlands,54.63,12.87
    >>Talk to |cRXP_FRIENDLY_Dorgaron|r
    .accept 97617 >>Accept Safety Checks
    .target Dorgaron
step
    .goto Badlands,53.03,33.94
    >>Click |cRXP_PICK_Crumpled Map|r
    .accept 720 >>Accept A Sign of Hope
    *A Sign of Hope: needed for quests in Uldaman
step
    .goto Badlands,53.08,34.47
    >>Open |cRXP_PICK_Explorers' League Supplies|r. Loot |cRXP_LOOT_Explorers' League Mining Helmet|r (Safety Checks)
    .complete 97617,2
step
    .goto Badlands,53.80,43.30
    >>Talk to |cRXP_FRIENDLY_Sigrun Ironhew|r
    .turnin 718 >>Turn in Mirages
    .accept 733 >>Accept Scrounging
    .target Sigrun Ironhew
step
    .goto Badlands,53.42,43.39
    >>Talk to |cRXP_FRIENDLY_Prospector Ryedol|r
    .turnin 720 >>Turn in A Sign of Hope
    .accept 719 >>Accept A Dwarf and His Tools
    .accept 721 >>Accept A Sign of Hope
    .target Prospector Ryedol
    *A Sign of Hope: needed for quests in Uldaman
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .accept 710 >>Accept Study of the Elements: Rock
    .accept 713 >>Accept Coolant Heads Prevail
    .target Lotwil Veriatus
step
    .goto Badlands,25.95,44.87,0
    >>Bring |cRXP_LOOT_Frost Oil|r: from the auction house, a vendor or a profession (Coolant Heads Prevail)
    .complete 713,1
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 713 >>Turn in Coolant Heads Prevail
    .accept 714 >>Accept Gyro... What?
    .target Lotwil Veriatus
step
    .goto Badlands,25.95,44.87,0
    >>Bring |cRXP_LOOT_Gyrochronatom|r: from the auction house, a vendor or a profession (Gyro... What?)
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
    .goto Badlands,25.82,44.24,0
    >>Bring |cRXP_LOOT_Lesser Invisibility Potion|r: from the auction house, a vendor or a profession (Liquid Stone)
    >>Bring |cRXP_LOOT_Healing Potion|r: from the auction house, a vendor or a profession (Liquid Stone)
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
    .accept 711 >>Accept Study of the Elements: Rock
    .target Lotwil Veriatus
step
    .goto Badlands,15.04,61.82
    >>Kill |cRXP_ENEMY_Giant Buzzard|r. Loot |cRXP_LOOT_Buzzard Wing|r (Barbecued Buzzard Wings)
    .complete 703,1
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
    .goto Badlands,10.74,75.86
    >>Kill |cRXP_ENEMY_Dustbelcher Mauler|r, |cRXP_ENEMY_Dustbelcher Wyrmhunter|r or |cRXP_ENEMY_Dustbelcher Shaman|r. Loot |cRXP_LOOT_Scrap Metal|r (Scrounging)
    .complete 733,1
    .mob Dustbelcher Mauler
    .mob Dustbelcher Wyrmhunter
    .mob Dustbelcher Shaman
step
    .goto Stranglethorn Vale,25.30,27.50,0
    >>You already carry |cRXP_LOOT_Primitive Drawing|r (Terror of the Desert Skies)
    .complete 78823,1
step
    .goto Stranglethorn Vale,25.30,27.50
    >>Open |cRXP_PICK_Giant Clam|r. Loot |cRXP_LOOT_Blue Pearl|r (Pearl Diving)
    .complete 705,1
step
    .goto Stranglethorn Vale,35.66,10.81
    >>Talk to |cRXP_FRIENDLY_Hemet Nesingwary|r
    .turnin 78823 >>Turn in Terror of the Desert Skies
    .accept 78830 >>Accept Terror of the Desert Skies
    .target Hemet Nesingwary
step
    .goto Badlands,21.74,68.17
    >>Kill |cRXP_ENEMY_Gharrik|r. Loot |cRXP_LOOT_Crimson Trophy Quill|r (Terror of the Desert Skies)
    *Terror of the Desert Skies: keep it, you turn it in when you go to Hemet Nesingwary in Stranglethorn Vale
    .complete 78830,1
    .mob Gharrik
step
    .goto Badlands,42.92,82.01
    >>Kill |cRXP_ENEMY_Rock Elemental|r. Loot |cRXP_LOOT_Large Stone Slab|r (Study of the Elements: Rock)
    .complete 711,1
    .mob Rock Elemental
step
    .goto Badlands,51.22,76.78
    >>Talk to |cRXP_FRIENDLY_Theldurin the Lost|r
    .turnin -687,1 >>Turn in Theldurin the Lost if you have it
    .accept 709 >>Accept Solution to Doom
    .target Theldurin the Lost
    *Solution to Doom: a quest of Uldaman, done there or close by
step
    .goto Badlands,51.22,76.78
    >>Talk to |cRXP_FRIENDLY_Theldurin the Lost|r
    .accept 692 >>Accept The Lost Fragments
    .target Theldurin the Lost
    *Only if you have done Theldurin the Lost (687, starts in Ironforge)
    .isQuestTurnedIn 687
step
    .goto Badlands,51.22,76.78
    >>Talk to |cRXP_FRIENDLY_Theldurin the Lost|r
    .turnin -737,1 >>Turn in Forbidden Knowledge if you have it
    .target Theldurin the Lost
    .isOnQuest 737
step
    .goto Badlands,50.93,67.70
    >>Kill |cRXP_ENEMY_Stonevault Bonesnapper|r or |cRXP_ENEMY_Stonevault Shaman|r. Loot |cRXP_LOOT_Indurium Flake|r (Indurium)
    .complete 1108,1
    .mob Stonevault Bonesnapper
    .mob Stonevault Shaman
    .isOnQuest 1108
step
    .goto Badlands,50.93,67.70
    >>Kill |cRXP_ENEMY_Stonevault Bonesnapper|r or |cRXP_ENEMY_Stonevault Shaman|r. Loot |cRXP_LOOT_Unstudied Artifact|r (Safety Checks)
    >>Open |cRXP_PICK_Pristine Mattock|r. Loot |cRXP_LOOT_Pristine Mattock|r (Safety Checks)
    .complete 97617,1
    .complete 97617,3
    .mob Stonevault Bonesnapper
    .mob Stonevault Shaman
step
    .goto Badlands,42.39,52.93
    >>Talk to |cRXP_FRIENDLY_Rigglefuzz|r
    .turnin 703 >>Turn in Barbecued Buzzard Wings
    .turnin 705 >>Turn in Pearl Diving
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
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 711 >>Turn in Study of the Elements: Rock
    .target Lotwil Veriatus
step
    .goto Badlands,42.32,30.12
    >>Kill |cRXP_ENEMY_Shadowforge Warrior|r or |cRXP_ENEMY_Shadowforge Chanter|r. Loot |cRXP_LOOT_Ryedol's Lucky Pick|r (A Dwarf and His Tools)
    .complete 719,1
    .mob Shadowforge Warrior
    .mob Shadowforge Chanter
step
    .goto Badlands,39.34,18.82
    >>Open |cRXP_PICK_Ancient Chest|r. Loot |cRXP_LOOT_Tablet of Ryun'eh|r (Solution to Doom)
    .complete 709,1
step
    .goto Badlands,37.90,10.59
    >>Talk to |cRXP_FRIENDLY_Hammertoe Grez|r
    .turnin 721 >>Turn in A Sign of Hope
    .accept 722 >>Accept Amulet of Secrets
    .target Hammertoe Grez
    *Amulet of Secrets: needed for quests in Uldaman
step
    .goto Badlands,38.99,19.73
    >>Kill |cRXP_ENEMY_Magregan Deepshadow|r (elite, bring help). Loot |cRXP_LOOT_Hammertoe's Amulet|r (Amulet of Secrets)
    .complete 722,1
    .mob Magregan Deepshadow
step
    .goto Badlands,37.90,10.59
    >>Talk to |cRXP_FRIENDLY_Hammertoe Grez|r
    .turnin 722 >>Turn in Amulet of Secrets
    .accept 723 >>Accept Prospect of Faith
    .target Hammertoe Grez
    *Prospect of Faith: needed for quests in Uldaman
step
    .goto Badlands,47.40,10.80
    >>Kill |cRXP_ENEMY_Shadowforge Digger|r, |cRXP_ENEMY_Shadowforge Surveyor|r or |cRXP_ENEMY_Shadowforge Ruffian|r until you get |cRXP_LOOT_Shattered Necklace|r, then use it to start the quest
    .mob Shadowforge Digger
    .mob Shadowforge Surveyor
    .mob Shadowforge Ruffian
    .collect 7666,1,2198
    .use 7666
    .accept 2198 >>Accept The Shattered Necklace (level 37)
    *The Shattered Necklace: keep it, you turn it in when you go to Talvash del Kissel in Ironforge
    *The Shattered Necklace: needed for quests in Uldaman
step
    .goto Badlands,54.63,12.87
    >>Talk to |cRXP_FRIENDLY_Dorgaron|r
    .turnin 97617 >>Turn in Safety Checks
    .target Dorgaron
step
    .goto Badlands,53.80,43.30
    >>Talk to |cRXP_FRIENDLY_Sigrun Ironhew|r
    .turnin 733 >>Turn in Scrounging
    .target Sigrun Ironhew
step
    .goto Badlands,53.42,43.39
    >>Talk to |cRXP_FRIENDLY_Prospector Ryedol|r
    .turnin 719 >>Turn in A Dwarf and His Tools
    .turnin 723 >>Turn in Prospect of Faith
    .accept 724 >>Accept Prospect of Faith
    .target Prospector Ryedol
    *Prospect of Faith: keep it, you turn it in when you go to Historian Karnik in Ironforge
    *Prospect of Faith: needed for quests in Uldaman
step
    .goto Badlands,53.87,83.91
    >>Kill |cRXP_ENEMY_Enraged Rock Elemental|r. Loot |cRXP_LOOT_Torn Scroll Fragment|r (The Lost Fragments)
    >>Kill |cRXP_ENEMY_Enraged Rock Elemental|r. Loot |cRXP_LOOT_Crumpled Scroll Fragment|r (The Lost Fragments)
    >>Kill |cRXP_ENEMY_Enraged Rock Elemental|r. Loot |cRXP_LOOT_Singed Scroll Fragment|r (The Lost Fragments)
    .complete 692,1
    .complete 692,2
    .complete 692,3
    .mob Enraged Rock Elemental
    .isOnQuest 692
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
    .accept 727 >>Accept To Ironforge for Yagyin's Digest
    .target Theldurin the Lost
    *To Ironforge for Yagyin's Digest: keep it, you turn it in when you go to Gerrig Bonegrip in Ironforge
step
    .goto Badlands,61.94,54.26,0
    >>|cRXP_WARN_The next quests are for level 39 and up. If you're lower, do another zone of your level first|r
    .xp 39
step
    .goto Badlands,61.94,54.26
    >>Talk to |cRXP_FRIENDLY_Garek|r
    .accept 732 >>Accept Tremors of the Earth (level 40)
    .target Garek
step
    .goto Badlands,53.80,43.30
    >>Talk to |cRXP_FRIENDLY_Sigrun Ironhew|r
    .accept 706 >>Accept Fiery Blaze Enchantments (level 40)
    .target Sigrun Ironhew
step
    .goto Badlands,42.10,28.88
    >>Kill |cRXP_ENEMY_Ambassador Infernus|r (elite, bring help). Loot |cRXP_LOOT_Ambassador Infernus' Bracer|r (An Ambassador of Evil)
    *An Ambassador of Evil: keep it, you turn it in when you go to Advisor Belgrum in Ironforge
    .complete 762,1
    .mob Ambassador Infernus
    .isOnQuest 762
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .accept 712 >>Accept Study of the Elements: Rock
    .target Lotwil Veriatus
step
    .goto Badlands,15.70,74.40
    >>Kill |cRXP_ENEMY_Malevolent Mirage|r until you get |cRXP_LOOT_Mirage Mirror|r, then use it to start the quest
    .mob Malevolent Mirage
    .collect 278744,1,97821
    .use 278744
    .accept 97821 >>Accept Mirage Mirror
step
    .goto Badlands,12.62,75.49,0
    >>You already carry |cRXP_LOOT_Mirage Mirror|r (Mirage Mirror)
    .complete 97821,1
step
    .goto Badlands,12.62,75.49
    >>Kill |cRXP_ENEMY_Boss Tho'grun|r. Loot |cRXP_LOOT_Sign of the Earth|r (Tremors of the Earth)
    .complete 732,1
    .mob Boss Tho'grun
step
    .goto Badlands,4.11,79.91
    >>Kill |cRXP_ENEMY_Greater Rock Elemental|r. Loot |cRXP_LOOT_Bracers of Rock Binding|r (Study of the Elements: Rock)
    .complete 712,1
    .mob Greater Rock Elemental
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 712 >>Turn in Study of the Elements: Rock
    .accept 734 >>Accept This Is Going to Be Hard
    .target Lotwil Veriatus
step
    .goto Badlands,25.82,44.24
    >>Talk to |cRXP_FRIENDLY_Lucien Tosselwrench|r
    .accept 716 >>Accept Stone Is Better than Cloth
    .target Lucien Tosselwrench
step
    .goto Badlands,25.82,44.24,0
    >>Bring |cRXP_LOOT_Patterned Bronze Bracers|r: from the auction house, a vendor or a profession (Stone Is Better than Cloth)
    .complete 716,1
step
    .goto Badlands,25.82,44.24
    >>Talk to |cRXP_FRIENDLY_Lucien Tosselwrench|r
    .turnin 716 >>Turn in Stone Is Better than Cloth
    .turnin 734 >>Turn in This Is Going to Be Hard
    .accept 777 >>Accept This Is Going to Be Hard
    .target Lucien Tosselwrench
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 777 >>Turn in This Is Going to Be Hard
    .accept 778 >>Accept This Is Going to Be Hard
    .target Lotwil Veriatus
step
    .goto Badlands,26.01,45.78
    >>Kill |cRXP_ENEMY_Fam'retor Guardian|r. Loot |cRXP_LOOT_Lotwil's Shackles of Elemental Binding|r (This Is Going to Be Hard)
    .complete 778,1
    .mob Fam'retor Guardian
step
    .goto Badlands,25.95,44.87
    >>Talk to |cRXP_FRIENDLY_Lotwil Veriatus|r
    .turnin 778 >>Turn in This Is Going to Be Hard
    .target Lotwil Veriatus
step
    .goto Badlands,50.89,62.40
    >>Click |cRXP_PICK_Battered Dwarven Skeleton|r
    .turnin -738,1 >>Turn in Find Agmond if you have it
    .isOnQuest 738
step
    .goto Badlands,50.89,62.40
    >>Click |cRXP_PICK_Battered Dwarven Skeleton|r
    .accept 739 >>Accept Murdaloc
    *Murdaloc: needed for quests in Uldaman
    *Only if you have done Find Agmond (738, starts in Loch Modan)
    .isQuestTurnedIn 738
step
    .goto Badlands,49.63,66.31
    >>Kill |cRXP_ENEMY_Murdaloc|r (Murdaloc)
    >>Kill |cRXP_ENEMY_Stonevault Bonesnapper|r (Murdaloc)
    .complete 739,1
    .complete 739,2
    .mob Murdaloc
    .mob Stonevault Bonesnapper
    .isOnQuest 739
step
    .goto Badlands,61.94,54.26
    >>Talk to |cRXP_FRIENDLY_Garek|r
    .turnin 732 >>Turn in Tremors of the Earth
    .accept 717 >>Accept Tremors of the Earth (level 40)
    .target Garek
step
    .goto Badlands,80.42,53.59
    >>Kill |cRXP_ENEMY_Scorched Guardian|r or |cRXP_ENEMY_Scalding Whelp|r (elite, bring help). Loot |cRXP_LOOT_Black Drake's Heart|r (Fiery Blaze Enchantments)
    >>Kill |cRXP_ENEMY_Hematus|r (elite, bring help). Loot |cRXP_LOOT_Chains of Hematus|r. You need |cRXP_LOOT_Sign of the Earth|r for this, which the quest gives you (Tremors of the Earth)
    >>Kill |cRXP_ENEMY_Blacklash|r (elite, bring help). Loot |cRXP_LOOT_Blacklash's Bindings|r. You need |cRXP_LOOT_Sign of the Earth|r for this, which the quest gives you (Tremors of the Earth)
    .complete 706,1
    .complete 717,2
    .complete 717,1
    .use 4640
    .mob Scorched Guardian
    .mob Scalding Whelp
    .mob Hematus
    .mob Blacklash
step
    .goto Badlands,61.94,54.26
    >>Talk to |cRXP_FRIENDLY_Garek|r
    .turnin 717 >>Turn in Tremors of the Earth
    .target Garek
step
    .goto Badlands,53.80,43.30
    >>Talk to |cRXP_FRIENDLY_Sigrun Ironhew|r
    .turnin 706 >>Turn in Fiery Blaze Enchantments
    .target Sigrun Ironhew
step
    .goto Loch Modan,65.93,65.62
    >>Talk to |cRXP_FRIENDLY_Prospector Ironband|r
    .turnin 739 >>Turn in Murdaloc
    .target Prospector Ironband
    .isOnQuest 739
step
    .goto Loch Modan,65.93,65.62
    >>Talk to |cRXP_FRIENDLY_Prospector Ironband|r
    .accept 704 >>Accept Agmond's Fate
    .target Prospector Ironband
    *Agmond's Fate: a quest of Uldaman, done there or close by
    .isQuestTurnedIn 739
step
    .goto Badlands,54.63,12.87
    >>Talk to |cRXP_FRIENDLY_Dorgaron|r
    .turnin 97821 >>Turn in Mirage Mirror
    .target Dorgaron
step
    .goto Badlands,37.57,15.26
    >>Open |cRXP_PICK_Magenta Cap Clusters|r. Loot |cRXP_LOOT_Magenta Fungus Cap|r (Uldaman Reagent Run)
    *Uldaman Reagent Run: keep it, you turn it in when you go to Ghak Healtouch in Loch Modan
    .complete 17,1
    .isOnQuest 17
step
    .goto Badlands,35.52,16.36
    >>Open |cRXP_PICK_Carved Stone Urn|r. Loot |cRXP_LOOT_Carved Stone Urn|r (Agmond's Fate)
    *Agmond's Fate: keep it, you turn it in when you go to Prospector Ironband in Loch Modan
    .complete 704,1
    .isOnQuest 704
step
    .goto Badlands,35.56,23.51
    >>Open |cRXP_PICK_Krom Stoutarm's Chest|r. Loot |cRXP_LOOT_Krom Stoutarm's Treasure|r (Reclaimed Treasures)
    *Reclaimed Treasures: keep it, you turn it in when you go to Krom Stoutarm in Ironforge
    .complete 1360,1
    .isOnQuest 1360
]])

-- Source: guides/alliance/zones/36_45_Riverglades.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-40
<< Alliance
#name 36-45 Riverglades (A)
#displayname 36-45 Riverglades
#next 39-60 Feralas (A)

step
    .goto 2548,66.15,79.62
    >>Talk to |cRXP_FRIENDLY_Ember Bladewhisper|r
    .accept 95156 >>Accept Stuff 'Em and Stick 'Em
    .target Ember Bladewhisper
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r
    .accept 94879 >>Accept Scraps of Knowledge
    .accept 94881 >>Accept Curious Trinkets
    .target Ashe Amberhall
    *Scraps of Knowledge: needed for quests in Krol'dok Stronghold
    *Curious Trinkets: needed for quests in Krol'dok Stronghold
step
    .goto 2548,66.67,81.01
    >>Talk to |cRXP_FRIENDLY_Demar Brant|r
    .turnin -94929,1 >>Turn in Deliver the Second Shipment if you have it
    .turnin -95315,1 >>Turn in The Riverglades Report if you have it
    .accept 94613 >>Accept My Kingdom for a Horse
    .accept 94877 >>Accept Saving Sunnyglade
    .target Demar Brant
step
    .goto 2548,65.90,81.11
    >>Click |cRXP_PICK_Wanted|r
    .accept 95912 >>Accept WANTED: Blademaster Kaijo (level 38)
step
    .goto 2548,65.59,80.78
    >>Click |cRXP_PICK_WANTED!|r
    .accept 95991 >>Accept WANTED: Ghostmaw (level 38)
step
    .goto 2548,63.39,80.64
    >>Talk to |cRXP_FRIENDLY_Bertrand Ironbrow|r
    .accept 95943 >>Accept Foreman's Plight
    .target Bertrand Ironbrow
step
    .goto 2548,54.89,73.00
    >>Talk to |cRXP_FRIENDLY_Benjy Wheeler|r
    .turnin 94613 >>Turn in My Kingdom for a Horse
    .accept 94614 >>Accept Freshwater Fiends
    .accept 94615 >>Accept Foal Play
    .target Benjy Wheeler
step
    .goto 2548,54.72,75.29
    >>Open |cRXP_PICK_Hay Bale|r. Loot |cRXP_LOOT_Bundle of Hay|r (Stuff 'Em and Stick 'Em)
    >>Open |cRXP_PICK_Track|r. Loot |cRXP_LOOT_Pawprint Tracing|r (Foal Play)
    .complete 95156,1
    .complete 94615,1
step
    .goto 2548,54.89,73.00
    >>Talk to |cRXP_FRIENDLY_Benjy Wheeler|r
    .turnin 94615 >>Turn in Foal Play
    .accept 94617 >>Accept Coyote Huntin'
    .accept 94618 >>Accept Wheeler's Fleeing Steeds
    .target Benjy Wheeler
step
    .goto 2548,61.64,58.82
    >>Talk to |cRXP_FRIENDLY_Picked Carcass|r
    .accept 95983 >>Accept A Feast for Buzzards
    .target Picked Carcass
step
    .goto 2548,59.53,63.97
    >>Talk to |cRXP_FRIENDLY_Watcher Cornelius|r
    .turnin 95983 >>Turn in A Feast for Buzzards
    .accept 94924 >>Accept Hunting the Hunters
    .accept 94925 >>Accept A Fur Trade
    .accept 95984 >>Accept Song of the Strider
    .target Watcher Cornelius
step
    .goto 2548,56.25,55.20
    >>Kill |cRXP_ENEMY_Rog'mar Poacher|r (Hunting the Hunters)
    .complete 94924,1
    .mob Rog'mar Poacher
step
    .goto 2548,58.98,53.58
    >>Kill |cRXP_ENEMY_Wildplains Huntress|r or |cRXP_ENEMY_Wildplains Patriarch|r. Loot |cRXP_LOOT_Prized Lion Hide|r (A Fur Trade)
    .complete 94925,1
    .mob Wildplains Huntress
    .mob Wildplains Patriarch
step
    .goto 2548,59.53,63.97
    >>Talk to |cRXP_FRIENDLY_Watcher Cornelius|r
    .turnin 94924 >>Turn in Hunting the Hunters
    .turnin 94925 >>Turn in A Fur Trade
    .accept 94928 >>Accept A Few Furs for Friz
    .accept 95064 >>Accept Preventative Measures
    .accept 95426 >>Accept Rog'mar Supplies
    .target Watcher Cornelius
step
    .goto 2548,51.16,57.18
    >>Open |cRXP_PICK_Foreman's Crate|r. Loot |cRXP_LOOT_Foreman's Crate|r (Foreman's Plight)
    .complete 95943,1
step
    .goto 2548,47.31,51.41
    >>Talk to |cRXP_FRIENDLY_Fuzzle|r
    .accept 94961 >>Accept Biting the Hand
    .target Fuzzle
step
    .goto 2548,47.57,48.55
    >>Kill |cRXP_ENEMY_Twilight Shadowmancer|r, |cRXP_ENEMY_Twilight Neophyte|r or |cRXP_ENEMY_Twilight Raider|r until you get |cRXP_LOOT_Field Marshal's Log|r, then use it to start the quest
    .mob Twilight Shadowmancer
    .mob Twilight Neophyte
    .mob Twilight Raider
    .collect 266427,1,94885
    .use 266427
    .accept 94885 >>Accept Field Marshal's Log
step
    .goto 2548,47.70,47.30,0
    >>You already carry |cRXP_LOOT_Field Marshal's Log|r (Field Marshal's Log)
    .complete 94885,1
step
    .goto 2548,47.70,47.30
    >>Talk to |cRXP_FRIENDLY_Apprentice Claire|r
    .accept 95642 >>Accept Abominable Magics
    .accept 95643 >>Accept Indiscriminate Purge
    .target Apprentice Claire
step
    .goto 2548,47.93,47.97
    >>Kill |cRXP_ENEMY_Twilight Shadowmancer|r, |cRXP_ENEMY_Twilight Neophyte|r or |cRXP_ENEMY_Twilight Raider|r. Loot |cRXP_LOOT_Twilight Finger Bone|r (Biting the Hand)
    >>Kill |cRXP_ENEMY_Twilight Raider|r (Saving Sunnyglade)
    >>Kill |cRXP_ENEMY_Empowered Brute|r (Indiscriminate Purge)
    >>Kill |cRXP_ENEMY_Twilight Ritualist|r, |cRXP_ENEMY_Empowered Brute|r or |cRXP_ENEMY_Twilight Ritual Circle|r (Abominable Magics)
    >>Kill |cRXP_ENEMY_Twilight Ritualist|r (Indiscriminate Purge)
    .complete 94961,1
    .complete 94877,1
    .complete 95643,1
    .complete 95642,1
    .complete 95643,2
    .mob Twilight Shadowmancer
    .mob Twilight Neophyte
    .mob Twilight Raider
    .mob Empowered Brute
    .mob Twilight Ritualist
    .mob Twilight Ritual Circle
step
    .goto 2548,47.37,48.42
    >>Kill |cRXP_ENEMY_Twilight Neophyte|r (Saving Sunnyglade)
    .complete 94877,3
    .mob Twilight Neophyte
step
    .goto 2548,47.70,47.30
    >>Talk to |cRXP_FRIENDLY_Apprentice Claire|r
    .turnin 95642 >>Turn in Abominable Magics
    .turnin 95643 >>Turn in Indiscriminate Purge
    .accept 95562 >>Accept Cut Off the Heads
    .target Apprentice Claire
step
    .goto 2548,46.12,49.44
    >>Kill |cRXP_ENEMY_Twilight Neophyte|r or |cRXP_ENEMY_Twilight Shadowmancer|r. Loot |cRXP_LOOT_Twilight Charm|r (Curious Trinkets)
    >>Kill |cRXP_ENEMY_Twilight Shadowmancer|r (Saving Sunnyglade)
    >>Kill |cRXP_ENEMY_Chogg'Zac|r (elite, bring help). Loot |cRXP_LOOT_Zac's Head|r (Cut Off the Heads)
    >>Kill |cRXP_ENEMY_Chogg'Zac|r (elite, bring help). Loot |cRXP_LOOT_Chogg's Head|r (Cut Off the Heads)
    >>Open |cRXP_PICK_Twilight Page|r. Loot |cRXP_LOOT_Twilight Page|r (Scraps of Knowledge)
    .complete 94881,1
    .complete 94877,2
    .complete 95562,2
    .complete 95562,1
    .complete 94879,1
    .mob Twilight Neophyte
    .mob Twilight Shadowmancer
    .mob Chogg'Zac
step
    .goto 2548,47.70,47.30
    >>Talk to |cRXP_FRIENDLY_Apprentice Claire|r
    .turnin 95562 >>Turn in Cut Off the Heads
    .accept 94884 >>Accept An Unsettling Discovery
    .target Apprentice Claire
step
    .goto 2548,52.79,42.35
    >>Talk to |cRXP_FRIENDLY_Farmer Elbrim|r
    .accept 94829 >>Accept What We Lost
    .target Farmer Elbrim
step
    .goto 2548,48.40,44.10
    >>Go to |cRXP_PICK_Loose Soil|r and do what the quest asks (What We Lost)
    .complete 94829,1
step
    .goto 2548,52.79,42.35
    >>Talk to |cRXP_FRIENDLY_Farmer Elbrim|r
    .turnin 94829 >>Turn in What We Lost
    .accept 94858 >>Accept All That's Left
    .target Farmer Elbrim
step
    .goto 2548,53.03,44.76
    >>Kill |cRXP_ENEMY_Converted Farmer|r. Loot |cRXP_LOOT_Damaged Locket|r (All That's Left)
    >>Open |cRXP_PICK_Discarded Doll|r. Loot |cRXP_LOOT_Discarded Doll|r (All That's Left)
    .complete 94858,2
    .complete 94858,1
    .mob Converted Farmer
step
    .goto 2548,58.53,42.17
    >>Kill |cRXP_ENEMY_Ghostmaw|r (elite, bring help). Loot |cRXP_LOOT_Ghostmaw's Fang|r (WANTED: Ghostmaw)
    >>Kill |cRXP_ENEMY_Blademaster Kaijo|r (elite, bring help). Loot |cRXP_LOOT_Blademaster's Banner|r (WANTED: Blademaster Kaijo)
    .complete 95991,1
    .complete 95912,1
    .mob Ghostmaw
    .mob Blademaster Kaijo
step
    .goto 2548,59.69,37.18
    >>Kill |cRXP_ENEMY_Rog'mar Trainee|r (Preventative Measures)
    >>Open |cRXP_PICK_Rog'mar Supply Crate|r. Loot |cRXP_LOOT_Rog'mar Supply Crate|r (Rog'mar Supplies)
    .complete 95064,1
    .complete 95426,1
    .mob Rog'mar Trainee
step
    .goto 2548,68.15,48.57
    >>Talk to |cRXP_FRIENDLY_Sleebo Fizzlespout|r
    .accept 96063 >>Accept Gaseous Gold
    .target Sleebo Fizzlespout
step
    .goto 2548,75.99,52.65
    >>Talk to |cRXP_FRIENDLY_Jasper Geartoggle|r
    .accept 95982 >>Accept Not My Circus
    .target Jasper Geartoggle
step
    .goto 2548,75.99,52.65,0
    >>Bring |cRXP_LOOT_Briny Seafood Stew|r: from the auction house, a vendor or a profession (Not My Circus)
    .complete 95982,1
step
    .goto 2548,75.99,52.65
    >>Talk to |cRXP_FRIENDLY_Jasper Geartoggle|r
    .turnin 95982 >>Turn in Not My Circus
    .target Jasper Geartoggle
step
    .goto 2548,77.10,52.90
    >>Talk to |cRXP_FRIENDLY_Friz Frazzlespark|r
    .turnin -95144,1 >>Turn in Overseas Delivery if you have it
    .turnin 94928 >>Turn in A Few Furs for Friz
    .turnin -93443,1 >>Turn in Lost Shipping Crate if you have it
    .turnin -94841,1 >>Turn in Lost Shipping Crate if you have it
    .turnin -95327,1 >>Turn in All's Well That Ends Well if you have it
    .turnin -95472,1 >>Turn in Consolation Prize if you have it
    .accept 95059 >>Accept Frazzlespark's Crate
    .target Friz Frazzlespark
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
    .target Wharfmaster Whizzbuzz
step
    .goto 2548,84.38,51.20
    >>Kill |cRXP_ENEMY_Trapclaw|r. Loot |cRXP_LOOT_Trapclaw's Pincer|r (WANTED: Trapclaw)
    .complete 95254,1
    .mob Trapclaw
step
    .goto 2548,79.02,54.20
    >>Talk to |cRXP_FRIENDLY_Fimbo Greasemitz|r
    .turnin 95254 >>Turn in WANTED: Trapclaw
    .accept 95121 >>Accept A Taste of the Sea
    .target Fimbo Greasemitz
step
    .goto 2548,73.72,63.15
    >>Kill |cRXP_ENEMY_Sand Crawler|r. Loot |cRXP_LOOT_Sand Crawler Meat|r (A Taste of the Sea)
    >>Kill |cRXP_ENEMY_Murloc Oracle|r, |cRXP_ENEMY_Murloc Warrior|r or |cRXP_ENEMY_Murloc Tideskimmer|r. Loot |cRXP_LOOT_Saltwater Murloc Eye|r (A Taste of the Sea)
    .complete 95121,2
    .complete 95121,1
    .mob Sand Crawler
    .mob Murloc Oracle
    .mob Murloc Warrior
    .mob Murloc Tideskimmer
step
    .goto 2548,73.23,67.01
    >>Kill |cRXP_ENEMY_Murloc Oracle|r (Saltwater Savages)
    >>Kill |cRXP_ENEMY_Murloc Warrior|r (Saltwater Savages)
    .complete 95118,2
    .complete 95118,1
    .mob Murloc Oracle
    .mob Murloc Warrior
step
    .goto 2548,77.22,72.78
    >>Kill |cRXP_ENEMY_Old Rot-Chum|r (elite, bring help). Loot |cRXP_LOOT_Rot-Covered Harpoon|r (WANTED: Old Rot-Chum)
    .complete 95120,1
    .mob Old Rot-Chum
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r
    .turnin 94879 >>Turn in Scraps of Knowledge
    .turnin 94881 >>Turn in Curious Trinkets
    .turnin 94884 >>Turn in An Unsettling Discovery
    .target Ashe Amberhall
step
    .goto 2548,66.67,81.01
    >>Talk to |cRXP_FRIENDLY_Demar Brant|r
    .turnin 94885 >>Turn in Field Marshal's Log
    .turnin 94877 >>Turn in Saving Sunnyglade
    .turnin 95059 >>Turn in Frazzlespark's Crate
    .accept 95329 >>Accept Out in the Field
    .target Demar Brant
step
    .goto 2548,66.15,79.62
    >>Talk to |cRXP_FRIENDLY_Ember Bladewhisper|r
    .turnin 95156 >>Turn in Stuff 'Em and Stick 'Em
    .accept 95184 >>Accept The Sharpest of Blades
    .target Ember Bladewhisper
step
    .goto 2548,66.15,79.62,0
    >>Bring |cRXP_LOOT_Solid Sharpening Stone|r: from the auction house, a vendor or a profession (The Sharpest of Blades)
    .complete 95184,1
step
    .goto 2548,66.15,79.62
    >>Talk to |cRXP_FRIENDLY_Ember Bladewhisper|r
    .turnin 95184 >>Turn in The Sharpest of Blades
    .turnin 95912 >>Turn in WANTED: Blademaster Kaijo
    .target Ember Bladewhisper
step
    .goto 2548,65.55,78.97
    >>Talk to |cRXP_FRIENDLY_Brother Lowley|r
    .accept 96081 >>Accept Wound Dressings
    .target Brother Lowley
step
    .goto 2548,65.55,78.97,0
    >>Bring |cRXP_LOOT_Mageweave Cloth|r: from the auction house, a vendor or a profession (Wound Dressings)
    .complete 96081,1
step
    .goto 2548,65.55,78.97
    >>Talk to |cRXP_FRIENDLY_Brother Lowley|r
    .turnin 96081 >>Turn in Wound Dressings
    .accept 96082 >>Accept Doctor's Orderly
    .target Brother Lowley
step
    .goto 2548,65.43,79.19
    >>Go to |cRXP_PICK_Wounded Soldier|r and do what the quest asks (Doctor's Orderly)
    .complete 96082,1
    .use 272126
    .target Wounded Soldier
step
    .goto 2548,65.55,78.97
    >>Talk to |cRXP_FRIENDLY_Brother Lowley|r
    .turnin 96082 >>Turn in Doctor's Orderly
    .accept 96083 >>Accept Clerical Quarantine
    .target Brother Lowley
step
    .goto 2548,63.39,80.64
    >>Talk to |cRXP_FRIENDLY_Bertrand Ironbrow|r
    .turnin 95943 >>Turn in Foreman's Plight
    .accept 96009 >>Accept High Stakes
    .target Bertrand Ironbrow
step
    .goto 2548,63.84,82.22
    >>Talk to |cRXP_FRIENDLY_Tessa Dawnbright|r
    .accept 95561 >>Accept Apple of My Eye
    .target Tessa Dawnbright
step
    .goto 2548,64.63,82.89
    >>Talk to |cRXP_FRIENDLY_Cassandra Wheeler|r
    .accept 95330 >>Accept Love Thy Neighbor
    .target Cassandra Wheeler
step
    .goto 2548,62.80,83.87
    >>Open |cRXP_PICK_Fresh Apple|r. Loot |cRXP_LOOT_Fresh Apple|r (Apple of My Eye)
    .complete 95561,1
step
    .goto 2548,63.84,82.22
    >>Talk to |cRXP_FRIENDLY_Tessa Dawnbright|r
    .turnin 95561 >>Turn in Apple of My Eye
    .accept 95913 >>Accept Fit for a Princess
    .target Tessa Dawnbright
step
    .goto 2548,61.82,83.08
    >>Talk to |cRXP_FRIENDLY_Sister Rowland|r
    .accept 95603 >>Accept Bats in the Belfry
    .target Sister Rowland
step
    .goto 2548,60.77,85.29
    >>Kill |cRXP_ENEMY_Roosting Duskbat|r (Bats in the Belfry)
    .complete 95603,1
    .mob Roosting Duskbat
step
    .goto 2548,61.82,83.08
    >>Talk to |cRXP_FRIENDLY_Sister Rowland|r
    .turnin 95603 >>Turn in Bats in the Belfry
    .turnin 96083 >>Turn in Clerical Quarantine
    .accept 95613 >>Accept Keeping the Light On
    .accept 96084 >>Accept Something's in the Water
    .target Sister Rowland
step
    .goto 2548,54.87,84.90
    >>Kill |cRXP_ENEMY_Sootfur|r. Loot |cRXP_LOOT_Sootfur's Pelt|r (Coyote Huntin')
    .complete 94617,1
    .mob Sootfur
step
    .goto 2548,51.75,82.82
    >>Kill |cRXP_ENEMY_Plains Coyote|r. Loot |cRXP_LOOT_Coyote Pelt|r (Fit for a Princess)
    .complete 95913,1
    .mob Plains Coyote
step
    .goto 2548,49.99,79.18
    >>Kill |cRXP_ENEMY_Mudfin Oracle|r (Freshwater Fiends)
    >>Kill |cRXP_ENEMY_Mudfin Warrior|r (Freshwater Fiends)
    .complete 94614,2
    .complete 94614,1
    .mob Mudfin Oracle
    .mob Mudfin Warrior
step
    .goto 2548,43.43,82.42
    >>Talk to |cRXP_FRIENDLY_Eleanor Holmsby|r
    .accept 94999 >>Accept Eyes for the Watchman
    .target Eleanor Holmsby
step
    .goto 2548,43.33,82.68
    >>Talk to |cRXP_FRIENDLY_Robbie Holmsby|r
    .accept 94923 >>Accept Hats Off
    .target Robbie Holmsby
step
    .goto 2548,39.57,74.67
    >>Talk to |cRXP_FRIENDLY_Cedric Dalton|r
    .accept 94679 >>Accept Snargl's Snout
    .accept 94678 >>Accept Gnoll Infestation
    .target Cedric Dalton
step
    .goto 2548,46.10,71.02
    >>Talk to |cRXP_FRIENDLY_Curly|r
    .accept 94857 >>Accept If a Tree Falls, and No One Hears...
    .target Curly
step
    .goto 2548,41.41,64.46
    >>Talk to |cRXP_FRIENDLY_Hurley|r
    .turnin 94857 >>Turn in If a Tree Falls, and No One Hears...
    .accept 94861 >>Accept Helping Hands
    .target Hurley
step
    .goto 2548,41.18,62.92
    >>Talk to |cRXP_FRIENDLY_Halligan Turner|r
    .turnin 95330 >>Turn in Love Thy Neighbor
    .accept 94931 >>Accept Stolen Saws
    .accept 94842 >>Accept Unsavory Plant Food
    .target Halligan Turner
step
    .goto 2548,38.73,62.50
    >>Open |cRXP_PICK_Bundle of Wood|r. Loot |cRXP_LOOT_Wood Bundle|r (High Stakes)
    .complete 96009,1
step
    .goto 2548,30.02,59.79
    >>Kill |cRXP_ENEMY_Redridge Brute|r (Gnoll Infestation)
    >>Kill |cRXP_ENEMY_Redridge Mystic|r (Gnoll Infestation)
    .complete 94678,3
    .complete 94678,1
    .mob Redridge Brute
    .mob Redridge Mystic
step
    .goto 2548,23.66,67.82
    >>Talk to |cRXP_FRIENDLY_Scout Bolain|r
    .accept 95147 >>Accept The Lost Scout
    .target Scout Bolain
step
    .goto 2548,19.33,70.39
    >>Kill |cRXP_ENEMY_Redridge Trapper|r (Gnoll Infestation)
    >>Open |cRXP_PICK_Stolen Tools|r. Loot |cRXP_LOOT_Saw Blade|r (Stolen Saws)
    .complete 94678,2
    .complete 94931,1
    .mob Redridge Trapper
step
    .goto 2548,16.00,73.20
    >>Kill |cRXP_ENEMY_Snargl|r (elite, bring help). Loot |cRXP_LOOT_Snargl's Snout|r (Snargl's Snout)
    .complete 94679,1
    .mob Snargl
step
    .goto 2548,30.21,69.07
    >>Talk to |cRXP_FRIENDLY_Gelinda Coppergleam|r
    .accept 95934 >>Accept Proof of Profit
    .accept 95792 >>Accept Clear 'em Out
    .target Gelinda Coppergleam
step
    .goto 2548,29.99,72.96
    >>Kill |cRXP_ENEMY_Cinderscale Warrior|r (Clear 'em Out)
    >>Kill |cRXP_ENEMY_Cinderscale Whelp|r (Clear 'em Out)
    >>Open |cRXP_PICK_Cubic Draconia|r. Loot |cRXP_LOOT_Cubic Draconia|r (Proof of Profit)
    .complete 95792,2
    .complete 95792,1
    .complete 95934,1
    .mob Cinderscale Warrior
    .mob Cinderscale Whelp
step
    .goto 2548,30.21,69.07
    >>Talk to |cRXP_FRIENDLY_Gelinda Coppergleam|r
    .turnin 95934 >>Turn in Proof of Profit
    .turnin 95792 >>Turn in Clear 'em Out
    .target Gelinda Coppergleam
step
    .goto 2548,36.38,75.75
    >>Talk to |cRXP_FRIENDLY_Watcher Fredericks|r
    .turnin 94999 >>Turn in Eyes for the Watchman
    .target Watcher Fredericks
step
    .goto 2548,39.57,74.67
    >>Talk to |cRXP_FRIENDLY_Cedric Dalton|r
    .turnin 94679 >>Turn in Snargl's Snout
    .turnin 94678 >>Turn in Gnoll Infestation
    .turnin 95147 >>Turn in The Lost Scout
    .accept 95148 >>Accept Southern Watch Gnoll Report
    .target Cedric Dalton
step
    .goto 2548,46.10,71.02
    >>Talk to |cRXP_FRIENDLY_Curly|r or do what the quest asks there (Helping Hands)
    >>Kill |cRXP_ENEMY_Jumbo Crawfish|r. Loot |cRXP_LOOT_Jumbo Crawfish Shell|r (Unsavory Plant Food)
    .complete 94861,1
    .complete 94842,1
    .mob Jumbo Crawfish
    .target Curly
step
    .goto 2548,53.67,66.27
    >>Talk to |cRXP_FRIENDLY_Lost Horse|r
    .turnin 94618 >>Turn in Wheeler's Fleeing Steeds
    .accept 94992 >>Accept Rescue Roundup
    .target Lost Horse
step
    .goto 2548,55.08,72.95
    >>Escort the lost horse to Wheeler's Grange (Rescue Roundup)
    .complete 94992,1
step
    .goto 2548,54.89,73.00
    >>Talk to |cRXP_FRIENDLY_Benjy Wheeler|r
    .turnin 94992 >>Turn in Rescue Roundup
    .turnin 94617 >>Turn in Coyote Huntin'
    .turnin 94614 >>Turn in Freshwater Fiends
    .target Benjy Wheeler
step
    .goto 2548,72.33,61.86
    >>Click |cRXP_PICK_Painted Hide|r
    .accept 95260 >>Accept Terrors From the Deep (level 38)
step
    .goto 2548,79.02,54.20
    >>Talk to |cRXP_FRIENDLY_Fimbo Greasemitz|r
    .turnin 95121 >>Turn in A Taste of the Sea
    .target Fimbo Greasemitz
step
    .goto 2548,79.95,52.49
    >>Talk to |cRXP_FRIENDLY_Argo Brinewhistle|r
    .turnin 95260 >>Turn in Terrors From the Deep
    .accept 95261 >>Accept It Takes Guts (level 38)
    .target Argo Brinewhistle
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .turnin 95118 >>Turn in Saltwater Savages
    .turnin 95120 >>Turn in WANTED: Old Rot-Chum
    .target Wharfmaster Whizzbuzz
step
    .goto 2548,66.64,56.63
    >>Kill |cRXP_ENEMY_Roving Tallstrider|r. Loot |cRXP_LOOT_Intact Tallstrider Beak|r (Song of the Strider)
    .complete 95984,1
    .mob Roving Tallstrider
step
    .goto 2548,61.97,56.26
    >>Open |cRXP_PICK_Freshwater Spout|r. Loot |cRXP_LOOT_Filled Freshwater Phial|r (Something's in the Water)
    >>Open |cRXP_PICK_Marsh Gas Vent|r. Loot |cRXP_LOOT_Marsh Gas Vial|r (Gaseous Gold)
    .complete 96084,1
    .complete 96063,1
step
    .goto 2548,59.53,63.97
    >>Talk to |cRXP_FRIENDLY_Watcher Cornelius|r
    .turnin 95064 >>Turn in Preventative Measures
    .turnin 95329 >>Turn in Out in the Field
    .turnin 95426 >>Turn in Rog'mar Supplies
    .turnin 95984 >>Turn in Song of the Strider
    .accept 95066 >>Accept The Rog'mar Situation
    .accept 95986 >>Accept King of the Wild Plains
    .target Watcher Cornelius
step
    .goto 2548,59.41,53.89
    >>Kill |cRXP_ENEMY_Ombassa|r (elite, bring help). Loot |cRXP_LOOT_Ombassa's Hide|r. You need |cRXP_LOOT_Tallstrider Call|r for this, which the quest gives you (King of the Wild Plains)
    >>Kill |cRXP_ENEMY_Wildplains Huntress|r, |cRXP_ENEMY_Wildplains Patriarch|r or |cRXP_ENEMY_Glade Viper|r. Loot |cRXP_LOOT_Beast Entrails|r (It Takes Guts)
    .complete 95986,1
    .complete 95261,1
    .use 271779
    .mob Ombassa
    .mob Wildplains Huntress
    .mob Wildplains Patriarch
    .mob Glade Viper
step
    .goto 2548,59.53,63.97
    >>Talk to |cRXP_FRIENDLY_Watcher Cornelius|r
    .turnin 95986 >>Turn in King of the Wild Plains
    .target Watcher Cornelius
step
    .goto 2548,63.39,80.64
    >>Talk to |cRXP_FRIENDLY_Bertrand Ironbrow|r
    .turnin 96009 >>Turn in High Stakes
    .target Bertrand Ironbrow
step
    .goto 2548,63.84,82.22
    >>Talk to |cRXP_FRIENDLY_Tessa Dawnbright|r
    .turnin 95913 >>Turn in Fit for a Princess
    .accept 95961 >>Accept Stepped Out
    .target Tessa Dawnbright
step
    .goto 2548,63.53,85.09
    >>Talk to |cRXP_FRIENDLY_Wheatley|r
    .turnin 95991 >>Turn in WANTED: Ghostmaw
    .target Wheatley
step
    .goto 2548,62.21,85.95
    >>Buy |cRXP_LOOT_Holy Candle|r from |cRXP_FRIENDLY_Marla Bell|r (Keeping the Light On)
    .complete 95613,1
    .target Marla Bell
step
    .goto 2548,61.82,83.08
    >>Talk to |cRXP_FRIENDLY_Sister Rowland|r
    .turnin 95613 >>Turn in Keeping the Light On
    .turnin 96084 >>Turn in Something's in the Water
    .accept 95615 >>Accept In Memoriam
    .accept 96085 >>Accept Upstream Contamination
    .target Sister Rowland
step
    .goto 2548,61.89,83.69
    >>Go to |cRXP_PICK_Burned Memorial Candle|r and do what the quest asks (In Memoriam)
    .complete 95615,1
    .use 269997
step
    .goto 2548,49.82,78.78
    >>Kill |cRXP_ENEMY_Mudfin Warrior|r or |cRXP_ENEMY_Mudfin Oracle|r. Loot |cRXP_LOOT_Mudfin Murloc Head|r (Unsavory Plant Food)
    >>Open |cRXP_PICK_Hollow Clam Shell|r. Loot |cRXP_LOOT_Robbie's Hat|r (Hats Off)
    .complete 94842,3
    .complete 94923,1
    .mob Mudfin Warrior
    .mob Mudfin Oracle
step
    .goto 2548,45.32,80.17
    >>Open |cRXP_PICK_Fresh Manure|r. Loot |cRXP_LOOT_Fresh Manure|r (Unsavory Plant Food)
    .complete 94842,2
step
    .goto 2548,43.33,82.68
    >>Talk to |cRXP_FRIENDLY_Robbie Holmsby|r
    .turnin 94923 >>Turn in Hats Off
    .target Robbie Holmsby
step
    .goto 2548,41.18,62.92
    >>Talk to |cRXP_FRIENDLY_Halligan Turner|r
    .turnin 94931 >>Turn in Stolen Saws
    .turnin 94861 >>Turn in Helping Hands
    .turnin 94842 >>Turn in Unsavory Plant Food
    .accept 94843 >>Accept From Seed to Sprout
    .target Halligan Turner
step
    .goto 2548,38.20,63.30
    >>Go to |cRXP_PICK_Loamy Soil|r and do what the quest asks (From Seed to Sprout)
    .complete 94843,1
    .use 266161
step
    .goto 2548,41.18,62.92
    >>Talk to |cRXP_FRIENDLY_Halligan Turner|r
    .turnin 94843 >>Turn in From Seed to Sprout
    .target Halligan Turner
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
    .goto 2548,52.79,42.35
    >>Talk to |cRXP_FRIENDLY_Farmer Elbrim|r
    .turnin 94858 >>Turn in All That's Left
    .target Farmer Elbrim
step
    .goto 2548,59.48,30.42
    >>Kill |cRXP_ENEMY_Krek the Noxious|r (elite, bring help) (Upstream Contamination)
    >>Contaminant eliminated (Upstream Contamination)
    .complete 96085,1
    .complete 96085,2
    .mob Krek the Noxious
step
    .goto 2548,74.78,25.64
    >>Open |cRXP_PICK_Rotflesh Mushroom|r. Loot |cRXP_LOOT_Rotflesh Mushroom|r (It Takes Guts)
    .complete 95261,2
step
    .goto 2548,78.85,54.23
    >>Talk to |cRXP_FRIENDLY_Gray Dawnbright|r
    .turnin 95961 >>Turn in Stepped Out
    .target Gray Dawnbright
step
    .goto 2548,78.77,53.98
    >>Talk to |cRXP_FRIENDLY_Innkeeper Zizplink|r
    .accept 95988 >>Accept Goes Down Smooth
    .target Innkeeper Zizplink
step
    .goto 2548,78.40,54.98
    >>Get |cRXP_LOOT_Fresh Chum|r from |cRXP_FRIENDLY_Gritta Chumwater|r. You may have to buy it or do something for it (Goes Down Smooth)
    .complete 95988,2
    .target Gritta Chumwater
step
    .goto 2548,76.80,51.13
    >>Get |cRXP_LOOT_Expired Poison|r from |cRXP_FRIENDLY_Krikshank|r. You may have to buy it or do something for it (Goes Down Smooth)
    >>Get |cRXP_LOOT_Goblin Degreaser|r from |cRXP_FRIENDLY_Kor'gar|r. You may have to buy it or do something for it (Goes Down Smooth)
    .complete 95988,4
    .complete 95988,3
    .target Krikshank
    .target Kor'gar
step
    .goto 2548,84.39,44.54
    >>Kill |cRXP_ENEMY_Shore Crawler|r. Loot |cRXP_LOOT_Crawler Spittle|r (Goes Down Smooth)
    .complete 95988,1
    .mob Shore Crawler
step
    .goto 2548,79.95,52.49
    >>Talk to |cRXP_FRIENDLY_Argo Brinewhistle|r
    .turnin 95261 >>Turn in It Takes Guts
    .accept 95267 >>Accept The Monster Surfaces (level 38)
    .target Argo Brinewhistle
step
    .goto 2548,78.77,53.98
    >>Talk to |cRXP_FRIENDLY_Innkeeper Zizplink|r
    .turnin 95988 >>Turn in Goes Down Smooth
    .accept 95957 >>Accept Drink Up!
    .target Innkeeper Zizplink
step
    .goto 2548,78.85,54.23
    >>Talk to |cRXP_FRIENDLY_Gray Dawnbright|r
    .turnin 95957 >>Turn in Drink Up!
    .accept 95975 >>Accept Her World
    .target Gray Dawnbright
step
    .goto 2548,74.42,72.63
    >>Kill |cRXP_ENEMY_Monstrous Threshadon|r. Loot |cRXP_LOOT_Sea Monster's Head|r. You need |cRXP_LOOT_Big Ball o' Bait|r for this, which the quest gives you (The Monster Surfaces)
    .complete 95267,1
    .use 268647
    .mob Monstrous Threshadon
step
    .goto 2548,79.95,52.49
    >>Talk to |cRXP_FRIENDLY_Argo Brinewhistle|r
    .turnin 95267 >>Turn in The Monster Surfaces
    .target Argo Brinewhistle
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
    .goto 2548,65.38,53.66
    >>Open |cRXP_PICK_Wildflower|r. Loot |cRXP_LOOT_Wildflower|r (Her World)
    .complete 95975,1
step
    .goto 2548,61.82,83.08
    >>Talk to |cRXP_FRIENDLY_Sister Rowland|r
    .turnin 95615 >>Turn in In Memoriam
    .turnin 96085 >>Turn in Upstream Contamination
    .target Sister Rowland
step
    .goto 2548,63.84,82.22
    >>Talk to |cRXP_FRIENDLY_Tessa Dawnbright|r
    .turnin 95975 >>Turn in Her World
    .target Tessa Dawnbright
step
    .goto 2548,64.46,82.03
    >>Talk to |cRXP_FRIENDLY_Alphonse Dumas|r
    .turnin -94980,1 >>Turn in Krol'dok Moulding if you have it
    .target Alphonse Dumas
    .isOnQuest 94980
step
    .goto 2548,64.46,82.03
    >>Talk to |cRXP_FRIENDLY_Alphonse Dumas|r
    .accept 94981 >>Accept Key Ingredients (level 38)
    .target Alphonse Dumas
    *Key Ingredients: a quest of Krol'dok Stronghold, done there or close by
    *Only if you have done Krol'dok Moulding (94980)
    .isQuestTurnedIn 94980
step
    .goto 2548,64.46,82.03,0
    >>Bring |cRXP_LOOT_Iron Bar|r: from the auction house, a vendor or a profession (Key Ingredients)
    >>Bring |cRXP_LOOT_Thick Leather|r: from the auction house, a vendor or a profession (Key Ingredients)
    .complete 94981,2
    .complete 94981,1
    .isOnQuest 94981
step
    .goto 2548,64.46,82.03
    >>Talk to |cRXP_FRIENDLY_Alphonse Dumas|r
    .turnin 94981 >>Turn in Key Ingredients
    .target Alphonse Dumas
    .isOnQuest 94981
step
    .goto 2548,66.67,81.01
    >>Talk to |cRXP_FRIENDLY_Demar Brant|r
    .turnin 95148 >>Turn in Southern Watch Gnoll Report
    .turnin 95066 >>Turn in The Rog'mar Situation
    .target Demar Brant
step
    .goto 2548,66.67,81.01,0
    >>|cRXP_WARN_The next quests are for level 40 and up. If you're lower, do another zone of your level first|r
    .xp 40
step
    .goto 2548,66.67,81.01
    >>Talk to |cRXP_FRIENDLY_Demar Brant|r
    .accept 94887 >>Accept Saving Marshal Ryan
    .target Demar Brant
step
    .goto 2548,59.53,63.97
    >>Talk to |cRXP_FRIENDLY_Watcher Cornelius|r
    .accept 96125 >>Accept In Need of Relief
    .target Watcher Cornelius
step
    .goto 2548,77.10,52.90
    >>Talk to |cRXP_FRIENDLY_Friz Frazzlespark|r
    .accept 95288 >>Accept Smuggler's Paradise
    .accept 95219 >>Accept From Port to Port
    .target Friz Frazzlespark
    *From Port to Port: keep it, you turn it in when you go to Mardrack Greenwell in Feralas
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .accept 95119 >>Accept Unfriendly Competition
    .target Wharfmaster Whizzbuzz
step
    .goto 2548,86.36,36.98
    >>Kill |cRXP_ENEMY_Eastsea Musketeer|r (Unfriendly Competition)
    >>Kill |cRXP_ENEMY_Eastsea Buccaneer|r or |cRXP_ENEMY_Eastsea Musketeer|r. Loot |cRXP_LOOT_Smuggled Goods|r (Smuggler's Paradise)
    >>Kill |cRXP_ENEMY_Eastsea Buccaneer|r (Unfriendly Competition)
    .complete 95119,2
    .complete 95288,1
    .complete 95119,1
    .mob Eastsea Musketeer
    .mob Eastsea Buccaneer
step
    .goto 2548,68.50,12.85
    >>Talk to |cRXP_FRIENDLY_Dunston Willis|r
    .turnin 96125 >>Turn in In Need of Relief
    .accept 96126 >>Accept An Ogre's Captive
    .target Dunston Willis
step
    .goto 2548,67.18,18.65
    >>Kill |cRXP_ENEMY_Gronok the Butcher|r. Loot |cRXP_LOOT_Gronok's Key|r (An Ogre's Captive)
    .complete 96126,1
    .mob Gronok the Butcher
step
    .goto 2548,68.50,12.85
    >>Talk to |cRXP_FRIENDLY_Dunston Willis|r
    .turnin 96126 >>Turn in An Ogre's Captive
    .accept 94927 >>Accept Dunston Checks Out
    .target Dunston Willis
step
    .goto 2548,66.96,29.74
    >>Pedestal examined (Dunston Checks Out)
    .complete 94927,1
step
    .goto 2548,70.31,31.68
    >>Kill |cRXP_ENEMY_Komuk|r until you get |cRXP_LOOT_Komuk's Warmaul|r, then use it to start the quest
    .mob Komuk
    .collect 266889,1,94926
    .use 266889
    .accept 94926 >>Accept Drop the Hammer
step
    .goto 2548,77.10,52.90,0
    >>You already carry |cRXP_LOOT_Komuk's Warmaul|r (Drop the Hammer)
    .complete 94926,1
step
    .goto 2548,77.10,52.90
    >>Talk to |cRXP_FRIENDLY_Friz Frazzlespark|r
    .turnin 95288 >>Turn in Smuggler's Paradise
    .accept 95293 >>Accept Smuggler's Special
    .target Friz Frazzlespark
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .turnin 95119 >>Turn in Unfriendly Competition
    .accept 95122 >>Accept Unchecked Expansion
    .accept 95123 >>Accept A Blast Ye Scurvy Dogs!
    .target Wharfmaster Whizzbuzz
step
    .goto 2548,78.24,34.79
    >>Open |cRXP_PICK_Powder Keg|r. Loot |cRXP_LOOT_Eastsea Powder Keg|r (A Blast Ye Scurvy Dogs!)
    >>Kill |cRXP_ENEMY_Eastsea Raider|r (Unchecked Expansion)
    >>Kill |cRXP_ENEMY_Eastsea Bombardier|r (Unchecked Expansion)
    .complete 95123,1
    .complete 95122,1
    .complete 95122,2
    .mob Eastsea Raider
    .mob Eastsea Bombardier
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .turnin 95122 >>Turn in Unchecked Expansion
    .turnin 95123 >>Turn in A Blast Ye Scurvy Dogs!
    .accept 95124 >>Accept Admiral Lamora
    .accept 95165 >>Accept See Ya, Scallywags!
    .target Wharfmaster Whizzbuzz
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
    .goto 2548,90.87,39.35
    >>Go to |cRXP_PICK_Cannon Ammunition|r and do what the quest asks (See Ya, Scallywags!)
    .complete 95165,3
    .use 268505
step
    .goto 2548,90.60,30.32
    >>Kill |cRXP_ENEMY_Admiral Lamora|r (Admiral Lamora)
    >>Go to |cRXP_PICK_Cannon Ammunition|r and do what the quest asks (See Ya, Scallywags!)
    >>Open |cRXP_PICK_Admiral's Treasure Chest|r. Loot |cRXP_LOOT_Lamora's Loot|r (Admiral Lamora)
    .complete 95165,2
    .complete 95124,1
    .complete 95124,2
    .use 268505
    .mob Admiral Lamora
step
    .goto 2548,88.27,25.77
    >>Go to |cRXP_PICK_Cannon Ammunition|r and do what the quest asks (See Ya, Scallywags!)
    .complete 95165,1
    .use 268505
step
    .goto 2548,79.45,52.71
    >>Talk to |cRXP_FRIENDLY_Wharfmaster Whizzbuzz|r
    .turnin 95124 >>Turn in Admiral Lamora
    .turnin 95165 >>Turn in See Ya, Scallywags!
    .target Wharfmaster Whizzbuzz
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
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r
    .accept 94907 >>Accept A Small Favor
    .target Ashe Amberhall
    *A Small Favor: needed for quests in Krol'dok Stronghold
step
    .goto 2548,66.67,81.01
    >>Talk to |cRXP_FRIENDLY_Demar Brant|r
    .turnin 94926 >>Turn in Drop the Hammer
    .accept 94886 >>Accept The Western Front
    .target Demar Brant
    *The Western Front: needed for quests in Krol'dok Stronghold
step
    .goto 2548,59.53,63.97
    >>Talk to |cRXP_FRIENDLY_Watcher Cornelius|r
    .turnin 94927 >>Turn in Dunston Checks Out
    .target Watcher Cornelius
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .turnin 94886 >>Turn in The Western Front
    .accept 94888 >>Accept No Soldier Left Behind
    .accept 94889 >>Accept Carving a Path
    .accept 96015 >>Accept A Miner Problem
    .target Sergeant Riftan
    *No Soldier Left Behind: needed for quests in Krol'dok Stronghold
    *Carving a Path: needed for quests in Krol'dok Stronghold
step
    .goto 2548,28.58,44.24
    >>Kill |cRXP_ENEMY_Twilight Champion|r (Carving a Path)
    >>Kill |cRXP_ENEMY_Twilight Corrupter|r (Carving a Path)
    .complete 94889,3
    .complete 94889,2
    .mob Twilight Champion
    .mob Twilight Corrupter
step
    .goto 2548,26.15,40.80
    >>Talk to |cRXP_FRIENDLY_Marshal Ryan|r or do what the quest asks there (Saving Marshal Ryan)
    .complete 94887,1
    .use 267256
    .target Marshal Ryan
step
    .goto 2548,26.15,40.80
    >>Talk to |cRXP_FRIENDLY_Marshal Ryan|r
    .turnin 94887 >>Turn in Saving Marshal Ryan
    .accept 94892 >>Accept Dying Wish
    .target Marshal Ryan
step
    .goto 2548,26.47,35.58
    >>Kill |cRXP_ENEMY_Ogre Miner|r (A Miner Problem)
    >>Kill |cRXP_ENEMY_Twilight Subjugator|r (A Miner Problem)
    .complete 96015,1
    .complete 96015,2
    .mob Ogre Miner
    .mob Twilight Subjugator
step
    .goto 2548,28.19,41.51
    >>Go to |cRXP_PICK_Twilight Enforcer|r and do what the quest asks (No Soldier Left Behind)
    >>Kill |cRXP_ENEMY_Twilight Fanatic|r (Carving a Path)
    .complete 94888,1
    .complete 94889,1
    .mob Twilight Fanatic
    .target Twilight Enforcer
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .turnin 94888 >>Turn in No Soldier Left Behind
    .turnin 94889 >>Turn in Carving a Path
    .accept 94890 >>Accept Bring Me His Head
    .target Sergeant Riftan
    *Bring Me His Head: needed for quests in Krol'dok Stronghold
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
    .accept 94891 >>Accept News to Farholde
    .accept 94983 >>Accept Twilight Mementos
    .target Sergeant Riftan
    *Twilight Mementos: done inside Krol'dok Stronghold. Pick it up now, finish it with a group
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .accept 94997 >>Accept Lingering Essence
    .target Sergeant Riftan
    *Lingering Essence: needed for quests in Krol'dok Stronghold
    .isQuestTurnedIn 94983
step
    .goto 2548,30.71,49.06
    >>Talk to |cRXP_FRIENDLY_Sergeant Riftan|r
    .turnin 96015 >>Turn in A Miner Problem
    .target Sergeant Riftan
step
    .goto 2548,31.48,73.20
    >>Kill |cRXP_ENEMY_Scaldaron|r until you get |cRXP_LOOT_Head of Scaldaron|r, then use it to start the quest
    .mob Scaldaron
    .collect 271612,1,95935
    .use 271612
    .accept 95935 >>Accept Hail the Dragonslayer
step
    .goto 2548,39.57,74.67,0
    >>You already carry |cRXP_LOOT_Head of Scaldaron|r (Hail the Dragonslayer)
    .complete 95935,1
step
    .goto 2548,39.57,74.67
    >>Talk to |cRXP_FRIENDLY_Cedric Dalton|r
    .turnin 95935 >>Turn in Hail the Dragonslayer
    .target Cedric Dalton
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r
    .turnin 94997 >>Turn in Lingering Essence
    .target Ashe Amberhall
    .isOnQuest 94997
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r
    .turnin 94891 >>Turn in News to Farholde
    .turnin 94907 >>Turn in A Small Favor
    .accept 94984 >>Accept Tome of Twilight
    .target Ashe Amberhall
    *Tome of Twilight: done inside Krol'dok Stronghold. Pick it up now, finish it with a group
step
    .goto 2548,66.75,81.10
    >>Talk to |cRXP_FRIENDLY_Ashe Amberhall|r
    .accept 94998 >>Accept Curios of Curiosity
    .target Ashe Amberhall
    *Curios of Curiosity: a quest of Krol'dok Stronghold, done there or close by
    .isQuestTurnedIn 94997
step
    .goto 2548,66.67,81.01
    >>Talk to |cRXP_FRIENDLY_Demar Brant|r
    .turnin 94892 >>Turn in Dying Wish
    .accept 94982 >>Accept Eye of Mugg
    .accept 94893 >>Accept Delivering Closure
    .accept 94894 >>Accept The Twilight Threat
    .target Demar Brant
    *Delivering Closure: keep it, you turn it in when you go to Abigail Lawson in Stormwind City
    *The Twilight Threat: keep it, you turn it in when you go to Highlord Bolvar Fordragon in Stormwind City
    *Eye of Mugg: done inside Krol'dok Stronghold. Pick it up now, finish it with a group
step
    .goto 2548,66.21,83.36
    >>Talk to |cRXP_FRIENDLY_Melanie Sable|r
    .turnin 94998 >>Turn in Curios of Curiosity
    .target Melanie Sable
    .isOnQuest 94998
]])

-- Source: guides/alliance/zones/37_60_Tanaris.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-40
<< Alliance
#name 37-60 Tanaris (A)
#displayname 37-60 Tanaris
#next 49-55 Un'Goro Crater (A)

step
    .goto Tanaris,50.21,27.48,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Meet at the Grave: level 49, from Donova Snowden in Winterspring
    *Shipping and Handling: from Friz Frazzlespark in Riverglades
    *Safety First: from Razzeric in Thousand Needles
    *Stoley's Debt: from "Sea Wolf" MacKinley in Stranglethorn Vale
    *Seeing What Happens: from Historian Karnik in Ironforge
    *The Sunken Temple: from Angelas Moonbreeze in Feralas
    *March of the Silithid: from Gracina Spiritmight in Darnassus
    *Mold Rhymes With...: from Alchemist Arbington in Western Plaguelands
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
    .goto Tanaris,67.11,23.98,0
    >>|cRXP_WARN_The next quests are for level 40 and up. If you're lower, do another zone of your level first|r
    .xp 40
step
    .goto Tanaris,67.11,23.98
    >>Talk to |cRXP_FRIENDLY_Stoley|r
    .turnin -2872,1 >>Turn in Stoley's Debt if you have it
    .accept 2873 >>Accept Stoley's Shipment
    .target Stoley
step
    .goto Tanaris,67.06,23.89
    >>Talk to |cRXP_FRIENDLY_Security Chief Bilgewhizzle|r
    .turnin -2876,1 >>Turn in Ship Schedules if you have it
    .accept 8366 >>Accept Southsea Shakedown
    .target Security Chief Bilgewhizzle
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .accept 3520 >>Accept Screecher Spirits
    .target Yeh'kinya
    *Screecher Spirits: needed for quests in Blackrock Spire, The Temple of Atal'Hakkar, Zul'Farrak
step
    .goto Tanaris,66.82,22.29
    >>Click |cRXP_PICK_Wanted Poster|r
    .accept 2781 >>Accept WANTED: Caliph Scorpidsting
    .accept 2875 >>Accept WANTED: Andre Firebeard
step
    .goto Tanaris,66.56,22.27
    >>Talk to |cRXP_FRIENDLY_Haughty Modiste|r
    .accept 8365 >>Accept Pirate Hats Ahoy!
    .target Haughty Modiste
step
    .goto Tanaris,52.30,26.89
    >>Talk to |cRXP_FRIENDLY_Jhordy Lapforge|r
    .accept 97536 >>Accept Gnomish Garbage
    .turnin 97536 >>Turn in Gnomish Garbage
    .target Jhordy Lapforge
step
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r
    .turnin -2864,1 >>Turn in Tran'rek if you have it
    .accept 2865 >>Accept Scarab Shells
    .target Tran'rek
    *Scarab Shells: done inside Zul'Farrak. Pick it up now, finish it with a group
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
    .target Senior Surveyor Fizzledowser
step
    .goto Tanaris,51.41,28.75
    >>Talk to |cRXP_FRIENDLY_Trenton Lighthammer|r
    .accept 3042 >>Accept Troll Temper
    .target Trenton Lighthammer
    *Troll Temper: done inside Zul'Farrak. Pick it up now, finish it with a group
step
    .goto Tanaris,51.46,28.81
    >>Talk to |cRXP_FRIENDLY_Krinkle Goodsteel|r
    .turnin -4450,1 >>Turn in Ledger from Tanaris if you have it
    .target Krinkle Goodsteel
    .isOnQuest 4450
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .accept 1690 >>Accept Wastewander Justice
    .target Chief Engineer Bilgewhizzle
step
    .goto Tanaris,52.49,28.45
    >>Talk to |cRXP_FRIENDLY_Spigot Operator Luglunket|r
    .accept 1707 >>Accept Water Pouch Bounty
    .target Spigot Operator Luglunket
step
    .goto Tanaris,61.77,38.17
    >>Kill |cRXP_ENEMY_Caliph Scorpidsting|r. Loot |cRXP_LOOT_Caliph Scorpidsting's Head|r (WANTED: Caliph Scorpidsting)
    .complete 2781,1
    .mob Caliph Scorpidsting
step
    .goto Tanaris,72.17,46.76
    >>Open |cRXP_PICK_Stolen Cargo|r. Loot |cRXP_LOOT_Stoley's Shipment|r (Stoley's Shipment)
    .complete 2873,1
step
    .goto Tanaris,72.66,47.82
    >>Click |cRXP_PICK_Book|r
    .accept 81949 >>Accept Legends of the Tidesages
step
    .goto Tanaris,72.66,47.82
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Legends of the Tidesages|r (Legends of the Tidesages)
    >>Kill |cRXP_ENEMY_Andre Firebeard|r. Loot |cRXP_LOOT_Firebeard's Head|r (WANTED: Andre Firebeard)
    *Legends of the Tidesages: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 81949,1
    .complete 2875,1
    .mob Andre Firebeard
step
    .goto Tanaris,74.31,46.49
    >>Kill |cRXP_ENEMY_Southsea Pirate|r (Southsea Shakedown)
    >>Kill |cRXP_ENEMY_Southsea Swashbuckler|r, |cRXP_ENEMY_Southsea Dock Worker|r or |cRXP_ENEMY_Southsea Freebooter|r. Loot |cRXP_LOOT_Southsea Pirate Hat|r (Pirate Hats Ahoy!)
    >>Kill |cRXP_ENEMY_Southsea Freebooter|r (Southsea Shakedown)
    >>Kill |cRXP_ENEMY_Southsea Dock Worker|r (Southsea Shakedown)
    >>Kill |cRXP_ENEMY_Southsea Swashbuckler|r (Southsea Shakedown)
    .complete 8366,1
    .complete 8365,1
    .complete 8366,2
    .complete 8366,3
    .complete 8366,4
    .mob Southsea Pirate
    .mob Southsea Swashbuckler
    .mob Southsea Dock Worker
    .mob Southsea Freebooter
step
    .goto Tanaris,67.11,23.98
    >>Talk to |cRXP_FRIENDLY_Stoley|r
    .turnin 2873 >>Turn in Stoley's Shipment
    .accept 2874 >>Accept Deliver to MacKinley
    .target Stoley
    *Deliver to MacKinley: keep it, you turn it in when you go to "Sea Wolf" MacKinley in Stranglethorn Vale
step
    .goto Tanaris,67.06,23.89
    >>Talk to |cRXP_FRIENDLY_Security Chief Bilgewhizzle|r
    .turnin 8366 >>Turn in Southsea Shakedown
    .turnin 2875 >>Turn in WANTED: Andre Firebeard
    .target Security Chief Bilgewhizzle
step
    .goto Tanaris,66.56,22.27
    >>Talk to |cRXP_FRIENDLY_Haughty Modiste|r
    .turnin 8365 >>Turn in Pirate Hats Ahoy!
    .target Haughty Modiste
step
    .goto Tanaris,63.90,31.23
    >>Kill |cRXP_ENEMY_Wastewander Rogue|r, |cRXP_ENEMY_Wastewander Thief|r or |cRXP_ENEMY_Wastewander Shadow Mage|r. Loot |cRXP_LOOT_Wastewander Water Pouch|r (Water Pouch Bounty)
    >>Kill |cRXP_ENEMY_Wastewander Bandit|r (Wastewander Justice)
    >>Kill |cRXP_ENEMY_Wastewander Thief|r (Wastewander Justice)
    .complete 1707,1
    .complete 1690,1
    .complete 1690,2
    .mob Wastewander Rogue
    .mob Wastewander Thief
    .mob Wastewander Shadow Mage
    .mob Wastewander Bandit
step
    .goto Tanaris,52.49,28.45
    >>Talk to |cRXP_FRIENDLY_Spigot Operator Luglunket|r
    .turnin 1707 >>Turn in Water Pouch Bounty
    .target Spigot Operator Luglunket
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .turnin 2781 >>Turn in WANTED: Caliph Scorpidsting
    .turnin 1690 >>Turn in Wastewander Justice
    .accept 1691 >>Accept More Wastewander Justice
    .target Chief Engineer Bilgewhizzle
step
    .goto Tanaris,58.53,37.45
    >>Kill |cRXP_ENEMY_Wastewander Assassin|r (More Wastewander Justice)
    >>Kill |cRXP_ENEMY_Wastewander Shadow Mage|r (More Wastewander Justice)
    .complete 1691,2
    .complete 1691,3
    .mob Wastewander Assassin
    .mob Wastewander Shadow Mage
step
    .goto Tanaris,60.08,37.03
    >>Kill |cRXP_ENEMY_Wastewander Rogue|r (More Wastewander Justice)
    .complete 1691,1
    .mob Wastewander Rogue
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .turnin 1691 >>Turn in More Wastewander Justice
    .target Chief Engineer Bilgewhizzle
step
    .goto Tanaris,52.46,28.51,0
    >>|cRXP_WARN_The next quests are for level 44 and up. If you're lower, do another zone of your level first|r
    .xp 44
step
    .goto Tanaris,52.46,28.51
    >>Talk to |cRXP_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .accept 2768 >>Accept Divino-matic Rod
    .target Chief Engineer Bilgewhizzle
    *Divino-matic Rod: done inside Zul'Farrak. Pick it up now, finish it with a group
step
    .goto Tanaris,51.81,28.66
    >>Talk to |cRXP_FRIENDLY_Marin Noggenfogger|r
    .accept 2605 >>Accept The Thirsty Goblin
    .target Marin Noggenfogger
step
    .goto Tanaris,52.82,27.40
    >>Talk to |cRXP_FRIENDLY_Andi Lynn|r
    .accept 5863 >>Accept The Dunemaul Compound
    .target Andi Lynn
step
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r
    .accept 3362 >>Accept Thistleshrub Valley (level 45)
    .target Tran'rek
step
    .goto Tanaris,50.21,27.48
    >>Talk to |cRXP_FRIENDLY_Senior Surveyor Fizzledowser|r
    .accept 82 >>Accept Noxious Lair Investigation
    .target Senior Surveyor Fizzledowser
step
    .goto Feralas,58.19,57.76
    >>Go to |cRXP_PICK_Screecher Spirit|r and do what the quest asks (Screecher Spirits)
    .complete 3520,1
    .use 10699
    .target Screecher Spirit
step
    .goto Tanaris,34.79,43.70
    >>Kill |cRXP_ENEMY_Centipaar Stinger|r, |cRXP_ENEMY_Centipaar Wasp|r or |cRXP_ENEMY_Centipaar Swarmer|r. Loot |cRXP_LOOT_Centipaar Insect Parts|r (Noxious Lair Investigation)
    .complete 82,1
    .mob Centipaar Stinger
    .mob Centipaar Wasp
    .mob Centipaar Swarmer
step
    .goto Tanaris,41.09,52.19
    >>Kill |cRXP_ENEMY_Dunemaul Brute|r (The Dunemaul Compound)
    .complete 5863,1
    .mob Dunemaul Brute
step
    .goto Tanaris,41.50,57.81
    >>Kill |cRXP_ENEMY_Gor'marok the Ravager|r (The Dunemaul Compound)
    .complete 5863,3
    .mob Gor'marok the Ravager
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
    .goto Tanaris,67.06,23.89
    >>Talk to |cRXP_FRIENDLY_Security Chief Bilgewhizzle|r
    .accept 97530 >>Accept Dunemaul Dues
    .target Security Chief Bilgewhizzle
step
    .goto Tanaris,52.82,27.40
    >>Talk to |cRXP_FRIENDLY_Andi Lynn|r
    .turnin 5863 >>Turn in The Dunemaul Compound
    .target Andi Lynn
step
    .goto Tanaris,51.81,28.66
    >>Talk to |cRXP_FRIENDLY_Marin Noggenfogger|r
    .turnin 2605 >>Turn in The Thirsty Goblin
    .accept 2606 >>Accept In Good Taste
    .target Marin Noggenfogger
step
    .goto Tanaris,50.89,26.96
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r
    .turnin 82 >>Turn in Noxious Lair Investigation
    .target Alchemist Pestlezugg
step
    .goto Tanaris,50.21,27.48
    >>Talk to |cRXP_FRIENDLY_Senior Surveyor Fizzledowser|r
    .accept 10 >>Accept The Scrimshank Redemption
    .target Senior Surveyor Fizzledowser
step
    .goto Tanaris,49.85,36.99
    >>Kill |cRXP_ENEMY_Scorpid Tail Lasher|r, |cRXP_ENEMY_Glasshide Basilisk|r or |cRXP_ENEMY_Roc|r until you get |cRXP_LOOT_OOX-17/TN Distress Beacon|r, then use it to start the quest
    .mob Scorpid Tail Lasher
    .mob Glasshide Basilisk
    .mob Roc
    .collect 8623,1,351
    .use 8623
    .accept 351 >>Accept Find OOX-17/TN!
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .accept 3161 >>Accept Gahz'ridian
    .target Marvon Rivetseeker
step
    .goto Tanaris,41.04,72.65
    >>Kill |cRXP_ENEMY_Dunemaul Ogre|r, |cRXP_ENEMY_Dunemaul Brute|r or |cRXP_ENEMY_Dunemaul Warlock|r. Loot |cRXP_LOOT_Brilliantly Polished Bangle|r (Dunemaul Dues)
    >>Open |cRXP_PICK_Gahz'ridian|r. Loot |cRXP_LOOT_Gahz'ridian Ornament|r (Gahz'ridian)
    .complete 97530,1
    .complete 3161,1
    .mob Dunemaul Ogre
    .mob Dunemaul Brute
    .mob Dunemaul Warlock
step
    .goto Tanaris,37.63,81.40
    >>Click |cRXP_PICK_Uldum Pedestal|r
    .turnin -2946,1 >>Turn in Seeing What Happens if you have it
    .isOnQuest 2946
step
    .goto Tanaris,37.60,81.40
    >>Talk to |cRXP_FRIENDLY_Stone Watcher of Norgannon|r
    .accept 2954 >>Accept The Stone Watcher (level 45)
    .target Stone Watcher of Norgannon
    *Only if you have done Seeing What Happens (2946, starts in Ironforge)
    .isQuestTurnedIn 2946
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
    .accept 2977 >>Accept Return to Ironforge (level 45)
    *Return to Ironforge: keep it, you turn it in when you go to Historian Karnik in Ironforge
    .isQuestTurnedIn 2954
step
    .goto Tanaris,55.96,71.17
    >>Open |cRXP_PICK_Scrimshank's Surveying Gear|r. Loot |cRXP_LOOT_Scrimshank's Surveying Gear|r (The Scrimshank Redemption)
    .complete 10,1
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
    .goto Tanaris,52.36,26.91
    >>Talk to |cRXP_FRIENDLY_Curgle Cranklehop|r
    .turnin -2941,1 >>Turn in The Borrower if you have it
    .accept 3022 >>Accept Handle With Care
    .target Curgle Cranklehop
    *Handle With Care: keep it, you turn it in when you go to Erelas Ambersky in Teldrassil
step
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r
    .turnin 3362 >>Turn in Thistleshrub Valley
    .target Tran'rek
step
    .goto Tanaris,51.06,26.87
    >>Talk to |cRXP_FRIENDLY_Sprinkle|r
    .turnin 2606 >>Turn in In Good Taste
    .accept 2641 >>Accept Sprinkle's Secret Ingredient
    .target Sprinkle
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
    .accept 162 >>Accept Rise of the Silithid
    .target Senior Surveyor Fizzledowser
    *Rise of the Silithid: keep it, you turn it in when you go to Gracina Spiritmight in Darnassus
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin 3161 >>Turn in Gahz'ridian
    .target Marvon Rivetseeker
step
    .goto Tanaris,67.06,23.89
    >>Talk to |cRXP_FRIENDLY_Security Chief Bilgewhizzle|r
    .turnin 97530 >>Turn in Dunemaul Dues
    .target Security Chief Bilgewhizzle
step
    .goto Tanaris,66.99,22.36
    >>Talk to |cRXP_FRIENDLY_Yeh'kinya|r
    .turnin 3520 >>Turn in Screecher Spirits
    .accept 3527 >>Accept The Prophecy of Mosh'aru
    .target Yeh'kinya
    *The Prophecy of Mosh'aru: done inside Zul'Farrak. Pick it up now, finish it with a group
step
    .goto Tanaris,66.99,22.36,0
    >>|cRXP_WARN_The next quests are for level 48 and up. If you're lower, do another zone of your level first|r
    .xp 48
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
    *Only if you have done The Ancient Egg (4787, starts in Tanaris)
    .isQuestTurnedIn 4787
step
    .goto Tanaris,67.04,24.01
    >>Talk to |cRXP_FRIENDLY_Yorba Screwspigot|r
    .accept 4324 >>Accept Yuka Screwspigot
    .target Yorba Screwspigot
    *Yuka Screwspigot: keep it, you turn it in when you go to Yuka Screwspigot in Burning Steppes
    *Yuka Screwspigot: a quest of Blackrock Depths, done there or close by
step
    .goto Tanaris,53.82,29.07
    >>Videre Elixir Used at Gravestone (Meet at the Grave)
    .complete 3912,1
    .use 11136
    .isOnQuest 3912
step
    .goto Tanaris,50.89,26.96
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r
    .turnin -4493,1 >>Turn in March of the Silithid if you have it
    .target Alchemist Pestlezugg
    .isOnQuest 4493
step
    .goto Tanaris,50.89,26.96
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r
    .accept 4496 >>Accept Bungle in the Jungle (level 50)
    .target Alchemist Pestlezugg
    *Only if you have done March of the Silithid (4493, starts in Darnassus)
    .isQuestTurnedIn 4493
step
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r
    .accept 4504 >>Accept Super Sticky
    .target Tran'rek
step
    .goto Tanaris,53.92,23.33
    >>Talk to |cRXP_FRIENDLY_Gaeriyan|r
    .turnin 3912 >>Turn in Meet at the Grave
    .target Gaeriyan
    .isOnQuest 3912
step
    .goto Tanaris,53.92,23.33
    >>Talk to |cRXP_FRIENDLY_Gaeriyan|r
    .accept 3913 >>Accept A Grave Situation
    .target Gaeriyan
    .isQuestTurnedIn 3912
step
    .goto Tanaris,53.81,29.06
    >>Click |cRXP_PICK_A Conspicuous Gravestone|r
    .turnin 3913 >>Turn in A Grave Situation
    .isOnQuest 3913
step
    .goto Tanaris,53.81,29.06
    >>Click |cRXP_PICK_A Conspicuous Gravestone|r
    .accept 3914 >>Accept Linken's Sword
    *Linken's Sword: keep it, you turn it in when you go to Linken in Un'Goro Crater
    .isQuestTurnedIn 3913
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .turnin -3445,1 >>Turn in The Sunken Temple if you have it
    .target Marvon Rivetseeker
    .isOnQuest 3445
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .accept 3444 >>Accept The Stone Circle
    .target Marvon Rivetseeker
    *The Stone Circle: needed for quests in The Temple of Atal'Hakkar
    *Only if you have done The Sunken Temple (3445, starts in Feralas)
    .isQuestTurnedIn 3445
step
    .goto The Hinterlands,41.01,59.79
    >>Open |cRXP_PICK_Violet Tragan|r. Loot |cRXP_LOOT_Violet Tragan|r (Sprinkle's Secret Ingredient)
    .complete 2641,1
step
    .goto The Barrens,62.50,38.54
    >>Open |cRXP_PICK_Marvon's Chest|r. Loot |cRXP_LOOT_Stone Circle|r (The Stone Circle)
    .complete 3444,1
    .isOnQuest 3444
step
    .goto Un'Goro Crater,48.57,33.12
    >>Kill |cRXP_ENEMY_Tar Beast|r or |cRXP_ENEMY_Tar Creeper|r. Loot |cRXP_LOOT_Super Sticky Tar|r (Super Sticky)
    .complete 4504,1
    .mob Tar Beast
    .mob Tar Creeper
step
    .goto Un'Goro Crater,49.46,48.48
    >>Open |cRXP_PICK_Un'Goro Dirt Pile|r. Loot |cRXP_LOOT_Un'Goro Soil|r (Bungle in the Jungle)
    .complete 4496,2
    .isOnQuest 4496
step
    .goto Un'Goro Crater,48.39,82.02
    >>Kill |cRXP_ENEMY_Gorishi Worker|r, |cRXP_ENEMY_Gorishi Reaver|r or |cRXP_ENEMY_Gorishi Tunneler|r. Loot |cRXP_LOOT_Gorishi Scent Gland|r (Bungle in the Jungle)
    .complete 4496,1
    .mob Gorishi Worker
    .mob Gorishi Reaver
    .mob Gorishi Tunneler
    .isOnQuest 4496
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
    *Into the Depths: a quest of The Temple of Atal'Hakkar, done there or close by
    .isQuestTurnedIn 3444
step
    .goto Tanaris,52.71,45.92
    >>Talk to |cRXP_FRIENDLY_Marvon Rivetseeker|r
    .accept 3447 >>Accept Secret of the Circle
    .target Marvon Rivetseeker
    *Secret of the Circle: keep it, you turn it in when you go to Idol of Hakkar in The Temple of Atal'Hakkar
    *Secret of the Circle: a quest of The Temple of Atal'Hakkar, done there or close by
    .isQuestTurnedIn 3444
step
    .goto Tanaris,50.89,26.96
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r
    .turnin 4496 >>Turn in Bungle in the Jungle
    .target Alchemist Pestlezugg
    .isOnQuest 4496
step
    .goto Tanaris,50.89,26.96
    >>Talk to |cRXP_FRIENDLY_Alchemist Pestlezugg|r
    .accept 4507 >>Accept Pawn Captures Queen (level 50)
    .target Alchemist Pestlezugg
    .isQuestTurnedIn 4496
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
    .accept 4508 >>Accept Calm Before the Storm (level 50)
    .target Alchemist Pestlezugg
    *Calm Before the Storm: keep it, you turn it in when you go to Gracina Spiritmight in Darnassus
    .isQuestTurnedIn 4507
step
    .goto Tanaris,51.06,26.87
    >>Talk to |cRXP_FRIENDLY_Sprinkle|r
    .turnin 2641 >>Turn in Sprinkle's Secret Ingredient
    .accept 2661 >>Accept Delivery for Marin
    .target Sprinkle
step
    .goto Tanaris,51.57,26.76
    >>Talk to |cRXP_FRIENDLY_Tran'rek|r
    .turnin 4504 >>Turn in Super Sticky
    .target Tran'rek
step
    .goto Tanaris,51.81,28.66
    >>Talk to |cRXP_FRIENDLY_Marin Noggenfogger|r
    .turnin 2661 >>Turn in Delivery for Marin
    .accept 2662 >>Accept Noggenfogger Elixir
    .turnin 2662 >>Turn in Noggenfogger Elixir
    .target Marin Noggenfogger
step
    .goto Tanaris,51.46,28.81,0
    >>|cRXP_WARN_The next quests are for level 55 and up. If you're lower, do another zone of your level first|r
    .xp 55
step
    .goto Tanaris,51.46,28.81
    >>Talk to |cRXP_FRIENDLY_Krinkle Goodsteel|r
    .turnin -5538,1 >>Turn in Mold Rhymes With... if you have it
    .target Krinkle Goodsteel
    .isOnQuest 5538
step
    .goto Tanaris,51.46,28.81
    >>Talk to |cRXP_FRIENDLY_Krinkle Goodsteel|r
    .accept 5801 >>Accept Fire Plume Forged
    .target Krinkle Goodsteel
    *Fire Plume Forged: keep it, you turn it in when you go to Alchemist Arbington in Western Plaguelands
    *Fire Plume Forged: needed for quests in Scholomance
    *Only if you have done Mold Rhymes With... (5538, starts in Western Plaguelands)
    .isQuestTurnedIn 5538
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
    *Only if you have done The Lost Tablets of Mosh'aru (5065, starts in Tanaris)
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

-- Source: guides/alliance/zones/39_45_Shendralas.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-40
<< Alliance
#name 39-45 Shen'dralas (A)
#displayname 39-45 Shen'dralas
#next 43-58 Searing Gorge (A)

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
    .goto 2652,67.55,26.25,0
    >>You already carry |cRXP_LOOT_Tattered Journal|r (Tattered Journal)
    .complete 93644,1
step
    .goto 2652,67.55,26.25
    >>Kill |cRXP_ENEMY_Corpsefeeder|r until you get |cRXP_LOOT_Corpsefeeder's Carapace|r, then use it to start the quest
    .mob Corpsefeeder
    .collect 259893,1,93574
    .use 259893
    .accept 93574 >>Accept Corpsefeeder's Carapace
step
    .goto 2652,73.62,23.07,0
    >>You already carry |cRXP_LOOT_Corpsefeeder's Carapace|r (Corpsefeeder's Carapace)
    .complete 93574,1
step
    .goto 2652,73.62,23.07
    >>Go to |cRXP_PICK_Shen'dralar Pylon|r and do what the quest asks (Strange Pylons)
    +Strange Pylons: part 2 done
step
    .goto 2652,50.57,59.54
    >>Kill |cRXP_ENEMY_Prowler|r until you get |cRXP_LOOT_Partially Digested Collar|r, then use it to start the quest
    .mob Prowler
    .collect 259461,1,93568
    .use 259461
    .accept 93568 >>Accept Partially Digested Collar
step
    .goto 2652,47.46,65.63,0
    >>You already carry |cRXP_LOOT_Partially Digested Collar|r (Partially Digested Collar)
    .complete 93568,1
step
    .goto 2652,47.46,65.63
    >>Talk to |cRXP_FRIENDLY_Liranne|r
    .turnin 93568 >>Turn in Partially Digested Collar
    .target Liranne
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
    .goto 2652,72.73,31.17
    >>Talk to |cRXP_FRIENDLY_Kog'thug the Brave|r
    .turnin 93574 >>Turn in Corpsefeeder's Carapace
    .target Kog'thug the Brave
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
    .goto 2652,42.00,79.02,0
    >>|cRXP_WARN_The next quests are for level 46 and up. If you're lower, do another zone of your level first|r
    .xp 46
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
    .goto 2652,72.73,31.17
    >>Talk to |cRXP_FRIENDLY_Kog'thug the Brave|r
    .turnin -93604,1 >>Turn in Agamaggan's Blood if you have it
    .target Kog'thug the Brave
    .isOnQuest 93604
step
    .goto 2652,72.73,31.17
    >>Talk to |cRXP_FRIENDLY_Kog'thug the Brave|r
    .accept 93606 >>Accept Not on Squealing Terms
    .target Kog'thug the Brave
    *Only if you have done Agamaggan's Blood (93604, starts in Shen'dralas)
    .isQuestTurnedIn 93604
step
    .goto 2652,58.15,14.78,0
    >>Get |cRXP_LOOT_Benevolent Bouquet|r. Check the quest log for where (Not on Squealing Terms)
    .complete 93606,1
    .isOnQuest 93606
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
    .goto 2652,43.33,32.88,0
    >>You already carry |cRXP_LOOT_Forlorn Necklace|r (Forlorn Necklace)
    .complete 93609,1
    .isOnQuest 93609
step
    .goto 2652,43.33,32.88
    >>Kill |cRXP_ENEMY_Decrepit Pylon Protector|r. Loot |cRXP_LOOT_Depleted Crystal Heart|r (A Heart of Crystal)
    .complete 99257,1
    .mob Decrepit Pylon Protector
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
    .goto 2652,53.32,76.02
    >>Talk to |cRXP_FRIENDLY_Mithera|r
    .turnin 93362 >>Turn in What They've Done to My Peonies
    .target Mithera
step
    .goto 2652,53.32,76.02
    >>Talk to |cRXP_FRIENDLY_Mithera|r
    .turnin 93609 >>Turn in Forlorn Necklace
    .target Mithera
    .isOnQuest 93609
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

-- Source: guides/alliance/zones/39_60_Feralas.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-40
<< Alliance
#name 39-60 Feralas (A)
#displayname 39-60 Feralas
#next 49-55 Un'Goro Crater (A)

step
    .goto Feralas,89.64,46.57,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Videre Elixir: level 49, from Donova Snowden in Winterspring
    *Lonebrow's Journal: from Henrig Lonebrow's Journal in Thousand Needles
    *Return to Troyas: from Daryn Lightwind in Teldrassil
    *Jonespyre's Request: from Tannysa in Stormwind City
    *A Visit to Gregan: from Muigin in Un'Goro Crater
    +On my way
step
    .goto Feralas,89.42,45.99
    >>Talk to |cRXP_FRIENDLY_Kristy Grant|r
    .turnin -98155,1 >>Turn in Pristine Pesterhide Pelts if you have it
    .target Kristy Grant
    .isOnQuest 98155
step
    .goto Feralas,89.42,45.99
    >>Talk to |cRXP_FRIENDLY_Kristy Grant|r
    .accept 98156 >>Accept Packaged Pristine Pelts
    .target Kristy Grant
    *Packaged Pristine Pelts: keep it, you turn it in when you go to Kimberly Grant in Stormwind City
    *Only if you have done Pristine Pesterhide Pelts (98155, starts in Feralas)
    .isQuestTurnedIn 98155
step
    .goto Feralas,89.64,46.57
    >>Talk to |cRXP_FRIENDLY_Falfindel Waywarder|r
    .turnin -1059,1 >>Turn in Reclaiming the Charred Vale if you have it
    .target Falfindel Waywarder
    .isOnQuest 1059
step
    .goto Feralas,89.64,46.57,0
    >>|cRXP_WARN_The next quests are for level 31 and up. If you're lower, do another zone of your level first|r
    .xp 31
step
    .goto Feralas,89.64,46.57
    >>Talk to |cRXP_FRIENDLY_Falfindel Waywarder|r
    .turnin -1100,1 >>Turn in Lonebrow's Journal if you have it
    .target Falfindel Waywarder
    .isOnQuest 1100
step
    .goto Feralas,89.64,46.57
    >>Talk to |cRXP_FRIENDLY_Falfindel Waywarder|r
    .accept 1101 >>Accept The Crone of the Kraul
    .target Falfindel Waywarder
    *The Crone of the Kraul: done inside Razorfen Kraul. Pick it up now, finish it with a group
    *Only if you have done Lonebrow's Journal (1100, starts in Thousand Needles)
    .isQuestTurnedIn 1100
step
    .goto Feralas,76.61,47.97,0
    >>|cRXP_WARN_The next quests are for level 39 and up. If you're lower, do another zone of your level first|r
    .xp 39
step
    .goto Feralas,76.61,47.97
    >>Open |cRXP_PICK_Old Crate|r until you get |cRXP_LOOT_Old Key|r, then use it to start the quest
    .collect 221497,1,95599
    .use 221497
    .accept 95599 >>Accept The Old Key
step
    .goto Feralas,68.82,53.78
    >>Kill |cRXP_ENEMY_Woodpaw Mystic|r, |cRXP_ENEMY_Woodpaw Reaver|r or |cRXP_ENEMY_Woodpaw Mongrel|r until you get |cRXP_LOOT_OOX-22/FE Distress Beacon|r, then use it to start the quest
    .mob Woodpaw Mystic
    .mob Woodpaw Reaver
    .mob Woodpaw Mongrel
    .collect 8705,1,2766
    .use 8705
    .accept 2766 >>Accept Find OOX-22/FE! (level 40)
step
    .goto Feralas,53.35,55.70
    >>Talk to |cRXP_FRIENDLY_Homing Robot OOX-22/FE|r
    .turnin 2766 >>Turn in Find OOX-22/FE!
    .accept 2767 >>Accept Rescue OOX-22/FE! (level 40)
    .target Homing Robot OOX-22/FE
step
    .goto Feralas,45.63,43.39
    >>Escort OOX-22/FE to the dock along the Forgotten Coast (Rescue OOX-22/FE!)
    *Rescue OOX-22/FE!: keep it, you turn it in when you go to Oglethorpe Obnoticus in Stranglethorn Vale
    .complete 2767,1
step
    .goto Feralas,31.08,43.85
    >>Click |cRXP_PICK_WANTED!|r
    .accept 92858 >>Accept WANTED: Ohk'zi
step
    .goto Feralas,30.28,46.17
    >>Talk to |cRXP_FRIENDLY_Shandris Feathermoon|r
    .accept 2866 >>Accept The Ruins of Solarsal (level 40)
    .target Shandris Feathermoon
step
    .goto Feralas,26.31,52.34
    >>Click |cRXP_PICK_Solarsal Gazebo|r
    .turnin 2866 >>Turn in The Ruins of Solarsal
    .accept 2867 >>Accept Return to Feathermoon Stronghold (level 40)
step
    .goto Feralas,30.28,46.17
    >>Talk to |cRXP_FRIENDLY_Shandris Feathermoon|r
    .turnin 2867 >>Turn in Return to Feathermoon Stronghold
    .accept 3130 >>Accept Against the Hatecrest (level 40)
    .target Shandris Feathermoon
step
    .goto Feralas,30.38,46.17
    >>Talk to |cRXP_FRIENDLY_Latronicus Moonspear|r
    .turnin 3130 >>Turn in Against the Hatecrest
    .accept 4124 >>Accept The Missing Courier (level 40)
    .accept 2869 >>Accept Against the Hatecrest (level 40)
    .target Latronicus Moonspear
step
    .goto Feralas,28.62,54.40
    >>Kill |cRXP_ENEMY_Hatecrest Screamer|r, |cRXP_ENEMY_Hatecrest Warrior|r or |cRXP_ENEMY_Hatecrest Wave Rider|r. Loot |cRXP_LOOT_Hatecrest Naga Scale|r (Against the Hatecrest)
    .complete 2869,1
    .mob Hatecrest Screamer
    .mob Hatecrest Warrior
    .mob Hatecrest Wave Rider
step
    .goto Feralas,30.38,46.17
    >>Talk to |cRXP_FRIENDLY_Latronicus Moonspear|r
    .turnin 2869 >>Turn in Against the Hatecrest
    .accept 2870 >>Accept Against Lord Shalzaru (level 40)
    .target Latronicus Moonspear
step
    .goto Feralas,31.86,45.13
    >>Talk to |cRXP_FRIENDLY_Ginro Hearthkindle|r
    .turnin 4124 >>Turn in The Missing Courier
    .accept 4125 >>Accept The Missing Courier (level 40)
    .target Ginro Hearthkindle
step
    .goto Feralas,31.83,45.61
    >>Talk to |cRXP_FRIENDLY_Angelas Moonbreeze|r
    .accept 2982 >>Accept The High Wilderness
    .target Angelas Moonbreeze
step
    .goto Feralas,28.50,70.46
    >>Kill |cRXP_ENEMY_Lord Shalzaru|r. Loot |cRXP_LOOT_Mysterious Relic|r (Against Lord Shalzaru)
    .complete 2870,1
    .mob Lord Shalzaru
step
    .goto Feralas,45.44,64.96
    >>Click |cRXP_PICK_Wrecked Row Boat|r
    .turnin 4125 >>Turn in The Missing Courier
    .accept 4127 >>Accept Boat Wreckage (level 40)
step
    .goto Feralas,31.86,45.13
    >>Talk to |cRXP_FRIENDLY_Ginro Hearthkindle|r
    .turnin 4127 >>Turn in Boat Wreckage
    .accept 4129 >>Accept The Knife Revealed (level 40)
    .target Ginro Hearthkindle
step
    .goto Feralas,32.45,43.79
    >>Talk to |cRXP_FRIENDLY_Quintis Jonespyre|r
    .turnin 4129 >>Turn in The Knife Revealed
    .accept 4130 >>Accept Psychometric Reading (level 40)
    .target Quintis Jonespyre
step
    .goto Feralas,31.86,45.13
    >>Talk to |cRXP_FRIENDLY_Ginro Hearthkindle|r
    .turnin 4130 >>Turn in Psychometric Reading
    .accept 4131 >>Accept The Woodpaw Gnolls (level 40)
    .target Ginro Hearthkindle
step
    .goto Feralas,58.93,64.15
    >>Kill |cRXP_ENEMY_Gordunni Warlock|r (The High Wilderness)
    .complete 2982,1
    .mob Gordunni Warlock
step
    .goto Feralas,60.03,66.38
    >>Kill |cRXP_ENEMY_Gordunni Shaman|r (The High Wilderness)
    .complete 2982,2
    .mob Gordunni Shaman
step
    .goto Feralas,60.38,57.09
    >>Kill |cRXP_ENEMY_Gordunni Brute|r (The High Wilderness)
    .complete 2982,3
    .mob Gordunni Brute
step
    .goto Feralas,73.32,56.31
    >>Click |cRXP_PICK_Large Leather Backpacks|r
    .turnin 4131 >>Turn in The Woodpaw Gnolls
step
    .goto Feralas,73.32,56.31
    >>Open |cRXP_PICK_Large Leather Backpacks|r until you get |cRXP_LOOT_Undelivered Parcel|r, then use it to start the quest
    .collect 11463,1,4281
    .use 11463
    .accept 4281 >>Accept Thalanaar Delivery (level 40)
step
    .goto Feralas,79.21,49.41
    >>Click |cRXP_PICK_Old Chest|r
    .turnin 95599 >>Turn in The Old Key
step
    .goto Feralas,89.64,46.57
    >>Talk to |cRXP_FRIENDLY_Falfindel Waywarder|r
    .turnin 4281 >>Turn in Thalanaar Delivery
    .target Falfindel Waywarder
step
    .goto Feralas,74.86,25.73
    >>Kill |cRXP_ENEMY_Ohk'zi|r (elite, bring help). Loot |cRXP_LOOT_Staff of Ohk'zi|r (WANTED: Ohk'zi)
    .complete 92858,1
    .mob Ohk'zi
step
    .goto Feralas,30.38,46.17
    >>Talk to |cRXP_FRIENDLY_Latronicus Moonspear|r
    .turnin 92858 >>Turn in WANTED: Ohk'zi
    .turnin 2870 >>Turn in Against Lord Shalzaru
    .accept 2871 >>Accept Delivering the Relic (level 40)
    .target Latronicus Moonspear
step
    .goto Feralas,30.08,45.06
    >>Talk to |cRXP_FRIENDLY_Vestia Moonspear|r
    .turnin 2871 >>Turn in Delivering the Relic
    .target Vestia Moonspear
step
    .goto Feralas,31.83,45.61
    >>Talk to |cRXP_FRIENDLY_Angelas Moonbreeze|r
    .turnin 2982 >>Turn in The High Wilderness
    .target Angelas Moonbreeze
step
    .goto Feralas,31.78,45.50,0
    >>|cRXP_WARN_The next quests are for level 43 and up. If you're lower, do another zone of your level first|r
    .xp 43
step
    .goto Feralas,31.78,45.50
    >>Talk to |cRXP_FRIENDLY_Troyas Moonbreeze|r
    .accept 2939 >>Accept In Search of Knowledge
    .target Troyas Moonbreeze
    *In Search of Knowledge: keep it, you turn it in when you go to Daryn Lightwind in Teldrassil
step
    .goto Feralas,30.63,42.71
    >>Talk to |cRXP_FRIENDLY_Pratt McGrubben|r
    .accept 2821 >>Accept The Mark of Quality
    .target Pratt McGrubben
step
    .goto Feralas,44.81,43.42
    >>Talk to |cRXP_FRIENDLY_Zorbin Fandazzle|r
    .accept 7721 >>Accept Fuel for the Zapping (level 45)
    .accept 7003 >>Accept Zapped Giants (level 45)
    .target Zorbin Fandazzle
step
    .goto Feralas,47.55,53.18
    >>Kill |cRXP_ENEMY_Sea Spray|r or |cRXP_ENEMY_Sea Elemental|r. Loot |cRXP_LOOT_Water Elemental Core|r (Fuel for the Zapping)
    .complete 7721,1
    .mob Sea Spray
    .mob Sea Elemental
step
    .goto Feralas,52.69,57.24
    >>Kill |cRXP_ENEMY_Feral Scar Yeti|r, |cRXP_ENEMY_Enraged Feral Scar|r or |cRXP_ENEMY_Hulking Feral Scar|r. Loot |cRXP_LOOT_Thick Yeti Hide|r (The Mark of Quality)
    .complete 2821,1
    .mob Feral Scar Yeti
    .mob Enraged Feral Scar
    .mob Hulking Feral Scar
step
    .goto Feralas,65.94,45.65
    >>Talk to |cRXP_FRIENDLY_Kindal Moonweaver|r
    .accept 2969 >>Accept Freedom for All Creatures
    .target Kindal Moonweaver
step
    .goto Feralas,67.27,46.67
    >>Save at least 6 Sprite Darters from capture (Freedom for All Creatures)
    .complete 2969,1
    .use 12301
step
    .goto Feralas,65.94,45.65
    >>Talk to |cRXP_FRIENDLY_Kindal Moonweaver|r
    .turnin 2969 >>Turn in Freedom for All Creatures
    .target Kindal Moonweaver
step
    .goto Feralas,65.95,45.61
    >>Talk to |cRXP_FRIENDLY_Jer'kai Moonweaver|r
    .accept 2970 >>Accept Doling Justice
    .target Jer'kai Moonweaver
step
    .goto Feralas,67.40,46.47
    >>Kill |cRXP_ENEMY_Grimtotem Raider|r (Doling Justice)
    >>Kill |cRXP_ENEMY_Grimtotem Shaman|r (Doling Justice)
    .complete 2970,2
    .complete 2970,3
    .mob Grimtotem Raider
    .mob Grimtotem Shaman
step
    .goto Feralas,67.31,39.36
    >>Kill |cRXP_ENEMY_Grimtotem Naturalist|r (Doling Justice)
    .complete 2970,1
    .mob Grimtotem Naturalist
step
    .goto Feralas,65.95,45.61
    >>Talk to |cRXP_FRIENDLY_Jer'kai Moonweaver|r
    .turnin 2970 >>Turn in Doling Justice
    .accept 2972 >>Accept Doling Justice
    .target Jer'kai Moonweaver
step
    .goto Feralas,73.32,56.31
    >>Click |cRXP_PICK_Large Leather Backpacks|r
    .accept 4135 >>Accept The Writhing Deep
step
    .goto Feralas,72.07,63.72
    >>Click |cRXP_PICK_Zukk'ash Pod|r
    .turnin 4135 >>Turn in The Writhing Deep
    .accept 4265 >>Accept Freed from the Hive
step
    .goto Feralas,72.13,63.84
    >>Free Raschal. (Freed from the Hive)
    .complete 4265,1
step
    .goto Darnassus,39.10,81.59
    >>Talk to |cRXP_FRIENDLY_Tyrande Whisperwind|r
    .turnin 2972 >>Turn in Doling Justice
    .target Tyrande Whisperwind
step
    .goto Feralas,30.63,42.71
    >>Talk to |cRXP_FRIENDLY_Pratt McGrubben|r
    .turnin 2821 >>Turn in The Mark of Quality
    .accept 7733 >>Accept Improved Quality
    .target Pratt McGrubben
step
    .goto Feralas,39.62,22.23
    >>Kill |cRXP_ENEMY_Land Walker|r, |cRXP_ENEMY_Cliff Giant|r or |cRXP_ENEMY_Zapped Cliff Giant|r (elite, bring help). Loot |cRXP_LOOT_Miniaturization Residue|r. You need |cRXP_LOOT_Zorbin's Ultra-Shrinker|r for this, which the quest gives you (Zapped Giants)
    .complete 7003,1
    .use 18904
    .mob Land Walker
    .mob Cliff Giant
    .mob Zapped Cliff Giant
step
    .goto Feralas,42.39,22.00
    >>Talk to |cRXP_FRIENDLY_Rockbiter|r
    .accept 2844 >>Accept The Giant Guardian (level 44)
    .target Rockbiter
step
    .goto Feralas,38.22,10.30
    >>Talk to |cRXP_FRIENDLY_Shay Leafrunner|r
    .turnin 2844 >>Turn in The Giant Guardian
    .accept 2845 >>Accept Wandering Shay (level 44)
    .target Shay Leafrunner
step
    .goto Feralas,42.33,21.85
    >>Take Shay Leafrunner to Rockbiter's camp (Wandering Shay)
    +Wandering Shay: part 2 done
step
    .goto Feralas,38.25,10.29
    >>Open |cRXP_PICK_Shay's Chest|r. Loot |cRXP_LOOT_Shay's Bell|r (Wandering Shay)
    .complete 2845,1
    .complete 2845,2
step
    .goto Feralas,42.39,22.00
    >>Talk to |cRXP_FRIENDLY_Rockbiter|r
    .turnin 2845 >>Turn in Wandering Shay
    .target Rockbiter
step
    .goto Feralas,54.05,32.51
    >>Kill |cRXP_ENEMY_Rage Scar Yeti|r, |cRXP_ENEMY_Elder Rage Scar|r or |cRXP_ENEMY_Ferocious Rage Scar|r. Loot |cRXP_LOOT_Rage Scar Yeti Hide|r (Improved Quality)
    .complete 7733,1
    .mob Rage Scar Yeti
    .mob Elder Rage Scar
    .mob Ferocious Rage Scar
step
    .goto Feralas,44.81,43.42
    >>Talk to |cRXP_FRIENDLY_Zorbin Fandazzle|r
    .turnin 7721 >>Turn in Fuel for the Zapping
    .turnin 7003 >>Turn in Zapped Giants
    .target Zorbin Fandazzle
step
    .goto Feralas,31.86,45.13
    >>Talk to |cRXP_FRIENDLY_Ginro Hearthkindle|r
    .turnin 4265 >>Turn in Freed from the Hive
    .accept 4266 >>Accept A Hero's Welcome
    .target Ginro Hearthkindle
step
    .goto Feralas,30.28,46.17
    >>Talk to |cRXP_FRIENDLY_Shandris Feathermoon|r
    .turnin 4266 >>Turn in A Hero's Welcome
    .accept 4267 >>Accept Rise of the Silithid
    .target Shandris Feathermoon
    *Rise of the Silithid: keep it, you turn it in when you go to Gracina Spiritmight in Darnassus
step
    .goto Feralas,30.63,42.71
    >>Talk to |cRXP_FRIENDLY_Pratt McGrubben|r
    .turnin 7733 >>Turn in Improved Quality
    .target Pratt McGrubben
step
    .goto Feralas,30.97,43.49,0
    >>|cRXP_WARN_The next quests are for level 47 and up. If you're lower, do another zone of your level first|r
    .xp 47
step
    .goto Feralas,30.97,43.49
    >>Talk to |cRXP_FRIENDLY_Innkeeper Shyria|r
    .accept 3788 >>Accept Jonespyre's Request
    .target Innkeeper Shyria
    *Only if you have done Morrowgrain Research (3781, starts in Darnassus)
    .isQuestTurnedIn 3781
step
    .goto Feralas,31.78,45.50
    >>Talk to |cRXP_FRIENDLY_Troyas Moonbreeze|r
    .turnin -2943,1 >>Turn in Return to Troyas if you have it
    .target Troyas Moonbreeze
    .isOnQuest 2943
step
    .goto Feralas,31.78,45.50
    >>Talk to |cRXP_FRIENDLY_Troyas Moonbreeze|r
    .accept 2879 >>Accept The Stave of Equinex
    .target Troyas Moonbreeze
    *Only if you have done Return to Troyas (2943, starts in Teldrassil)
    .isQuestTurnedIn 2943
step
    .goto Feralas,45.12,25.57
    >>Talk to |cRXP_FRIENDLY_Gregan Brewspewer|r
    .turnin -4142,1 >>Turn in A Visit to Gregan if you have it
    .target Gregan Brewspewer
    .isOnQuest 4142
step
    .goto Feralas,45.12,25.57
    >>Talk to |cRXP_FRIENDLY_Gregan Brewspewer|r
    .accept 4143 >>Accept Haze of Evil
    .target Gregan Brewspewer
    *Haze of Evil: keep it, you turn it in when you go to Muigin in Un'Goro Crater
    *Haze of Evil: done inside The Temple of Atal'Hakkar. Pick it up now, finish it with a group
    *Only if you have done A Visit to Gregan (4142, starts in Un'Goro Crater)
    .isQuestTurnedIn 4142
step
    .goto Feralas,45.12,25.57
    >>Get |cRXP_LOOT_Videre Elixir|r from |cRXP_FRIENDLY_Gregan Brewspewer|r. You may have to buy it or do something for it (The Videre Elixir)
    *The Videre Elixir: keep it, you turn it in when you go to Donova Snowden in Winterspring
    .complete 3909,1
    .target Gregan Brewspewer
    .isOnQuest 3909
step
    .goto Feralas,38.83,13.17
    >>Open |cRXP_PICK_Equinex Monolith|r. Loot |cRXP_LOOT_Stave of Equinex|r. You need |cRXP_LOOT_Troyas' Stave|r for this, which the quest gives you (The Stave of Equinex)
    .complete 2879,1
    .use 9263
    .isOnQuest 2879
step
    .goto Feralas,38.83,13.17
    >>Click |cRXP_PICK_Equinex Monolith|r
    .turnin 2879 >>Turn in The Stave of Equinex
    .isOnQuest 2879
step
    .goto Feralas,38.83,13.17
    >>Click |cRXP_PICK_Equinex Monolith|r
    .accept 2942 >>Accept The Morrow Stone
    .isQuestTurnedIn 2879
step
    .goto Feralas,32.45,43.79,0
    >>You already carry |cRXP_LOOT_A Sparkling Stone|r (The Morrow Stone)
    .complete 2942,1
    .isOnQuest 2942
step
    .goto Feralas,32.45,43.79
    >>Talk to |cRXP_FRIENDLY_Quintis Jonespyre|r
    .turnin 3788 >>Turn in Jonespyre's Request
    .target Quintis Jonespyre
    .isOnQuest 3788
step
    .goto Feralas,32.45,43.79
    >>Talk to |cRXP_FRIENDLY_Quintis Jonespyre|r
    .turnin -3787,1 >>Turn in Jonespyre's Request if you have it
    .target Quintis Jonespyre
    .isOnQuest 3787
step
    .goto Feralas,32.45,43.79
    >>Talk to |cRXP_FRIENDLY_Quintis Jonespyre|r
    .accept 3791 >>Accept The Mystery of Morrowgrain
    .target Quintis Jonespyre
    *Only if you have done Morrowgrain Research (3781, starts in Darnassus)
    .isQuestTurnedIn 3781
step
    .goto Feralas,32.45,43.79,0
    >>Get |cRXP_LOOT_Morrowgrain|r. Check the quest log for where (The Mystery of Morrowgrain)
    .complete 3791,1
    .isOnQuest 3791
step
    .goto Feralas,32.45,43.79
    >>Talk to |cRXP_FRIENDLY_Quintis Jonespyre|r
    .turnin 3791 >>Turn in The Mystery of Morrowgrain
    .target Quintis Jonespyre
    .isOnQuest 3791
step
    .goto Feralas,31.78,45.50
    >>Talk to |cRXP_FRIENDLY_Troyas Moonbreeze|r
    .turnin 2942 >>Turn in The Morrow Stone
    .target Troyas Moonbreeze
    .isOnQuest 2942
step
    .goto Feralas,31.83,45.61
    >>Talk to |cRXP_FRIENDLY_Angelas Moonbreeze|r
    .accept 3445 >>Accept The Sunken Temple
    .target Angelas Moonbreeze
    *The Sunken Temple: keep it, you turn it in when you go to Marvon Rivetseeker in Tanaris
    *The Sunken Temple: needed for quests in The Temple of Atal'Hakkar
step
    .goto Feralas,65.94,45.65
    >>Talk to |cRXP_FRIENDLY_Kindal Moonweaver|r
    .accept 3841 >>Accept An Orphan Looking For a Home
    .target Kindal Moonweaver
    *An Orphan Looking For a Home: keep it, you turn it in when you go to Quentin in Thousand Needles
step
    .goto Feralas,76.91,37.35,0
    >>|cRXP_WARN_The next quests are for level 54 and up. If you're lower, do another zone of your level first|r
    .xp 54
step
    .goto Feralas,76.91,37.35
    >>Talk to |cRXP_FRIENDLY_Azj'Tordin|r
    .accept 7441 >>Accept Pusillin and the Elder Azj'Tordin
    .target Azj'Tordin
    *Pusillin and the Elder Azj'Tordin: done inside Dire Maul. Pick it up now, finish it with a group
step
    .goto Feralas,62.99,30.93
    >>Kill |cRXP_ENEMY_Mushgog|r until you get |cRXP_LOOT_Mushgog's Crown of Thorns|r, then use it to start the quest
    .mob Mushgog
    .collect 277558,1,99234
    .use 277558
    .accept 99234 >>Accept Brawl at the Maul (level 55)
step
    .goto Feralas,63.03,29.45
    >>Kill |cRXP_ENEMY_The Razza|r until you get |cRXP_LOOT_Razza's Heart|r, then use it to start the quest
    .mob The Razza
    .collect 277556,1,97270
    .use 277556
    .accept 97270 >>Accept Brawl at the Maul (level 55)
step
    .goto Feralas,62.80,28.58
    >>Kill |cRXP_ENEMY_Skarr the Unbreakable|r until you get |cRXP_LOOT_Skarr's Broken Gauntlet|r, then use it to start the quest
    .mob Skarr the Unbreakable
    .collect 277557,1,99233
    .use 277557
    .accept 99233 >>Accept Brawl at the Maul (level 55)
step
    .goto Feralas,61.96,30.13
    >>Talk to |cRXP_FRIENDLY_Griniblix the Spectator|r
    .turnin 99233 >>Turn in Brawl at the Maul
    .turnin 97270 >>Turn in Brawl at the Maul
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
step
    .goto Feralas,31.65,43.45
    >>Talk to |cRXP_FRIENDLY_Scholar Runethorn|r
    .accept 7482 >>Accept Elven Legends
    .target Scholar Runethorn
    *Elven Legends: done inside Dire Maul. Pick it up now, finish it with a group
step
    .goto Feralas,30.38,46.17
    >>Talk to |cRXP_FRIENDLY_Latronicus Moonspear|r
    .turnin -7494,1 >>Turn in Feathermoon Stronghold if you have it
    .accept 7488 >>Accept Lethtendris's Web
    .target Latronicus Moonspear
    *Lethtendris's Web: done inside Dire Maul. Pick it up now, finish it with a group
]])

-- Source: guides/alliance/zones/40_51_The_Hinterlands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 31-40
<< Alliance
#name 40-51 The Hinterlands (A)
#displayname 40-51 The Hinterlands
#next 45-60 Azshara (A)

step
    .goto The Hinterlands,60.40,47.00,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Super Snapper FX: level 45, from Curgle Cranklehop in Tanaris
    *The Ancient Egg: level 47, from Yeh'kinya in Tanaris
    *To The Hinterlands: from Brohann Caskbelly in Stormwind City
    *Return to the Hinterlands: from Thadius Grimshade in Blasted Lands
    *The Newest Member of the Family: from Quentin in Thousand Needles
    +On my way
step
    .goto The Hinterlands,11.81,46.76
    >>Talk to |cRXP_FRIENDLY_Falstad Wildhammer|r
    .turnin -1449,1 >>Turn in To The Hinterlands if you have it
    .target Falstad Wildhammer
    .isOnQuest 1449
step
    .goto The Hinterlands,11.81,46.76
    >>Talk to |cRXP_FRIENDLY_Falstad Wildhammer|r
    .accept 1450 >>Accept Gryphon Master Talonaxe
    .target Falstad Wildhammer
    *Gryphon Master Talonaxe: needed for quests in The Temple of Atal'Hakkar
    *Only if you have done To The Hinterlands (1449, starts in Stormwind City)
    .isQuestTurnedIn 1449
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .accept 2988 >>Accept Witherbark Cages
    .target Gryphon Master Talonaxe
    *Witherbark Cages: needed for quests in Zul'Farrak
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .turnin 1450 >>Turn in Gryphon Master Talonaxe
    .target Gryphon Master Talonaxe
    .isOnQuest 1450
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .accept 1451 >>Accept Rhapsody Shindigger
    .target Gryphon Master Talonaxe
    *Rhapsody Shindigger: needed for quests in The Temple of Atal'Hakkar
    .isQuestTurnedIn 1450
step
    .goto The Hinterlands,14.83,44.57
    >>Talk to |cRXP_FRIENDLY_Fraggar Thundermantle|r
    .accept 2880 >>Accept Troll Necklace Bounty
    .target Fraggar Thundermantle
step
    .goto The Hinterlands,26.94,48.59
    >>Talk to |cRXP_FRIENDLY_Rhapsody Shindigger|r
    .turnin 1451 >>Turn in Rhapsody Shindigger
    .target Rhapsody Shindigger
    .isOnQuest 1451
step
    .goto The Hinterlands,26.94,48.59
    >>Talk to |cRXP_FRIENDLY_Rhapsody Shindigger|r
    .accept 1452 >>Accept Rhapsody's Kalimdor Kocktail
    .target Rhapsody Shindigger
    *Rhapsody's Kalimdor Kocktail: needed for quests in The Temple of Atal'Hakkar
    .isQuestTurnedIn 1451
step
    .goto The Hinterlands,31.99,57.31
    >>Go to |cRXP_PICK_Third Witherbark Cage|r and do what the quest asks (Witherbark Cages)
    .complete 2988,3
step
    .goto The Hinterlands,36.00,72.80
    >>Click |cRXP_PICK_Book|r
    .accept 81954 >>Accept Venomous Journeys
step
    .goto The Hinterlands,36.00,72.80
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Venomous Journeys|r (Venomous Journeys)
    *Venomous Journeys: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 81954,1
step
    .goto The Hinterlands,27.97,57.96
    >>Kill |cRXP_ENEMY_Witherbark Hideskinner|r, |cRXP_ENEMY_Witherbark Scalper|r or |cRXP_ENEMY_Witherbark Venomblood|r. Loot |cRXP_LOOT_Troll Tribal Necklace|r (Troll Necklace Bounty)
    .complete 2880,1
    .mob Witherbark Hideskinner
    .mob Witherbark Scalper
    .mob Witherbark Venomblood
step
    .goto The Hinterlands,23.28,58.81
    >>Go to |cRXP_PICK_First Witherbark Cage|r and do what the quest asks (Witherbark Cages)
    >>Go to |cRXP_PICK_Second Witherbark Cage|r and do what the quest asks (Witherbark Cages)
    .complete 2988,1
    .complete 2988,2
step
    .goto The Hinterlands,14.83,44.57
    >>Talk to |cRXP_FRIENDLY_Fraggar Thundermantle|r
    .turnin 2880 >>Turn in Troll Necklace Bounty
    .target Fraggar Thundermantle
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .turnin 2988 >>Turn in Witherbark Cages
    .target Gryphon Master Talonaxe
step
    .goto The Hinterlands,9.75,44.47,0
    >>|cRXP_WARN_The next quests are for level 44 and up. If you're lower, do another zone of your level first|r
    .xp 44
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .accept 2989 >>Accept The Altar of Zul
    .target Gryphon Master Talonaxe
    *The Altar of Zul: needed for quests in Zul'Farrak
step
    .goto The Hinterlands,14.40,42.60
    >>Talk to |cRXP_FRIENDLY_Farseer Maret Firetend|r
    .accept 86616 >>Accept Repurposed Totems (level 45)
    .target Farseer Maret Firetend
step
    .goto The Hinterlands,14.16,43.62
    >>Talk to |cRXP_FRIENDLY_Agnar Beastamer|r
    .turnin -3843,1 >>Turn in The Newest Member of the Family if you have it
    .target Agnar Beastamer
    .isOnQuest 3843
step
    .goto The Hinterlands,14.16,43.62
    >>Talk to |cRXP_FRIENDLY_Agnar Beastamer|r
    .accept 4297 >>Accept Food for Baby
    .target Agnar Beastamer
    *Only if you have done The Newest Member of the Family (3843, starts in Thousand Needles)
    .isQuestTurnedIn 3843
step
    .goto The Hinterlands,14.83,44.57
    >>Talk to |cRXP_FRIENDLY_Fraggar Thundermantle|r
    .accept 2877 >>Accept Skulk Rock Clean-up
    .target Fraggar Thundermantle
step
    .goto Feralas,57.79,57.94
    >>Kill |cRXP_ENEMY_Groddoc Ape|r. Loot |cRXP_LOOT_Groddoc Liver|r (Rhapsody's Kalimdor Kocktail)
    .complete 1452,3
    .mob Groddoc Ape
    .isOnQuest 1452
step
    .goto Feralas,69.78,60.97
    >>Kill |cRXP_ENEMY_Grizzled Ironfur Bear|r. Loot |cRXP_LOOT_Ironfur Liver|r (Rhapsody's Kalimdor Kocktail)
    .complete 1452,2
    .mob Grizzled Ironfur Bear
    .isOnQuest 1452
step
    .goto Tanaris,44.38,40.05
    >>Kill |cRXP_ENEMY_Fire Roc|r. Loot |cRXP_LOOT_Roc Gizzard|r (Rhapsody's Kalimdor Kocktail)
    .complete 1452,1
    .mob Fire Roc
    .isOnQuest 1452
step
    .goto The Hinterlands,59.64,50.77
    >>Kill |cRXP_ENEMY_Silvermane Stalker|r. Loot |cRXP_LOOT_Silvermane Stalker Flank|r (Food for Baby)
    .complete 4297,1
    .mob Silvermane Stalker
    .isOnQuest 4297
step
    .goto The Hinterlands,60.40,47.00
    >>Kill |cRXP_ENEMY_Savage Owlbeast|r, |cRXP_ENEMY_Razorbeak Skylord|r or |cRXP_ENEMY_Jade Ooze|r until you get |cRXP_LOOT_OOX-09/HL Distress Beacon|r, then use it to start the quest
    .mob Savage Owlbeast
    .mob Razorbeak Skylord
    .mob Jade Ooze
    .collect 8704,1,485
    .use 8704
    .accept 485 >>Accept Find OOX-09/HL!
step
    .goto The Hinterlands,57.83,42.72
    >>Kill |cRXP_ENEMY_Jade Ooze|r (Skulk Rock Clean-up)
    >>Kill |cRXP_ENEMY_Green Sludge|r (Skulk Rock Clean-up)
    .complete 2877,2
    .complete 2877,1
    .mob Jade Ooze
    .mob Green Sludge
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
    .goto The Hinterlands,80.40,58.23
    >>Use |cRXP_LOOT_Super Snapper FX|r on |cRXP_ENEMY_Gammerita|r (elite, bring help) to get |cRXP_LOOT_Snapshot of Gammerita|r (The Super Snapper FX)
    *The Super Snapper FX: keep it, you turn it in when you go to Daryn Lightwind in Teldrassil
    .complete 2944,1
    .use 9328
    .target Gammerita
    .isOnQuest 2944
step
    .goto The Hinterlands,57.58,86.79
    >>Open |cRXP_PICK_Ancient Egg|r. Loot |cRXP_LOOT_Ancient Egg|r (The Ancient Egg)
    *The Ancient Egg: keep it, you turn it in when you go to Yeh'kinya in Tanaris
    .complete 4787,1
    .isOnQuest 4787
step
    .goto The Hinterlands,48.98,68.66
    >>Search the Altar of Zul (The Altar of Zul)
    .complete 2989,1
step
    .goto The Hinterlands,47.58,65.41
    >>Open |cRXP_PICK_Vilebranch Totem|r. Loot |cRXP_LOOT_Vilebranch Totem|r (Repurposed Totems)
    .complete 86616,1
step
    .goto The Hinterlands,26.94,48.59
    >>Talk to |cRXP_FRIENDLY_Rhapsody Shindigger|r
    .turnin 1452 >>Turn in Rhapsody's Kalimdor Kocktail
    .target Rhapsody Shindigger
    .isOnQuest 1452
step
    .goto The Hinterlands,26.94,48.59
    >>Talk to |cRXP_FRIENDLY_Rhapsody Shindigger|r
    .accept 1469 >>Accept Rhapsody's Tale
    .target Rhapsody Shindigger
    *Rhapsody's Tale: keep it, you turn it in when you go to Brohann Caskbelly in Stormwind City
    *Rhapsody's Tale: needed for quests in The Temple of Atal'Hakkar
    .isQuestTurnedIn 1452
step
    .goto The Hinterlands,14.83,44.57
    >>Talk to |cRXP_FRIENDLY_Fraggar Thundermantle|r
    .turnin 2877 >>Turn in Skulk Rock Clean-up
    .target Fraggar Thundermantle
step
    .goto The Hinterlands,14.16,43.62
    >>Talk to |cRXP_FRIENDLY_Agnar Beastamer|r
    .turnin 4297 >>Turn in Food for Baby
    .target Agnar Beastamer
    .isOnQuest 4297
step
    .goto The Hinterlands,14.16,43.62
    >>Talk to |cRXP_FRIENDLY_Agnar Beastamer|r
    .accept 4298 >>Accept Becoming a Parent
    .target Agnar Beastamer
    .isQuestTurnedIn 4297
step
    .goto The Hinterlands,14.16,43.62
    >>Talk to |cRXP_FRIENDLY_Agnar Beastamer|r
    .turnin 4298 >>Turn in Becoming a Parent
    .target Agnar Beastamer
    .isOnQuest 4298
step
    .goto The Hinterlands,14.40,42.60
    >>Talk to |cRXP_FRIENDLY_Farseer Maret Firetend|r
    .turnin 86616 >>Turn in Repurposed Totems
    .target Farseer Maret Firetend
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .turnin 2989 >>Turn in The Altar of Zul
    .accept 2990 >>Accept Thadius Grimshade
    .target Gryphon Master Talonaxe
    *Thadius Grimshade: keep it, you turn it in when you go to Thadius Grimshade in Blasted Lands
    *Thadius Grimshade: needed for quests in Zul'Farrak
step
    .goto The Hinterlands,9.75,44.47,0
    >>|cRXP_WARN_The next quests are for level 48 and up. If you're lower, do another zone of your level first|r
    .xp 48
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .turnin -2993,1 >>Turn in Return to the Hinterlands if you have it
    .accept 86620 >>Accept Fledgling Rescue
    .target Gryphon Master Talonaxe
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .accept 2994 >>Accept Saving Sharpbeak
    .target Gryphon Master Talonaxe
    *Only if you have done Return to the Hinterlands (2993, starts in Blasted Lands)
    .isQuestTurnedIn 2993
step
    .goto The Hinterlands,11.84,46.70
    >>Talk to |cRXP_FRIENDLY_Tove Redstone|r
    .accept 86615 >>Accept Treaty Obligations
    .target Tove Redstone
step
    .goto The Hinterlands,13.52,42.60
    >>Open |cRXP_PICK_Diplomatic Satchel|r. Loot |cRXP_LOOT_Diplomatic Satchel|r (Treaty Obligations)
    .complete 86615,1
step
    .goto The Hinterlands,53.38,67.11
    >>Go to |cRXP_PICK_Sharpbeak's Cage|r and do what the quest asks (Saving Sharpbeak)
    .complete 2994,1
    .isOnQuest 2994
step
    .goto The Hinterlands,33.75,75.21
    >>Talk to |cRXP_FRIENDLY_Atal'ai Exile|r
    .accept 1446 >>Accept Jammal'an the Prophet
    .target Atal'ai Exile
    *Jammal'an the Prophet: done inside The Temple of Atal'Hakkar. Pick it up now, finish it with a group
step
    .goto The Hinterlands,16.96,51.23
    >>Open |cRXP_PICK_Lost Gryphon Egg|r. Loot |cRXP_LOOT_Lost Gryphon Egg|r (Fledgling Rescue)
    .complete 86620,1
step
    .goto The Hinterlands,11.84,46.70
    >>Talk to |cRXP_FRIENDLY_Tove Redstone|r
    .turnin 86615 >>Turn in Treaty Obligations
    .target Tove Redstone
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .turnin 86620 >>Turn in Fledgling Rescue
    .target Gryphon Master Talonaxe
step
    .goto The Hinterlands,9.75,44.47
    >>Talk to |cRXP_FRIENDLY_Gryphon Master Talonaxe|r
    .turnin 2994 >>Turn in Saving Sharpbeak
    .target Gryphon Master Talonaxe
    .isOnQuest 2994
]])

-- Source: guides/alliance/zones/43_58_Searing_Gorge.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-50
<< Alliance
#name 43-58 Searing Gorge (A)
#displayname 43-58 Searing Gorge
#next 49-60 Burning Steppes (A)

step
    .goto Searing Gorge,73.52,82.31,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Dwarven Justice: from Curator Thorius in Ironforge
    +On my way
step
    .goto Searing Gorge,37.80,49.30
    >>Click |cRXP_PICK_Book|r
    .accept 81955 >>Accept A Mind of Metal
step
    .goto Searing Gorge,37.80,49.30
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_A Mind of Metal|r (A Mind of Metal)
    *A Mind of Metal: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 81955,1
step
    .goto Searing Gorge,40.01,48.33
    >>Kill |cRXP_ENEMY_Dark Iron Slaver|r, |cRXP_ENEMY_Dark Iron Taskmaster|r or |cRXP_ENEMY_Dark Iron Steamsmith|r until you get |cRXP_LOOT_Grimesilt Outhouse Key|r, then use it to start the quest
    .mob Dark Iron Slaver
    .mob Dark Iron Taskmaster
    .mob Dark Iron Steamsmith
    .collect 11818,1,4451
    .use 11818
    .accept 4451 >>Accept The Key to Freedom
step
    .goto Searing Gorge,65.59,62.17
    >>Click |cRXP_PICK_Wooden Outhouse|r
    .accept 4449 >>Accept Caught!
step
    .goto Searing Gorge,63.14,61.34,0
    >>Bring |cRXP_LOOT_Silk Cloth|r: from the auction house, a vendor or a profession (Caught!)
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
    .accept 4450 >>Accept Ledger from Tanaris
step
    .goto Searing Gorge,65.50,62.19
    >>Open |cRXP_PICK_Goodsteel Ledger|r. Loot |cRXP_LOOT_Goodsteel Ledger|r (Ledger from Tanaris)
    .complete 4450,1
step
    .goto Searing Gorge,62.43,71.03
    >>Kill |cRXP_ENEMY_Glassweb Spider|r. Loot |cRXP_LOOT_Solid Crystal Leg Shaft|r (Ledger from Tanaris)
    *Ledger from Tanaris: keep it, you turn it in when you go to Krinkle Goodsteel in Tanaris
    .complete 4450,2
    .mob Glassweb Spider
step
    .goto Searing Gorge,73.52,82.31,0
    >>|cRXP_WARN_The next quests are for level 45 and up. If you're lower, do another zone of your level first|r
    .xp 45
step
    .goto Searing Gorge,73.52,82.31
    >>Kill |cRXP_ENEMY_Margol the Rager|r until you get |cRXP_LOOT_Margol's Horn|r, then use it to start the quest
    .mob Margol the Rager
    .collect 10000,1,3181
    .use 10000
    .accept 3181 >>Accept The Horn of the Beast
    *The Horn of the Beast: keep it, you turn it in when you go to Mountaineer Pebblebitty in Loch Modan
step
    .goto Searing Gorge,63.92,60.99
    >>Talk to |cRXP_FRIENDLY_Dorius Stonetender|r
    .accept 3367 >>Accept Suntara Stones
    .target Dorius Stonetender
step
    .goto Searing Gorge,74.47,19.44
    >>Dorius Escort (Suntara Stones)
    .complete 3367,1
step
    .goto Searing Gorge,74.45,19.29
    >>Click |cRXP_PICK_Singed Letter|r
    .turnin 3367 >>Turn in Suntara Stones
    .accept 3368 >>Accept Suntara Stones
    *Suntara Stones: keep it, you turn it in when you go to Curator Thorius in Ironforge
step
    .goto Searing Gorge,37.65,26.47
    >>Click |cRXP_PICK_Wanted/Missing/Lost & Found|r
    .accept 7701 >>Accept WANTED: Overseer Maltorius
    .accept 7728 >>Accept STOLEN: Smithing Tuyere and Lookout's Spyglass
    .accept 7729 >>Accept JOB OPPORTUNITY: Culling the Competition
step
    .goto Searing Gorge,38.58,27.81
    >>Talk to |cRXP_FRIENDLY_Hansel Heavyhands|r
    .accept 7723 >>Accept Curse These Fat Fingers
    .accept 7724 >>Accept Fiery Menace!
    .accept 7727 >>Accept Incendosaurs? Whateverosaur is More Like It
    .target Hansel Heavyhands
step
    .goto Searing Gorge,38.80,28.51
    >>Talk to |cRXP_FRIENDLY_Master Smith Burninate|r
    .accept 7722 >>Accept What the Flux?
    .target Master Smith Burninate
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
    .goto Searing Gorge,43.26,44.02
    >>Kill |cRXP_ENEMY_Heavy War Golem|r (Curse These Fat Fingers)
    .complete 7723,1
    .mob Heavy War Golem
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
    .goto Searing Gorge,48.46,26.48
    >>Kill |cRXP_ENEMY_Incendosaur|r (Incendosaurs? Whateverosaur is More Like It)
    .complete 7727,1
    .mob Incendosaur
step
    .goto Searing Gorge,40.77,35.89
    >>Kill |cRXP_ENEMY_Overseer Maltorius|r (elite, bring help). Loot |cRXP_LOOT_Head of Overseer Maltorius|r (WANTED: Overseer Maltorius)
    >>Open |cRXP_PICK_Secret Plans: Fiery Flux|r. Loot |cRXP_LOOT_Secret Plans: Fiery Flux|r (What the Flux?)
    .complete 7701,1
    .complete 7722,1
    .mob Overseer Maltorius
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin 3442 >>Turn in The Flawless Flame
    .accept 3443 >>Accept Forging the Shaft
    .target Velarok Windblade
    *Forging the Shaft: needed for quests in Blackrock Depths
step
    .goto Searing Gorge,40.01,48.33
    >>Kill |cRXP_ENEMY_Slave Worker|r, |cRXP_ENEMY_Dark Iron Slaver|r or |cRXP_ENEMY_Dark Iron Taskmaster|r. Loot |cRXP_LOOT_Thorium Plated Dagger|r (Forging the Shaft)
    >>Kill |cRXP_ENEMY_Dark Iron Steamsmith|r. Loot |cRXP_LOOT_Smithing Tuyere|r (STOLEN: Smithing Tuyere and Lookout's Spyglass)
    >>Kill |cRXP_ENEMY_Dark Iron Taskmaster|r (JOB OPPORTUNITY: Culling the Competition)
    >>Kill |cRXP_ENEMY_Dark Iron Slaver|r (JOB OPPORTUNITY: Culling the Competition)
    .complete 3443,1
    .complete 7728,1
    .complete 7729,1
    .complete 7729,2
    .mob Slave Worker
    .mob Dark Iron Slaver
    .mob Dark Iron Taskmaster
    .mob Dark Iron Steamsmith
step
    .goto Searing Gorge,32.63,55.52
    >>Kill |cRXP_ENEMY_Dark Iron Lookout|r. Loot |cRXP_LOOT_Lookout's Spyglass|r (STOLEN: Smithing Tuyere and Lookout's Spyglass)
    .complete 7728,2
    .mob Dark Iron Lookout
step
    .goto Searing Gorge,28.15,44.76
    >>Kill |cRXP_ENEMY_Searing Lava Spider|r (Fiery Menace!)
    .complete 7724,1
    .mob Searing Lava Spider
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .turnin 3443 >>Turn in Forging the Shaft
    .accept 3452 >>Accept The Flame's Casing
    .target Velarok Windblade
    *The Flame's Casing: needed for quests in Blackrock Depths
step
    .goto Searing Gorge,38.80,28.51
    >>Talk to |cRXP_FRIENDLY_Master Smith Burninate|r
    .turnin 7722 >>Turn in What the Flux?
    .target Master Smith Burninate
step
    .goto Searing Gorge,38.97,27.51
    >>Talk to |cRXP_FRIENDLY_Taskmaster Scrange|r
    .turnin 7729 >>Turn in JOB OPPORTUNITY: Culling the Competition
    .turnin 7728 >>Turn in STOLEN: Smithing Tuyere and Lookout's Spyglass
    .target Taskmaster Scrange
step
    .goto Searing Gorge,38.58,27.81
    >>Talk to |cRXP_FRIENDLY_Hansel Heavyhands|r
    .turnin 7727 >>Turn in Incendosaurs? Whateverosaur is More Like It
    .turnin 7723 >>Turn in Curse These Fat Fingers
    .turnin 7724 >>Turn in Fiery Menace!
    .target Hansel Heavyhands
step
    .goto Searing Gorge,37.74,26.56
    >>Talk to |cRXP_FRIENDLY_Lookout Captain Lolo Longstriker|r
    .turnin 7701 >>Turn in WANTED: Overseer Maltorius
    .target Lookout Captain Lolo Longstriker
step
    .goto Searing Gorge,29.57,26.29
    >>Talk to |cRXP_FRIENDLY_Zamael Lunthistle|r
    .accept 3377 >>Accept Prayer to Elune
    .target Zamael Lunthistle
step
    .goto Searing Gorge,29.57,26.29
    >>Talk to |cRXP_FRIENDLY_Zamael Lunthistle|r again (Prayer to Elune)
    .complete 3377,1
    .target Zamael Lunthistle
step
    .goto Searing Gorge,29.57,26.29
    >>Talk to |cRXP_FRIENDLY_Zamael Lunthistle|r
    .turnin 3377 >>Turn in Prayer to Elune
    .accept 3378 >>Accept Prayer to Elune
    .target Zamael Lunthistle
step
    .goto Searing Gorge,26.08,26.13
    >>Kill |cRXP_ENEMY_Twilight Fire Guard|r, |cRXP_ENEMY_Twilight Geomancer|r or |cRXP_ENEMY_Twilight Dark Shaman|r (elite, bring help). Loot |cRXP_LOOT_Prayer to Elune|r (Prayer to Elune)
    >>Kill |cRXP_ENEMY_Twilight Fire Guard|r, |cRXP_ENEMY_Twilight Geomancer|r or |cRXP_ENEMY_Twilight Dark Shaman|r (elite, bring help). Loot |cRXP_LOOT_Symbol of Ragnaros|r (The Flame's Casing)
    *Prayer to Elune: keep it, you turn it in when you go to Astarii Starseeker in Darnassus
    .complete 3378,1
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
    *The Torch of Retribution: needed for quests in Blackrock Depths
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
    *The Torch of Retribution: needed for quests in Blackrock Depths
step
    .goto Searing Gorge,39.06,39.07
    >>Click |cRXP_PICK_Torch of Retribution|r
    .turnin 3454 >>Turn in The Torch of Retribution
step
    .goto Searing Gorge,39.06,38.99
    >>Talk to |cRXP_FRIENDLY_Velarok Windblade|r
    .accept 3462 >>Accept Squire Maltrake
    .target Velarok Windblade
    *Squire Maltrake: needed for quests in Blackrock Depths
step
    .goto Searing Gorge,39.17,39.00
    >>Talk to |cRXP_FRIENDLY_Squire Maltrake|r
    .turnin 3462 >>Turn in Squire Maltrake
    .target Squire Maltrake
step
    .goto Searing Gorge,39.17,39.00,0
    >>|cRXP_WARN_The next quests are for level 49 and up. If you're lower, do another zone of your level first|r
    .xp 49
step
    .goto Searing Gorge,39.17,39.00
    >>Talk to |cRXP_FRIENDLY_Squire Maltrake|r
    .accept 3463 >>Accept Set Them Ablaze!
    .target Squire Maltrake
    *Set Them Ablaze!: needed for quests in Blackrock Depths
step
    .goto Searing Gorge,41.14,25.56
    >>Talk to |cRXP_FRIENDLY_Dying Archaeologist|r
    .turnin -3371,1 >>Turn in Dwarven Justice if you have it
    .target Dying Archaeologist
    .isOnQuest 3371
step
    .goto Searing Gorge,41.14,25.56
    >>Talk to |cRXP_FRIENDLY_Dying Archaeologist|r
    .accept 3372 >>Accept Release Them
    .target Dying Archaeologist
    *Only if you have done Dwarven Justice (3371, starts in Ironforge)
    .isQuestTurnedIn 3371
step
    .goto Searing Gorge,29.14,25.87
    >>Open |cRXP_PICK_Twilight Artifact|r. Loot |cRXP_LOOT_Mysterious Artifact|r (Release Them)
    .complete 3372,1
    .isOnQuest 3372
step
    .goto Searing Gorge,14.55,36.39
    >>Click |cRXP_PICK_Weathered Etching|r
    .accept 81900 >>Accept The Burning Beast
    *The Burning Beast: keep it, you turn it in when you go to Bloodmage Lynnore in Blasted Lands
step
    .goto Searing Gorge,34.80,85.30
    >>|cRXP_WARN_Enter Blackrock Depths with a group|r
    >>Kill |cRXP_ENEMY_Anvilrage Overseer|r, |cRXP_ENEMY_Anvilrage Warden|r or |cRXP_ENEMY_Anvilrage Guardsman|r until you get |cRXP_LOOT_A Crumpled Up Note|r, then use it to start the quest
    .mob Anvilrage Overseer
    .mob Anvilrage Warden
    .mob Anvilrage Guardsman
    .collect 11446,1,4264
    .use 11446
    .accept 4264 >>Accept A Crumpled Up Note (level 50)
    *A Crumpled Up Note: keep it, you turn it in when you go to Marshal Windsor in Blackrock Depths
    *A Crumpled Up Note: needed for quests in Blackrock Depths, Blackrock Spire
    *Only if you have done Abandoned Hope (4242)
    .isQuestTurnedIn 4242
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
    *Trinkets...: needed for quests in Blackrock Depths
step
    .goto Searing Gorge,41.25,25.41
    >>Click |cRXP_PICK_Altar of Suntara|r
    .turnin 3372 >>Turn in Release Them
    .isOnQuest 3372
step
    .goto Searing Gorge,41.14,25.56
    >>Talk to |cRXP_FRIENDLY_Dying Archaeologist|r
    .accept 3566 >>Accept Rise, Obsidion!
    .target Dying Archaeologist
    .isQuestTurnedIn 3372
step
    .goto Searing Gorge,41.32,25.53
    >>Kill |cRXP_ENEMY_Lathoric the Black|r (elite, bring help). Loot |cRXP_LOOT_Head of Lathoric the Black|r (Rise, Obsidion!)
    >>Kill |cRXP_ENEMY_Obsidion|r (elite, bring help). Loot |cRXP_LOOT_Heart of Obsidion|r (Rise, Obsidion!)
    *Rise, Obsidion!: keep it, you turn it in when you go to Curator Thorius in Ironforge
    .complete 3566,1
    .complete 3566,2
    .mob Lathoric the Black
    .mob Obsidion
    .isOnQuest 3566
]])

-- Source: guides/alliance/zones/44_60_Blasted_Lands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-50
<< Alliance
#name 44-60 Blasted Lands (A)
#displayname 44-60 Blasted Lands
#next 54-60 Mount Hyjal (A)

step
    .goto Blasted Lands,50.55,14.20,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Stones That Bind Us: level 54, from Fallen Hero of the Horde in Swamp of Sorrows
    *Uniting the Shattered Amulet: level 57, from Fallen Hero of the Horde in Swamp of Sorrows
    *Thadius Grimshade: from Gryphon Master Talonaxe in The Hinterlands
    *The Burning Beast: from Weathered Etching in Searing Gorge
    *The Orphan: from Orphan Matron Aria in Alterac Mountains
    *The Found One: from Magtoor in Swamp of Sorrows
    *Kirith: from Fallen Hero of the Horde in Swamp of Sorrows
    +On my way
step
    .goto Blasted Lands,55.40,32.20
    >>Click |cRXP_PICK_Book|r
    .accept 81956 >>Accept Conjurer's Codex
step
    .goto Blasted Lands,55.40,32.20
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Conjurer's Codex|r (Conjurer's Codex)
    *Conjurer's Codex: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 81956,1
step
    .goto Blasted Lands,66.90,19.47
    >>Talk to |cRXP_FRIENDLY_Thadius Grimshade|r
    .turnin -2990,1 >>Turn in Thadius Grimshade if you have it
    .target Thadius Grimshade
    .isOnQuest 2990
step
    .goto Blasted Lands,66.90,19.47
    >>Talk to |cRXP_FRIENDLY_Thadius Grimshade|r
    .accept 2991 >>Accept Nekrum's Medallion
    .target Thadius Grimshade
    *Nekrum's Medallion: done inside Zul'Farrak. Pick it up now, finish it with a group
    *Only if you have done Thadius Grimshade (2990, starts in The Hinterlands)
    .isQuestTurnedIn 2990
step
    .goto Blasted Lands,66.90,19.47
    >>Talk to |cRXP_FRIENDLY_Thadius Grimshade|r
    .accept 2992 >>Accept The Divination
    .target Thadius Grimshade
    .isQuestTurnedIn 2991
step
    .goto Blasted Lands,66.90,19.47
    >>Talk to |cRXP_FRIENDLY_Thadius Grimshade|r again (The Divination)
    .complete 2992,1
    .target Thadius Grimshade
    .isOnQuest 2992
step
    .goto Blasted Lands,66.90,19.47
    >>Talk to |cRXP_FRIENDLY_Thadius Grimshade|r
    .turnin 2992 >>Turn in The Divination
    .target Thadius Grimshade
    .isOnQuest 2992
step
    .goto Blasted Lands,66.90,19.47
    >>Talk to |cRXP_FRIENDLY_Thadius Grimshade|r
    .accept 2993 >>Accept Return to the Hinterlands
    .target Thadius Grimshade
    *Return to the Hinterlands: keep it, you turn it in when you go to Gryphon Master Talonaxe in The Hinterlands
    .isQuestTurnedIn 2992
step
    .goto Blasted Lands,63.51,17.01,0
    >>|cRXP_WARN_The next quests are for level 47 and up. If you're lower, do another zone of your level first|r
    .xp 47
step
    .goto Blasted Lands,63.51,17.01
    >>Talk to |cRXP_FRIENDLY_Bernie Heisten|r
    .accept 87295 >>Accept Deflective Surface
    .target Bernie Heisten
step
    .goto Blasted Lands,50.64,14.30
    >>Talk to |cRXP_FRIENDLY_Bloodmage Lynnore|r
    .accept 2601 >>Accept The Basilisk's Bite
    .accept 2603 >>Accept Vulture's Vigor
    .target Bloodmage Lynnore
step
    .goto Blasted Lands,50.55,14.20
    >>Talk to |cRXP_FRIENDLY_Bloodmage Drazial|r
    .accept 2583 >>Accept A Boar's Vitality
    .accept 2581 >>Accept Snickerfang Jowls
    .accept 2585 >>Accept The Decisive Striker
    .target Bloodmage Drazial
step
    .goto Blasted Lands,46.80,19.40
    >>Kill |cRXP_ENEMY_Black Slayer|r. Loot |cRXP_LOOT_Vulture Gizzard|r (The Decisive Striker, The Basilisk's Bite, Vulture's Vigor)
    >>Kill |cRXP_ENEMY_Scorpok Stinger|r. Loot |cRXP_LOOT_Scorpok Pincer|r (A Boar's Vitality, Snickerfang Jowls)
    .complete 2585,2
    .complete 2601,2
    .complete 2603,1
    .complete 2583,2
    .complete 2581,3
    .mob Black Slayer
    .mob Scorpok Stinger
step
    .goto Blasted Lands,46.60,20.60
    >>Kill |cRXP_ENEMY_Scorpok Stinger|r. Loot |cRXP_LOOT_Scorpok Pincer|r (The Decisive Striker)
    >>Kill |cRXP_ENEMY_Deatheye|r. Loot |cRXP_LOOT_Basilisk Brain|r (The Basilisk's Bite, A Boar's Vitality)
    .complete 2585,1
    .complete 2601,1
    .complete 2583,3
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
    .goto Blasted Lands,61.14,30.38
    >>Kill |cRXP_ENEMY_Redstone Basilisk|r or |cRXP_ENEMY_Redstone Crystalhide|r. Loot |cRXP_LOOT_Redstone Basilisk Scale|r (Deflective Surface)
    .complete 87295,1
    .mob Redstone Basilisk
    .mob Redstone Crystalhide
step
    .goto Blasted Lands,63.51,17.01
    >>Talk to |cRXP_FRIENDLY_Bernie Heisten|r
    .turnin 87295 >>Turn in Deflective Surface
    .target Bernie Heisten
step
    .goto Blasted Lands,50.55,14.20
    >>Talk to |cRXP_FRIENDLY_Bloodmage Drazial|r
    .turnin 2581 >>Turn in Snickerfang Jowls
    .turnin 2583 >>Turn in A Boar's Vitality
    .turnin 2585 >>Turn in The Decisive Striker
    .target Bloodmage Drazial
step
    .goto Blasted Lands,50.64,14.30
    >>Talk to |cRXP_FRIENDLY_Bloodmage Lynnore|r
    .turnin 2601 >>Turn in The Basilisk's Bite
    .turnin 2603 >>Turn in Vulture's Vigor
    .target Bloodmage Lynnore
step
    .goto Blasted Lands,50.64,14.30,0
    >>|cRXP_WARN_The next quests are for level 51 and up. If you're lower, do another zone of your level first|r
    .xp 51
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
    .goto Blasted Lands,63.63,20.63
    >>Talk to |cRXP_FRIENDLY_Enohar Thunderbrew|r
    .accept 4128 >>Accept Ragnar Thunderbrew
    .target Enohar Thunderbrew
    *Ragnar Thunderbrew: keep it, you turn it in when you go to Ragnar Thunderbrew in Dun Morogh
    *Ragnar Thunderbrew: a quest of Blackrock Depths, done there or close by
step
    .goto Blasted Lands,66.07,19.40
    >>Talk to |cRXP_FRIENDLY_Lieutenant Connar|r
    .turnin -96797,1 >>Turn in The Orphan if you have it
    .target Lieutenant Connar
    .isOnQuest 96797
step
    .goto Blasted Lands,66.07,19.40
    >>Talk to |cRXP_FRIENDLY_Lieutenant Connar|r
    .accept 96798 >>Accept Into the Darkness
    .target Lieutenant Connar
    *Only if you have done The Orphan (96797, starts in Alterac Mountains)
    .isQuestTurnedIn 96797
step
    .goto Blasted Lands,67.57,19.29
    >>Talk to |cRXP_FRIENDLY_Ambassador Ardalan|r
    .accept 2783 >>Accept Petty Squabbles
    .target Ambassador Ardalan
    *Petty Squabbles: keep it, you turn it in when you go to Fallen Hero of the Horde in Swamp of Sorrows
step
    .goto Blasted Lands,66.73,31.67
    >>Talk to |cRXP_FRIENDLY_Sergeant Danneth|r
    .turnin 96798 >>Turn in Into the Darkness
    .target Sergeant Danneth
    .isOnQuest 96798
step
    .goto Blasted Lands,66.73,31.67
    >>Talk to |cRXP_FRIENDLY_Sergeant Danneth|r
    .accept 96811 >>Accept Escaping the Shadows
    .target Sergeant Danneth
    .isQuestTurnedIn 96798
step
    .goto Blasted Lands,66.02,31.69
    >>Kill |cRXP_ENEMY_Shadowsworn Cultist|r, |cRXP_ENEMY_Shadowsworn Thug|r or |cRXP_ENEMY_Shadowsworn Adept|r. Loot |cRXP_LOOT_Infernal Chain Link|r (Chains That Bind)
    .complete 81917,1
    .mob Shadowsworn Cultist
    .mob Shadowsworn Thug
    .mob Shadowsworn Adept
    .isOnQuest 81917
step
    .goto Blasted Lands,66.07,19.40
    >>Talk to |cRXP_FRIENDLY_Lieutenant Connar|r
    .turnin 96811 >>Turn in Escaping the Shadows
    .target Lieutenant Connar
    .isOnQuest 96811
step
    .goto Blasted Lands,66.07,19.40
    >>Talk to |cRXP_FRIENDLY_Lieutenant Connar|r
    .accept 96799 >>Accept A Heavy Responsibility
    .target Lieutenant Connar
    .isQuestTurnedIn 96811
step
    .goto Blasted Lands,65.23,15.33
    >>Talk to |cRXP_FRIENDLY_Sergeant Danneth|r
    .turnin 96799 >>Turn in A Heavy Responsibility
    .target Sergeant Danneth
    .isOnQuest 96799
step
    .goto Blasted Lands,65.23,15.33
    >>Talk to |cRXP_FRIENDLY_Sergeant Danneth|r
    .accept 96812 >>Accept Thicker Than Water
    .target Sergeant Danneth
    *Thicker Than Water: keep it, you turn it in when you go to Orphan Matron Aria in Alterac Mountains
    .isQuestTurnedIn 96799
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
    .goto Blasted Lands,46.85,34.87
    >>Kill |cRXP_ENEMY_Calefactus the Unleashed|r (elite, bring help). Loot |cRXP_LOOT_Fel Lifeblood|r (Brought to Heel)
    .complete 81919,1
    .mob Calefactus the Unleashed
    .isOnQuest 81919
step
    .goto Blasted Lands,46.67,20.94
    >>Kill |cRXP_ENEMY_Scorpok Stinger|r, |cRXP_ENEMY_Black Slayer|r or |cRXP_ENEMY_Deatheye|r. Loot |cRXP_LOOT_Imperfect Draenethyst Fragment|r (Everything Counts In Large Amounts)
    .complete 3501,1
    .mob Scorpok Stinger
    .mob Black Slayer
    .mob Deatheye
step
    .goto Blasted Lands,46.67,20.94
    >>Kill |cRXP_ENEMY_Scorpok Stinger|r, |cRXP_ENEMY_Black Slayer|r or |cRXP_ENEMY_Deatheye|r. Loot |cRXP_LOOT_Flawless Draenethyst Sphere|r (To Serve Kum'isha)
    .complete 93685,1
    .mob Scorpok Stinger
    .mob Black Slayer
    .mob Deatheye
    .isOnQuest 93685
step
    .goto Blasted Lands,43.38,10.64
    >>Go to |cRXP_PICK_Servant of Grol|r and do what the quest asks (The Stones That Bind Us)
    .complete 2681,2
    .target Servant of Grol
    .isOnQuest 2681
step
    .goto Blasted Lands,50.64,14.30
    >>Talk to |cRXP_FRIENDLY_Bloodmage Lynnore|r
    .turnin 81919 >>Turn in Brought to Heel
    .target Bloodmage Lynnore
    .isOnQuest 81919
step
    .goto Blasted Lands,51.98,35.65
    >>Talk to |cRXP_FRIENDLY_Kum'isha the Collector|r
    .turnin 93685 >>Turn in To Serve Kum'isha
    .target Kum'isha the Collector
    .isOnQuest 93685
step
    .goto Blasted Lands,51.98,35.65
    >>Talk to |cRXP_FRIENDLY_Kum'isha the Collector|r
    .turnin 3501 >>Turn in Everything Counts In Large Amounts
    .target Kum'isha the Collector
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
    .goto Blasted Lands,63.33,40.83
    >>Go to |cRXP_PICK_Servant of Allistarj|r and do what the quest asks (The Stones That Bind Us)
    .complete 2681,3
    .target Servant of Allistarj
    .isOnQuest 2681
step
    .goto Blasted Lands,54.09,52.49
    >>Go to |cRXP_PICK_Servant of Razelikh|r and do what the quest asks (The Stones That Bind Us)
    .complete 2681,1
    .target Servant of Razelikh
    .isOnQuest 2681
step
    .goto Blasted Lands,40.99,40.09
    >>Go to |cRXP_PICK_Servant of Sevine|r and do what the quest asks (The Stones That Bind Us)
    *The Stones That Bind Us: keep it, you turn it in when you go to Fallen Hero of the Horde in Swamp of Sorrows
    .complete 2681,4
    .target Servant of Sevine
    .isOnQuest 2681
step
    .goto Blasted Lands,40.75,29.97,0
    >>|cRXP_WARN_The next quests are for level 55 and up. If you're lower, do another zone of your level first|r
    .xp 55
step
    .goto Blasted Lands,40.75,29.97
    >>Kill |cRXP_ENEMY_Lady Sevine|r (elite, bring help). Loot |cRXP_LOOT_Amulet of Sevine|r (Uniting the Shattered Amulet)
    .complete 3627,3
    .mob Lady Sevine
    .isOnQuest 3627
step
    .goto Blasted Lands,42.57,13.01
    >>Kill |cRXP_ENEMY_Grol the Destroyer|r (elite, bring help). Loot |cRXP_LOOT_Amulet of Grol|r (Uniting the Shattered Amulet)
    .complete 3627,2
    .mob Grol the Destroyer
    .isOnQuest 3627
step
    .goto Blasted Lands,66.69,29.24
    >>Kill |cRXP_ENEMY_Archmage Allistarj|r (elite, bring help). Loot |cRXP_LOOT_Amulet of Allistarj|r (Uniting the Shattered Amulet)
    .complete 3627,1
    .mob Archmage Allistarj
    .isOnQuest 3627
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
    .goto Blasted Lands,67.57,19.29
    >>Talk to |cRXP_FRIENDLY_Ambassador Ardalan|r
    .accept 91882 >>Accept The Grand Alliance
    .target Ambassador Ardalan
    *The Grand Alliance: keep it, you turn it in when you go to Sefira Everbright in Mount Hyjal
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
    .goto Blasted Lands,47.64,29.83
    >>Kill |cRXP_ENEMY_Razelikh the Defiler|r (elite, bring help). Loot |cRXP_LOOT_Severed Horn of the Defiler|r (You Are Rakh'likh, Demon)
    *You Are Rakh'likh, Demon: keep it, you turn it in when you go to Fallen Hero of the Horde in Swamp of Sorrows
    .complete 3628,1
    .mob Razelikh the Defiler
    .isOnQuest 3628
]])

-- Source: guides/alliance/zones/45_60_Azshara.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-50
<< Alliance
#name 45-60 Azshara (A)
#displayname 45-60 Azshara
#next 51-60 Winterspring (A)

step
    .goto Azshara,60.82,66.35,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Arcane Runes: level 49, from Tymor in Ironforge
    *A Taste of Home: level 49, from Arille Azuregaze in Alterac Mountains
    *Blackmaw Counter-Offensive: level 52, from Gorn One Eye in Felwood
    *The Demon Hunter: level 57, from Fallen Hero of the Horde in Swamp of Sorrows
    +On my way
step
    .goto Azshara,20.70,62.00
    >>Click |cRXP_PICK_Book|r
    .accept 81952 >>Accept Everyday Etiquette
step
    .goto Azshara,20.70,62.00
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Everyday Etiquette|r (Everyday Etiquette)
    *Everyday Etiquette: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 81952,1
step
    .goto Azshara,20.62,61.91,0
    >>|cRXP_WARN_The next quests are for level 45 and up. If you're lower, do another zone of your level first|r
    .xp 45
step
    .goto Azshara,20.62,61.91
    >>Talk to |cRXP_FRIENDLY_Sentinel Keldara Sunblade|r
    .accept 88857 >>Accept Saving a Sentinel
    .target Sentinel Keldara Sunblade
step
    .goto Azshara,12.60,77.36
    >>Talk to |cRXP_FRIENDLY_Berdun Cliffbrew|r
    .accept 89001 >>Accept Home on the Range
    .target Berdun Cliffbrew
step
    .goto Azshara,11.81,78.36
    >>Talk to |cRXP_FRIENDLY_Commander Truesong|r
    .turnin 88857 >>Turn in Saving a Sentinel
    .turnin -98096,1 >>Turn in Sisters In Duty if you have it
    .accept 88807 >>Accept Slay the Spitelash
    .target Commander Truesong
step
    .goto Azshara,11.37,78.17
    >>Talk to |cRXP_FRIENDLY_Loh'atu|r
    .accept 5536 >>Accept A Land Filled with Hatred
    .accept 5535 >>Accept Spiritual Unrest
    .target Loh'atu
step
    .goto Azshara,17.27,70.71
    >>Kill |cRXP_ENEMY_Highborne Apparition|r (Spiritual Unrest)
    >>Kill |cRXP_ENEMY_Highborne Lichling|r (Spiritual Unrest)
    .complete 5535,1
    .complete 5535,2
    .mob Highborne Apparition
    .mob Highborne Lichling
step
    .goto Azshara,20.27,62.23
    >>Kill |cRXP_ENEMY_Haldarr Trickster|r (A Land Filled with Hatred)
    >>Kill |cRXP_ENEMY_Haldarr Satyr|r (A Land Filled with Hatred)
    >>Kill |cRXP_ENEMY_Haldarr Felsworn|r (A Land Filled with Hatred)
    .complete 5536,2
    .complete 5536,1
    .complete 5536,3
    .mob Haldarr Trickster
    .mob Haldarr Satyr
    .mob Haldarr Felsworn
step
    .goto Azshara,26.37,56.12
    >>Kill |cRXP_ENEMY_Spitelash Screamer|r (Slay the Spitelash)
    .complete 88807,2
    .mob Spitelash Screamer
step
    .goto Azshara,34.23,62.00
    >>Kill |cRXP_ENEMY_Spitelash Warrior|r (Slay the Spitelash)
    .complete 88807,1
    .mob Spitelash Warrior
step
    .goto Azshara,38.20,68.95
    >>Kill |cRXP_ENEMY_Mosshoof Courser|r. Loot |cRXP_LOOT_Mosshoof Hide|r (Home on the Range)
    .complete 89001,1
    .mob Mosshoof Courser
step
    .goto Azshara,12.60,77.36
    >>Talk to |cRXP_FRIENDLY_Berdun Cliffbrew|r
    .turnin 89001 >>Turn in Home on the Range
    .accept 89013 >>Accept Gettin' Buzzed
    .target Berdun Cliffbrew
step
    .goto Azshara,11.81,78.36
    >>Talk to |cRXP_FRIENDLY_Commander Truesong|r
    .turnin 88807 >>Turn in Slay the Spitelash
    .accept 88821 >>Accept Making Contact (level 47)
    .target Commander Truesong
step
    .goto Azshara,11.37,78.17
    >>Talk to |cRXP_FRIENDLY_Loh'atu|r
    .turnin 5535 >>Turn in Spiritual Unrest
    .turnin 5536 >>Turn in A Land Filled with Hatred
    .target Loh'atu
step
    .goto Azshara,18.43,56.45
    >>Kill |cRXP_ENEMY_Honey Wasp|r. Loot |cRXP_LOOT_Wild Honey|r. You need |cRXP_LOOT_Pellet Gun|r for this, which the quest gives you (Gettin' Buzzed)
    .complete 89013,1
    .use 238501
    .mob Honey Wasp
step
    .goto Azshara,12.60,77.36
    >>Talk to |cRXP_FRIENDLY_Berdun Cliffbrew|r
    .turnin 89013 >>Turn in Gettin' Buzzed
    .target Berdun Cliffbrew
step
    .goto Azshara,50.56,42.70
    >>Talk to |cRXP_FRIENDLY_Saria Fairmoon|r
    .turnin 88821 >>Turn in Making Contact
    .target Saria Fairmoon
step
    .goto Azshara,50.56,42.70,0
    >>|cRXP_WARN_The next quests are for level 49 and up. If you're lower, do another zone of your level first|r
    .xp 49
step
    .goto Azshara,50.56,42.70
    >>Talk to |cRXP_FRIENDLY_Saria Fairmoon|r
    .accept 88917 >>Accept Slithering Looters
    .target Saria Fairmoon
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r
    .accept 86746 >>Accept The Legashi Threat
    .target Ekkal
    *The Legashi Threat: needed for quests in Blackmaw Hold
step
    .goto Azshara,39.56,50.25
    >>Open |cRXP_PICK_Rune of Jin'yael|r. Loot |cRXP_LOOT_Rubbing: Rune of Jin'yael|r. You need |cRXP_LOOT_Drawing Kit|r for this, which the quest gives you (Arcane Runes)
    .complete 3449,2
    .use 10445
    .isOnQuest 3449
step
    .goto Azshara,40.97,50.55
    >>Open |cRXP_PICK_Sesspira's Hoard|r. Loot |cRXP_LOOT_Staff of Archmage Selwyn|r (Slithering Looters)
    .complete 88917,1
step
    .goto Azshara,50.56,42.70
    >>Talk to |cRXP_FRIENDLY_Saria Fairmoon|r
    .turnin 88917 >>Turn in Slithering Looters
    .accept 88884 >>Accept Highborne Tablets
    .target Saria Fairmoon
step
    .goto Azshara,49.16,49.57
    >>Open |cRXP_PICK_Highborne Tablet|r. Loot |cRXP_LOOT_Tablet of Creation|r (Highborne Tablets)
    .complete 88884,1
step
    .goto Azshara,48.86,55.28
    >>Open |cRXP_PICK_Highborne Tablet|r. Loot |cRXP_LOOT_Tablet of Manipulation|r (Highborne Tablets)
    .complete 88884,2
step
    .goto Azshara,49.95,63.81
    >>Open |cRXP_PICK_Highborne Tablet|r. Loot |cRXP_LOOT_Tablet of Power|r (Highborne Tablets)
    .complete 88884,3
step
    .goto Azshara,50.04,81.70
    >>Kill |cRXP_ENEMY_Cliff Thunderer|r, |cRXP_ENEMY_Cliff Breaker|r or |cRXP_ENEMY_Cliff Walker|r until you get |cRXP_LOOT_Humongous Crystal|r, then use it to start the quest
    .mob Cliff Thunderer
    .mob Cliff Breaker
    .mob Cliff Walker
    .collect 243203,1,90813
    .use 243203
    .accept 90813 >>Accept Pay Dirt! (level 50)
step
    .goto Azshara,50.04,81.70
    >>Kill |cRXP_ENEMY_Cliff Thunderer|r, |cRXP_ENEMY_Cliff Breaker|r or |cRXP_ENEMY_Cliff Walker|r (elite, bring help). Loot |cRXP_LOOT_Giant Silver Vein|r (The Love Potion)
    *The Love Potion: keep it, you turn it in when you go to Mistress Nagmara in Blackrock Depths
    .complete 4201,2
    .mob Cliff Thunderer
    .mob Cliff Breaker
    .mob Cliff Walker
    .isOnQuest 4201
step
    .goto Azshara,42.38,64.15,0
    >>You already carry |cRXP_LOOT_Humongous Crystal|r (Pay Dirt!)
    .complete 90813,1
step
    .goto Azshara,42.38,64.15
    >>Open |cRXP_PICK_Rune of Sael'hai|r. Loot |cRXP_LOOT_Rubbing: Rune of Sael'hai|r. You need |cRXP_LOOT_Drawing Kit|r for this, which the quest gives you (Arcane Runes)
    .complete 3449,4
    .use 10445
    .isOnQuest 3449
step
    .goto Azshara,50.56,42.70
    >>Talk to |cRXP_FRIENDLY_Saria Fairmoon|r
    .turnin 88884 >>Turn in Highborne Tablets
    .accept 89037 >>Accept Murloc Thieves
    .target Saria Fairmoon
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
    .goto Azshara,58.35,20.75
    >>Kill |cRXP_ENEMY_Legashi Hellcaller|r (The Legashi Threat)
    .complete 86746,3
    .mob Legashi Hellcaller
step
    .goto Azshara,64.22,17.72
    >>Kill |cRXP_ENEMY_Legashi Hellraiser|r, |cRXP_ENEMY_Legashi Soulstealer|r or |cRXP_ENEMY_Legashi Blackguard|r. Loot |cRXP_LOOT_Legashi Firewater Recipe|r (Toil and Trouble)
    .complete 86925,1
    .mob Legashi Hellraiser
    .mob Legashi Soulstealer
    .mob Legashi Blackguard
step
    .goto Azshara,66.75,18.80
    >>Go to |cRXP_PICK_Prince Halanox|r and do what the quest asks (Blackmaw Counter-Offensive)
    .complete 86814,1
    .use 235518
    .target Prince Halanox
    .isOnQuest 86814
step
    .goto Azshara,68.10,29.38
    >>Kill |cRXP_ENEMY_Blood Elf Arcanist|r, |cRXP_ENEMY_Lieutenant Suncrest|r or |cRXP_ENEMY_Ranger Lydrea|r. Loot |cRXP_LOOT_Silvermoon Shimmerwine|r (A Taste of Home)
    *A Taste of Home: keep it, you turn it in when you go to Arille Azuregaze in Alterac Mountains
    .complete 96609,1
    .mob Blood Elf Arcanist
    .mob Lieutenant Suncrest
    .mob Ranger Lydrea
    .isOnQuest 96609
step
    .goto Azshara,89.12,31.74
    >>Kill |cRXP_ENEMY_Razorgill|r. Loot |cRXP_LOOT_Memory Crystal|r (Murloc Thieves)
    .complete 89037,1
    .mob Razorgill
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
    .goto Azshara,58.46,20.90
    >>Kill |cRXP_ENEMY_Legashi Satyr|r (The Legashi Threat)
    .complete 86746,1
    .mob Legashi Satyr
step
    .goto Azshara,57.70,21.02
    >>Click |cRXP_PICK_Legashi Cauldron|r
    .turnin 86925 >>Turn in Toil and Trouble
    .accept 86926 >>Accept Felfire Burn, Cauldron Bubble
step
    .goto Azshara,57.90,29.10
    >>Open |cRXP_PICK_Kim'jael's Equipment|r. Loot |cRXP_LOOT_Kim'Jael's Scope|r (Kim'jael Indeed!)
    >>Open |cRXP_PICK_Kim'jael's Equipment|r. Loot |cRXP_LOOT_Kim'Jael's Compass|r (Kim'jael Indeed!)
    >>Open |cRXP_PICK_Kim'jael's Equipment|r. Loot |cRXP_LOOT_Kim'Jael's Stuffed Chicken|r (Kim'jael Indeed!)
    >>Open |cRXP_PICK_Kim'jael's Equipment|r. Loot |cRXP_LOOT_Kim'Jael's Wizzlegoober|r (Kim'jael Indeed!)
    .complete 3601,2
    .complete 3601,1
    .complete 3601,3
    .complete 3601,4
step
    .goto Azshara,61.45,25.10
    >>Open |cRXP_PICK_Fel Mote|r. Loot |cRXP_LOOT_Fel Mote|r (Felfire Burn, Cauldron Bubble)
    .complete 86926,2
step
    .goto Azshara,59.62,22.75
    >>Open |cRXP_PICK_Satyrweed Bramble|r. Loot |cRXP_LOOT_Satyrweed|r (Felfire Burn, Cauldron Bubble)
    .complete 86926,1
step
    .goto Azshara,57.79,21.17
    >>Kill |cRXP_ENEMY_Legashi Rogue|r (The Legashi Threat)
    .complete 86746,2
    .mob Legashi Rogue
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
    .goto Azshara,50.56,42.70
    >>Talk to |cRXP_FRIENDLY_Saria Fairmoon|r
    .turnin 89037 >>Turn in Murloc Thieves
    .accept 89038 >>Accept A Monumental Task
    .target Saria Fairmoon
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
    .goto Azshara,35.80,26.40
    >>Kill |cRXP_ENEMY_Legashi Slayer|r or |cRXP_ENEMY_Legashi Satyr|r until you get |cRXP_LOOT_Feathered Charm Necklace|r, then use it to start the quest
    .mob Legashi Slayer
    .mob Legashi Satyr
    .collect 249698,1,92070
    .use 249698
    .accept 92070 >>Accept A Lost Memento
    *A Lost Memento: a quest of Blackmaw Hold, done there or close by
step
    .goto Azshara,41.67,19.54,0
    >>You already carry |cRXP_LOOT_Feathered Charm Necklace|r (A Lost Memento)
    .complete 92070,1
step
    .goto Azshara,41.67,19.54
    >>Talk to |cRXP_FRIENDLY_Elder Bramblesnap|r
    .turnin 86927 >>Turn in Running Firewater
    .accept 86812 >>Accept Transmuted Tincture
    .target Elder Bramblesnap
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r
    .turnin 86814 >>Turn in Blackmaw Counter-Offensive
    .target Gatekeeper Rageroar
    .isOnQuest 86814
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r
    .turnin 86752 >>Turn in Report to Rageroar
    .accept 86791 >>Accept Missing Blackmaw Scouts
    .target Gatekeeper Rageroar
    *Missing Blackmaw Scouts: needed for quests in Blackmaw Hold
step
    .goto Azshara,57.12,19.33
    >>Kill |cRXP_ENEMY_Thunderhead Skystormer|r or |cRXP_ENEMY_Mosshoof Courser|r. You need |cRXP_LOOT_Satyrweed Tincture|r for this, which the quest gives you (Transmuted Tincture)
    .complete 86812,1
    .use 235509
    .mob Thunderhead Skystormer
    .mob Mosshoof Courser
step
    .goto Azshara,63.01,21.43
    >>Talk to |cRXP_FRIENDLY_Korsa|r
    .turnin 86796 >>Turn in Later, Satyr
    .turnin 86791 >>Turn in Missing Blackmaw Scouts
    .accept 86777 >>Accept Master Feardred
    .accept 86792 >>Accept Thinning Their Forces
    .target Korsa
    *Master Feardred: needed for quests in Blackmaw Hold
    *Thinning Their Forces: needed for quests in Blackmaw Hold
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
    *Return to Rageroar: needed for quests in Blackmaw Hold
step
    .goto Azshara,53.45,21.82
    >>Talk to |cRXP_FRIENDLY_Kim'jael|r
    .turnin 5534 >>Turn in Kim'jael's "Missing" Equipment
    .target Kim'jael
step
    .goto Azshara,43.17,18.09
    >>Talk to |cRXP_FRIENDLY_Unele|r
    .turnin 92070 >>Turn in A Lost Memento
    .target Unele
step
    .goto Azshara,41.67,19.54
    >>Talk to |cRXP_FRIENDLY_Elder Bramblesnap|r
    .turnin 86812 >>Turn in Transmuted Tincture
    .accept 86813 >>Accept Potential Panacea
    .target Elder Bramblesnap
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r
    .turnin 86797 >>Turn in Return to Rageroar
    .accept 86798 >>Accept Timbermaw Reinforcements
    .target Gatekeeper Rageroar
    *Timbermaw Reinforcements: keep it, you turn it in when you go to Gorn One Eye in Felwood
    *Timbermaw Reinforcements: needed for quests in Blackmaw Hold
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
    .goto Azshara,41.31,20.10
    >>Talk to |cRXP_FRIENDLY_Lorekeeper Nok|r
    .accept 92066 >>Accept The Twin Bears
    .target Lorekeeper Nok
    *The Twin Bears: done inside Blackmaw Hold. Pick it up now, finish it with a group
step
    .goto Azshara,11.81,78.36
    >>Talk to |cRXP_FRIENDLY_Commander Truesong|r
    .accept 92345 >>Accept Beneath Nordrassil
    .accept 88809 >>Accept Preserving Eldarath
    .accept 88812 >>Accept Reclaiming Ravencrest
    .target Commander Truesong
    *Beneath Nordrassil: keep it, you turn it in when you go to Mathrengyl Bearwalker in Darnassus
    *Beneath Nordrassil: needed for quests in Blackmaw Hold
step
    .goto Azshara,11.81,78.36,0
    >>Do what the quest log asks (Reclaiming Ravencrest)
    +Reclaiming Ravencrest: done
step
    .goto Azshara,11.81,78.36
    >>Talk to |cRXP_FRIENDLY_Commander Truesong|r
    .turnin 88812 >>Turn in Reclaiming Ravencrest
    .target Commander Truesong
step
    .goto Azshara,12.60,77.36
    >>Talk to |cRXP_FRIENDLY_Berdun Cliffbrew|r
    .turnin 90813 >>Turn in Pay Dirt!
    .target Berdun Cliffbrew
step
    .goto Azshara,36.91,53.17
    >>Open |cRXP_PICK_Rune of Beth'Amara|r. Loot |cRXP_LOOT_Rubbing: Rune of Beth'Amara|r. You need |cRXP_LOOT_Drawing Kit|r for this, which the quest gives you (Arcane Runes)
    .complete 3449,1
    .use 10445
    .isOnQuest 3449
step
    .goto Azshara,38.12,53.04
    >>Kill |cRXP_ENEMY_Spitelash Siren|r, |cRXP_ENEMY_Spitelash Serpent Guard|r or |cRXP_ENEMY_Spitelash Myrmidon|r. Loot |cRXP_LOOT_Eldarath Relic|r (Preserving Eldarath)
    .complete 88809,1
    .mob Spitelash Siren
    .mob Spitelash Serpent Guard
    .mob Spitelash Myrmidon
step
    .goto Azshara,39.36,55.48
    >>Open |cRXP_PICK_Rune of Markri|r. Loot |cRXP_LOOT_Rubbing: Rune of Markri|r. You need |cRXP_LOOT_Drawing Kit|r for this, which the quest gives you (Arcane Runes)
    .complete 3449,3
    .use 10445
    .isOnQuest 3449
step
    .goto Azshara,36.30,56.39
    >>Kill |cRXP_ENEMY_Lord Sarthiss|r. Loot |cRXP_LOOT_Lord Sarthiss' Head|r (Preserving Eldarath)
    .complete 88809,2
    .mob Lord Sarthiss
step
    .goto Azshara,11.81,78.36
    >>Talk to |cRXP_FRIENDLY_Commander Truesong|r
    .turnin 88809 >>Turn in Preserving Eldarath
    .accept 88813 >>Accept The Head of the Serpent
    .target Commander Truesong
step
    .goto Azshara,77.81,91.40
    >>Talk to |cRXP_FRIENDLY_Pilot Xiggs Fuselighter|r
    .turnin 3449 >>Turn in Arcane Runes
    .target Pilot Xiggs Fuselighter
    .isOnQuest 3449
step
    .goto Azshara,77.81,91.40
    >>Talk to |cRXP_FRIENDLY_Pilot Xiggs Fuselighter|r
    .accept 3461 >>Accept Return to Tymor
    .target Pilot Xiggs Fuselighter
    *Return to Tymor: keep it, you turn it in when you go to Tymor in Ironforge
    .isQuestTurnedIn 3449
step
    .goto Azshara,71.20,89.47
    >>Open |cRXP_PICK_Mark of the Queen|r. Loot |cRXP_LOOT_Mark of the Queen|r (A Monumental Task)
    .complete 89038,1
step
    .goto Azshara,50.56,42.70
    >>Talk to |cRXP_FRIENDLY_Saria Fairmoon|r
    .turnin 89038 >>Turn in A Monumental Task
    .accept 89053 >>Accept Your Final Reward
    .target Saria Fairmoon
step
    .goto Azshara,50.56,42.70
    >>Talk to |cRXP_FRIENDLY_Saria Fairmoon|r again (Your Final Reward)
    .complete 89053,1
    .target Saria Fairmoon
step
    .goto Azshara,49.42,41.81
    >>Click |cRXP_PICK_Saria's Knapsack|r
    .turnin 89053 >>Turn in Your Final Reward
    .accept 89470 >>Accept Ill Tidings
step
    .goto Azshara,41.02,53.05
    >>Kill |cRXP_ENEMY_Warlord Krellian|r. Loot |cRXP_LOOT_Krellian's Head|r (The Head of the Serpent)
    .complete 88813,1
    .mob Warlord Krellian
step
    .goto Azshara,11.81,78.36
    >>Talk to |cRXP_FRIENDLY_Commander Truesong|r
    .turnin 88813 >>Turn in The Head of the Serpent
    .turnin 89470 >>Turn in Ill Tidings
    .target Commander Truesong
step
    .goto Azshara,42.00,38.88,0
    >>|cRXP_WARN_The next quests are for level 55 and up. If you're lower, do another zone of your level first|r
    .xp 55
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r
    .accept 97327 >>Accept Blackmaw Pouches
    .target Ekkal
    *Blackmaw Pouches: a quest of Blackmaw Hold, done there or close by
step
    .goto Azshara,35.80,26.50
    >>Kill |cRXP_ENEMY_Legashi Slayer|r, |cRXP_ENEMY_Blackmaw Headhunter|r or |cRXP_ENEMY_Legashi Satyr|r (elite, bring help). Loot |cRXP_LOOT_Blackmaw Pouch|r (Blackmaw Pouches)
    .complete 97327,1
    .mob Legashi Slayer
    .mob Blackmaw Headhunter
    .mob Legashi Satyr
step
    .goto Azshara,42.28,20.13
    >>Talk to |cRXP_FRIENDLY_Gatekeeper Rageroar|r
    .accept 92065 >>Accept Blackmaw Reclamation
    .target Gatekeeper Rageroar
    *Blackmaw Reclamation: done inside Blackmaw Hold. Pick it up now, finish it with a group
    .isQuestTurnedIn 86814
step
    .goto Azshara,42.00,38.88
    >>Talk to |cRXP_FRIENDLY_Ekkal|r
    .turnin 97327 >>Turn in Blackmaw Pouches
    .target Ekkal
step
    .goto Azshara,42.40,42.62
    >>Talk to |cRXP_FRIENDLY_Ogtinc|r
    .accept 92069 >>Accept Claws That Rend, Tusks that Gore
    .target Ogtinc
    *Claws That Rend, Tusks that Gore: done inside Blackmaw Hold. Pick it up now, finish it with a group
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
    >>Talk to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .accept 91877 >>Accept Demon Hunter's Hunter
    .target Loramus Thalipedes
    *Demon Hunter's Hunter: keep it, you turn it in when you go to Maerion Thaelemaches in Mount Hyjal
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

-- Source: guides/alliance/zones/48_58_Felwood.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-50
<< Alliance
#name 48-58 Felwood (A)
#displayname 48-58 Felwood
#next 51-60 Winterspring (A)

step
    .goto Felwood,39.07,22.35,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *A Little Slime Goes a Long Way: level 49, from Laris Geardawdle in Ironforge
    *Linken's Memory: from J.D. Collie in Un'Goro Crater
    *Cleansed Water Returns to Felwood: from Islen Waterseer in The Barrens
    *Timbermaw Reinforcements: from Gatekeeper Rageroar in Azshara
    *Falling to Corruption: from Donova Snowden in Winterspring
    +On my way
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
    .goto Felwood,51.21,82.11,0
    >>|cRXP_WARN_The next quests are for level 48 and up. If you're lower, do another zone of your level first|r
    .xp 48
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .accept 5155 >>Accept Forces of Jaedenar
    .target Greta Mosshoof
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
    .goto Felwood,51.35,81.51
    >>Talk to |cRXP_FRIENDLY_Eridan Bluewind|r
    .accept 4421 >>Accept The Corruption of the Jadefire (level 49)
    .target Eridan Bluewind
step
    .goto Felwood,40.63,70.60
    >>Kill |cRXP_ENEMY_Cursed Ooze|r. Loot |cRXP_LOOT_Filled Cursed Ooze Jar|r (A Little Slime Goes a Long Way)
    .complete 4512,1
    .mob Cursed Ooze
    .isOnQuest 4512
step
    .goto Felwood,36.90,66.85
    >>Kill |cRXP_ENEMY_Jadefire Shadowstalker|r (The Corruption of the Jadefire)
    >>Kill |cRXP_ENEMY_Jadefire Felsworn|r (The Corruption of the Jadefire)
    >>Kill |cRXP_ENEMY_Jadefire Rogue|r (The Corruption of the Jadefire)
    .complete 4421,2
    .complete 4421,1
    .complete 4421,3
    .mob Jadefire Shadowstalker
    .mob Jadefire Felsworn
    .mob Jadefire Rogue
step
    .goto Felwood,32.23,67.11
    >>Kill |cRXP_ENEMY_Xavathras|r (The Corruption of the Jadefire)
    .complete 4421,4
    .mob Xavathras
step
    .goto Felwood,36.46,61.85
    >>Kill |cRXP_ENEMY_Jaedenar Hound|r (Forces of Jaedenar)
    >>Kill |cRXP_ENEMY_Jaedenar Cultist|r (Forces of Jaedenar)
    .complete 5155,1
    .complete 5155,4
    .mob Jaedenar Hound
    .mob Jaedenar Cultist
step
    .goto Felwood,37.98,60.65
    >>Kill |cRXP_ENEMY_Jaedenar Adept|r (Forces of Jaedenar)
    >>Kill |cRXP_ENEMY_Jaedenar Guardian|r (Forces of Jaedenar)
    .complete 5155,3
    .complete 5155,2
    .mob Jaedenar Adept
    .mob Jaedenar Guardian
step
    .goto Felwood,50.89,81.62
    >>Talk to |cRXP_FRIENDLY_Taronn Redfeather|r
    .accept 5156 >>Accept Verifying the Corruption
    .target Taronn Redfeather
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5155 >>Turn in Forces of Jaedenar
    .accept 5157 >>Accept Collection of the Corrupt Water
    .target Greta Mosshoof
step
    .goto Felwood,51.35,81.51
    >>Talk to |cRXP_FRIENDLY_Eridan Bluewind|r
    .turnin 4421 >>Turn in The Corruption of the Jadefire
    .accept 4906 >>Accept Further Corruption (level 49)
    .target Eridan Bluewind
step
    .goto Felwood,44.20,65.29
    >>Kill |cRXP_ENEMY_Angerclaw Mauler|r or |cRXP_ENEMY_Felpaw Scavenger|r. Loot |cRXP_LOOT_Silvery Claws|r (Silver Heart)
    .complete 4084,1
    .mob Angerclaw Mauler
    .mob Felpaw Scavenger
    .isOnQuest 4084
step
    .goto Felwood,41.74,48.88
    >>Kill |cRXP_ENEMY_Tainted Ooze|r. Loot |cRXP_LOOT_Filled Tainted Ooze Jar|r (A Little Slime Goes a Long Way)
    *A Little Slime Goes a Long Way: keep it, you turn it in when you go to Laris Geardawdle in Ironforge
    .complete 4512,2
    .mob Tainted Ooze
    .isOnQuest 4512
step
    .goto Felwood,41.03,41.96
    >>Explore the craters in Shatter Scar Vale (Verifying the Corruption)
    +Verifying the Corruption: part 3 done
step
    .goto Felwood,39.07,22.35
    >>Kill |cRXP_ENEMY_Xavaric|r until you get |cRXP_LOOT_Flute of Xavaric|r, then use it to start the quest
    .mob Xavaric
    .collect 11668,1,939
    .use 11668
    .accept 939 >>Accept Flute of Xavaric (level 49)
step
    .goto Felwood,39.07,22.35
    >>Kill |cRXP_ENEMY_Xavaric|r (Further Corruption)
    .complete 4906,4
    .mob Xavaric
step
    .goto Felwood,41.63,19.60
    >>Kill |cRXP_ENEMY_Jadefire Betrayer|r (Further Corruption)
    >>Kill |cRXP_ENEMY_Jadefire Hellcaller|r (Further Corruption)
    >>Kill |cRXP_ENEMY_Jadefire Trickster|r (Further Corruption)
    .complete 4906,2
    .complete 4906,1
    .complete 4906,3
    .mob Jadefire Betrayer
    .mob Jadefire Hellcaller
    .mob Jadefire Trickster
step
    .goto Felwood,47.84,26.45
    >>Kill |cRXP_ENEMY_Irontree Stomper|r or |cRXP_ENEMY_Irontree Wanderer|r. Loot |cRXP_LOOT_Irontree Heart|r (Silver Heart)
    .complete 4084,2
    .mob Irontree Stomper
    .mob Irontree Wanderer
    .isOnQuest 4084
step
    .goto Felwood,42.46,41.17
    >>Kill |cRXP_ENEMY_Entropic Horror|r (Verifying the Corruption)
    >>Kill |cRXP_ENEMY_Entropic Beast|r (Verifying the Corruption)
    .complete 5156,1
    .complete 5156,2
    .complete 5156,3
    .mob Entropic Horror
    .mob Entropic Beast
step
    .goto Felwood,35.17,59.79
    >>Open |cRXP_PICK_Corrupt Jaedenar Moonwell|r. Loot |cRXP_LOOT_Corrupt Moonwell Water|r. You need |cRXP_LOOT_Empty Canteen|r for this, which the quest gives you (Collection of the Corrupt Water)
    .complete 5157,1
    .use 12922
step
    .goto Felwood,36.90,66.85
    >>Kill |cRXP_ENEMY_Jadefire Felsworn|r, |cRXP_ENEMY_Jadefire Shadowstalker|r or |cRXP_ENEMY_Jadefire Rogue|r. Loot |cRXP_LOOT_Jadefire Felbind|r (Flute of Xavaric)
    .complete 939,1
    .mob Jadefire Felsworn
    .mob Jadefire Shadowstalker
    .mob Jadefire Rogue
step
    .goto Felwood,51.35,81.51
    >>Talk to |cRXP_FRIENDLY_Eridan Bluewind|r
    .turnin 4084 >>Turn in Silver Heart
    .target Eridan Bluewind
    .isOnQuest 4084
step
    .goto Felwood,51.35,81.51
    >>Talk to |cRXP_FRIENDLY_Eridan Bluewind|r
    .turnin 4906 >>Turn in Further Corruption
    .turnin 939 >>Turn in Flute of Xavaric
    .accept 4441 >>Accept Felbound Ancients (level 49)
    .target Eridan Bluewind
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5157 >>Turn in Collection of the Corrupt Water
    .accept 5158 >>Accept Seeking Spiritual Aid
    .target Greta Mosshoof
    *Seeking Spiritual Aid: keep it, you turn it in when you go to Islen Waterseer in The Barrens
step
    .goto Felwood,50.89,81.62
    >>Talk to |cRXP_FRIENDLY_Taronn Redfeather|r
    .turnin 5156 >>Turn in Verifying the Corruption
    .target Taronn Redfeather
step
    .goto Felwood,50.96,81.58,0
    >>|cRXP_WARN_The next quests are for level 52 and up. If you're lower, do another zone of your level first|r
    .xp 52
step
    .goto Felwood,50.96,81.58
    >>Talk to |cRXP_FRIENDLY_Ivy Leafrunner|r
    .accept 5249 >>Accept To Winterspring! (level 53)
    .target Ivy Leafrunner
    *To Winterspring!: keep it, you turn it in when you go to Wynd Nightchaser in Winterspring
step
    .goto Felwood,51.14,81.75
    >>Talk to |cRXP_FRIENDLY_Kelek Skykeeper|r
    .accept 86577 >>Accept A Sampling of Putrescence
    .target Kelek Skykeeper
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
    .goto Felwood,54.15,86.83
    >>Talk to |cRXP_FRIENDLY_Arathandris Silversky|r
    .accept 4101 >>Accept Cleansing Felwood
    .target Arathandris Silversky
step
    .goto Felwood,50.93,85.01
    >>Talk to |cRXP_FRIENDLY_Grazle|r
    .accept 8462 >>Accept Speak to Nafien
    .target Grazle
step
    .goto Felwood,49.64,84.69
    >>Kill |cRXP_ENEMY_Felpaw Wolf|r. Loot |cRXP_LOOT_Putrescent Wolf Organs|r (A Sampling of Putrescence)
    .complete 86577,2
    .mob Felpaw Wolf
step
    .goto Felwood,37.05,54.87
    >>Kill |cRXP_ENEMY_Jaedenar Darkweaver|r, |cRXP_ENEMY_Jaedenar Warlock|r or |cRXP_ENEMY_Jaedenar Enforcer|r until you get |cRXP_LOOT_Blood Red Key|r, then use it to start the quest
    .mob Jaedenar Darkweaver
    .mob Jaedenar Warlock
    .mob Jaedenar Enforcer
    .collect 13140,1,5202
    .use 13140
    .accept 5202 >>Accept A Strange Red Key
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
    .goto Felwood,36.27,56.30
    >>Go to |cRXP_PICK_Brazier of Pain|r and do what the quest asks (Dousing the Flames of Protection)
    >>Go to |cRXP_PICK_Brazier of Hatred|r and do what the quest asks (Dousing the Flames of Protection)
    .complete 5165,1
    .complete 5165,4
    .use 12906
    .isOnQuest 5165
step
    .goto Felwood,36.73,53.27
    >>Go to |cRXP_PICK_Brazier of Suffering|r and do what the quest asks (Dousing the Flames of Protection)
    >>Go to |cRXP_PICK_Brazier of Malice|r and do what the quest asks (Dousing the Flames of Protection)
    .complete 5165,3
    .complete 5165,2
    .use 12906
    .isOnQuest 5165
step
    .goto Felwood,42.04,47.33
    >>Click |cRXP_PICK_Statue of Malorne|r
    .accept 86611 >>Accept Stag Lord's Bauble
step
    .goto Felwood,58.06,20.35
    >>Kill |cRXP_ENEMY_Warpwood Moss Flayer|r, |cRXP_ENEMY_Warpwood Shredder|r or |cRXP_ENEMY_Dessecus|r (elite, bring help). Loot |cRXP_LOOT_Blood Amber|r (Cleansing Felwood)
    .complete 4101,1
    .mob Warpwood Moss Flayer
    .mob Warpwood Shredder
    .mob Dessecus
step
    .goto Felwood,61.93,24.54
    >>Talk to |cRXP_FRIENDLY_Golhine the Hooded|r
    .turnin 86611 >>Turn in Stag Lord's Bauble
    .target Golhine the Hooded
step
    .goto Felwood,64.77,8.13
    >>Talk to |cRXP_FRIENDLY_Nafien|r
    .turnin 8462 >>Turn in Speak to Nafien
    .accept 8461 >>Accept Deadwood of the North
    .target Nafien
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
    .accept 5085 >>Accept Mystery Goo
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
    >>Kill |cRXP_ENEMY_Deadwood Shaman|r (Deadwood of the North)
    >>Kill |cRXP_ENEMY_Deadwood Den Watcher|r (Deadwood of the North)
    >>Kill |cRXP_ENEMY_Deadwood Avenger|r (Deadwood of the North)
    .complete 8461,3
    .complete 8461,1
    .complete 8461,2
    .mob Deadwood Shaman
    .mob Deadwood Den Watcher
    .mob Deadwood Avenger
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
    .goto Darnassus,39.18,85.59
    >>Open |cRXP_PICK_Temple of the Moon Fountain|r. Loot |cRXP_LOOT_Vial of Blessed Water|r. You need |cRXP_LOOT_Eridan's Vial|r for this, which the quest gives you (Felbound Ancients)
    .complete 4441,1
    .use 11682
step
    .goto Felwood,54.15,86.83
    >>Talk to |cRXP_FRIENDLY_Arathandris Silversky|r
    .turnin 4101 >>Turn in Cleansing Felwood
    .accept 5882 >>Accept Salve via Hunting
    .target Arathandris Silversky
step
    .goto Felwood,51.35,82.01
    >>Talk to |cRXP_FRIENDLY_Jessir Moonbow|r
    .turnin 5203 >>Turn in Rescue From Jaedenar
    .accept 5204 >>Accept Retribution of the Light
    .target Jessir Moonbow
step
    .goto Felwood,51.35,81.51
    >>Talk to |cRXP_FRIENDLY_Eridan Bluewind|r
    .turnin 4441 >>Turn in Felbound Ancients
    .accept 4442 >>Accept Purified!
    .turnin 4442 >>Turn in Purified!
    .target Eridan Bluewind
step
    .goto Felwood,41.74,48.88
    >>Kill |cRXP_ENEMY_Tainted Ooze|r, |cRXP_ENEMY_Jaedenar Darkweaver|r or |cRXP_ENEMY_Jaedenar Enforcer|r. Loot |cRXP_LOOT_Corrupted Soul Shard|r (Salve via Hunting)
    .complete 5882,1
    .mob Tainted Ooze
    .mob Jaedenar Darkweaver
    .mob Jaedenar Enforcer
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
    .goto Felwood,44.20,65.29
    >>Kill |cRXP_ENEMY_Angerclaw Mauler|r. Loot |cRXP_LOOT_Putrescent Bear Organs|r (A Sampling of Putrescence)
    .complete 86577,1
    .mob Angerclaw Mauler
step
    .goto Felwood,51.14,81.75
    >>Talk to |cRXP_FRIENDLY_Kelek Skykeeper|r
    .turnin 86577 >>Turn in A Sampling of Putrescence
    .target Kelek Skykeeper
step
    .goto Felwood,51.35,82.01
    >>Talk to |cRXP_FRIENDLY_Jessir Moonbow|r
    .turnin 5385 >>Turn in The Remains of Trey Lightforge
    .target Jessir Moonbow
step
    .goto Felwood,54.15,86.83
    >>Talk to |cRXP_FRIENDLY_Arathandris Silversky|r
    .turnin 5882 >>Turn in Salve via Hunting
    .target Arathandris Silversky
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5165 >>Turn in Dousing the Flames of Protection
    .target Greta Mosshoof
    .isOnQuest 5165
step
    .goto Felwood,51.21,82.11,0
    >>|cRXP_WARN_The next quests are for level 55 and up. If you're lower, do another zone of your level first|r
    .xp 55
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .accept 5242 >>Accept A Final Blow
    .target Greta Mosshoof
    .isQuestTurnedIn 5165
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .accept 91952 >>Accept The Source of the Corruption
    .target Greta Mosshoof
    *The Source of the Corruption: keep it, you turn it in when you go to Ketharas in Mount Hyjal
step
    .goto Felwood,51.14,81.75
    >>Talk to |cRXP_FRIENDLY_Kelek Skykeeper|r
    .turnin -5128,1 >>Turn in Words of the High Chief if you have it
    .target Kelek Skykeeper
    .isOnQuest 5128
step
    .goto Felwood,38.81,46.87
    >>Kill |cRXP_ENEMY_Moora|r (A Final Blow)
    >>Kill |cRXP_ENEMY_Shadow Lord Fel'dan|r. Loot |cRXP_LOOT_Shadow Lord Fel'dan's Head|r (A Final Blow)
    >>Kill |cRXP_ENEMY_Salia|r (A Final Blow)
    .complete 5242,1
    .complete 5242,2
    .complete 5242,3
    .mob Moora
    .mob Shadow Lord Fel'dan
    .mob Salia
    .isOnQuest 5242
step
    .goto Felwood,51.21,82.11
    >>Talk to |cRXP_FRIENDLY_Greta Mosshoof|r
    .turnin 5242 >>Turn in A Final Blow
    .target Greta Mosshoof
    .isOnQuest 5242
step
    .goto Felwood,49.57,29.60
    >>Talk to |cRXP_FRIENDLY_Arei|r
    .accept 4261 >>Accept Ancient Spirit
    .target Arei
step
    .goto Felwood,49.42,14.54
    >>Help Arei get to Safety (Ancient Spirit)
    *Ancient Spirit: keep it, you turn it in when you go to Kayneth Stillwind in Ashenvale
    .complete 4261,1
step
    .goto Felwood,65.20,3.30
    >>Click |cRXP_PICK_Book|r
    .accept 84397 >>Accept Northern Kalimdor - A Comprehensive Guide
step
    .goto Felwood,65.20,3.30
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Northern Kalimdor - A Comprehensive Guide|r (Northern Kalimdor - A Comprehensive Guide)
    *Northern Kalimdor - A Comprehensive Guide: keep it, you turn it in when you go to Jennea Cannon in Stormwind City
    .complete 84397,1
]])

-- Source: guides/alliance/zones/49_55_UnGoro_Crater.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-50
<< Alliance
#name 49-55 Un'Goro Crater (A)
#displayname 49-55 Un'Goro Crater
#next 54-60 Silithus (A)

step
    .goto Un'Goro Crater,30.93,50.44,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Un'Goro Soil: level 47, from Arch Druid Fandral Staghelm in Darnassus
    *Aquementas: level 51, from Eridan Bluewind in Felwood
    *A Little Slime Goes a Long Way: level 51, from Laris Geardawdle in Ironforge
    *Volcanic Activity: level 52, from Liv Rizzlefix in The Barrens
    *Linken's Sword: from A Conspicuous Gravestone in Tanaris
    +On my way
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .accept 4290 >>Accept The Fare of Lar'korwi
    .target Torwa Pathfinder
step
    .goto Un'Goro Crater,68.74,56.71
    >>Open |cRXP_PICK_Fresh Threshadon Carcass|r. Loot |cRXP_LOOT_Piece of Threshadon Carcass|r (The Fare of Lar'korwi)
    .complete 4290,1
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 4290 >>Turn in The Fare of Lar'korwi
    .accept 4291 >>Accept The Scent of Lar'korwi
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
    .goto Un'Goro Crater,49.46,48.48,0
    >>Get |cRXP_LOOT_Lion-headed Key|r. Check the quest log for where (It's a Secret to Everybody)
    >>Get |cRXP_LOOT_Curled Map Parchment|r. Check the quest log for where (It's a Secret to Everybody)
    >>Get |cRXP_LOOT_Large Compass|r. Check the quest log for where (It's a Secret to Everybody)
    .complete 3845,3
    .complete 3845,2
    .complete 3845,1
step
    .goto Un'Goro Crater,49.46,48.48
    >>Open |cRXP_PICK_Un'Goro Dirt Pile|r. Loot |cRXP_LOOT_Un'Goro Soil|r (Un'Goro Soil)
    *Un'Goro Soil: keep it, you turn it in when you go to Jenal in Darnassus
    .complete 3764,1
    .isOnQuest 3764
step
    .goto Un'Goro Crater,46.38,13.44
    >>Talk to |cRXP_FRIENDLY_Karna Remtravel|r
    .accept 4243 >>Accept Chasing A-Me 01
    .target Karna Remtravel
step
    .goto Un'Goro Crater,44.23,11.59
    >>Talk to |cRXP_FRIENDLY_Shizzle|r
    .accept 4503 >>Accept Shizzle's Flyer
    .target Shizzle
step
    .goto Un'Goro Crater,42.94,9.64
    >>Talk to |cRXP_FRIENDLY_Muigin|r
    .turnin -4143,1 >>Turn in Haze of Evil if you have it
    .accept 4141 >>Accept Muigin and Larion
    .target Muigin
    *Muigin and Larion: needed for quests in The Temple of Atal'Hakkar
step
    .goto Un'Goro Crater,42.94,9.64
    >>Talk to |cRXP_FRIENDLY_Muigin|r
    .accept 4144 >>Accept Bloodpetal Sprouts
    .target Muigin
    *Only if you have done Haze of Evil (4143, starts in Feralas)
    .isQuestTurnedIn 4143
step
    .goto Un'Goro Crater,44.66,8.10
    >>Talk to |cRXP_FRIENDLY_Linken|r
    .turnin -3914,1 >>Turn in Linken's Sword if you have it
    .turnin 3845 >>Turn in It's a Secret to Everybody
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
    .goto Un'Goro Crater,43.50,7.42
    >>Talk to |cRXP_FRIENDLY_Spark Nilminer|r
    .accept 3882 >>Accept Roll the Bones
    .target Spark Nilminer
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .turnin -4005,1 >>Turn in Aquementas if you have it
    .target J.D. Collie
    .isOnQuest 4005
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .turnin 3941 >>Turn in A Gnome's Assistance
    .target J.D. Collie
    .isOnQuest 3941
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .accept 3942 >>Accept Linken's Memory
    .target J.D. Collie
    *Linken's Memory: keep it, you turn it in when you go to Eridan Bluewind in Felwood
    .isQuestTurnedIn 3941
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .accept 3961 >>Accept Linken's Adventure
    .target J.D. Collie
    .isQuestTurnedIn 4005
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .accept 4284 >>Accept Crystals of Power
    .target J.D. Collie
step
    .goto Un'Goro Crater,61.93,23.73
    >>Open |cRXP_PICK_Bloodpetal Sprout|r. Loot |cRXP_LOOT_Bloodpetal Sprout|r (Bloodpetal Sprouts)
    .complete 4144,1
    .isOnQuest 4144
step
    .goto Un'Goro Crater,67.05,15.27
    >>Kill |cRXP_ENEMY_Un'Goro Stomper|r, |cRXP_ENEMY_Un'Goro Gorilla|r or |cRXP_ENEMY_Un'Goro Thunderer|r until you get |cRXP_LOOT_A Mangled Journal|r, then use it to start the quest
    .mob Un'Goro Stomper
    .mob Un'Goro Gorilla
    .mob Un'Goro Thunderer
    .collect 11116,1,3884
    .use 11116
    .accept 3884 >>Accept Williden's Journal
step
    .goto Un'Goro Crater,67.66,16.76
    >>Talk to |cRXP_FRIENDLY_A-Me 01|r
    .turnin 4243 >>Turn in Chasing A-Me 01
    .accept 4244 >>Accept Chasing A-Me 01
    .target A-Me 01
step
    .goto Un'Goro Crater,67.66,16.76,0
    >>Bring |cRXP_LOOT_Mithril Casing|r: from the auction house, a vendor or a profession (Chasing A-Me 01)
    .complete 4244,1
step
    .goto Un'Goro Crater,67.66,16.76
    >>Talk to |cRXP_FRIENDLY_A-Me 01|r
    .turnin 4244 >>Turn in Chasing A-Me 01
    .accept 4245 >>Accept Chasing A-Me 01
    .target A-Me 01
step
    .goto Un'Goro Crater,46.43,13.78
    >>Protect A-Me 01 until you reach Karna Remtravel (Chasing A-Me 01)
    .complete 4245,1
step
    .goto Un'Goro Crater,38.95,38.59
    >>Kill |cRXP_ENEMY_Glutinous Ooze|r. Loot |cRXP_LOOT_Filled Pure Sample Jar|r (A Little Slime Goes a Long Way)
    *A Little Slime Goes a Long Way: keep it, you turn it in when you go to Laris Geardawdle in Ironforge
    .complete 4513,1
    .mob Glutinous Ooze
    .isOnQuest 4513
step
    .goto Un'Goro Crater,38.00,45.60
    >>Kill |cRXP_ENEMY_Frenzied Pterrordax|r. Loot |cRXP_LOOT_Webbed Pterrordax Scale|r (Shizzle's Flyer)
    .complete 4503,2
    .mob Frenzied Pterrordax
step
    .goto Un'Goro Crater,48.93,65.03
    >>Kill |cRXP_ENEMY_Diemetradon|r. Loot |cRXP_LOOT_Webbed Diemetradon Scale|r (Shizzle's Flyer)
    .complete 4503,1
    .mob Diemetradon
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
    .goto Un'Goro Crater,62.66,38.64
    >>Kill |cRXP_ENEMY_Bloodpetal Thresher|r, |cRXP_ENEMY_Bloodpetal Lasher|r or |cRXP_ENEMY_Bloodpetal Flayer|r. Loot |cRXP_LOOT_Bloodpetal|r (Muigin and Larion)
    .complete 4141,1
    .mob Bloodpetal Thresher
    .mob Bloodpetal Lasher
    .mob Bloodpetal Flayer
step
    .goto Un'Goro Crater,46.38,13.44
    >>Talk to |cRXP_FRIENDLY_Karna Remtravel|r
    .turnin 4245 >>Turn in Chasing A-Me 01
    .target Karna Remtravel
step
    .goto Un'Goro Crater,43.89,7.24
    >>Talk to |cRXP_FRIENDLY_Hol'anyee Marshal|r
    .accept 3883 >>Accept Alien Ecology
    .target Hol'anyee Marshal
step
    .goto Un'Goro Crater,43.95,7.14
    >>Talk to |cRXP_FRIENDLY_Williden Marshal|r
    .turnin 3884 >>Turn in Williden's Journal
    .accept 3881 >>Accept Expedition Salvation
    .target Williden Marshal
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .turnin 4284 >>Turn in Crystals of Power
    .accept 4285 >>Accept The Northern Pylon
    .accept 4287 >>Accept The Eastern Pylon
    .accept 4288 >>Accept The Western Pylon
    .target J.D. Collie
step
    .goto Un'Goro Crater,42.94,9.64
    >>Talk to |cRXP_FRIENDLY_Muigin|r
    .turnin 4144 >>Turn in Bloodpetal Sprouts
    .target Muigin
    .isOnQuest 4144
step
    .goto Un'Goro Crater,42.94,9.64
    >>Talk to |cRXP_FRIENDLY_Muigin|r
    .turnin 4141 >>Turn in Muigin and Larion
    .accept 4142 >>Accept A Visit to Gregan
    .target Muigin
    *A Visit to Gregan: keep it, you turn it in when you go to Gregan Brewspewer in Feralas
    *A Visit to Gregan: needed for quests in The Temple of Atal'Hakkar
step
    .goto Un'Goro Crater,44.23,11.59
    >>Talk to |cRXP_FRIENDLY_Shizzle|r
    .turnin 4503 >>Turn in Shizzle's Flyer
    .target Shizzle
step
    .goto Un'Goro Crater,56.52,12.54
    >>Go to |cRXP_PICK_Northern Crystal Pylon|r and do what the quest asks (The Northern Pylon)
    .complete 4285,1
step
    .goto Un'Goro Crater,68.54,36.54
    >>Open |cRXP_PICK_Crate of Foodstuffs|r. Loot |cRXP_LOOT_Crate of Foodstuffs|r (Expedition Salvation)
    .complete 3881,1
step
    .goto Un'Goro Crater,77.16,49.98
    >>Go to |cRXP_PICK_Eastern Crystal Pylon|r and do what the quest asks (The Eastern Pylon)
    .complete 4287,1
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 4291 >>Turn in The Scent of Lar'korwi
    .target Torwa Pathfinder
step
    .goto Un'Goro Crater,48.69,85.32
    >>Open |cRXP_PICK_Gorishi Hive Hatchery|r. Loot |cRXP_LOOT_Hive Wall Sample|r. You need |cRXP_LOOT_Unused Scraping Vial|r for this, which the quest gives you (Alien Ecology)
    .complete 3883,1
    .use 11132
step
    .goto Un'Goro Crater,38.45,66.06
    >>Open |cRXP_PICK_Research Equipment|r. Loot |cRXP_LOOT_Research Equipment|r (Expedition Salvation)
    .complete 3881,2
step
    .goto Un'Goro Crater,32.66,73.52
    >>Open |cRXP_PICK_Dinosaur Bone|r. Loot |cRXP_LOOT_Dinosaur Bone|r (Roll the Bones)
    .complete 3882,1
step
    .goto Un'Goro Crater,23.86,59.19
    >>Go to |cRXP_PICK_Western Crystal Pylon|r and do what the quest asks (The Western Pylon)
    .complete 4288,1
step
    .goto Un'Goro Crater,41.92,2.70
    >>Talk to |cRXP_FRIENDLY_J.D. Collie|r
    .turnin 4285 >>Turn in The Northern Pylon
    .turnin 4287 >>Turn in The Eastern Pylon
    .turnin 4288 >>Turn in The Western Pylon
    .accept 4321 >>Accept Making Sense of It
    .turnin 4321 >>Turn in Making Sense of It
    .target J.D. Collie
step
    .goto Un'Goro Crater,43.50,7.42
    >>Talk to |cRXP_FRIENDLY_Spark Nilminer|r
    .turnin 3882 >>Turn in Roll the Bones
    .target Spark Nilminer
step
    .goto Un'Goro Crater,43.89,7.24
    >>Talk to |cRXP_FRIENDLY_Hol'anyee Marshal|r
    .turnin 3883 >>Turn in Alien Ecology
    .target Hol'anyee Marshal
step
    .goto Un'Goro Crater,43.95,7.14
    >>Talk to |cRXP_FRIENDLY_Williden Marshal|r
    .turnin 3881 >>Turn in Expedition Salvation
    .target Williden Marshal
step
    .goto Un'Goro Crater,44.66,8.10
    >>Talk to |cRXP_FRIENDLY_Linken|r
    .turnin 3961 >>Turn in Linken's Adventure
    .target Linken
    .isOnQuest 3961
step
    .goto Un'Goro Crater,44.66,8.10,0
    >>|cRXP_WARN_The next quests are for level 52 and up. If you're lower, do another zone of your level first|r
    .xp 52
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
    .goto Un'Goro Crater,29.60,42.20
    >>Kill |cRXP_ENEMY_Frenzied Pterrordax|r or |cRXP_ENEMY_Elder Diemetradon|r until you get |cRXP_LOOT_Crystal Infused Scale|r, then use it to start the quest
    .mob Frenzied Pterrordax
    .mob Elder Diemetradon
    .collect 280459,1,87494
    .use 280459
    .accept 87494 >>Accept Microcrystal Contamination
step
    .goto Un'Goro Crater,29.20,42.40,0
    >>You already carry |cRXP_LOOT_Crystal Infused Scale|r (Microcrystal Contamination)
    .complete 87494,1
step
    .goto Un'Goro Crater,29.20,42.40
    >>Kill |cRXP_ENEMY_Frenzied Pterrordax|r (Beware of Pterrordax)
    .complete 4501,2
    .mob Frenzied Pterrordax
step
    .goto Un'Goro Crater,30.93,50.44
    >>Talk to |cRXP_FRIENDLY_Krakle|r
    .accept 974 >>Accept Finding the Source
    .target Krakle
step
    .goto Un'Goro Crater,49.69,45.64
    >>Go to |cRXP_PICK_Fire Plume Ridge Hot Spot|r and do what the quest asks (Finding the Source)
    .complete 974,1
    .use 12472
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
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 87494 >>Turn in Microcrystal Contamination
    .accept 4289 >>Accept The Apes of Un'Goro
    .accept 4292 >>Accept The Bait for Lar'korwi
    .accept 87492 >>Accept Uncanny Crystal
    .target Torwa Pathfinder
step
    .goto Un'Goro Crater,66.26,75.15
    >>Open |cRXP_PICK_Damaged Blue Crystal|r. Loot |cRXP_LOOT_Damaged Blue Crystal|r (Uncanny Crystal)
    .complete 87492,1
step
    .goto Un'Goro Crater,30.93,50.44
    >>Talk to |cRXP_FRIENDLY_Krakle|r
    .turnin 974 >>Turn in Finding the Source
    .accept 980 >>Accept The New Springs
    .target Krakle
    *The New Springs: keep it, you turn it in when you go to Donova Snowden in Winterspring
step
    .goto Un'Goro Crater,57.20,10.20
    >>Kill |cRXP_ENEMY_Pterrordax|r (Beware of Pterrordax)
    .complete 4501,1
    .mob Pterrordax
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
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 4289 >>Turn in The Apes of Un'Goro
    .accept 4301 >>Accept The Mighty U'cha
    .target Torwa Pathfinder
step
    .goto Un'Goro Crater,68.34,12.24
    >>Kill |cRXP_ENEMY_U'cha|r. Loot |cRXP_LOOT_U'cha's Pelt|r (The Mighty U'cha)
    .complete 4301,1
    .mob U'cha
step
    .goto Un'Goro Crater,79.65,49.83
    >>Kill |cRXP_ENEMY_Lar'korwi|r. Loot |cRXP_LOOT_Lar'korwi's Head|r. You need |cRXP_LOOT_Torwa's Pouch|r for this, which the quest gives you (The Bait for Lar'korwi)
    .complete 4292,1
    .use 11568
    .mob Lar'korwi
step
    .goto Un'Goro Crater,71.64,75.96
    >>Talk to |cRXP_FRIENDLY_Torwa Pathfinder|r
    .turnin 87492 >>Turn in Uncanny Crystal
    .turnin 4292 >>Turn in The Bait for Lar'korwi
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
    .turnin 4491 >>Turn in A Little Help From My Friends
    .turnin 4501 >>Turn in Beware of Pterrordax
    .target Spraggle Frock
step
    .goto Un'Goro Crater,44.66,8.10
    >>Talk to |cRXP_FRIENDLY_Linken|r
    .turnin 3962 >>Turn in It's Dangerous to Go Alone
    .target Linken
    .isOnQuest 3962
step
    .goto Un'Goro Crater,43.89,7.24,0
    >>|cRXP_WARN_The next quests are for level 55 and up. If you're lower, do another zone of your level first|r
    .xp 55
step
    .goto Un'Goro Crater,43.89,7.24
    >>Talk to |cRXP_FRIENDLY_Hol'anyee Marshal|r
    .accept 92020 >>Accept Hol'anyee's Big Book of Big Lizards
    .target Hol'anyee Marshal
    *Hol'anyee's Big Book of Big Lizards: keep it, you turn it in when you go to Tiala Whitemane in Mount Hyjal
]])

-- Source: guides/alliance/zones/49_60_Burning_Steppes.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-50
<< Alliance
#name 49-60 Burning Steppes (A)
#displayname 49-60 Burning Steppes
#next 54-60 Mount Hyjal (A)

step
    .goto Burning Steppes,59.64,37.69,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Smoldering Ruins of Thaurissan: level 51, from Royal Historian Archesonus in Ironforge
    *The True Masters: from Magistrate Solomon in Redridge Mountains
    *Return to Tinkee: from Felnok Steelspring in Winterspring
    *Red Bag Blues: from Nami in Winterspring
    +On my way
step
    .goto Burning Steppes,28.96,28.93
    >>Click |cRXP_PICK_Book|r
    .accept 81953 >>Accept Stonewrought Design
step
    .goto Burning Steppes,28.96,28.93
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Stonewrought Design|r (Stonewrought Design)
    *Stonewrought Design: keep it, you turn it in when you go to Garion Wendell in Stormwind City
    .complete 81953,1
step
    .goto Burning Steppes,28.96,28.93,0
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
    .goto Burning Steppes,84.56,68.68
    >>Talk to |cRXP_FRIENDLY_Oralius|r
    .accept 3823 >>Accept Extinguish the Firegut
    .target Oralius
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -4223,1 >>Turn in The True Masters if you have it
    .target Marshal Maxwell
    .isOnQuest 4223
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .accept 4224 >>Accept The True Masters
    .target Marshal Maxwell
    *The True Masters: needed for quests in Blackrock Depths, Blackrock Spire
    *Only if you have done The True Masters (4223, starts in Redridge Mountains)
    .isQuestTurnedIn 4223
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -4242,1 >>Turn in Abandoned Hope if you have it
    .target Marshal Maxwell
    .isOnQuest 4242
step
    .goto Burning Steppes,85.41,70.06
    >>Talk to |cRXP_FRIENDLY_Jalinda Sprig|r
    .accept 4262 >>Accept Overmaster Pyron
    .target Jalinda Sprig
    *Overmaster Pyron: needed for quests in Blackrock Depths
step
    .goto Burning Steppes,85.82,68.95
    >>Talk to |cRXP_FRIENDLY_Helendis Riverhorn|r
    .accept 4182 >>Accept Dragonkin Menace
    .target Helendis Riverhorn
    *Dragonkin Menace: needed for quests in Blackrock Depths, Blackrock Spire
step
    .goto Burning Steppes,77.32,61.90
    >>Kill |cRXP_ENEMY_Black Wyrmkin|r (elite, bring help) (Dragonkin Menace)
    .complete 4182,3
    .mob Black Wyrmkin
step
    .goto Burning Steppes,79.16,45.08
    >>Kill |cRXP_ENEMY_Firegut Ogre|r (Extinguish the Firegut)
    >>Kill |cRXP_ENEMY_Firegut Ogre Mage|r (Extinguish the Firegut)
    >>Kill |cRXP_ENEMY_Firegut Brute|r (Extinguish the Firegut)
    .complete 3823,2
    .complete 3823,1
    .complete 3823,3
    .mob Firegut Ogre
    .mob Firegut Ogre Mage
    .mob Firegut Brute
step
    .goto Burning Steppes,81.01,28.20
    >>Open |cRXP_PICK_Broodling Essence|r. Loot |cRXP_LOOT_Broodling Essence|r. You need |cRXP_LOOT_Draco-Incarcinatrix 900|r for this, which the quest gives you (Broodling Essence)
    .complete 4726,1
    .use 12284
step
    .goto Burning Steppes,84.90,28.47
    >>Kill |cRXP_ENEMY_Black Drake|r (elite, bring help) (Dragonkin Menace)
    >>Kill |cRXP_ENEMY_Black Dragonspawn|r (elite, bring help) (Dragonkin Menace)
    .complete 4182,4
    .complete 4182,2
    .mob Black Drake
    .mob Black Dragonspawn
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
    *The True Masters: keep it, you turn it in when you go to Magistrate Solomon in Redridge Mountains
    *The True Masters: needed for quests in Blackrock Depths, Blackrock Spire
step
    .goto Burning Steppes,84.56,68.68
    >>Talk to |cRXP_FRIENDLY_Oralius|r
    .turnin 3823 >>Turn in Extinguish the Firegut
    .accept 3824 >>Accept Gor'tesh the Brute Lord
    .target Oralius
step
    .goto Burning Steppes,39.33,55.30
    >>Kill |cRXP_ENEMY_Gor'tesh|r. Loot |cRXP_LOOT_Gor'tesh's Lopped Off Head|r (Gor'tesh the Brute Lord)
    .complete 3824,1
    .mob Gor'tesh
step
    .goto Burning Steppes,54.12,40.76
    >>Open |cRXP_PICK_Tablet of the Seven|r. Loot |cRXP_LOOT_Tablet Transcript|r (Tablet of the Seven)
    .complete 4296,1
step
    .goto Burning Steppes,59.64,37.69
    >>Go to |cRXP_PICK_Thaurissan Relic|r and do what the quest asks (The Smoldering Ruins of Thaurissan)
    *The Smoldering Ruins of Thaurissan: keep it, you turn it in when you go to Royal Historian Archesonus in Ironforge
    .complete 3701,1
    .isOnQuest 3701
step
    .goto Burning Steppes,65.01,23.76
    >>Talk to |cRXP_FRIENDLY_Ragged John|r or do what the quest asks there (The True Masters)
    .complete 4224,1
    .target Ragged John
    .isOnQuest 4224
step
    .goto Burning Steppes,65.15,23.91
    >>Talk to |cRXP_FRIENDLY_Maxwort Uberglint|r
    .turnin 4296 >>Turn in Tablet of the Seven
    .target Maxwort Uberglint
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4726 >>Turn in Broodling Essence
    .accept 4808 >>Accept Felnok Steelspring (level 50)
    .target Tinkee Steamboil
    *Felnok Steelspring: keep it, you turn it in when you go to Felnok Steelspring in Winterspring
    *Felnok Steelspring: needed for quests in Blackrock Spire, Scholomance
step
    .goto Burning Steppes,84.56,68.68
    >>Talk to |cRXP_FRIENDLY_Oralius|r
    .turnin 3824 >>Turn in Gor'tesh the Brute Lord
    .accept 3825 >>Accept Ogre Head On A Stick = Party
    .target Oralius
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin 4224 >>Turn in The True Masters
    .target Marshal Maxwell
    .isOnQuest 4224
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .accept 4241 >>Accept Marshal Windsor
    .target Marshal Maxwell
    *Marshal Windsor: keep it, you turn it in when you go to Marshal Windsor in Blackrock Depths
    *Marshal Windsor: needed for quests in Blackrock Depths, Blackrock Spire
    .isQuestTurnedIn 4224
step
    .goto Burning Steppes,81.00,46.79
    >>Go to |cRXP_PICK_Soft Dirt Mound|r and do what the quest asks (Ogre Head On A Stick = Party)
    .complete 3825,1
    .use 11079
step
    .goto Burning Steppes,84.56,68.68
    >>Talk to |cRXP_FRIENDLY_Oralius|r
    .turnin 3825 >>Turn in Ogre Head On A Stick = Party
    .target Oralius
step
    .goto Burning Steppes,84.56,68.68,0
    >>|cRXP_WARN_The next quests are for level 52 and up. If you're lower, do another zone of your level first|r
    .xp 52
step
    .goto Burning Steppes,84.56,68.68
    >>Talk to |cRXP_FRIENDLY_Oralius|r
    .accept 4283 >>Accept FIFTY! YEP!
    .accept 4286 >>Accept The Good Stuff
    .target Oralius
    *The Good Stuff: a quest of Blackrock Depths, done there or close by
step
    .goto Burning Steppes,95.09,31.56
    >>Talk to |cRXP_FRIENDLY_Cyrus Therepentous|r
    .turnin -4023,1 >>Turn in A Taste of Flame if you have it
    .target Cyrus Therepentous
    .isOnQuest 4023
step
    .goto Burning Steppes,95.09,31.56
    >>Talk to |cRXP_FRIENDLY_Cyrus Therepentous|r
    .accept 4022 >>Accept A Taste of Flame
    .target Cyrus Therepentous
    *A Taste of Flame: needed for quests in Blackrock Depths
    *Only if you have done Trinkets... (3481, starts in Searing Gorge)
    .isQuestTurnedIn 3481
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
    .accept 4024 >>Accept A Taste of Flame
    .target Cyrus Therepentous
    *A Taste of Flame: done inside Blackrock Depths. Pick it up now, finish it with a group
    .isQuestTurnedIn 4022
step
    .goto Burning Steppes,65.15,23.91
    >>Talk to |cRXP_FRIENDLY_Maxwort Uberglint|r
    .accept 4123 >>Accept The Heart of the Mountain
    .target Maxwort Uberglint
    *The Heart of the Mountain: done inside Blackrock Depths. Pick it up now, finish it with a group
step
    .goto Burning Steppes,36.00,22.20
    >>Kill |cRXP_ENEMY_Ragged Traveler|r (elite, bring help). Loot |cRXP_LOOT_Dark Iron Fanny Pack|r (The Good Stuff)
    .complete 4286,1
    .mob Ragged Traveler
step
    .goto Searing Gorge,34.80,85.30
    >>Kill |cRXP_ENEMY_Overmaster Pyron|r (elite, bring help) (Overmaster Pyron)
    .complete 4262,1
    .mob Overmaster Pyron
step
    .goto Burning Steppes,41.14,34.92
    >>Kill |cRXP_ENEMY_Blackrock Warlock|r, |cRXP_ENEMY_Blackrock Slayer|r or |cRXP_ENEMY_Blackrock Battlemaster|r. Loot |cRXP_LOOT_Blackrock Medallion|r (FIFTY! YEP!)
    .complete 4283,1
    .mob Blackrock Warlock
    .mob Blackrock Slayer
    .mob Blackrock Battlemaster
step
    .goto Burning Steppes,84.56,68.68
    >>Talk to |cRXP_FRIENDLY_Oralius|r
    .turnin 4286 >>Turn in The Good Stuff
    .turnin 4283 >>Turn in FIFTY! YEP!
    .target Oralius
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -4322,1 >>Turn in Jail Break! if you have it
    .target Marshal Maxwell
    .isOnQuest 4322
step
    .goto Burning Steppes,85.41,70.06
    >>Talk to |cRXP_FRIENDLY_Jalinda Sprig|r
    .turnin 4262 >>Turn in Overmaster Pyron
    .accept 4263 >>Accept Incendius!
    .target Jalinda Sprig
    *Incendius!: done inside Blackrock Depths. Pick it up now, finish it with a group
step
    .goto Burning Steppes,85.82,68.95,0
    >>|cRXP_WARN_The next quests are for level 56 and up. If you're lower, do another zone of your level first|r
    .xp 56
step
    .goto Burning Steppes,85.82,68.95
    >>Talk to |cRXP_FRIENDLY_Helendis Riverhorn|r
    .accept 4701 >>Accept Put Her Down
    .target Helendis Riverhorn
    *Put Her Down: done inside Blackrock Spire. Pick it up now, finish it with a group
step
    .goto Burning Steppes,84.84,69.12
    >>Talk to |cRXP_FRIENDLY_Mayara Brightwing|r
    .turnin -4766,1 >>Turn in Mayara Brightwing if you have it
    .accept 4764 >>Accept Doomrigger's Clasp (level 57)
    .target Mayara Brightwing
    *Doomrigger's Clasp: done inside Blackrock Spire. Pick it up now, finish it with a group
step
    .goto Burning Steppes,84.84,69.12
    >>Talk to |cRXP_FRIENDLY_Mayara Brightwing|r
    .accept 4765 >>Accept Delivery to Ridgewell (level 57)
    .target Mayara Brightwing
    *Delivery to Ridgewell: keep it, you turn it in when you go to Count Remington Ridgewell in Stormwind City
    *Delivery to Ridgewell: a quest of Blackrock Spire, done there or close by
    .isQuestTurnedIn 4764
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -5089,1 >>Turn in General Drakkisath's Command if you have it
    .target Marshal Maxwell
    .isOnQuest 5089
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .accept 5102 >>Accept General Drakkisath's Demise
    .target Marshal Maxwell
    *General Drakkisath's Demise: done inside Blackrock Spire. Pick it up now, finish it with a group
    *Only if you have done General Drakkisath's Command (5089)
    .isQuestTurnedIn 5089
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .accept 6402 >>Accept Stormwind Rendezvous
    .target Marshal Maxwell
    *Stormwind Rendezvous: keep it, you turn it in when you go to Reginald Windsor in Stormwind City
    *Stormwind Rendezvous: needed for quests in Blackrock Spire
    *Only if you have done Jail Break! (4322)
    .isQuestTurnedIn 4322
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .turnin -5002,1 >>Turn in Message to Maxwell if you have it
    .target Marshal Maxwell
    .isOnQuest 5002
step
    .goto Burning Steppes,84.74,69.02
    >>Talk to |cRXP_FRIENDLY_Marshal Maxwell|r
    .accept 5081 >>Accept Maxwell's Mission
    .target Marshal Maxwell
    *Maxwell's Mission: done inside Blackrock Spire. Pick it up now, finish it with a group
    *Only if you have done Message to Maxwell (5002)
    .isQuestTurnedIn 5002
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
    *Magma or Lava?: keep it, you turn it in when you go to Jennea Cannon in Stormwind City
    .complete 84396,1
]])

-- Source: guides/alliance/zones/50_60_Western_Plaguelands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 41-50
<< Alliance
#name 50-60 Western Plaguelands (A)
#displayname 50-60 Western Plaguelands
#next 52-60 Eastern Plaguelands (A)

step
    .goto Western Plaguelands,42.70,84.03,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Good Luck Charm: from Ol' Emma in Stormwind City
    *A Call to Arms: The Plaguelands!: from Crier Goodman in Stormwind City
    *A Call to Arms: The Plaguelands!: from Courier Hammerfall in Ironforge
    *A Call to Arms: The Plaguelands!: from Herald Moonstalker in Darnassus
    *Auntie Marlene: from Pamela Redpath in Eastern Plaguelands
    *Fire Plume Forged: from Krinkle Goodsteel in Tanaris
    *Of Love and Family: from Tirion Fordring in Eastern Plaguelands
    *Wrath of the Blue Flight: from Haleh in Winterspring
    *Soulbound Keepsake: from Leonid Barthalomew the Revered in Eastern Plaguelands
    *Find Myranda: from Tirion Fordring in Eastern Plaguelands
    +On my way
step
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r
    .turnin -5066,1 >>Turn in A Call to Arms: The Plaguelands! if you have it
    .turnin -5090,1 >>Turn in A Call to Arms: The Plaguelands! if you have it
    .turnin -5091,1 >>Turn in A Call to Arms: The Plaguelands! if you have it
    .accept 5092 >>Accept Clear the Way
    .target Commander Ashlam Valorfist
    *Clear the Way: needed for quests in Scholomance
step
    .goto Western Plaguelands,49.17,78.57
    >>Talk to |cRXP_FRIENDLY_Marlene Redpath|r
    .accept 5142 >>Accept Little Pamela
    .target Marlene Redpath
    *Little Pamela: keep it, you turn it in when you go to Pamela Redpath in Eastern Plaguelands
step
    .goto Western Plaguelands,49.89,78.04
    >>Kill |cRXP_ENEMY_Slavering Ghoul|r (Clear the Way)
    .complete 5092,2
    .mob Slavering Ghoul
step
    .goto Western Plaguelands,53.73,64.66
    >>Talk to |cRXP_FRIENDLY_Mulgris Deepriver|r
    .accept 4984 >>Accept The Wildlife Suffers Too (level 51)
    .target Mulgris Deepriver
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
    *Only if you have done Good Luck Charm (5050, starts in Stormwind City)
    .isQuestTurnedIn 5050
step
    .goto Western Plaguelands,38.40,54.05,0
    >>Get |cRXP_LOOT_Good Luck Charm|r. Check the quest log for where (Two Halves Become One)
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
    .accept 5022 >>Accept Better Late Than Never
    *Better Late Than Never: keep it, you turn it in when you go to Royal Factor Bathrilor in Stormwind City
step
    .goto Western Plaguelands,37.56,56.55
    >>Kill |cRXP_ENEMY_Skeletal Flayer|r (Clear the Way)
    .complete 5092,1
    .mob Skeletal Flayer
step
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r
    .turnin 5092 >>Turn in Clear the Way
    .accept 5215 >>Accept The Scourge Cauldrons
    .target Commander Ashlam Valorfist
step
    .goto Western Plaguelands,42.97,84.50
    >>Talk to |cRXP_FRIENDLY_High Priestess MacDonnell|r
    .turnin 5215 >>Turn in The Scourge Cauldrons
    .accept 5216 >>Accept Target: Felstone Field
    .target High Priestess MacDonnell
step
    .goto Western Plaguelands,36.93,57.41
    >>Kill |cRXP_ENEMY_Cauldron Lord Bilemaw|r. Loot |cRXP_LOOT_Felstone Field Cauldron Key|r (Target: Felstone Field)
    .complete 5216,1
    .mob Cauldron Lord Bilemaw
step
    .goto Western Plaguelands,37.25,56.78
    >>Click |cRXP_PICK_Scourge Cauldron|r
    .turnin 5216 >>Turn in Target: Felstone Field
    .accept 5217 >>Accept Return to Chillwind Camp
step
    .goto Western Plaguelands,42.97,84.50
    >>Talk to |cRXP_FRIENDLY_High Priestess MacDonnell|r
    .turnin 5217 >>Turn in Return to Chillwind Camp
    .accept 5219 >>Accept Target: Dalson's Tears
    .target High Priestess MacDonnell
step
    .goto Western Plaguelands,46.11,52.61
    >>Kill |cRXP_ENEMY_Cauldron Lord Malvinious|r. Loot |cRXP_LOOT_Dalson's Tears Cauldron Key|r (Target: Dalson's Tears)
    .complete 5219,1
    .mob Cauldron Lord Malvinious
step
    .goto Western Plaguelands,46.18,51.90
    >>Click |cRXP_PICK_Scourge Cauldron|r
    .turnin 5219 >>Turn in Target: Dalson's Tears
    .accept 5220 >>Accept Return to Chillwind Camp
step
    .goto Western Plaguelands,42.97,83.55
    >>Talk to |cRXP_FRIENDLY_Argent Officer Pureheart|r
    .turnin -6028,1 >>Turn in The Everlook Report if you have it
    .accept 5401 >>Accept Argent Dawn Commission
    .turnin 5401 >>Turn in Argent Dawn Commission
    .target Argent Officer Pureheart
step
    .goto Western Plaguelands,42.97,84.50
    >>Talk to |cRXP_FRIENDLY_High Priestess MacDonnell|r
    .turnin 5220 >>Turn in Return to Chillwind Camp
    .accept 5222 >>Accept Target: Writhing Haunt
    .target High Priestess MacDonnell
step
    .goto Western Plaguelands,43.42,84.83
    >>Talk to |cRXP_FRIENDLY_Nathaniel Dumah|r
    .accept 5903 >>Accept A Plague Upon Thee
    .target Nathaniel Dumah
step
    .goto Western Plaguelands,52.88,66.08
    >>Kill |cRXP_ENEMY_Cauldron Lord Razarch|r. Loot |cRXP_LOOT_Writhing Haunt Cauldron Key|r (Target: Writhing Haunt)
    .complete 5222,1
    .mob Cauldron Lord Razarch
step
    .goto Western Plaguelands,53.73,64.66
    >>Talk to |cRXP_FRIENDLY_Mulgris Deepriver|r
    .turnin 4984 >>Turn in The Wildlife Suffers Too
    .target Mulgris Deepriver
step
    .goto Western Plaguelands,53.02,65.61
    >>Click |cRXP_PICK_Scourge Cauldron|r
    .turnin 5222 >>Turn in Target: Writhing Haunt
    .accept 5223 >>Accept Return to Chillwind Camp
step
    .goto Western Plaguelands,42.97,84.50
    >>Talk to |cRXP_FRIENDLY_High Priestess MacDonnell|r
    .turnin 5223 >>Turn in Return to Chillwind Camp
    .target High Priestess MacDonnell
step
    .goto Western Plaguelands,42.97,84.50,0
    >>|cRXP_WARN_The next quests are for level 53 and up. If you're lower, do another zone of your level first|r
    .xp 53
step
    .goto Western Plaguelands,42.97,84.50
    >>Talk to |cRXP_FRIENDLY_High Priestess MacDonnell|r
    .accept 5225 >>Accept Target: Gahrron's Withering
    .target High Priestess MacDonnell
step
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r
    .accept 5097 >>Accept All Along the Watchtowers
    .target Commander Ashlam Valorfist
    *All Along the Watchtowers: needed for quests in Scholomance
step
    .goto Western Plaguelands,42.97,83.55
    >>Talk to |cRXP_FRIENDLY_Argent Officer Pureheart|r
    .accept 92842 >>Accept A Cousin Abroad (level 55)
    .target Argent Officer Pureheart
    *A Cousin Abroad: keep it, you turn it in when you go to Quintus Wainworth in Mount Hyjal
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
    .complete 5097,4
    .use 12815
    .target Andorhal Tower Four
step
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .accept 4971 >>Accept A Matter of Time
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
    .complete 5225,1
    .mob Cauldron Lord Soulwrath
step
    .goto Western Plaguelands,62.54,58.47
    >>Click |cRXP_PICK_Scourge Cauldron|r
    .turnin 5225 >>Turn in Target: Gahrron's Withering
    .accept 5226 >>Accept Return to Chillwind Camp
step
    .goto Western Plaguelands,63.73,49.75
    >>Kill |cRXP_ENEMY_Diseased Grizzly|r (The Wildlife Suffers Too)
    .complete 4985,1
    .mob Diseased Grizzly
step
    .goto Western Plaguelands,70.09,44.12
    >>Talk to |cRXP_FRIENDLY_Fallen Skyborne|r
    .accept 7790 >>Accept River Ends
    .target Fallen Skyborne
    *River Ends: keep it, you turn it in when you go to Argent Wayfinder in Eastern Plaguelands
step
    .goto Eastern Plaguelands,21.54,28.78
    >>Open |cRXP_PICK_Large Termite Mound|r. Loot |cRXP_LOOT_Plagueland Termites|r. You need |cRXP_LOOT_Empty Termite Jar|r for this, which the quest gives you (A Plague Upon Thee)
    .complete 5903,1
    .use 15042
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
    .goto Western Plaguelands,50.76,40.47
    >>Kill |cRXP_ENEMY_Scarlet Knight|r (Unfinished Business)
    .complete 6004,4
    .mob Scarlet Knight
step
    .goto Western Plaguelands,51.70,44.03
    >>Kill |cRXP_ENEMY_Scarlet Hunter|r (Unfinished Business)
    .complete 6004,2
    .mob Scarlet Hunter
step
    .goto Western Plaguelands,44.30,63.25
    >>Go to |cRXP_PICK_Andorhal Tower Three|r and do what the quest asks (All Along the Watchtowers)
    .complete 5097,3
    .use 12815
    .target Andorhal Tower Three
step
    .goto Western Plaguelands,42.33,66.24
    >>Go to |cRXP_PICK_Andorhal Tower Two|r and do what the quest asks (All Along the Watchtowers)
    .complete 5097,2
    .use 12815
    .target Andorhal Tower Two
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
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .turnin 4971 >>Turn in A Matter of Time
    .accept 4972 >>Accept Counting Out Time
    .target Chromie
step
    .goto Western Plaguelands,40.05,71.60
    >>Go to |cRXP_PICK_Andorhal Tower One|r and do what the quest asks (All Along the Watchtowers)
    .complete 5097,1
    .use 12815
    .target Andorhal Tower One
step
    .goto Western Plaguelands,43.42,84.83
    >>Talk to |cRXP_FRIENDLY_Nathaniel Dumah|r
    .turnin 5903 >>Turn in A Plague Upon Thee
    .accept 5904 >>Accept A Plague Upon Thee
    .target Nathaniel Dumah
step
    .goto Western Plaguelands,42.97,84.50
    >>Talk to |cRXP_FRIENDLY_High Priestess MacDonnell|r
    .turnin 5226 >>Turn in Return to Chillwind Camp
    .target High Priestess MacDonnell
step
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r
    .turnin 5097 >>Turn in All Along the Watchtowers
    .accept 5237 >>Accept Mission Accomplished!
    .turnin 5237 >>Turn in Mission Accomplished!
    .accept 5533 >>Accept Scholomance (level 55)
    .target Commander Ashlam Valorfist
    *Scholomance: needed for quests in Scholomance
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r
    .turnin 5533 >>Turn in Scholomance
    .accept 5537 >>Accept Skeletal Fragments (level 55)
    .target Alchemist Arbington
    *Skeletal Fragments: needed for quests in Scholomance
step
    .goto Western Plaguelands,44.60,68.54
    >>Kill |cRXP_ENEMY_Skeletal Acolyte|r, |cRXP_ENEMY_Skeletal Executioner|r or |cRXP_ENEMY_Skeletal Warlord|r (elite, bring help). Loot |cRXP_LOOT_Skeletal Fragments|r (Skeletal Fragments)
    >>Open |cRXP_PICK_Small Lockbox|r. Loot |cRXP_LOOT_Andorhal Watch|r (Counting Out Time)
    .complete 5537,1
    .complete 4972,1
    .mob Skeletal Acolyte
    .mob Skeletal Executioner
    .mob Skeletal Warlord
step
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .turnin 4972 >>Turn in Counting Out Time
    .target Chromie
step
    .goto Western Plaguelands,40.27,52.16
    >>Kill |cRXP_ENEMY_Scarlet Medic|r (Unfinished Business)
    .complete 6004,1
    .mob Scarlet Medic
step
    .goto Western Plaguelands,48.34,31.99
    >>Click |cRXP_PICK_Termite Barrel|r
    .turnin 5904 >>Turn in A Plague Upon Thee
    .accept 6389 >>Accept A Plague Upon Thee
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
step
    .goto Western Plaguelands,53.73,64.66
    >>Talk to |cRXP_FRIENDLY_Mulgris Deepriver|r
    .turnin 4985 >>Turn in The Wildlife Suffers Too
    .accept 4986 >>Accept Glyphed Oaken Branch
    .target Mulgris Deepriver
    *Glyphed Oaken Branch: keep it, you turn it in when you go to Mathrengyl Bearwalker in Darnassus
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r
    .turnin 5537 >>Turn in Skeletal Fragments
    .accept 5538 >>Accept Mold Rhymes With... (level 55)
    .target Alchemist Arbington
    *Mold Rhymes With...: keep it, you turn it in when you go to Krinkle Goodsteel in Tanaris
    *Mold Rhymes With...: needed for quests in Scholomance
step
    .goto Western Plaguelands,43.42,84.83
    >>Talk to |cRXP_FRIENDLY_Nathaniel Dumah|r
    .turnin 6389 >>Turn in A Plague Upon Thee
    .target Nathaniel Dumah
step
    .goto Western Plaguelands,43.61,84.51,0
    >>|cRXP_WARN_The next quests are for level 57 and up. If you're lower, do another zone of your level first|r
    .xp 57
step
    .goto Western Plaguelands,43.61,84.51
    >>Talk to |cRXP_FRIENDLY_Flint Shadowmore|r
    .turnin -6184,1 >>Turn in Flint Shadowmore if you have it
    .turnin -6185,1 >>Turn in The Eastern Plagues if you have it
    .target Flint Shadowmore
    .isOnQuest 6184,6185
step
    .goto Western Plaguelands,43.61,84.51
    >>Talk to |cRXP_FRIENDLY_Flint Shadowmore|r
    .accept 6186 >>Accept The Blightcaller Cometh
    .target Flint Shadowmore
    *The Blightcaller Cometh: keep it, you turn it in when you go to Highlord Bolvar Fordragon in Stormwind City
    *Only if you have done The Eastern Plagues (6185, starts in Western Plaguelands)
    .isQuestTurnedIn 6185
step
    .goto Western Plaguelands,43.45,83.73
    >>Talk to |cRXP_FRIENDLY_Weldon Barov|r
    .accept 5343 >>Accept Barov Family Fortune
    .target Weldon Barov
    *Barov Family Fortune: done inside Scholomance. Pick it up now, finish it with a group
step
    .goto Western Plaguelands,43.45,83.73
    >>Talk to |cRXP_FRIENDLY_Weldon Barov|r
    .accept 5344 >>Accept The Last Barov
    .target Weldon Barov
    .isQuestTurnedIn 5343
step
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r
    .accept 211 >>Accept Alas, Andorhal
    .target Commander Ashlam Valorfist
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r
    .turnin -5801,1 >>Turn in Fire Plume Forged if you have it
    .target Alchemist Arbington
    .isOnQuest 5801
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r
    .accept 5803 >>Accept Araj's Scarab
    .target Alchemist Arbington
    *Araj's Scarab: needed for quests in Scholomance
    *Only if you have done Fire Plume Forged (5801, starts in Tanaris)
    .isQuestTurnedIn 5801
step
    .goto Western Plaguelands,45.27,69.21
    >>Open |cRXP_PICK_Araj's Phylactery|r. Loot |cRXP_LOOT_Araj's Phylactery Shard|r (Alas, Andorhal)
    .complete 211,1
step
    .goto Western Plaguelands,45.27,69.21
    >>Open |cRXP_PICK_Araj's Phylactery|r. Loot |cRXP_LOOT_Araj's Scarab|r (Araj's Scarab)
    .complete 5803,1
    .isOnQuest 5803
step
    .goto Western Plaguelands,39.46,66.76
    >>Talk to |cRXP_FRIENDLY_Chromie|r
    .turnin -5941,1 >>Turn in Return to Chromie if you have it
    .target Chromie
    .isOnQuest 5941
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
    .goto Western Plaguelands,38.20,54.60
    >>Click |cRXP_PICK_Book|r
    .accept 84395 >>Accept Undead Potatoes
step
    .goto Western Plaguelands,38.20,54.60
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Undead Potatoes|r (Undead Potatoes)
    *Undead Potatoes: keep it, you turn it in when you go to Jennea Cannon in Stormwind City
    .complete 84395,1
step
    .goto Tirisfal Glades,83.06,71.60
    >>Kill |cRXP_ENEMY_Alexi Barov|r (elite, bring help). Loot |cRXP_LOOT_Head of Alexi Barov|r (The Last Barov)
    .complete 5344,1
    .mob Alexi Barov
    .isOnQuest 5344
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r
    .turnin 5803 >>Turn in Araj's Scarab
    .target Alchemist Arbington
    .isOnQuest 5803
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r
    .accept 5505 >>Accept The Key to Scholomance
    .target Alchemist Arbington
    *The Key to Scholomance: a quest of Scholomance, done there or close by
    .isQuestTurnedIn 5803
step
    .goto Western Plaguelands,42.66,83.77
    >>Talk to |cRXP_FRIENDLY_Alchemist Arbington|r
    .turnin 5505 >>Turn in The Key to Scholomance
    .target Alchemist Arbington
    .isOnQuest 5505
step
    .goto Western Plaguelands,42.70,84.03
    >>Talk to |cRXP_FRIENDLY_Commander Ashlam Valorfist|r
    .turnin 211 >>Turn in Alas, Andorhal
    .target Commander Ashlam Valorfist
step
    .goto Western Plaguelands,43.45,83.73
    >>Talk to |cRXP_FRIENDLY_Weldon Barov|r
    .turnin 5344 >>Turn in The Last Barov
    .target Weldon Barov
    .isOnQuest 5344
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
    .goto Arathi Highlands,29.30,64.90
    >>Open |cRXP_PICK_Keepsake of Remembrance|r. Loot |cRXP_LOOT_Keepsake of Remembrance|r (The Human, Ras Frostwhisper)
    .complete 5461,1
    .isOnQuest 5461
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
step
    .goto Western Plaguelands,69.41,72.84
    >>Click |cRXP_PICK_Book|r
    .accept 84402 >>Accept Necromancy 101
step
    .goto Western Plaguelands,69.41,72.84
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Necromancy 101|r (Necromancy 101)
    *Necromancy 101: keep it, you turn it in when you go to Jennea Cannon in Stormwind City
    .complete 84402,1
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
]])

-- Source: guides/alliance/zones/51_60_Winterspring.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-60
<< Alliance
#name 51-60 Winterspring (A)
#displayname 51-60 Winterspring
#next 52-60 Eastern Plaguelands (A)

step
    .goto Winterspring,61.92,38.30,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Felnok Steelspring: from Tinkee Steamboil in Burning Steppes
    *The New Springs: from Krakle in Un'Goro Crater
    *Mystery Goo: from Deadwood Cauldron in Felwood
    *To Winterspring!: from Ivy Leafrunner in Felwood
    *Starfall: from Daryn Lightwind in Teldrassil
    *Find Ranshalla: from Erelas Ambersky in Teldrassil
    *Tormented By the Past: from Aurora Skycaller in Eastern Plaguelands
    *Mending Communications: from Sebelia in Mount Hyjal
    *The Dragon's Eye: from Highlord Bolvar Fordragon in Stormwind City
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
    *Return to Tinkee: needed for quests in Blackrock Spire, Scholomance
    .isQuestTurnedIn 4809
step
    .goto Winterspring,61.35,38.97
    >>Talk to |cRXP_FRIENDLY_Gregor Greystone|r
    .accept 6028 >>Accept The Everlook Report
    .accept 6030 >>Accept Duke Nicholas Zverenhoff
    .target Gregor Greystone
    *The Everlook Report: keep it, you turn it in when you go to Argent Officer Pureheart in Western Plaguelands
    *Duke Nicholas Zverenhoff: keep it, you turn it in when you go to Duke Nicholas Zverenhoff in Eastern Plaguelands
step
    .goto Winterspring,61.28,38.98
    >>Talk to |cRXP_FRIENDLY_Jessica Redpath|r
    .accept 5601 >>Accept Sister Pamela
    .target Jessica Redpath
    *Sister Pamela: keep it, you turn it in when you go to Pamela Redpath in Eastern Plaguelands
step
    .goto Winterspring,27.73,34.50
    >>Talk to |cRXP_FRIENDLY_Salfa|r
    .turnin -8465,1 >>Turn in Speak to Salfa if you have it
    .target Salfa
    .isOnQuest 8465
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin -3908,1 >>Turn in It's a Secret to Everybody if you have it
    .target Donova Snowden
    .isOnQuest 3908
step
    .goto Winterspring,31.27,45.16,0
    >>|cRXP_WARN_The next quests are for level 53 and up. If you're lower, do another zone of your level first|r
    .xp 53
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
    .goto Winterspring,27.73,34.50
    >>Talk to |cRXP_FRIENDLY_Salfa|r
    .accept 8464 >>Accept Winterfall Activity
    .target Salfa
step
    .goto Winterspring,51.97,30.39
    >>Talk to |cRXP_FRIENDLY_Wynd Nightchaser|r
    .turnin -5249,1 >>Turn in To Winterspring! if you have it
    .turnin -5250,1 >>Turn in Starfall if you have it
    .accept 5244 >>Accept The Ruins of Kel'Theril
    .target Wynd Nightchaser
step
    .goto Winterspring,52.14,30.43
    >>Talk to |cRXP_FRIENDLY_Jaron Stoneshaper|r
    .turnin 5244 >>Turn in The Ruins of Kel'Theril
    .accept 5245 >>Accept Troubled Spirits of Kel'Theril
    .target Jaron Stoneshaper
step
    .goto Winterspring,55.14,42.98
    >>Open |cRXP_PICK_Highborne Relic Fragment|r. Loot |cRXP_LOOT_First Relic Fragment|r. You need |cRXP_LOOT_Jaron's Pick|r for this, which the quest gives you (Troubled Spirits of Kel'Theril)
    .complete 5245,1
    .use 12891
step
    .goto Winterspring,56.14,44.36
    >>Talk to |cRXP_FRIENDLY_Remorseful Highborne|r
    .turnin -5248,1 >>Turn in Tormented By the Past if you have it
    .target Remorseful Highborne
    .isOnQuest 5248
step
    .goto Winterspring,56.14,44.36
    >>Talk to |cRXP_FRIENDLY_Remorseful Highborne|r
    .accept 5252 >>Accept Remorseful Highborne
    .target Remorseful Highborne
    *Only if you have done Tormented By the Past (5248, starts in Eastern Plaguelands)
    .isQuestTurnedIn 5248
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
    .goto Winterspring,67.13,36.24
    >>Kill |cRXP_ENEMY_Winterfall Ursa|r, |cRXP_ENEMY_Winterfall Den Watcher|r or |cRXP_ENEMY_Winterfall Shaman|r until you get |cRXP_LOOT_Empty Firewater Flask|r, then use it to start the quest
    .mob Winterfall Ursa
    .mob Winterfall Den Watcher
    .mob Winterfall Shaman
    .collect 12771,1,5083
    .use 12771
    .accept 5083 >>Accept Winterfall Firewater
step
    .goto Winterspring,67.08,43.39
    >>Kill |cRXP_ENEMY_Ice Thistle Yeti|r. Loot |cRXP_LOOT_Thick Yeti Fur|r (Are We There, Yeti?)
    .complete 3783,1
    .mob Ice Thistle Yeti
step
    .goto Winterspring,60.88,37.62
    >>Talk to |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .turnin 3783 >>Turn in Are We There, Yeti?
    .accept 977 >>Accept Are We There, Yeti?
    .target Umi Rumplesnicker
step
    .goto Winterspring,51.97,30.39
    >>Talk to |cRXP_FRIENDLY_Wynd Nightchaser|r
    .turnin 5252 >>Turn in Remorseful Highborne
    .target Wynd Nightchaser
    .isOnQuest 5252
step
    .goto Winterspring,51.97,30.39
    >>Talk to |cRXP_FRIENDLY_Wynd Nightchaser|r
    .accept 5253 >>Accept The Crystal of Zin-Malor
    .target Wynd Nightchaser
    *The Crystal of Zin-Malor: keep it, you turn it in when you go to Arch Druid Fandral Staghelm in Darnassus
    .isQuestTurnedIn 5252
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 6603 >>Turn in Trouble in Winterspring!
    .turnin 5083 >>Turn in Winterfall Firewater
    .accept 5082 >>Accept Threat of the Winterfall
    .accept 5084 >>Accept Falling to Corruption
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
    .goto Winterspring,53.31,43.44
    >>Open |cRXP_PICK_Highborne Relic Fragment|r. Loot |cRXP_LOOT_Third Relic Fragment|r. You need |cRXP_LOOT_Jaron's Pick|r for this, which the quest gives you (Troubled Spirits of Kel'Theril)
    .complete 5245,3
    .use 12891
step
    .goto Winterspring,61.32,36.90
    >>Talk to |cRXP_FRIENDLY_Nami|r
    .turnin -92008,1 >>Turn in Premiere Parts if you have it
    .target Nami
    .isOnQuest 92008
step
    .goto Winterspring,66.97,34.49
    >>Kill |cRXP_ENEMY_Winterfall Den Watcher|r (Winterfall Activity, Threat of the Winterfall)
    .complete 8464,2
    .complete 5082,2
    .mob Winterfall Den Watcher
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
    .goto Winterspring,59.82,74.25
    >>Discover Darkwhisper Gorge (Strange Sources)
    .complete 4842,1
    .isOnQuest 4842
step
    .goto Un'Goro Crater,43.66,9.37
    >>Go to |cRXP_PICK_Quixxil|r and do what the quest asks (Are We There, Yeti?)
    .complete 5163,3
    .use 12928
    .target Quixxil
step
    .goto Tanaris,51.06,26.87
    >>Talk to |cRXP_FRIENDLY_Sprinkle|r or do what the quest asks there (Are We There, Yeti?)
    .complete 5163,2
    .use 12928
    .target Sprinkle
step
    .goto Burning Steppes,65.24,24.00
    >>Talk to |cRXP_FRIENDLY_Tinkee Steamboil|r
    .turnin 4810 >>Turn in Return to Tinkee
    .target Tinkee Steamboil
    .isOnQuest 4810
step
    .goto Felwood,48.91,24.66
    >>Kill |cRXP_ENEMY_Toxic Horror|r. Loot |cRXP_LOOT_Toxic Horror Droplet|r (Toxic Horrors)
    .complete 5086,1
    .mob Toxic Horror
    .isOnQuest 5086
step
    .goto Winterspring,27.69,44.06
    >>Talk to |cRXP_FRIENDLY_Wennzut Togglespring|r
    .accept 92094 >>Accept Rocket Gnomes
    .target Wennzut Togglespring
    *Rocket Gnomes: keep it, you turn it in when you go to Fenwick Togglespring in Mount Hyjal
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 4842 >>Turn in Strange Sources
    .target Donova Snowden
    .isOnQuest 4842
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5082 >>Turn in Threat of the Winterfall
    .target Donova Snowden
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5086 >>Turn in Toxic Horrors
    .target Donova Snowden
    .isOnQuest 5086
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .accept 5087 >>Accept Winterfall Runners
    .target Donova Snowden
    .isQuestTurnedIn 5086
step
    .goto Winterspring,27.73,34.50
    >>Talk to |cRXP_FRIENDLY_Salfa|r
    .turnin 8464 >>Turn in Winterfall Activity
    .target Salfa
step
    .goto Winterspring,27.96,34.52
    >>Kill |cRXP_ENEMY_Winterfall Runner|r. Loot |cRXP_LOOT_Winterfall Crate|r (Winterfall Runners)
    .complete 5087,1
    .mob Winterfall Runner
    .isOnQuest 5087
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5087 >>Turn in Winterfall Runners
    .target Donova Snowden
    .isOnQuest 5087
step
    .goto Winterspring,50.88,41.71
    >>Open |cRXP_PICK_Highborne Relic Fragment|r. Loot |cRXP_LOOT_Second Relic Fragment|r. You need |cRXP_LOOT_Jaron's Pick|r for this, which the quest gives you (Troubled Spirits of Kel'Theril)
    .complete 5245,2
    .use 12891
step
    .goto Winterspring,52.42,41.50
    >>Open |cRXP_PICK_Highborne Relic Fragment|r. Loot |cRXP_LOOT_Fourth Relic Fragment|r. You need |cRXP_LOOT_Jaron's Pick|r for this, which the quest gives you (Troubled Spirits of Kel'Theril)
    *Troubled Spirits of Kel'Theril: keep it, you turn it in when you go to Aurora Skycaller in Eastern Plaguelands
    .complete 5245,4
    .use 12891
step
    .goto Winterspring,60.88,37.62
    >>Talk to |cRXP_FRIENDLY_Umi Rumplesnicker|r
    .turnin 5163 >>Turn in Are We There, Yeti?
    .target Umi Rumplesnicker
step
    .goto Winterspring,60.75,37.78,0
    >>|cRXP_WARN_The next quests are for level 56 and up. If you're lower, do another zone of your level first|r
    .xp 56
step
    .goto Winterspring,60.75,37.78
    >>Talk to |cRXP_FRIENDLY_Evie Whirlbrew|r
    .accept 92859 >>Accept Shroud of the Winter Wilds
    .target Evie Whirlbrew
step
    .goto Winterspring,61.12,38.43
    >>Talk to |cRXP_FRIENDLY_Harlo Wigglesworth|r
    .accept 6604 >>Accept Enraged Wildkin
    .target Harlo Wigglesworth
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
    .goto Winterspring,69.56,38.31
    >>Kill |cRXP_ENEMY_High Chief Winterfall|r until you get |cRXP_LOOT_Crudely-written Log|r, then use it to start the quest
    .mob High Chief Winterfall
    .collect 12842,1,5123
    .use 12842
    .accept 5123 >>Accept The Final Piece
    .isQuestTurnedIn 5087
step
    .goto Winterspring,58.58,21.52
    >>Kill |cRXP_ENEMY_Chillwind Ravager|r. Loot |cRXP_LOOT_Chillwind Chimaera Fur|r (Shroud of the Winter Wilds)
    .complete 92859,1
    .mob Chillwind Ravager
step
    .goto Winterspring,52.14,30.43
    >>Talk to |cRXP_FRIENDLY_Jaron Stoneshaper|r
    .turnin 6604 >>Turn in Enraged Wildkin
    .accept 4861 >>Accept Enraged Wildkin
    .target Jaron Stoneshaper
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .accept 5121 >>Accept High Chief Winterfall
    .target Donova Snowden
    .isQuestTurnedIn 5087
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5123 >>Turn in The Final Piece
    .target Donova Snowden
    .isOnQuest 5123
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .accept 5128 >>Accept Words of the High Chief
    .target Donova Snowden
    *Words of the High Chief: keep it, you turn it in when you go to Kelek Skykeeper in Felwood
    .isQuestTurnedIn 5123
step
    .goto Winterspring,54.55,51.20
    >>Talk to |cRXP_FRIENDLY_Haleh|r
    .turnin -6501,1 >>Turn in The Dragon's Eye if you have it
    .target Haleh
    .isOnQuest 6501
step
    .goto Winterspring,54.55,51.20
    >>Talk to |cRXP_FRIENDLY_Haleh|r
    .accept 6502 >>Accept Drakefire Amulet
    .target Haleh
    *Drakefire Amulet: done inside Blackrock Spire. Pick it up now, finish it with a group
    *Only if you have done The Dragon's Eye (6501, starts in Stormwind City)
    .isQuestTurnedIn 6501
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
    .goto Winterspring,58.99,59.79
    >>Click |cRXP_PICK_Damaged Crate|r
    .turnin 4861 >>Turn in Enraged Wildkin
    .accept 4863 >>Accept Enraged Wildkin
step
    .goto Winterspring,60.28,58.80
    >>Kill |cRXP_ENEMY_Winterspring Screecher|r. Loot |cRXP_LOOT_Winterspring Owl Feather|r (Shroud of the Winter Wilds)
    .complete 92859,2
    .mob Winterspring Screecher
step
    .goto Winterspring,61.44,60.68
    >>Click |cRXP_PICK_Jaron's Wagon|r
    .turnin 4863 >>Turn in Enraged Wildkin
    .accept 4864 >>Accept Enraged Wildkin
step
    .goto Winterspring,61.41,60.73
    >>Open |cRXP_PICK_Jaron's Supplies|r. Loot |cRXP_LOOT_Jaron's Supplies|r (Enraged Wildkin)
    .complete 4864,1
step
    .goto Winterspring,63.07,59.48
    >>Talk to |cRXP_FRIENDLY_Ranshalla|r
    .turnin -979,1 >>Turn in Find Ranshalla if you have it
    .target Ranshalla
    .isOnQuest 979
step
    .goto Winterspring,63.07,59.48
    >>Talk to |cRXP_FRIENDLY_Ranshalla|r
    .accept 4901 >>Accept Guardians of the Altar
    .target Ranshalla
    *Only if you have done Find Ranshalla (979, starts in Teldrassil)
    .isQuestTurnedIn 979
step
    .goto Winterspring,62.78,68.28
    >>Open |cRXP_PICK_Frostmaul Shards|r. Loot |cRXP_LOOT_Frostmaul Shards|r (Luck Be With You)
    .complete 969,1
step
    .goto Winterspring,64.85,63.73
    >>Discover the secret of the Altar of Elune (Guardians of the Altar)
    *Guardians of the Altar: keep it, you turn it in when you go to Erelas Ambersky in Teldrassil
    .complete 4901,1
    .isOnQuest 4901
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
    .goto Winterspring,61.63,38.61
    >>Talk to |cRXP_FRIENDLY_Felnok Steelspring|r
    .accept 4907 >>Accept Tinkee Steamboil (level 57)
    .target Felnok Steelspring
    *Tinkee Steamboil: keep it, you turn it in when you go to Tinkee Steamboil in Burning Steppes
    *Tinkee Steamboil: a quest of Blackrock Spire, done there or close by
    .isQuestTurnedIn 4810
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
    *Ka-Boom!: keep it, you turn it in when you go to Jennea Cannon in Stormwind City
    .complete 84399,1
step
    .goto Winterspring,61.32,36.90
    >>Talk to |cRXP_FRIENDLY_Nami|r
    .turnin -84138,1 >>Turn in Frosty Favors if you have it
    .target Nami
    .isOnQuest 84138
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
    .turnin -84211,1 >>Turn in Poacher's Den if you have it
    .target Nami
    .isOnQuest 84211
step
    .goto Winterspring,64.77,20.84
    >>Kill |cRXP_ENEMY_Moontouched Owlbeast|r, |cRXP_ENEMY_Berserk Owlbeast|r or |cRXP_ENEMY_Crazed Owlbeast|r. Loot |cRXP_LOOT_Blue-feathered Amulet|r (Enraged Wildkin)
    .complete 4864,2
    .mob Moontouched Owlbeast
    .mob Berserk Owlbeast
    .mob Crazed Owlbeast
step
    .goto Winterspring,52.14,30.43
    >>Talk to |cRXP_FRIENDLY_Jaron Stoneshaper|r
    .turnin 4864 >>Turn in Enraged Wildkin
    .target Jaron Stoneshaper
step
    .goto Winterspring,31.27,45.16
    >>Talk to |cRXP_FRIENDLY_Donova Snowden|r
    .turnin 5121 >>Turn in High Chief Winterfall
    .target Donova Snowden
    .isOnQuest 5121
step
    .goto Winterspring,54.55,51.20,0
    >>|cRXP_WARN_The next quests are for level 60 and up. If you're lower, do another zone of your level first|r
    .xp 60
step
    .goto Winterspring,54.55,51.20
    >>Use |cRXP_LOOT_Head of Onyxia|r from the quest before to start the next one
    .use 18423
    .accept 7495 >>Accept Victory for the Alliance
    *Victory for the Alliance: keep it, you turn it in when you go to Highlord Bolvar Fordragon in Stormwind City
    .isQuestTurnedIn 6502
]])

-- Source: guides/alliance/zones/52_60_Eastern_Plaguelands.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-60
<< Alliance
#name 52-60 Eastern Plaguelands (A)
#displayname 52-60 Eastern Plaguelands

step
    .goto Eastern Plaguelands,71.66,49.94,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Lost Tablets of Mosh'aru: level 55, from Prospector Ironboot in Tanaris
    *The Eastern Plagues: level 57, from Flint Shadowmore in Western Plaguelands
    *Order Must Be Restored: level 57, from Highlord Bolvar Fordragon in Stormwind City
    *Little Pamela: from Marlene Redpath in Western Plaguelands
    *Sister Pamela: from Jessica Redpath in Winterspring
    *Brother Carlin: from Chromie in Western Plaguelands
    *Troubled Spirits of Kel'Theril: from Jaron Stoneshaper in Winterspring
    *River Ends: from Fallen Skyborne in Western Plaguelands
    *The Dying, Ras Frostwhisper: from Magistrate Marduke in Western Plaguelands
    *Leonid Barthalomew: from Tinkee Steamboil in Burning Steppes
    +On my way
step
    .goto Eastern Plaguelands,69.93,53.72
    >>Talk to |cRXP_FRIENDLY_Caretaker Alen|r
    .accept 6021 >>Accept Zaeldarr the Outcast
    .target Caretaker Alen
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
    .goto Eastern Plaguelands,46.49,16.03
    >>Talk to |cRXP_FRIENDLY_Aurora Skycaller|r
    .turnin -5245,1 >>Turn in Troubled Spirits of Kel'Theril if you have it
    .target Aurora Skycaller
    .isOnQuest 5245
step
    .goto Eastern Plaguelands,46.49,16.03
    >>Talk to |cRXP_FRIENDLY_Aurora Skycaller|r
    .accept 5246 >>Accept Fragments of the Past (level 53)
    .target Aurora Skycaller
    *Only if you have done Troubled Spirits of Kel'Theril (5245, starts in Winterspring)
    .isQuestTurnedIn 5245
step
    .goto Eastern Plaguelands,44.34,41.18
    >>Open |cRXP_PICK_Horgus' Skull|r. Loot |cRXP_LOOT_Skull of Horgus|r (Villains of Darrowshire)
    .complete 5181,1
    .isOnQuest 5181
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
    .goto Eastern Plaguelands,31.15,77.98,0
    >>Get |cRXP_LOOT_Pamela's Doll|r. Check the quest log for where (Pamela's Doll)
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
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5542 >>Accept Demon Dogs
    .accept 5543 >>Accept Blood Tinged Skies
    .accept 5544 >>Accept Carrion Grubbage
    .target Tirion Fordring
    *Demon Dogs: needed for quests in Stratholme
    *Blood Tinged Skies: needed for quests in Stratholme
    *Carrion Grubbage: needed for quests in Stratholme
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
    .goto Eastern Plaguelands,5.83,45.57
    >>Kill |cRXP_ENEMY_Plaguehound Runt|r (Demon Dogs)
    .complete 5542,1
    .mob Plaguehound Runt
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
    .goto Azshara,41.51,52.54
    >>Open |cRXP_PICK_Sacred Highborne Writings|r. Loot |cRXP_LOOT_Sacred Highborne Writings|r (Fragments of the Past)
    .complete 5246,1
    .isOnQuest 5246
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
    .goto Eastern Plaguelands,59.53,53.87
    >>Kill |cRXP_ENEMY_Plaguehound|r (Demon Dogs)
    .complete 5542,2
    .mob Plaguehound
step
    .goto Eastern Plaguelands,51.72,58.32
    >>Go to |cRXP_PICK_Darrowshire Spirit|r and do what the quest asks (Defenders of Darrowshire)
    .complete 5211,1
    .target Darrowshire Spirit
step
    .goto Eastern Plaguelands,47.07,65.34
    >>Kill |cRXP_ENEMY_Plaguebat|r (Blood Tinged Skies)
    .complete 5543,1
    .mob Plaguebat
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
    .goto Eastern Plaguelands,46.49,16.03
    >>Talk to |cRXP_FRIENDLY_Aurora Skycaller|r
    .turnin 5246 >>Turn in Fragments of the Past
    .target Aurora Skycaller
    .isOnQuest 5246
step
    .goto Eastern Plaguelands,46.49,16.03
    >>Talk to |cRXP_FRIENDLY_Aurora Skycaller|r
    .accept 5247 >>Accept Fragments of the Past (level 53)
    .target Aurora Skycaller
    .isQuestTurnedIn 5246
step
    .goto Eastern Plaguelands,50.92,11.48,0
    >>Get |cRXP_LOOT_Crystal Restore|r. Check the quest log for where (Fragments of the Past)
    >>Bring |cRXP_LOOT_Enchanted Thorium Bar|r: from the auction house, a vendor or a profession (Fragments of the Past)
    .complete 5247,2
    .complete 5247,1
    .isOnQuest 5247
step
    .goto Eastern Plaguelands,50.92,11.48
    >>Talk to |cRXP_FRIENDLY_Adon|r
    .turnin 98109 >>Turn in Bleeding Edge
    .target Adon
    .isOnQuest 98109
step
    .goto Eastern Plaguelands,50.92,11.48
    >>Talk to |cRXP_FRIENDLY_Adon|r
    .accept 97987 >>Accept Stormwind's High Order (level 53)
    .target Adon
    *Stormwind's High Order: keep it, you turn it in when you go to Saera Wirraway in Stormwind City
    .isQuestTurnedIn 98109
step
    .goto Feralas,58.94,35.97
    >>Open |cRXP_PICK_Dire Pool|r. Loot |cRXP_LOOT_Vial of Dire Water|r. You need |cRXP_LOOT_Empty Water Vial|r for this, which the quest gives you (Fragments of the Past)
    .complete 5247,3
    .use 16974
    .isOnQuest 5247
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5542 >>Turn in Demon Dogs
    .turnin 5543 >>Turn in Blood Tinged Skies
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
    .goto Eastern Plaguelands,46.49,16.03
    >>Talk to |cRXP_FRIENDLY_Aurora Skycaller|r
    .turnin 5247 >>Turn in Fragments of the Past
    .target Aurora Skycaller
    .isOnQuest 5247
step
    .goto Eastern Plaguelands,46.49,16.03,0
    >>|cRXP_WARN_The next quests are for level 55 and up. If you're lower, do another zone of your level first|r
    .xp 55
step
    .goto Eastern Plaguelands,46.49,16.03
    >>Talk to |cRXP_FRIENDLY_Aurora Skycaller|r
    .accept 5248 >>Accept Tormented By the Past
    .target Aurora Skycaller
    *Tormented By the Past: keep it, you turn it in when you go to Remorseful Highborne in Winterspring
    .isQuestTurnedIn 5247
step
    .goto Eastern Plaguelands,69.93,53.72
    >>Talk to |cRXP_FRIENDLY_Caretaker Alen|r
    .accept 5281 >>Accept The Restless Souls
    .target Caretaker Alen
    *The Restless Souls: needed for quests in Stratholme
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
    .goto Eastern Plaguelands,71.70,50.04
    >>Talk to |cRXP_FRIENDLY_Carlin Redpath|r
    .accept 5206 >>Accept Marauders of Darrowshire
    .target Carlin Redpath
    .isQuestTurnedIn 5168
step
    .goto Eastern Plaguelands,71.70,50.04,0
    >>Get |cRXP_LOOT_Resonating Skull|r. Check the quest log for where (Marauders of Darrowshire)
    .complete 5206,1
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
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    .turnin -5462,1 >>Turn in The Dying, Ras Frostwhisper if you have it
    .accept 5243 >>Accept Houses of the Holy
    .target Leonid Barthalomew the Revered
    *Houses of the Holy: done inside Stratholme. Pick it up now, finish it with a group
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    .accept 5463 >>Accept Menethil's Gift (level 57)
    .target Leonid Barthalomew the Revered
    *Menethil's Gift: a quest of Stratholme, done there or close by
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
    .accept 5531 >>Accept Betina Bigglezink (level 57)
    .target Leonid Barthalomew the Revered
    *Betina Bigglezink: needed for quests in Scholomance
    *Only if you have done Leonid Barthalomew (5522, starts in Burning Steppes)
    .isQuestTurnedIn 5522
step
    .goto Eastern Plaguelands,70.88,48.43
    >>Talk to |cRXP_FRIENDLY_Smokey LaRue|r
    .accept 6026 >>Accept That's Asking A Lot
    .accept 5214 >>Accept The Great Ezra Grimm
    .target Smokey LaRue
    *The Great Ezra Grimm: done inside Stratholme. Pick it up now, finish it with a group
step
    .goto Eastern Plaguelands,70.88,48.43,0
    >>Bring |cRXP_LOOT_Unstable Trigger|r: from the auction house, a vendor or a profession (That's Asking A Lot)
    >>Bring |cRXP_LOOT_Hi-Explosive Bomb|r: from the auction house, a vendor or a profession (That's Asking A Lot)
    >>Bring |cRXP_LOOT_Golden Rod|r: from the auction house, a vendor or a profession (That's Asking A Lot)
    >>Bring |cRXP_LOOT_Thorium Bar|r: from the auction house, a vendor or a profession (That's Asking A Lot)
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
    .goto Eastern Plaguelands,47.30,42.23
    >>Click |cRXP_PICK_Book|r
    .accept 84400 >>Accept The Knight and the Lady
step
    .goto Eastern Plaguelands,47.30,42.23
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_The Knight and the Lady|r (The Knight and the Lady)
    *The Knight and the Lady: keep it, you turn it in when you go to Jennea Cannon in Stormwind City
    .complete 84400,1
step
    .goto Eastern Plaguelands,26.43,15.13
    >>Click |cRXP_PICK_Book|r
    .accept 84401 >>Accept Scourge: Undead Menace or Misunderstood?
step
    .goto Eastern Plaguelands,26.43,15.13
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_Scourge: Undead Menace or Misunderstood?|r (Scourge: Undead Menace or Misunderstood?)
    *Scourge: Undead Menace or Misunderstood?: keep it, you turn it in when you go to Jennea Cannon in Stormwind City
    .complete 84401,1
step
    .goto Eastern Plaguelands,24.73,17.85
    >>Go to |cRXP_PICK_Scourge Structure|r and do what the quest asks (When Smokey Sings, I Get Violent)
    .complete 6041,1
    .use 15736
    .target Scourge Structure
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Enter Stratholme with a group|r
    >>Click |cRXP_PICK_Menethil's Gift|r
    .turnin 5463 >>Turn in Menethil's Gift
    .isOnQuest 5463
step
    .goto Eastern Plaguelands,26.52,10.36
    >>|cRXP_WARN_Enter Stratholme with a group|r
    >>Click |cRXP_PICK_Menethil's Gift|r
    .accept 5464 >>Accept Menethil's Gift (level 57)
    *Menethil's Gift: needed for quests in Scholomance
    .isQuestTurnedIn 5463
step
    .goto Eastern Plaguelands,11.36,26.60
    >>Talk to |cRXP_FRIENDLY_Egan|r
    .turnin 5281 >>Turn in The Restless Souls
    .accept 5282 >>Accept The Restless Souls
    .target Egan
    *The Restless Souls: done inside Stratholme. Pick it up now, finish it with a group
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin -5848,1 >>Turn in Of Love and Family if you have it
    .accept 5845 >>Accept Of Lost Honor
    .target Tirion Fordring
    *Of Lost Honor: needed for quests in Stratholme
step
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .accept 5861 >>Accept Find Myranda
    .target Tirion Fordring
    *Find Myranda: keep it, you turn it in when you go to Myranda the Hag in Western Plaguelands
    *Only if you have done Of Love and Family (5848, starts in Western Plaguelands)
    .isQuestTurnedIn 5848
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Kill |cRXP_ENEMY_Nathanos Blightcaller|r (elite, bring help) (The Eastern Plagues)
    +The Eastern Plagues: part 4 done
    .mob Nathanos Blightcaller
    .isOnQuest 6185
step
    .goto Eastern Plaguelands,22.23,63.51
    >>Kill |cRXP_ENEMY_Nathanos Blightcaller|r (elite, bring help) (Order Must Be Restored)
    *Order Must Be Restored: keep it, you turn it in when you go to Highlord Bolvar Fordragon in Stormwind City
    .complete 6187,1
    .mob Nathanos Blightcaller
    .isOnQuest 6187
step
    .goto Eastern Plaguelands,22.49,63.58
    >>The Blightcaller Uncovered (The Eastern Plagues)
    >>Open |cRXP_PICK_Mangled Human Remains|r. Loot |cRXP_LOOT_SI:7 Insignia (Fredo)|r (The Eastern Plagues)
    >>Open |cRXP_PICK_Mangled Human Remains|r. Loot |cRXP_LOOT_SI:7 Insignia (Turyen)|r (The Eastern Plagues)
    *The Eastern Plagues has more parts after this
    +Done here
    .isOnQuest 6185
step
    .goto Eastern Plaguelands,24.28,68.11
    >>Open |cRXP_PICK_Mangled Human Remains|r. Loot |cRXP_LOOT_SI:7 Insignia (Rutger)|r (The Eastern Plagues)
    *The Eastern Plagues: keep it, you turn it in when you go to Flint Shadowmore in Western Plaguelands
    .complete 6185,1
    .complete 6185,2
    .complete 6185,3
    .complete 6185,4
    .complete 6185,5
    .isOnQuest 6185
step
    .goto Eastern Plaguelands,22.90,72.96
    >>Click |cRXP_PICK_Torn Scroll|r
    .accept 6024 >>Accept Hameya's Plea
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
    .accept 5529 >>Accept Plagued Hatchlings
    .target Betina Bigglezink
    *Plagued Hatchlings: done inside Scholomance. Pick it up now, finish it with a group
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r
    .turnin 5531 >>Turn in Betina Bigglezink
    .target Betina Bigglezink
    .isOnQuest 5531
step
    .goto Eastern Plaguelands,71.66,49.94
    >>Talk to |cRXP_FRIENDLY_Betina Bigglezink|r
    .accept 4771 >>Accept Dawn's Gambit (level 57)
    .target Betina Bigglezink
    *Dawn's Gambit: done inside Scholomance. Pick it up now, finish it with a group
    .isQuestTurnedIn 5531
step
    .goto Eastern Plaguelands,71.96,48.41
    >>Click |cRXP_PICK_The Argent Hold|r
    .turnin 5265 >>Turn in The Argent Hold
    .isOnQuest 5265
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    .turnin 5464 >>Turn in Menethil's Gift
    .target Leonid Barthalomew the Revered
    .isOnQuest 5464
step
    .goto Eastern Plaguelands,71.89,48.29
    >>Talk to |cRXP_FRIENDLY_Leonid Barthalomew the Revered|r
    .accept 5465 >>Accept Soulbound Keepsake (level 57)
    .target Leonid Barthalomew the Revered
    *Soulbound Keepsake: keep it, you turn it in when you go to Magistrate Marduke in Western Plaguelands
    *Soulbound Keepsake: needed for quests in Scholomance
    .isQuestTurnedIn 5464
step
    .goto Eastern Plaguelands,71.86,48.27
    >>Click |cRXP_PICK_Book|r
    .accept 84398 >>Accept A Study of the Light
step
    .goto Eastern Plaguelands,71.86,48.27
    >>Open |cRXP_PICK_Book|r. Loot |cRXP_LOOT_A Study of the Light|r (A Study of the Light)
    *A Study of the Light: keep it, you turn it in when you go to Jennea Cannon in Stormwind City
    .complete 84398,1
step
    .goto Eastern Plaguelands,70.88,48.43
    >>Talk to |cRXP_FRIENDLY_Smokey LaRue|r
    .turnin 6041 >>Turn in When Smokey Sings, I Get Violent
    .target Smokey LaRue
step
    .goto Eastern Plaguelands,62.53,26.81
    >>Open |cRXP_PICK_Symbol of Lost Honor|r. Loot |cRXP_LOOT_Symbol of Lost Honor|r (Of Lost Honor)
    .complete 5845,1
step
    .goto Eastern Plaguelands,61.96,11.11
    >>Kill |cRXP_ENEMY_Infiltrator Hameya|r. Loot |cRXP_LOOT_Hameya's Key|r (Hameya's Plea)
    .complete 6024,1
    .mob Infiltrator Hameya
step
    .goto Eastern Plaguelands,63.76,10.22
    >>Open |cRXP_PICK_Fourth Mosh'aru Tablet|r. Loot |cRXP_LOOT_Fourth Mosh'aru Tablet|r (The Lost Tablets of Mosh'aru)
    >>Open |cRXP_PICK_Third Mosh'aru Tablet|r. Loot |cRXP_LOOT_Third Mosh'aru Tablet|r (The Lost Tablets of Mosh'aru)
    *The Lost Tablets of Mosh'aru: keep it, you turn it in when you go to Prospector Ironboot in Tanaris
    .complete 5065,2
    .complete 5065,1
    .isOnQuest 5065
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
    .goto Eastern Plaguelands,5.16,35.57
    >>Talk to |cRXP_FRIENDLY_Tirion Fordring|r
    .turnin 5845 >>Turn in Of Lost Honor
    .accept 5846 >>Accept Of Love and Family
    .target Tirion Fordring
    *Of Love and Family: keep it, you turn it in when you go to Artist Renfray in Western Plaguelands
    *Of Love and Family: needed for quests in Stratholme
step
    .goto Eastern Plaguelands,23.58,73.79
    >>Click |cRXP_PICK_Mound of Dirt|r
    .turnin 6024 >>Turn in Hameya's Plea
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
]])

-- Source: guides/alliance/zones/54_60_Moonglade.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-60
<< Alliance
#name 54-60 Moonglade (A)
#displayname 54-60 Moonglade

step
    .goto Moonglade,51.69,45.10,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Rabine Saturna: from Mathrengyl Bearwalker in Darnassus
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
    .turnin -6762,1 >>Turn in Rabine Saturna if you have it
    .accept 5527 >>Accept A Reliquary of Purity (level 56)
    .target Rabine Saturna
    *A Reliquary of Purity: needed for quests in Dire Maul
step
    .goto Moonglade,51.69,45.10
    >>Talk to |cRXP_FRIENDLY_Rabine Saturna|r
    .accept 1124 >>Accept Wasteland
    .target Rabine Saturna
    *Wasteland: keep it, you turn it in when you go to Layo Starstrike in Silithus
    *Only if you have done Rabine Saturna (6762, starts in Darnassus)
    .isQuestTurnedIn 6762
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

-- Source: guides/alliance/zones/54_60_Mount_Hyjal.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-60
<< Alliance
#name 54-60 Mount Hyjal (A)
#displayname 54-60 Mount Hyjal

step
    .goto 2482,73.34,81.88,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *The Pact: from Dendrite Starblaze in Moonglade
    +On my way
step
    .goto 2482,22.51,48.64
    >>Click |cRXP_PICK_Unmarked Grave|r
    .accept 90702 >>Accept Disturbed Grave
step
    .goto 2482,23.14,51.53
    >>Kill |cRXP_ENEMY_Fleshflay Ravener|r or |cRXP_ENEMY_Fleshflayer Ravener|r. Loot |cRXP_LOOT_Ring of the Fallen Soldier|r (Disturbed Grave)
    .complete 90702,1
    .mob Fleshflay Ravener
    .mob Fleshflayer Ravener
step
    .goto 2482,15.64,49.99
    >>Talk to |cRXP_FRIENDLY_Hnaz Blunderflame|r
    .accept 92433 >>Accept Now We're Cooking
    .target Hnaz Blunderflame
step
    .goto 2482,15.64,49.99,0
    >>Bring |cRXP_LOOT_Savory Stag Sliders|r: from the auction house, a vendor or a profession (Now We're Cooking)
    .complete 92433,1
step
    .goto 2482,15.64,49.99
    >>Talk to |cRXP_FRIENDLY_Hnaz Blunderflame|r
    .turnin 92433 >>Turn in Now We're Cooking
    .accept 95027 >>Accept Feathers in Flight
    .target Hnaz Blunderflame
step
    .goto 2482,15.93,52.72
    >>Talk to |cRXP_FRIENDLY_Mirt|r
    .accept 96674 >>Accept Ewe Wandered Off
    .target Mirt
step
    .goto 2482,15.67,54.66
    >>Talk to |cRXP_FRIENDLY_Sefira Everbright|r
    .turnin -91882,1 >>Turn in The Grand Alliance if you have it
    .turnin 90702 >>Turn in Disturbed Grave
    .accept 92449 >>Accept Blight No More
    .target Sefira Everbright
step
    .goto 2482,20.35,59.30
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .accept 92100 >>Accept Anywhere But Here
    .target Veteran of the Third War
step
    .goto 2482,18.78,62.01
    >>Talk to |cRXP_FRIENDLY_Eluneth|r
    .accept 90865 >>Accept Eyes of the Watchers
    .target Eluneth
step
    .goto 2482,19.40,62.70
    >>Click |cRXP_PICK_Loose Cog|r
    .accept 94479 >>Accept One Person's Trash
step
    .goto 2482,20.56,71.73
    >>Talk to |cRXP_FRIENDLY_Brerufa|r
    .accept 93952 >>Accept Balance Through Strength
    .target Brerufa
step
    .goto 2482,20.16,77.99
    >>Talk to |cRXP_FRIENDLY_Fennar Mossmane|r
    .accept 93828 >>Accept Herbs of the Hollow
    .target Fennar Mossmane
step
    .goto 2482,20.16,77.99,0
    >>Do what the quest log asks (Herbs of the Hollow)
    +Herbs of the Hollow: done
step
    .goto 2482,20.16,77.99
    >>Talk to |cRXP_FRIENDLY_Fennar Mossmane|r
    .turnin 93828 >>Turn in Herbs of the Hollow
    .accept 93830 >>Accept Water of Hyjal
    .target Fennar Mossmane
step
    .goto 2482,20.16,77.99,0
    >>Get |cRXP_LOOT_Filled Hyjal Waterskin|r. Check the quest log for where (Water of Hyjal)
    .complete 93830,1
step
    .goto 2482,20.16,77.99
    >>Talk to |cRXP_FRIENDLY_Fennar Mossmane|r
    .turnin 93830 >>Turn in Water of Hyjal
    .accept 95273 >>Accept Water of Hyjal
    .target Fennar Mossmane
step
    .goto 2482,21.08,78.51
    >>Talk to |cRXP_FRIENDLY_Dala Fairmaw|r
    .accept 93834 >>Accept Burrow Beetles
    .target Dala Fairmaw
step
    .goto 2482,21.71,78.85
    >>Kill |cRXP_ENEMY_Burrow Beetle|r. Loot |cRXP_LOOT_Burrow Beetle Bits|r (Burrow Beetles)
    .complete 93834,1
    .mob Burrow Beetle
step
    .goto 2482,21.77,78.98
    >>Talk to |cRXP_FRIENDLY_Elder Mistpaw|r
    .accept 93832 >>Accept Shatter the Stonewatchers
    .accept 95107 >>Accept Deeproar Down
    .target Elder Mistpaw
step
    .goto 2482,21.77,79.37
    >>Talk to |cRXP_FRIENDLY_Elder Pinespeaker|r
    .accept 93833 >>Accept Wicked Wisdom
    .target Elder Pinespeaker
step
    .goto 2482,32.85,81.12
    >>Open |cRXP_PICK_Hyjal Owl Nest|r. Loot |cRXP_LOOT_Hyjal Owl Feather|r (Feathers in Flight)
    .complete 95027,1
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
    .goto 2482,53.28,88.72
    >>Open |cRXP_PICK_Untainted Soil|r. Loot |cRXP_LOOT_Untainted Soil|r (Rub Some Dirt In It)
    .complete 91754,1
step
    .goto 2482,48.58,73.54
    >>Talk to |cRXP_FRIENDLY_Felflick|r
    .turnin 95320 >>Turn in A Curious Question
    .accept 95318 >>Accept Taste of Ash
    .target Felflick
step
    .goto 2482,45.75,71.08
    >>Kill |cRXP_ENEMY_Ashen Acolyte|r (Taste of Ash)
    >>Kill |cRXP_ENEMY_Ashen Acolyte|r. Loot |cRXP_LOOT_Fel Ash Experimentation Notes|r (Notation, Notation, Notation)
    .complete 95318,1
    .complete 95317,1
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
    .goto 2482,48.26,85.72,0
    >>Do what the quest log asks (The Experimental Method)
    +The Experimental Method: done
step
    .goto 2482,48.26,85.72
    >>Talk to |cRXP_FRIENDLY_Curious Crow|r
    .turnin 95316 >>Turn in The Experimental Method
    .accept 91881 >>Accept The Western Post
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
    .goto 2482,54.31,63.95
    >>Talk to |cRXP_FRIENDLY_Skylord Omnuron|r
    .accept 91883 >>Accept Spear of the Skylord (level 55)
    .target Skylord Omnuron
step
    .goto 2482,54.48,63.91
    >>Talk to |cRXP_FRIENDLY_Phoebe Highfeather|r
    .accept 96252 >>Accept Tarnished Treasures (level 55)
    .accept 92147 >>Accept Highfeather Helper (level 55)
    .target Phoebe Highfeather
step
    .goto 2482,50.27,57.96
    >>Kill |cRXP_ENEMY_Wormwing Harpy|r, |cRXP_ENEMY_Wormwing Windwitch|r or |cRXP_ENEMY_Zarrat Wormwing|r. Loot |cRXP_LOOT_Wormwing Pinfeather|r (Highfeather Helper)
    >>Kill |cRXP_ENEMY_Zarrat Wormwing|r. Loot |cRXP_LOOT_Omnuron's Spear|r (Spear of the Skylord)
    .complete 92147,1
    .complete 91883,1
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
    >>Open |cRXP_PICK_Tarnished Highfeather Bangle|r. Loot |cRXP_LOOT_Tarnished Highfeather Bangle|r (Tarnished Treasures)
    .complete 96296,1
    .complete 96252,1
step
    .goto 2482,42.07,52.08
    >>Talk to |cRXP_FRIENDLY_Lisbael Highfeather|r
    .accept 96145 >>Accept Past Wing and Claw (level 55)
    .target Lisbael Highfeather
step
    .goto 2482,43.91,37.81
    >>Talk to |cRXP_FRIENDLY_Johun "Punchy" Dillas|r
    .turnin -96676,1 >>Turn in Unsealing Blackthorne Pact if you have it
    .accept 92015 >>Accept Area Denial Skunks
    .target Johun "Punchy" Dillas
step
    .goto 2482,43.07,36.30
    >>Go to |cRXP_PICK_Skunk|r and do what the quest asks (Area Denial Skunks)
    .complete 92015,1
    .target Skunk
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
    .goto 2482,53.27,39.09
    >>Kill |cRXP_ENEMY_Defiling Hound|r. Loot |cRXP_LOOT_Ephemeral Essence|r (Siphoned Ephemeral Essence)
    >>Kill |cRXP_ENEMY_Felguard Sentinel|r (Stemming the Demon Tide)
    .complete 92960,1
    .complete 95793,1
    .mob Defiling Hound
    .mob Felguard Sentinel
step
    .goto 2482,63.32,25.82
    >>Talk to |cRXP_FRIENDLY_Maerion Thaelemaches|r
    .turnin -91877,1 >>Turn in Demon Hunter's Hunter if you have it
    .accept 97009 >>Accept Maerion's Misery (level 56)
    .target Maerion Thaelemaches
step
    .goto 2482,59.85,30.53
    >>Kill |cRXP_ENEMY_Defiling Hound|r. Loot |cRXP_LOOT_Felhound Spike|r (Maerion's Misery)
    .complete 97009,1
    .mob Defiling Hound
step
    .goto 2482,63.32,25.82
    >>Talk to |cRXP_FRIENDLY_Maerion Thaelemaches|r
    .turnin 97009 >>Turn in Maerion's Misery
    .accept 97010 >>Accept Blind Vengeance (level 56)
    .target Maerion Thaelemaches
step
    .goto 2482,68.30,46.71
    >>Talk to |cRXP_FRIENDLY_Marn Euhorn|r
    .accept 92017 >>Accept Cleansing Winds (level 56)
    .target Marn Euhorn
step
    .goto 2482,70.87,51.55
    >>Talk to |cRXP_FRIENDLY_Sebelia|r
    .turnin -93269,1 >>Turn in Top of the Post if you have it
    .accept 93197 >>Accept Mending Communications (level 56)
    .target Sebelia
    *Mending Communications: keep it, you turn it in when you go to Innkeeper Vizzie in Winterspring
step
    .goto 2482,79.85,70.69
    >>Talk to |cRXP_FRIENDLY_Quintus Wainworth|r
    .turnin -92842,1 >>Turn in A Cousin Abroad if you have it
    .accept 96833 >>Accept Venom Maws
    .target Quintus Wainworth
step
    .goto 2482,78.05,72.90
    >>Kill |cRXP_ENEMY_Tainted Hyjal Owl|r or |cRXP_ENEMY_Hyjal Owl|r. Loot |cRXP_LOOT_Intact Owl Body|r (Wicked Wisdom)
    .complete 93833,1
    .mob Tainted Hyjal Owl
    .mob Hyjal Owl
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .turnin 94479 >>Turn in One Person's Trash
    .turnin 96131 >>Turn in An Oldstone But An Old Friend
    .turnin 96833 >>Turn in Venom Maws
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
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .turnin 95568 >>Turn in Seeds for a New Season
    .turnin 95569 >>Turn in Hope for Hatchlings
    .accept 93747 >>Accept Violence Into Verdure
    .turnin 93747 >>Turn in Violence Into Verdure
    .accept 93759 >>Accept The Bounty of Nature
    .target Ketharas
step
    .goto 2482,69.88,72.26
    >>Open |cRXP_PICK_Scarlet Dart Tuber|r. Loot |cRXP_LOOT_Scarlet Dart Tuber|r (The Bounty of Nature)
    .complete 93759,2
step
    .goto 2482,65.82,72.84
    >>Kill |cRXP_ENEMY_Celastrus the Bitter|r (elite, bring help). Loot |cRXP_LOOT_Broken Frond of Celastrus|r (Celastrus the Bitter)
    .complete 91923,1
    .mob Celastrus the Bitter
step
    .goto 2482,64.33,68.91
    >>Kill |cRXP_ENEMY_Tainted Shrubbery|r. Loot |cRXP_LOOT_Verdant Leaves|r (Leaves to Ligatures)
    .complete 91755,1
    .mob Tainted Shrubbery
step
    .goto 2482,60.10,61.18
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .turnin 96796 >>Turn in Woods Workshop
    .accept 92008 >>Accept Premiere Parts
    .accept 92594 >>Accept Kindling, Kinda
    .target Kaylaena Springwhisper
step
    .goto 2482,54.48,63.91
    >>Talk to |cRXP_FRIENDLY_Phoebe Highfeather|r
    .turnin 96252 >>Turn in Tarnished Treasures
    .turnin 92147 >>Turn in Highfeather Helper
    .turnin 96145 >>Turn in Past Wing and Claw
    .turnin 96296 >>Turn in Fetid Corruption
    .target Phoebe Highfeather
step
    .goto 2482,54.31,63.95
    >>Talk to |cRXP_FRIENDLY_Skylord Omnuron|r
    .turnin 91883 >>Turn in Spear of the Skylord
    .target Skylord Omnuron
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
    .goto 2482,47.74,59.43
    >>Open |cRXP_PICK_The Jewel of the Horizon|r. Loot |cRXP_LOOT_The Jewel of the Horizon|r (A Bit of the Sky)
    .complete 92500,1
    .isOnQuest 92500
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
    .goto 2482,32.12,60.75
    >>Secrets of the depths discovered (Water of Hyjal)
    .complete 95273,1
    .use 274373
step
    .goto 2482,27.96,60.53
    >>Kill |cRXP_ENEMY_Deadwood Den Guardian|r (Balance Through Strength)
    >>Kill |cRXP_ENEMY_Chieftain Deeproar|r (Deeproar Down)
    >>Kill |cRXP_ENEMY_Chieftain Deeproar|r. Loot |cRXP_LOOT_Broken Staff|r (Deeproar Down)
    .complete 93952,1
    .complete 95107,1
    .complete 95107,2
    .mob Deadwood Den Guardian
    .mob Chieftain Deeproar
step
    .goto 2482,23.85,54.47
    >>Kill |cRXP_ENEMY_Forgotten Soldier|r (Blight No More)
    >>Kill |cRXP_ENEMY_Eternal Sentry|r. Loot |cRXP_LOOT_Watcher's Eye|r (Eyes of the Watchers)
    >>Kill |cRXP_ENEMY_Eternal Sentry|r (Shatter the Stonewatchers)
    >>Kill |cRXP_ENEMY_Fleshflay Ravener|r (Blight No More)
    .complete 92449,1
    .complete 90865,1
    .complete 93832,1
    .complete 92449,2
    .mob Forgotten Soldier
    .mob Eternal Sentry
    .mob Fleshflay Ravener
step
    .goto 2482,15.67,54.66
    >>Talk to |cRXP_FRIENDLY_Sefira Everbright|r
    .turnin 91881 >>Turn in The Western Post
    .turnin 92449 >>Turn in Blight No More
    .accept 90750 >>Accept More Work?
    .target Sefira Everbright
step
    .goto 2482,15.43,51.96
    >>Go to |cRXP_PICK_Peasant|r and do what the quest asks (More Work?)
    .complete 90750,1
    .target Peasant
step
    .goto 2482,15.55,52.07
    >>Talk to |cRXP_FRIENDLY_Daythor Brellan|r
    .turnin 90750 >>Turn in More Work?
    .accept 95218 >>Accept More of the Same
    .target Daythor Brellan
step
    .goto 2482,15.67,54.66
    >>Talk to |cRXP_FRIENDLY_Sefira Everbright|r
    .turnin 95218 >>Turn in More of the Same
    .accept 94832 >>Accept Belle's Ring
    .target Sefira Everbright
step
    .goto 2482,18.78,62.01
    >>Talk to |cRXP_FRIENDLY_Eluneth|r
    .turnin 90865 >>Turn in Eyes of the Watchers
    .target Eluneth
step
    .goto 2482,20.56,71.73
    >>Talk to |cRXP_FRIENDLY_Brerufa|r
    .turnin 91696 >>Turn in Open Season
    .turnin 93952 >>Turn in Balance Through Strength
    .accept 92111 >>Accept Of Friend and Fur
    .target Brerufa
step
    .goto 2482,21.08,78.51
    >>Talk to |cRXP_FRIENDLY_Dala Fairmaw|r
    .turnin 93834 >>Turn in Burrow Beetles
    .target Dala Fairmaw
step
    .goto 2482,21.08,80.19
    >>Talk to |cRXP_FRIENDLY_Osi Mistpaw|r
    .turnin 92111 >>Turn in Of Friend and Fur
    .accept 93831 >>Accept Sweetpaw Jam
    .target Osi Mistpaw
step
    .goto 2482,25.31,75.87
    >>Talk to |cRXP_FRIENDLY_Fenwick Togglespring|r
    .turnin -92094,1 >>Turn in Rocket Gnomes if you have it
    .accept 92702 >>Accept Branch Out
    .target Fenwick Togglespring
step
    .goto 2482,26.27,76.83
    >>Open |cRXP_PICK_Bear Berries|r. Loot |cRXP_LOOT_Bear Berries|r (Sweetpaw Jam)
    >>Open |cRXP_PICK_Sturdy Tree Branch|r. Loot |cRXP_LOOT_Sturdy Tree Branch|r (Branch Out)
    .complete 93831,1
    .complete 92702,1
step
    .goto 2482,21.08,80.19
    >>Talk to |cRXP_FRIENDLY_Osi Mistpaw|r
    .turnin 93831 >>Turn in Sweetpaw Jam
    .accept 91697 >>Accept Meet the Elders
    .target Osi Mistpaw
step
    .goto 2482,21.77,79.37
    >>Talk to |cRXP_FRIENDLY_Elder Pinespeaker|r
    .turnin 95107 >>Turn in Deeproar Down
    .turnin 93833 >>Turn in Wicked Wisdom
    .accept 95108 >>Accept Mystic Mix
    .target Elder Pinespeaker
step
    .goto 2482,21.77,79.37
    >>Talk to |cRXP_FRIENDLY_Elder Pinespeaker|r or do what the quest asks there (Meet the Elders)
    .complete 91697,1
    .target Elder Pinespeaker
step
    .goto 2482,21.77,78.98,0
    >>Do what the quest log asks (Mystic Mix)
    +Mystic Mix: done
step
    .goto 2482,21.77,78.98
    >>Talk to |cRXP_FRIENDLY_Elder Mistpaw|r
    .turnin 95108 >>Turn in Mystic Mix
    .turnin 93832 >>Turn in Shatter the Stonewatchers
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
    .goto 2482,20.16,77.99
    >>Talk to |cRXP_FRIENDLY_Fennar Mossmane|r
    .turnin 95273 >>Turn in Water of Hyjal
    .target Fennar Mossmane
step
    .goto 2482,25.31,75.87
    >>Talk to |cRXP_FRIENDLY_Fenwick Togglespring|r
    .turnin 92702 >>Turn in Branch Out
    .accept 92064 >>Accept Tree Free
    .target Fenwick Togglespring
step
    .goto 2482,25.27,76.30
    >>Kill |cRXP_ENEMY_Tree Branch|r (Tree Free)
    .complete 92064,1
    .mob Tree Branch
step
    .goto 2482,25.31,75.87
    >>Talk to |cRXP_FRIENDLY_Fenwick Togglespring|r
    .turnin 92064 >>Turn in Tree Free
    .accept 96559 >>Accept Supply Drop
    .target Fenwick Togglespring
step
    .goto 2482,25.46,74.62
    >>Talk to |cRXP_FRIENDLY_Personal Survival Pack|r
    .turnin 96559 >>Turn in Supply Drop
    .accept 93383 >>Accept Contents Under Pressure
    .target Personal Survival Pack
step
    .goto 2482,25.67,74.11
    >>Personal Survival Pack safely discharged (Contents Under Pressure)
    .complete 93383,1
step
    .goto 2482,25.46,74.62
    >>Talk to |cRXP_FRIENDLY_Personal Survival Pack|r
    .turnin 93383 >>Turn in Contents Under Pressure
    .target Personal Survival Pack
step
    .goto 2482,33.70,76.69
    >>Open |cRXP_PICK_Moonveil Moss|r. Loot |cRXP_LOOT_Moonveil Moss|r (Barkbound Blessings)
    .complete 93825,1
step
    .goto 2482,34.78,68.36
    >>Kill |cRXP_ENEMY_Deadwood Totemic|r (Deal Dread to Deadwood)
    >>Kill |cRXP_ENEMY_Deadwood Fel-Tender|r (Deal Dread to Deadwood)
    .complete 93826,1
    .complete 93826,2
    .mob Deadwood Totemic
    .mob Deadwood Fel-Tender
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
    .turnin 96322 >>Turn in A Revenge Now Bitter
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
    .goto 2482,50.27,57.96
    >>Kill |cRXP_ENEMY_Wormwing Harpy|r, |cRXP_ENEMY_Wormwing Windwitch|r or |cRXP_ENEMY_Zarrat Wormwing|r. Loot |cRXP_LOOT_Enchanted Harpy Amulet|r (Windswept Wards)
    .complete 93827,1
    .mob Wormwing Harpy
    .mob Wormwing Windwitch
    .mob Zarrat Wormwing
step
    .goto 2482,41.46,44.99
    >>Galvinquam's Drinking Gourd refilled (Sacred Refreshment)
    .complete 96979,1
    .use 275991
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
    .accept 96964 >>Accept A Clever Creature
    .target Jereman
    .isQuestTurnedIn 96931
step
    .goto 2482,41.15,45.16
    >>Talk to |cRXP_FRIENDLY_Jereman|r
    .accept 96978 >>Accept Violent Venison
    .target Jereman
    .isQuestTurnedIn 96931
step
    .goto 2482,31.30,50.30
    >>Talk to |cRXP_FRIENDLY_Shalla'kal|r
    .accept 93615 >>Accept Kits and Cats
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
    .goto 2482,23.14,51.53
    >>Kill |cRXP_ENEMY_Fleshflay Ravener|r, |cRXP_ENEMY_Forgotten Soldier|r or |cRXP_ENEMY_Death Wailer|r (elite, bring help). Loot |cRXP_LOOT_Drop of Stolen Life|r (Stolen Life)
    .complete 92317,1
    .mob Fleshflay Ravener
    .mob Forgotten Soldier
    .mob Death Wailer
    .isOnQuest 92317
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
    .accept 93510 >>Accept Wake Memories << Human/Dwarf/Gnome/Skyborne
    .accept 92101 >>Accept Lifted by Legacy << NightElf
    .target Veteran of the Third War
step
    .goto 2482,12.92,50.41
    >>Go to |cRXP_PICK_Escaped Sheep|r and do what the quest asks (Ewe Wandered Off)
    .complete 96674,1
    .target Escaped Sheep
step
    .goto 2482,14.40,47.13
    >>Talk to |cRXP_FRIENDLY_Wild Chicken|r
    .turnin 96601 >>Turn in CLUCK! CLUCK!
    .target Wild Chicken
step
    .goto 2482,15.64,49.99
    >>Talk to |cRXP_FRIENDLY_Hnaz Blunderflame|r
    .turnin 95027 >>Turn in Feathers in Flight
    .target Hnaz Blunderflame
step
    .goto 2482,15.55,52.07
    >>Talk to |cRXP_FRIENDLY_Daythor Brellan|r
    .turnin 94832 >>Turn in Belle's Ring
    .accept 96077 >>Accept Belle's Ring
    .target Daythor Brellan
    *Belle's Ring: keep it, you turn it in when you go to Michelle Belle in Elwynn Forest
step
    .goto 2482,15.93,52.72
    >>Talk to |cRXP_FRIENDLY_Mirt|r
    .turnin 96674 >>Turn in Ewe Wandered Off
    .target Mirt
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
    .target Elder Pinespeaker
step
    .goto 2482,26.53,61.73
    >>Go to |cRXP_PICK_Whisperfur|r and do what the quest asks (Kits and Cats)
    .complete 93615,2
    .target Whisperfur
step
    .goto 2482,32.89,54.44
    >>Talk to |cRXP_FRIENDLY_Galvinquam Leafsyre|r
    .turnin 96979 >>Turn in Sacred Refreshment
    .accept 96991 >>Accept Trail Assist (level 56)
    .target Galvinquam Leafsyre
step
    .goto 2482,38.52,47.34
    >>Go to |cRXP_PICK_Solstice|r and do what the quest asks (Kits and Cats)
    .complete 93615,1
    .target Solstice
step
    .goto 2482,43.91,37.81
    >>Talk to |cRXP_FRIENDLY_Johun "Punchy" Dillas|r
    .turnin 92015 >>Turn in Area Denial Skunks
    .accept 92014 >>Accept Fox Hole
    .target Johun "Punchy" Dillas
step
    .goto 2482,42.01,35.51
    >>Go to |cRXP_PICK_Brie|r and do what the quest asks (Kits and Cats)
    .complete 93615,3
    .target Brie
step
    .goto 2482,43.74,31.94
    >>Talk to |cRXP_FRIENDLY_Witherbeard|r
    .turnin 95793 >>Turn in Stemming the Demon Tide
    .target Witherbeard
step
    .goto 2482,43.77,32.24
    >>Talk to |cRXP_FRIENDLY_Elaena Moonwhisper|r
    .turnin 92960 >>Turn in Siphoned Ephemeral Essence
    .target Elaena Moonwhisper
step
    .goto 2482,43.58,34.03
    >>Kill |cRXP_ENEMY_Rustleaf Fox|r. Loot |cRXP_LOOT_Rustleaf Fox Tail|r (Fox Hole)
    .complete 92014,1
    .mob Rustleaf Fox
step
    .goto 2482,43.91,37.81
    >>Talk to |cRXP_FRIENDLY_Johun "Punchy" Dillas|r
    .turnin 92014 >>Turn in Fox Hole
    .accept 96992 >>Accept Resupply
    .target Johun "Punchy" Dillas
step
    .goto 2482,33.82,44.54
    >>Kill |cRXP_ENEMY_Predatory Hyjal Stag|r. Loot |cRXP_LOOT_Hyjal Venison Cut|r (The Bounty of Nature)
    .complete 93759,1
    .mob Predatory Hyjal Stag
step
    .goto 2482,33.82,44.54
    >>Kill |cRXP_ENEMY_Predatory Hyjal Stag|r (Prey and Predator)
    .complete 93617,1
    .mob Predatory Hyjal Stag
    .isOnQuest 93617
step
    .goto 2482,33.63,47.87
    >>Open |cRXP_PICK_Pile of Nails|r. Loot |cRXP_LOOT_Nail|r (Resupply)
    .complete 96992,1
step
    .goto 2482,31.30,50.30
    >>Talk to |cRXP_FRIENDLY_Shalla'kal|r
    .turnin 93615 >>Turn in Kits and Cats
    .target Shalla'kal
step
    .goto 2482,27.10,49.99
    >>Talk to |cRXP_FRIENDLY_Marrosis|r
    .turnin 96957 >>Turn in Bone Sweet Bone
    .target Marrosis
    .isOnQuest 96957
step
    .goto 2482,28.68,43.04
    >>Talk to |cRXP_FRIENDLY_Kala'th|r
    .turnin 93617 >>Turn in Prey and Predator
    .target Kala'th
    .isOnQuest 93617
step
    .goto 2482,31.40,44.71
    >>Open |cRXP_PICK_Bracket|r. Loot |cRXP_LOOT_Metal Bracket|r (Resupply)
    .complete 96992,2
step
    .goto 2482,43.91,37.81
    >>Talk to |cRXP_FRIENDLY_Johun "Punchy" Dillas|r
    .turnin 96992 >>Turn in Resupply
    .accept 92593 >>Accept Avalanche of Corruption
    .target Johun "Punchy" Dillas
step
    .goto 2482,53.66,33.48
    >>Dae'gun Horde Tower scouted (Avalanche of Corruption)
    >>Explosive Runeshards detonated (Blind Vengeance)
    .complete 92593,1
    .complete 97010,1
    .use 276145
step
    .goto 2482,43.91,37.81
    >>Talk to |cRXP_FRIENDLY_Johun "Punchy" Dillas|r
    .turnin 92593 >>Turn in Avalanche of Corruption
    .accept 96494 >>Accept Gathering Storm
    .target Johun "Punchy" Dillas
step
    .goto 2482,49.33,32.63
    >>Talk to |cRXP_FRIENDLY_Yashiro|r
    .accept 96959 >>Accept Blademaster's Bonfires (level 56)
    .turnin 96959 >>Turn in Blademaster's Bonfires
    .target Yashiro
step
    .goto 2482,63.32,25.82
    >>Talk to |cRXP_FRIENDLY_Maerion Thaelemaches|r
    .turnin 97010 >>Turn in Blind Vengeance
    .target Maerion Thaelemaches
step
    .goto 2482,73.02,25.43
    >>Kill |cRXP_ENEMY_Mountain Squallclimber|r. Loot |cRXP_LOOT_Grand Hippogryph Feather|r (Cleansing Winds)
    .complete 92017,1
    .mob Mountain Squallclimber
step
    .goto 2482,77.31,30.21
    >>Kill |cRXP_ENEMY_Wildbreath Chimaerok|r. Loot |cRXP_LOOT_Oily Chimaera Hair|r (Cleansing Winds)
    .complete 92017,2
    .mob Wildbreath Chimaerok
step
    .goto 2482,84.00,33.55
    >>Find the entrance to Hyjal Summit (Gathering Storm)
    .complete 96494,1
step
    .goto 2482,68.30,46.71
    >>Talk to |cRXP_FRIENDLY_Marn Euhorn|r
    .turnin 92017 >>Turn in Cleansing Winds
    .turnin 96991 >>Turn in Trail Assist
    .target Marn Euhorn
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
    .goto 2482,43.91,37.81
    >>Talk to |cRXP_FRIENDLY_Johun "Punchy" Dillas|r
    .turnin 96494 >>Turn in Gathering Storm
    .accept 96529 >>Accept A Shaw Deal
    .target Johun "Punchy" Dillas
    *A Shaw Deal: keep it, you turn it in when you go to Master Mathias Shaw in Stormwind City
step
    .goto Winterspring,61.32,36.90
    >>Talk to |cRXP_FRIENDLY_Nami|r
    .turnin 92008 >>Turn in Premiere Parts
    .accept 92009 >>Accept Crate Expectations
    .target Nami
step << Dwarf/Gnome/Human/Skyborne
    .goto Redridge Mountains,30.32,56.28
    >>Tobin's spot on Lake Everstill visited (Wake Memories)
    .complete 93510,1
    .use 274795
step << Dwarf/Gnome/Human/Skyborne
    .goto Redridge Mountains,30.44,56.98
    >>Click |cRXP_PICK_Weathered Anchor|r
    .turnin 93510 >>Turn in Wake Memories << Human/Dwarf/Gnome/Skyborne
step << Dwarf/Gnome/Human/Skyborne
    .goto Redridge Mountains,30.46,56.97
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .accept 93551 >>Accept Praise << Human/Dwarf/Gnome/Skyborne
    .target Veteran of the Third War
step << NightElf
    .goto Thousand Needles,31.93,24.11
    >>Tobin's spot visited (Lifted by Legacy)
    .complete 92101,1
    .use 274795
step << NightElf
    .goto Thousand Needles,31.93,24.00
    >>Click |cRXP_PICK_Carving|r
    .turnin 92101 >>Turn in Lifted by Legacy << NightElf
step << NightElf
    .goto Thousand Needles,31.91,24.48
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .accept 92102 >>Accept Praise << NightElf
    .target Veteran of the Third War
step << NightElf
    .goto 2482,27.50,50.90
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r again (Praise)
    .complete 92102,1
    .use 274795
    .target Veteran of the Third War
step << NightElf
    .goto 2482,27.50,50.90
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .turnin 92102 >>Turn in Praise << NightElf
    .target Veteran of the Third War
step << Dwarf/Gnome/Human/Skyborne
    .goto 2482,27.50,50.90
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r again (Praise)
    .complete 93551,1
    .use 274795
    .target Veteran of the Third War
step << Dwarf/Gnome/Human/Skyborne
    .goto 2482,27.50,50.90
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .turnin 93551 >>Turn in Praise << Human/Dwarf/Gnome/Skyborne
    .target Veteran of the Third War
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
    .turnin 92335 >>Turn in Ashes of the Legion Ascent
    .target Ketharas
    .isOnQuest 92335
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .accept 90647 >>Accept The Staff of the Mountain
    .target Ketharas
    .isQuestTurnedIn 92500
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
    .goto 2482,54.83,84.56
    >>Talk to |cRXP_FRIENDLY_Thylaen|r
    .turnin 91923 >>Turn in Celastrus the Bitter
    .target Thylaen
step
    .goto 2482,53.33,84.26
    >>Talk to |cRXP_FRIENDLY_Fraxinus|r
    .turnin 90487 >>Turn in Ancient Allies
    .turnin 92959 >>Turn in The Dying Ancients
    .target Fraxinus
step
    .goto 2482,58.42,74.33
    >>Kill |cRXP_ENEMY_Tainted Shrubbery|r (Kindling, Kinda)
    .complete 92594,1
    .mob Tainted Shrubbery
step
    .goto 2482,60.65,61.80
    >>Shipment delivered to Mount Hyjal before it expires (Crate Expectations)
    .complete 92009,1
    .use 250725
step
    .goto 2482,60.10,61.18
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .turnin 92594 >>Turn in Kindling, Kinda
    .turnin 92009 >>Turn in Crate Expectations
    .accept 92011 >>Accept Rubble Rummage
    .target Kaylaena Springwhisper
step
    .goto 2482,60.04,49.35
    >>Talk to |cRXP_FRIENDLY_Renalard|r
    .turnin 96971 >>Turn in To Outfox a Demon
    .target Renalard
    .isOnQuest 96971
step
    .goto 2482,60.26,45.54
    >>Open |cRXP_PICK_Tangle of Wire|r. Loot |cRXP_LOOT_Frayed Wire|r (Rubble Rummage)
    >>Open |cRXP_PICK_Calcified Excrement|r. Loot |cRXP_LOOT_Calcified Excrement|r (Rubble Rummage)
    .complete 92011,1
    .complete 92011,2
step
    .goto 2482,57.29,40.54
    >>Open |cRXP_PICK_Tarnished Shield Dome|r or |cRXP_PICK_Rusting Metal Chunk|r. Loot |cRXP_LOOT_Warped Metal Scrap|r (Rubble Rummage)
    .complete 92011,3
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin -92020,1 >>Turn in Hol'anyee's Big Book of Big Lizards if you have it
    .target Tiala Whitemane
    .isOnQuest 92020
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
    .goto 2482,68.85,50.60,0
    >>Do what the quest log asks (Paying Back the Pact)
    +Paying Back the Pact: done
    .isOnQuest 92169
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 92169 >>Turn in Paying Back the Pact
    .target Tiala Whitemane
    .isOnQuest 92169
step
    .goto 2482,60.10,61.18
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .turnin 92011 >>Turn in Rubble Rummage
    .accept 92328 >>Accept Siegecraft
    .turnin 92328 >>Turn in Siegecraft
    .target Kaylaena Springwhisper
step
    .goto 2482,60.10,61.18,0
    >>|cRXP_WARN_The next quests are for level 57 and up. If you're lower, do another zone of your level first|r
    .xp 57
step
    .goto 2482,60.10,61.18
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .accept 92329 >>Accept Drum Up Trouble
    .target Kaylaena Springwhisper
step
    .goto 2482,60.29,62.11
    >>Kill |cRXP_ENEMY_Ghansurok|r (Drum Up Trouble)
    .complete 92329,1
    .mob Ghansurok
step
    .goto 2482,60.10,61.18
    >>Talk to |cRXP_FRIENDLY_Kaylaena Springwhisper|r
    .turnin 92329 >>Turn in Drum Up Trouble
    .target Kaylaena Springwhisper
step
    .goto 2482,70.66,51.25
    >>Talk to |cRXP_FRIENDLY_Rhylin Stonethorn|r
    .accept 93422 >>Accept Blackthorne Blackout
    .target Rhylin Stonethorn
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .accept 92833 >>Accept Ve'han's Fall
    .target Tiala Whitemane
    .isQuestTurnedIn 92169
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .accept 93407 >>Accept A Thorn in the Paw
    .target Tiala Whitemane
step
    .goto 2482,68.99,49.99
    >>Talk to |cRXP_FRIENDLY_Thisalee Crow|r
    .accept 93584 >>Accept Cult Closure
    .target Thisalee Crow
step
    .goto 2482,68.90,47.31
    >>Talk to |cRXP_FRIENDLY_Toron Rockhoof|r
    .accept 92533 >>Accept Twisted Tools
    .target Toron Rockhoof
step
    .goto 2482,68.30,46.71
    >>Talk to |cRXP_FRIENDLY_Marn Euhorn|r
    .accept 96302 >>Accept Arch Absolution
    .accept 92016 >>Accept Rootwork
    .target Marn Euhorn
step
    .goto 2482,74.65,41.65
    >>Kill |cRXP_ENEMY_Blackthorne Adept|r (Cult Closure)
    >>Open |cRXP_PICK_Thorn Bush|r. Loot |cRXP_LOOT_Thorn Seed|r (A Thorn in the Paw)
    .complete 93584,2
    .complete 93407,1
    .mob Blackthorne Adept
step
    .goto 2482,74.13,36.27
    >>Nordrassil's deep roots examined (Rootwork)
    .complete 92016,1
step
    .goto 2482,76.92,35.40
    >>Click |cRXP_PICK_Bookshelf|r
    .accept 93521 >>Accept Challenger of the Gods
    .isQuestTurnedIn 92169
step
    .goto 2482,76.02,34.05
    >>Kill |cRXP_ENEMY_Ve'han Talongrasp|r (Ve'han's Fall)
    .complete 92833,1
    .mob Ve'han Talongrasp
    .isOnQuest 92833
step
    .goto 2482,75.54,31.46
    >>Kill |cRXP_ENEMY_Blackthorne Courier|r (elite, bring help) (Blackthorne Blackout)
    >>Kill |cRXP_ENEMY_Blackthorne Courier|r (elite, bring help). Loot |cRXP_LOOT_Blackthorne Intelligence|r (Blackthorne Blackout)
    .complete 93422,1
    .complete 93422,2
    .mob Blackthorne Courier
step
    .goto 2482,72.58,30.11
    >>Kill |cRXP_ENEMY_Blackthorne Cultist|r or |cRXP_ENEMY_Blackthorne Outrunner|r (elite, bring help). Loot |cRXP_LOOT_Wicked Ritualist's Kris|r (Twisted Tools)
    >>Kill |cRXP_ENEMY_Blackthorne Cultist|r (Cult Closure)
    .complete 92533,1
    .complete 93584,1
    .mob Blackthorne Cultist
    .mob Blackthorne Outrunner
step
    .goto 2482,70.54,27.75
    >>Kill |cRXP_ENEMY_Blackthorne Adept|r or |cRXP_ENEMY_Blackthorne Priest|r (elite, bring help). Loot |cRXP_LOOT_Recoiling Gnarlybark Staff|r (Twisted Tools)
    .complete 92533,2
    .mob Blackthorne Adept
    .mob Blackthorne Priest
step
    .goto 2482,70.63,40.39
    >>Warding Ritual performed (Arch Absolution)
    .complete 96302,1
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 93407 >>Turn in A Thorn in the Paw
    .target Tiala Whitemane
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 92833 >>Turn in Ve'han's Fall
    .target Tiala Whitemane
    .isOnQuest 92833
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .accept 93127 >>Accept Summit Sentries
    .turnin 93127 >>Turn in Summit Sentries
    .target Tiala Whitemane
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .turnin 93521 >>Turn in Challenger of the Gods
    .target Tiala Whitemane
    .isOnQuest 93521
step
    .goto 2482,68.85,50.60
    >>Talk to |cRXP_FRIENDLY_Tiala Whitemane|r
    .accept 93547 >>Accept A Thorny Solution
    .turnin 93547 >>Turn in A Thorny Solution
    .target Tiala Whitemane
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
    .goto 2482,68.60,44.08
    >>Talk to |cRXP_FRIENDLY_Fayran Elthas|r
    .accept 93444 >>Accept Bait the Beast
    .target Fayran Elthas
step
    .goto 2482,69.24,22.90
    >>Kill |cRXP_ENEMY_Ghansurok|r (Bait the Beast)
    >>Kill |cRXP_ENEMY_Ghansurok|r. Loot |cRXP_LOOT_Venom-dripping Heart|r (Bait the Beast)
    .complete 93444,1
    .complete 93444,2
    .mob Ghansurok
step
    .goto 2482,68.60,44.08
    >>Talk to |cRXP_FRIENDLY_Fayran Elthas|r
    .turnin 93444 >>Turn in Bait the Beast
    .target Fayran Elthas
step
    .goto 2482,68.30,46.71
    >>Talk to |cRXP_FRIENDLY_Marn Euhorn|r
    .turnin 96302 >>Turn in Arch Absolution
    .turnin 92016 >>Turn in Rootwork
    .accept 96301 >>Accept Power Wash
    .target Marn Euhorn
step
    .goto 2482,72.65,40.88,0
    >>Get |cRXP_LOOT_Vacant Heart|r. Check the quest log for where (Power Wash)
    +Power Wash: part 1 done
step
    .goto 2482,72.65,40.88
    >>Go to |cRXP_PICK_Nightsaber Guardian|r and do what the quest asks (Memory Mist)
    >>Well of Eternity entered with the chimaera heart (Power Wash)
    .complete 96303,1
    .complete 96301,1
    .complete 96301,2
    .use 273857
    .target Nightsaber Guardian
step
    .goto 2482,49.33,32.63
    >>Talk to |cRXP_FRIENDLY_Yashiro|r
    .accept 96983 >>Accept Yashiro's Windwalk
    .target Yashiro
step
    .goto 2482,43.77,32.24
    >>Talk to |cRXP_FRIENDLY_Elaena Moonwhisper|r
    .accept 96003 >>Accept Drawing Down the Malevolent
    .target Elaena Moonwhisper
step
    .goto 2482,15.67,54.66
    >>Talk to |cRXP_FRIENDLY_Sefira Everbright|r
    .accept 92591 >>Accept Final Death
    .target Sefira Everbright
step
    .goto 2482,25.80,56.63
    >>Kill |cRXP_ENEMY_Scourge Reanimator|r. Loot |cRXP_LOOT_Reanimator's Amulet|r. You need |cRXP_LOOT_Survivor's Torch|r for this, which the quest gives you (Final Death)
    .complete 92591,1
    .use 274411
    .mob Scourge Reanimator
step
    .goto 2482,15.67,54.66
    >>Talk to |cRXP_FRIENDLY_Sefira Everbright|r
    .turnin 92591 >>Turn in Final Death
    .accept 91688 >>Accept To the Summit of Eternity
    .target Sefira Everbright
step
    .goto 2482,27.50,50.90
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .accept 93567 >>Accept Ends Meet
    .target Veteran of the Third War
step
    .goto 2482,27.52,50.98
    >>Veteran's story told (Ends Meet)
    .complete 93567,1
step
    .goto 2482,27.50,50.90
    >>Talk to |cRXP_FRIENDLY_Veteran of the Third War|r
    .turnin 93567 >>Turn in Ends Meet
    .accept 96558 >>Accept Soldier's Solace
    .target Veteran of the Third War
step
    .goto 2482,28.82,52.41
    >>Spirits put to rest (Soldier's Solace)
    .complete 96558,1
step
    .goto 2482,29.00,52.80
    >>Click |cRXP_PICK_Battle Cache|r
    .turnin 96558 >>Turn in Soldier's Solace
step
    .goto 2482,29.00,52.80
    >>Use |cRXP_LOOT_Fishing Trip|r from the quest before to start the next one
    .use 274800
    .accept 96561 >>Accept Last Wishes
step
    .goto 2482,35.74,45.16,0
    >>You already carry |cRXP_LOOT_Fishing Trip|r (Last Wishes)
    .complete 96561,1
step
    .goto 2482,35.74,45.16
    >>Click |cRXP_PICK_Broken Fishing Basket|r
    .turnin 96561 >>Turn in Last Wishes
step
    .goto 2482,41.15,45.16
    >>Talk to |cRXP_FRIENDLY_Jereman|r
    .turnin 99670 >>Turn in Return to Jereman
    .target Jereman
    .isOnQuest 99670
step
    .goto 2482,50.14,39.29
    >>Go to |cRXP_PICK_Mazzogore|r and do what the quest asks (Drawing Down the Malevolent)
    .complete 96003,2
    .use 271879
    .target Mazzogore
step
    .goto 2482,58.29,33.53
    >>Go to |cRXP_PICK_Bethra'zel the Feeble|r and do what the quest asks (Drawing Down the Malevolent)
    .complete 96003,1
    .use 271879
    .target Bethra'zel the Feeble
step
    .goto 2482,61.26,31.08
    >>Kill |cRXP_ENEMY_Doomguard Xarkul|r (elite, bring help) (Yashiro's Windwalk)
    .complete 96983,1
    .mob Doomguard Xarkul
step
    .goto 2482,49.33,32.63
    >>Talk to |cRXP_FRIENDLY_Yashiro|r
    .turnin 96983 >>Turn in Yashiro's Windwalk
    .target Yashiro
step
    .goto 2482,43.77,32.24
    >>Talk to |cRXP_FRIENDLY_Elaena Moonwhisper|r
    .turnin 96003 >>Turn in Drawing Down the Malevolent
    .accept 96025 >>Accept As the Crow Flies
    .target Elaena Moonwhisper
step
    .goto 2482,68.30,46.71
    >>Talk to |cRXP_FRIENDLY_Marn Euhorn|r
    .turnin 96301 >>Turn in Power Wash
    .target Marn Euhorn
step
    .goto 2482,68.99,49.99
    >>Talk to |cRXP_FRIENDLY_Thisalee Crow|r
    .turnin 96303 >>Turn in Memory Mist
    .turnin 96025 >>Turn in As the Crow Flies
    .turnin 91688 >>Turn in To the Summit of Eternity
    .target Thisalee Crow
step
    .goto 2482,70.66,51.25
    >>Talk to |cRXP_FRIENDLY_Rhylin Stonethorn|r
    .turnin 93422 >>Turn in Blackthorne Blackout
    .target Rhylin Stonethorn
step
    .goto 2482,73.34,81.88
    >>Talk to |cRXP_FRIENDLY_Ketharas|r
    .turnin 93848 >>Turn in Work Well Done
    .target Ketharas
    .isOnQuest 93848
]])

-- Source: guides/alliance/zones/54_60_Silithus.txt
RXPGuides.RegisterGuide([[
#forever
#version 1
#group Forever Zone Leveling
#subgroup Level 51-60
<< Alliance
#name 54-60 Silithus (A)
#displayname 54-60 Silithus

step
    .goto Silithus,81.87,18.93,0
    >>|cRXP_WARN_Quests from elsewhere that are done or end here. Pick up any that are on your way:|r
    *Wasteland: from Rabine Saturna in Moonglade
    *Taking Back Silithus: from Cenarion Emissary Jademoon in Ironforge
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
    .goto Silithus,62.73,54.15
    >>Kill |cRXP_ENEMY_Tortured Sentinel|r (The Spirits of Southwind)
    >>Kill |cRXP_ENEMY_Tortured Druid|r (The Spirits of Southwind)
    .complete 1125,2
    .complete 1125,1
    .mob Tortured Sentinel
    .mob Tortured Druid
    .isOnQuest 1125
step
    .goto Silithus,51.61,38.63
    >>Talk to |cRXP_FRIENDLY_Beetix Ficklespragg|r
    .accept 8277 >>Accept Deadly Desert Venom
    .target Beetix Ficklespragg
step
    .goto Silithus,51.15,38.29
    >>Talk to |cRXP_FRIENDLY_Windcaller Proudhorn|r
    .turnin -8275,1 >>Turn in Taking Back Silithus if you have it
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
    .goto Silithus,51.35,38.27
    >>Click |cRXP_PICK_Wanted Poster: Deathclasp|r
    .accept 8283 >>Accept WANTED: Deathclasp, Terror of the Sands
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
    .goto Silithus,24.10,9.70
    >>Open |cRXP_PICK_Twilight Tablet Fragment|r. Loot |cRXP_LOOT_Twilight Tablet Fragment|r (The Twilight Mystery)
    .complete 8284,1
step
    .goto Silithus,33.03,43.96
    >>Kill |cRXP_ENEMY_Dredge Crusher|r (Stepping Up Security)
    .complete 8281,1
    .mob Dredge Crusher
step
    .goto Silithus,39.45,60.76
    >>Kill |cRXP_ENEMY_Stonelash Pincer|r. Loot |cRXP_LOOT_Stonelash Pincer Stinger|r (Noggle's Last Hope)
    .complete 8278,2
    .mob Stonelash Pincer
step
    .goto Silithus,44.86,70.19
    >>Kill |cRXP_ENEMY_Stonelash Flayer|r. Loot |cRXP_LOOT_Stonelash Flayer Stinger|r (Noggle's Last Hope)
    >>Kill |cRXP_ENEMY_Rock Stalker|r. Loot |cRXP_LOOT_Rock Stalker Fang|r (Noggle's Last Hope)
    .complete 8278,1
    .complete 8278,3
    .mob Stonelash Flayer
    .mob Rock Stalker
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
    .goto Silithus,45.07,92.31
    >>Kill |cRXP_ENEMY_Deathclasp|r (elite, bring help). Loot |cRXP_LOOT_Deathclasp's Pincer|r (WANTED: Deathclasp, Terror of the Sands)
    >>Open |cRXP_PICK_Noggle's Satchel|r. Loot |cRXP_LOOT_Noggle's Satchel|r (Noggle's Lost Satchel)
    .complete 8283,1
    .complete 8282,1
    .mob Deathclasp
step
    .goto Silithus,51.63,38.50
    >>Talk to |cRXP_FRIENDLY_Noggle Ficklespragg|r
    .turnin 8282 >>Turn in Noggle's Lost Satchel
    .target Noggle Ficklespragg
step
    .goto Silithus,51.15,38.29
    >>Talk to |cRXP_FRIENDLY_Windcaller Proudhorn|r
    .turnin 8281 >>Turn in Stepping Up Security
    .target Windcaller Proudhorn
step
    .goto Silithus,49.67,37.46
    >>Talk to |cRXP_FRIENDLY_Geologist Larksbane|r
    .turnin 8284 >>Turn in The Twilight Mystery
    .accept 8285 >>Accept The Deserter
    .target Geologist Larksbane
step
    .goto Silithus,50.75,33.65
    >>Talk to |cRXP_FRIENDLY_Vish Kozus|r
    .turnin 8283 >>Turn in WANTED: Deathclasp, Terror of the Sands
    .target Vish Kozus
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
step
    .goto Silithus,67.19,69.76
    >>Talk to |cRXP_FRIENDLY_Hermit Ortell|r
    .turnin 8285 >>Turn in The Deserter
    .target Hermit Ortell
step
    .goto Silithus,67.19,69.76,0
    >>|cRXP_WARN_The next quests are for level 57 and up. If you're lower, do another zone of your level first|r
    .xp 57
step
    .goto Silithus,67.19,69.76
    >>Talk to |cRXP_FRIENDLY_Hermit Ortell|r
    .accept 8279 >>Accept The Twilight Lexicon
    .target Hermit Ortell
step
    .goto Silithus,49.20,34.18
    >>Talk to |cRXP_FRIENDLY_Commander Mar'alith|r
    .accept 8304 >>Accept Dearest Natalia (level 58)
    .target Commander Mar'alith
step
    .goto Silithus,48.57,37.78
    >>Talk to |cRXP_FRIENDLY_Bor Wildmane|r
    .accept 8318 >>Accept Secret Communication
    .target Bor Wildmane
step
    .goto Silithus,40.86,42.22
    >>Kill |cRXP_ENEMY_Twilight Avenger|r, |cRXP_ENEMY_Twilight Geolord|r or |cRXP_ENEMY_Twilight Stonecaller|r. Loot |cRXP_LOOT_Encrypted Twilight Text|r (Secret Communication)
    >>Kill |cRXP_ENEMY_Twilight Keeper Havunth|r. Loot |cRXP_LOOT_Twilight Lexicon - Chapter 3|r (The Twilight Lexicon)
    .complete 8318,1
    .complete 8279,3
    .mob Twilight Avenger
    .mob Twilight Geolord
    .mob Twilight Stonecaller
    .mob Twilight Keeper Havunth
step
    .goto Silithus,26.35,36.62
    >>Kill |cRXP_ENEMY_Twilight Keeper Mayna|r. Loot |cRXP_LOOT_Twilight Lexicon - Chapter 1|r (The Twilight Lexicon)
    .complete 8279,1
    .mob Twilight Keeper Mayna
step
    .goto Silithus,24.10,61.68
    >>Kill |cRXP_ENEMY_Hive'Zora Wasp|r, |cRXP_ENEMY_Hive'Zora Waywatcher|r or |cRXP_ENEMY_Hive'Zora Hive Sister|r until you get |cRXP_LOOT_Brann Bronzebeard's Lost Letter|r, then use it to start the quest
    .mob Hive'Zora Wasp
    .mob Hive'Zora Waywatcher
    .mob Hive'Zora Hive Sister
    .collect 20461,1,8308
    .use 20461
    .accept 8308 >>Accept Brann Bronzebeard's Lost Letter (level 58)
step
    .goto Silithus,16.09,86.37
    >>Kill |cRXP_ENEMY_Twilight Keeper Exeter|r. Loot |cRXP_LOOT_Twilight Lexicon - Chapter 2|r (The Twilight Lexicon)
    .complete 8279,2
    .mob Twilight Keeper Exeter
step
    .goto Silithus,40.81,88.86
    >>Talk to |cRXP_FRIENDLY_Frankal Stonebridge|r or do what the quest asks there (Dearest Natalia)
    .complete 8304,1
    .target Frankal Stonebridge
step
    .goto Silithus,41.28,88.45
    >>Talk to |cRXP_FRIENDLY_Rutgar Glyphshaper|r
    .turnin 8308 >>Turn in Brann Bronzebeard's Lost Letter
    .target Rutgar Glyphshaper
step
    .goto Silithus,41.28,88.45
    >>Talk to |cRXP_FRIENDLY_Rutgar Glyphshaper|r or do what the quest asks there (Dearest Natalia)
    .complete 8304,2
    .target Rutgar Glyphshaper
step
    .goto Silithus,67.19,69.76
    >>Talk to |cRXP_FRIENDLY_Hermit Ortell|r
    .turnin 8279 >>Turn in The Twilight Lexicon
    .accept 8287 >>Accept A Terrible Purpose
    .accept 8323 >>Accept True Believers
    .target Hermit Ortell
step
    .goto Silithus,49.20,34.18
    >>Talk to |cRXP_FRIENDLY_Commander Mar'alith|r
    .turnin 8304 >>Turn in Dearest Natalia
    .turnin 8287 >>Turn in A Terrible Purpose
    .accept 8306 >>Accept Into The Maw of Madness (level 58)
    .target Commander Mar'alith
step
    .goto Silithus,49.20,34.18,0
    >>Go to |cRXP_PICK_Mistress Natalia Mar'alith|r and do what the quest asks (Into The Maw of Madness)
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
    .turnin 8318 >>Turn in Secret Communication
    .target Bor Wildmane
step
    .goto Silithus,41.28,88.45
    >>Talk to |cRXP_FRIENDLY_Rutgar Glyphshaper|r
    .accept 8309 >>Accept Glyph Chasing (level 58)
    .target Rutgar Glyphshaper
step
    .goto Silithus,40.81,88.86,0
    >>Get |cRXP_LOOT_Hive'Regal Rubbing|r. Check the quest log for where (Glyph Chasing)
    .complete 8309,3
step
    .goto Silithus,40.81,88.86
    >>Talk to |cRXP_FRIENDLY_Frankal Stonebridge|r
    .accept 8310 >>Accept Breaking the Code (level 58)
    .target Frankal Stonebridge
step
    .goto Silithus,34.31,63.72
    >>Kill |cRXP_ENEMY_Hive'Zora Wasp|r, |cRXP_ENEMY_Hive'Zora Reaver|r or |cRXP_ENEMY_Hive'Zora Hive Sister|r (elite, bring help). Loot |cRXP_LOOT_Hive'Zora Silithid Brain|r (Breaking the Code)
    .complete 8310,2
    .mob Hive'Zora Wasp
    .mob Hive'Zora Reaver
    .mob Hive'Zora Hive Sister
step
    .goto Silithus,37.27,62.50
    >>Open |cRXP_PICK_Hive'Zora Glyphed Crystal|r. Loot |cRXP_LOOT_Hive'Zora Rubbing|r. You need |cRXP_LOOT_Geologist's Transcription Kit|r for this, which the quest gives you (Glyph Chasing)
    .complete 8309,2
    .use 20453
step
    .goto Silithus,40.86,42.22
    >>Kill |cRXP_ENEMY_Twilight Avenger|r, |cRXP_ENEMY_Twilight Geolord|r or |cRXP_ENEMY_Twilight Stonecaller|r. Loot |cRXP_LOOT_Encrypted Twilight Text|r (True Believers)
    .complete 8323,1
    .mob Twilight Avenger
    .mob Twilight Geolord
    .mob Twilight Stonecaller
step
    .goto Silithus,46.44,22.98
    >>Kill |cRXP_ENEMY_Hive'Ashi Swarmer|r, |cRXP_ENEMY_Hive'Ashi Defender|r or |cRXP_ENEMY_Hive'Ashi Stinger|r (elite, bring help). Loot |cRXP_LOOT_Hive'Ashi Silithid Brain|r (Breaking the Code)
    .complete 8310,1
    .mob Hive'Ashi Swarmer
    .mob Hive'Ashi Defender
    .mob Hive'Ashi Stinger
step
    .goto Silithus,50.87,26.76
    >>Open |cRXP_PICK_Hive'Ashi Glyphed Crystal|r. Loot |cRXP_LOOT_Hive'Ashi Rubbing|r. You need |cRXP_LOOT_Geologist's Transcription Kit|r for this, which the quest gives you (Glyph Chasing)
    .complete 8309,1
    .use 20453
step
    .goto Silithus,67.19,69.76
    >>Talk to |cRXP_FRIENDLY_Hermit Ortell|r
    .turnin 8323 >>Turn in True Believers
    .target Hermit Ortell
step
    .goto Silithus,60.97,78.77
    >>Kill |cRXP_ENEMY_Hive'Regal Slavemaker|r, |cRXP_ENEMY_Hive'Regal Spitfire|r or |cRXP_ENEMY_Hive'Regal Hive Lord|r (elite, bring help). Loot |cRXP_LOOT_Hive'Regal Silithid Brain|r (Breaking the Code)
    .complete 8310,3
    .mob Hive'Regal Slavemaker
    .mob Hive'Regal Spitfire
    .mob Hive'Regal Hive Lord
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
    .goto Silithus,48.62,37.87,0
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
