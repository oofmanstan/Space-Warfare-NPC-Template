data:extend({
    {
        type = "double-setting",
        name = "Space-Warfare-NPC-Template-Spawn-Multiplier",
        setting_type = "runtime-global",
        default_value = 1,
        minimum_value = 0,
    },  
    {
        type = "double-setting",
        name = "Space-Warfare-NPC-Template-Cooldown-Multiplier",
        setting_type = "runtime-global",
        default_value = 1,
        minimum_value = .1,
    }  
})
--You can add settings values to this, for example one that controls if a certain space platform is allowed to spawn or not would be a bool setting.