local EVENT = {}
EVENT.id = "blind"

function EVENT:Begin()
    self:AddHook("HUDPaint", "BlindPlayer", function()
        if Randomat.Client:Alive() and not Randomat.Client:IsSpec() and Randomat:IsTraitorTeam(Randomat.Client) then
            surface.SetDrawColor(0, 0, 0, 255)
            surface.DrawRect(0, 0, ScrW(), ScrH())
        end
    end)
end

Randomat:register(EVENT)

net.Receive("RdmtBlindRemove", RemoveHook)