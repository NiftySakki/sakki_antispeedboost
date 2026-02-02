local lastAimTime = 0.5
local aimCooldown = 400 -- 0.4 seconds (milliseconds) (this is the  recommended ms)

CreateThread(function()
    while true do
        Wait(0)

        local ped = PlayerPedId()
        if not DoesEntityExist(ped) then goto continue end

        if IsPedArmed(ped, 6) then
            local isAiming = IsPlayerFreeAiming(PlayerId())

            if not isAiming and lastAimTime == 0 then
                lastAimTime = GetGameTimer()
            end

            if lastAimTime ~= 0 then
                local now = GetGameTimer()

                if now - lastAimTime < aimCooldown then
                    DisableControlAction(0, 25, true)
                    DisableControlAction(0, 22, true)
                else
                    lastAimTime = 0
                end
            end
        else
            lastAimTime = 0
        end

        ::continue::
    end
end)
