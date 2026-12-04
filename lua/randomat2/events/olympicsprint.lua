local EVENT = {}

EVENT.Title = "Olympic Sprint"
EVENT.AltTitle = "Infinite Sprint"
EVENT.Description = "Disables sprint stamina consumption, allowing players to sprint forever"
EVENT.id = "olympicsprint"
EVENT.Categories = {"smallimpact"}

function EVENT:Begin()
    self:AddHook("TTTSprintStaminaPost", function()
        -- Infinite sprint through fixed infinite stamina
        return 100
    end)
end

function EVENT:Condition()
    -- The "TTTSprintStaminaPost" hook is only available in the new CR
    if not CR_VERSION then return false, "This event is only available in the new CR" end

    -- If the enabled convar doesn't exist we assume sprint exists
    local has_sprint = not ConVarExists("ttt_sprint_enabled") or GetConVar("ttt_sprint_enabled"):GetBool()
    if not has_sprint then return false, "Sprinting is not available" end

    -- Don't run this while Run For Your Life is running because then we can't actually track if someone is sprinting...
    return not Randomat:IsEventActive("runforyourlife"), "Conflicting event found: runforyourlife"
end

Randomat:register(EVENT)