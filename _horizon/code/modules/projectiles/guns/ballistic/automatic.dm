/obj/item/gun/ballistic/automatic/hd_gun
	abstract_type = /obj/item/gun/ballistic/automatic/hd_gun

	// Icons
	icon_state = "generic"
	base_icon_state = "generic"
	inhand_icon_state = "generic"
	worn_icon_state = "generic"
	icon = '_horizon/icons/obj/items/guns/48x32.dmi'
	lefthand_file = '_horizon/icons/obj/items/guns/inhands/rifle_lefthand.dmi'
	righthand_file = '_horizon/icons/obj/items/guns/inhands/rifle_righthand.dmi'
	worn_icon = '_horizon/icons/obj/items/guns/worn/back.dmi'

	// Sound
	pickup_sound = '_horizon/sound/weapons/guns/generic_draw.ogg'
	dry_fire_sound = '_horizon/sound/weapons/guns/empty.ogg'
	carry_weight = 2.5 KILOGRAMS
	client_recoil_animation_information = list("strength" = 0.35, "duration" = 2)

/obj/item/gun/ballistic/automatic/hd_gun/rifle
	abstract_type = /obj/item/gun/ballistic/automatic/hd_gun/rifle

	// Stats
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	rack_sound_vary = FALSE
	suppressed = SUPPRESSED_NONE
	load_sound_vary = FALSE
	eject_sound_vary = FALSE
	mag_display = TRUE
	mag_display_ammo = FALSE
	empty_indicator = FALSE
	empty_icon_state = TRUE
	wielded_inhand_state = TRUE
	weapon_weight = WEAPON_HEAVY
	spread_unwielded = 12
	inhand_x_dimension = 32
	inhand_y_dimension = 32
	w_class = WEIGHT_CLASS_BULKY

	// Sound
	equip_sound = '_horizon/sound/weapons/guns/rifle_holster.ogg'
	drop_sound = '_horizon/sound/weapons/guns/drop_mediumgun.ogg'
	load_sound = '_horizon/sound/weapons/guns/rifle/mmagin.ogg'
	load_empty_sound = '_horizon/sound/weapons/guns/rifle/mmagin.ogg'
	eject_sound = '_horizon/sound/weapons/guns/rifle/mmagout.ogg'
	eject_empty_sound = '_horizon/sound/weapons/guns/rifle/mmagout.ogg'
	safety_off_sound = '_horizon/sound/weapons/guns/rifle/msafety.ogg'
	safety_on_sound = '_horizon/sound/weapons/guns/rifle/msafety.ogg'
	rack_sound = '_horizon/sound/weapons/guns/rifle/mrack.ogg'

	// Animations
	recoil_animation_information = list(
		"recoil_angle_upper" = -10, \
		"recoil_angle_lower" = -20, \
	)

