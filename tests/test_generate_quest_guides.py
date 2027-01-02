#!/usr/bin/env python3
"""Tests of the quest guide generator with a small made-up set of quests.

    python3 tests/test_generate_quest_guides.py
"""

import pathlib
import re
import sys
import tempfile
import types
import unittest
import unittest.mock

sys.dont_write_bytecode = True
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent / "scripts"))

import generate_quest_guides as gen  # noqa: E402
import questiedb  # noqa: E402
import dungeon_items  # noqa: E402
import kill_order  # noqa: E402
import quest_givers  # noqa: E402
import quest_places  # noqa: E402
import travel  # noqa: E402
import validate_guides as val  # noqa: E402

WESTFALL, DEADMINES = 40, 1581


def wants(*items):
    return {"objectives": {3: table(*(table(i) for i in items))}}


def table(*values):
    return dict(enumerate(values, 1))


def npc(name, area, *places, side=None):
    return {"name": name, "spawns": {area: table(*(table(x, y) for x, y in places))}, "friendlyToFaction": side}


def quest(name, giver, taker=None, kill=None, **more):
    row = {
        "name": name, "startedBy": {1: table(giver)}, "finishedBy": {1: table(taker or giver)}, "requiredLevel": 10,
        "questLevel": 12, "zoneOrSort": WESTFALL,
    }
    if kill:
        row["objectives"] = {1: table(*(table(k) for k in kill))}
    return row | more


NPCS = {
    1: npc("Near Giver", WESTFALL, (50, 50), side="A") | {"questStarts": table(10)},
    2: npc("Far Giver", WESTFALL, (90, 90), side="A"),
    3: npc("Wolf", WESTFALL, (52, 50)),
    4: npc("Boar", WESTFALL, (88, 90)),
    5: npc("Boss", DEADMINES, (-1, -1)),
    6: npc("Second Boss", DEADMINES, (-1, -1)),
    7: npc("Prisoner", DEADMINES, (-1, -1), side="A"),
    8: npc("Horde Giver", WESTFALL, (50, 51), side="H"),
    20: npc("Boar in the Wild", WESTFALL, (52, 50), side="AH") | {"factionID": 189},
    21: npc("Vendor Far Off", 141, (50, 50), side="A"),
    23: npc("New Friend", WESTFALL, (50, 50)) | {"questEnds": table(10)},
    24: npc("Credit", WESTFALL, (60, 60)),
    25: npc("Talking Boss", WESTFALL, (60, 60), side="AH") | {"factionID": 15, "npcFlags": 1, "rank": 1},
    26: npc("Wolf", WESTFALL, (56, 50)),
    30: npc("Pirate Boss", WESTFALL, (55, 50)) | {"questStarts": table(99), "factionID": 119},
    31: npc("Own Leader", WESTFALL, (55, 51), side="A") | {"npcFlags": 3, "rank": 3, "factionID": 12},
    28: npc("Kit Vendor", 16, (50, 50), side="AH"),
    27: npc("Azshara Elf", 16, (50, 50)),
    22: npc("Guard in Orgrimmar", 1637, (50, 50), side="AH"),
}
ITEMS = {
    1: {"name": "Tube", "class": 7, "vendors": table(21)},
    2: {"name": "Heart", "npcDrops": table(4, 21), "objectDrops": table(1)},
    3: {"name": "Token", "npcDrops": table(1)},
    4: {"name": "Kit", "class": 12, "vendors": table(28), "npcDrops": table(28)},
    6: {"name": "Chapter", "class": 12, "questRewards": table(11)},
    5: {"name": "Potion", "class": 0, "requiredLevel": 15},
}
OBJECTS = {1: npc("Far Chest", 141, (50, 50))}


def world(quests, faction="Alliance"):
    side = {"quest": quests, "npc": NPCS, "object": OBJECTS, "item": ITEMS}
    entrance = {2: {}, 4: table(table(WESTFALL, 42.0, 71.0))}
    w = gen.World(
        {faction: side, "parent": {}, "seen": set(quests), "first": {}, "dungeons": {DEADMINES: entrance}}, faction
    )
    w.elite = {}
    return w


def text(guide, order, gray=False):
    """The steps. Without what makes gray and skipped quests skip themselves, unless asked for: the route is the same."""
    as_is = {"last_green": gen.last_green, "may_skip": gen.may_skip}
    with unittest.mock.patch.multiple(gen, **as_is if gray else {"last_green": lambda level: None, "may_skip": lambda guide: set()}):
        return "\n".join("\n".join(step) for step in gen.Writer(guide, order).write())


def zone(quests, gray=False):
    return text(*gen.zone_guide(world(quests), WESTFALL, set(quests)), gray)


def dungeon(quests):
    w = world(quests)
    return text(*gen.dungeon_guide(w, DEADMINES, gen.dungeon_quests(w, DEADMINES)))


class Parser(unittest.TestCase):
    def test_reads_lua_tables_as_data(self):
        row = questiedb.Parser('{"a\\"b", -2.5, {nil, true}, [7] = {x = 1}}', 0, {}).expr()
        self.assertEqual((row[1], row[2], row[3].get(2), row[7]["x"]), ('a"b', -2.5, True, 1))


