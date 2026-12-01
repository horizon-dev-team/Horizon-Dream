/obj/item/gun/ballistic/automatic/hd_gun/smg
	abstract_type = /obj/item/gun/ballistic/automatic/hd_gun/smg

	// Stats
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	suppressed = SUPPRESSED_NONE
	full_auto = TRUE
	w_class = WEIGHT_CLASS_BULKY

	// Icons
	icon_state = "vector"
	base_icon_state = "vector"
	inhand_icon_state = "uzi"
	icon = '_horizon/icons/obj/items/guns/smg.dmi'
	lefthand_file = '_horizon/icons/obj/items/guns/inhands/smg_lefthand.dmi'
	righthand_file = '_horizon/icons/obj/items/guns/inhands/smg_righthand.dmi'

	// Sound
	equip_sound = '_horizon/sound/weapons/guns/weap_away.ogg'
	drop_sound = '_horizon/sound/weapons/guns/drop_lightgun.ogg'

// ppsh
/obj/item/gun/ballistic/automatic/hd_gun/smg/ppsh
	name = "\improper PPS"
	desc = "A Papaschi machine pistol, simple to produce. Takes 32-round magazines. \
		Chambered in 9mm."

	// Stats
	accepted_magazine_type = /obj/item/ammo_box/magazine/ppsh9mm
	weapon_weight = WEAPON_MEDIUM
	force = 10
	fire_delay = 2
	burst_size = 3
	custom_price = 4000

	// Icons
	icon_state = "ppsh"
	base_icon_state = "ppsh"
	icon = '_horizon/icons/obj/items/guns/40x32.dmi'

/obj/item/gun/ballistic/automatic/hd_gun/smg/ppsh/add_attachment_slots()
	..()
	set_attachment_slot(ATTACHMENT_SLOT_MUZZLE, 31, 16)

// hksmg
/obj/item/gun/ballistic/automatic/hd_gun/smg/solitario
	name = "\improper Solitario Inseguro R5 submachine gun"
	desc = "A reliable submachine gun with a high-magazine capacity maufactured by popular civilian arms dealer S&I"

	// Stats
	accepted_magazine_type = /obj/item/ammo_box/magazine/hksmg22lr
	weapon_weight = WEAPON_LIGHT
	bolt_type = BOLT_TYPE_LOCKING
	show_bolt_icon = FALSE
	slot_flags = ITEM_SLOT_BELT
	force = 10
	recoil = 0.2
	fire_delay = 2
	burst_size = 2
	can_suppress = TRUE
	suppressor_x_offset = 9
	custom_price = 10000

	// Icons
	icon_state = "hksmg"
	base_icon_state = "hksmg"
	inhand_icon_state = "hksmg"
	worn_icon_state = "hksmgs"

	// Sound
	rack_sound = '_horizon/sound/weapons/guns/smg/hksmg_rack.ogg'
	lock_back_sound = '_horizon/sound/weapons/guns/smg/hksmg_lockback.ogg'
	bolt_drop_sound = '_horizon/sound/weapons/guns/smg/hksmg_lockin.ogg'
	load_sound = '_horizon/sound/weapons/guns/smg/hksmg_magin.ogg'
	load_empty_sound = '_horizon/sound/weapons/guns/smg/hksmg_magin.ogg'
	eject_empty_sound = '_horizon/sound/weapons/guns/smg/hksmg_magout.ogg'
	eject_sound = '_horizon/sound/weapons/guns/smg/hksmg_magout.ogg'
	safety_off_sound = '_horizon/sound/weapons/guns/rifle/msafety.ogg'
	safety_on_sound = '_horizon/sound/weapons/guns/rifle/msafety.ogg'
	fire_sound = '_horizon/sound/weapons/guns/smg/hksmg.ogg'
	suppressed_sound = '_horizon/sound/weapons/guns/smg/hksmg_silenced.ogg'

	// Animations
	gunshot_animation_information = list(
		"pixel_x" = 15, "pixel_y" = 2, \
		"inactive_when_suppressed" = TRUE, \
	)
	recoil_animation_information = list(
		"recoil_angle_upper" = -10, "recoil_angle_lower" = -20, \
		"recoil_burst_speed" = 0.5, "return_burst_speed" = 0.5, \
	)
	client_recoil_animation_information = list("strength" = 0.1, "duration" = 1)

/obj/item/gun/ballistic/automatic/hd_gun/smg/solitario/add_attachment_slots()
	..()
	set_attachment_slot(ATTACHMENT_SLOT_MUZZLE, 30, 16)