/obj/item/gun/ballistic/automatic/hd_gun/rifle/assault_545
	name = "\improper Abyss Armaments Due Diligence"
	desc = "The double D as it's sometimes caused. Produced before the great war, but very resiliant. \
		The muzzle brake seems to be compatable with noise suppressors! So good."

	// Stats
	accepted_magazine_type = /obj/item/ammo_box/magazine/a545
	force = 16
	fire_delay = 2
	burst_size = 2
	can_suppress = TRUE
	full_auto = TRUE
	foldable = TRUE
	folded = FALSE
	suppressor_x_offset = 10
	custom_price = 30000

	// Icons
	icon_state = "nikonov"
	base_icon_state = "nikonov"
	inhand_icon_state = "nikonov"
	worn_icon_state = "nikonov"

	// Sound
	fire_sound = '_horizon/sound/weapons/guns/rifle/ak.ogg'
	suppressed_sound = '_horizon/sound/weapons/guns/rifle/ak_silenced.ogg'
	load_sound = '_horizon/sound/weapons/guns/rifle/akmagin.ogg'
	load_empty_sound = '_horizon/sound/weapons/guns/rifle/akmagin.ogg'
	eject_sound = '_horizon/sound/weapons/guns/rifle/akmagout.ogg'
	eject_empty_sound = '_horizon/sound/weapons/guns/rifle/akmagout.ogg'
	safety_off_sound = '_horizon/sound/weapons/guns/rifle/aksafety2.ogg'
	safety_on_sound = '_horizon/sound/weapons/guns/rifle/aksafety1.ogg'
	rack_sound = '_horizon/sound/weapons/guns/rifle/akrack.ogg'
	burst_select_sound = '_horizon/sound/weapons/guns/rifle/aksafety1.ogg'
	fold_open_sound = '_horizon/sound/weapons/guns/rifle/ak_stock_open.ogg'
	fold_close_sound = '_horizon/sound/weapons/guns/rifle/ak_stock_close.ogg'

	// Animations
	gunshot_animation_information = list("pixel_x" = 32, "pixel_y" = 3, "inactive_when_suppressed" = TRUE)
	client_recoil_animation_information = list("strength" = 0.2, "duration" = 1)

/obj/item/gun/ballistic/automatic/hd_gun/rifle/assault_545/abyss/add_attachment_slots()
	..()
	set_attachment_slot(ATTACHMENT_SLOT_MUZZLE, 47, 16)

/obj/item/gun/ballistic/automatic/hd_gun/rifle/assault_545/ak
	name = "\improper Eclipse 545"
	desc = "Often found on... less than scrupulous PMC groups."

	// Icons
	icon_state = "ak"
	base_icon_state = "ak"
	inhand_icon_state = "ak"
	worn_icon_state = "inverno"

/obj/item/gun/ballistic/automatic/hd_gun/rifle/assault_545/ak/add_attachment_slots()
	..()
	set_attachment_slot(ATTACHMENT_SLOT_MUZZLE, 44, 18)

/obj/item/gun/ballistic/automatic/hd_gun/rifle/assault_545/m545
	name = "\improper Peacekeeper 545"
	desc = "Named nicknamed for the type of PMC armies that are generally found carrying them."

	// Icons
	icon_state = "m4"
	base_icon_state = "m4"
	inhand_icon_state = "m4"
	worn_icon_state = "inverno"

	// Sound
	fire_sound = '_horizon/sound/weapons/guns/rifle/g3.ogg'
	load_sound = '_horizon/sound/weapons/guns/rifle/mmagin.ogg'
	load_empty_sound = '_horizon/sound/weapons/guns/rifle/mmagin.ogg'
	eject_sound = '_horizon/sound/weapons/guns/rifle/mmagout.ogg'
	eject_empty_sound = '_horizon/sound/weapons/guns/rifle/mmagout.ogg'
	safety_off_sound = '_horizon/sound/weapons/guns/rifle/msafety.ogg'
	safety_on_sound = '_horizon/sound/weapons/guns/rifle/msafety.ogg'
	rack_sound = '_horizon/sound/weapons/guns/rifle/mrack.ogg'

/obj/item/gun/ballistic/automatic/hd_gun/rifle/assault_545/m545/add_attachment_slots()
	..()
	set_attachment_slot(ATTACHMENT_SLOT_MUZZLE, 43, 15)