class Zones(unittest.TestCase):
    def test_batches_pickups_and_turn_ins(self):
        out = zone({
            10: quest("Wolves", 1, kill=[3]), 11: quest("More Wolves", 1, kill=[3]), 12: quest("Boars", 2, kill=[4]),
        })
        self.assertEqual(out.count("Talk to |cRXP_FRIENDLY_Near Giver|r"), 2, out)
        self.assertEqual(out.count("Talk to |cRXP_FRIENDLY_Far Giver|r"), 2, out)
        self.assertIn("Kill |cRXP_ENEMY_Wolf|r (Wolves, More Wolves)", out)

    def test_prerequisites_come_first(self):
        out = zone({10: quest("Second", 1, preQuestSingle=table(11)), 11: quest("First", 2, kill=[4])})
        self.assertLess(out.index(".turnin 11"), out.index(".accept 10"), out)

    def test_stays_in_the_zone(self):
        NPCS[9] = npc("Far Away", 12, (50, 50), side="A")
        out = zone({
            10: quest("Wolves", 1, kill=[3]), 11: quest("Boars", 1, taker=9, kill=[4]),
            12: quest("Bring It", 9, taker=1, kill=[3]), 13: quest("After", 1, preQuestSingle=table(12)),
        })
        self.assertNotIn(".goto Elwynn", out)
        self.assertNotIn(".turnin 11", out)
        self.assertIn("Boars: keep it, you turn it in when you go to Far Away in Elwynn Forest", out)
        self.assertNotIn(".accept 12", out)
        self.assertRegex(out, r"\.turnin 12 .*\n(.*\n)*?\.isOnQuest 12")
        self.assertIn(".isQuestTurnedIn 12", out)

    def test_leaves_out_the_other_factions_quests(self):
        self.assertEqual(world({10: quest("Theirs", 8), 11: quest("Ours", 1)}).usable, {11})

    def test_leaves_out_quests_from_the_other_factions_capital(self):
        self.assertEqual(world({10: quest("Theirs", 22), 11: quest("Ours", 1)}).usable, {11})

    def test_wild_animals_are_killed_and_friends_are_asked(self):
        out = zone({10: quest("Boars", 1, kill=[20]), 11: quest("Token", 2, **wants(3))})
        self.assertIn("Kill |cRXP_ENEMY_Boar in the Wild|r", out)
        self.assertIn("Get |cRXP_LOOT_Token|r from |cRXP_FRIENDLY_Near Giver|r", out)

    def test_a_hostile_boss_with_quests_and_an_own_leader(self):
        w = world({10: quest("Pirates", 1)})
        self.assertEqual((w._approach(30), w._approach(31)), ("kill", "talk"))

    def test_an_item_earned_with_another_quest_waits_for_its_turn_in(self):
        out = zone({10: quest("Book", 1) | wants(6), 11: quest("Page", 2, taker=1, kill=[4])})
        self.assertLess(out.index(".turnin 11"), out.index(".complete 10,1"), out)
        self.assertIn("for turning in Page", out)

    def test_starting_quests_wait_for_their_level(self):
        low = quest("One", 1, kill=[3]) | {"requiredLevel": 1, "questLevel": 1}
        out = zone({10: low, 11: quest("Three", 1, kill=[3]) | {"requiredLevel": 3, "questLevel": 3}})
        self.assertLess(out.index(".xp 3"), out.index(".accept 11"), out)

    def test_a_new_quest_without_listed_objectives_still_asks_for_them(self):
        out = zone({90000: quest("Clear Out", 1, objectivesText=table("Slay 5 wolves."))})
        self.assertRegex(out, r"accept 90000(.*\n)*.*quest log asks.*Clear Out(.*\n)*.*turnin 90000")

    def test_names_the_tool_only_for_the_objective_that_needs_it(self):
        ITEMS[9] = {"name": "Empty Vial", "class": 12, "flags": 64}
        ITEMS[10] = {"name": "Filled Vial", "class": 12, "objectDrops": table(1)}
        ITEMS[11] = {"name": "Shopping List", "class": 12, "flags": 64}
        out = zone({10: quest("Mix", 1, **wants(2, 10), sourceItemId=9), 11: quest("Shop", 1, **wants(2), sourceItemId=11)})
        self.assertEqual(out.count("You need |cRXP_LOOT_Empty Vial|r"), 1, out)
        self.assertRegex(out, r"Loot \|cRXP_LOOT_Filled Vial\|r\. You need")
        self.assertNotIn("Shopping List", out)

    def test_a_quest_that_starts_or_ends_in_a_dungeon_is_left_to_its_guide(self):
        out = zone({10: quest("In", 1, taker=7), 11: quest("Out", 7, taker=1, preQuestSingle=table(10)), 12: quest("Wolves", 1, kill=[3])})
        self.assertIn(".accept 10", out)
        self.assertNotIn(".turnin 10", out)
        self.assertNotIn("Enter The Deadmines", out)

    def test_a_tool_shares_a_word_with_what_it_is_for(self):
        ITEMS[14] = {"name": "Empty Water Vial", "class": 12, "flags": 64}
        ITEMS[15] = {"name": "Vial of Dire Water", "class": 12, "objectDrops": table(1)}
        ITEMS[16] = {"name": "Crystal Restore", "class": 12}
        out = zone({10: quest("Fragments", 1, **wants(16, 15), sourceItemId=14)})
        self.assertRegex(out, r"Vial of Dire Water\|r\. You need \|cRXP_LOOT_Empty Water Vial")
        self.assertEqual(out.count("You need"), 1, out)

    def test_each_class_gets_its_own_way_to_a_shared_quest(self):
        quests = {i: quest(f"Wolves {i}", 1, kill=[3]) for i in range(20, 25)}
        quests |= {
            10: quest("Shared", 1, kill=[3], preQuestSingle=table(11, 12)),
            11: quest("Most", 1, kill=[3], requiredClasses=1503 - 256), 12: quest("Warlocks", 1, kill=[3], requiredClasses=256),
        }
        self.assertLessEqual({10, 11, 12}, gen.zone_plan(world(quests))[WESTFALL]["quests"])

    def test_an_item_in_a_box_the_quest_gives(self):
        ITEMS[12] = {"name": "Box of Orders", "class": 12, "flags": 4}
        ITEMS[13] = {"name": "Orders", "class": 12, "itemDrops": table(12)}
        self.assertIn("Open |cRXP_LOOT_Box of Orders|r", zone({10: quest("Ruse", 1, **wants(13), sourceItemId=12)}))

    def test_a_box_the_quest_gives_beats_who_drops_the_item(self):
        ITEMS[17] = {"name": "Satchel", "class": 12, "flags": 4}
        ITEMS[18] = {"name": "Barding", "class": 12, "itemDrops": table(17), "npcDrops": table(4)}
        out = zone({10: quest("Charger", 1, **wants(18), sourceItemId=17)})
        self.assertIn("Open |cRXP_LOOT_Satchel|r", out)
        self.assertNotIn("Boar", out)

    def test_says_what_to_bring_for_an_item(self):
        ITEMS[19] = {"name": "Blades", "class": 12, "npcDrops": table(1), "questRewards": table(11)}
        ITEMS[20] = {"name": "Blunderbuss", "class": 7}
        out = zone({10: quest("Supplies", 1, **wants(19)), 11: quest("Blades", 21, **wants(20), parentQuest=10)})
        self.assertRegex(out, r"Get \|cRXP_LOOT_Blades\|r from [^\n]*In return, bring \|cRXP_LOOT_Blunderbuss")

    def test_what_the_next_quest_asks_is_not_this_ones(self):
        spot = {1: "Destroy the Seed", 2: {WESTFALL: {1: table(50.0, 50.0)}}}
        out = zone({
            10: quest("Go There", 1, triggerEnd=spot, nextQuestInChain=11),
            11: quest("The Seed", 1, preQuestSingle=table(10), objectives={2: {1: {1: 1, 2: "Destroy the Seed"}}}),
        })
        self.assertNotIn(".complete 10", out)

    def test_a_finished_quest_is_turned_in_before_the_level_check_next_door(self):
        quests = {i: quest(f"Early {i}", 1, kill=[3], requiredLevel=5, questLevel=6) for i in range(10, 16)}
        quests |= {i: quest(f"Late {i}", 1, kill=[4], requiredLevel=15, questLevel=16) for i in range(30, 36)}
        guide, order = gen.zone_guide(world(quests), WESTFALL, set(quests))
        check = next(i for i in order if guide.nodes[i].kind == "L")
        last, late = [i for i in order if guide.nodes[i].kind == "T" and guide.nodes[i].quest < 30][-2:]
        for i in (last, late):  # both are in the city next door
            guide.nodes[i].at = (1657, *guide.nodes[i].at[1:])
        guide.after[late].discard(check)
        first = [i for i in order[:order.index(check)] if i not in (last, late)]
        self.assertTrue(guide._finish_first([*first, last, check, late]))
        self.assertIn(check, guide.after[late])

    def test_a_boss_that_drops_a_quest_is_killed_once(self):
        ITEMS[21] = {"name": "Log", "class": 12, "npcDrops": table(4)}
        quests = {10: quest("Final Piece", 1), 11: quest("Chief", 1, kill=[4])}
        quests[10]["startedBy"] = {3: table(21)}
        guide, _ = gen.zone_guide(world(quests), WESTFALL, set(quests))
        piece, chief = (next(i for i, n in enumerate(guide.nodes) if (n.kind, n.quest) == ("A", q)) for q in (10, 11))
        self.assertIn(piece, guide.after[chief])

    def test_the_next_quests_escort_is_not_this_ones(self):
        end = {1: "Escort Ringo home", 2: {WESTFALL: table(table(52, 50))}}
        out = zone({
            10: quest("Lost", 2, taker=1, triggerEnd=end, nextQuestInChain=11),
            11: quest("Home", 1, taker=2, triggerEnd=end, preQuestSingle=table(10)),
        })
        self.assertNotIn(".complete 10,1", out)
        self.assertIn(".complete 11,1", out)

    def test_items_come_from_the_quests_own_zone(self):
        out = zone({10: quest("Tubes", 1, **wants(1)), 11: quest("Hearts", 1, **wants(2))})
        self.assertNotIn(".goto Teldrassil", out)
        self.assertIn("Kill |cRXP_ENEMY_Boar|r. Loot |cRXP_LOOT_Heart|r", out)
        self.assertIn("Bring |cRXP_LOOT_Tube|r", out)

    def test_optional_turn_ins_never_hide_a_quest_for_everyone(self):
        NPCS[9] = npc("Far Away", 12, (50, 50), side="A")
        NPCS[10] = npc("Far Bear", 12, (60, 50))
        out = zone({10: quest("Wolves", 1, kill=[3]), 11: quest("Bears", 9, taker=1, kill=[10])})
        for step in out.split("\nstep"):
            if ".accept 10 " in step or ".turnin 10 " in step:
                self.assertNotIn(".isOnQuest", step)

    def test_sides_the_data_leaves_out(self):
        out = zone({
            10: quest("Friend", 1, kill=[23]), 11: quest("Marker", 1, kill=[24]), 12: quest("Boss", 1, kill=[25]),
        })
        self.assertNotIn("ENEMY_New Friend", out)
        self.assertNotIn("Credit", out)
        self.assertIn("Kill |cRXP_ENEMY_Talking Boss|r", out)

    def test_items_without_a_source_nearby(self):
        out = zone({
            10: quest("Testing", 1, **wants(4)), 11: quest("Brew", 1, **wants(5)),
            12: quest("Given", 1, **wants(4), sourceItemId=4),
        })
        self.assertIn("Get |cRXP_LOOT_Kit|r from |cRXP_FRIENDLY_Kit Vendor|r", out)
        self.assertIn("Bring |cRXP_LOOT_Potion|r", out)
        self.assertIn("You already carry |cRXP_LOOT_Kit|r", out)

    def test_items_to_bring_cause_no_detour(self):
        out = zone({
            10: quest("Tubes", 2, **wants(1)), 11: quest("Wolves", 1, kill=[3]), 12: quest("Boars", 2, kill=[4]),
        })
        self.assertLess(out.rindex("Far Giver"), out.index("Near Giver"), out)

    def test_escorts_start_at_once(self):
        road = {1: "Escort Farmer to the road", 2: {WESTFALL: table(table(60, 50))}}
        out = zone({
            10: quest("Escort", 1, taker=2, triggerEnd=road), 11: quest("Wolves", 1, kill=[3]),
            12: quest("Boars", 2, kill=[4]),
        })
        steps = out.split("\nstep")
        start = next(i for i, step in enumerate(steps) if ".accept 10 " in step)
        self.assertIn(".complete 10,1", steps[start + 1], out)

    def test_the_area_is_cleared_before_an_escort_leads_away(self):
        road = {1: "Escort Farmer to the road", 2: {WESTFALL: table(table(90, 88))}}
        out = zone({
            10: quest("Escort", 1, taker=2, triggerEnd=road), 11: quest("Wolves", 2, kill=[3]),
            12: quest("Boars", 2, kill=[4]),
        })
        self.assertLess(out.index(".complete 11,1"), out.index(".accept 10 "), out)

    def test_leaves_out_reputation_and_unfinished_quests(self):
        w = world({
            10: quest("Friends", 1, objectives={4: table(table(92, 3000))}), 11: quest("Praise <NYI> <TXT>", 1),
            12: quest("Field of Honor: Week 1", 1), 13: quest("Fine", 1),
        })
        self.assertEqual(w.usable, {13})

    def test_quests_for_one_class_do_not_shape_the_route(self):
        spots = {1: (0, 0), 2: (50, 0), 3: (60, 0), 4: (0, 40), 5: (61, 40)}
        nodes = [gen.Node("D", places=[(WESTFALL, x, y, ("npc", [str(k)], None))]) for k, (x, y) in spots.items()]
        after = [set() for _ in nodes]
        everyone = gen.solve(nodes[:3], after[:3])
        order = gen.solve(nodes, after, narrow={3, 4})
        self.assertEqual(sorted(order), [0, 1, 2, 3, 4])
        self.assertEqual([i for i in order if i < 3], everyone)

    def test_what_follows_a_dungeon_quest_waits_for_it(self):
        out = zone({10: quest("Boss Hunt", 1, kill=[5]), 11: quest("Next", 1, preQuestSingle=table(10))})
        step = next(step for step in out.split("\nstep") if ".accept 11 " in step)
        self.assertNotIn(".accept 10 ", step)
        self.assertIn(".isQuestTurnedIn 10", step)

    def test_level_bands_are_finished_before_the_next(self):
        NPCS[9] = npc("Far Away", 12, (50, 50), side="A")
        quests = {q: quest(f"Low {q}", 1, kill=[3]) for q in range(10, 16)}
        quests[16] = quest("Trip", 1, taker=9, requiredLevel=10)
        quests[17] = quest("Back", 9, taker=1, preQuestSingle=table(16))
        quests |= {q: quest(f"High {q}", 1, kill=[3], requiredLevel=20, questLevel=22) for q in range(20, 26)}
        out = zone(quests)
        self.assertLess(out.index(".turnin 17 "), out.index(".xp 20"), out)  # ten levels are too long to wait

    def test_lead_ins_to_a_quest_for_some_are_for_them(self):
        NPCS[9] = npc("Far Away", 12, (50, 50), side="A")
        w = world({
            10: quest("Letter", 9, taker=1), 11: quest("Oath", 1, preQuestSingle=table(10), requiredRaces=1),
            12: quest("Fine", 2),
        })
        out = text(*gen.zone_guide(w, WESTFALL, {11, 12}))
        self.assertRegex(out, r"step << [^\n]*\n\.goto Westfall,50\.00,50\.00[^s]*[^\0]*?turnin -10,1")

    def test_a_spot_with_many_mobs_is_still_outside(self):
        few = gen.Node("D", places=[(WESTFALL, 50, 50, ["Wolf"])])
        many = gen.Node("D", places=[(WESTFALL, 50, 50, ["Wolf", "Boar", "Bear", "Crab"])])
        self.assertEqual(few.place, many.place)

    def test_what_starts_the_quest_is_not_looked_for_again(self):
        letter = quest("Letter", 1, **wants(2)) | {"startedBy": {3: table(2)}}
        out = zone({10: letter, 11: quest("Fine", 1)})
        self.assertIn("You already carry |cRXP_LOOT_Heart|r", out)
        self.assertEqual(out.count("LOOT_Heart|r"), 2, out)

    def test_what_the_quest_before_gave_is_carried(self):
        ITEMS[8] = {"name": "Box", "class": 12, "questRewards": table(10)}
        ITEMS[7] = {"name": "Heart", "class": 12}
        out = zone({
            10: quest("Treasure", 1), 11: quest("Secrets", 1, **wants(8), preQuestSingle=table(10)),
            12: quest("Relic", 1, **wants(2), sourceItemId=7),
        })
        self.assertIn("You already carry |cRXP_LOOT_Box|r", out)
        self.assertIn("You already carry |cRXP_LOOT_Heart|r", out)

    def test_a_quest_for_much_higher_levels_waits_for_a_level_check(self):
        out = zone({10: quest("Wolves", 1, kill=[3]), 11: quest("Boars", 1, kill=[4], requiredLevel=25, questLevel=28)})
        self.assertLess(out.index(".complete 10,1"), out.index(".xp 25"), out)
        self.assertLess(out.index(".xp 25"), out.index(".accept 11"), out)

    def test_nothing_to_do_in_the_other_factions_capital(self):
        self.assertEqual(world({10: quest("Mural", 1, kill=[22]), 11: quest("Fine", 1)}).usable, {11})

    @staticmethod
    def of_levels(*levels, start=10, **more):
        return {start + i: quest(f"Quest {start + i}", 1, kill=[3], requiredLevel=n, questLevel=n, **more) for i, n in enumerate(levels)}

    def test_a_part_starts_at_the_level_a_quarter_of_it_can_be_done_at(self):
        def levels(quests, mobs=None):
            w = world(quests)
            w.mob_level = mobs or {}
            return [p.levels() for p in gen.split_levels(w, WESTFALL, set(quests))]

        at = lambda *of: {i: quest(f"Q{i}", 1, kill=[3], requiredLevel=n, questLevel=n) for i, n in enumerate(of, 10)}  # noqa: E731
        self.assertEqual(["9-10"], levels(at(7, 9, 9, 9, 9, 9, 10, 10, 10, 10)))  # one quest at 7 isn't a guide for 7
        self.assertEqual(["7-10"], levels(at(7, 8, 8, 9, 9, 9, 10, 10)))  # a level less is close enough
        self.assertEqual(["7-10"], levels(at(7, 7, 7, 9, 9, 9, 10, 10, 10, 10)))
        wolf = gen.clean(NPCS[3]["name"])
        self.assertEqual(["6-10"], levels(at(6, 6, 6, 6, 6), {wolf: 8}))
        self.assertEqual(["9-10"], levels(at(6, 6, 6, 6, 6), {wolf: 11}))  # nobody can kill them earlier

    def test_no_level_check_at_or_below_the_level_a_part_starts_with(self):
        quests = self.of_levels(20, 20, 24, 24, 24, 24, 24, 24, 28, 28, 28, 28, 28, 28)
        for low, checks in ((20, ["24", "28"]), (24, ["28"]), (25, ["28"]), (28, [])):
            out = text(*gen.zone_guide(world(quests), WESTFALL, set(quests), [gen.Part(set(quests), low, 30)]))
            self.assertEqual(checks, re.findall(r"(?m)^\.xp (\d+)$", out), low)

    def test_the_zone_guides_ask_only_for_levels_above_their_start(self):
        for path in gen.GUIDES_DIR.glob("*/zones/*.txt"):
            body = path.read_text(encoding="utf-8")
            low = int(re.search(r"(?m)^#displayname (\d+)", body)[1])
            later = re.findall(r"The next quests are for level (\d+)", body)  # not the first step, which asks for the start level
            self.assertEqual([], [n for n in later if int(n) <= low], path)

    def test_quests_come_after_the_check_for_their_level(self):
        for levels in ((20, 21, 22), (20, 20, 21, 21, 22, 22), (3, 4, 5), (50, 51, 52, 53)):
            quests = self.of_levels(*levels)
            out = text(*gen.zone_guide(world(quests), WESTFALL, set(quests), [gen.Part(set(quests), levels[0], levels[-1])]))
            asked = levels[0]
            for check, quest_id in re.findall(r"(?m)^\.xp (\d+)$|^\.accept (\d+)", out):
                asked = max(asked, int(check or 0))
                self.assertLessEqual(quests[int(quest_id)]["requiredLevel"] if quest_id else 0, asked, out)

    def test_no_zone_guide_offers_a_quest_above_the_level_it_asked_for(self):
        for path in gen.GUIDES_DIR.glob("*/zones/*.txt"):
            body = path.read_text(encoding="utf-8")
            asked = int(re.search(r"(?m)^#displayname (\d+)", body)[1])
            for check, name, level in re.findall(r"(?m)^\s*\.xp (\d+)$|>>Accept (.+) \(level (\d+)\)", body):
                asked = max(asked, int(check or 0))
                self.assertLessEqual(int(level or 0), asked, f"{path}: {name}")

    def test_a_turn_in_not_everybody_has_is_apart_from_one_for_some(self):
        writer = gen.Writer.__new__(gen.Writer)
        writer.unsure, writer.g = {10}, types.SimpleNamespace(outside=set())
        writer.tags = lambda q: {12: "Tauren"}.get(q, "")
        at = ("Westfall", 1.0, 1.0, ("npc", ("Gryan",)))
        gray, sure, some = (gen.Node("T", q) for q in (10, 11, 12))
        gray.at = sure.at = some.at = at
        self.assertTrue(writer.same_npc(gray, sure) and writer.same_npc(sure, some))
        self.assertFalse(writer.same_npc(gray, some) or writer.same_npc(some, gray))

    def test_mobs_far_above_the_quest_are_named_with_their_level(self):
        quests = {10: quest("Wolves", 1, kill=[3], requiredLevel=10, questLevel=10)}
        for foe, said in ((13, False), (14, True)):
            w = world(quests)
            w.mob_level = {gen.clean(NPCS[3]["name"]): foe}
            out = text(*gen.zone_guide(w, WESTFALL, {10}))
            self.assertEqual("is level 14. Bring help, or come back at level 12" in out, said, out)

    def test_zones_are_split_into_parts_of_five_levels(self):
        quests = self.of_levels(9, 9, 10, 10, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20)
        parts = gen.split_levels(world(quests), WESTFALL, set(quests))
        self.assertEqual(["9-10", "11-15", "16-20"], [p.levels() for p in parts])
        self.assertEqual(sorted(quests), sorted(q for p in parts for q in p.quests))

    def test_few_quests_join_the_part_beside_them(self):
        quests = self.of_levels(6, 7, 8, 9, 10, 14, 14, 16, 17, 18, 19, 20)
        self.assertEqual(["6-10", "14-20"], [p.levels() for p in gen.split_levels(world(quests), WESTFALL, set(quests))])
        quests = self.of_levels(6, 7, 8, 27, 28, 29)  # too far apart to join
        self.assertEqual(["6-10", "27-30"], [p.levels() for p in gen.split_levels(world(quests), WESTFALL, set(quests))])

    def test_a_stray_quest_does_not_widen_the_name(self):
        quests = self.of_levels(6, 6, 7, 7, 8, 8, 9, 10, 24)
        self.assertEqual(["6-10"], [p.levels() for p in gen.split_levels(world(quests), WESTFALL, set(quests))])

    def test_a_quest_is_never_in_an_earlier_part_than_the_one_before_it(self):
        quests = self.of_levels(6, 7, 8, 9, 10, 16, 17, 18, 19, 20)
        quests[10]["preQuestSingle"] = table(19)  # level 6, after one of level 20
        first, last = gen.split_levels(world(quests), WESTFALL, set(quests))
        self.assertIn(10, last.quests)
        quests[11]["parentQuest"] = 18
        quests[18]["requiredLevel"] = quests[18]["questLevel"] = 7
        quests[11]["requiredLevel"] = quests[11]["questLevel"] = 19
        parts = gen.split_levels(world(quests), WESTFALL, set(quests))
        self.assertTrue(any({11, 18} <= p.quests for p in parts))

    def test_later_parts_know_what_the_earlier_ones_did(self):
        quests = self.of_levels(6, 7, 8, 9, 10, 16, 17, 18, 19, 20)
        quests[15]["preQuestSingle"] = table(14)
        w = world(quests)
        parts = gen.split_levels(w, WESTFALL, set(quests))
        out = [text(*gen.zone_guide(w, WESTFALL, p.quests, parts)) for p in parts]
        self.assertIn(".turnin 14 ", out[0])
        self.assertNotRegex(out[1], r"turnin -?14\b")
        self.assertIn("*Only if you have done Quest 14 (14, in the 6-10 guide)", out[1])
        self.assertIn(".isQuestTurnedIn 14", out[1])

    def test_a_turn_in_elsewhere_waits_for_the_part_that_goes_there(self):
        quests = self.of_levels(6, 7, 8, 9, 10, 16, 17, 18, 19, 20)
        quests[14]["finishedBy"] = quests[15]["startedBy"] = {1: table(21)}  # in Teldrassil
        quests[15]["preQuestSingle"] = table(14)
        w = world(quests)
        parts = gen.split_levels(w, WESTFALL, set(quests))
        first, second = (text(*gen.zone_guide(w, WESTFALL, p.quests, parts)) for p in parts)
        self.assertNotRegex(first, r"turnin -?14\b")
        self.assertIn("keep it, you turn it in when you go to Vendor Far Off", first)
        self.assertLess(second.index(".turnin -14,1"), second.index(".accept 15 "))

    def test_no_trip_only_to_turn_in_for_a_quest_that_starts_here(self):
        quests = self.of_levels(6, 7, 8, 9, 10, 16, 17, 18, 19, 20)
        quests[14]["finishedBy"] = {1: table(21)}  # in Teldrassil, but the next quest starts here
        quests[15]["preQuestSingle"] = table(14)
        w = world(quests)
        parts = gen.split_levels(w, WESTFALL, set(quests))
        self.assertNotIn("Teldrassil", text(*gen.zone_guide(w, WESTFALL, parts[1].quests, parts)))

    def test_objectives_elsewhere_wait_only_for_a_trip_there(self):
        quests = {n: quest(f"Quest {n}", 1, kill=[3], requiredLevel=20, questLevel=20) for n in range(10, 16)}
        quests |= {n: quest(f"Quest {n}", 1, kill=[3], requiredLevel=24, questLevel=24) for n in range(16, 20)}
        quests[10]["objectives"] = {1: table(table(27))}  # in Azshara
        out = text(*gen.zone_guide(world(quests), WESTFALL, set(quests)))
        self.assertLess(out.index(".complete 10,1"), out.index(".xp 24"), out)

    def test_quests_above_the_levels_hold_nobody_up(self):
        quests = self.of_levels(6, 6, 7, 7, 8, 8, 9, 10, 24)
        w = world(quests)
        parts = gen.split_levels(w, WESTFALL, set(quests))
        out = text(*gen.zone_guide(w, WESTFALL, parts[0].quests, parts))
        self.assertNotIn(".xp 24", out)
        tail = out[out.index("The rest of this guide is for level 24"):]
        self.assertEqual(tail.count("step"), tail.count(".xp <24,1"), tail)
        self.assertNotIn(".xp <", out[:out.index("The rest of this guide is for level 24")])

    def test_a_far_off_quest_does_not_name_the_part(self):
        quests = self.of_levels(17, 39, 39, 39, 40)
        self.assertEqual(["39-40"], [p.levels() for p in gen.split_levels(world(quests), WESTFALL, set(quests))])
        quests = self.of_levels(27, 27, 28, 40)
        self.assertEqual(["27-30"], [p.levels() for p in gen.split_levels(world(quests), WESTFALL, set(quests))])

    def test_the_first_steps_point_to_where_the_route_begins(self):
        quests = self.of_levels(6, 7, 8, 9, 10, 16, 17, 18, 19, 20)
        w = world(quests)
        parts = gen.split_levels(w, WESTFALL, set(quests))
        guide, order = gen.zone_guide(w, WESTFALL, parts[1].quests, parts)
        begins = next(guide.nodes[i].at for i in order if guide.nodes[i].at)
        self.assertIn(gen.coords(begins), gen.level_step(guide, order)[1])

    def test_the_first_steps_do_not_point_to_a_stop_only_some_races_have(self):
        w = world({10: quest("Near", 1, kill=[3]), 11: quest("Far", 2, kill=[4])})
        guide, order = gen.zone_guide(w, WESTFALL, {10, 11})
        begins = next(guide.nodes[i] for i in order if guide.nodes[i].at)
        guide.audience = {begins.quest: ("Human",)}
        others = next(guide.nodes[i].at for i in order if guide.nodes[i].quest not in (0, begins.quest))
        self.assertNotEqual(begins.at, others)
        self.assertEqual(others, gen.first_spot(guide, order))
        guide.audience = {10: ("Human",), 11: ("Human",)}  # no stop is for everybody: the first one will do
        self.assertEqual(begins.at, gen.first_spot(guide, order))

    def test_every_waypoint_has_an_arrow(self):
        quests = self.of_levels(6, 7, 8, 9, 10, 16, 17, 18, 19, 20)
        quests[10]["objectives"] = {3: table(table(1))}  # a thing with no place
        w = world(quests)
        parts = gen.split_levels(w, WESTFALL, set(quests))
        for part in parts:
            guide, order = gen.zone_guide(w, WESTFALL, part.quests, parts)
            out = text(guide, order) + "\n" + "\n".join(gen.level_step(guide, order))
            self.assertIn(".goto", out)
            self.assertNotRegex(out, r"(?m)\.goto .*,0$")

    def test_a_quest_that_another_one_closes_comes_before_it(self):
        quests = {10: quest("Lead", 1, kill=[3], exclusiveTo=table(11)), 11: quest("Main", 1, kill=[4])}
        out = text(*gen.zone_guide(world(quests), WESTFALL, set(quests)))
        self.assertLess(out.index(".turnin 10 "), out.index(".accept 11 "), out)
        quests[11]["exclusiveTo"] = table(10)  # each closes the other: only one is possible
        self.assertEqual(1, len(gen.zone_guide(world(quests), WESTFALL, set(quests))[0].quests))

    def test_a_trip_only_some_make_is_no_reason_to_wait(self):
        quests = {n: quest(f"Quest {n}", 1, kill=[3], requiredLevel=20, questLevel=20) for n in range(10, 16)}
        quests |= {n: quest(f"Quest {n}", 1, kill=[3], requiredLevel=24, questLevel=24) for n in range(16, 20)}
        quests[10]["objectives"] = quests[16]["objectives"] = {1: table(table(27))}  # in Azshara
        out = text(*gen.zone_guide(world(quests), WESTFALL, set(quests)))
        self.assertLess(out.index(".xp 24"), out.index(".complete 10,1"), out)  # everybody goes there later
        quests[16]["requiredRaces"] = 1
        out = text(*gen.zone_guide(world(quests), WESTFALL, set(quests)))
        self.assertLess(out.index(".complete 10,1"), out.index(".xp 24"), out)

    def test_the_next_guide_is_the_zones_own_next_part(self):
        part = gen.Part
        plans = {
            WESTFALL: [part(set(range(20)), 9, 10), part(set(range(20)), 11, 15)],
            10: [part(set(range(20)), 16, 20)], 141: [part(set(range(20)), 16, 20)],
        }
        onward = gen.plan_next(plans)
        self.assertEqual((WESTFALL, 1), onward[WESTFALL, 0])
        self.assertEqual((10, 0), onward[WESTFALL, 1])  # on the same continent
        self.assertNotIn((10, 0), onward)
        top = {WESTFALL: [part(set(range(20)), 56, 60)], 10: [part(set(range(20)), 57, 60)]}
        self.assertEqual({}, gen.plan_next(top))
        isle = {16593: [part(set(range(20)), 6, 10)], WESTFALL: [part(set(range(20)), 9, 10)], 17: [part(set(range(20)), 11, 15)]}
        self.assertEqual((WESTFALL, 0), gen.plan_next(isle, "Alliance")[16593, 0])

    def test_a_guide_goes_on_to_the_city_only_from_the_city(self):
        part = lambda low, high: gen.Part(set(range(20)), low, high)  # noqa: E731
        plans = {12: [part(6, 10), part(11, 15), part(16, 20)], WESTFALL: [part(11, 15)]}
        self.assertEqual((12, 1), gen.plan_next(plans)[12, 0])
        onward = gen.plan_next(plans, "Alliance", {(12, 1), (12, 2)})
        self.assertEqual((WESTFALL, 0), onward[12, 0])
        self.assertEqual((12, 2), onward[12, 1])
        self.assertNotIn((WESTFALL, 0), onward)

    def test_the_quests_of_a_capital_are_in_the_guides_of_the_zone_beside_it(self):
        """Those of a high level too, in a part of their own level."""
        NPCS[60], NPCS[61] = npc("Farmer", 12, (50, 50), side="A"), npc("Citizen", 1519, (50, 50), side="A")
        try:
            quests = {n: quest(f"Farm {n}", 60, zoneOrSort=12, requiredLevel=6, questLevel=8) for n in range(100, 110)}
            quests |= {n: quest(f"City {n}", 61, zoneOrSort=1519, requiredLevel=40, questLevel=42) for n in range(200, 206)}
            w = world(quests)
            plans = gen.zone_plan(w)
            self.assertEqual({12: {"quests": set(quests)}}, plans)
            parts = gen.split_levels(w, 12, plans[12]["quests"])
            self.assertEqual([set(range(100, 110)), set(range(200, 206))], [part.quests for part in parts])
            self.assertEqual([False, True], [gen.in_the_city(w, part) for part in parts])
            out = text(*gen.zone_guide(w, 12, parts[1].quests, parts))
            self.assertIn(".accept 200 ", out)
            self.assertIn(".turnin 200", out)
        finally:
            del NPCS[60], NPCS[61]

    def capital(self, levels, more=()):
        """The guide of Elwynn Forest with quests from Stormwind City only, one for each level."""
        NPCS[60], NPCS[61] = npc("Farmer", 12, (50, 50), side="A"), npc("Citizen", 1519, (50, 50), side="A")
        self.addCleanup(lambda: [NPCS.pop(k) for k in (60, 61)])
        quests = {200 + n: quest(f"City {n}", 61, zoneOrSort=1519, requiredLevel=lvl, questLevel=lvl + 2) for n, lvl in enumerate(levels)}
        return world(quests | dict(more)), quests

    def test_a_stop_in_the_capital_is_no_trip_out_of_the_zone(self):
        """What a lower level can do there comes before the level check, not after it."""
        w, quests = self.capital([26] * 5 + [30] * 5)
        out = text(*gen.zone_guide(w, 12, set(quests), [gen.Part(set(quests), 26, 30)]))
        self.assertLess(out.index(".accept 200 "), out.index(".xp 30"), out)
        self.assertLess(out.index(".xp 30"), out.index(".accept 205 "), out)

    def test_a_guide_that_starts_in_the_capital_says_its_level_there(self):
        w, quests = self.capital([26] * 5, {300: quest("Farm", 60, zoneOrSort=12, requiredLevel=26, questLevel=28, preQuestSingle=table(200))})
        for group in (set(quests), {*quests, 300}):
            guide, order = gen.zone_guide(w, 12, group, [gen.Part(group, 26, 30)])
            self.assertIn(".goto Stormwind City,50.00,50.00", gen.level_step(guide, order))
            self.assertIn(".xp 26", gen.level_step(guide, order))

    def test_says_where_a_quest_from_the_capital_is_done(self):
        w, quests = self.capital([26] * 5, {300: quest("Wolves Far Off", 61, kill=[3], zoneOrSort=WESTFALL)})
        quests[200]["preQuestSingle"] = table(300)
        self.assertIn("Wolves Far Off (300, done in Westfall)", text(*gen.zone_guide(w, 12, set(quests))))

    def test_buys_from_the_vendor_on_the_way_not_from_the_many_in_the_capital(self):
        NPCS[62] = npc("Village Vendor", 12, (50, 51), side="A")
        NPCS[63] = npc("City Vendor", 1519, (50, 50), (50, 51), (51, 50), (51, 51), side="A")
        ITEMS[52] = {"name": "Thread", "class": 7, "vendors": table(62, 63)}
        try:
            w, _ = self.capital([], {300: quest("Mending", 60, zoneOrSort=12, **wants(52))})
            out = text(*gen.zone_guide(w, 12, {300}))
        finally:
            del NPCS[62], NPCS[63], ITEMS[52]
        self.assertIn("Village Vendor", out)
        self.assertNotIn("Stormwind", out)

    def test_nobody_goes_to_the_capital_and_back_at_level_one(self):
        w, quests = self.capital([1], {n: quest(f"Farm {n}", 60, zoneOrSort=12, requiredLevel=n - 299, questLevel=n - 299) for n in range(300, 305)})
        group = {200, *range(300, 305)}
        out = text(*gen.zone_guide(w, 12, group, [gen.Part(group, 1, 5)]))
        self.assertLess(out.index(".xp 5"), out.index(".accept 200 "), out)

    def test_quests_for_some_races_do_not_make_a_guide_start_later(self):
        quests = {n: quest(f"Quest {n}", 1, requiredLevel=6, questLevel=6) for n in range(10, 12)}
        quests |= {n: quest(f"Quest {n}", 1, requiredLevel=10, questLevel=10) for n in range(12, 16)}
        quests |= {n: quest(f"Quest {n}", 1, requiredLevel=10, questLevel=10, requiredRaces=1) for n in range(16, 22)}
        self.assertEqual([(6, 10)], [part[1:] for part in gen.split_levels(world(quests), WESTFALL, set(quests))])

    def test_no_guide_asks_for_a_level_with_nothing_to_do_before_it(self):
        """A later part of a zone starts with its own level, and a higher one is asked for only after some quests."""
        for faction in ("horde", "alliance"):
            seen = set()
            for path in sorted((gen.GUIDES_DIR / faction / "zones").glob("*.txt")):
                body = path.read_text(encoding="utf-8")
                low, zone = re.search(r"^#displayname (\d+)[-\d]* (.+)$", body, re.MULTILINE).groups()
                steps = re.split(r"(?m)^step\b.*$", body)[1:]
                asks = [int(m[1]) if (m := re.search(r"(?m)^\s*\.xp (\d+)$", step)) else 0 for step in steps]
                if zone in seen:
                    self.assertEqual(int(low), asks[0], path)
                seen.add(zone)
                self.assertFalse([k for k, pair in enumerate(zip(asks, asks[1:])) if all(pair)], f"{path}: two level checks in a row")
                first = next((k for k, step in enumerate(steps) if re.search(r"(?m)^\s*\.(accept|turnin|complete) ", step)), 0)
                self.assertFalse([level for level in asks[:first] if level > int(low)], f"{path}: asks for more than its level first")

    def test_starting_zones_begin_at_the_lowest_quest(self):
        out = zone({
            10: quest("Later", 2, requiredLevel=1, questLevel=6), 11: quest("First", 1, requiredLevel=1, questLevel=1),
        })
        self.assertLess(out.index(".accept 11 "), out.index(".accept 10 "))

    def test_same_mobs_in_one_go(self):
        out = zone({10: quest("Wolves", 1, kill=[3]), 11: quest("More Wolves", 1, kill=[26])})
        self.assertIn(".complete 10,1\n.complete 11,1", out)

    def test_leaves_all_of_a_dungeon_quest_to_the_dungeon_guide(self):
        out = zone({10: quest("Both Places", 1, kill=[3, 5]), 11: quest("Next", 1, preQuestSingle=table(10))})
        self.assertNotIn(".complete 10", out)

    def test_turn_ins_brought_along_fit_the_zones_level(self):
        NPCS[9] = npc("Far Away", 12, (50, 50), side="A")
        quests = {10: quest("Wolves", 1, kill=[3]), 11: quest("Late", 9, taker=1, requiredLevel=50, questLevel=52)}
        w = world(quests)
        self.assertNotIn("turnin -11", text(*gen.zone_guide(w, WESTFALL, {10})))

    def test_contradicting_prerequisites_still_give_a_route(self):
        out = zone({10: quest("A", 1, preQuestSingle=table(11)), 11: quest("B", 2, preQuestSingle=table(10))})
        self.assertEqual(len(re.findall(r"\.accept", out)), 2, out)


