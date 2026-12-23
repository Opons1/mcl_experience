--NODES
--tools that can work funny
local blacklisted_tools = {}
--blacklist a tool
function mcl_experience.blacklist_tool(toolname)
    blacklisted_tools[toolname] = true
end

local node_xp_drops = {}
--makes the given nodename drop x xp
function mcl_experience.experience_node(nodename, xp)
    node_xp_drops[nodename] = xp
end

--gets xp dropped by nodename
function mcl_experience.get_node_xp(nodename)
    local xp = node_xp_drops[nodename]
    if xp then
        return xp
    end

    xp = core.get_item_group(nodename, "xp")

    if xp > 0 then
        node_xp_drops[nodename] = xp
        return xp
    end
end

local old_handle_node_drops = core.handle_node_drops

function core.handle_node_drops(pos, drops, digger)
    if type(digger) == "userdata" and digger:is_player() then
        local wielded_name = digger:get_wielded_item():get_name()

        if not blacklisted_tools[wielded_name] then
            local node = core.get_node(pos)
            local xp_amount = mcl_experience.get_node_xp(node.name)

            if xp_amount then
                local is_silk_touched = false
                for _, item in ipairs(drops) do
                    if ItemStack(item):get_name() == node.name then
                        is_silk_touched = true
                        break
                    end
                end

                --only drop if it was not preserved
                if not is_silk_touched then
                    mcl_experience.throw_xp(pos, xp_amount)
                end
            end
        end
    end

    return old_handle_node_drops(pos, drops, digger)
end

local nodes = {
    --default
    ["default:stone_with_coal"] = 1,
    ["default:stone_with_iron"] = 2,
    ["default:stone_with_copper"] = 2,
    ["default:stone_with_tin"] = 2,
    ["default:stone_with_gold"] = 3,
    ["default:stone_with_mese"] = 5,
    ["default:stone_with_diamond"] = 5,
    --moreores
    ["moreores:mineral_silver"] = 3,
    ["moreores:mineral_mithril"] = 7,
    --technic
    ["technic:mineral_uranium"] = 6,
    ["technic:mineral_chromium"] = 4,
    ["technic:mineral_zinc"] = 3,
    ["technic:mineral_lead"] = 3,
    ["technic:mineral_sulfur"] = 1,
    ["technic:mineral_slag"] = 1,
    --blox
    ["blox:glowore"] = 2,
    --ethereal
    ["ethereal:etherium_ore"] = 4,
    ["ethereal:stone_with_etherium_ore"] = 4,
    --gemstones
    ["gs_amethyst:amethyst_ore"] = 4,
    ["gs_emerald:emerald_ore"] = 4,
    ["gs_ruby:ruby_ore"] = 4,
    ["s_sapphire:sapphire_ore"] = 4,
    --industrious
    ["industrious:coal_with_diamond"] = 8,
    ["industrious:desert_stone_with_coal"] = 1,
    ["ndustrious:desert_stone_with_gold"] = 3,
    --lapis
    ["lapis:stone_with_lapis"] = 2,
    --techage
    ["techage:stone_with_baborium"] = 3,
    --terumet
    ["terumet:ore_dense_raw"] = 3,
    ["terumet:ore_raw"] = 1,
    ["terumet:ore_raw_desert"] = 2,
    ["terumet:ore_raw_desert_dense"] = 5,
    --too_many_stones
    ["too_many_stones:desert_sandstone_with_turquoise"] = 1,
    ["too_many_stones:silver_sandstone_with_turquoise"] = 1,
}

for nodename, xp in pairs(nodes) do
    mcl_experience.experience_node(nodename, xp)
end