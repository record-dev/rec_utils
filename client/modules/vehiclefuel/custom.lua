
---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local vehiclefuel = apiShCfg.vehiclefuel

local apiShEnums = shApi.Enums
local vehiclefuelTypes = apiShEnums.VehiclefuelTypes

if vehiclefuel ~= vehiclefuelTypes.custom then
    return
end

-- local custom_fuel = exports["cdn-fuel"]

---@type RecUtils.Client.Modules.VehicleFuel
---@diagnostic disable-next-line: missing-fields
local CUSTOM_FUEL = {}

function CUSTOM_FUEL:getFuel(vehicle)
    -- return custom_fuel:GetFuel(vehicle)

    -- no fuel script, return the native value
    return GetVehicleFuelLevel(vehicle)
end

function CUSTOM_FUEL:setFuel(vehicle, fuel)
    -- return custom_fuel:SetFuel(vehicle, fuel)

    -- no fuel script, write it through the native directly
    SetVehicleFuelLevel(vehicle, fuel + 0.0)
    return true
end

return CUSTOM_FUEL