class Dungeons(unittest.TestCase):
    def test_includes_every_prerequisite(self):
        w = world({
            10: quest("Boss Hunt", 1, kill=[5], preQuestSingle=table(11)), 11: quest("Step", 2, preQuestGroup=table(12)),
            12: quest("Start", 1), 13: quest("Unrelated", 1),
        })
        self.assertEqual(gen.dungeon_quests(w, DEADMINES), {10, 11, 12})

    def test_one_run_when_quests_allow_it(self):
        out = dungeon({
            10: quest("Boss Hunt", 1, kill=[5]), 11: quest("Other Hunt", 2, kill=[6]),
            12: quest("Rescue", 7, taker=1, kill=[6]),
        })
        self.assertEqual(out.count("Enter The Deadmines"), 1, out)
        self.assertLess(max(out.index(".accept 10"), out.index(".accept 11")), out.index("Enter The Deadmines"), out)
        self.assertLess(out.index(".accept 12"), out.index(".turnin 10"), out)

    def test_second_run_only_for_what_the_first_unlocks(self):
        out = dungeon({
            10: quest("Boss Hunt", 1, kill=[5]), 11: quest("Again", 1, kill=[6], preQuestSingle=table(10)),
            12: quest("Other Hunt", 2, kill=[6]),
        })
        first, second = out.split("Enter The Deadmines")[1:]
        self.assertIn(".complete -12,1", first, out)
        self.assertIn(".complete -11,1", second, out)

    def test_objectives_by_the_entrance_of_a_quest_inside_count_as_inside(self):
        NPCS[9] = npc("Digger", WESTFALL, (42.5, 71.5))
        out = dungeon({10: quest("Boss Hunt", 1, kill=[5]), 11: quest("Dig", 7, kill=[9])})
        self.assertEqual(out.count("Enter The Deadmines"), 1, out)

    def test_all_quests_are_asked_for_right_before_going_in(self):
        out = dungeon({
            10: quest("Boss Hunt", 1, kill=[5]), 11: quest("Dig Outside", 1, kill=[3], zoneOrSort=DEADMINES),
            12: quest("Rescue", 7, taker=1, kill=[6]), 13: quest("First Step", 1, kill=[3]),
            14: quest("Other Hunt", 1, kill=[6], preQuestSingle=table(13)), 15: quest("For Paladins", 1, kill=[5], requiredClasses=2),
        })
        steps = out.split("\nstep")
        k = next(k for k, step in enumerate(steps) if "+Ready to enter The Deadmines" in step)
        self.assertEqual(set(re.findall(r"\.accept (\d+),1 >>", steps[k])), {"10", "14", "15"}, out)
        self.assertIn(".turnin 11", "".join(steps[:k]))  # done and handed in on the way, so not in the log any more
        self.assertIn(".accept 15,1 >>For Paladins << Paladin", steps[k])
        self.assertIn("*You get these inside: Rescue", steps[k])
        self.assertIn("Enter The Deadmines", steps[k + 1])
        self.assertNotIn("WARN_Enter", "".join(steps[:k]))

    def test_every_visit_is_asked_for_apart(self):
        out = dungeon({10: quest("Boss Hunt", 1, kill=[5]), 11: quest("Again", 1, kill=[6], preQuestSingle=table(10))})
        checks = [re.findall(r"\.accept (\d+),1 ", step) for step in out.split("\nstep") if "+Ready to enter" in step]
        self.assertEqual(checks, [["10"], ["11"]], out)

    def test_an_objective_listed_twice_is_done_once_and_inside(self):
        NPCS[9] = npc("[DNT] Kill Credit: Place Bomb", DEADMINES, (-1, -1))
        trigger = {1: "Bomb placed", 2: {WESTFALL: table(table(52, 49))}}
        out = dungeon({10: quest("Boss Hunt", 1, kill=[5]), 11: quest("Bomb", 1, kill=[9], zoneOrSort=DEADMINES, triggerEnd=trigger)})
        self.assertEqual(out.count("Bomb placed"), 1, out)
        self.assertLess(out.index("Enter The Deadmines"), out.index("Bomb placed"), out)
        self.assertIn(".complete -11,1", out)
        self.assertNotIn("Westfall,52", out)
        self.assertNotIn("11,2", out)

    def test_the_marked_spot_of_another_objective_stays(self):
        trigger = {1: "Path found", 2: {WESTFALL: table(table(52, 49))}}
        out = dungeon({10: quest("Boss Hunt", 1, kill=[5], zoneOrSort=DEADMINES, triggerEnd=trigger)})
        self.assertIn("Path found", out)
        self.assertIn("Westfall,52.00,49.00", out)

    def test_the_explosives_are_planted_in_the_deadmines(self):
        text = (gen.GUIDES_DIR / "alliance/dungeons/10_The_Deadmines_quests.txt").read_text(encoding="utf-8")
        steps = [step for step in re.split(r"(?m)^(?=step\b)", text) if ".complete -92753" in step or "(Destruction in Deadmines)" in step]
        self.assertEqual(len(steps), 1, steps)
        for part in ("The Deadmines|r", "by the forge", "Gilnid", ".use 254553", ".complete -92753,1"):
            self.assertIn(part, steps[0])
        self.assertLess(text.index("+Ready to enter The Deadmines"), text.index(steps[0]))
        self.assertIn("the exit at the back", next(s for s in text.split("\nstep") if ".turnin -92753" in s))

    def test_plenty_outside_the_instance_is_done_on_the_way_in(self):
        miner = npc("Miner", WESTFALL, *((42.5 + i / 100, 71.5) for i in range(12)))
        miner["spawns"][DEADMINES] = table(table(-1, -1))
        NPCS[9] = miner
        out = dungeon({10: quest("Boss Hunt", 1, kill=[5]), 11: quest("Bandanas", 1, kill=[9], zoneOrSort=DEADMINES)})
        self.assertIn("*Bandanas: outside the instance, before you go in. There is more of it inside", out)
        self.assertLess(out.index(".complete 11,1"), out.index("Enter The Deadmines"), out)
        self.assertEqual(out.count("Enter The Deadmines"), 1, out)

    def test_says_what_level_a_quest_asks_for(self):
        out = dungeon({
            10: quest("Boss Hunt", 1, kill=[5]), 11: quest("Step", 1, kill=[3], requiredLevel=14),
            12: quest("Other Hunt", 1, kill=[6], preQuestSingle=table(11)),
        })
        self.assertIn(".accept 11 >>Accept Step (level 14)", out)
        self.assertNotIn("Boss Hunt (level", out)

    def test_chains_then_what_is_outside_then_inside(self):
        """However far the walk: what a quest of the dungeon asks for outside waits for the last pick-up."""
        NPCS[9] = npc("Far Away", 12, (50, 50), side="A")
        NPCS[60] = npc("Wolf over there", 12, (56, 50))
        quests = {
            10: quest("Wolves", 9, taker=9, kill=[60, 5], zoneOrSort=DEADMINES), 11: quest("First Step", 9, taker=1, kill=[4]),
            12: quest("Boss Hunt", 1, kill=[5], preQuestSingle=table(11)),
        }
        try:
            order = [".turnin 11", ".accept 12 ", ".complete 10,1", "+Ready to enter"]
            out = dungeon(quests)
            self.assertEqual(order, sorted(order, key=out.index), out)
            banner = out.split("+I have all the quests for The Deadmines")[0].split("\nstep")[-1]
            self.assertLess(out.index(".accept 12 "), out.index("+I have all"), out)
            self.assertLess(out.index("+I have all"), out.index(".complete 10,1"), out)
            self.assertEqual({"10", "12"}, set(re.findall(r"\.accept (\d+),1 ", banner)), out)
            self.assertIn("*Next, outside the instance: Wolves\n", banner + "\n")
            with unittest.mock.patch.object(gen.Guide, "_chains_first", lambda guide: None):
                out = dungeon(quests)  # shorter, and what the rule is there to prevent
            self.assertLess(out.index(".complete 10,1"), out.index(".accept 12 "), out)
        finally:
            del NPCS[60]

    def test_the_level_of_a_mob_is_that_of_the_one_named(self):
        """Not that of an easier one the objective could be done with somewhere else."""
        w = world({})
        w.mob_level = {"Wolf": 10, "Old Wolf": 20}
        goal = {"verb": "kill", "names": ["Wolf", "Old Wolf"], "points": []}
        self.assertEqual((10, 20), (w.foes(goal), w.foes(goal, ["Old Wolf"])))
        names = ["Wolf", "Wolf A", "Wolf B", "Wolf C"]
        for n, name in enumerate(names):  # the step names three at most
            NPCS[70 + n] = npc(name, WESTFALL, *((52, 50) for _ in range(4 - n)))
        try:
            w = world({10: quest("Wolves", 1, kill=[], requiredLevel=10, questLevel=10) | {"objectives": {5: table(table(table(70, 71, 72, 73), 70, "Wolves"))}}})
            w.mob_level = dict.fromkeys(names[:3], 20) | {"Wolf C": 5}
            out = text(*gen.zone_guide(w, WESTFALL, {10}))
        finally:
            for n in range(4):
                del NPCS[70 + n]
        self.assertNotIn("Wolf C", out)
        self.assertIn("the enemies are level 20 and up", out)

    def test_the_step_with_all_quests_asks_for_each_one_in_the_log(self):
        """Those handed in before going inside too, and those only some players have by name."""
        NPCS[60], NPCS[62] = npc("Wolf over there", 12, (56, 50)), npc("Taker over there", 12, (57, 50), side="A")
        try:
            w = world({
                10: quest("Boss Hunt", 1, kill=[5]), 11: quest("Wolves", 1, taker=62, kill=[60]), 14: quest("In Another Guide", 1),
                12: quest("More Wolves", 1, kill=[60], preQuestSingle=table(14)),
            })
            w.dungeon_of |= {11: DEADMINES, 12: DEADMINES}
            out = text(*gen.dungeon_guide(w, DEADMINES, {10, 11, 12}))
        finally:
            del NPCS[60], NPCS[62]
        before, _, after = out.partition("+I have all the quests for The Deadmines")
        banner = before.split("\nstep")[-1]
        self.assertEqual({"10", "11"}, set(re.findall(r"\.accept (\d+),1 ", banner)), out)
        self.assertIn("*Also More Wolves, if ", banner)
        self.assertLess(after.index(".turnin 11"), after.index("+Ready to enter"), out)

    def test_a_visit_is_over_before_the_step_with_all_quests(self):
        NPCS[61] = npc("Rhahk'Zor", DEADMINES, (-1, -1))
        try:
            w = world({10: quest("Boss Hunt", 1, kill=[61]), 11: quest("Bandanas", 1, kill=[6])})
            writer = gen.Writer(*gen.dungeon_guide(w, DEADMINES, {10, 11}))
        finally:
            del NPCS[61]
        writer.last_pick_up = lambda: max(k for k, n in enumerate(writer.nodes) if writer.area_of(n))
        writer.all_picked_up = lambda i: writer.steps.append(["step", "+All quests"])
        out = "\n".join("\n".join(step) for step in writer.write())
        self.assertLess(out.index("Before you leave The Deadmines"), out.index("+All quests"), out)

    def test_a_mob_on_the_edge_of_the_capital_is_killed_in_its_camp_in_the_zone(self):
        text = (gen.GUIDES_DIR / "horde/zones/06_10_Mulgore.txt").read_text(encoding="utf-8")
        step = next(s for s in re.split(r"(?m)^(?=step\b)", text) if ".complete -861,1" in s)
        self.assertIn(".goto Mulgore,", step)

    def test_a_stray_mob_far_off_does_not_move_a_dungeon_quest(self):
        """It stays in the guide of the zone where it is picked up."""
        for spots, home in ((1, WESTFALL), (12, 11)):
            NPCS[60] = npc("Ghoul", 11, *((50, 50 + k / 10) for k in range(spots)))
            for n in range(61, 80):
                NPCS[n] = npc("Ghoul", DEADMINES, (-1, -1))
            ITEMS[50] = {"name": "Sample", "class": 12, "npcDrops": table(*range(60, 80))}
            try:
                w = world({10: quest("Samples", 1, objectives={3: table(table(50))}, zoneOrSort=DEADMINES)})
                self.assertEqual((home, spots == 1), (gen.home_zone(w, 10), w.inside(10)))
            finally:
                del ITEMS[50]
                for n in range(60, 80):
                    del NPCS[n]

    def test_a_dungeon_quest_with_a_stray_mob_is_only_picked_up_in_the_zone_guides(self):
        for faction in ("horde", "alliance"):
            text = "".join(p.read_text(encoding="utf-8") for p in (gen.GUIDES_DIR / faction / "zones").glob("*.txt"))
            self.assertIn("*The Flesh Does Not Lie: done inside Stratholme.", text)
            self.assertNotRegex(text, r"\.(complete|turnin) -?5212\b")

    def test_a_quest_for_a_profession_skill_is_left_out(self):
        text = "".join(p.read_text(encoding="utf-8") for p in gen.GUIDES_DIR.glob("*/zones/*.txt"))
        self.assertNotRegex(text, r"Skill to \d")

    def test_who_sees_two_steps(self):
        for one, other, both in (
            ("step", "step << Rogue", True), ("step << Paladin", "step << Dwarf Paladin/Human Paladin", True),
            ("step << Rogue/Mage", "step << Mage", True), ("step << Rogue", "step << Mage", False),
            ("step << Human", "step << Paladin", True), ("step << Human", "step << Dwarf Paladin", False),
        ):
            self.assertEqual(both, gen.Writer.overlap(one, other), (one, other))

    def test_a_step_for_all_classes_has_no_tag(self):
        for path in gen.GUIDES_DIR.glob("*/*/*.txt"):
            for head in re.findall(r"(?m)^step << (.*)", path.read_text(encoding="utf-8")):
                self.assertFalse(gen.CLASSES <= set(head.split("/")), path)

    def test_a_quest_that_drops_inside_belongs_to_the_dungeon(self):
        ITEMS[50] = {"name": "Letter", "class": 12, "npcDrops": table(5)}
        try:
            letter = quest("Unsent Letter", 1) | {"startedBy": {3: table(50)}}
            w = world({10: quest("Boss Hunt", 1, kill=[5]), 11: letter})
            self.assertEqual({10, 11}, gen.dungeon_quests(w, DEADMINES))
        finally:
            del ITEMS[50]

    def test_a_small_quest_gives_a_part_of_a_bigger_one(self):
        ITEMS[51] = {"name": "Clean Gem", "class": 12, "npcDrops": table(1), "questRewards": table(11)}
        ITEMS[52] = {"name": "Dirty Gem", "class": 12, "npcDrops": table(3)}
        quests = {
            10: quest("Weapon", 2, zoneOrSort=DEADMINES) | wants(51),
            11: quest("Seeking the Gem", 1, specialFlags=1, parentQuest=10) | wants(52),
        }
        try:
            self.assertNotIn(11, world(quests).usable)  # one that can be done again and again
            with unittest.mock.patch.object(gen, "PARTS", {11: DEADMINES}):
                w = world(quests)
                self.assertIn(11, w.usable)
                self.assertEqual([11], w.goals(10)[0]["earned"])
        finally:
            del ITEMS[51], ITEMS[52]

    def test_a_part_of_a_quest_is_only_for_who_could_take_that_quest(self):
        quests = {
            10: quest("Weapon", 2, kill=[5], zoneOrSort=DEADMINES, requiredClasses=2, preQuestSingle=table(99)),
            11: quest("Seeking the Gem", 1, kill=[3], specialFlags=1, parentQuest=10), 99: quest("Elsewhere", 1),
        }
        with unittest.mock.patch.object(gen, "PARTS", {11: DEADMINES}):
            w = world(quests)
            guide, order = gen.dungeon_guide(w, DEADMINES, {10, 11})
            self.assertEqual(guide.audience[11], guide.audience[10])
            steps = [s for s in gen.Writer(guide, order).write() if any(re.match(r"\.(accept|turnin|complete) -?11\b", line) for line in s)]
        self.assertGreaterEqual(len(steps), 3)
        for step in steps:
            self.assertTrue(any(line in (".isOnQuest 10", ".isOnQuest 11") for line in step), step)

    def test_another_dungeon_on_the_way_is_only_for_who_has_something_there(self):
        for side in ("alliance", "horde"):
            path, = (gen.GUIDES_DIR / side / "dungeons").glob("[0-9][0-9]_Shadowfang_Keep_quests.txt")
            door = next(s for s in path.read_text(encoding="utf-8").split("\nstep") if "+Ready to enter Blackfathom Deeps" in s)
            self.assertEqual(" << Warlock", door.split("\n")[0], side)  # paladins have a part near it, not in it

    def test_what_is_done_outside_waits_for_the_pick_up_of_every_quest(self):
        NPCS[9] = npc("Far Away", 12, (50, 50), side="A")
        NPCS[60], NPCS[61] = npc("Wolf over there", 12, (44, 60)), npc("Bear", 12, (56, 50))
        try:
            with unittest.mock.patch.object(gen, "PARTS", {11: DEADMINES}), unittest.mock.patch.object(gen, "FILED_ELSEWHERE", {11: DEADMINES}):
                out = dungeon({
                    10: quest("Wolves", 1, kill=[60, 5], zoneOrSort=DEADMINES), 11: quest("Bears", 9, taker=1, kill=[61], parentQuest=10),
                })
        finally:
            del NPCS[60], NPCS[61]
        self.assertLess(max(out.index(".accept 10 "), out.index(".accept 11 ")), min(out.index(".complete 10,1"), out.index(".complete 11,1")), out)

    def test_leaves_out_quests_that_never_go_there(self):
        elsewhere = quest("Elves", 1, kill=[27], zoneOrSort=DEADMINES)
        w = world({10: quest("Boss Hunt", 1, kill=[5], zoneOrSort=DEADMINES), 11: elsewhere})
        self.assertEqual(gen.dungeon_quests(w, DEADMINES), {10})

    def test_items_to_bring_cost_no_extra_run(self):
        out = dungeon({10: quest("Boss Hunt", 1, kill=[5]), 11: quest("Suit", 7, **wants(1), zoneOrSort=DEADMINES)})
        self.assertEqual(out.count("Enter The Deadmines"), 1, out)

    def test_a_step_for_one_class_does_not_enter_for_everyone(self):
        out = dungeon({
            10: quest("Boss Hunt", 7, kill=[5], requiredClasses=2), 11: quest("Other Hunt", 1, kill=[6]),
        })
        for step in out.split("\nstep"):
            if "Second Boss" in step:
                self.assertIn("Enter The Deadmines", step, out)

    def test_a_class_that_went_out_enters_again(self):
        """Everybody goes in, only paladins leave, and they come back."""
        w = world({10: quest("Boss Hunt", 1, kill=[5]), 11: quest("Paladin Hunt", 1, kill=[6], requiredClasses=2)})
        writer = gen.Writer(*gen.dungeon_guide(w, DEADMINES, {10, 11}))
        self.assertIn("Enter", writer.dungeon_line(DEADMINES, [10]))
        self.assertIn("Still inside", writer.dungeon_line(DEADMINES, [11]))
        writer.outside([11])
        self.assertIn("Enter", writer.dungeon_line(DEADMINES, [11]))
        self.assertIn("Still inside", writer.dungeon_line(DEADMINES, [10]))

    def test_trash_and_the_last_boss_are_ticked_off_before_leaving(self):
        """Also when no other step in there comes after that boss."""
        for n in range(60, 80):
            NPCS[n] = npc("Trash", DEADMINES, (-1, -1))
        NPCS[80] = npc("Edwin VanCleef", DEADMINES, (-1, -1))
        ITEMS[50] = {"name": "Sample", "class": 12, "npcDrops": table(*range(60, 80))}
        try:
            out = dungeon({10: quest("Mixed", 1, objectives={1: table(table(80)), 3: table(table(50))}, zoneOrSort=DEADMINES)})
        finally:
            del ITEMS[50]
            for n in range(60, 81):
                del NPCS[n]
        steps = [s for s in out.split("\nstep") if ".complete -10," in s]
        self.assertEqual(1, len(steps), out)
        self.assertIn("Before you leave", steps[0])
        self.assertIn("*Mixed also needs Edwin VanCleef", steps[0])

    def test_steps_towards_a_class_quest_are_for_that_class(self):
        out = dungeon({
            10: quest("Boss Hunt", 1, kill=[5], preQuestSingle=table(11), requiredClasses=2), 11: quest("Step", 2),
        })
        self.assertIn(".accept 11 >>Accept Step << Paladin", out)

    def test_leaves_out_lead_ins_from_elsewhere(self):
        NPCS[9] = npc("Far Away", 12, (50, 50), side="A")
        quests = {
            10: quest("Boss Hunt", 1, kill=[5]),
            11: quest("Go There", 9, taker=1, zoneOrSort=DEADMINES, breadcrumbForQuestId=10),
        }
        self.assertEqual(gen.dungeon_quests(world(quests), DEADMINES), {10})


