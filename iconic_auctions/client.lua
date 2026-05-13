CreateThread(function()
    local blip = AddBlipForCoord(Config.Main.BlipCoords)

    SetBlipSprite(blip, 225)
    SetBlipDisplay(blip, 4)
    SetBlipScale(blip, 0.5) 
    SetBlipColour(blip, 8) 
    SetBlipAsShortRange(blip, true) 

    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Car Auctions") 
    EndTextCommandSetBlipName(blip)
end)

local auctionData = {
    currentPrice = 0,
    minPrice = 0,
    step = 0,
    lastBet = 0
}

local radius = 15.0
local centralCoords = vector3(Config.Main.AuctionCoords)
local notifiedPlayers = {}
local auctionGoingOn = false
local youStarted = false
local inZone = false

-- Events
RegisterNetEvent('setauctionData', function(a)
    auctionData = a
end)

RegisterNetEvent('auctionGoingOn', function(a)
    auctionGoingOn = a
    Wait(100)
    startAuctionLoop()
end)

RegisterNetEvent('stopAuction', function(name)
    auctionGoingOn = false
    auctionData = {
        currentPrice = 0,
        minPrice = 0,
        step = 0,
        lastBet = 0
    }

    PlayMissionCompleteAudio("FRANKLIN_BIG_01")

    SendNUIMessage({
        action = 'sold',
        name = name
    })
    SendNUIMessage({
        action = 'hideAuction',
    })
end)

RegisterNetEvent('showUI', function(avatar, name, price)
    SendNUIMessage({
        action = 'showAuction',
        avatar = avatar,
        name = name,
        price = price
    })

    if avatar then
        SendNUIMessage({
            action = 'info',
            name = name,
            price = price
        })
    end
end)

RegisterNetEvent('showBet', function(amount, id)
    displayBet(amount, id)
end)

-- Functions
function showUI(avatar, name, price, clearname, clearprice, plate)
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)

    local players = GetActivePlayers()
    local nearbyPlayers = {}

    for _, playerId in ipairs(players) do
        local targetPed = GetPlayerPed(playerId)
        local targetCoords = GetEntityCoords(targetPed)

        if #(centralCoords - targetCoords) <= radius then
            table.insert(nearbyPlayers, GetPlayerServerId(playerId))
        end
    end

    if #nearbyPlayers > 0 then
        TriggerServerEvent("showUI", nearbyPlayers, avatar, name, price, clearname, clearprice, plate)
    else
    end
end

function getDistance(coords1, coords2)
    return #(coords1 - coords2)
end

function startAuctionLoop()
    while auctionGoingOn do
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)

        if #(playerCoords - centralCoords) <= radius then
            if not inZone then
                inZone = true
                showUI()
            end

            if IsControlJustReleased(0, 191) then
                local input = lib.inputDialog(Config.Clientlabels.yourBid, {
                    {
                        type = 'number',
                        label = Config.Clientlabels.amount,
                        description = Config.Clientlabels.amountDescription,
                        required = true,
                        default = auctionData.currentPrice,
                        min = auctionData.currentPrice,
                        step = auctionData.step,
                    },
                })

                if input then
                    ESX.TriggerServerCallback('canBet', function(can)
                        if can then
                            showUI(true, ESX.PlayerData.firstName .. ' ' .. ESX.PlayerData.lastName, input[1])
                            TriggerServerEvent('showBet', tonumber(input[1]), PlayerPedId())
                        end
                    end, input[1])
                end
            end
        else
            if inZone then
                SendNUIMessage({ action = 'hideAuction' })
                inZone = false
            end
        end

        Wait(0)
    end
end

function displayBet(amount, id)
    local playerCoords = GetEntityCoords(PlayerPedId())

    if #(playerCoords - centralCoords) <= radius then
        local screenW, screenH = GetActiveScreenResolution()
        local dui = {
            txdName = "bet_dui",
            txtName = "bet_dui_texture",
            txd = CreateRuntimeTxd("bet_dui"),
            loaded = false,
        }

        dui.DuiObject = CreateDui("nui://iconic_auctions/html/index.html", screenW, screenH)
        CreateRuntimeTextureFromDuiHandle(dui.txd, dui.txtName, GetDuiHandle(dui.DuiObject))
        local a = 0 
        Citizen.CreateThread(function()
            while true do

                if not dui.DuiObject then
                    return
                end
                local coords = getcoords(id)
                if not coords then
                    return
                end

                SendDuiMessage(dui.DuiObject, json.encode({
                    action = 'showBet',
                    amount = amount
                }))

                local onScreen, screenX, screenY = GetScreenCoordFromWorldCoord(coords.x, coords.y, coords.z + 1.4)
                if onScreen then
                    if dui.txdName and dui.txtName then
                        DrawSprite(dui.txdName, dui.txtName, screenX, screenY + 0.1, 0.45, 0.45, 0, 255, 255, 255, 500)
                    else
                    end
                end

                a = a + 1

                if a == 300 then
                    break
                end

                Wait(10)
            end
        end)
    end
end

function getcoords(id)
    local playerId = GetPlayerFromServerId(tonumber(id))
    if playerId ~= -1 then
        local playerPed = GetPlayerPed(playerId)
        return GetEntityCoords(playerPed)
    else
    end
end

-- qTarget Configuration
exports.qtarget:AddBoxZone("Auction", Config.Main.AuctionCoords, 0.45, 0.35, {
    name = "Auction",
    heading = 11.0,
    debugPoly = false,
    minZ = 4.77834,
    maxZ = 6.87834,
}, {
    options = {
        {
            action = function()
                local input = lib.inputDialog(Config.Clientlabels.auctionCreator, {
                    {type = 'input', label = Config.Clientlabels.vehiclePlate, description = Config.Clientlabels.vehiclePlateDescription, required = true},
                    {type = 'number', label = Config.Clientlabels.startingPrice, description = Config.Clientlabels.startingPriceDescription, required = true},
                    {type = 'number', label = Config.Clientlabels.raiseAmount, description = Config.Clientlabels.raiseAmountDescription, required = true},
                })

                if input then
                    ESX.TriggerServerCallback('checkPlate', function(can)
                        if can then
                            TriggerServerEvent('startAuction')
                            showUI(false, Config.Clientlabels.startingPriceUI .. input[2], Config.Clientlabels.raiseUI .. input[3], input[2], input[3], input[1])
                            youStarted = true
                        end
                    end, input[1])
                end
            end,
            icon = "fas fa-sign-in-alt",
            label = Config.Clientlabels.startAuction,
            canInteract = function()
                return not auctionGoingOn
            end,
        },
        {
            action = function()
                ESX.ShowNotification(Config.Clientlabels.auctionWon .. auctionData.lastBet)
                TriggerServerEvent('stopAuction')
                youStarted = false
            end,
            icon = "fas fa-sign-in-alt",
            label = Config.Clientlabels.stopAuction,
            canInteract = function()
                return youStarted
            end,
        },
    },
    distance = 3.5
})