/obj/item/gun/ballistic/automatic/hd_gun/smg/bastardo
	name = "\improper Feio Bastardo R1 submachine gun"
	desc = "A fully-automatic submachine gun issued to ZoomTech officers and military force with an accelerated fire delay, comes with a folding stock, and a threaded barrel for suppression."

	// Stats
	accepted_magazine_type = /obj/item/ammo_box/magazine/bastardo9mm
	weapon_weight = WEAPON_MEDIUM
	force = 10
	recoil = 0.2
	fire_delay = 2
	burst_size = 2
	can_suppress = TRUE
	suppressor_x_offset = 6
	custom_price = 20000

	// Icons
	icon_state = "vityaz"
	base_icon_state = "vityaz"
	inhand_icon_state = "vityaz"
	worn_icon_state = "vityaz"
	icon = '_horizon/icons/obj/items/guns/48x32.dmi'

	// Sound
	load_sound = '_horizon/sound/weapons/guns/smg/hksmg_magin.ogg'
	load_empty_sound = '_horizon/sound/weapons/guns/smg/hksmg_magin.ogg'
	eject_empty_sound = '_horizon/sound/weapons/guns/smg/hksmg_magout.ogg'
	eject_sound = '_horizon/sound/weapons/guns/smg/hksmg_magout.ogg'
	safety_off_sound = '_horizon/sound/weapons/guns/rifle/aksafety2.ogg'
	safety_on_sound = '_horizon/sound/weapons/guns/rifle/aksafety1.ogg'
	rack_sound = '_horizon/sound/weapons/guns/rifle/akrack.ogg'
	suppressed_sound = '_horizon/sound/weapons/guns/smg/vityaz_silenced.ogg'
	fire_sound = '_horizon/sound/weapons/guns/smg/vityaz.ogg'
	burst_select_sound = '_horizon/sound/weapons/guns/rifle/aksafety1.ogg'

	// Animations
	gunshot_animation_information = list(
		"pixel_x" = 15, "pixel_y" = 2, \
		"inactive_when_suppressed" = TRUE, \
	)
	recoil_animation_information = list(
		"recoil_angle_upper" = -10, "recoil_angle_lower" = -20, \
		"recoil_burst_speed" = 0.5, "return_burst_speed" = 0.5, \
	)
	client_recoil_animation_information = list("strength" = 0.15, "duration" = 1)

/obj/item/gun/ballistic/automatic/hd_gun/smg/bastardo/add_attachment_slots()
	..()
	set_attachment_slot(ATTACHMENT_SLOT_MUZZLE, 42, 18)

/obj/item/gun/ballistic/automatic/hd_gun/smg/thump
	name = "\improper Cesno Thump R2 submachine gun"
	desc = "A fully-automatic submachine gun that fires in optional three-round bursts, comes with a threaded barrel, and was engineered as a direct upgrade to the Solitario to .45 ACP."

	// Stats
	accepted_magazine_type = /obj/item/ammo_box/magazine/thump45
	weapon_weight = WEAPON_MEDIUM
	bolt_type = BOLT_TYPE_LOCKING
	show_bolt_icon = FALSE
	force = 10
	recoil = 0.2
	fire_delay = 1.7
	burst_size = 3
	can_suppress = TRUE
	suppressor_x_offset = 6

	// Icons
	icon_state = "ump"
	base_icon_state = "ump"
	inhand_icon_state = "ump"
	worn_icon_state = "ump"
	icon = '_horizon/icons/obj/items/guns/48x32.dmi'

	// Sound
	lock_back_sound = '_horizon/sound/weapons/guns/smg/thump_lockback.ogg'
	bolt_drop_sound = '_horizon/sound/weapons/guns/smg/thump_lockin.ogg'
	rack_sound = '_horizon/sound/weapons/guns/smg/thump_rack.ogg'
	load_sound = '_horizon/sound/weapons/guns/smg/thump_magin.ogg'
	load_empty_sound = '_horizon/sound/weapons/guns/smg/thump_magin.ogg'
	eject_empty_sound = '_horizon/sound/weapons/guns/smg/thump_magout.ogg'
	eject_sound = '_horizon/sound/weapons/guns/smg/thump_magout.ogg'
	safety_off_sound = '_horizon/sound/weapons/guns/rifle/msafety.ogg'
	safety_on_sound = '_horizon/sound/weapons/guns/rifle/msafety.ogg'
	fire_sound = '_horizon/sound/weapons/guns/smg/thump.ogg'
	suppressed_sound = '_horizon/sound/weapons/guns/smg/thump_silenced.ogg'

	// Animations
	client_recoil_animation_information = list("strength" = 0.25, "duration" = 1)

/obj/item/gun/ballistic/automatic/hd_gun/smg/thump/add_attachment_slots()
	..()
	set_attachment_slot(ATTACHMENT_SLOT_MUZZLE, 43, 16)

/// Adds a seclite (flashlight) attachment point to this SMG.
/obj/item/gun/ballistic/automatic/hd_gun/smg/thump/add_seclight_point()
	AddComponent(/datum/component/seclite_attachable, \
		light_overlay_icon = 'icons/obj/weapons/guns/flashlights.dmi', \
		light_overlay = "flight", \
		overlay_x = 30, \
		overlay_y = 14)