/obj/item/gun/ballistic/automatic/hd_gun/rifle/winter
	name = "\improper Inverno Genocídio NK-49 Assault Rifle"
	desc = "Inverno Genocídio, 'Winter Genocide' Assault Rifle firing in 5.56. Used by Ordin- Ordinat... ORDINATORS KILL THIS BASTARD!"

	// Stats
	accepted_magazine_type = /obj/item/ammo_box/magazine/a556winter
	force = 14
	fire_delay = 1.85
	burst_size = 3
	bolt_type = BOLT_TYPE_LOCKING
	suppressed = SUPPRESSED_QUIET
	can_unsuppress = FALSE
	can_muzzle_flash = FALSE
	empty_icon_state = FALSE
	carry_weight = 3 KILOGRAMS
	custom_price = 45000

	// Icons
	icon_state = "inverno"
	base_icon_state = "inverno"
	inhand_icon_state = "inverno"
	worn_icon_state = "inverno"

	// Sound
	fire_sound = '_horizon/sound/weapons/guns/rifle/niggakiller.ogg'
	suppressed_sound = '_horizon/sound/weapons/guns/rifle/niggakiller_silenced.ogg'
	lock_back_sound = '_horizon/sound/weapons/guns/rifle/mlockback.ogg'
	bolt_drop_sound = '_horizon/sound/weapons/guns/rifle/mlockin.ogg'

	// Animations
	recoil_animation_information = list("recoil_angle_upper" = -15, "recoil_angle_lower" = -25)
	client_recoil_animation_information = list("strength" = 0.2, "duration" = 1)

/obj/item/gun/ballistic/automatic/hd_gun/rifle/winter/add_attachment_slots()
	..()
	set_attachment_slot(ATTACHMENT_SLOT_MUZZLE, 43, 16)

/obj/item/gun/ballistic/automatic/hd_gun/rifle/g11
	name = "\improper Kh11 4.92x34mm Assault Rifle"
	desc = "An almost sci-fi designed rifle with a complex mechanism on the inside. \
	It was rumored in the past that the HRE was making a rifle that could be shot without casings being left behind, this chunky firearm is their sucess story."

	// Stats
	accepted_magazine_type = /obj/item/ammo_box/magazine/a49234g11
	force = 12
	fire_delay = 0.7
	burst_size = 3
	can_suppress = FALSE
	custom_price = 20000

	// Icons
	icon_state = "g11"
	base_icon_state = "g11"
	inhand_icon_state = "g11"
	icon = '_horizon/icons/obj/items/guns/40x32.dmi'

	// Sound
	fire_sound = '_horizon/sound/weapons/guns/rifle/g11.ogg'
	load_sound = '_horizon/sound/weapons/guns/rifle/g11magin.ogg'
	load_empty_sound = '_horizon/sound/weapons/guns/rifle/g11magin.ogg'
	eject_sound = '_horizon/sound/weapons/guns/rifle/g11magout.ogg'
	eject_empty_sound = '_horizon/sound/weapons/guns/rifle/g11magout.ogg'
	safety_off_sound = '_horizon/sound/weapons/guns/rifle/g11safety2.ogg'
	safety_on_sound = '_horizon/sound/weapons/guns/rifle/g11safety1.ogg'
	rack_sound = '_horizon/sound/weapons/guns/rifle/g11rack.ogg'
	burst_select_sound = '_horizon/sound/weapons/guns/rifle/g11safety1.ogg'

	// Animations
	gunshot_animation_information = list(
		"pixel_x" = 21, "pixel_y" = -1, \
		"inactive_when_suppressed" = TRUE, \
	)
	recoil_animation_information = list(
		"recoil_angle_upper" = -10, "recoil_angle_lower" = -20, \
		"recoil_burst_speed" = 0.5, "return_burst_speed" = 0.5, \
	)
	client_recoil_animation_information = list("strength" = 0.3, "duration" = 2)