class Checks(unittest.TestCase):
    """The validator's checks fail on the mistakes they are for, and only on those."""

    PATH = pathlib.Path("guides/horde/dungeons/12_Cave_quests.txt")

    def steps(self, *steps):
        return ["#displayname Cave (from level 12)", *"\n".join("step\n" + s for s in steps).split("\n")]

    def test_escort_right_after_accepting(self):
        accept, other = ".goto A,1,1\n.accept 9 >>Accept Home, Sweet Home (level 5)", ".goto A,2,2\n>>Kill |cRXP_ENEMY_X|r (Boars)"
        bring = ".goto A,1,2\n>>Open |cRXP_PICK_Chest|r. Loot |cRXP_LOOT_Bell|r (Home, Sweet Home)"
        escort = ".goto A,9,9\n>>Escort Bo to safety (Home, Sweet Home)\n.complete 9,1"
        self.assertEqual(val.check_escorts(self.PATH, self.steps(accept, bring, escort)), [])
        self.assertEqual(len(val.check_escorts(self.PATH, self.steps(accept, other, escort))), 1)
        ambush = ".goto A,9,9\n>>Kill |cRXP_ENEMY_Y|r (Pyrewood Ambush)\n.complete 452,1"  # listed as one that starts on accepting
        accept = ".goto A,1,1\n.accept 452 >>Accept Pyrewood Ambush"
        self.assertEqual(len(val.check_escorts(self.PATH, self.steps(accept, other, ambush))), 1)

    def test_a_dungeon_needs_its_quests_first(self):
        take = "step\n.accept 8 >>Accept Boars\nstep\n.accept 9 >>Accept Wolves\n"
        door = "step\n.accept 8,1 >>Boars\n.accept 9,1 >>Wolves\n+Ready to enter Cave\n"
        inside = "step\n>>|cRXP_WARN_Enter Cave with a group|r\n.complete -8,1\nstep\n>>|cRXP_WARN_Still inside Cave|r\n.complete -9,1\n"
        check = lambda text: val.check_ready(self.PATH, text)  # noqa: E731
        self.assertEqual(check(take + door + inside), [])
        self.assertEqual(len(check(take + inside)), 3)  # no such step, so neither quest is asked for
        self.assertEqual(len(check(take + door.replace(".accept 9,1 >>Wolves\n", "") + inside)), 1)
        self.assertEqual(len(check(take.replace(".accept 9 >>", ".turnin 9 >>") + door + inside)), 1)
        self.assertEqual(len(check(take + door + inside + "step\n.turnin 8 >>Turn in Boars\n" + inside)), 1)  # the second visit needs a step of its own
        self.assertEqual(len(check(take + "step\n.accept 8,1 >>Boars\n")), 1)
        guarded = inside.replace("-8,1\n", "-8,1\n.isOnQuest 8\n").replace("-9,1\n", "-9,1\n.isOnQuest 9\n")  # as the guides have it
        self.assertEqual(check(take + door + guarded), [])
        self.assertEqual(len(check(take + door.replace(".accept 9,1 >>Wolves\n", "") + guarded)), 1)
        some = door.replace(".accept 9,1 >>Wolves\n", "*Also Wolves, if you have done Dogs (6, starts in Westfall)\n")
        self.assertEqual(check(take + some + guarded), [])
        for head in ("step", "step << Paladin"):  # nothing comes between it and going in
            self.assertEqual(len(check(take + door + head + "\n>>Kill |cRXP_ENEMY_X|r (Boars)\n" + inside)), 1, head)

    def test_a_step_says_when_all_quests_are_picked_up(self):
        take = "step\n.accept 8 >>Accept Boars\nstep\n.accept 9 >>Accept Wolves\n"
        have = "step\n.accept 8,1 >>Boars\n.accept 9,1 >>Wolves\n+I have all the quests for Cave\n"
        near = "step\n.complete 8,1\n"
        door = "step\n.accept 8,1 >>Boars\n.accept 9,1 >>Wolves\n+Ready to enter Cave\n"
        inside = "step\n>>|cRXP_WARN_Enter Cave with a group|r\n.complete -9,1\n"
        for head in ("", "#name 10 Cave quests (A)\n#displayname Cave (from level 10)\n"):  # as the guides have it
            check = lambda text: val.check_ready(self.PATH, head + text)  # noqa: E731, B023
            self.assertEqual(check(take + have + near + door + inside), [])
            self.assertEqual(check(take + door + inside), [])  # nothing to do outside: the step before going in says it
            self.assertEqual(len(check(take + near + door + inside)), 1)
            self.assertEqual(len(check(take[:take.index("step", 4)] + have.replace(".accept 9,1 >>Wolves\n", "") + near + take[take.index("step", 4):] + near + door + inside)), 2)
            self.assertEqual(len(check(take + have.replace(".accept 9,1 >>Wolves\n", "") + near + door + inside)), 1)

    def test_what_is_next_outside_is_asked_for(self):
        text = (
            "step\n.accept 8 >>Accept Boars, Big and Small\nstep\n.accept 9 >>Accept Wolves\nstep\n.accept 8,1 >>Boars, Big and Small\n{}"
            "*Next, outside the instance: Boars, Big and Small, Wolves\n+I have all the quests for Cave\nstep\n.complete 8,1\n"
            "step\n.accept 8,1 >>Boars, Big and Small\n+Ready to enter Cave\nstep\n>>|cRXP_WARN_Enter Cave with a group|r\n.complete -8,2\n"
        )
        text = text.replace(">>Accept Wolves\n", ">>Accept Wolves\nstep\n.accept 7 >>Accept Wolves of the West\n")
        for line, wrong in (
            (".accept 9,1 >>Wolves\n", 0), (".accept 9,1 >>Wolves << Paladin\n", 0), ("*Also Wolves, if you could take it\n", 0),
            ("*Also Wolves (Dwarf Paladin only), if you have done Dogs (6, starts in Westfall)\n", 0), ("", 1),
            (".accept 7,1 >>Wolves of the West\n", 1),
        ):
            self.assertEqual(len(val.check_ready(self.PATH, text.format(line))), wrong, line)

    def test_the_step_with_all_quests_sends_nobody_to_a_stop_of_one_class(self):
        for tags in ({}, {"requiredClasses": 2}):
            NPCS[60] = npc("Wolf over there", 12, (56, 50))
            try:
                out = dungeon({10: quest("Wolves", 1, kill=[60, 5], zoneOrSort=DEADMINES, **tags), 12: quest("Boss Hunt", 1, kill=[5])})
            finally:
                del NPCS[60]
            banner = out.split("+I have all the quests for The Deadmines")[0].split("\nstep")[-1]
            self.assertEqual(".goto" in banner, not tags, out)

    def test_only_a_dungeon_guide_looks_for_quests_in_the_log(self):
        take = "#displayname 1-5 Durotar\nstep\n    .goto Durotar,43.00,68.00\n    .accept 8 >>Accept Boars\n"
        look, ready = "step\n    .goto Durotar,43.00,68.00\n    .accept 8,1 >>Boars\n", "    +Ready to enter Cave\n"
        alone = "step\n    .goto Durotar,43.00,68.00\n" + ready
        with tempfile.TemporaryDirectory() as folder:
            for kind, wrong in (("zones", (look, look + ready, alone)), ("professions", (look, look + ready, alone)), ("dungeons", (look,))):
                path = pathlib.Path(folder, kind, "01_05_Durotar.txt")
                path.parent.mkdir()
                for text, count in ((take, 0), *((take + step, 1) for step in wrong), *([(take + look + ready, 0)] if kind == "dungeons" else [])):
                    path.write_text(text, encoding="utf-8")
                    errors = [e for e in val.parse_guide(path)[1] if "ready to enter" in e]
                    self.assertEqual(len(errors), count, (kind, text, errors))

    def test_trips_into_a_dungeon_and_its_caves(self):
        inside = ".goto A,1,1\n>>|cRXP_WARN_Enter Cave with a group|r"
        near = ".goto A,2,2\n>>Kill |cRXP_ENEMY_X|r (Boars)\n*Boars: outside the instance, before you go in"
        door, town = ".goto A,3,3\n.accept 8 >>Accept By The Door", ".goto A,90,90\n.turnin 8 >>Turn in By The Door"
        self.assertEqual(val.check_trips(self.PATH, self.steps(near, door, near, inside, town)), [])
        self.assertEqual(len(val.check_trips(self.PATH, self.steps(near, town, near, inside))), 1)
        self.assertEqual(len(val.check_trips(self.PATH, self.steps(inside, town, inside))), 1)
        leaving = inside.replace("Enter Cave with a group", "Before you leave Cave: get what is still missing")
        self.assertEqual(val.check_trips(self.PATH, self.steps(inside, leaving, inside)), [])
        self.assertEqual(len(val.check_trips(self.PATH, self.steps(inside, town, leaving))), 1)

    def test_quests_are_accepted_before_they_are_done(self):
        take, kill, end = "step\n.accept 10 >>Accept Wolves\n", "step\n.complete -10,1\n.isOnQuest 10\n", "step\n.turnin -10 >>Turn in Wolves\n"
        check = lambda text: val.check_quest_order(self.PATH, text)  # noqa: E731
        self.assertEqual(check(take + kill + end), [])
        self.assertEqual(check(kill + end), [])  # brought from elsewhere
        self.assertEqual([e.partition(" has ")[2] for e in check(kill + take + end)], [".complete before .accept"])
        self.assertIn(".turnin before .accept", "".join(check(end + take)))

    def test_entering_twice_is_seen_in_steps_that_check_the_log(self):
        take = "+Start\nstep\n.accept 8 >>Accept Boars\nstep\n.accept 9 >>Accept Wolves\n{}step\n"
        enter = ">>|cRXP_WARN_Enter Cave with a group|r\n.complete -{0},1\n.isOnQuest {0}"
        for only, wrong in (("", 1), ("*Only if you have done Dogs (6)\n", 0)):  # the first one shows only to who did something elsewhere
            text = "step\n" + take.format("") + enter.format(9) + "\nstep\n" + enter.format(8)
            text = text.replace("Accept Wolves\n", "Accept Wolves\n" + only)
            self.assertEqual(len(val.check_audience(self.PATH, text.split("\n"))), wrong, text)

    def test_nobody_is_told_to_enter_twice(self):
        enter = ">>|cRXP_WARN_Enter Cave with a group|r"
        guide = lambda *steps: "\n".join(f"step{tag}\n{line}" for tag, line in (("", "+Start"), *steps)).split("\n")
        town, way = ".goto Durotar,1,1\n+Go", ">>|cRXP_WARN_On the way in Cave|r"
        for wrong, steps in (
            (0, (("", enter), (" << Paladin", town), (" << Paladin", enter))),
            (1, (("", enter), (" << Mage", town), (" << Paladin", enter))),
            (1, ((" << Paladin", enter), (" << Dwarf Paladin/Human Paladin", enter))),
            (1, (("", enter), ("", way), ("", enter))),
            (0, (("", enter), ("", town), ("", enter))),
        ):
            self.assertEqual(wrong, len(val.check_audience(self.PATH, guide(*steps))), steps)

    def test_a_tool_goes_with_its_objective(self):
        need = " You need |cRXP_LOOT_Empty Vial|r for this, which the quest gives you (Fragments)\n.use 3"
        water, stone = ">>Get |cRXP_LOOT_Vial of Water|r.", ">>Get |cRXP_LOOT_Crystal|r."
        self.assertEqual(val.check_tools(self.PATH, self.steps(water + need, stone + " (Fragments)")), [])
        self.assertEqual(len(val.check_tools(self.PATH, self.steps(water + " (Fragments)", stone + need))), 1)
        again = ".accept 7 >>Accept Fragments"  # the next quest has the same name
        self.assertEqual(val.check_tools(self.PATH, self.steps(water + " (Fragments)", again, stone + need)), [])
        self.assertEqual(len(val.check_tools(self.PATH, self.steps((water + need).replace(".use 3", "")))), 1)

    def test_a_tool_nobody_is_told_to_use(self):
        ITEMS[22] = {"name": "Parchment", "class": 12, "flags": 64}
        w = world({10: quest("Summoning", 1, kill=[3], sourceItemId=22)})
        self.assertEqual(gen.missing_tools(w, ".complete 10,1\n.use 22"), [])
        self.assertEqual(len(gen.missing_tools(w, ".complete 10,1")), 1)


