/obj/item/ammo_casing/ferromagnetic_lance
	name = "ferromagnetic lance"
	desc = "A heavy and incredibly dense alloy rod. Useless without a railgun to accelerate it."
	icon = '_horizon/icons/obj/items/ammo/casings.dmi'
	icon_state = "lance"
	base_icon_state = "lance"
	world_icon_state = "lance"
	caliber = CALIBER_FERRO_LANCE
	stack_type = /obj/item/ammo_box/magazine/ammo_stack/ferromagnetic_lance
	projectile_type = /obj/projectile/bullet/ferromagnetic_lance
	custom_materials = list(/datum/material/iron = SHEET_MATERIAL_AMOUNT, /datum/material/titanium = HALF_SHEET_MATERIAL_AMOUNT)
	/// How much charge the railgun cell spends to accelerate this rod.
	var/energy_cost = 2000

/obj/item/ammo_casing/ferromagnetic_lance/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/caseless, FALSE)

/obj/item/ammo_casing/ferromagnetic_lance/update_icon_state()
	. = ..()
	icon_state = base_icon_state

/obj/projectile/bullet/ferromagnetic_lance
	name = "ferromagnetic lance"
	//icon = '_horizon/icons/obj/items/ammo/ferromagnetic.dmi'
	icon_state = "gauss"
	damage = 70
	armour_penetration = 60
	knockdown = 2 SECONDS
	speed = 4

/obj/projectile/bullet/ferromagnetic_lance/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	if(!ismovable(target) || !isliving(target) || blocked >= 100)
		return
	var/atom/movable/victim = target
	victim.throw_at(get_edge_target_turf(victim, dir), 4, 2)

/// Empty by default, /loaded is the full one.
/obj/item/ammo_box/magazine/ferromagnetic_lance
	name = "ferromagnetic lance magazine"
	desc = "A magazine for the railgun. Holds five ferromagnetic lances."
	icon = '_horizon/icons/obj/items/ammo/rifle.dmi'
	icon_state = "railgun"
	base_icon_state = "railgun"
	ammo_type = /obj/item/ammo_casing/ferromagnetic_lance
	caliber = CALIBER_FERRO_LANCE
	max_ammo = 5
	start_empty = TRUE
	multiple_sprites = AMMO_BOX_FULL_EMPTY
	multiple_sprite_use_base = TRUE
	drop_sound = '_horizon/sound/weapons/plastic_drop.ogg'
	pickup_sound = '_horizon/sound/weapons/plastic_pickup.ogg'

/obj/item/ammo_box/magazine/ferromagnetic_lance/loaded
	start_empty = FALSE
