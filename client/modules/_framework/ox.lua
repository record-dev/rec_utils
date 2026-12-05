
---[[
---     Support OX_CORE
---]]

---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local framework = apiShCfg.framework

local apiShEnums = shApi.Enums
local frameworkTypes = apiShEnums.FrameworkTypes

if framework ~= frameworkTypes.ox then
    return
end

---@type RecUtils.Client.Modules.Framework
---@diagnostic disable-next-line: missing-fields
local OX = {}

function OX:setOnPlayerLoaded(onPlayerLoaded)
    RegisterNetEvent("ox:playerLoaded", function (...)
        onPlayerLoaded()
    end)
end

function OX:setOnPlayerUnLoaded(onPlayerUnLoaded)
    RegisterNetEvent("ox:playerLogout", function (...)
        onPlayerUnLoaded()
    end)
end

return OX
