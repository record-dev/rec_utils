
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

---@type RecUtils.Client.Modules.Clothing
---@diagnostic disable-next-line: missing-fields
local REC_CLOTHING = {}

function REC_CLOTHING:getClothing()

    if isStarted() == false then
        return nil
    end

    return exports.rec_clothing:getPedAppearance(cache.ped)
end

-- a full appearance (model / head blend) changes the ped, anything else is an outfit
function REC_CLOTHING:setClothing(clothingData)

    if isStarted() == false or type(clothingData) ~= "table" then
        return false
    end

    if clothingData.model ~= nil or clothingData.headBlend ~= nil then
        exports.rec_clothing:setPlayerAppearance(clothingData)
        return true
    end

    return exports.rec_clothing:applyOutfit(clothingData) == true
end

function REC_CLOTHING:openMenu(cb, fullCustomization)

    if isStarted() == false then
        if cb ~= nil then
            cb(false)
        end
        return false
    end

    return exports.rec_clothing:openCustomization({
        preset = fullCustomization == true and "full" or "clothing",
    }, cb)
end

function REC_CLOTHING:saveOutfit(name)

    if isStarted() == false then
        return false
    end

    return exports.rec_clothing:saveOutfit(name) == true
end

function REC_CLOTHING:loadOutfit(name)

    if isStarted() == false then
        return false
    end

    return exports.rec_clothing:loadOutfit(name) == true
end

return REC_CLOTHING
