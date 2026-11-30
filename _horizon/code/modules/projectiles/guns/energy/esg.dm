/obj/item/gun/energy/hd_gun/esg
	name = "ESG"
	desc = "A handheld, industrial device meant to melt glue at low-voltages. It has been powered wirelessly by the hatred and blatent racism of a certain egyption indevidual with terroristic intentions."

	// Stats
	slot_flags = ITEM_SLOT_BELT
	weapon_weight = WEAPON_LIGHT
	wielded_inhand_state = TRUE
	empty_icon_state = FALSE
	cell_type = /obj/item/stock_parts/power_store/cell/weapon
	accepted_cell_type = /obj/item/stock_parts/power_store/cell/weapon
	charge_delay = 15
	ammo_type = list(/obj/item/ammo_casing/energy/esg)
	custom_materials = list(
		/datum/material/uranium=10000, \
		/datum/material/titanium=75000, \
		/datum/material/glass=5000)
	modifystate = FALSE
	automatic_charge_overlays = TRUE
	shaded_charge = TRUE
	charge_sections = 4
	single_shot_type_overlay = FALSE
	display_empty = TRUE
	can_select = FALSE
	fire_delay = 2 SECONDS
	force = 17
	carry_weight = 5 KILOGRAMS
	w_class = WEIGHT_CLASS_NORMAL
	selfcharge = TRUE
	custom_price = 100000
	attachment_slots = list(ATTACHMENT_SLOT_MUZZLE = 1, ATTACHMENT_SLOT_RAIL = 1)

	// Icons
	icon = '_horizon/icons/obj/items/guns/energy.dmi'
	lefthand_file = '_horizon/icons/obj/items/guns/inhands/energy_lefthand.dmi'
	righthand_file = '_horizon/icons/obj/items/guns/inhands/energy_righthand.dmi'
	inhand_icon_state = "ESG"
	icon_state = "ESG"
	base_icon_state = "ESG"

	// Sound
	equip_sound = '_horizon/sound/weapons/guns/pistol/pistol_holster.ogg'
	pickup_sound = '_horizon/sound/weapons/guns/pistol/pistol_draw.ogg'
	fire_sound = '_horizon/sound/weapons/guns/energy/esg.ogg'
	safety_off_sound = '_horizon/sound/weapons/guns/energy/siren_safetyoff.ogg'
	safety_on_sound = '_horizon/sound/weapons/guns/energy/siren_safetyon.ogg'
	drop_sound = '_horizon/sound/weapons/guns/drop_lightgun.ogg'
	dry_fire_sound = '_horizon/sound/weapons/guns/energy/esg_alarm.ogg'
	vary_fire_sound = FALSE

	// Animations
	gunshot_animation_information = list(
		"pixel_x" = 16, \
		"pixel_y" = 0,
		)
	recoil_animation_information = list(
		"recoil_angle_upper" = -15, \
		"recoil_angle_lower" = -30
		)

/obj/item/gun/energy/hd_gun/esg/update_overlays()
	display_empty = !cell
	. = ..()
	if(!display_empty)
		. += emissive_appearance(icon, "esg-emissive", src, alpha = src.alpha)

/obj/item/gun/energy/hd_gun/esg/Initialize(mapload)
	. = ..()
	update_icon(UPDATE_OVERLAYS)

/obj/item/gun/energy/hd_gun/esg/worn_overlays(mutable_appearance/standing, isinhands, icon_file)
	. = ..()
	if(!isinhands)
		return
	var/emissive_state = HAS_TRAIT(src, TRAIT_WIELDED) ? "ESG_wielded" : "ESG"
	if(!display_empty)
		. += emissive_appearance(icon_file, "[emissive_state]-emissive", src, alpha = src.alpha)
	else
		. += mutable_appearance(icon_file, "[emissive_state]_empty")
