// break-action cylinders with hammers.
/obj/item/gun/ballistic/revolver/hd_gun
	// Stats
	uncocked_icon_state = TRUE
	cylinder_shows_open = TRUE
	cylinder_shows_ammo_count = TRUE
	bolt_type = BOLT_TYPE_BREAK_ACTION
	bolt_wording = "hammer"
	cylinder_wording = "cylinder"
	safety_flags = NONE
	semi_auto = TRUE
	initial_caliber = CALIBER_357
	alternative_caliber = CALIBER_38
	alternative_ammo_misfires = FALSE
	w_class = WEIGHT_CLASS_NORMAL
	carry_weight = 1.5 KILOGRAMS

	// Icons
	icon_state = "revolver"
	base_icon_state = "revolver"
	icon = '_horizon/icons/obj/items/guns/revolver.dmi'

	// Sound
	lock_back_sound = '_horizon/sound/weapons/guns/revolver/cylinder_in.ogg'
	bolt_drop_sound = '_horizon/sound/weapons/guns/revolver/cylinder_out.ogg'
	load_sound = '_horizon/sound/weapons/guns/revolver/load_bullet.ogg'
	eject_sound = '_horizon/sound/weapons/guns/revolver/revolver_eject.ogg'
	drop_sound = '_horizon/sound/weapons/guns/drop_lightgun.ogg'
	rack_sound = '_horizon/sound/weapons/guns/revolver/hammer.ogg'
	fire_sound = '_horizon/sound/weapons/guns/revolver/revolver_fire.ogg'
	alternative_fire_sound = '_horizon/sound/weapons/guns/revolver/revolver_fire.ogg'
	equip_sound = '_horizon/sound/weapons/guns/pistol/pistol_holster.ogg'
	pickup_sound = '_horizon/sound/weapons/guns/pistol/pistol_draw.ogg'
	dry_fire_sound = '_horizon/sound/weapons/guns/revolver/empty_revolver.ogg'

	// Animations
	gunshot_animation_information = list(
		"pixel_x" = 12, \
		"pixel_y" = 5, \
	)
	recoil_animation_information = list(
		"recoil_angle_upper" = -15, \
		"recoil_angle_lower" = -30, \
	)
	client_recoil_animation_information = list(
		"strength" = 0.5,
		"duration" = 2.5,
	)

// CATTLE REVOLVER
/obj/item/gun/ballistic/revolver/hd_gun/gado
	name = "\improper Revolver de Gado"
	desc = "An efficient revolver with multiple new systems in-place, if the hammer wasn't enough, there's now a safety exclusively for people who put the gun in their holster way too fast and shoot their own damn leg. \
			It has a unique system for the hammer and cylinder. It's used for slaughtering cattle."

	// Stats
	uncocked_icon_state = FALSE
	safety_flags = GUN_SAFETY_HAS_SAFETY | GUN_SAFETY_ENABLED | GUN_SAFETY_OVERLAY_ENABLED | GUN_SAFETY_OVERLAY_DISABLED
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/cylinder/gado
	carry_weight = 2 KILOGRAMS

	// Icons
	icon_state = "bladerunner"
	base_icon_state = "bladerunner"

	// Sound
	fire_sound = '_horizon/sound/weapons/guns/revolver/gado.ogg'
	safety_on_sound = '_horizon/sound/weapons/guns/revolver/gado_safetyon.ogg'
	safety_off_sound = '_horizon/sound/weapons/guns/revolver/gado_safetyoff.ogg'
	lock_back_sound = '_horizon/sound/weapons/guns/revolver/gado_in.ogg'
	bolt_drop_sound = '_horizon/sound/weapons/guns/revolver/gado_out.ogg'
	rack_sound = '_horizon/sound/weapons/guns/revolver/gado_hammer.ogg'

	// Animations
	gunshot_animation_information = list(
		"pixel_x" = 13, \
		"pixel_y" = 3, \
	)
	recoil_animation_information = list(
		"recoil_angle_upper" = -15,
		"recoil_angle_lower" = -30, \
	)
	client_recoil_animation_information = list(
		"strength" = 0.5,
		"duration" = 2.5,
	)

