local in1v1 = false

RegisterNetEvent('gangwar_1v1:client:receiveRequest', function(sourceId, sourceName)
    local alert = lib.alertDialog({
        header = '1v1 Challenge',
        content = sourceName .. ' has challenged you to a 1v1!',
        centered = true,
        cancel = true,
        labels = {
            confirm = 'Accept',
            cancel = 'Reject'
        }
    })

    if alert == 'confirm' then
        TriggerServerEvent('gangwar_1v1:server:startMatch', sourceId, GetPlayerServerId(PlayerId()))
    else
        TriggerServerEvent('gangwar_1v1:server:rejectMatch', sourceId)
    end
end)

RegisterNetEvent('gangwar_event:client:toggleUI', function(state)
    -- This event is shared with the main script, so it's fine
    in1v1 = state
end)

-- Status effect removal thread for 1v1
Citizen.CreateThread(function()
    while true do
        if in1v1 then
            local ped = PlayerPedId()
            RestorePlayerStamina(PlayerId(), 100.0)
            
            -- Disable various status effects
            ClearPedBloodDamage(ped)
            ResetPedVisibleDamage(ped)
            ClearPedLastWeaponDamage(ped)
            StopAllScreenEffects()
            
            -- Some common medical script variables/states
            -- We don't want to fully revive every second as it resets health
            -- Instead we try to clear specific states if they are exposed via exports
            
            if GetResourceState('qb-ambulancejob') == 'started' then
                -- Try to prevent qb-ambulancejob screen shakes
                ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', 0.0)
            end
        end
        Wait(1000)
    end
end)

-- Death listener for 1v1
AddEventHandler('gameEventTriggered', function(event, data)
    if not in1v1 then return end
    
    if event == "CEventNetworkEntityDamage" then
        local victim = data[1]
        local killer = data[2]
        local isFatal = data[6] == 1 or data[4] == 1 or IsEntityDead(victim)

        if isFatal and victim == PlayerPedId() then
            local killerServerId = 0
            if IsEntityAPed(killer) and IsPedAPlayer(killer) then
                killerServerId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(killer))
            end
            
            TriggerServerEvent('gangwar_1v1:server:playerKilled', killerServerId)
        end
    end
end)
