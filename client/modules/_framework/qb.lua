
---[[
---     Support QBCORE
---]]

---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local framework = apiShCfg.framework

local apiShEnums = shApi.Enums
local frameworkTypes = apiShEnums.FrameworkTypes

if framework ~= frameworkTypes.qb then
    return
end

---@type RecUtils.Client.Modules.Framework
---@diagnostic disable-next-line: missing-fields
local QB = {}

function QB:setOnPlayerLoaded(onPlayerLoaded)
    AddEventHandler("QBCore:Client:OnPlayerLoaded", function (...)
        onPlayerLoaded()
    end)
end

function QB:setOnPlayerUnLoaded(onPlayerUnLoaded)
    AddEventHandler("qbx_core:client:playerLoggedOut", function ()
        onPlayerUnLoaded()
    end)
end

return QB