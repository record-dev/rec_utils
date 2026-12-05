
---[[
---     Support rec_core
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

---@type RecUtils.Client.Modules.Framework
---@diagnostic disable-next-line: missing-fields
local REC = {}

function REC:setOnPlayerLoaded(onPlayerLoaded)
    AddEventHandler("rec_core:client:onPlayerLoaded", function (...)
        onPlayerLoaded()
    end)
end

function REC:setOnPlayerUnLoaded(onPlayerUnLoaded)
    AddEventHandler("rec_core:client:onPlayerUnloaded", function (...)
        onPlayerUnLoaded()
    end)
end

return REC
