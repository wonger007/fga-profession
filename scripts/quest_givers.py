"""Where a quest giver stands, in words: the town or camp, and the tower, cellar or inn in it.

TOWNS holds spots (in percent of the zone's map) of people whom a quest's own text puts in that place ("Deputy Rainer in
Goldshire"), and of its flight point. Whoever stands close to one of them is in the same place; anyone else gets none.
A spot far from the others of its place, or in a building, only counts for the person on it.
INSIDE holds what a quest's text or a public guide says about a building, and the floor where one says it. Nobody's floor
is guessed: QuestieDB has no heights, so for the people of Classic they come from the CMaNGOS database.
"""

import math

NEAR = 60  # yards from someone known to be in the town
ALONE = 15  # where the spot is that person's own
TOGETHER = 175  # yards between spots of one town
BUILDINGS = {"at Aldrassil", "in Anvilmar", "in the Den"}  # with others standing around them
IN_INN, BY_INN = 12, 27  # yards from the innkeeper

TOWNS = {
    "Alterac Mountains": {
        "in the City of Dalaran": ((14.15, 60.05), (12.01, 70.45), (14.15, 60.05), (14.16, 59.73), (15.3, 73.93), (18.51, 65.68), (21.62, 73.18)),
        "at Ravenholdt Manor": ((84.45, 80.32), (86.02, 78.88),),
    },
    "Arathi Highlands": {
        "in Faldir's Cove": ((33.86, 80.45),),
        "in Hammerfall": ((73.8, 33.96), (73.41, 36.89), (74.72, 36.29), (73.25, 29.73), (74.54, 35.64), (74.24, 33.92), (74.04, 33.07), (73.02, 32.7),),
        "at Refuge Pointe": ((46.2, 47.75), (46.65, 47.01), (45.82, 45.46), (45.73, 46.1),),
        "in Stromgarde Keep": ((28.98, 59.68),),
    },
    "Ashenvale": {
        "in Astranaar": ((34.67, 48.84), (36.62, 49.98), (36.62, 49.58), (37.37, 51.79), (34.41, 47.99),),
        "at Forest Song": ((85.24, 44.71), (86.24, 45.86),),
        "at Maestra's Post": ((26.2, 38.7),),
        "at Silverwind Refuge": ((49.8, 67.21),),
        "at Silverwing Grove": ((61.85, 83.9),),
        "at Splintertree Post": ((73.78, 61.46), (73.06, 61.48), (73.67, 60.0), (73.03, 62.47),),
        "at the Shrine of Aessina": ((22.23, 52.98), (21.73, 53.34), (22.64, 51.92),),
        "at Xavian": ((78.33, 44.82),),
        "at Zoram'gar Outpost": ((11.65, 34.85), (11.56, 34.29), (11.9, 34.54), (12.24, 33.8),),
    },
    "Azshara": {
        "at the Ruins of Eldarath": ((42.0, 38.88),),
        "at Talrendis Point": ((12.6, 77.36), (11.81, 78.36), (11.9, 77.59),),
        "at Ursolan": ((42.28, 20.13), (41.31, 20.1), (41.67, 19.54),),
        "in Valormok": ((22.46, 51.89), (22.26, 51.48), (21.82, 52.1), (22.56, 51.42), (21.96, 49.62),),
    },
    "Badlands": {
        "in Kargath": ((2.42, 46.06), (5.88, 47.63), (4.09, 46.22), (6.49, 47.2), (3.99, 44.78),),
    },
    "Blasted Lands": {
        "in Nethergarde Keep": ((67.65, 19.17), (66.52, 21.39), (65.23, 15.33), (65.54, 24.34),),
    },
    "Burning Steppes": {
        "at Flame Crest": ((65.24, 24.0),),
        "at Morgan's Vigil": ((84.33, 68.33),),
    },
    "Darkshore": {
        "in Auberdine": ((37.7, 43.41), (37.44, 41.84), (36.62, 45.59), (35.74, 43.71), (36.97, 44.13), (37.69, 40.66), (39.37, 43.48), (37.32, 43.64), (37.4, 40.13), (36.1, 44.93), (38.14, 41.11), (38.33, 43.04), (36.34, 45.58),),
        "in Bashal'Aran": ((44.17, 36.29),),
        "at the Grove of the Ancients": ((43.55, 76.29), (43.75, 76.5),),
    },
    "Desolace": {
        "in Gelkis Village": ((35.46, 92.23), (34.46, 86.93),),
        "at Ghost Walker Post": ((56.19, 59.57), (55.41, 55.81),),
        "at the Kodo Graveyard": ((47.83, 61.83),),
        "at Kormek's Hut": ((62.33, 38.99),),
        "in Magram Village": ((70.47, 70.42),),
        "at Nijel's Point": ((66.74, 10.87), (63.83, 10.67), (66.52, 7.91), (66.44, 11.82), (68.5, 8.88), (64.66, 10.54),),
        "at Scrabblescrew's Camp": ((60.86, 61.86),),
        "in Shadowprey Village": ((24.09, 68.21), (22.45, 73.12), (22.64, 71.97), (25.82, 68.21), (25.32, 67.05), (23.22, 70.33), (21.6, 74.13),),
    },
    "Dun Morogh": {
        "in Anvilmar": ((28.79, 66.18), (28.55, 67.64),),
        "in Brewnall Village": ((30.19, 45.53), (31.53, 44.65),),
        "in Coldridge Valley": ((29.18, 67.45), (28.37, 67.51), (28.83, 67.24), (28.83, 68.33),),
        "at Gol'Bolar Quarry": ((69.16, 54.8),),
        "in Kharanos": ((46.83, 52.36), (47.67, 52.31), (45.81, 53.04), (47.34, 52.19), (47.18, 52.61), (45.89, 49.39), (46.73, 53.83), (45.34, 51.94),),
        "at the Misty Pine Refuge": ((57.73, 44.88),),
        "at Steelgrill's Depot": ((49.43, 48.41), (50.08, 49.42)),
    },
    "Durotar": {
        "in Razor Hill": ((53.95, 42.59), (54.26, 42.93), (52.24, 43.15), (51.11, 42.45), (51.85, 43.49), (49.88, 40.39), (52.18, 40.8), (51.51, 41.64), (51.81, 40.88), (54.17, 41.93),),
        "in Sen'jin Village": ((56.69, 73.74), (55.95, 74.72), (55.96, 73.93), (55.28, 75.49), (56.31, 74.33),),
        "in the Den": ((42.06, 68.33), (40.47, 68.0),),
        "in the Valley of Trials": ((42.06, 68.33), (41.28, 68.0), (42.4, 69.17), (42.89, 69.44), (44.63, 68.65),),
    },
    "Duskwood": {
        "at Sven's Camp": ((7.71, 33.2),),
        "at the Beggar's Haunt": ((87.81, 35.63),),
        "in Darkshire": ((73.75, 43.48), (75.75, 47.57), (72.62, 47.62), (75.79, 45.32), (73.54, 46.82), (75.32, 49.02), (73.78, 44.49), (77.49, 44.29),),
    },
    "Dustwallow Marsh": {
        "in Brackenwall Village": ((37.15, 33.09), (36.29, 31.41), (35.21, 30.66), (36.42, 31.88), (36.53, 30.79), (37.37, 31.39), (35.56, 31.88),),
        "in Theramore": ((67.48, 51.3), (64.75, 50.43), (66.34, 45.47), (66.42, 49.26), (66.46, 45.15), (67.88, 48.24), (68.05, 48.11), (68.21, 48.62), (68.84, 53.22)),
    },
    "Eastern Plaguelands": {
        "in Darrowshire": ((31.15, 77.98),),
        "at Light's Hope Chapel": ((70.68, 48.46), (71.34, 49.36), (71.66, 49.94), (71.7, 48.69), (71.28, 48.04), (71.24, 49.9), (71.15, 50.55), (70.37, 47.94), (69.93, 53.72),),
        "in Terrordale": ((11.36, 26.37),),
    },
    "Elwynn Forest": {
        "at the Eastvale Logging Camp": ((82.47, 63.83), (79.22, 69.03),),
        "in Goldshire": ((46.38, 62.05), (43.32, 65.7), (41.71, 65.54), (42.11, 65.93), (42.14, 67.26), (44.37, 65.99), (41.79, 66.37),),
        "at Northshire Abbey": ((48.92, 41.61), (48.17, 42.94), (50.69, 39.35), (49.47, 41.59), (50.43, 42.12), (49.81, 39.49), (49.61, 40.41),),
        "at Ridgepoint Tower": ((84.75, 79.3),),
        "at the Maclure Vineyards": ((43.13, 85.72),),
        "at the Stonefield Farm": ((34.66, 84.48),),
        "in the Tower of Azora": ((65.1, 69.84), (64.93, 70.71),),
    },
    "Felwood": {
        "at Bloodvenom Post": ((34.73, 52.79), (34.21, 52.34), (34.44, 53.96),),
        "in the Emerald Sanctuary": ((51.21, 82.11), (50.89, 81.62),),
        "in Talonbranch Glade": ((62.49, 24.24),),
        "at Timbermaw Hold": ((65.18, 2.68), (65.69, 2.81),),
    },
    "Feralas": {
        "at Camp Mojache": ((74.43, 42.91), (75.8, 43.58), (74.42, 43.36), (74.91, 42.46), (75.94, 42.74), (74.91, 44.02), (74.4, 44.0), (76.18, 43.83), (75.7, 44.31), (75.45, 44.36),),
        "in Feathermoon Stronghold": ((30.24, 43.25), (30.63, 42.71), (31.86, 45.13), (32.45, 43.79), (30.08, 45.06), (30.28, 46.17), (31.04, 43.12), (31.78, 45.5),),
        "at the Lariss Pavilion": ((76.91, 37.35),),
        "in Thalanaar": ((89.64, 46.57), (89.5, 45.85),),
    },
    "Hillsbrad Foothills": {
        "in Southshore": ((51.46, 58.39), (49.47, 58.73), (50.57, 57.09), (50.0, 57.35), (50.35, 59.05), (52.19, 55.48), (48.14, 59.11), (52.13, 58.74), (49.34, 52.27),),
        "in Tarren Mill": ((61.44, 19.06), (63.24, 20.66), (62.63, 20.65), (63.88, 19.66), (61.5, 20.93), (62.67, 18.88), (60.14, 18.62),),
    },
    "Loch Modan": {
        "at Ironband's Excavation Site": ((65.93, 65.62),),
        "at the Farstrider Lodge": ((81.76, 61.66), (81.73, 64.14), (83.47, 65.46),),
        "in Thelsamar": ((37.24, 47.38), (33.94, 50.95), (32.63, 49.74), (37.07, 49.38), (34.83, 49.28),),
    },
    "Moonglade": {
        "in Nighthaven": ((51.69, 45.1), (56.21, 30.64), (53.65, 35.26),),
    },
    "Mount Hyjal": {
        "in Barkskin Burrow": ((21.77, 79.37),),
        "in the Cradle of Tranquility": ((41.15, 45.16),),
        "in Dae'gun": ((63.32, 25.82),),
        "in Elderwild": ((15.75, 50.73), (13.82, 54.75), (12.93, 52.85), (15.64, 49.99), (13.77, 53.06),),
        "at the Shrine of Aviana": ((54.48, 63.91),),
        "at the Summit of Eternity": ((68.85, 50.6),),
    },
    "Mulgore": {
        "on Skywatcher Plateau": ((33.4, 22.58),),
        "in Bloodhoof Village": ((46.23, 60.8), (46.93, 59.65), (44.97, 61.4), (46.67, 63.38), (45.93, 64.16), (47.67, 62.68), (46.68, 63.83), (46.88, 61.19), (44.16, 63.8), (47.52, 63.58), (46.54, 64.94),),
        "at Camp Narache": ((43.89, 76.66), (44.35, 76.77), (44.58, 76.56), (44.47, 77.5),),
        "on Red Cloud Mesa": ((44.18, 77.03), (43.96, 76.35),),
    },
    "Redridge Mountains": {
        "in Lakeshire": ((22.63, 47.38), (27.05, 48.64), (24.9, 44.45), (28.41, 48.97), (24.15, 53.63), (25.64, 60.0), (26.45, 57.85), (21.17, 46.58), (25.88, 47.27), (22.97, 52.04),),
        "at Three Corners": ((9.71, 70.86),),
    },
    "Riverglades": {
        "in Bolder'ok": ((65.59, 21.32), (64.5, 14.69), (67.24, 21.75), (67.0, 17.18),),
        "on the Eastwind Shore": ((91.26, 39.72),),
        "in Farholde Keep": ((60.62, 81.51), (66.15, 79.62), (66.67, 81.01), (63.84, 82.22), (65.55, 78.97), (61.82, 83.08), (63.39, 80.64), (63.53, 85.09),),
        "in Powderfuse Port": ((79.45, 52.71), (77.1, 52.9), (78.85, 54.23), (75.99, 52.65),),
        "in Rog'mar": ((60.46, 47.86), (59.39, 45.63), (58.13, 45.32), (59.51, 43.96), (59.92, 45.97), (58.58, 44.61), (59.58, 45.12),),
        "at Southern Watch": ((36.38, 75.75), (39.57, 74.67),),
        "in Sunnyglade": ((49.95, 46.99),),
        "at Terral's Watch": ((59.53, 63.97),),
        "at Turner's Logging Camp": ((41.18, 62.92),),
    },
    "Searing Gorge": {
        "in Blackrock Mountain": ((32.13, 94.7),),
        "at Thorium Point": ((37.94, 30.86),),
    },
    "Shen'dralas": {
        "at Bristleback Retreat": ((72.73, 31.17),),
        "in the Forlorn Gardens": ((69.66, 71.78),),
        "at the Magram Front": ((59.27, 53.93),),
    },
    "Silithus": {
        "at the Ironforge Brigade Outpost": ((32.88, 52.53), (33.29, 51.06)),
        "in Bronzebeard's Encampment": ((40.81, 88.86), (41.28, 88.45)),
        "at Cenarion Hold": ((49.2, 34.18), (51.15, 38.29), (49.98, 36.35), (51.61, 38.63), (51.96, 38.16), (49.67, 37.46), (48.57, 37.78), (49.45, 36.45), (52.13, 39.14), (50.58, 34.45),),
        "at Valor's Rest": ((81.87, 18.93),),
    },
    "Silverpine Forest": {
        "at the Ivar Patch": ((53.43, 12.59), (53.46, 13.43),),
        "at the Sepulcher": ((44.2, 39.81), (42.8, 40.86), (43.42, 40.86), (43.98, 40.93), (42.91, 41.99), (43.42, 41.68), (45.62, 42.6),),
    },
    "Stonetalon Mountains": {
        "at Malaka'jin": ((74.54, 97.94), (73.25, 95.13),),
        "on Stonetalon Peak": ((37.1, 8.1), (36.44, 7.18),),
        "at Sun Rock Retreat": ((47.2, 61.16), (47.36, 64.25), (47.46, 58.38), (45.12, 59.84),),
        "in Windshear Crag": ((58.99, 62.6),),
    },
    "Stranglethorn Vale": {
        "in Booty Bay": ((27.12, 77.21), (28.36, 76.35), (27.23, 76.87), (27.6, 77.48), (28.52, 75.86), (27.69, 76.66), (28.29, 77.59), (26.76, 76.38), (28.87, 75.42), (26.35, 73.56), (28.1, 76.22),),
        "at Grom'gol Base Camp": ((31.49, 29.75), (32.54, 29.35), (32.27, 27.71),),
        "at the Rebel Camp": ((38.04, 3.01), (37.83, 3.56),),
        "on Yojamba Isle": ((15.04, 15.13), (15.26, 15.5),),
    },
    "Swamp of Sorrows": {
        "in Stonard": ((47.79, 54.94), (44.29, 52.43), (46.07, 54.83),),
        "at the Harborage": ((25.98, 31.4),),
    },
    "Tanaris": {
        "at the Caverns of Time": ((65.27, 50.03),),
        "in Gadgetzan": ((51.81, 28.66), (50.89, 26.96), (50.21, 27.48), (52.63, 28.11), (52.48, 27.33), (51.57, 26.76), (52.82, 27.4), (51.46, 28.81), (52.46, 28.51), (51.01, 27.36), (51.66, 27.83), (51.01, 29.34),),
        "in Steamwheedle Port": ((67.11, 23.98), (66.99, 22.36), (67.35, 23.98), (67.6, 23.15),),
    },
    "Teldrassil": {
        "at Aldrassil": ((59.17, 40.44), (57.81, 41.65),),
        "in the Ban'ethil Barrow Den": ((44.94, 61.59),),
        "in Dolanaar": ((56.68, 59.49), (56.0, 59.52), (57.64, 60.8), (56.14, 61.71), (55.96, 57.27), (55.29, 56.82), (57.12, 61.3), (56.08, 57.72),),
        "at Lake Al'Ameth": ((60.9, 68.49),),
        "in Rut'theran Village": ((55.5, 92.05), (58.4, 94.02),),
        "in Shadowglen": ((60.9, 41.96), (59.64, 38.66),),
        "in Starbreeze Village": ((66.26, 58.52),),
        "in the Oracle Glade": ((38.32, 34.36), (36.71, 34.16),),
    },
    "The Barrens": {
        "at Camp Taurajo": ((45.58, 59.04), (44.86, 59.14), (44.62, 59.27), (45.1, 57.68), (44.45, 59.15),),
        "at Far Watch Post": ((61.38, 21.12),),
        "on Fray Island": ((68.62, 49.16),),
        "at Northwatch Hold": ((63.34, 58.75),),
        "in Ratchet": ((62.05, 39.41), (62.68, 36.23), (62.37, 37.62), (63.35, 38.45), (62.63, 35.5), (62.26, 38.39), (63.07, 36.32), (63.09, 37.61), (62.98, 37.22), (62.45, 38.73),),
        "at the Crossroads": ((52.26, 31.93), (51.62, 30.9), (51.07, 29.63), (51.5, 30.34), (52.23, 31.01), (51.93, 30.32), (51.95, 31.58), (52.2, 31.7), (52.62, 29.84),),
        "on the Merchant Coast": ((65.04, 34.91),),
    },
    "The Hinterlands": {
        "in Aerie Peak": ((14.15, 41.57), (14.83, 44.57), (11.81, 46.76), (11.07, 46.15),),
        "in Revantusk Village": ((79.16, 79.53), (78.8, 78.25), (78.2, 81.18), (80.33, 81.54), (77.23, 80.13), (81.7, 81.76),),
    },
    "Thousand Needles": {
        "at Freewind Post": ((44.64, 50.29), (45.67, 50.74), (46.21, 51.51), (44.93, 48.92),),
        "at the Great Lift": ((31.86, 21.66),),
        "in the Shimmering Flats": ((78.14, 77.12), (80.18, 75.88), (77.79, 77.27), (78.29, 75.7), (81.63, 77.95),),
        "at Whitereach Post": ((21.54, 32.35),),
    },
    "Tirisfal Glades": {
        "at Bandarion Keep": ((22.09, 44.66),),
        "in Brill": ((58.2, 51.45), (61.26, 50.84), (57.44, 48.85), (60.59, 51.76), (61.75, 51.44), (61.82, 52.83), (61.72, 52.29), (59.43, 52.19), (59.79, 52.12), (60.93, 52.01), (60.22, 52.66),),
        "in Deathknell": ((30.84, 66.2), (32.69, 65.56), (32.13, 66.51),),
        "at the Bulwark": ((83.29, 72.34), (83.04, 71.91), (83.19, 68.45), (83.28, 69.23),),
        "in Venomweb Vale": ((86.73, 47.72),),
    },
    "Un'Goro Crater": {
        "at Fire Plume Ridge": ((51.9, 49.85),),
        "at Marshal's Refuge": ((43.62, 8.5), (45.54, 8.72), (44.66, 8.1), (44.23, 11.59), (45.23, 5.83),),
    },
    "Western Plaguelands": {
        "at Felstone Farm": ((38.4, 54.05),),
        "in Caer Darrow": ((70.57, 74.11),),
        "at Chillwind Camp": ((42.97, 84.5), (43.42, 84.83), (42.97, 83.55), (42.7, 84.03), (42.92, 85.06),),
        "at the Writhing Haunt": ((53.73, 64.66),),
    },
    "Westfall": {
        "at Saldean's Farm": ((51.53, 32.31),),
        "in Sentinel Hill": ((53.98, 52.98), (56.42, 47.62), (56.55, 52.64),),
        "at the Westfall Lighthouse": ((30.01, 86.02),),
    },
    "Wetlands": {
        "at the Whelgar Excavation Site": ((38.18, 50.89),),
        "at Dun Modr": ((49.67, 18.23),),
        "in Menethil Harbor": ((9.86, 57.49), (10.84, 60.43), (11.88, 58.82), (8.66, 58.12), (10.1, 56.9), (7.92, 55.8), (8.55, 55.74), (8.32, 58.57), (10.9, 59.64), (9.49, 59.69),),
        "in the Green Belt": ((56.37, 40.4),),
    },
    "Winterspring": {
        "in Everlook": ((60.88, 37.62), (61.32, 36.9), (61.92, 38.3), (60.99, 38.78), (61.36, 38.83), (62.33, 36.61),),
        "in Starfall Village": ((52.14, 30.43),),
    },
    "Zephras Isle": {
        "at the Shrine of Flames": ((51.24, 86.19),),
        "in the Gustberry Lowlands": ((65.19, 50.35), (51.24, 86.19),),
        "in Shadowgale Forest": ((53.96, 38.9), (61.76, 39.13),),
        "in Shen'dar Village": ((43.85, 43.84), (45.67, 45.5), (44.77, 44.56), (43.08, 46.31), (43.29, 43.37), (44.88, 45.53), (45.02, 48.44),),
        "at the Shrine of Akir": ((63.79, 50.54),),
        "in Thendal Grove": ((42.76, 23.66), (41.66, 23.33), (47.25, 21.98), (42.05, 23.49),),
        "in Valanaar": ((59.56, 72.63), (66.17, 76.51), (62.89, 77.44), (59.92, 72.87), (62.1, 73.34),),
        "at the Windfield Orchard": ((46.7, 81.95),),
    },
}