class KillOrder(unittest.TestCase):
    """The steps inside a dungeon, as a group comes past the bosses."""

    @staticmethod
    def visits():
        """(guide, dungeon, steps) for every time a guide goes into a dungeon."""
        for path in sorted(gen.GUIDES_DIR.glob("*/dungeons/*.txt")):
            here, steps = "", []
            for step in re.split(r"(?m)^(?=step\b)", path.read_text(encoding="utf-8"))[1:]:
                m = re.search(r"\|cRXP_WARN_(Enter|Still inside|Along the way in|On the way in|Before you leave) (.*?)(?: with a group|: get what is still missing)?\|r", step)
                if steps and (not m or m[2] != here or m[1] == "Enter" and any("WARN_Enter" in s and s.startswith("step\n") for s in steps)):
                    yield path, here, steps
                    steps = []
                if m:
                    here = m[2]
                    steps.append(step)
            if steps:
                yield path, here, steps

    @staticmethod
    def stops(dungeon, step):
        """The places in the kill order of what is killed in the step."""
        rank = kill_order.RANK[dungeon]
        kills = [re.findall(r"\|cRXP_ENEMY_([^|]*)\|r", line.split(". Loot")[0]) for line in re.findall(r">>Kill (.*)", step)]
        return {rank[names[0]] for names in kills if names and all(name in rank for name in names)}

    def test_knows_every_dungeon(self):
        self.assertEqual({name for name, _ in gen.DUNGEONS.values()}, set(kill_order.ORDER))
        for stops in kill_order.ORDER.values():
            names = [name for stop in stops for name in stop.split("/")]
            self.assertEqual(len(names), len(set(names)))

    def test_one_boss_per_step(self):
        checked = 0
        for path, dungeon, steps in self.visits():
            for step in steps:
                if "#completewith" in step:  # beside the others: where a key is found
                    continue
                self.assertLessEqual(len(self.stops(dungeon, step)), 1, (path, step))
                checked += len(self.stops(dungeon, step))
        self.assertGreater(checked, 200)

    def test_zulfarrak_is_in_kill_order(self):
        for faction, more in (("horde", []), ("alliance", ["Nekrum Gutchewer"])):
            steps = next(steps for path, dungeon, steps in self.visits() if faction in path.parts and "ZulFarrak_quests" in path.name)
            kills = [re.search(r">>Kill \|cRXP_ENEMY_([^|]*)", step) for step in steps if "Along the way" not in step and "Before you" not in step]
            self.assertEqual(["Theka the Martyr", "Witch Doctor Zum'rah", *more, "Sergeant Bly", "Hydromancer Velratha", "Gahz'rilla"],
                             [m[1] for m in kills if m])

    def test_what_is_found_along_the_way_shows_beside_the_bosses_until_the_last_one(self):
        beside = 0
        for path, _, steps in self.visits():
            for n, step in enumerate(steps):
                if m := re.search(r"#completewith (inside\d+)", step):
                    beside += 1
                    head = step.split("\n", 1)[0]
                    last = next(k for k, other in enumerate(steps) if f"#label {m[1]}\n" in other)
                    self.assertGreater(last, n, (path, step))
                    self.assertIn(steps[last].split("\n", 1)[0], ("step", head), (path, step))  # else RestedXP doesn't know the label
                    back = last if "Before you leave" in steps[last] else last + 1  # where the bosses are for some of its players only
                    for goal in re.findall(r"\.complete \S+", step):  # and it comes back for who still misses some
                        self.assertTrue(any(goal in other for other in steps[back:]), (path, goal))
        self.assertGreater(beside, 60)

    def test_an_objective_inside_is_skipped_without_its_quest(self):
        for path, _, steps in self.visits():
            self.assertNotRegex("".join(steps), r"\.complete \d", path)

    def test_a_step_has_one_label(self):
        for path in (gen.ROOT / "fga-guides").glob("*.lua"):
            for step in re.split(r"(?m)^(?=step\b)", path.read_text(encoding="utf-8")):
                self.assertLessEqual(step.count("#label "), 1, (path, step))


class DungeonItems(unittest.TestCase):
    """Keys, summoning items and what else a dungeon asks for without a quest telling so."""

    def test_the_mallet_is_fetched_before_zulfarrak_and_used_for_gahzrilla(self):
        for faction in ("horde", "alliance"):
            out = next((gen.GUIDES_DIR / faction / "dungeons").glob("*ZulFarrak*")).read_text(encoding="utf-8")
            marks = [".collect 9241,1", ".collect 9240,1", "Enter Zul'Farrak", ">>Use the |cRXP_LOOT_Mallet of Zul'Farrak|r", ".complete -2770,1"]
            self.assertEqual(sorted(marks, key=out.index), marks)
            hinterlands = [m.start() for m in re.finditer(r"\.goto The Hinterlands", out)]
            between = out[max(at for at in hinterlands if at < out.index("Qiaga")):out.index("Qiaga")]
            self.assertEqual(1, between.count(".goto"), "no second trip to the Hinterlands")

    def test_what_is_found_inside_is_not_asked_for_at_the_door(self):
        items = {str(key.item): key.outside for keys in dungeon_items.KEYS.values() for key in keys if key.item}
        checked = 0
        for path in gen.GUIDES_DIR.glob("*/dungeons/*.txt"):
            for step in re.split(r"(?m)^(?=step\b)", path.read_text(encoding="utf-8")):
                for item in re.findall(r"\.itemcount (\d+),<", step):
                    if item in items and not (item == "7146" and "Scarlet Bastion" not in step):
                        checked += 1
                        self.assertEqual("#completewith" not in step, items[item], (path, step))
                if "WARN_On the way in" in step:
                    self.assertIn("#completewith", step, (path, step))
        self.assertGreater(checked, 30)

    def test_a_key_shows_until_the_stop_it_is_for(self):
        for path, dungeon, steps in KillOrder.visits():
            for n, step in enumerate(steps):
                if "WARN_On the way in" in step and (m := re.search(r"#completewith (inside\d+)", step)):
                    head = step.split("\n", 1)[0]
                    self.assertTrue(any(f"#label {m[1]}\n" in other and other.split("\n", 1)[0] in ("step", head) for other in steps[n + 1:]), (path, step))

    def test_urok_comes_after_the_head_he_is_summoned_with(self):
        for path in gen.GUIDES_DIR.glob("*/dungeons/*Blackrock_Spire*"):
            out = path.read_text(encoding="utf-8")
            marks = [".collect 12533,1", ".collect 12534,1", ".complete -4867,1"]
            self.assertEqual(sorted(marks, key=out.index), marks, path)

    @staticmethod
    def quests_guide(faction, name):
        return next((gen.GUIDES_DIR / faction / "dungeons").glob(f"*_{name}_quests.txt")).read_text(encoding="utf-8")

    def in_order(self, out, *marks):
        self.assertEqual(sorted(marks, key=out.index), list(marks))

    def test_blackrock_spire_is_in_kill_order_although_the_poison_comes_last(self):
        for faction in ("horde", "alliance"):
            out = self.quests_guide(faction, "Blackrock_Spire")
            self.in_order(out, ".accept 4742 ", ".complete -4742,1", ".complete -4742,2", ".complete -4867,1", ".complete -4742,3", ".turnin -4742 ",
                          ".accept 5160 ", "Let Mother Smolderweb poison you")
            self.in_order(out[out.index("Let Mother Smolderweb"):], ".turnin -4743 ", ">>Kill |cRXP_ENEMY_Gyth|r")

    def test_a_boss_is_killed_in_one_go(self):
        for path, dungeon, steps in KillOrder.visits():
            stops = [KillOrder.stops(dungeon, step) for step in steps if step.startswith("step\n") and "#completewith" not in step and "Before you" not in step]
            seen, last = set(), None
            for (stop,) in (s for s in stops if len(s) == 1):
                self.assertTrue(stop == last or stop not in seen, (path, dungeon, stop))
                seen.add(stop)
                last = stop

    def test_a_locked_door_is_named_in_every_visit_past_it(self):
        for faction, name, item in (
            ("horde", "Blackrock_Spire", 13704), ("alliance", "Dire_Maul", 13704), ("alliance", "Dire_Maul", 18266), ("alliance", "Dire_Maul", 18268),
            ("alliance", "Blackrock_Depths", 11000), ("alliance", "Blackrock_Depths", 11885), ("horde", "Blackrock_Depths", 11000),
        ):
            self.assertIn(f".itemcount {item},<", self.quests_guide(faction, name), (faction, name))
        for faction, name in (("horde", "The_Deadmines"), ("alliance", "The_Deadmines"), ("alliance", "Shadowfang_Keep")):
            self.assertIn("free the prisoner", self.quests_guide(faction, name), (faction, name))

    def test_the_gordok_tribute_comes_after_king_gordok(self):
        order = kill_order.RANK["Dire Maul"]
        self.assertGreater(order["Gordok Tribute"], order["King Gordok"])
        for faction in ("horde", "alliance"):
            text = self.quests_guide(faction, "Dire_Maul")
            for q in (99027, 99030, 99033):
                steps = [s for s in re.split(r"(?m)^(?=step\b)", text) if f".complete -{q},2" in s]
                self.assertTrue(steps)
                self.assertTrue(all("The chest appears once King Gordok is dead" in s for s in steps))
                self.assertNotIn("#completewith", steps[0])

    def test_the_shapers_terrace_shows_what_is_for_everybody_from_the_start(self):
        """Its bosses are for the level 60 class quests only, so no boss step is for all."""
        for faction in ("horde", "alliance"):
            steps = re.split(r"(?m)^(?=step\b)", self.quests_guide(faction, "The_Shapers_Terrace"))
            along = next(n for n, s in enumerate(steps) if s.startswith("step\n") and "Along the way" in s)
            boss = next(n for n, s in enumerate(steps) if "Kill |cRXP_ENEMY_Direhorn Matriarch|r" in s)
            self.assertLess(along, boss)
            label = re.search(r"#completewith (\w+)", steps[along])[1]
            last = next(n for n, s in enumerate(steps) if f"#label {label}\n" in s)
            self.assertGreater(last, boss)
            stops = [s for s in steps if "#completewith" not in s and "Before you leave" not in s]
            kills = [m[1] for s in stops if (m := re.search(r"Kill \|cRXP_ENEMY_(Direhorn Matriarch|Nanaya)\|", s))]
            self.assertEqual(["Direhorn Matriarch"] * 3 + ["Nanaya"] * 3, kills)
            for step in stops:
                if "Nanaya|r" in step:
                    self.assertIn("Cinder, Vitrix, Snowtalon and Bolt", step)
                    self.assertIn("Still inside The Shaper's Terrace", step)

    def test_no_boat_inside_the_shapers_terrace(self):
        for path in (gen.ROOT / "fga-guides").glob("Dungeons_*.lua"):
            for guide in path.read_text(encoding="utf-8").split("#name ")[1:]:
                if "The Shaper's Terrace" in guide.split("\n", 1)[0]:
                    steps = re.split(r"(?m)^(?=step\b)", guide)
                    for one, after in zip(steps, steps[1:]):
                        self.assertFalse("The next steps are in" in one and "Before you leave" in after, path)

    def test_what_is_killed_along_the_way_is_not_ticked_off_at_a_boss(self):
        for faction, name, q in (("alliance", "Alcaz_Prison", 96381), ("horde", "Alcaz_Prison", 96332)):
            text = self.quests_guide(faction, name)
            self.assertIn("Kill 15 |cRXP_ENEMY_Strashaz Soldier|r", text)
            for step in re.split(r"(?m)^(?=step\b)", text):
                if f".complete -{q},1" in step:
                    self.assertRegex(step, "Along the way|Before you leave")

    def test_the_bosses_of_warlords_command_wait_for_a_click(self):
        """Its documents are found along the way, so it is ticked off before leaving, where the bosses are named again."""
        steps = re.split(r"(?m)^(?=step\b)", self.quests_guide("horde", "Blackrock_Spire"))
        for boss in ("Highlord Omokk", "War Master Voone", "Overlord Wyrmthalak"):
            step = next(s for s in steps if f"Kill |cRXP_ENEMY_{boss}|r (Warlord's Command)" in s)
            self.assertRegex(step, r"\+Warlord's Command: part \d done")
        ticks = [n for n, s in enumerate(steps) if ".complete -4903," in s]
        self.assertEqual(1, len(ticks))
        self.assertIn("Before you leave", steps[ticks[0]])
        self.assertIn("*Warlord's Command also needs Highlord Omokk, War Master Voone, Overlord Wyrmthalak", steps[ticks[0]])
        self.assertLess(ticks[0], next(n for n, s in enumerate(steps) if "going there now" in s))  # against the clock from there

    def test_what_was_done_before_going_in_is_not_asked_for_inside(self):
        for faction, name, titles in (
            ("horde", "Maraudon", ("Vyletongue Corruption", "Rot and Regret")), ("alliance", "Maraudon", ("Vyletongue Corruption", "Rot and Regret")),
            ("horde", "Shadowfang_Keep", ("The Horn of Xelthos",)), ("alliance", "Shadowfang_Keep", ("The Horn of Xelthos",)),
        ):
            text = self.quests_guide(faction, name)
            for title in titles:
                self.assertNotIn(f"*{title} also needs", text)
                self.assertNotIn(f"*{title} has more parts after this", text)

    def test_the_stratholme_guide_starts_where_its_first_quest_is(self):
        for faction in ("horde", "alliance"):
            spots = re.findall(r"(?m)^    \.goto (.*)", self.quests_guide(faction, "Stratholme"))
            self.assertEqual(spots[0], spots[1])

    def test_the_gordok_keys_show_in_the_north_wing(self):
        for faction in ("horde", "alliance"):
            out = self.quests_guide(faction, "Dire_Maul")
            self.in_order(out, "Prince Tortheldrin|r (", ".itemcount 18266,<1", ".accept 5518 ", ".turnin -5518 ", ".accept 7703 ")

    def test_a_shortcut_shows_where_its_key_drops(self):
        for faction in ("horde", "alliance"):
            self.in_order(self.quests_guide(faction, "Stratholme"), ".accept 5122 ", ".complete -5122,1", ".itemcount 12382,<1", ".turnin -5122 ",
                          "Aurius helps you", ".turnin -5125 ")

    def test_the_gate_to_the_baron_is_told_once_to_who_has_seen_it(self):
        for faction in ("horde", "alliance"):
            step = lambda name, mark: next(s for s in re.split(r"(?m)^(?=step\b)", self.quests_guide(faction, name)) if mark in s)
            gift = step("Scholomance", ".turnin -5463 ")
            self.assertIn(dungeon_items.GATE, gift)
            self.assertIn("floor of Baron Rivendare's room", gift)
            aurius = step("Stratholme", "Aurius helps you")
            self.assertIn(dungeon_items.GATE, aurius)
            self.assertRegex(aurius, r"(?m)^    \+Done$")
            out = self.quests_guide(faction, "Stratholme")
            self.assertNotIn(dungeon_items.GATE, out[out.index("Aurius helps you"):out.index(".turnin -5463 ")])

    def test_what_a_ritual_or_a_machine_takes_is_told(self):
        for faction in ("horde", "alliance"):
            self.in_order(self.quests_guide(faction, "Dire_Maul"), ".accept 7631 ", ".collect 18663,1", ".complete -7631,1", ".turnin -7631 ", ".accept 5518 ")
            for name, hint, mark in (("The_Temple_of_AtalHakkar", dungeon_items.STATUES, ".turnin -3447 "), ("Maraudon", "he turns into Celebras", ".turnin -7044 ")):
                step = next(s for s in re.split(r"(?m)^(?=step\b)", self.quests_guide(faction, name)) if mark in s)
                self.assertIn(hint, step)
        self.in_order(self.quests_guide("alliance", "Gnomeregan"), ".accept 2930 ", ".collect 9279,1", ".collect 9280,1", ".collect 9282,1", "Enter Gnomeregan",
                      ".collect 9281,1", ".complete -2930,1")
        self.in_order(self.quests_guide("alliance", "Scholomance"), ".collect 13873,1", ".use 18746", ".turnin -7647 ", "Darkmaster Gandling|r. Loot")

    def test_names_only_stops_that_the_kill_order_knows(self):
        for dungeon, keys in dungeon_items.KEYS.items():
            known = kill_order.RANK[dungeon]
            for key in keys:
                self.assertLessEqual({*key.opens, *filter(None, (key.at, key.beyond))}, set(known), dungeon)
                self.assertTrue(not key.outside or key.item)
        for dungeon, ways in dungeon_items.HOW.items():
            self.assertLessEqual(set(ways), set(kill_order.RANK[dungeon]), dungeon)


