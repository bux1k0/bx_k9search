lib.locale()

local nearbyPlayers = {}
local drawingArrows = false
local arrowMarker = lib.marker.new({ type = bx.arrow.type, coords = vector3(0.0, 0.0, 0.0), width = bx.arrow.size, height = bx.arrow.size, color = bx.arrow.color, bobUpAndDown = bx.arrow.bobUpAndDown, faceCamera = true })

CreateThread(function()
    while true do
        if not drawingArrows then
            Wait(500)
            goto continue
        end

        for i = 1, #nearbyPlayers do
            local target = nearbyPlayers[i]

            if DoesEntityExist(target.ped) then
                local headBone = GetPedBoneIndex(target.ped, 0x796E)
                arrowMarker.coords = GetWorldPositionOfEntityBone(target.ped, headBone) + vector3(0.0, 0.0, bx.arrow.height)
                arrowMarker:draw()
            end
        end

        Wait(0)
        ::continue::
    end
end)

local function openSearchMenu()
    local playerCoords = GetEntityCoords(cache.ped)
    nearbyPlayers = lib.getNearbyPlayers(playerCoords, bx.searchDistance)

    if #nearbyPlayers == 0 then
        lib.notify({ title = locale('k9_title'), description = locale('no_players_nearby'), type = 'error' })
        return
    end

    local options = {}
    for i = 1, #nearbyPlayers do
        local target = nearbyPlayers[i]
        options[#options + 1] = { label = GetPlayerName(target.id), icon = 'dog', args = { serverId = GetPlayerServerId(target.id) } }
    end

    lib.registerMenu({
        id = 'menu',
        title = locale('menu_title'),
        position = 'top-right',
        onClose = function()
            drawingArrows = false
        end,
        options = options
    }, function(_, _, args)
        drawingArrows = false
        ExecuteCommand("me čmuchá")

        if lib.progressCircle({
            duration = bx.smellDuration * 1000,
            position = 'bottom',
            useWhileDead = false,
            canCancel = true,
            disable = { car = true },
        }) then
            lib.callback.await('bx_k9search:server:search', false, args.serverId)
        end
    end)

    drawingArrows = true
    lib.showMenu('menu')
end

lib.callback.register('bx_k9search:client:openSearchMenu', function()
    openSearchMenu()
    return true
end)

lib.addKeybind({
    name = 'k9search',
    description = locale('keybind_description'),
    defaultKey = bx.Keybind,
    allowInPauseMenu = true,
    onPressed = function()
        openSearchMenu()
    end,
})
