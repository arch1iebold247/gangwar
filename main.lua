-- ox_lib is already initialized by @ox_lib/init.lua in fxmanifest.lua

-- Detect medical system for F8 console print
Citizen.CreateThread(function()
    Wait(2000) -- Wait for resources to load
    local detectedMed = "fallback"
    if GetResourceState('wasabi_ambulance') == 'started' then
        detectedMed = "wasabi"
    elseif GetResourceState('qbx_medical') == 'started' then
        detectedMed = "qbox"
    elseif GetResourceState('qb-ambulancejob') == 'started' then
        detectedMed = "qb"
    elseif GetResourceState('esx_ambulancejob') == 'started' then
        detectedMed = "esx"
    end
    
    local detectedFramework = "none"
    if GetResourceState('qbx-core') == 'started' then
        detectedFramework = "qbox"
    elseif GetResourceState('qb-core') == 'started' then
        detectedFramework = "qb"
    elseif GetResourceState('es_extended') == 'started' then
        detectedFramework = "esx"
    end
    
    print(string.format("^2[GANGWAR] ^7Detected medical system: ^5%s^7", detectedMed:upper()))
    print(string.format("^2[GANGWAR] ^7Detected framework: ^5%s^7", detectedFramework:upper()))
end)

RegisterCommand('event', function(source, args)
    -- Add permission check here if needed, or handle on server
    -- For now, assume it's restricted or handled via ace permissions on server
    if args[1] == 'create' then
        local maps = {}
        for mapName, _ in pairs(Config.Maps) do
            table.insert(maps, { label = mapName, value = mapName })
        end

        local weapons = Config.SelectableWeapons

        local input = lib.inputDialog('Create PvP Event', {
            { type = 'input', label = 'Gang 1 Name', placeholder = 'Ballos', required = true },
            { type = 'input', label = 'Gang 2 Name', placeholder = 'Families', required = true },
            { type = 'input', label = 'Team 1 Player IDs (comma separated)', placeholder = '1,2,3', required = true },
            { type = 'input', label = 'Team 2 Player IDs (comma separated)', placeholder = '4,5,6', required = true },
            { type = 'select', label = 'Select Map', options = maps, required = true },
            { type = 'multi-select', label = 'Select Weapons', options = weapons, required = true }
        })

        if not input then return end

        local t1_name = input[1]
        local t2_name = input[2]
        local t1_ids_raw = input[3]
        local t2_ids_raw = input[4]
        local map_name = input[5]
        local selected_weapons = input[6]

        -- Process IDs
        local function parse_ids(raw)
            local ids = {}
            for id in raw:gmatch("([^,]+)") do
                local cleaned, count = id:gsub("%s+", "")
                local cleanId = tonumber(cleaned)
                if cleanId then
                    table.insert(ids, cleanId)
                end
            end
            return ids
        end

        local t1_ids = parse_ids(t1_ids_raw)
        local t2_ids = parse_ids(t2_ids_raw)

        TriggerServerEvent('gangwar_event:server:createMatch', {
            t1_name = t1_name,
            t2_name = t2_name,
            t1_ids = t1_ids,
            t2_ids = t2_ids,
            map_name = map_name,
            weapons = selected_weapons
        })
    end
end, false)

-- Handle movement control
local movementDisabled = false
local inEvent = false

-- Status effect removal thread (Blackout, Bleeding, etc.)
Citizen.CreateThread(function()
    while true do
        if inEvent then
            local ped = PlayerPedId()
            RestorePlayerStamina(PlayerId(), 100.0)
            
            -- Disable various status effects
            SetEntityProofs(ped, false, false, false, false, false, false, false, false) -- Reset proofs but can be used to prevent certain damage types if needed
            ClearPedBloodDamage(ped)
            ResetPedVisibleDamage(ped)
            ClearPedLastWeaponDamage(ped)
            
            -- Stop any screen effects or shakes that might be caused by medical systems
            StopAllScreenEffects()
            ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', 0.0)
            
            -- Framework specific status removal
            if GetResourceState('qb-ambulancejob') == 'started' then
                TriggerEvent('hospital:client:Revive') -- This is a bit aggressive, but ensures no bleeding
            end
            
            -- Wasabi Ambulance specific clear
            if GetResourceState('wasabi_ambulance') == 'started' then
                exports.wasabi_ambulance:clearPlayerInjury(false)
                exports.wasabi_ambulance:disableKnockoutLoop(true)
            end
        end
        Wait(1000)
    end
end)

