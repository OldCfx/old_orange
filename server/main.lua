local webhook = ""

local function sendDiscordLog(title, description, color)
    if not webhook or webhook == '' then return end

    local embed = {
        {
            ["color"] = color or 56108,
            ["title"] = title,
            ["description"] = description,
            ["footer"] = {
                ["text"] = os.date('%d/%m/%Y %H:%M:%S')
            }
        }
    }

    PerformHttpRequest(webhook, function(err, text, headers) end, 'POST',
        json.encode({ username = 'OldXBlunt', embeds = embed, avatar_url = 'https://i.goopics.net/sek245.png' }),
        { ['Content-Type'] = 'application/json' })
end


ESX.RegisterServerCallback('old_orange:checkTool', function(source, cb)
    local xPlayer = ESX.GetPlayerFromId(source)
    local item = xPlayer.getInventoryItem(Config.ToolName)

    if item and item.count > 0 then
        cb(true)
    else
        cb(false)
    end
end)

RegisterNetEvent('old_orange:buyTool', function()
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)

    if xPlayer.getMoney() >= Config.ToolPrice then
        if xPlayer.canCarryItem(Config.ToolName, 1) then
            xPlayer.removeMoney(Config.ToolPrice)
            xPlayer.addInventoryItem(Config.ToolName, 1)
            xPlayer.showNotification('Vous avez achete un rateau.')
            sendDiscordLog('Achat de râteau',
                GetPlayerName(src) .. ' a acheté un râteau pour ' .. Config.ToolPrice .. '$', 56108)
        else
            xPlayer.showNotification('Votre inventaire est plein.')
        end
    else
        xPlayer.showNotification('Vous n\'avez pas assez d\'argent.')
    end
end)

RegisterNetEvent('old_orange:giveOrange', function(coords)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local playerPed = GetPlayerPed(src)
    local playerCoords = GetEntityCoords(playerPed)
    local dist = #(playerCoords - coords)
    local tool = xPlayer.getInventoryItem(Config.ToolName)

    if dist < 5.0 then
        if tool and tool.count > 0 then
            local amount = math.random(Config.MinReward, Config.MaxReward)

            if xPlayer.canCarryItem(Config.ItemName, amount) then
                xPlayer.addInventoryItem(Config.ItemName, amount)
                xPlayer.showNotification('Vous avez recolte ' .. amount .. ' oranges.')
                sendDiscordLog('Récolte d\'oranges',
                    GetPlayerName(src) .. ' a récolté ' .. amount .. ' oranges.', 56108)
            else
                xPlayer.showNotification('Votre inventaire n\'a pas la place pour cette quantite.')
            end
        else
            DropPlayer(src, 'Exploit old_orange')
        end
    else
        DropPlayer(src, 'Exploit old_orange')
    end
end)

RegisterNetEvent('old_orange:sellOrange', function()
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local item = xPlayer.getInventoryItem(Config.ItemName)

    if item.count > 0 then
        local totalReward = item.count * Config.SellPrice
        xPlayer.removeInventoryItem(Config.ItemName, item.count)
        xPlayer.addMoney(totalReward)
        xPlayer.showNotification('Vous avez vendu ' .. item.count .. ' oranges pour ' .. totalReward .. '$')
        sendDiscordLog('Vente d\'oranges',
            GetPlayerName(src) .. ' a vendu ' .. item.count .. ' oranges pour ' .. totalReward .. '$', 56108)
    else
        xPlayer.showNotification('Vous n\'avez pas d\'oranges a vendre.')
    end
end)