class GrayQuests(unittest.TestCase):
    def steps(self, quests):
        return [s.split("\n") for s in re.split(r"(?m)^step\b.*\n", zone(quests, gray=True))[1:]]

    def test_knows_when_a_quest_turns_gray(self):
        # the last level a quest of each level is green at; one level later it is gray
        for quest_level, last in ((1, 5), (4, 8), (5, 10), (13, 18), (14, 20), (22, 28), (31, 38), (32, 40), (40, 50), (47, 58)):
            self.assertEqual(last, gen.last_green(quest_level), quest_level)
        for never in (48, 60, 0, -1):
            self.assertIsNone(gen.last_green(never), never)

    def test_a_quest_with_killing_is_skipped_once_gray(self):
        accept, kill, turn_in = self.steps({10: quest("Wolves", 1, kill=[3])})
        self.assertIn(".maxlevel 17", accept)
        self.assertLessEqual({".maxlevel 17", ".complete -10,1", ".isOnQuest 10"}, set(kill))
        self.assertIn(".turnin -10,1 >>Turn in Wolves", turn_in)  # a finished one is still turned in
        self.assertFalse([line for line in turn_in if line.startswith(".maxlevel")])

    def test_a_quest_that_is_only_talking_is_never_skipped(self):
        out = zone({10: quest("A Letter", 1, 2)}, gray=True)
        self.assertNotIn(".maxlevel", out)
        self.assertIn(".turnin -10 ", out)  # without ",1": only skipped by who didn't take it

    def test_collecting_is_not_only_talking(self):
        self.assertIn(".maxlevel 17", zone({10: quest("Hearts", 1, **wants(2))}, gray=True))

    def test_what_follows_a_skipped_quest_waits_for_it(self):
        steps = self.steps({10: quest("Wolves", 1, kill=[3]), 11: quest("A Letter", 1, 2, preQuestSingle=table(10))})
        letter = next(s for s in steps if any(line.startswith(".accept 11 ") for line in s))
        self.assertIn(".isQuestTurnedIn 10", letter)
        self.assertFalse([line for line in letter if line.startswith((".turnin 10", ".turnin -10", ".maxlevel"))])

    def test_a_talking_quest_is_not_in_a_step_that_gets_skipped(self):
        steps = self.steps({10: quest("Wolves", 1, kill=[3]), 11: quest("A Letter", 1, 2)})
        letter = next(s for s in steps if any(line.startswith(".accept 11 ") for line in s))
        self.assertFalse([line for line in letter if line.startswith((".accept 10", ".maxlevel"))])

    def test_the_one_that_is_not_gray_yet_gets_a_step_of_its_own(self):
        steps = self.steps({10: quest("Wolves", 1, kill=[3]), 11: quest("More Wolves", 1, kill=[3], questLevel=14)})
        both, rest = (s for s in steps if any(line.startswith(".complete") for line in s))
        self.assertLessEqual({".complete -10,1", ".complete -11,1", ".maxlevel 17"}, set(both))
        self.assertLessEqual({".complete -11,1", ".xp <18,1", ".maxlevel 20"}, set(rest))
        self.assertNotIn(".complete -10,1", rest)

    def test_a_fight_with_who_gives_the_quest_is_not_only_talking(self):
        fight = {"objectives": {1: table(table(1))}, "objectivesText": table("Defeat Near Giver.")}
        self.assertIn(".maxlevel 17", zone({10: quest("Duel", 1, **fight)}, gray=True))
        for text, skipped in (("Escort him home.", True), ("Speak with him.", False), ("See the destroyed tower.", False)):
            self.assertEqual(skipped, ".maxlevel" in zone({10: quest("Walk", 1, 2, objectivesText=table(text))}, gray=True), text)

    def test_a_fight_left_undone_does_not_hold_up_the_guide(self):
        out = zone({10: quest("Walk", 1, 2, objectivesText=table("Escort him home."))}, gray=True)
        self.assertIn(".turnin -10,1 ", out)
        out = zone({10: quest("Walk", 1, 2, objectivesText=table("Destroy it."))}, gray=True)
        self.assertIn(".turnin -10 ", out)  # nothing the quest log could call finished

    def test_what_is_picked_out_of_a_chest_is_not_only_talking(self):
        with unittest.mock.patch.dict(ITEMS, {7: {"name": "Envelope", "objectDrops": table(2)}}):
            with unittest.mock.patch.dict(OBJECTS, {2: npc("Near Chest", WESTFALL, (50, 50))}):
                out = zone({10: quest("Orders", 1) | {"startedBy": {3: table(7)}}}, gray=True)
        self.assertIn(".accept 10 ", out)
        self.assertIn(".maxlevel 17", out)

    def test_a_quest_given_and_taken_by_the_same_person_is_accepted_first(self):
        out = zone({10: quest("Wolves", 1, kill=[3]), 11: quest("Good News", 1, preQuestSingle=table(10))}, gray=True)
        self.assertLess(out.index(".turnin -10,1"), out.index(".accept 11"))
        self.assertLess(out.index(".accept 11"), out.index(".turnin -11 "))

    def test_what_turns_gray_first_comes_first(self):
        # RestedXP accepts the quests of the step after the current one as well
        out = zone({
            10: quest("A Letter", 1, 2), 11: quest("More Wolves", 1, kill=[3], questLevel=14), 12: quest("Wolves", 1, kill=[3]),
        }, gray=True)
        self.assertLess(out.index(".accept 12"), out.index(".accept 11"))
        self.assertLess(out.index(".accept 11"), out.index(".accept 10"))

    def test_either_way_to_a_quest_counts(self):
        out = zone({
            10: quest("By Force", 1, kill=[3], exclusiveTo=table(11)), 11: quest("By Stealth", 1, kill=[3], exclusiveTo=table(10)),
            12: quest("A Letter", 1, 2, preQuestSingle=table(10, 11)),
        }, gray=True)
        self.assertEqual([".isQuestTurnedIn 10,11"], re.findall(r"\.isQuestTurnedIn .*", out))

    def test_in_between_levels_do_all_that_is_left_at_once(self):
        steps = self.steps({
            10: quest("One", 1, kill=[3]), 11: quest("Two", 1, kill=[3], questLevel=14), 12: quest("Three", 1, kill=[3], questLevel=16),
        })
        found = [[line for line in s if line.startswith((".complete", ".xp", ".maxlevel"))] for s in steps if any(".complete" in line for line in s)]
        self.assertEqual([
            [".complete -10,1", ".complete -11,1", ".complete -12,1", ".maxlevel 17"],
            [".complete -11,1", ".complete -12,1", ".xp <18,1", ".maxlevel 20"],
            [".complete -12,1", ".xp <21,1", ".maxlevel 22"],
        ], found)

    def test_only_zone_guides_skip_gray_quests(self):
        for path in gen.GUIDES_DIR.glob("*/*/*.txt"):
            skips = ".maxlevel" in path.read_text(encoding="utf-8")
            self.assertFalse(skips and path.parent.name != "zones", path)
        for faction in ("horde", "alliance"):
            self.assertTrue(any(".maxlevel" in p.read_text(encoding="utf-8") for p in (gen.GUIDES_DIR / faction / "zones").glob("*.txt")))

    def test_no_guide_asks_for_a_quest_that_may_be_skipped(self):
        for path in gen.GUIDES_DIR.glob("*/zones/*.txt"):
            unsure = set()
            for step in re.split(r"(?m)^step\b.*\n", path.read_text(encoding="utf-8"))[1:]:
                skipped = re.search(r"(?m)^\s*\.(?:maxlevel|isOnQuest|isQuestTurnedIn) ", step)
                if skipped:
                    unsure |= set(re.findall(r"\.accept (\d+)", step))
                for q in re.findall(r"\.(?:complete|turnin) (\d+)", step):
                    self.assertFalse(q in unsure and not skipped, (path, q))


class SkippedQuests(unittest.TestCase):
    """What belongs to a quest the player skipped is skipped with it."""

    def check(self, out):
        steps = re.split(r"(?m)^(?=step\b)", out)
        kill = next(s for s in steps if ".complete -10,1" in s)
        self.assertIn(".isOnQuest 10", kill)
        self.assertNotIn(".isOnQuest", next(s for s in steps if ".accept 10 " in s))
        self.assertIn(".turnin -10 ", out)
        then = next(s for s in steps if ".accept 11 " in s)
        self.assertIn(".isQuestTurnedIn 10", then)
        self.assertNotIn(".turnin", then)  # it would be passed over with the rest of the step

    def test_in_a_zone_guide_also_when_it_never_turns_gray(self):
        quests = {10: quest("Wolves", 1, kill=[3]), 11: quest("More Wolves", 1, kill=[3], preQuestSingle=table(10))}
        with unittest.mock.patch.object(gen, "last_green", lambda level: None):
            self.check(zone(quests, gray=True))

    def test_in_a_dungeon_guide(self):
        w = world({10: quest("Wolves", 1, kill=[3]), 11: quest("Bandanas", 1, kill=[6], preQuestSingle=table(10))})
        out = text(*gen.dungeon_guide(w, DEADMINES, {10, 11}), gray=True)
        self.check(out)
        inside = next(s for s in re.split(r"(?m)^(?=step\b)", out) if ".complete -11,1" in s)
        self.assertIn(".isOnQuest 11", inside)

    def test_no_guide_waits_for_a_quest_that_may_be_skipped(self):
        for path in gen.GUIDES_DIR.glob("*/*/*.txt"):
            body = path.read_text(encoding="utf-8")
            self.assertEqual([], re.findall(r"(?m)^\s*\.(?:complete|turnin) \d.*", body), path)
            taken = set(re.findall(r"(?m)^\s*\.accept (\d+) ", body))
            for step in re.split(r"(?m)^(?=step\b)", body)[1:]:
                if re.search(r"(?m)^\s*\+(?:.*: (?:part \d+ )?done|Done, going there now|Done here)$", step) and taken:
                    self.assertRegex(step, r"(?m)^\s*\.isOnQuest \d+$", path)  # a box only for who has that very quest

    def test_a_box_for_one_quest_is_not_in_a_boss_step_of_another(self):
        out = next(gen.GUIDES_DIR.glob("horde/dungeons/*Blackrock_Spire*")).read_text(encoding="utf-8")
        steps = re.split(r"(?m)^(?=step\b)", out)
        for boss, part in (("Highlord Omokk", 2), ("War Master Voone", 3), ("Overlord Wyrmthalak", 1)):
            box = next(s for s in steps if f"+Warlord's Command: part {part} done" in s)
            self.assertIn(boss, box)
            self.assertIn(".isOnQuest 4903\n", box)
            self.assertNotIn(".complete -4742", box)


class LowestLevelFirst(unittest.TestCase):
    """Dungeon guides pick quests up by the level they ask for, where nothing else decides the order."""

    def accepts(self, quests):
        w = world(quests)
        orders = [re.findall(r"\.accept (\d+) ", text(*gen.dungeon_guide(w, DEADMINES, set(quests)), gray=real)) for real in (False, True)]
        self.assertEqual(*orders)  # also with the steps as the guides have them
        return orders[0]

    def test_with_one_person(self):
        self.assertEqual(["11", "12", "10"], self.accepts({
            10: quest("One", 1, kill=[6], requiredLevel=15), 11: quest("Two", 1, kill=[6], requiredLevel=10),
            12: quest("Three", 1, kill=[6], requiredLevel=12),
        }))

    def test_a_chain_goes_before_the_level(self):
        self.assertEqual(["10", "11"], self.accepts({
            10: quest("One", 1, kill=[6], requiredLevel=15), 11: quest("Two", 1, kill=[6], requiredLevel=10, preQuestSingle=table(10)),
        }))

    def test_no_detour_for_it(self):
        nodes = [gen.Node("A", q, places=[(WESTFALL, x, 1.0, ("npc", ("Giver",)))]) for q, x in ((10, 1.0), (11, 2.0), (12, 3.0))]
        guide = gen.Guide.__new__(gen.Guide)
        guide.nodes, guide.after = nodes, [set(), set(), set()]
        levels = {10: 15, 11: 10, 12: 12}
        guide.w = types.SimpleNamespace(quests={q: {"requiredLevel": level} for q, level in levels.items()})
        for reach, expected in ((0, [0, 1, 2]), (100000, [1, 2, 0])):
            with unittest.mock.patch.multiple(gen, SAME_STEP=reach, length=lambda order, nodes: 1000 * (order != [0, 1, 2])):
                self.assertEqual(expected, guide._lowest_first([0, 1, 2], set()))

    def test_the_lists_of_quests_to_have_are_by_level(self):
        for path in gen.GUIDES_DIR.glob("*/dungeons/*.txt"):
            body = path.read_text(encoding="utf-8")
            for step in re.split(r"(?m)^(?=step\b)", body)[1:]:
                levels = [re.search(rf"\.accept {q} .*\(level (\d+)\)", body) for q in re.findall(r"\.accept (\d+),1 ", step)]
                asked = [int(m[1]) if m else 0 for m in levels]  # no level: everybody here has it
                self.assertEqual(sorted(asked), asked, path)