# Name -> (the town or zone this is about, where in it).
INSIDE = {
    # Up or down. Told by the user, quest texts and public guides, and else measured: the CMaNGOS database has the height of
    # everyone from Classic, and who is listed stands a floor or more above or below what is right beside them.
    "Acolyte Dellis": ("Stormwind City", "upstairs"),
    "Adjutant Tesoran": ("Theramore", "upstairs in the keep"),
    "Aldia": ("Dolanaar", "upstairs"),
    "Ambassador Ardalan": ("Nethergarde Keep", "at the top of the tower"),
    "Arch Druid Fandral Staghelm": ("Darnassus", "at the top of the tree in the Cenarion Enclave"),
    "Archaeologist Flagongut": ("Menethil Harbor", "upstairs in the inn"),
    "Archmage Tervosh": ("Theramore", "at the top of the tower"),
    "Argent Guard Manados": ("Darnassus", "upstairs"),
    "Baron Revilgaz": ("Booty Bay", "on the top floor of the tavern"),
    "Beetix Ficklespragg": ("Cenarion Hold", "upstairs"),
    "Brewmeister Bilger": ("Southshore", "in the cellar of the inn"),
    "Brock Stoneseeker": ("Thelsamar", "downstairs in the house"),
    "Brother Crowley": ("Stormwind City", "in the crypt under the Cathedral of Light"),
    "Brother Neals": ("Northshire Abbey", "at the very top, in the bell tower"),
    "Captain Garran Vimes": ("Theramore", "upstairs in the keep"),
    "Captain Rugelfuss": ("Loch Modan", "upstairs in the southern guard tower"),
    "Captain Stoutfist": ("Menethil Harbor", "upstairs in the keep"),
    "Captured Mountaineer": ("Brill", "in the cellar of the tavern"),
    "Captured Scarlet Zealot": ("Brill", "in the cellar of the tavern"),
    "Chromie": ("Western Plaguelands", "upstairs in the Andorhal Inn"),
    "Clerk Lendry": ("Theramore", "upstairs in the keep"),
    "Commander Samaul": ("Theramore", "upstairs in the keep"),
    "Dalia the Collector": ("Thendal Grove", "at the west foot of the stone tower"),
    "Danitha Morr": ("Bandarion Keep", "upstairs in the council room"),
    "Darsok Swiftdagger": ("the Crossroads", "at the top of the tower"),
    "Dawnwatcher Selgorm": ("Darnassus", "upstairs"),
    "Dawnwatcher Shaedlass": ("Darnassus", "upstairs"),
    "Deeg": ("Booty Bay", "upstairs in the inn"),
    "Dendrite Starblaze": ("Nighthaven", "upstairs"),
    "Dispatch Commander Ruag": ("Stonard", "upstairs"),
    "Ebru": ("The Barrens", "in the cave above the entrance"),
    "Elling Trias": ("Stormwind City", "upstairs in the cheese shop"),
    "Fahrad": ("Ravenholdt Manor", "upstairs"),
    "Falla Sagewind": ("The Barrens", "on top of the mountain"),
    "Fel'zerul": ("Stonard", "upstairs"),
    "Fleet Master Seahorn": ("Booty Bay", "on the top floor of the tavern"),
    "Furl Scornbrow": ("Durotar", "at the top of the watchtower on the hill northwest of Razor Hill"),
    "Galamav the Marksman": ("Kargath", "at the top of the tower"),
    "Gar'Thok": ("Razor Hill", "upstairs"),
    "Gazlowe": ("Ratchet", "upstairs"),
    "Ginro Hearthkindle": ("Feathermoon Stronghold", "upstairs"),
    "Gretchen Dedmar": ("Brill", "upstairs in the inn"),
    "Gryan Stoutmantle": ("Sentinel Hill", "at the stone tower, on the ground floor"),
    "Haleh": ("Winterspring", "at the top of the mountain of Mazthoril"),
    "Helgrum the Swift": ("Stonard", "upstairs"),
    "High Executor Hadrec": ("the Sepulcher", "down in the crypt"),
    "High Sorcerer Andromath": ("Stormwind City", "at the top of the mages' tower"),
    "Highlord Taelan Fordring": ("Western Plaguelands", "upstairs in the keep of Hearthglen"),
    "Janice Felstone": ("Felstone Farm", "upstairs in the house"),
    "Jarkal Mossmeld": ("Kargath", "upstairs in the inn"),
    "Jern Hornhelm": ("Thelsamar", "downstairs in the house"),
    "Kadrak": ("The Barrens", "at the top of the northern watch tower"),
    "Kebok": ("Booty Bay", "upstairs in the inn"),
    "Krazek": ("Booty Bay", "upstairs in the inn"),
    "Lady Jaina Proudmoore": ("Theramore", "at the top of the tower"),
    "Lexlort": ("Kargath", "at the top of the tower"),
    "Lord Jorach Ravenholdt": ("Ravenholdt Manor", "upstairs"),
    "Master Mathias Shaw": ("Stormwind City", "upstairs at the barracks"),
    "Mathrengyl Bearwalker": ("Darnassus", "on the middle floor of the tree in the Cenarion Enclave"),
    "Mountaineer Stormpike": ("Loch Modan", "upstairs in the northern guard tower"),
    "Mountaineer Wallbang": ("Loch Modan", "at the southern guard tower, on the ground floor"),
    "Nalpak": ("The Barrens", "in the cave above the entrance"),
    "Narret Shadowgrove": ("Dolanaar", "upstairs"),
    "Noggle Ficklespragg": ("Cenarion Hold", "upstairs"),
    "Quintis Jonespyre": ("Feathermoon Stronghold", "at the very top"),
    "Raleigh the Devout": ("Southshore", "upstairs in the inn"),
    "Rorian the Dayseeker": ("Thendal Grove", "up the ramp, on the platform of the great tree"),
    "Scout Riell": ("Sentinel Hill", "at the top of the tower"),
    "Sentinel Elissa Starbreeze": ("Auberdine", "upstairs"),
    "Tallonkai Swiftroot": ("Dolanaar", "on the top floor, above Aldia"),
    "Tenaron Stormgrip": ("Teldrassil", "at the top of Aldrassil"),
    "Thadius Grimshade": ("Nethergarde Keep", "at the top of the tower"),
    "Theocritus": ("the Tower of Azora", "on the top floor"),
    "Tyrande Whisperwind": ("Darnassus", "on the upper level of the Temple of the Moon"),
    "Valennia Stormfist": ("Valanaar", "in the top room of the tower"),
    "Vish Kozus": ("Cenarion Hold", "at the very top"),
    "Warlord Goretooth": ("Kargath", "at the top of the tower"),
    "Wiley the Black": ("Lakeshire", "upstairs in the inn"),
    "Wizbang Cranktoggle": ("Auberdine", "upstairs in the inn"),
    # In or at a building, from quest texts (Alba and Gryan: public guides)
    "Abercrombie": ("Duskwood", "in his shack north of the Raven Hill Cemetery"),
    "Alba Fairmoon": ("Sentinel Hill", "in the inn"),
    "Angus Stern": ("Stormwind City", "in the Blue Recluse"),
    "Apothecary Zinge": ("Undercity", "in the Apothecarium"),
    "Archmage Malin": ("Stormwind City", "in the Mage Quarter"),
    "Aurora Skycaller": ("Eastern Plaguelands", "near the Northpass Tower"),
    "Azore Aldamort": ("Desolace", "by the sealed tower in Ethel Rethor"),
    "Bailiff Conacher": ("Lakeshire", "in the town hall"),
    "Balthule Shadowstrike": ("Darkshore", "near the Tower of Althalaxx"),
    "Bethor Iceshard": ("Undercity", "in the Magic Quarter"),
    "Bishop DeLavey": ("Stormwind City", "in Stormwind Keep"),
    "Brother Kristoff": ("Stormwind City", "in Cathedral Square"),
    "Brother Paxton": ("Northshire Abbey", "in the library"),
    "Caretaker Alaric": ("Stromgarde Keep", "in the crypt"),
    "Clerk Daltry": ("Darkshire", "in the town hall"),
    "Daniel": ("Northshire Abbey", "in the library"),
    "Deputy Rainer": ("Elwynn Forest", "at the barracks"),
    "Doctor Martin Felben": ("Undercity", "in the Apothecarium"),
    "Evert Sorisam": ("Stormwind City", "in The Finest Thread"),
    "Gerrig Bonegrip": ("Ironforge", "in the Forlorn Cavern"),
    "Gornek": ("Durotar", "in the Den"),
    "Grimand Elmore": ("Stormwind City", "in the Dwarven District"),
    "High Explorer Magellas": ("Ironforge", "in the Hall of Explorers"),
    "Highlord Bolvar Fordragon": ("Stormwind City", "in Stormwind Keep"),
    "Historian Biraxas": ("Shen'dralas", "in the temple"),
    "Historian Karnik": ("Ironforge", "in the Hall of Explorers"),
    "J.D. Collie": ("Un'Goro Crater", "in the cave at Marshal's Refuge"),
    "Jesper": ("Stormwind City", "in the orphanage"),
    "Karus": ("Orgrimmar", "in the bank"),
    "Katherine the Pure": ("Stormwind City", "in the Cathedral of Light"),
    "Keeper Bel'dugur": ("Undercity", "in the Apothecarium"),
    "Lariia": ("Darnassus", "in the Temple of the Moon"),
    "Lord Grayson Shadowbreaker": ("Stormwind City", "in the Cathedral of Light"),
    "Magister Kirandis": ("Shen'dralas", "in the temple"),
    "Major Samuelson": ("Stormwind City", "in Stormwind Keep"),
    "Marshal McBride": ("Northshire Abbey", "just inside"),
    "Milton Sheaf": ("Stormwind City", "in the Royal Library in Stormwind Keep"),
    "Mithera": ("Shen'dralas", "at the temple"),
    "Morgan Pestle": ("Stormwind City", "in the Trade District"),
    "Mountaineer Cobbleflint": ("Loch Modan", "at the southern guard tower"),
    "Mountaineer Gravelgaw": ("Loch Modan", "at the southern guard tower"),
    "Norric Lochthane": ("Loch Modan", "at his house on the northwest coast of the Loch"),
    "Orphan Matron Nightingale": ("Stormwind City", "in the Cathedral District"),
    "Peacekeeper Vaaniel": ("Zephras Isle", "on the ground beside the road, not at the watchtower"),
    "Priestess A'moora": ("Darnassus", "in the Temple of the Moon"),
    "Roy Lewells": ("Stormwind City", "in the Park"),
    "Sentinel Dalia Sunblade": ("Darnassus", "in the Temple of the Moon"),
    "Sister Rowland": ("Farholde Keep", "in the chapel"),
    "Sprite Jumpsprocket": ("Stormwind City", "in the Dwarven District"),
    "Uthel'nay": ("Orgrimmar", "in the Darkbriar Lodge"),
    "Varimathras": ("Undercity", "in the Hall of the Dark Lady"),
    "Vindael": ("Shen'dralas", "at the temple"),
    "Warden Thelwater": ("Stormwind City", "at the Stockade"),
    "Yorana Windyreed": ("Zephras Isle", "at the eastern watchtower"),
}


