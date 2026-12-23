mcl_experience = {
	on_add_xp = {},
}

local modpath = core.get_modpath(core.get_current_modname())

dofile(modpath .. "/command.lua")
dofile(modpath .. "/orb.lua")
dofile(modpath .. "/bottle.lua")
dofile(modpath .. "/api.lua")
dofile(modpath .. "/nodexp.lua")

--move up the hudbars if they are at default
hb.settings.pos_left.y = hb.settings.pos_left.y - 0.02
hb.settings.pos_right.y = hb.settings.pos_right.y - 0.02