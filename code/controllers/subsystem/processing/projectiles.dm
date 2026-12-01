PROCESSING_SUBSYSTEM_DEF(projectiles)
	name = "Projectiles"
	wait = 1
	stat_tag = "PP"
	ss_flags = SS_NO_INIT|SS_TICKER
	priority = FIRE_PRIORITY_PROJECTILES
	/*
	 * Maximum amount of pixels a projectile can pass per tick *unless* its a hitscan projectile.
	 * This prevents projectiles from turning into essentially hitscans if SSprojectiles starts chugging
	 * and projectiles accumulate a bunch of overtime they try to process next tick to fly through half the map.
	 * Shouldn't really be increased past 5 tiles per tick because this maxes out at 100 FPS (recommended as of now)
	 * and making a projectile faster than that will make it look jumpy because it'll be passing inconsistent
	 * amounts of pixels per tick.
	 */
	var/max_pixels_per_tick = ICON_SIZE_ALL * 5
	/*
	 * How many pixels a projectile with a speed value of 1 passes in a tick. Currently all speed values
	 * assume that 1 speed = 1 tile per decisecond, but this is a variable so that admins/debuggers can edit
	 * in order to debug projectile behavior by evenly slowing or speeding all of them up.
	 */
	var/pixels_per_decisecond = ICON_SIZE_ALL


/// Keep projectile combat logging out of the per-projectile hot path.
#define MAX_LISTED_PROJECTILE_TARGETS 10

/datum/controller/subsystem/processing/projectiles
	/// Combat logs grouped by shooter, action, projectile name, and additional details.
	var/list/queued_combat_logs = list()
	/// Ordered keys for budget-aware log flushing.
	var/list/queued_combat_log_keys = list()
	/// Next queued log key to flush.
	var/queued_combat_log_index = 1

/datum/controller/subsystem/processing/projectiles/proc/queue_combat_log(atom/user, atom/target, what_done, atom/object, addition)
	if (!user || !target)
		return

	var/object_name = object?.name
	var/key = "[REF(user)]|[what_done]|[object_name]|[addition]"
	var/list/entry = queued_combat_logs[key]
	if (!entry)
		entry = list(user, what_done, object_name, addition, list())
		queued_combat_logs[key] = entry
		queued_combat_log_keys += key

	var/list/targets = entry[5]
	var/target_count = targets[target]
	if (!target_count)
		target_count = 0
	targets[target] = target_count + 1

/// Flush a queued log at a time, retaining the rest if the MC pauses this subsystem.
/datum/controller/subsystem/processing/projectiles/proc/flush_combat_logs(force = FALSE)
	while (queued_combat_log_index <= length(queued_combat_log_keys))
		var/key = queued_combat_log_keys[queued_combat_log_index]
		var/list/entry = queued_combat_logs[key]
		queued_combat_log_index++
		queued_combat_logs -= key

		if (entry)
			write_combat_log(entry[1], entry[2], entry[3], entry[4], entry[5])

		if (!force && MC_TICK_CHECK)
			return

	queued_combat_logs.Cut()
	queued_combat_log_keys.Cut()
	queued_combat_log_index = 1

/datum/controller/subsystem/processing/projectiles/proc/write_combat_log(atom/user, what_done, object_name, addition, list/targets)
	if (QDELETED(user) || !length(targets))
		return

	var/postfix = "[object_name ? " with [object_name]" : ""][addition ? " [addition]" : ""]"
	if (length(targets) == 1)
		var/atom/only_target = targets[1]
		if (!QDELETED(only_target) && targets[only_target] == 1)
			var/mob/living/living_target = only_target
			var/hp = istype(living_target) ? " (NEWHP: [living_target.health]) " : ""
			user.log_message("[what_done] [key_name(only_target)][postfix][hp]", LOG_ATTACK, color = "red")
			return

	var/total = 0
	var/list/listed = list()
	for (var/atom/target as anything in targets)
		var/count = targets[target]
		total += count
		if (QDELETED(target) || length(listed) >= MAX_LISTED_PROJECTILE_TARGETS)
			continue

		var/mob/living/living_target = target
		listed += "[key_name(target)][count > 1 ? " x[count]" : ""][istype(living_target) ? " (NEWHP: [living_target.health])" : ""]"

	if (!total)
		return

	var/target_summary
	if (length(listed))
		target_summary = jointext(listed, ", ")
		var/overflow = length(targets) - length(listed)
		if (overflow > 0)
			target_summary += ", +[overflow] more"
	else
		target_summary = "[length(targets)] targets (deleted before log flush)"

	user.log_message("[what_done] [total] times[postfix] at: [target_summary]", LOG_ATTACK, color = "red")

/datum/controller/subsystem/processing/projectiles/fire(resumed = FALSE)
	// The parent normally initializes currentrun. Do it before flushing so a pause during
	// logging resumes the same processing pass instead of starting with an empty/stale list.
	if (!resumed)
		currentrun = processing.Copy()

	flush_combat_logs()
	if (state != SS_RUNNING)
		return

	return ..(TRUE)

/datum/controller/subsystem/processing/projectiles/Shutdown()
	flush_combat_logs(force = TRUE)
	return ..()

#undef MAX_LISTED_PROJECTILE_TARGETS
