local EVENT = {}

EVENT.Title = "Detraitor"
EVENT.Description = "The Detective has been corrupted and joined the Traitor team!"
EVENT.id = "detraitor"
EVENT.StartSecret = true
EVENT.MaxRoundCompletePercent = 15
EVENT.Categories = {"biased_traitor", "biased", "rolechange", "largeimpact"}

function EVENT:BeforeEventTrigger(ply, options, ...)
    -- Update this in case the role names have been changed
    self.Description = "The " .. Randomat:GetRoleString(ROLE_DETECTIVE) .. " has been corrupted and joined the " .. Randomat:GetRoleString(ROLE_TRAITOR) .. " team!"
end

function EVENT:Begin()
    for _, v in ipairs(self:GetAlivePlayers()) do
        if Randomat:IsGoodDetectiveLike(v) then
            if ROLE_IMPERSONATOR ~= -1 then
                Randomat:SetRole(v, ROLE_IMPERSONATOR)
                v:SetNWBool("HasPromotion", true)
            else
                Randomat:SetRole(v, ROLE_DETRAITOR)
            end
            timer.Create("RdmtDetraitorNotify", 5, 1, function()
                Randomat:PrintMessage(v, MSG_PRINTBOTH, "You have been corrupted and joined the " .. Randomat:GetRoleString(ROLE_TRAITOR) .. " Team! Only your new allies can tell the difference.")
            end)
            SendFullStateUpdate()
            return
        end
    end
end

function EVENT:End()
    timer.Remove("RdmtDetraitorNotify")
end

function EVENT:Condition()
    -- Make sure the Impersonator or Detraitor exists
    local evil_exists = Randomat:CanRoleSpawn(ROLE_IMPERSONATOR) or Randomat:CanRoleSpawn(ROLE_DETRAITOR)
    if not evil_exists then
        return false, "No evil detective role exists"
    end

    -- Only run if there is at least one good detective-like player living and no bad detective-like players living
    local has_good = false
    local has_bad = false
    for _, v in ipairs(self:GetAlivePlayers()) do
        if Randomat:IsGoodDetectiveLike(v) then
            has_good = true
        elseif Randomat:IsEvilDetectiveLike(v) then
            has_bad = true
        end
    end

    return has_good and not has_bad, "There are no living good detectives or there is already an evil detective"
end

Randomat:register(EVENT)