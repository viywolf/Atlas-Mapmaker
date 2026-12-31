extends Node

#const symbol_template = {
#	"symbol cateogry" : {
#		"symbol name" : [
#			"variants ",
#			"res://icon.svg",
#		]
#	}
#}


var symbols: Dictionary[String, Dictionary] = {
	"trees" : {
		"oak_trees" : [
			"res://assets/symbols/trees/oak1.svg",
			"res://assets/symbols/trees/oak2.svg",
			"res://assets/symbols/trees/oak3.svg",
		],
		"pine_trees" : [
			"res://assets/symbols/trees/pine1.svg",
			"res://assets/symbols/trees/pine2.svg",
			"res://assets/symbols/trees/pine3.svg",
			"res://assets/symbols/trees/pine4.svg",
		]
	},
	"natural_structures" : {
		"mountains" : [
			"res://assets/symbols/natural_structures/mountain1.svg",
			"res://assets/symbols/natural_structures/mountain2.svg",
			"res://assets/symbols/natural_structures/mountain3.svg",
			"res://assets/symbols/natural_structures/mountain4.svg",
		]
	},
	"buildings" : {
		"houses" : [
			"res://assets/symbols/buildings/house1.svg",
			"res://assets/symbols/buildings/house2.svg",
			"res://assets/symbols/buildings/house3.svg",
			"res://assets/symbols/buildings/house4.svg",
		],
		"towers" : [
			"res://assets/symbols/buildings/tower1.svg",
			"res://assets/symbols/buildings/tower2.svg",
			"res://assets/symbols/buildings/tower3.svg",
		]
	}
}
