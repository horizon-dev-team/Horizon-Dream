// Shotgun

/obj/item/ammo_casing/shotgun
	name = "shotgun slug"
	desc = "A 12 gauge lead slug."
	// [HORIZON-ADD] GunRework
	icon = '_horizon/icons/obj/items/ammo/casings.dmi'
	icon_state = "12g-slug"
	base_icon_state = "12g-slug"
	world_icon_state = "12g-slug"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/slug
	// [/HORIZON-ADD]
	worn_icon_state = "shell"
	caliber = CALIBER_SHOTGUN
	custom_materials = list(/datum/material/iron=SHEET_MATERIAL_AMOUNT*2)
	projectile_type = /obj/projectile/bullet/shotgun_slug
	newtonian_force = 1.25

/obj/item/ammo_casing/shotgun/milspec
	name = "shotgun milspec slug"
	desc = "A 12 gauge milspec lead slug."
	icon_state = "12g-spec"
	base_icon_state = "12g-spec"
	world_icon_state = "12g-spec"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/milspec
	projectile_type = /obj/projectile/bullet/shotgun_slug/milspec

/obj/item/ammo_casing/shotgun/executioner
	name = "executioner slug"
	desc = "A 12 gauge lead slug purpose built to annihilate flesh on impact."
	icon_state = "12g-slug-flash"
	base_icon_state = "12g-slug-flash"
	world_icon_state = "12g-slug-flash"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/executioner
	projectile_type = /obj/projectile/bullet/shotgun_slug/executioner

/obj/item/ammo_casing/shotgun/pulverizer
	name = "pulverizer slug"
	desc = "A 12 gauge lead slug purpose built to annihilate bones on impact."
	icon_state = "12g-slug-break"
	base_icon_state = "12g-slug-break"
	world_icon_state = "12g-slug-break"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/pulverizer
	projectile_type = /obj/projectile/bullet/shotgun_slug/pulverizer

/obj/item/ammo_casing/shotgun/beanbag
	name = "beanbag slug"
	desc = "A weak beanbag slug for riot control."
	icon_state = "12g-beanbag"
	base_icon_state = "12g-beanbag"
	world_icon_state = "12g-beanbag"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/beanbag
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 3)
	projectile_type = /obj/projectile/bullet/shotgun_beanbag

/obj/item/ammo_casing/shotgun/incendiary
	name = "incendiary slug"
	desc = "An incendiary-coated shotgun slug."
	icon_state = "12g-hell"
	base_icon_state = "12g-hell"
	world_icon_state = "12g-hell"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/incendiary
	projectile_type = /obj/projectile/bullet/incendiary/shotgun
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 3)

/obj/item/ammo_casing/shotgun/incendiary/milspec
	name = "milspec incendiary slug"
	desc = "An incendiary-coated shotgun slug, of an improved quality."
	icon_state = "12g-spec-hell"
	base_icon_state = "12g-spec-hell"
	world_icon_state = "12g-spec-hell"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/milspec/incendiary
	projectile_type = /obj/projectile/bullet/incendiary/shotgun/milspec

/obj/item/ammo_casing/shotgun/dragonsbreath
	name = "dragonsbreath shell"
	desc = "A shotgun shell which fires a cloud of incendiary pellets."
	icon_state = "12g-dragon"
	base_icon_state = "12g-dragon"
	world_icon_state = "12g-dragon"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/dragonsbreath
	projectile_type = /obj/projectile/bullet/incendiary/shotgun/dragonsbreath
	pellets = 6
	variance = 15
	randomspread = TRUE
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 3, /datum/material/glass = SMALL_MATERIAL_AMOUNT * 2, /datum/material/plasma = SMALL_MATERIAL_AMOUNT * 2)

/obj/item/ammo_casing/shotgun/stunslug
	name = "taser slug"
	desc = "A stunning taser slug."
	icon_state = "12g-taser"
	base_icon_state = "12g-taser"
	world_icon_state = "12g-stun"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/stunslug
	projectile_type = /obj/projectile/bullet/shotgun_stunslug
	custom_materials = list(/datum/material/iron=SMALL_MATERIAL_AMOUNT*2.5)

