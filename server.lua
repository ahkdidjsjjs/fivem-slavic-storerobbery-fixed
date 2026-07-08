local storeCooldowns = {}
local playerCooldowns = {}

local activeCodes = {}
local unlockedSafes = {}

local function giveLoot(src, lootTable)
    local money = math.random(lootTable.money.min, lootTable.money.max)
    if money > 0 then
        exports.ox_inventory:AddItem(src, 'money', money)
    end

    local itemsGiven = {}
    if lootTable.items then
        for _, v in pairs(lootTable.items) do
            if math.random(1,100) <= v.chance then
                exports.ox_inventory:AddItem(src, v.item, 1)
                table.insert(itemsGiven, {name = v.item, amount = 1})
            end
        end
    end
    return money, itemsGiven
end


local function logToDiscord(playerId, playerName, discordId, storeName, money, items)
    if not Config.DiscordWebhook or Config.DiscordWebhook == "" then return end

    local itemsString = ""
    for _, item in ipairs(items) do
        itemsString = itemsString .. item.name .. " x" .. item.amount .. "\n"
    end
    if itemsString == "" then itemsString = "None" end

    local embeds = {{
        title = "Store Robbery Log",
        color = 16711680,
        fields = {
            {name = "Player Name", value = playerName, inline = true},
            {name = "Player ID", value = tostring(playerId), inline = true},
            {name = "Discord ID", value = discordId or "N/A", inline = true},
            {name = "Store", value = storeName, inline = true},
            {name = "Money Gained", value = "$" .. tostring(money), inline = true},
            {name = "Items Gained", value = itemsString, inline = false},
            {name = "Time", value = os.date("%Y-%m-%d %H:%M:%S"), inline = false}
        }
    }}

    PerformHttpRequest(Config.DiscordWebhook, function(err, text, headers) end, 'POST', json.encode({username = "StoreRobBot", embeds = embeds}), { ['Content-Type'] = 'application/json' })
end

lib.callback.register('slavic:server:hasLockpick', function(source)
    local count = exports.ox_inventory:Search(source, 'count', Config.LockpickItem)
    return count and count > 0
end)

RegisterNetEvent('slavic:server:removeLockpick', function()
    exports.ox_inventory:RemoveItem(source, Config.LockpickItem, 1)
end)

RegisterNetEvent('slavic:server:canRob', function(storeId)
    local src = source

    if storeCooldowns[storeId] and os.time() < storeCooldowns[storeId] then
        TriggerClientEvent('ox_lib:notify', src, {description = 'Store recently robbed'})
        return
    end

    if playerCooldowns[src] and os.time() < playerCooldowns[src] then
        TriggerClientEvent('ox_lib:notify', src, {description = 'You must wait before robbing again'})
        return
    end

    TriggerClientEvent('slavic:client:startRegister', src, storeId)
end)

RegisterNetEvent('slavic:server:finishRegister', function(storeId)
    local src = source
    local store = Config.Stores[storeId]

    storeCooldowns[storeId] = os.time() + Config.StoreCooldown
    playerCooldowns[src] = os.time() + Config.PlayerCooldown

    local money, items = giveLoot(src, Config.RegisterLoot)

    local playerName = GetPlayerName(src)
    local identifiers = GetPlayerIdentifiers(src)
    local discordId
    for _, id in ipairs(identifiers) do
        if string.find(id, "discord:") then
            discordId = id
            break
        end
    end
    logToDiscord(src, playerName, discordId, store.name, money, items)

    local code = tostring(math.random(1000, 9999))
    activeCodes[storeId] = code
    unlockedSafes[src] = storeId

    TriggerClientEvent('slavic:client:allowSafe', src, storeId)

    TriggerEvent('slavic:server:dispatch', GetEntityCoords(GetPlayerPed(src)))
end)

RegisterNetEvent('slavic:server:getCode', function(storeId)
    local src = source
    if unlockedSafes[src] ~= storeId then return end
    TriggerClientEvent('slavic:client:receiveCode', src, activeCodes[storeId])
end)


RegisterNetEvent('slavic:server:finishSafe', function(storeId)
    local src = source
    local store = Config.Stores[storeId]

    local money, items = giveLoot(src, Config.SafeLoot)

    local playerName = GetPlayerName(src)
    local identifiers = GetPlayerIdentifiers(src)
    local discordId
    for _, id in ipairs(identifiers) do
        if string.find(id, "discord:") then
            discordId = id
            break
        end
    end
    logToDiscord(src, playerName, discordId, store.name, money, items)

    activeCodes[storeId] = nil
    unlockedSafes[src] = nil
end)

RegisterNetEvent('slavic:server:dispatch', function(coords)
    if Config.Dispatch == "ps" then
        TriggerEvent('ps-dispatch:server:notify', {
            message = "Store Robbery",
            coords = coords
        })
    else
        TriggerEvent('cd_dispatch:AddNotification', {
            job_table = {'police'},
            coords = coords,
            title = 'Store Robbery'
        })
    end
end)