/obj/item/gun/ballistic/automatic/hd_gun/rifle/steyr
	name = "\improper Selo-Selo ACR Prototype Flechette-Firing Assault Rifle"
	desc = "A unique firearm that practically consists of one large piece with a barrel ran through the whole gun. Fires in steel-SCF Flechettes. \
		If you look hard enough, the entire gun seems to vibrate, and shake. It's almost like It's alive."
	gender = FEMALE
	verb_say = "passionately whispers"

	// Stats
	accepted_magazine_type = /obj/item/ammo_box/magazine/a556steyr
	actions_types = null
	force = 12
	can_suppress = TRUE
	suppressor_x_offset = 8
	custom_price = 80000

	// Icons
	icon_state = "steyr"
	base_icon_state = "steyr"
	inhand_icon_state = "steyr"
	worn_icon_state = "steyr"

	// Sound
	fire_sound = '_horizon/sound/weapons/guns/rifle/steyr.ogg'
	suppressed_sound = '_horizon/sound/weapons/guns/rifle/steyr_silenced.ogg'

	// Animations
	gunshot_animation_information = list(
		"pixel_x" = 29, "pixel_y" = 0, \
		"inactive_when_suppressed" = TRUE, \
	)
	recoil_animation_information = list(
		"recoil_angle_upper" = -10, "recoil_angle_lower" = -20, \
		"recoil_burst_speed" = 0.5, "return_burst_speed" = 0.5, \
	)
	client_recoil_animation_information = list("strength" = 0.1, "duration" = 1)

/obj/item/gun/ballistic/automatic/hd_gun/rifle/steyr/add_attachment_slots()
	..()
	set_attachment_slot(ATTACHMENT_SLOT_MUZZLE, 43, 14)

/obj/item/gun/ballistic/automatic/hd_gun/rifle/steyr/click_alt(mob/user)
	if(suppressed)
		return ..()
	var/sound_path = pick(
		'_horizon/sound/weapons/guns/rifle/voice_steyr/cyberpunk.ogg',
		'_horizon/sound/weapons/guns/rifle/voice_steyr/consequences.ogg',
		'_horizon/sound/weapons/guns/rifle/voice_steyr/thefeds.ogg',
	)
	var/monologue
	switch(sound_path)
		if('_horizon/sound/weapons/guns/rifle/voice_steyr/cyberpunk.ogg')
			monologue = "Cyberpunk is just a soyjack interpretation of the real world."
		if('_horizon/sound/weapons/guns/rifle/voice_steyr/consequences.ogg')
			monologue = "Now you know the consequences of your actions."
		if('_horizon/sound/weapons/guns/rifle/voice_steyr/thefeds.ogg')
			monologue = "I hate the feds."
	playsound(src, sound_path, 60, FALSE)
	if(monologue)
		say(monologue)
	INVOKE_ASYNC(src, PROC_REF(we_do_a_little_shaking))
	return CLICK_ACTION_SUCCESS

/obj/item/gun/ballistic/automatic/hd_gun/rifle/steyr/proc/we_do_a_little_shaking(intensity = 4, time_in = 2, time_out = 2, loops = 3)
	for(var/i in 1 to loops)
		animate(src, pixel_x = pixel_x + intensity, time = time_in)
		sleep(time_in)
		animate(src, pixel_x = pixel_x - intensity, time = time_out)
		sleep(time_out)

