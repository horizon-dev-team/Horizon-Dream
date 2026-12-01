// SLOTS
#define ATTACHMENT_SLOT_MUZZLE "muzzle"
#define ATTACHMENT_SLOT_SCOPE "scope"
#define ATTACHMENT_SLOT_GRIP "grip"
#define ATTACHMENT_SLOT_RAIL "rail"
#define ATTACHMENT_SLOT_STOCK "stock"
#define ATTACHMENT_SLOT_BAYONET "bayonet"

/// Default slot capacity of a gun: one attachment per slot.
#define ATTACHMENT_DEFAULT_SLOTS list( \
	ATTACHMENT_SLOT_MUZZLE = 1, \
	ATTACHMENT_SLOT_SCOPE = 1, \
	ATTACHMENT_SLOT_GRIP = 1, \
	ATTACHMENT_SLOT_RAIL = 1, \
	ATTACHMENT_SLOT_STOCK = 1, \
)
/// Can be removed with an empty-handed alt-click.
#define ATTACH_REMOVABLE_HAND (1<<0)
/// Can be removed by prying with a crowbar.
#define ATTACH_REMOVABLE_TOOL (1<<1)
/// Has an on/off state, a toggle action button and a ctrl-shift-click radial entry.
#define ATTACH_TOGGLE (1<<2)
/// Draws no overlay on the gun.
#define ATTACH_NO_SPRITE (1<<3)
