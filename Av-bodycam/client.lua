QBCore = exports['qb-core']:GetCoreObject()

local bodycamEnabled = false
local prop = nil

RegisterNetEvent('qb-bodycam:client:useBodycam', function()
    local ped = PlayerPedId()

    if bodycamEnabled then
        bodycamEnabled = false

        ClearPedTasks(ped)

        if prop and DoesEntityExist(prop) then
            DeleteEntity(prop)
            prop = nil
        end

        SendNUIMessage({
            action = "hide"
        })

        QBCore.Functions.Notify("تم إغلاق البودي كام", "error")
        return
    end

    bodycamEnabled = true

    QBCore.Functions.Progressbar("install_bodycam", "جاري تركيب البودي كام...", 5000, false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {
        animDict = "missheistdockssetup1clipboard@base",
        anim = "base",
        flags = 49,
    }, {}, {}, function()

        local playerName = GetPlayerName(PlayerId())

        SendNUIMessage({
            action = "show",
            name = playerName
        })

        QBCore.Functions.Notify("تم تشغيل البودي كام", "success")

    end, function()
        bodycamEnabled = false
        QBCore.Functions.Notify("تم الإلغاء", "error")
    end)
end)