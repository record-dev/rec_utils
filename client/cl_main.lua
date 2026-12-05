
---@type RecUtils.Shared.Events
local events = require "@rec_utils.shared.sh_event"

---@type RecUtils.Client.Api
local clUtilsApi = require "@rec_utils.client.cl_api"

RegisterNetEvent(events.client.kill, function (...)
    SetEntityHealth(cache.ped, 0)
end)

RegisterNetEvent(events.client.clothingOpenMenu, function (fullCustomization)
    clUtilsApi.Clothing:openMenu(nil, fullCustomization)
end)

RegisterNetEvent(events.client.clothingLoadOutfit, function (clothingData)
    if clothingData ~= nil then
        clUtilsApi.Clothing:setClothing(clothingData)
    end
end)