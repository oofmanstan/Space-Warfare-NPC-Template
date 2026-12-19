--This helper function reduces the amount of lines of code that it takes to give a ship items.
local function item_stack(item, quantity, quality)
    if quality == nil then quality = "normal" end
    return {
        name = item,
        count = quantity,
        quality = quality,
    }
end

data:extend{{

    --Don't change this.
    type = "mod-data",

    --name should be exactly the same as the name of the force being added by your mod.
    name = "Template",

    --data_type should not be changed as it will break the compatability with the space platform building script and command included with Space Warfare.
    data_type = "Space-Warfare.npc-ships",

    --data contains a dictionary of space platforms.
    data = {

        --This is what this ship will be referred to as internally.
        Test = {

            --name is a string.
            name = nil,
            --name = "Test",

            --When name_only is false, the space platform will append the randomly assigned name given to it by the engine to the name it recieves from this mod.
            name_only = false,

            --The blueprint of the ship. It can contain a schedule. Buildings with modules work, and turrets with ammo request blueprints are filled with ammo.
            bp_string = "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",
            
            --cargo is an array of LuaItemStacks or nil. The function item_stack refers to the helper function specified above and is not required.
            cargo = {
                item_stack("repair-pack", 100, "normal"),
                item_stack("firearm-magazine", 1100, "normal"),
            },

            --Variant attributes are not bound together by default. For example, if a space platform definition has 2 name variants and 2 cargo variants, there are 4 possible configurations of that space platform that can spawn.
            --This can be circumvented by specifying the argument bind_variant_attributes in the ship spawning function included at the top of control.lua

            --name_variants is an optional array of strings that take the place of the value name.
            name_variants = nil,

            --schedule is optional. If it is nil, the schedule from the blueprint will be used.
            schedule = {

                --type can be either "static" or "procedural".
                type = "procedural",

                --If planets_only is true, a procedural schedule will only include planets, no space locations.
                planets_only = false,

                --Space locations containing asteroids of these sizes will not appear in the schedule.
                exclude_asteroids = {"big", "huge"},

                --Every stop will have these wait_conditions.
                wait_conditions = {
                    --[[
                    {
                        type = "item_count",
                        compare_type = "and",
                        condition = {
                            comparator = "≥",
                            first_signal = {
                                type = "item",
                                name = "firearm-magazine",
                            },
                            constant = 500,
                        }
                    },
                    {
                        type = "circuit",
                        compare_type = "and",
                        condition = {
                            comparator = ">",
                            first_signal = {
                                type = "virtual",
                                name = "signal-check",
                            },
                            constant = 0,
                        }
                    },
                    ]]
                    {
                        type = "time",
                        ticks = 60*60,
                    },
                },
            },

            --[[If schedule.type is "static", it will look like this.
            schedule = {
                type = "static",

                variants = 
                {
                    --This is 2 arrays, each one representing a schedule variant containing one stop.
                    {
                        {
                            station = "vulcanus",
                            wait_conditions = {
                            {
                                type = "time",
                                compare_type = "and",
                                ticks = 60*10,
                            },
                        },
                        },
                    },
                    {
                        {
                            station = "fulgora",
                            wait_conditions = {
                                {
                                    type = "time",
                                    compare_type = "and",
                                    ticks = 60*10,
                                },
                            },
                        },
                    }
                }
            }]]

            --cargo_variants is an optional array of arrays of item stacks.
            cargo_variants = {
                {
                    item_stack("space-platform-foundation", 10, "normal"),
                    item_stack("asteroid-collector", 30, "normal"),
                },
                {
                    item_stack("space-platform-foundation", 20, "normal"),
                    item_stack("asteroid-collector", 20, "normal"),
                },
                {
                    item_stack("space-platform-foundation", 30, "normal"),
                    item_stack("asteroid-collector", 10, "normal"),
                },
            },
        },
    }
}}
--You can spawn this ship template manually in-game by using this command: /build_ship Template Test