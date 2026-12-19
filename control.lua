
--Function for spawning space platforms.
--You dont have to use this if you dont want to, but I already did most of the work for you. If you want to make your own, search for the functions "pve_spawn_ship" and "build_ship" in the control.lua file of the Space Warfare mod and use that as a reference.
--You can specify location, the space platforms name, how many space platforms to spawn, whether or not the spawning should be affected by the spawning multiplier, the variant, and bind_variant_attributes.
--space_location is a string or nil. If space_location is nil a random location in the inner solar system will be chosen.
--name is a string. It must exactly match the internal name of a space platform. In this template mod, the only valid value is Test.
--num is an int. If it is nil it defaults to 1.
--use_multiplier is a boolean.
--variant is an int or nil. If it is not specified the name of the space platform will be the value of name.
--bind_variant_attributes is a boolean or nil. If it is not true all variant properties after the name will be random.
local function spawn_ship(spawn)
    if spawn.name == nil then return end
    if prototypes.mod_data[storage.NPC_force.name].data[spawn.name] == nil then return end
    if spawn.amount == nil then spawn.amount = 1 end
    local amount
    if spawn.use_multiplier ~= false then
        amount = math.ceil(num*storage.spawn_multiplier)
    else
        amount = spawn.num
    end
    remote.call("Space_Warfare_api", "spawn_ship", spawn.space_location, storage.NPC_force.name, prototypes.mod_data[storage.NPC_force.name].data[spawn.name], spawn.amount, spawn.variant, spawn.bind_variant_attributes)
end

--[[
Example of how to use that function:
spawn_ship{space_location = "nauvis", name = "Test", num = 2, use_multiplier = true, variant = 2, bind_variant_attributes = false}
]]

local function initialize_storage()

    --This is the name of your NPC force.
    local NPC_force_name = "Template"

    if not storage.NPC_force then
        if game.forces[NPC_force_name] then
            storage.NPC_force = game.forces[NPC_force_name]
        else
            storage.NPC_force = game.create_force(NPC_force_name)
        end

        --This stuff is needed to make sure that the force has all of the crafting recipes and space locations unlocked so that thier ships can actually move.
        storage.NPC_force.unlock_space_location("nauvis")
        storage.NPC_force.research_all_technologies()
    end

    --Storage for values that determine whether space platforms can spawn or not. Does not affect the manual spawning command provided by Space Warfare.
    if not storage.can_spawn then storage.can_spawn = {test = false} end

    --Storage for the default spawn cooldown for space platforms.
    if not storage.test_timer then storage.test_timer = {default = 60*60*15, ticks_remaining = 0} end

    --CONTROLS HOW MANY SPACE PLATFORMS SPAWN. MULTIPLY THE DEFAULT NUMBER OF SHIPS BY THIS VALUE AND THEN ROUND UP
    storage.spawn_multiplier = math.ceil(settings.global["Space-Warfare-NPC-Template-Spawn-Multiplier"].value)

    --CONTROLS HOW OFTEN SPACE PLATFORMS SPAWN. DIVIDE THE DEFAULT COOLDOWN BY THIS VALUE
    storage.enemy_cooldown_multiplier = settings.global["Space-Warfare-NPC-Template-Cooldown-Multiplier"].value
end

script.on_init(function()
    initialize_storage()
end)

script.on_configuration_changed(function()
    initialize_storage()
end)

script.on_event(defines.events.on_runtime_mod_setting_changed, function()
    storage.spawn_multiplier = math.ceil(settings.global["Space-Warfare-NPC-Template-Spawn-Multiplier"].value)
    storage.enemy_cooldown_multiplier = settings.global["Space-Warfare-NPC-Template-Cooldown-Multiplier"].value
end)

--function to spawn a test space platform every time ticks_remaining hits 0. (every 15 minutes)
--does nothing until some other function sets storage.can_spawn.test to true.
script.on_nth_tick(30, function(event)
    --SPAWN TEST SPACE PLATFORM
    if storage.can_spawn.test == true then
        storage.test_timer.ticks_remaining = storage.test_timer.ticks_remaining - 30
        if storage.test_timer.ticks_remaining <= 0 then

            --Sets new_ticks_remaining to its default value divided by the cooldown multiplier.
            local new_ticks_remaining = storage.test_timer.default / storage.cooldown_multiplier
            storage.test_timer.ticks_remaining = new_ticks_remaining

            --This function will spawn one Test space platform at a random location in the inner solar system and it is unaffected by the spawn multiplier setting. It will have a random variant loot and schedule.
            spawn_ship{name = "Test", use_multiplier = false}
        end
    end
end)