// 7.62x54R Lampiao sniper-rifle
/obj/item/gun/ballistic/automatic/hd_gun/rifle/svd
	name = "\proper Judgement semi-automatic designated marksman rifle"
	desc = "A Judgement sniper-rifle firing in 7.62x54R, designed for comfortable medium and long range combat, and unconventional but effective CQC against armored targets. \
	Fitted with a PSO-1M2-1 4x24 scope and a threaded barrel for a sound suppressor."

	// Stats
	accepted_magazine_type = /obj/item/ammo_box/magazine/a762svd
	default_attachments = list(/obj/item/attachment/scope/pso)
	actions_types = null
	force = 13
	burst_size = 1
	recoil = 0.4
	can_suppress = TRUE
	suppressor_x_offset = 6
	suppressor_y_offset = 1
	carry_weight = 4 KILOGRAMS
	custom_price = 30000

	// Icons
	icon = '_horizon/icons/obj/items/guns/64x32.dmi'
	icon_state = "svd"
	base_icon_state = "svd"
	inhand_icon_state = "svd"
	worn_icon_state = "svd"

	// Sound
	fire_sound = '_horizon/sound/weapons/guns/rifle/svd.ogg'
	suppressed_sound = '_horizon/sound/weapons/guns/rifle/svd_silenced.ogg'
	load_sound = '_horizon/sound/weapons/guns/rifle/svdmagin.ogg'
	load_empty_sound = '_horizon/sound/weapons/guns/rifle/svdmagin.ogg'
	eject_sound = '_horizon/sound/weapons/guns/rifle/svdmagout.ogg'
	eject_empty_sound = '_horizon/sound/weapons/guns/rifle/svdmagout.ogg'
	safety_off_sound = '_horizon/sound/weapons/guns/rifle/aksafety2.ogg'
	safety_on_sound = '_horizon/sound/weapons/guns/rifle/aksafety1.ogg'
	rack_sound = '_horizon/sound/weapons/guns/rifle/akrack.ogg'

	// Animations
	gunshot_animation_information = list(
		"pixel_x" = 43, "pixel_y" = 2, \
		"inactive_when_suppressed" = TRUE, \
	)
	recoil_animation_information = list("recoil_angle_upper" = -18, "recoil_angle_lower" = -25)
	client_recoil_animation_information = list("strength" = 0.5, "duration" = 2)

/obj/item/gun/ballistic/automatic/hd_gun/rifle/svd/add_attachment_slots()
	..()
	set_attachment_slot(ATTACHMENT_SLOT_MUZZLE, 59, 14)
	set_attachment_slot(ATTACHMENT_SLOT_SCOPE, 29, 35)

//G36
/obj/item/gun/ballistic/automatic/hd_gun/rifle/g36
	name = "\improper Perdedor 5.56 Void International Assault Rifle"
	desc = "A sort-of melty, sort-of chocolately 5.56 assault rifle that has the appearance of something that would be easily churned and poured over toast or seafood."

	// Stats
	accepted_magazine_type = /obj/item/ammo_box/magazine/a556g36
	force = 18
	fire_delay = 2
	burst_size = 3
	can_suppress = TRUE
	mag_display_ammo = TRUE
	full_auto = TRUE
	foldable = TRUE
	folded = FALSE
	custom_price = 30000

	// Icons
	icon = '_horizon/icons/obj/items/guns/64x32.dmi'
	icon_state = "g36"
	base_icon_state = "g36"
	inhand_icon_state = "g3"
	worn_icon_state = "g36"

	// Sound
	fire_sound = '_horizon/sound/weapons/guns/rifle/g36.ogg'
	suppressed_sound = '_horizon/sound/weapons/guns/rifle/g36_suppressed.ogg'
	load_sound = '_horizon/sound/weapons/guns/rifle/g36_magin.ogg'
	load_empty_sound = '_horizon/sound/weapons/guns/rifle/g36_magin.ogg'
	eject_sound = '_horizon/sound/weapons/guns/rifle/g36_magout.ogg'
	eject_empty_sound = '_horizon/sound/weapons/guns/rifle/g36_magout.ogg'
	rack_sound = '_horizon/sound/weapons/guns/smg/thump_rack.ogg'
	burst_select_sound = '_horizon/sound/weapons/guns/rifle/msafety.ogg'
	fold_open_sound = '_horizon/sound/weapons/guns/rifle/g36_fold.ogg'
	fold_close_sound = '_horizon/sound/weapons/guns/rifle/g36_unfold.ogg'

	// Animations
	gunshot_animation_information = list(
		"pixel_x" = 36, "pixel_y" = 3, \
		"inactive_when_suppressed" = TRUE, \
	)
	client_recoil_animation_information = list("strength" = 0.18, "duration" = 1)

/obj/item/gun/ballistic/automatic/hd_gun/rifle/g36/add_attachment_slots()
	..()
	set_attachment_slot(ATTACHMENT_SLOT_MUZZLE, 49, 14)
