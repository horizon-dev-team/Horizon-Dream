/obj/item/gun/ballistic/automatic/hd_gun/railgun
	name = "\improper \"Lance\" railgun"
	desc = "A heavy rail accelerator that throws ferromagnetic rods at ruinous speed. Every shot drains its power cell, so it holds three rods' worth of charge at most. Alt-click to take the cell out."

	// Stats
	accepted_magazine_type = /obj/item/ammo_box/magazine/ferromagnetic_lance
	spawn_magazine_type = /obj/item/ammo_box/magazine/ferromagnetic_lance/loaded
	bolt_type = BOLT_TYPE_STANDARD
	show_bolt_icon = FALSE
	cartridge_wording = "lance"
	empty_alarm = TRUE
	burst_size = 1
	burst_fire_selection = FALSE
	actions_types = list()
	can_suppress = FALSE
	mag_display = FALSE
	empty_indicator = FALSE
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_HEAVY
	wielded_inhand_state = TRUE
	spread_unwielded = 12
	fire_delay = 3 SECONDS
	carry_weight = 5 KILOGRAMS
	attachment_slots = null
	safety_flags = NONE

	// Icons
	icon_state = "railgun"
	base_icon_state = "railgun"
	//inhand_icon_state = "railgun"
	//worn_icon_state = "railgun"
	icon = '_horizon/icons/obj/items/guns/48x32.dmi'
	lefthand_file = '_horizon/icons/obj/items/guns/inhands/rifle_lefthand.dmi'
	righthand_file = '_horizon/icons/obj/items/guns/inhands/rifle_righthand.dmi'
	worn_icon = '_horizon/icons/obj/items/guns/worn/back.dmi'

	// Sound
	fire_sound = '_horizon/sound/weapons/guns/energy/railgun.ogg'
	vary_fire_sound = FALSE
	equip_sound = '_horizon/sound/weapons/guns/weap_away.ogg'
	drop_sound = '_horizon/sound/weapons/guns/drop_heavygun.ogg'

	// Animations
	recoil_animation_information = list(
		"recoil_angle_upper" = -15, \
		"recoil_angle_lower" = -25
		)
	client_recoil_animation_information = list("strength" = 5.5, "duration" = 15)

	// Variables
	var/cell_type = /obj/item/stock_parts/power_store/cell/weapon
	var/accepted_cell_type = /obj/item/stock_parts/power_store/cell/weapon
	var/obj/item/stock_parts/power_store/cell/cell

/obj/item/gun/ballistic/automatic/hd_gun/railgun/Initialize(mapload)
	if(ispath(cell_type))
		cell = new cell_type(src)
	. = ..()

/obj/item/gun/ballistic/automatic/hd_gun/railgun/Exited(atom/movable/gone, direction)
	. = ..()
	if(gone == cell)
		cell = null
		if(!QDELETED(src))
			update_appearance()

/obj/item/gun/ballistic/automatic/hd_gun/railgun/get_cell(atom/movable/interface, mob/user)
	return cell

/obj/item/gun/ballistic/automatic/hd_gun/railgun/update_overlays()
	. = ..()
	if(magazine)
		. += "[base_icon_state]_mag[magazine.ammo_count() ? "-on" : "_off"]"
	if(cell)
		. += "[base_icon_state]_c[CEILING(clamp(cell.charge / cell.maxcharge, 0, 1) * 4, 1)]"

/obj/item/gun/ballistic/automatic/hd_gun/railgun/postfire_empty_checks(last_shot_succeeded)
	. = ..()
	if(!last_shot_succeeded || !(chambered || get_ammo()))
		return
	var/obj/item/ammo_casing/ferromagnetic_lance/rod_type = /obj/item/ammo_casing/ferromagnetic_lance
	if(!cell || cell.charge < initial(rod_type.energy_cost))
		playsound(src, empty_alarm_sound, empty_alarm_volume, empty_alarm_vary)

