local points = {}
local sellPed = nil
local buyPed = nil
local treeCooldowns = {}

Citizen.CreateThread(function()
    local model = GetHashKey(Config.SellPed.model)
    RequestModel(model)

    while not HasModelLoaded(model) do
        Wait(0)
    end

    sellPed = CreatePed(4, model, Config.SellPed.coords.x, Config.SellPed.coords.y, Config.SellPed.coords.z,
        Config.SellPed.coords.w, false, true)
    FreezeEntityPosition(sellPed, true)
    SetEntityInvincible(sellPed, true)
    SetBlockingOfNonTemporaryEvents(sellPed, true)

    local buyModel = GetHashKey(Config.BuyPed.model)
    RequestModel(buyModel)

    while not HasModelLoaded(buyModel) do
        Wait(0)
    end

    buyPed = CreatePed(4, buyModel, Config.BuyPed.coords.x, Config.BuyPed.coords.y, Config.BuyPed.coords.z,
        Config.BuyPed.coords.w, false, true)
    FreezeEntityPosition(buyPed, true)
    SetEntityInvincible(buyPed, true)
    SetBlockingOfNonTemporaryEvents(buyPed, true)
end)

local sellPoint = lib.points.new({
    coords = vec3(Config.SellPed.coords.x, Config.SellPed.coords.y, Config.SellPed.coords.z),
    distance = 2,

})

function sellPoint:nearby()
    ESX.ShowHelpNotification('Appuyez sur ~INPUT_CONTEXT~ pour vendre vos oranges')

    if IsControlJustReleased(0, 38) then
        TriggerServerEvent('old_orange:sellOrange')
    end
end

local buyPoint = lib.points.new({
    coords = vec3(Config.BuyPed.coords.x, Config.BuyPed.coords.y, Config.BuyPed.coords.z),
    distance = 2,
})

function buyPoint:nearby()
    ESX.ShowHelpNotification('Appuyez sur ~INPUT_CONTEXT~ pour acheter un râteau')

    if IsControlJustReleased(0, 38) then
        TriggerServerEvent('old_orange:buyTool')
    end
end

for i = 1, #Config.Locations do
    local point = lib.points.new({
        coords = Config.Locations[i],
        distance = 2,
        treeId = i
    })

    function point:nearby()
        ESX.ShowHelpNotification('Appuyez sur ~INPUT_CONTEXT~ pour récolter des oranges')

        if IsControlJustReleased(0, 38) then
            if treeCooldowns[self.treeId] and (GetGameTimer() - treeCooldowns[self.treeId]) < Config.TreeCooldown then
                ESX.ShowNotification('Cet arbre n\'a plus d\'oranges pour le moment.')
            else
                ESX.TriggerServerCallback('old_orange:checkTool', function(hasTool)
                    if hasTool then
                        local isFarming = true

                        Citizen.CreateThread(function()
                            RequestNamedPtfxAsset("core")

                            while not HasNamedPtfxAssetLoaded("core") do
                                Wait(0)
                            end

                            Wait(Config.FarmDuration / 2)

                            if isFarming then
                                for j = 1, 3 do
                                    UseParticleFxAssetNextCall("core")
                                    StartParticleFxNonLoopedAtCoord("ent_col_tree_oranges", self.coords.x, self.coords.y,
                                        self.coords.z + 2.5, 0.0, 0.0, 0.0, 1.0, false, false, false)
                                    Wait(250)
                                end
                            end
                        end)

                        if lib.progressCircle({
                                duration = Config.FarmDuration,
                                label = 'Récolte en cours...',
                                useWhileDead = false,
                                canCancel = true,
                                disable = {
                                    car = true,
                                    move = true,
                                    combat = true,
                                },
                                anim = {
                                    dict = 'missfbi_s4mop',
                                    clip = 'clean_mop_left_player'
                                },
                                prop = {
                                    model = 'prop_tool_rake',
                                    bone = 18905,
                                    pos = vec3(0.260000, 0.600000, 0.000000),
                                    rot = vec3(86.000000, -18.000000, -12.000000)
                                },
                            }) then
                            isFarming = false
                            treeCooldowns[self.treeId] = GetGameTimer()
                            TriggerServerEvent('old_orange:giveOrange', self.coords)
                        else
                            isFarming = false
                        end
                    else
                        ESX.ShowNotification('Vous avez besoin d\'un râteau pour faire tomber les oranges.')
                    end
                end)
            end
        end
    end

    points[#points + 1] = point
end

AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        if sellPed then
            DeletePed(sellPed)
        end
        if buyPed then
            DeletePed(buyPed)
        end
    end
end)
