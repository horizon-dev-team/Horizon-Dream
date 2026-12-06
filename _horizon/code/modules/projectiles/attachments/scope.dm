/// Standard PSO optic fitted to the SVD's dovetail mount.
/obj/item/attachment/scope/pso
	name = "PSO-1M2-1 4x24 scope"
	desc = "A dovetail-mounted optical sight designed for the SVD."
	icon = '_horizon/icons/obj/items/guns/attachments.dmi'
	icon_state = "scope"
	w_class = WEIGHT_CLASS_SMALL
	attachment_component_type = /datum/component/gun_attachment/scope/pso

/datum/component/gun_attachment/scope/pso
	slot = ATTACHMENT_SLOT_SCOPE
	feature_flags = ATTACH_REMOVABLE_HAND
	valid_parent_types = list(/obj/item/gun/ballistic/automatic/hd_gun/rifle/svd)
	/// The scope component created by this installed optic, so detaching it only removes its own effect.
	var/datum/component/scope/installed_scope

/datum/component/gun_attachment/scope/pso/on_attached(obj/item/gun/gun, mob/user)
	. = ..()
	if(gun.GetComponent(/datum/component/scope))
		return
	gun.AddComponent(/datum/component/scope, 0.5)
	installed_scope = gun.GetComponent(/datum/component/scope)

/datum/component/gun_attachment/scope/pso/on_detached(obj/item/gun/gun, mob/user)
	. = ..()
	QDEL_NULL(installed_scope)
