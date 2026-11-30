/obj/item/gun/ballistic/rifle/boltaction/hd_gun //federson
	name = "\improper Dreaderson \"Brass Rain\" bolt-action rifle"
	desc = "A bolt-action rifle capable of piercing through armor, and making accurate shots even at a range. It's cursed by having It's own cartridge unfortunately, .276 Dreaderson."

	// Stats
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/federson
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_SUITSTORE
	rack_delay = 1
	rack_sound_vary = FALSE
	suppressed = SUPPRESSED_NONE
	can_suppress = FALSE
	load_sound_vary = FALSE
	eject_sound_vary = FALSE
	mag_display = FALSE
	wielded_inhand_state = TRUE
	weapon_weight = WEAPON_HEAVY
	spread_unwielded = 12
	w_class = WEIGHT_CLASS_BULKY
	can_be_sawn_off = FALSE
	safety_flags = NONE

	// Icons
	icon_state = "pedersen"
	base_icon_state = "pedersen"
	inhand_icon_state = "pedersen"
	worn_icon_state = "pedersen"
	icon = '_horizon/icons/obj/items/guns/48x32.dmi'
	lefthand_file = '_horizon/icons/obj/items/guns/inhands/rifle_lefthand.dmi'
	righthand_file = '_horizon/icons/obj/items/guns/inhands/rifle_righthand.dmi'
	worn_icon = '_horizon/icons/obj/items/guns/worn/back.dmi'

	// Sound
	fire_sound_volume = 100
	fire_sound = '_horizon/sound/weapons/guns/rifle/bolties/federson.ogg'
	suppressed_sound = '_horizon/sound/weapons/guns/rifle/bolties/federson_silenced.ogg'
	rack_sound = '_horizon/sound/weapons/guns/rifle/bolties/federson_boltout.ogg'
	bolt_drop_sound = '_horizon/sound/weapons/guns/rifle/bolties/federson_boltin.ogg'
	drop_sound = '_horizon/sound/weapons/guns/drop_mediumgun.ogg'
	load_sound = '_horizon/sound/weapons/guns/rifle/bolties/federson_load1.ogg'
	equip_sound = '_horizon/sound/weapons/guns/weap_away.ogg'