class Places(unittest.TestCase):
    """Steps name the cave, building or landmark the quest's text puts the objective at."""

    def test_the_steps_name_a_cave_a_building_and_a_landmark(self):
        text = "".join(path.read_text(encoding="utf-8") for path in gen.GUIDES_DIR.glob("*/zones/*.txt"))
        for line in (
            ">>In the Jangolode Mine: Kill 4 |cRXP_ENEMY_Kobold Digger|r (The State of the Mines)",
            ">>In the Gold Coast Quarry: Kill 6 |cRXP_ENEMY_Riverpaw Miner|r (The State of the Mines)",
            ">>In a cave west of Hiri'watha: Kill |cRXP_ENEMY_Witch Doctor Ti'ik|r.",
            ">>In the farmhouse at the pumpkin farm: Open |cRXP_PICK_Furlbrow's Wardrobe|r.",
            ">>At the bottom of Lake Everstill: Open |cRXP_PICK_Sunken Chest|r.",
        ):
            self.assertIn(line, text)

    def test_every_place_is_shown_somewhere(self):
        text = "".join(path.read_text(encoding="utf-8") for path in gen.GUIDES_DIR.glob("*/*/*.txt"))
        for quest, found in quest_places.PLACES.items():
            for where in found.values() if isinstance(found, dict) else [found]:
                self.assertIn(f">>{where[0].upper()}{where[1:]}: ", text, quest)

    def test_an_objective_gets_only_its_own_place(self):
        self.assertEqual("in the Jangolode Mine", quest_places.place(92745, 1))
        self.assertEqual("in the Gold Coast Quarry", quest_places.place(92745, 2))
        self.assertEqual("", quest_places.place(287, 2))  # its line says it already
        self.assertEqual("", quest_places.place(1, 1))

    def test_a_place_the_text_does_not_name_is_found(self):
        self.assertEqual([], quest_places.unknown(82, "Bring five parts from the Noxious Lair to Pestlezugg."))
        self.assertEqual(["noxious"], quest_places.unknown(82, "Bring five parts from the Lair to Pestlezugg."))
        self.assertEqual(["gold", "coast", "quarry"], quest_places.unknown(92745, "Slay 4 Kobold Diggers in the Jangolode Mine."))

    def test_the_name_leaves_out_what_links_it(self):
        self.assertEqual("jangolode mine", quest_places.name("in the Jangolode Mine"))
        self.assertEqual("sorrow hill", quest_places.name("in Sorrow Hill, near the crypt"))


class Givers(unittest.TestCase):
    """Who gives or takes a quest is placed in a town, and in the building or on the floor that is known."""

    @staticmethod
    def stands(name, zone, x, y, innkeepers=()):
        return quest_givers.stands(name, zone, x, y, lambda px, py: (0, px * 30, py * 30), innkeepers)

    @staticmethod
    def guides():
        return "".join(path.read_text(encoding="utf-8") for path in gen.GUIDES_DIR.glob("*/*/*.txt"))

    def test_the_guides_name_the_town_the_inn_a_tower_and_a_cellar(self):
        guides = self.guides()
        for who, where in (
            ("Alba Fairmoon", "in Sentinel Hill, in the inn"),
            ("Theocritus", "in the Tower of Azora, on the top floor"),
            ("Captured Mountaineer", "in Brill, in the cellar of the tavern"),
            ("Marshal Dughan", "in Goldshire"),
            ("Captain Garran Vimes", "in Theramore, upstairs in the keep"),
            ("Kadrak", "up in the northern watch tower"),
            ("Brewmeister Bilger", "in Southshore, in the cellar of the inn"),
            ("Raleigh the Devout", "in Southshore, upstairs in the inn"),
            ("Scout Riell", "in Sentinel Hill, at the top of the tower"),
            ("Brother Neals", "at Northshire Abbey, at the very top, in the bell tower"),
            ("Valennia Stormfist", "in Valanaar, in the top room of the tower"),
            ("Peacekeeper Vaaniel", "on the ground beside the road, not at the watchtower"),
        ):
            self.assertIn(f">>Talk to |cRXP_FRIENDLY_{who}|r {where}\n", guides)

    def test_everyone_in_the_list_is_shown_in_their_building(self):
        guides = self.guides()
        for name, (_, inside) in quest_givers.INSIDE.items():
            if f">>Talk to |cRXP_FRIENDLY_{name}|r" in guides:
                self.assertRegex(guides, rf">>Talk to \|cRXP_FRIENDLY_{re.escape(name)}\|r .*{re.escape(inside)}\n")

    def test_quests_the_data_files_under_one_dungeon_only(self):
        """Each is in every dungeon's guide that has a part of it, or that it starts in."""
        for side, name, quests in (
            ("alliance", "The_Deadmines", (373, 1654, 1655, 1442, 1806)), ("alliance", "Shadowfang_Keep", (1654, 1740)),
            ("alliance", "Blackfathom_Deeps", (1654, 1442, 1740)), ("alliance", "The_Hall_of_Thanes", (98423,)),
            ("alliance", "Ruins_of_Lordaeron", (95250,)), ("alliance", "The_Shapers_Terrace", (95790,)),
            ("alliance", "Scarlet_Monastery", (79946, 79963, 79970)), ("alliance", "Dire_Maul", (7643, 7644)),
            ("alliance", "Blackrock_Spire", (84377,)), ("alliance", "Stratholme", (5464,)),
            ("alliance", "Razorfen_Downs", (93604,)), ("horde", "Shadowfang_Keep", (95036, 95042, 95140, 1740)),
            ("horde", "Blackfathom_Deeps", (95036, 95042)), ("horde", "Razorfen_Downs", (93604,)),
            ("horde", "Razorfen_Kraul", (6522,)), ("horde", "Scholomance", (97185,)),
            ("horde", "Dire_Maul", (97182, 97183)),
        ):
            path, = (gen.GUIDES_DIR / side / "dungeons").glob(f"[0-9][0-9]_{name}_quests.txt")
            out = path.read_text(encoding="utf-8")
            for q in quests:
                self.assertIn(f".accept {q} >>", out, (side, name))
                self.assertRegex(out, rf"\.turnin -?{q}\b", (side, name))

    def test_someone_away_from_a_town_gets_none(self):
        self.assertEqual("in Sentinel Hill", self.stands("Someone", "Westfall", 56.4, 47.5))
        self.assertEqual("", self.stands("Someone", "Westfall", 40, 20))
        self.assertEqual("", self.stands("Someone", "Durotar", 1, 1))

    def test_a_spot_far_from_the_town_or_in_a_building_is_only_that_persons(self):
        towns = {"Somewhere": {"in Town": ((10, 10), (11, 10), (40, 40)), "in the Hall": ((20, 10), (21, 10))}}
        with unittest.mock.patch.object(quest_givers, "TOWNS", towns), unittest.mock.patch.object(quest_givers, "BUILDINGS", {"in the Hall"}):
            for x, y, said in ((10, 11.5, "in Town"), (40, 40, "in Town"), (40, 41.5, ""), (20, 10, "in the Hall"), (20, 11.5, "")):
                self.assertEqual(said, self.stands("Someone", "Somewhere", x, y), (x, y))

    def test_every_place_in_the_list_is_somebodys(self):
        areas = {name: area for area, (name, *_) in gen.ZONES.items()}
        for zone, places in quest_givers.TOWNS.items():
            for place, spots in places.items():
                named = {quest_givers.town(zone, x, y, lambda px, py: gen.world_xy(areas[zone], px, py)) for x, y in spots}
                self.assertIn(place, named, zone)

    def test_neighbours_are_not_put_in_the_next_place(self):
        guides = self.guides()
        for who, where in (
            ("Beldin Steelgrill", "at Steelgrill's Depot"), ("Loslor Rudge", "at Steelgrill's Depot"), ("Galgar", "in the Valley of Trials"),
            ("Bainham", "in Ratchet, in or next to the inn"), ("Greta Mosshoof", "in the Emerald Sanctuary"),
        ):
            self.assertEqual({where}, set(re.findall(rf">>Talk to \|cRXP_FRIENDLY_{who}\|r ?(.*)", guides)), who)
        self.assertNotRegex(guides, r"FRIENDLY_Gregory\|r in the Emerald")

    def test_a_building_only_counts_where_it_is(self):
        self.assertEqual("in Sentinel Hill, in the inn", self.stands("Alba Fairmoon", "Westfall", 56.4, 47.5))
        self.assertEqual("", self.stands("Alba Fairmoon", "Westfall", 38.68, 83.7))  # at the Deadmines later on

    def test_the_inn_is_named_by_the_distance_to_the_innkeeper(self):
        inn = [(0, 90, 90)]
        for x, said in ((3, "in the inn"), (3.7, "in or next to the inn"), (4.5, "")):
            self.assertEqual(said, self.stands("Someone", "Durotar", x, 3, inn))
        self.assertEqual("", self.stands("Innkeeper Grosk", "Durotar", 3, 3, inn))

    def test_a_building_named_after_a_city_does_not_stand_in_for_the_zone(self):
        step = "step\n    .goto Stormwind City,80.21,38.35\n    >>Talk to |cRXP_FRIENDLY_Highlord Bolvar Fordragon|r in Stormwind Keep\n"
        self.assertFalse(travel.names_zone(step, "Stormwind City"))
        self.assertTrue(travel.names_zone(step + "    >>Fly to Stormwind City\n", "Stormwind City"))


class Amounts(unittest.TestCase):
    def test_the_number_before_a_name_is_found_however_it_is_written(self):
        for text, name, amount in (
            ("Obtain 10 Rough Dynamite from crafting.", "Rough Dynamite", 10),
            ("Collect 7 Longshore Murloc Gills along the shoreline.", "Longshore Murloc Gill", 7),
            ("Bring five silver bars to Talvash.", "Silver Bar", 5),
            ("Bring 20 pieces of Resilient Sinew.", "Resilient Sinew", 20),
            ("Bring 4 Bolts of Runecloth and 2 Rune Threads.", "Bolt of Runecloth", 4),
            ("Kill 8 Dun Garok Riflemen and 2 Scarlet Magi.", "Dun Garok Rifleman", 8),
            ("Kill 8 Dun Garok Riflemen and 2 Scarlet Magi.", "Scarlet Mage", 2),
            ("Bring 8 Prairie Alpha Teeth.", "Prairie Alpha Tooth", 8),
            ("Bring a Hillman's Cloak.", "Hillman's Cloak", 1),
        ):
            self.assertEqual(amount, gen.number_before(text, name), text)

    def test_a_number_that_is_about_something_else_is_not_used(self):
        for text, name in (
            ("Slay 20 Plaguehound Runts.", "Plaguehound"),
            ("Slay 15 Firegut Ogre-Mages.", "Firegut Ogre"),
            ("Get the Super Reaper 6000 Blueprints.", "Super Reaper 6000 Blueprints"),
            ("Bring some Coarse Thread within 10 minutes.", "Coarse Thread"),
            ("Kill 5 Wolves, then 8 Wolves.", "Wolf"),
        ):
            self.assertIsNone(gen.number_before(text, name), text)
        self.assertEqual(5, gen.number_before("Slay 20 Plaguehound Runts, 5 Plaguehounds.", "Plaguehound"))
        self.assertEqual(8, gen.number_before("Salma needs 8 Goretusk livers to make a Goretusk Liver Pie.", "Goretusk Liver"))

    def test_short_names_count_but_not_for_two_objectives_at_once(self):
        npcs = {30: npc("Murloc Warrior", WESTFALL, (50, 50)), 31: npc("Murloc Oracle", WESTFALL, (50, 50)), 32: npc("Tide Warrior", WESTFALL, (50, 50))}
        text = {1: "Kill 7 Warriors and 6 Oracles."}
        quests = {60: quest("Two", 1, kill=(30, 31), objectivesText=text), 61: quest("Three", 1, kill=(30, 31, 32), objectivesText=text)}
        with unittest.mock.patch.dict(NPCS, npcs):
            w = world(quests)
            self.assertEqual([7, 6], [w.amount(60, goal) for goal in w.goals(60)])
            self.assertEqual([None, 6, None], [w.amount(61, goal) for goal in w.goals(61)])

    @staticmethod
    def guide(path):
        return (gen.GUIDES_DIR / path).read_text(encoding="utf-8")

    def test_the_deadmines_guide_says_how_much_dynamite_to_bring(self):
        text = self.guide("alliance/dungeons/10_The_Deadmines_quests.txt")
        self.assertIn("*Bring 10 Rough Dynamite for A Dynamite Plan", text)
        self.assertIn(">>Bring 10 |cRXP_LOOT_Rough Dynamite|r: ", text)
        self.assertIn("Loot 7 |cRXP_LOOT_Longshore Murloc Gill|r", text)

    def test_what_no_objective_counts_is_told_when_the_quest_is_accepted(self):
        for faction, q in (("horde", 5514), ("alliance", 5538)):
            text = next((gen.GUIDES_DIR / faction / "dungeons").glob("*_Scholomance_quests.txt")).read_text(encoding="utf-8")
            step = next(s for s in re.split(r"(?m)^(?=step\b)", text) if f".accept {q} " in s)
            self.assertIn("*Mold Rhymes With...: you also need 15 gold", step)
            self.assertIn("*Bring 2 Thorium Bar for Fire Plume Forged", text)

    def test_what_only_drops_during_the_quest_is_not_on_the_list_of_what_to_bring(self):
        text = self.guide("horde/dungeons/52_Stratholme_quests.txt")
        self.assertIn("*To Kill With Purpose: you also need 7 Living Rot", text)
        self.assertLessEqual(gen.GATHERED, gen.BESIDES.keys())
        for path in gen.GUIDES_DIR.glob("*/dungeons/*.txt"):
            self.assertNotRegex(path.read_text(encoding="utf-8"), r"\*Bring \d+ (Living Rot|Intact Elemental Bracers)", path.name)

    def test_items_to_bring_have_an_amount_unless_it_is_one_or_not_known(self):
        single = {
            "Arcanite Bar", "Azerothian Diamond", "Bolt of Woolen Cloth", "Enchanted Thorium Bar", "Frost Oil", "Golden Rod", "Greater Eternal Essence",
            "Gyrochronatom", "Healing Potion", "Hillman's Cloak", "Lesser Invisibility Potion", "Mithril Casing", "Moonsteel Broadsword", "Moss Agate",
            "Patterned Bronze Bracers", "Silver Bar", "Strong Troll's Blood Potion",
        }
        bare = set()
        for path in gen.GUIDES_DIR.glob("*/*/*_*.txt"):
            bare |= set(re.findall(r"(?m)^    >>Bring \|cRXP_LOOT_([^|]+)\|r: from", path.read_text(encoding="utf-8")))
        self.assertLessEqual(bare, single)


class OptionalDrops(unittest.TestCase):
    def test_the_deadmines_guide_says_the_treasure_map_is_optional(self):
        text = (gen.GUIDES_DIR / "alliance/dungeons/10_The_Deadmines_quests.txt").read_text(encoding="utf-8")
        self.assertNotIn(".accept 136 ", text)
        steps = [s for s in re.split(r"(?m)^(?=step\b)", text) if "Captain Sander's Treasure Map" in s]
        self.assertEqual(1, len(steps))
        self.assertIn("Optional|r: ", steps[0])
        self.assertIn(".complete -92744,1", steps[0])  # Murloc Gills, which the dungeon does need


