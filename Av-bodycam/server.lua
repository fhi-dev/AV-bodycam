
QBCore = exports['qb-core']:GetCoreObject()

QBCore.Functions.CreateUseableItem("bodycam", function(source)
    TriggerClientEvent("qb-bodycam:client:useBodycam", source)
end)