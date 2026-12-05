
---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local clothing = apiShCfg.clothing

local apiShEnums = shApi.Enums
local clothingTypes = apiShEnums.ClothingTypes

if clothing ~= clothingTypes.rec then
    return
end

---[[
---     rec_clothing is detected while it is installed, not only started, so every
---     call checks the state and does nothing while it is stopped.
---]]
---@return boolean
local function isStarted()
    return GetResourceState("rec_clothing") == "started"
end

---@type RecUtils.Server.Modules.Clothing
---@diagnostic disable-next-line: missing-fields
local REC_CLOTHING = {}

-- opens the editor on the target player for free, e.g. a tailor dressing a customer
function REC_CLOTHING:giveClothing(playerId, fullCustomization)

    if isStarted() == false then
        return false
    end

    return exports.rec_clothing:grantCustomization(playerId, {
        preset = fullCustomization == true and "full" or "clothing",
        free = true,
    }) == true
end

function REC_CLOTHING:saveOutfit(citizenId, name, clothingData)

    if isStarted() == false or citizenId == nil or name == nil or clothingData == nil then
        return false
    end

    return exports.rec_clothing:saveOutfit(citizenId, name, clothingData) == true
end

function REC_CLOTHING:loadOutfit(citizenId, name)

    if isStarted() == false or citizenId == nil or name == nil then
        return nil
    end

    return exports.rec_clothing:loadOutfit(citizenId, name)
end

function REC_CLOTHING:getOutfits(citizenId)

    if isStarted() == false or citizenId == nil then
        return {}
    end

    return exports.rec_clothing:getOutfits(citizenId) or {}
end

function REC_CLOTHING:deleteOutfit(citizenId, name)

    if isStarted() == false or citizenId == nil or name == nil then
        return false
    end

    return exports.rec_clothing:deleteOutfit(citizenId, name) == true
end

return REC_CLOTHING
