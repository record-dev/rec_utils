
---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local notify = apiShCfg.notify

local apiShEnums = shApi.Enums
local notifyTypes = apiShEnums.NotifyTypes

if notify ~= notifyTypes.ox then
    return
end

---@type RecUtils.Server.Modules.Notify
---@diagnostic disable-next-line: missing-fields
local OX_NOTIFY = {}

function OX_NOTIFY:trigger(playerId, notifyType, title, msg, duration, playSound)
    TriggerClientEvent('ox_lib:notify', playerId, {
        type = notifyType,
        title = title,
        description = msg,
        duration = duration,
        sound = (function ()
            return playSound == true and {
                set = "HUD_FRONTEND_DEFAULT_SOUNDSET",
                name = "SELECT",
            } or nil
        end)(),
    })
    return true
end

return OX_NOTIFY