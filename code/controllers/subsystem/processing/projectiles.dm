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
	 * and making a projectile faster than this will make it look jumpy because it'll be passing inconsistent
	 * amounts of pixels per tick.
	 */
	var/max_pixels_per_tick = ICON_SIZE_ALL * 5
	/*
	 * How many pixels a projectile with a speed value of 1 passes in a tick. Currently all speed values
	 * assume that 1 speed = 1 tile per decisecond, but this is a variable so that admins/debuggers can edit
	 * in order to debug projectile behavior by evenly slowing or speeding all of them up.
	 */
	var/pixels_per_decisecond = ICON_SIZE_ALL

/// How many targets to include in a grouped projectile combat log.
#define MAX_LISTED_PROJECTILE_TARGETS 10

/datum/controller/subsystem/processing/projectiles
	/// "user ref|what_done|object|addition" -> list(user, what_done, object, addition, list(target -> count))
	var/list/queued_combat_logs = list()
	/// Keys are kept in insertion order so a budget pause does not discard unflushed logs.
	var/list/queued_combat_log_keys = list()
	var/queued_combat_log_index = 1

	/// "atom ref|type|color|message" -> list(atom, message, type, color, count)
	var/list/queued_logs = list()
	/// Keys are kept in insertion order so a budget pause does not discard unflushed logs.
	var/list/queued_log_keys = list()
	var/queued_log_index = 1

/datum/controller/subsystem/processing/projectiles/Shutdown()
	flush_logs(force = TRUE)
	return ..()

/datum/controller/subsystem/processing/projectiles/proc/queue_combat_log(atom/user, atom/target, what_done, atom/object, addition)
	if (!user || !target)
		return

	var/object_name = object ? "[object]" : null
	var/key = "[REF(user)]|[what_done]|[object_name]|[addition]"
	var/list/entry = queued_combat_logs[key]
	if (!entry)
		entry = list(user, what_done, object_name, addition, list())
		queued_combat_logs[key] = entry
		queued_combat_log_keys += key

	var/list/targets = entry[5]
	targets[target] += 1

/datum/controller/subsystem/processing/projectiles/proc/queue_log(atom/logged, message, message_type, color)
	if (!logged)
		return

	var/key = "[REF(logged)]|[message_type]|[color]|[message]"
	var/list/entry = queued_logs[key]
	if (entry)
		entry[5] += 1
	else
		queued_logs[key] = list(logged, message, message_type, color, 1)
		queued_log_keys += key

/datum/controller/subsystem/processing/projectiles/proc/write_combat_log(list/entry)
	var/atom/user = entry[1]
	var/what_done = entry[2]
	var/object = entry[3]
	var/addition = entry[4]
	var/list/targets = entry[5]
	var/total = 0

	if (QDELETED(user) || !length(targets))
		return

	var/atom/only_target = targets[1]
	if (length(targets) == 1 && targets[only_target] == 1 && !QDELETED(only_target))
		log_combat(user, only_target, what_done, object, addition)
		return

	var/postfix = "[object ? " with [object]" : ""][addition ? " [addition]" : ""]"
	var/list/listed = list()
	for (var/atom/target as anything in targets)
		var/count = targets[target]
		total += count
		if (QDELETED(target) || length(listed) >= MAX_LISTED_PROJECTILE_TARGETS)
			continue

		var/mob/living/living_target = target
		listed += "[key_name(target)][count > 1 ? " x[count]" : ""][istype(living_target) ? " (NEWHP: [living_target.health])" : ""]"

	var/target_summary
	if (length(listed))
		target_summary = jointext(listed, ", ")
		var/overflow = length(targets) - length(listed)
		if (overflow > 0)
			target_summary += ", +[overflow] more"
	else
		target_summary = "[length(targets)] targets (deleted before log flush)"

	// Non-global victim entries are not emitted by the current /atom/log_message implementation.
	user.log_message("[what_done] [total] times[postfix] at: [target_summary]", LOG_ATTACK, color = "red")

/datum/controller/subsystem/processing/projectiles/proc/flush_logs(force = FALSE)
	while (queued_combat_log_index <= length(queued_combat_log_keys))
		if (!force && MC_TICK_CHECK)
			return

		var/key = queued_combat_log_keys[queued_combat_log_index]
		var/list/entry = queued_combat_logs[key]
		queued_combat_log_index++
		queued_combat_logs[key] = null

		if (entry)
			write_combat_log(entry)

	if (queued_combat_log_index > length(queued_combat_log_keys))
		queued_combat_logs = list()
		queued_combat_log_keys = list()
		queued_combat_log_index = 1

	while (queued_log_index <= length(queued_log_keys))
		if (!force && MC_TICK_CHECK)
			return

		var/key = queued_log_keys[queued_log_index]
		var/list/entry = queued_logs[key]
		queued_log_index++
		queued_logs[key] = null

		if (entry)
			var/atom/logged = entry[1]
			if (!QDELETED(logged))
				var/count = entry[5]
				logged.log_message("[entry[2]][count > 1 ? " (x[count])" : ""]", entry[3], color = entry[4])

	if (queued_log_index > length(queued_log_keys))
		queued_logs = list()
		queued_log_keys = list()
		queued_log_index = 1

/datum/controller/subsystem/processing/projectiles/fire(resumed = FALSE)
	// Preserve the current processing pass if flushing logs causes a budget pause.
	if (!resumed)
		currentrun = processing.Copy()

	flush_logs()
	if (state != SS_RUNNING)
		return
	if (MC_TICK_CHECK)
		return

	return ..(TRUE)

#undef MAX_LISTED_PROJECTILE_TARGETS
