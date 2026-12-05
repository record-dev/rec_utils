
---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local inventory = apiShCfg.inventory

local apiShEnums = shApi.Enums
local invTypes = apiShEnums.InventoryTypes

if inventory ~= invTypes.custom then
    return
end

---@type RecUtils.Client.Modules.Inventory
---@diagnostic disable-next-line: missing-fields
local CUSTOM_INVENTORY = {}

function CUSTOM_INVENTORY:items(name)
    return nil
end

function CUSTOM_INVENTORY:getItemCount(item)
    return 0
end

function CUSTOM_INVENTORY:setIsBusy(isBusy)
    if isBusy == nil or type(isBusy) ~= "boolean" then
        return false
    end

    return false
end

function CUSTOM_INVENTORY:displayMetadata(labels)
    return false
end

return CUSTOM_INVENTORY