/// A chime when the fire delay is over and the next click can shoot.
/obj/item/gun/ballistic/automatic/hd_gun/railgun/reset_fire_cd()
	. = ..()
	if(can_shoot())
		playsound(src, '_horizon/sound/weapons/guns/rifle/railgun_charge.ogg', 40, FALSE)

/obj/item/gun/ballistic/automatic/hd_gun/railgun/get_extra_tooltip(mob/user)
	. = ..()
	if(cell)
		. += "<br><tr><td><b>Charge:</b></td><td>[icon2html(DAMAGE_ICON_SET, user, "ammo_charge")][CEILING(cell.percent(), 1)]%</td></tr>"
	else
		. += "<br><tr><td><b>Charge:</b></td><td>[span_warning("No power cell")]</td></tr>"

/obj/item/gun/ballistic/automatic/hd_gun/railgun/examine(mob/user)
	. = ..()
	if(!cell)
		. += span_warning("No cell.")
		return

/// A rod is only accelerated when the cell holds enough charge for it.
/obj/item/gun/ballistic/automatic/hd_gun/railgun/can_shoot()
	. = ..()
	if(!.)
		return FALSE
	var/obj/item/ammo_casing/ferromagnetic_lance/rod = chambered
	if(!istype(rod) || !cell)
		return FALSE
	return cell.charge >= rod.energy_cost

/obj/item/gun/ballistic/automatic/hd_gun/railgun/shoot_with_empty_chamber(mob/living/user as mob|obj)
	if(chambered?.loaded_projectile && !cell)
		balloon_alert(user, "no cell!")
	else if(chambered?.loaded_projectile)
		balloon_alert(user, "cell is drained!")
	return ..()

/obj/item/gun/ballistic/automatic/hd_gun/railgun/before_firing(atom/target, mob/user)
	var/obj/item/ammo_casing/ferromagnetic_lance/rod = chambered
	if(istype(rod))
		cell.use(rod.energy_cost)
	return ..()

/// Swaps a cell in by hand, an inserted cell is ejected first.
/obj/item/gun/ballistic/automatic/hd_gun/railgun/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	. = ..()
	if(. || !accepted_cell_type || !istype(tool, accepted_cell_type))
		return .
	if(cell)
		eject_cell(user, FALSE)
	if(!user.transferItemToLoc(tool, src))
		balloon_alert(user, "stuck to your hand!")
		return ITEM_INTERACT_FAILURE
	cell = tool
	playsound(src, 'sound/items/weapons/gun/general/magazine_insert_full.ogg', 40, TRUE)
	balloon_alert(user, "cell loaded")
	update_appearance()
	return ITEM_INTERACT_SUCCESS

/obj/item/gun/ballistic/automatic/hd_gun/railgun/proc/eject_cell(mob/user, display_message = TRUE)
	if(!cell)
		return FALSE
	var/obj/item/stock_parts/power_store/cell/old_cell = cell
	playsound(src, 'sound/items/weapons/gun/general/magazine_remove_full.ogg', 40, TRUE)
	var/datum/component/two_handed/two_handed_component = GetComponent(/datum/component/two_handed)
	if(two_handed_component?.wielded)
		two_handed_component.unwield(user)
	user.put_in_hands(old_cell)
	if(display_message)
		balloon_alert(user, "cell unloaded")
	return TRUE

/// Alt-click takes the cell out (an empty hand on the gun takes the magazine out).
/obj/item/gun/ballistic/automatic/hd_gun/railgun/click_alt(mob/user)
	. = ..()
	if(. || !accepted_cell_type || !cell || !user.is_holding(src))
		return .
	eject_cell(user)
	return CLICK_ACTION_SUCCESS

/// There is no bolt to rack, a freshly inserted magazine feeds a rod straight away.
/obj/item/gun/ballistic/automatic/hd_gun/railgun/insert_magazine(mob/user, obj/item/ammo_box/magazine/AM, display_message = TRUE)
	. = ..()
	if(. && !chambered)
		chamber_round()
