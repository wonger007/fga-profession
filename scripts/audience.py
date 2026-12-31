"""Who the race and class tags of a step are for."""

from __future__ import annotations

CLASSES = frozenset(("Druid", "Hunter", "Mage", "Paladin", "Priest", "Rogue", "Shaman", "Warlock", "Warrior"))
RACES = frozenset(("Human", "Dwarf", "NightElf", "Gnome", "Orc", "Undead", "Tauren", "Troll", "Skyborne"))


def people(tags) -> set[tuple[str, str]]:
    """The races and classes that tags such as "Rogue", "Human" or "Dwarf Paladin" are for; everybody without any."""
    words = [set(tag.split()) for tag in tags] or [set()]
    return {(race, kind) for tag in words for race in tag & RACES or RACES for kind in tag & CLASSES or CLASSES}
