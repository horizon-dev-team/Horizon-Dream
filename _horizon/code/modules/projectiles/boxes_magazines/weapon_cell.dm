/obj/item/stock_parts/power_store/cell/weapon
	name = "energy weapon cell"
	desc = "Магазин к энергооружию."
	icon = '_horizon/icons/obj/items/ammo/weapon_cells.dmi'
	icon_state = "egun_accumulator"
	slot_flags = ITEM_SLOT_BELT
	//pickup_sound = 'sound/items/handling/pickup/ammobox_pickup.ogg'
	//drop_sound = 'sound/items/handling/drop/ammobox_drop.ogg'
	// our own charge overlay below replaces the stock cell one
	charge_light_type = null
	/// Prefix of the charge overlay states in the icon file.
	var/overlay_prefix = "egun"

/obj/item/stock_parts/power_store/cell/weapon/update_overlays()
	. = ..()
	var/charge_percent = round(percent())
	switch(charge_percent)
		if(76 to 100)
			. += "[overlay_prefix]_overlay_full"
		if(51 to 75)
			. += "[overlay_prefix]_overlay_half"
		if(26 to 50)
			. += "[overlay_prefix]_overlay_half2"
		if(1 to 25)
			. += "[overlay_prefix]_overlay_low"
		else
			. += "[overlay_prefix]_overlay_empty"
