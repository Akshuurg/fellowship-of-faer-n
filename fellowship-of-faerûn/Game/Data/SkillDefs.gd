## SkillDefs.gd
## Definicje wszystkich 18 umiejętności D&D 5e – nazwy, atrybuty, opisy.
## Klasa czysto statyczna – nie instancjonować.
class_name SkillDefs

## Mapa wszystkich umiejętności:
##   klucz EN  →  { "pl": nazwa PL, "attr": atrybut, "desc": opis }
const ALL: Dictionary = {
	"Acrobatics":      {
		"pl":   "Akrobatyka",
		"attr": "dexterity",
		"desc": "Trudne manewry: salta, przewroty, ślizgi, chodzenie po linie.",
	},
	"Animal Handling": {
		"pl":   "Oswajanie Zwierząt",
		"attr": "wisdom",
		"desc": "Uspokajanie i kontrolowanie zwierząt, rozumienie ich zachowań.",
	},
	"Arcana":          {
		"pl":   "Wiedza Tajemna",
		"attr": "intelligence",
		"desc": "Magia, artefakty, symbole, kręgi, istoty magiczne i plany.",
	},
	"Athletics":       {
		"pl":   "Atletyka",
		"attr": "strength",
		"desc": "Wspinaczka, pływanie, skoki i inne wymagające siły wyzwania.",
	},
	"Deception":       {
		"pl":   "Oszustwo",
		"attr": "charisma",
		"desc": "Kłamstwo, blef, ukrywanie prawdy i fałszywe zachowanie.",
	},
	"History":         {
		"pl":   "Historia",
		"attr": "intelligence",
		"desc": "Przeszłość Faerûn: wojny, dynastie, upadłe cywilizacje, legendy.",
	},
	"Insight":         {
		"pl":   "Wnikliwość",
		"attr": "wisdom",
		"desc": "Odczytywanie intencji, emocji i prawdziwych motywacji innych.",
	},
	"Intimidation":    {
		"pl":   "Zastraszanie",
		"attr": "charisma",
		"desc": "Wymuszanie współpracy poprzez groźby, agresję lub demonstrację siły.",
	},
	"Investigation":   {
		"pl":   "Śledztwo",
		"attr": "intelligence",
		"desc": "Szukanie ukrytych wskazówek, wyciąganie logicznych wniosków.",
	},
	"Medicine":        {
		"pl":   "Medycyna",
		"attr": "wisdom",
		"desc": "Stabilizowanie umierających, diagnozowanie chorób, leczenie ran.",
	},
	"Nature":          {
		"pl":   "Natura",
		"attr": "intelligence",
		"desc": "Rośliny, zwierzęta, pogoda, teren i cykle naturalne.",
	},
	"Perception":      {
		"pl":   "Spostrzegawczość",
		"attr": "wisdom",
		"desc": "Dostrzeganie szczegółów otoczenia, zasadzek, ukrytych postaci.",
	},
	"Performance":     {
		"pl":   "Sztuka Widowiskowa",
		"attr": "charisma",
		"desc": "Śpiew, taniec, gra na instrumencie, aktorstwo, recytacja.",
	},
	"Persuasion":      {
		"pl":   "Perswazja",
		"attr": "charisma",
		"desc": "Przekonywanie innych dobrą wolą, dyplomacją lub życzliwością.",
	},
	"Religion":        {
		"pl":   "Religia",
		"attr": "intelligence",
		"desc": "Bogowie, panteony, rytuały, symbole sakralne, hierarchie kościoła.",
	},
	"Sleight of Hand": {
		"pl":   "Zręczność Rąk",
		"attr": "dexterity",
		"desc": "Kieszonkowanie, ukrywanie przedmiotów, zręczne triki manualne.",
	},
	"Stealth":         {
		"pl":   "Skradanie",
		"attr": "dexterity",
		"desc": "Poruszanie się cicho i niewidocznie, unikanie wykrycia.",
	},
	"Survival":        {
		"pl":   "Przetrwanie",
		"attr": "wisdom",
		"desc": "Tropienie zwierząt i ludzi, orientacja w terenie, życie w dziczy.",
	},
}

# ─────────────────────────────────────────────────────────────────────
# API STATYCZNE
# ─────────────────────────────────────────────────────────────────────

## Zwraca nazwę atrybutu bazowego dla danej umiejętności
static func get_attribute(skill: String) -> String:
	return ALL.get(skill, {}).get("attr", "dexterity")

## Zwraca polską nazwę umiejętności
static func get_polish_name(skill: String) -> String:
	return ALL.get(skill, {}).get("pl", skill)

## Zwraca opis umiejętności
static func get_description(skill: String) -> String:
	return ALL.get(skill, {}).get("desc", "")

## Lista wszystkich angielskich kluczy (kanoniczne ID)
static func all_names() -> Array:
	return ALL.keys()

## Lista umiejętności pogrupowanych według atrybutu
static func skills_for_attribute(attribute_name: String) -> Array:
	var result: Array = []
	for skill_name in ALL:
		if ALL[skill_name]["attr"] == attribute_name:
			result.append(skill_name)
	return result

## Sprawdza czy dana umiejętność istnieje
static func is_valid(skill: String) -> bool:
	return ALL.has(skill)

## Zwraca słownik { EN_name → PL_name } – przydatny dla UI
static func get_name_map() -> Dictionary:
	var map: Dictionary = {}
	for skill_name in ALL:
		map[skill_name] = ALL[skill_name]["pl"]
	return map

## Zwraca listę umiejętności z nazwami PL posortowaną alfabetycznie
static func get_sorted_polish() -> Array:
	var result: Array = []
	for skill_name in ALL:
		result.append({"id": skill_name, "pl": ALL[skill_name]["pl"]})
	result.sort_custom(func(a: Dictionary, b: Dictionary) -> bool:
		return a["pl"] < b["pl"]
	)
	return result