// SUPPRESSED HK SMG
/obj/item/gun/ballistic/automatic/hd_gun/smg/solitario/suppressed
	name = "Solitario-SD Inseguro R7 \"Saber\" submachine gun"
	desc = "An integrally suppressed version of the Solitario, changed post-factory to be chambered in .380, however. This has made the drum mags incompatible."

	// Stats
	weapon_weight = WEAPON_MEDIUM
	fire_delay = 1.4
	burst_size = 3
	accepted_magazine_type = /obj/item/ammo_box/magazine/hksmg380
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	empty_icon_state = FALSE
	can_suppress = TRUE
	can_unsuppress = FALSE
	w_class = WEIGHT_CLASS_SMALL
	default_attachments = list(/obj/item/attachment/silencer/special/integrated)

	// Icons
	icon_state = "hksmg"
	base_icon_state = "hksmgs"
	inhand_icon_state = "hksmgs"
	worn_icon_state = "hksmgs"

	// Sound
	fire_sound = '_horizon/sound/weapons/guns/smg/hksmg380_silenced.ogg'
	suppressed_sound = '_horizon/sound/weapons/guns/smg/hksmg380_silenced.ogg'

	// Animations
	client_recoil_animation_information = list("strength" = 0.15, "duration" = 1)

/obj/item/gun/ballistic/automatic/hd_gun/smg/solitario/suppressed/add_attachment_slots()
	..()
	set_attachment_slot(ATTACHMENT_SLOT_MUZZLE, 46, 16)

/obj/item/gun/ballistic/automatic/hd_gun/smg/solitario/suppressed/no_mag
	spawnwithmagazine = FALSE

/obj/item/gun/ballistic/automatic/hd_gun/smg/bolsa
	name = "\improper Bolsa R6 submachine gun"
	desc = "An antique, compact submachine gun that is prohibited to civillians in many stations. Discontinued, but it still has It's strengths, that being the extendable stock and the size."

	// Stats
	accepted_magazine_type = /obj/item/ammo_box/magazine/uzi9mm
	foldable = TRUE
	folded = TRUE
	w_class = WEIGHT_CLASS_NORMAL
	weapon_weight = WEAPON_MEDIUM
	bolt_type = BOLT_TYPE_OPEN
	slot_flags = ITEM_SLOT_BELT
	carry_weight = 2.2 KILOGRAMS
	force = 10
	recoil = 0.2
	fire_delay = 2
	burst_size = 2
	can_suppress = TRUE
	suppressor_x_offset = 2
	custom_price = 20000

	// Icons
	icon_state = "uzi"
	base_icon_state = "uzi"
	inhand_icon_state = "uzi"
	worn_icon_state = "uzi"
	icon = '_horizon/icons/obj/items/guns/48x32.dmi'

	// Sound
	load_sound = '_horizon/sound/weapons/guns/smg/bolsa_magin.ogg'
	load_empty_sound = '_horizon/sound/weapons/guns/smg/bolsa_magin.ogg'
	eject_empty_sound = '_horizon/sound/weapons/guns/smg/bolsa_magout.ogg'
	eject_sound = '_horizon/sound/weapons/guns/smg/bolsa_magout.ogg'
	rack_sound = '_horizon/sound/weapons/guns/smg/bolsa_rack.ogg'
	suppressed_sound = '_horizon/sound/weapons/guns/smg/bolsa_silenced.ogg'
	fire_sound = '_horizon/sound/weapons/guns/smg/bolsa.ogg'
	lock_back_sound = '_horizon/sound/weapons/guns/smg/bolsa_lockback.ogg'
	bolt_drop_sound = '_horizon/sound/weapons/guns/smg/bolsa_lockin.ogg'
	burst_select_sound = '_horizon/sound/weapons/guns/smg/bolsa_safety.ogg'
	safety_off_sound = '_horizon/sound/weapons/guns/smg/bolsa_safety.ogg'
	safety_on_sound = '_horizon/sound/weapons/guns/smg/bolsa_safety.ogg'

	// Animations
	gunshot_animation_information = list(
		"pixel_x" = 21, "pixel_y" = 5, \
		"inactive_when_suppressed" = TRUE, \
	)
	recoil_animation_information = list(
		"recoil_angle_upper" = -10, "recoil_angle_lower" = -20, \
		"recoil_burst_speed" = 0.5, "return_burst_speed" = 0.5, \
	)
	client_recoil_animation_information = list("strength" = 0.2, "duration" = 1)

/obj/item/gun/ballistic/automatic/hd_gun/smg/bolsa/add_attachment_slots()
	..()
	set_attachment_slot(ATTACHMENT_SLOT_MUZZLE, 41, 18)
