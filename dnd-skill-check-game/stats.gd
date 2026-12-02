class_name Stats
extends RefCounted

static var STR := _create("Strength", "Str")
static var DEX := _create("Dexterity", "Dex")
static var CON := _create("Constitution", "Con")
static var INT := _create("Intelligence", "Int")
static var WIS := _create("Wisdom", "Wis")
static var CHA := _create("Charisma", "Cha")

static var ALL: Array[Stat] = [STR, DEX, CON, INT, WIS, CHA]

static func _create(stat_name: String, stat_short: String) -> Stat:
	var s := Stat.new()
	s.name = stat_name
	s.short = stat_short
	return s
