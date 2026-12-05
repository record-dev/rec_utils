
---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local notify = apiShCfg.notify

local apiShEnums = shApi.Enums
local notifyTypes = apiShEnums.NotifyTypes

if notify ~= notifyTypes.rec then
    return
end

---@type RecUtils.Server.Modules.Notify
---@diagnostic disable-next-line: missing-fields
local REC_NOTIFY = {}

function REC_NOTIFY:trigger(playerId, notifyType, title, msg, duration, playSound)
    -- the rec_notify toast, the sound per type comes from its config
    exports.rec_notify:notify(playerId, {
        type        = notifyType,
        title       = title,
        description = msg,
        duration    = duration,
        playSound   = playSound,
    })
    return true
end

return REC_NOTIFY