/obj/item/ammo_casing/shotgun/meteorslug
	name = "meteorslug shell"
	desc = "A shotgun shell rigged with CMC technology, which launches a massive slug when fired."
	icon_state = "12g-meteor"
	base_icon_state = "12g-meteor"
	world_icon_state = "12g-meteor"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/meteorslug
	projectile_type = /obj/projectile/bullet/cannonball/meteorslug
	custom_materials = list(/datum/material/iron = SHEET_MATERIAL_AMOUNT * 6.5, /datum/material/glass = SHEET_MATERIAL_AMOUNT * 3.2)

/obj/item/ammo_casing/shotgun/pulseslug
	name = "pulse slug"
	desc = "A delicate device which can be loaded into a shotgun. The primer acts as a button which triggers the gain medium and fires a powerful \
	energy blast. While the heat and power drain limit it to one use, it can still allow an operator to engage targets that ballistic ammunition \
	would have difficulty with."
	icon_state = "12g-pulse"
	base_icon_state = "12g-pulse"
	world_icon_state = "12g-pulse"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/pulseslug
	projectile_type = /obj/projectile/beam/laser/pulse/shotgun
	custom_materials = list(/datum/material/iron = SHEET_MATERIAL_AMOUNT * 0.8, /datum/material/glass = SHEET_MATERIAL_AMOUNT * 0.65, /datum/material/uranium = SMALL_MATERIAL_AMOUNT * 0.6)

/obj/item/ammo_casing/shotgun/frag12
	name = "FRAG-12 slug"
	desc = "A high explosive breaching round for a 12 gauge shotgun."
	icon_state = "frag12"
	base_icon_state = "frag12"
	world_icon_state = "frag12"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/frag12
	projectile_type = /obj/projectile/bullet/shotgun_frag12
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 3, /datum/material/glass = SMALL_MATERIAL_AMOUNT * 2)

/obj/item/ammo_casing/shotgun/buckshot
	name = "buckshot shell"
	desc = "A 12 gauge buckshot shell."
	icon_state = "12g-buckshot"
	base_icon_state = "12g-buckshot"
	world_icon_state = "12g-buckshot"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun
	projectile_type = /obj/projectile/bullet/pellet/shotgun_buckshot
	pellets = 6
	variance = 15
	randomspread = TRUE

/obj/item/ammo_casing/shotgun/buckshot/old
	projectile_type = /obj/projectile/bullet/pellet/shotgun_buckshot/old
	misfire_increment = 2
	casing_pressure = AMMO_CASING_PRESSURE_EXTREME //Little too much powder in there

/obj/item/ammo_casing/shotgun/buckshot/old/fire_casing(atom/target, mob/living/user, params, distro, quiet, zone_override, spread, atom/fired_from)
	. = ..()
	if(fired_from)
		do_smoke(0, fired_from, fired_from)

/obj/item/ammo_casing/shotgun/buckshot/milspec
	name = "milspec buckshot shell"
	desc = "A 12 gauge buckshot shell, used by various paramilitaries and mercernary forces."
	icon_state = "12g-spec-slug"
	base_icon_state = "12g-spec-slug"
	world_icon_state = "12g-spec-slug"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/milspec/buckshot
	projectile_type = /obj/projectile/bullet/pellet/shotgun_buckshot/milspec

/obj/item/ammo_casing/shotgun/buckshot/spent
	projectile_type = null

/obj/item/ammo_casing/shotgun/rubbershot
	name = "rubber shot"
	desc = "A shotgun casing filled with densely-packed rubber balls, used to incapacitate crowds from a distance."
	icon_state = "12g-rubber"
	base_icon_state = "12g-rubber"
	world_icon_state = "12g-rubber"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/rubbershot
	projectile_type = /obj/projectile/bullet/pellet/shotgun_rubbershot
	pellets = 6
	variance = 15
	randomspread = TRUE
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 3)