// NAMBU REVOLVER
/obj/item/gun/ballistic/revolver/hd_gun/nova
	name = "\improper Nova Seguranca M62 revolver"
	desc = "A stained, antique revolver with an unknown insignia on the side."

	// Stats
	semi_auto = FALSE
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/cylinder/nova
	can_modify_ammo = TRUE
	initial_caliber = CALIBER_38
	carry_weight = 1.5 KILOGRAMS

	// Icons
	icon_state = "newnambu"
	base_icon_state = "newnambu"
	inhand_icon_state = "newnambu"
	lefthand_file = '_horizon/icons/obj/items/guns/inhands/pistol_lefthand.dmi'
	righthand_file = '_horizon/icons/obj/items/guns/inhands/pistol_righthand.dmi'

	// Sound
	fire_sound = '_horizon/sound/weapons/guns/revolver/nova.ogg'
	alternative_fire_sound = '_horizon/sound/weapons/guns/revolver/nova_alt.ogg'

	// Animations
	gunshot_animation_information = list(
		"pixel_x" = 13, \
		"pixel_y" = 3, \
	)
	recoil_animation_information = list(
		"recoil_angle_upper" = -10, \
		"recoil_angle_lower" = -25, \
	)

// Poppy
/obj/item/gun/ballistic/revolver/hd_gun/poppy
	name = "\improper .500 Poppy Revolver"
	desc = "A revolver used in a notorius game of random deathmatch."

	// Stats
	semi_auto = FALSE
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/cylinder/rhino
	carry_weight = 3 KILOGRAMS

	// Icons
	icon_state = "500"
	base_icon_state = "500"
	inhand_icon_state = "poppy"
	lefthand_file = '_horizon/icons/obj/items/guns/inhands/pistol_lefthand.dmi'
	righthand_file = '_horizon/icons/obj/items/guns/inhands/pistol_righthand.dmi'

	// Sound
	fire_sound = '_horizon/sound/weapons/guns/revolver/bigboy.ogg'
	alternative_fire_sound = '_horizon/sound/weapons/guns/revolver/bigboy.ogg'
	lock_back_sound = '_horizon/sound/weapons/guns/revolver/bigboy_in.ogg'
	bolt_drop_sound = '_horizon/sound/weapons/guns/revolver/bigboy_out.ogg'
	rack_sound = '_horizon/sound/weapons/guns/revolver/bigboy_hammer.ogg'

	// Animations
	gunshot_animation_information = list(
		"pixel_x" = 13, \
		"pixel_y" = 3, \
	)
	recoil_animation_information = list(
		"recoil_angle_upper" = -25, \
		"recoil_angle_lower" = -30, \
	)
	client_recoil_animation_information = list(
		"strength" = 0.8,
		"duration" = 3,
	)

// CHIAPPA RHINO
/obj/item/gun/ballistic/revolver/hd_gun/rhino
	name = "\improper Chappa Rhyno"
	desc = "A large, powerful .357 revolver with a very blocky design."

	// Stats
	semi_auto = FALSE
	spawn_magazine_type = /obj/item/ammo_box/magazine/internal/cylinder/poppy
	carry_weight = 3 KILOGRAMS

	// Icons
	icon_state = "rhino"
	base_icon_state = "rhino"

	// Sound
	lock_back_sound = '_horizon/sound/weapons/guns/revolver/bigboy_in.ogg'
	bolt_drop_sound = '_horizon/sound/weapons/guns/revolver/bigboy_out.ogg'
	rack_sound = '_horizon/sound/weapons/guns/revolver/bigboy_hammer.ogg'
	fire_sound = '_horizon/sound/weapons/guns/revolver/bigboy.ogg'

	// Animations
	gunshot_animation_information = list("pixel_x" = 13, \
										"pixel_y" = 3)
	recoil_animation_information = list("recoil_angle_upper" = -25,
										"recoil_angle_lower" = -50)