def apart(a, b) -> float:
    return math.hypot(a[1] - b[1], a[2] - b[2]) if a[0] == b[0] else math.inf


def town(zone: str, x: float, y: float, xy) -> str:
    """The town someone stands in ("in Sentinel Hill"), or "". xy(x, y) gives (continent, yards, yards)."""
    here, found = xy(x, y), []
    for place, percents in TOWNS.get(zone, {}).items():
        spots = [xy(*spot) for spot in percents]
        for spot in spots:
            shared = place not in BUILDINGS and any(0 < apart(spot, other) <= TOGETHER for other in spots)
            if (far := apart(here, spot)) <= (NEAR if shared else ALONE):
                found.append((far, place))
    return min(found)[1] if found else ""


def stands(name: str, zone: str, x: float, y: float, xy, innkeepers) -> str:
    """Where this quest giver stands ("in Sentinel Hill, in the inn"), or ""."""
    place = town(zone, x, y, xy)
    about, inside = INSIDE.get(name, ("", ""))
    if about != zone and not place.endswith(f" {about}"):
        inside = ""
    if not inside and not name.startswith("Innkeeper "):
        far = min((apart(xy(x, y), inn) for inn in innkeepers), default=math.inf)
        inside = "in the inn" if far <= IN_INN else "in or next to the inn" if far <= BY_INN else ""
    if inside and place and any(inside.endswith(f" {word}") for word in (place.split(" ", 1)[1], place.split(" ", 1)[1].split()[-1])):
        place = ""  # said already
    return ", ".join(filter(None, (place, inside)))