/obj/item/ammo_casing/shotgun/incapacitate
	name = "custom incapacitating shot"
	desc = "A shotgun casing filled with... something. used to incapacitate targets."
	icon_state = "12g-taser"
	base_icon_state = "12g-taser"
	world_icon_state = "12g-stun"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/incapacitate
	projectile_type = /obj/projectile/bullet/pellet/shotgun_incapacitate
	pellets = 12//double the pellets, but half the stun power of each, which makes this best for just dumping right in someone's face.
	variance = 25
	custom_materials = list(/datum/material/iron=SHEET_MATERIAL_AMOUNT*2)

/obj/item/ammo_casing/shotgun/flechette
	name = "flechette shell"
	desc = "A shotgun casing filled with small metal darts. Pokes many tiny holes into meat and kevlar alike. Useful for turning someones insides \
		into outsides."
	icon_state = "flechette"
	base_icon_state = "flechette"
	world_icon_state = "flechette"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/flechette
	projectile_type = /obj/projectile/bullet/pellet/flechette
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 3, /datum/material/glass = SMALL_MATERIAL_AMOUNT * 2)
	pellets = 8
	variance = 10

/obj/item/ammo_casing/shotgun/flechette/donk
	name = "\improper Donk Co. 'Donk Spike' Shell"
	desc = "Donk Co., looking to create a new and exciting shell to move onto the open market, invented what they call the 'Donk Spike'. \
		A flechette not made from standard ferrous metals. But...plastic. It was a financial failure due to a complete lack of \
		confidence in the product. Now there are millions of these things in landfills across the sector. This is one such example. \
		Looks like a donk-pocket! Tastes like death!"
	icon_state = "flechette-donk"
	base_icon_state = "flechette-donk"
	world_icon_state = "12g-stun"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/donk
	projectile_type = /obj/projectile/bullet/pellet/flechette/donk
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 3, /datum/material/plastic = SMALL_MATERIAL_AMOUNT * 2)
	pellets = 5

/obj/item/ammo_casing/shotgun/ion
	name = "ion shell"
	desc = "An advanced shotgun shell which uses a subspace ansible crystal to produce an effect similar to a standard ion rifle. \
	The unique properties of the crystal split the pulse into a spread of individually weaker bolts."
	icon_state = "12g-ion"
	base_icon_state = "12g-ion"
	world_icon_state = "12g-ion"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/ion
	projectile_type = /obj/projectile/ion/weak
	pellets = 4
	variance = 15
	randomspread = TRUE
	custom_materials = list(/datum/material/glass = SHEET_MATERIAL_AMOUNT * 1.15, /datum/material/iron = HALF_SHEET_MATERIAL_AMOUNT, /datum/material/silver = SMALL_MATERIAL_AMOUNT, /datum/material/gold = SMALL_MATERIAL_AMOUNT, /datum/material/uranium = SMALL_MATERIAL_AMOUNT * 0.6)

/obj/item/ammo_casing/shotgun/scatterlaser
	name = "scatter laser shell"
	desc = "An advanced shotgun shell that uses a micro laser to replicate the effects of a scatter laser weapon in a ballistic package."
	icon_state = "12g-scatter"
	base_icon_state = "12g-scatter"
	world_icon_state = "12g-scatter"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/scatterlaser
	projectile_type = /obj/projectile/beam/scatter
	pellets = 6
	variance = 15
	randomspread = TRUE
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 3, /datum/material/glass = SMALL_MATERIAL_AMOUNT * 2, /datum/material/gold = SMALL_MATERIAL_AMOUNT * 2)

/obj/item/ammo_casing/shotgun/scatterlaser/emp_act(severity)
	. = ..()
	if(isnull(loaded_projectile) || !prob(40/severity))
		return
	name = "malfunctioning laser shell"
	desc = "An advanced shotgun shell that uses a micro laser to replicate the effects of a scatter laser weapon in a ballistic package. The capacitor powering this assembly appears to be smoking."
	projectile_type = /obj/projectile/beam/scatter/pathetic
	loaded_projectile = new projectile_type(src)

/obj/item/ammo_casing/shotgun/techshell
	name = "unloaded technological shell"
	desc = "A high-tech shotgun shell which can be loaded with materials to produce unique effects."
	icon_state = "techshell"
	base_icon_state = "techshell"
	world_icon_state = "techshell"
	world_icon_state_has_empty = FALSE
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/techshell
	projectile_type = null
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 3, /datum/material/glass = SMALL_MATERIAL_AMOUNT * 2)

