
---[[
---     Support rec_core
---     read from the player metadata, a missing key hides the gauge
---]]

---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local framework = apiShCfg.framework

local apiShEnums = shApi.Enums
local frameworkTypes = apiShEnums.FrameworkTypes

if framework ~= frameworkTypes.rec then
    return
end

local rec_core = exports.rec_core

---@type RecUtils.Client.Modules.Status
---@diagnostic disable-next-line: missing-fields
local REC = {}

function REC:get(name)

    if rec_core:isLoaded() == false then
        return nil
    end

    return tonumber(rec_core:getMetadata(name))
end

return REC
