local currentStore = nil
local safeUnlocked = false
local currentCode = nil

local function playAnimationWhileProgress(ped, animDict, animName, duration)
    CreateThread(function()
        RequestAnimDict(animDict)
        while not HasAnimDictLoaded(animDict) do Wait(10) end
        local endTime = GetGameTimer() + duration
        while GetGameTimer() < endTime do
            if not IsEntityPlayingAnim(ped, animDict, animName, 3) then
                TaskPlayAnim(ped, animDict, animName, 3.0, -1, -1, 1, 0, false, false, false)
            end
            Wait(100)
        end
        ClearPedTasks(ped)
    end)
end

RegisterNetEvent('slavic:client:startRegister', function(storeId)
    lib.callback('slavic:server:hasLockpick', false, function(hasItem)
        if not hasItem then
            lib.notify({description = "You need a lockpick"})
            return
        end

        local ped = PlayerPedId()
        currentStore = storeId

        RequestAnimDict("anim@heists@ornate_bank@grab_cash")
        while not HasAnimDictLoaded("anim@heists@ornate_bank@grab_cash") do Wait(10) end
        TaskPlayAnim(ped, "anim@heists@ornate_bank@grab_cash", "grab", 3.0, -1, -1, 1, 0, false, false, false)

        if lib.progressBar({
            duration = Config.RegisterTime * 1000,
            label = "Robbing Register...",
            canCancel = false
        }) then
            if Config.RemoveOnUse then
                TriggerServerEvent('slavic:server:removeLockpick')
            end

            TriggerServerEvent('slavic:server:finishRegister', storeId)
        end

        ClearPedTasks(ped)
    end)
end)

RegisterNetEvent('slavic:client:allowSafe', function(storeId)
    safeUnlocked = true
end)

RegisterNetEvent('slavic:client:receiveCode', function(code)
    currentCode = code
    lib.notify({description = "Safe Code: " .. code})
end)

CreateThread(function()
    for i, store in ipairs(Config.Stores) do

        -- Register props
        for _, regCoords in ipairs(store.registerProps) do
            exports.ox_target:addSphereZone({
                coords = regCoords,
                radius = 1.0,
                options = {
                    {
                        label = 'Rob Register',
                        onSelect = function()
                            TriggerServerEvent('slavic:server:canRob', i)
                        end
                    }
                }
            })
        end

        exports.ox_target:addSphereZone({
            coords = store.codeLocation,
            radius = 1.0,
            options = {
                {
                    label = 'Search for Code',
                    onSelect = function()
                        if not safeUnlocked then
                            lib.notify({description = "Rob the register first"})
                            return
                        end
                        TriggerServerEvent('slavic:server:getCode', i)
                    end
                }
            }
        })

        exports.ox_target:addSphereZone({
            coords = store.safeLocation,
            radius = 1.0,
            options = {
                {
                    label = 'Open Safe',
                    onSelect = function()
                        if not safeUnlocked then
                            lib.notify({description = "Rob the register first"})
                            return
                        end

                        local input = lib.inputDialog('Enter Safe Code', {'Code'})
                        if input and input[1] == currentCode then
                            local ped = PlayerPedId()

                            playAnimationWhileProgress(ped, "anim@heists@ornate_bank@grab_cash", "grab", Config.SafeTime * 1000)

                            if lib.progressBar({
                                duration = Config.SafeTime * 1000,
                                label = "Opening Safe...",
                                canCancel = false
                            }) then
                                TriggerServerEvent('slavic:server:finishSafe', i)
                            end
                        else
                            lib.notify({description = "Wrong code"})
                        end
                    end
                }
            }
        })
    end
end)