RegisterNetEvent('gangwar_event:client:forceRevive', function()
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    NetworkResurrectLocalPlayer(coords.x, coords.y, coords.z, GetEntityHeading(ped), true, false)
    SetEntityHealth(ped, 200)
    ClearPedBloodDamage(ped)
end)

RegisterNetEvent('gangwar_event:client:teleport', function(coords, heading)
    local ped = PlayerPedId()
    SetEntityCoords(ped, coords.x, coords.y, coords.z, false, false, false, true)
    SetEntityHeading(ped, heading)
end)

RegisterNetEvent('gangwar_event:client:setMovementDisabled', function(state)
    movementDisabled = state
    if state then
        Citizen.CreateThread(function()
            while movementDisabled do
                DisableControlAction(0, 30, true) -- MoveLeftRight
                DisableControlAction(0, 31, true) -- MoveUpDown
                DisableControlAction(0, 32, true) -- MoveUp
                DisableControlAction(0, 33, true) -- MoveDown
                DisableControlAction(0, 34, true) -- MoveLeft
                DisableControlAction(0, 35, true) -- MoveRight
                DisableControlAction(0, 24, true) -- Attack
                DisableControlAction(0, 257, true) -- Attack2
                DisableControlAction(0, 25, true) -- Aim
                DisableControlAction(0, 263, true) -- Melee Attack 1
                DisableControlAction(0, 45, true) -- Reload
                DisableControlAction(0, 22, true) -- Jump
                DisableControlAction(0, 44, true) -- Cover
                DisableControlAction(0, 37, true) -- Select Weapon
                Wait(0)
            end
        end)
    end
end)

-- Handle countdown
RegisterNetEvent('gangwar_event:client:startCountdown', function()
    local seconds = Config.CountdownSeconds
    while seconds > 0 do
        SendNUIMessage({
            action = 'startCountdown',
            seconds = seconds
        })
        Wait(1000)
        seconds = seconds - 1
    end
    
    -- Send "GO!"
    SendNUIMessage({
        action = 'startCountdown',
        seconds = "GO!"
    })
    
    -- Wait 1 second before hiding
    Wait(1000)
    
    SendNUIMessage({
        action = 'startCountdown',
        seconds = 0
    })
end)

-- Scoreboard and Kill Feed will be handled via NUI
RegisterNetEvent('gangwar_event:client:updateScore', function(t1_name, t1_score, t2_name, t2_score)
    SendNUIMessage({
        action = 'updateScore',
        t1_name = t1_name,
        t1_score = t1_score,
        t2_name = t2_name,
        t2_score = t2_score
    })
end)

RegisterNetEvent('gangwar_event:client:showKillFeed', function(killerName, victimName, weaponLabel)
    SendNUIMessage({
        action = 'addKill',
        killer = killerName,
        victim = victimName,
        weapon = weaponLabel
    })
end)

RegisterNetEvent('gangwar_event:client:toggleUI', function(state)
    inEvent = state
    SendNUIMessage({
        action = 'toggleUI',
        state = state
    })
end)

-- Listen for death to report kills
AddEventHandler('gameEventTriggered', function(event, data)
    if event == "CEventNetworkEntityDamage" then
        local victim = data[1]
        local killer = data[2]
        local isFatal = data[6] == 1 or data[4] == 1 or IsEntityDead(victim)

        if isFatal and victim == PlayerPedId() then
            local killerServerId = 0
            if IsEntityAPed(killer) and IsPedAPlayer(killer) then
                killerServerId = GetPlayerServerId(NetworkGetPlayerIndexFromPed(killer))
            end
            
            TriggerServerEvent('gangwar_event:server:playerKilled', killerServerId)
        end
    end
end)
