
---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local dispatch = apiShCfg.dispatch

local apiShEnums = shApi.Enums
local dispatchTypes = apiShEnums.DispatchTypes

if dispatch ~= dispatchTypes.rec then
    return
end

---@type RecUtils.Server.Modules.Dispatch
---@diagnostic disable-next-line: missing-fields
local REC_DISPATCH = {}

function REC_DISPATCH:call(config)

    if GetResourceState("rec_dispatch") ~= "started" then
        return false
    end

    local id = exports.rec_dispatch:createAlert({
        code = config.code,
        codeName = config.codeName,
        title = config.title,
        message = config.msg,
        description = config.description,
        coords = config.coords,
        radius = config.radius,
        duration = config.duration,
        jobs = config.jobs,
        priority = config.priority,
        blip = {
            label = config.spriteLabel,
            sprite = config.sprite,
            color = config.spriteColor,
            scale = config.spriteScale,
        },
        sound = config.soundName ~= nil and { name = config.soundName, set = config.soundDict, } or nil,
        icon = config.icon,
        iconColor = config.iconColor,
    })

    return id ~= nil
end

return REC_DISPATCH