/obj/item/ammo_casing/shotgun/techshell/Initialize(mapload)
	. = ..()

	var/static/list/slapcraft_recipe_list = list(/datum/crafting_recipe/meteorslug, /datum/crafting_recipe/pulseslug, /datum/crafting_recipe/ionslug)

	AddElement(
		/datum/element/slapcrafting,\
		slapcraft_recipes = slapcraft_recipe_list,\
	)

/obj/item/ammo_casing/shotgun/dart
	name = "shotgun dart"
	desc = "A dart for use in shotguns. Can be injected with up to 15 units of any chemical."
	icon_state = "12g-chem"
	base_icon_state = "12g-chem"
	world_icon_state = "12g-chem"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/dart
	projectile_type = /obj/projectile/bullet/dart
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 3)
	var/reagent_amount = 15

/obj/item/ammo_casing/shotgun/dart/Initialize(mapload)
	. = ..()
	create_reagents(reagent_amount, OPENCONTAINER)

// Can't be collected into an ammo box from the floor, for whatever reason.
/obj/item/ammo_casing/shotgun/dart/collect_into_box(mob/living/user, obj/item/ammo_box/box)
	return FALSE

/obj/item/ammo_casing/shotgun/dart/large
	name = "XL shotgun dart"
	desc = "A dart for use in shotguns. Can be injected with up to 25 units of any chemical."
	reagent_amount = 25
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 5)

/obj/item/ammo_casing/shotgun/dart/bioterror
	name = "bioterror dart"
	desc = "An improved shotgun dart filled with deadly toxins. Can be injected with up to 30 units of any chemical."
	reagent_amount = 30
	custom_materials = list(/datum/material/iron = SMALL_MATERIAL_AMOUNT * 5)

/obj/item/ammo_casing/shotgun/dart/bioterror/Initialize(mapload)
	. = ..()
	reagents.add_reagent(/datum/reagent/consumable/ethanol/neurotoxin, 6)
	reagents.add_reagent(/datum/reagent/toxin/spore, 6)
	reagents.add_reagent(/datum/reagent/toxin/mutetoxin, 6) //;HELP OPS IN MAINT
	reagents.add_reagent(/datum/reagent/toxin/coniine, 6)
	reagents.add_reagent(/datum/reagent/toxin/sodium_thiopental, 6)

/obj/item/ammo_casing/shotgun/breacher
	name = "breaching slug"
	desc = "A 12 gauge anti-material slug. Great for breaching airlocks and windows, quickly and efficiently."
	icon_state = "12g-breacher"
	base_icon_state = "12g-breacher"
	world_icon_state = "12g-breacher"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/breacher
	projectile_type = /obj/projectile/bullet/shotgun_breaching
	custom_materials = list(/datum/material/iron=SHEET_MATERIAL_AMOUNT*2)

// [HORIZON-EDIT] GunRework
// 4 gauge KS-23 shells (Destruidor de Bolas)
/obj/item/ammo_casing/shotgun/bolas
	name =  "Consumidor de Buceta 4 guage slug"
	desc = "A 4 gauge destructive slug designed with the purpose of destroying armored structures at a range. \
		But It can destroy flesh, too."
	icon_state = "4g"
	base_icon_state = "4g"
	world_icon_state = "4g"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/bolas
	projectile_type = /obj/projectile/bullet/shotgun_bolas
	caliber = CALIBER_KS23

/obj/item/ammo_casing/shotgun/bolas/buckshot
	name = "Estuprador-3 4 gauge buckshot"
	desc = "A 4 gauge anti-personnel buckshot shell for the sole purpose of completely fucking obliterating soft tissue from close range."
	icon_state = "4g-buckshot"
	base_icon_state = "4g-buckshot"
	world_icon_state = "4g-buckshot"
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/shotgun/bolas/buckshot
	projectile_type = /obj/projectile/bullet/pellet/shotgun_bolas/buckshot
	caliber = CALIBER_KS23
	pellets = 10
	variance = 10
// [/HORIZON-EDIT]