class Travel(unittest.TestCase):
    """The steps that point to a boat or zeppelin, as RestedXP has no arrow to the other continent."""

    @staticmethod
    def guide(*zones):
        return "#name Test\n\n" + "\n".join(f"step\n    .goto {zone},50,50\n    +Done" for zone in zones)

    def test_knows_every_zone_of_the_two_continents(self):
        new = {"the Eastern Kingdoms": {"2548"}, "Kalimdor": {"2652"}}
        for number, name in enumerate(("the Eastern Kingdoms", "Kalimdor")):
            self.assertEqual({z[1] for z in gen.ZONES.values() if z[2] == number} | new[name], set(travel.CONTINENTS[name]))
        self.assertEqual({z[1]: z[0] for z in gen.ZONES.values() if z[1].isdigit()}, travel.NEW_ZONES)

    def test_leaves_from_the_continent_the_player_is_on(self):
        for (_, there), (_, docks) in travel.CROSSINGS.items():
            for dock in docks:
                self.assertNotEqual(there, travel.CONTINENT_OF[dock.split(",")[0]])

    def test_a_crossing_gets_a_step_that_goes_away_on_arrival(self):
        out = travel.add_travel(self.guide("Westfall", "Duskwood", "Tanaris", "Feralas"), "Alliance")
        self.assertEqual(2, out.count("#completewith travel"))  # at the start, where nobody knows, and before Tanaris
        crossing = out[out.index("Duskwood,50"):out.index("Tanaris,50")]
        self.assertIn(".goto Stormwind City,22.61,56.08,-1", crossing)
        self.assertIn("The next steps are in Kalimdor", crossing)
        self.assertRegex(crossing, r"\.zoneskip .*Tanaris")
        self.assertNotIn("The next step", out[out.index("Tanaris,50"):])

    def test_a_crossing_stays_until_the_last_step_there(self):
        # RestedXP opens a guide again at the step it was left at, and hides the arrow if that is across the sea
        out = travel.add_travel(self.guide("Westfall", "Duskwood", "Tanaris", "Feralas", "Westfall"), "Alliance")
        for label, zone in (("travel1", "Duskwood"), ("travel2", "Feralas")):
            self.assertIn(f"#completewith {label}\n", out)
            self.assertIn(f"step\n    #label {label}\n    .goto {zone},50,50\n", out)

    def test_a_crossing_is_for_everyone_with_steps_there(self):
        rogue, mage, all_ = (f"step{tag}\n    .goto Tanaris,50,50\n    +Done" for tag in (" << Rogue", " << Mage", ""))
        start = self.guide("Westfall") + "\n"
        out = travel.add_travel("\n".join((start + rogue, mage)), "Horde")
        self.assertIn("step << Rogue\n    #completewith travel2\n", out)
        self.assertIn("step << Mage\n    #completewith travel3\n", out)
        out = travel.add_travel("\n".join((start + rogue, all_, mage)), "Horde")
        self.assertIn("step\n    #completewith travel2\n", out)
        self.assertIn("step\n    #label travel2\n", out)
        self.assertIn("step << Mage\n    #completewith travel3\n", out)  # after the last step for everyone
        self.assertIn("step << Mage\n    #label travel3\n", out)

    def test_every_step_on_a_continent_has_one_travel_step_beside_it(self):
        """As RestedXP runs them: from where a travel step stands up to its label, for the players who have both."""
        checked = 0
        for path in (gen.ROOT / "fga-guides").glob("*.lua"):
            for guide in path.read_text(encoding="utf-8").split("RXPGuides.RegisterGuide([[")[1:]:
                active = {}  # label: [(head, continent)]
                for step in re.split(r"(?m)^(?=step\b)", guide)[1:]:
                    head = step.split("\n", 1)[0]
                    if "The next steps are in" in step:
                        label = re.search(r"#completewith (\w+)", step)[1]
                        self.assertNotIn(label, active, (path, step))
                        active[label] = head, re.search(r"The next steps are in (.*?):", step)[1]
                        continue
                    sides = {travel.CONTINENT_OF.get(z) for z in re.findall(r"(?m)^\s*\.goto ([^,\n]+),", step)}
                    if len(sides) == 1 and sides != {None} and "#completewith" not in step:
                        self.assertEqual([(c, True) for c in sides], [(c, h in ("step", head)) for h, c in active.values()], (path, step))
                        checked += 1
                    if (m := re.search(r"#label (\w+)", step)) and m[1] in active:
                        self.assertEqual(head, active.pop(m[1])[0], (path, step))
                self.assertEqual({}, active, path)
        self.assertGreater(checked, 5000)

    def test_keeps_the_tags_of_the_step_it_leads_to(self):
        body = self.guide("Westfall") + "\nstep << Rogue\n    .goto Tanaris,50,50\n    +Done"
        self.assertEqual(2, travel.add_travel(body, "Horde").count("step << Rogue"))

    def test_places_in_the_addon_are_a_zone_and_percentages(self):
        for path in (gen.ROOT / "fga-guides").glob("*.lua"):
            for zone, x, y in set(re.findall(r"(?m)^\s*\.goto ([^,\n]+),([^,\n]+),([^,\n]+)", path.read_text(encoding="utf-8"))):
                self.assertTrue(zone in travel.CONTINENT_OF or re.fullmatch(r"2\d{3}", zone), (path, zone))
                self.assertTrue(0 <= float(x) <= 100 and 0 <= float(y) <= 100, (path, zone, x, y))

    def test_new_zones_belong_to_their_continent(self):
        out = travel.add_travel(self.guide("2482", "Tanaris", "2548", "Badlands"), "Horde")
        self.assertEqual(["Kalimdor", "the Eastern Kingdoms"], re.findall(r"The next steps are in (.*?):", out))
        self.assertRegex(out, r"\.zoneskip .*Winterspring.*/2482/")

    def test_no_way_to_or_from_the_islands(self):
        self.assertNotIn("The next step", travel.add_travel(self.guide("2521"), "Horde"))
        out = travel.add_travel(self.guide("2521", "Tanaris"), "Horde")  # for a player who skipped the island
        self.assertRegex(out, r"The next steps are in Kalimdor.*\n    \.zoneskip .*/1414/2521\n")

    def test_a_step_beside_the_next_one_is_on_the_same_side(self):
        """Its arrow goes first: across the sea it would hide the arrow of the next step."""
        for path in gen.GUIDES_DIR.glob("**/*.txt"):
            steps = re.split(r"(?m)^(?=step\b)", path.read_text(encoding="utf-8"))[1:]
            sides = [{travel.CONTINENT_OF.get(z, z) for z in re.findall(r"(?m)^\s*\.goto ([^,\n]+),", s)} for s in steps]
            for n, step in enumerate(steps):
                if m := re.search(r"#completewith (\S+)", step):
                    last = n + 1 if m[1] == "next" else next(k for k, s in enumerate(steps) if re.search(rf"#label {re.escape(m[1])}\s", s))
                    for there in sides[n + 1:last + 1]:
                        self.assertEqual(sides[n], there or sides[n], (path, step))

    def test_a_step_beside_the_next_one_stays_before_it(self):
        beside = "\nstep\n    #completewith next\n    .goto The Barrens,63,38,30\n    +Take the boat\n"
        out = travel.add_travel(self.guide("Tanaris") + beside + self.guide("Westfall").split("\n\n")[1], "Horde")
        self.assertLess(out.index("in the Eastern Kingdoms"), out.index("Take the boat"))
        self.assertRegex(out, r"Take the boat\nstep\n    #label travel2\n    \.goto Westfall")

    def stops(self, body):
        """Per step, the zone named in it."""
        steps = travel.name_zones(body, "Alliance").split("\nstep")[1:]
        return [(re.findall(r">>(?:Start in|Next stop): \|cRXP_PICK_(.*)\|r", step) or [None])[0] for step in steps]

    def test_names_the_zone_in_the_first_step_and_when_it_changes(self):
        self.assertEqual(["Westfall", None, "Duskwood", None, "Westfall"],
                         self.stops(self.guide("Westfall", "Westfall", "Duskwood", "Duskwood", "Westfall")))
        self.assertEqual(["Mount Hyjal"], self.stops(self.guide("2482")))

    def test_names_the_zone_once(self):
        there = "\nstep\n    .goto Stormwind City,50,50\n    >>Go to {}\n    +Done"
        self.assertEqual(["Westfall", None], self.stops(self.guide("Westfall") + there.format("the bank in Stormwind")))
        herbs = there.format("|cRXP_LOOT_Stormwind Seasoning Herbs|r")  # what a thing is called doesn't say where to go
        self.assertEqual(["Westfall", "Stormwind City"], self.stops(self.guide("Westfall") + herbs))
        first = "\n" + there.format("the bank in Stormwind")
        self.assertEqual(["Stormwind City"], self.stops(first))  # the first step always names it

    def test_names_the_zone_for_players_who_skip_a_step(self):
        for skipped in ("step << Rogue\n    .goto Duskwood,50,50", "step\n    .goto Duskwood,50,50\n    .isOnQuest 1",
                        "step\n    .goto Duskwood,50,50\n    .maxskill cooking,225,1", "step\n    .goto Duskwood,50,50\n    .itemcount 1,<1"):
            body = self.guide("Westfall") + f"\n{skipped}\n    +Done\nstep\n    .goto Duskwood,40,40\n    +Done"
            self.assertEqual(["Westfall", "Duskwood", "Duskwood"], self.stops(body))
            body = f"\n{skipped}\n    +Done\nstep\n    .goto Duskwood,40,40\n    +Done"
            self.assertEqual(["Duskwood", "Duskwood"], self.stops(body))  # either may be a player's first step

    def test_a_step_without_a_place_does_not_name_the_zone_of_one_class(self):
        rogue = "\nstep << Rogue\n    .goto {},50,50\n    +Done"
        body = "#name Test\n" + rogue.format("Westfall") + "\nstep\n    +I have all" + rogue.format("Duskwood")
        body += "\nstep\n    .goto Redridge Mountains,50,50\n    +Done"
        self.assertEqual(["Westfall", None, "Duskwood", "Redridge Mountains"], self.stops(body))

    def test_only_the_first_step_names_a_zone_it_has_no_place_in(self):
        for path in (gen.ROOT / "fga-guides").glob("*.lua"):
            for guide in path.read_text(encoding="utf-8").split("RXPGuides.RegisterGuide([[")[1:]:
                own = [s for s in re.split(r"(?m)^(?=step\b)", guide)[1:] if "#completewith" not in s]
                for step in own[1:]:
                    self.assertFalse(re.search(r">>(?:Start in|Next stop):", step) and ".goto" not in step, (path, step))

    def test_a_guide_for_one_class_starts_once(self):
        body = "<< Alliance Rogue\n#name Test\n" + "".join(f"\nstep << Rogue\n    .goto {z},50,50\n    +Done" for z in ("Westfall", "Westfall", "Duskwood"))
        self.assertEqual(["Start in", "Next stop"], re.findall(r">>(Start in|Next stop)", travel.name_zones(body, "Alliance")))

    def test_a_guide_for_two_classes_counts_only_steps_for_both(self):
        intro = "<< Alliance Rogue/Alliance Warlock\n#name Test\n"
        self.assertEqual([True, False, False, True], [travel.for_all_readers(f"step{tag}\n", intro)
                                                      for tag in ("", " << Rogue", " << Warlock", " << Rogue/Warlock")])

    def test_names_the_flight_point_with_its_zone(self):
        def points(faction, *zones):
            return re.findall(r">>Nearest flight point: \|cRXP_PICK_(.*)\|r", travel.name_zones(self.guide(*zones), faction))
        self.assertEqual(["Sentinel Hill, Westfall", "Darkshire, Duskwood"], points("Alliance", "Westfall", "Westfall", "Duskwood"))
        self.assertEqual(["Orgrimmar", "Camp Mojache, Feralas", "Tarren Mill, Hillsbrad Foothills"],
                         points("Horde", "Orgrimmar", "Feralas", "Alterac Mountains"))
        self.assertEqual(["Rog'mar, Riverglades"], points("Horde", "2548", "2521"))  # none known on Zephras Isle
        named = self.guide("Westfall") + "\nstep\n    .goto Duskwood,50,50\n    >>Go to Duskwood\n    +Done"
        self.assertIn("50,50\n    >>Nearest flight point: |cRXP_PICK_Darkshire, Duskwood|r\n    >>Go to", travel.name_zones(named, "Alliance"))

    def test_the_nearest_flight_point_of_a_zone(self):
        self.assertEqual("Camp Taurajo, The Barrens", travel.flight_point("Horde", "The Barrens", 44, 62))
        self.assertEqual("Freewind Post, Thousand Needles", travel.flight_point("Horde", "The Barrens", 42.9, 90.2))
        self.assertEqual("Darkshire, Duskwood", travel.flight_point("Alliance", "Stranglethorn Vale", 38, 3))
        for faction, zone, x, y, point in (  # by road, not over mountains or water
            ("Horde", "Western Plaguelands", 70.22, 73.71, "Undercity"), ("Horde", "Durotar", 43.29, 68.53, "Orgrimmar"),
            ("Horde", "Redridge Mountains", 25.5, 59.41, "Flame Crest, Burning Steppes"),
            ("Alliance", "The Barrens", 42.9, 90.2, "Theramore, Dustwallow Marsh"), ("Alliance", "The Barrens", 62, 38, "Ratchet, The Barrens"),
            ("Alliance", "Alterac Mountains", 86.02, 78.88, "Aerie Peak, The Hinterlands"),  # Ravenholdt, from Hillsbrad
            ("Alliance", "Badlands", 15, 65, "Thorium Point, Searing Gorge"),  # the road south of Kargath
            ("Alliance", "Duskwood", 16.6, 28.5, "Sentinel Hill, Westfall"),
            ("Alliance", "Eastern Plaguelands", 5.16, 35.57, "Chillwind Camp, Western Plaguelands"),
        ):
            self.assertEqual(point, travel.flight_point(faction, zone, x, y), (faction, zone))

    def test_knows_a_flight_point_for_every_zone_on_the_guides_way(self):
        for faction in ("Horde", "Alliance"):
            known = {place for place, *_ in travel.FLIGHT_POINTS[faction]}
            for zone, places in (*travel.FLY_TO[faction].items(), *travel.ALSO_NEAR[faction].items()):
                self.assertLessEqual(set(places), known, zone)
                self.assertEqual({travel.CONTINENT_OF[zone]}, {travel.CONTINENT_OF[z] for p, z, *_ in travel.FLIGHT_POINTS[faction] if p in places})
            used = {z for path in (gen.GUIDES_DIR / faction.lower()).glob("**/*.txt")
                    for z in re.findall(r"(?m)^\s*\.goto ([^,\n]+),", path.read_text(encoding="utf-8"))}
            self.assertLessEqual({z for z in used if not travel.flight_point(faction, z, 50, 50)}, {"2521", "2524", "2652"}, faction)

    def test_a_trip_before_the_first_step_for_everyone_is_named(self):
        step = "step\n    .goto {},50,50\n    >>Talk\n    .accept {} >>Accept\n    .maxlevel 55\n"
        places = ("Feralas", "Feralas", "Darnassus", "Feralas")
        body = "#name Test\n\n" + "".join(step.format(z, n) for n, z in enumerate(places, 1)) + "step\n    .goto Feralas,50,50\n    +Go on\n"
        out = re.split(r"(?m)^(?=step\b)", travel.name_zones(body, "Alliance"))[1:]
        said = [(re.findall(r">>(Start in|Next stop): \|cRXP_PICK_([^|]+)", s), "Nearest flight point" in s) for s in out]
        self.assertEqual(([("Start in", "Feralas")], True), said[0])
        self.assertEqual(([], False), said[1])
        self.assertEqual([("Next stop", "Darnassus")], said[2][0])
        self.assertEqual(([("Next stop", "Feralas")], True), said[3])

    def test_a_zone_is_not_named_on_every_step_that_can_be_skipped(self):
        step = "\nstep\n    .goto {},50,50\n    >>Talk\n    .accept {} >>Accept\n    .maxlevel {}"
        body = self.guide("Westfall", "Duskwood") + "".join(
            step.format("Westfall", n, last) for n, last in enumerate((20, 18, 20, 25), 1)
        ) + "\nstep\n    .goto Westfall,50,50\n    +Go on" * 2
        # again only for who was too high a level for the steps that named it, and for whoever skipped them all
        self.assertEqual(["Westfall", "Duskwood", "Westfall", None, None, "Westfall", "Westfall", None], self.stops(body))

    def test_a_step_for_who_has_a_quest_does_not_name_the_zone_for_the_others(self):
        step = "\nstep\n    .goto Westfall,50,50\n    +Go on\n    {}.maxlevel 47"
        for gate in (".isOnQuest 1", ".isQuestTurnedIn 1", ".xp <40,1"):
            gated = step.format(gate + "\n    ")
            body = self.guide("Westfall", "Duskwood") + gated * 2 + step.format("") * 2
            self.assertEqual(["Westfall", "Duskwood", "Westfall", None, "Westfall", None], self.stops(body), gate)

    def test_who_missed_the_name_of_a_zone_gets_it_in_their_next_step(self):
        def back(*steps):
            return self.stops(self.guide("Westfall", "Duskwood") + "".join(
                f"\nstep{tag}\n    .goto Westfall,50,50\n    {lines}" for tag, lines in steps))[2:]
        turn_in = ".turnin -{0},1 >>Turn in\n    .isOnQuest {0}"
        self.assertEqual(["Westfall", "Westfall", None], back(  # too high a level for the first, on the quest of the others
            ("", ".accept 1 >>Accept\n    .maxlevel 43"), ("", ".complete -2,1\n    .isOnQuest 2\n    .maxlevel 45"),
            ("", ".complete -2,2\n    .isOnQuest 2\n    .maxlevel 45")))
        self.assertEqual(["Westfall", "Westfall", None], back(  # on either quest, or on both
            ("", turn_in.format(1)), ("", turn_in.format(2)), ("", turn_in.format(2))))
        self.assertEqual(["Westfall", "Westfall", None], back(  # past the level that the first waits for
            ("", ".xp 31"), (" << Orc/Troll", ".accept 1 >>Accept\n    .maxlevel 47"), (" << Troll", ".accept 2 >>Accept\n    .maxlevel 47")))
        self.assertEqual(["Westfall", None], back(  # on it only from the step before
            ("", ".accept 1 >>Accept\n    .maxlevel 43"), ("", ".complete -1,1\n    .isOnQuest 1\n    .maxlevel 45")))

    def test_a_step_with_something_for_everyone_is_seen_by_all(self):
        step = "\nstep\n    .goto Westfall,50,50\n    {}.turnin -1,1 >>Turn in Letter if you have it"
        for more, last in (("", "Westfall"), (".accept 2 >>Accept\n    ", None), (".accept 2 >>Accept << Rogue\n    ", "Westfall")):
            body = self.guide("Westfall", "Duskwood") + step.format(more) + "\nstep\n    .goto Westfall,50,50\n    +Go on"
            self.assertEqual(["Westfall", "Duskwood", "Westfall", last], self.stops(body), more)

    def test_a_first_step_without_a_place_names_the_first_zone(self):
        self.assertEqual(["Westfall", None], self.stops("\nstep\n    +Ready" + self.guide("Westfall")[len("#name Test\n"):]))

    def test_every_guide_names_a_zone_in_its_first_step(self):
        for path in (gen.ROOT / "fga-guides").glob("*.lua"):
            for guide in path.read_text(encoding="utf-8").split("RXPGuides.RegisterGuide([[")[1:]:
                first = next(s for s in re.split(r"(?m)^(?=step\b)", guide)[1:] if "#completewith" not in s)  # not what shows beside it
                if ".goto" in guide:
                    self.assertIn(">>Start in: |cRXP_PICK_", first, path)

    def test_changes_nothing_else_in_the_guides(self):
        for faction in ("Horde", "Alliance"):
            for path in (gen.GUIDES_DIR / faction.lower()).glob("**/*.txt"):
                body = path.read_text(encoding="utf-8").strip()
                out = travel.add_travel(travel.name_zones(body, faction), faction)
                left = re.sub(r"(?m)^step[^\n]*\n    #completewith (?:travel|inside)\d+\n(?:    \.goto [^\n]*,-1\n)+    >>\|cRXP_WARN_The next steps are in [^\n]*\n    \.zoneskip [^\n]*\n    \+I'm in [^\n]*\n", "", out)
                left = re.sub(r"(?m)^    #label travel\d+\n", "", left)
                left = re.sub(r"(?m)^    >>(?:Start in|Next stop|Nearest flight point): [^\n]*\n", "", left)
                self.assertEqual(body, left, path)


if __name__ == "__main__":
    unittest.main()
