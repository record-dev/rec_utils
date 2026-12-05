
---@class RecUtils.Shared.Enum
local enum = {}

---@enum RecUtils.Shared.Enum.Status
enum.status = {
    default = "default",
}

---@enum RecUtils.Shared.Enum.PlaceEntityTypes
enum.placeentityTypes = {
    object = "object",
    ped = "ped",
    vehicle = "vehicle",
}

---@enum RecUtils.Shared.Enum.GarageVehicleStates
enum.garageVehicleStates = {
    out = "out",
    stored = "stored",
    impounded = "impounded",
}



return enum