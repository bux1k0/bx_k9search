lib.locale()

lib.addCommand(bx.command, {
    help = 'Provede prohledání osoby (K9)',
}, function(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer or not lib.table.contains(bx.policeJobs, xPlayer.job.name) then
        lib.notify(source, { title = locale('k9_title'), description = locale('no_permission'), type = 'error' })
        return
    end

    local model = GetEntityModel(GetPlayerPed(source))
    local hasPed = false
    for i = 1, #bx.allowedPeds do
        if joaat(bx.allowedPeds[i]) == model then
            hasPed = true
            break
        end
    end

    if not hasPed then
        lib.notify(source, { title = locale('k9_title'), description = locale('no_ped'), type = 'error' })
        return
    end

    lib.callback.await('bx_k9search:client:openSearchMenu', source)
end)

lib.callback.register('bx_k9search:server:search', function(source, targetId)
    targetId = tonumber(targetId)
    if not targetId then return false end

    local model = GetEntityModel(GetPlayerPed(source))
    local ok = false
    for i = 1, #bx.allowedPeds do
        if joaat(bx.allowedPeds[i]) == model then ok = true end
    end
    if not ok then return false end

    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return false end
    if not lib.table.contains(bx.policeJobs, xPlayer.job.name) then return false end

    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then
        lib.notify(source, { title = locale('k9_title'), description = locale('player_missing'), type = 'error' })
        return false
    end

    local dist = #(GetEntityCoords(GetPlayerPed(source)) - GetEntityCoords(GetPlayerPed(targetId)))
    if dist > bx.searchDistance then
        lib.notify(source, { title = locale('k9_title'), description = locale('too_far'), type = 'error' })
        return false
    end

    local found = {}
    for i = 1, #bx.searchItems do
        local item = exports.ox_inventory:GetItem(targetId, bx.searchItems[i])
        if item and item.count > 0 then
            table.insert(found, item.label .. ' (x' .. item.count .. ')')
        end
    end

    if #found > 0 then
        lib.notify(source, { title = locale('k9_title'), description = locale('found_items', table.concat(found, ', ')), type = 'success' })
    else
        lib.notify(source, { title = locale('k9_title'), description = locale('found_none'), type = 'info' })
    end

    return true
end)
