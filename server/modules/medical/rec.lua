
---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local medical = apiShCfg.medical

local apiShEnums = shApi.Enums
local medicalTypes = apiShEnums.MedicalTypes

if medical ~= medicalTypes.rec then
    return
end

---@type RecUtils.Server.Modules.Medical
---@diagnostic disable-next-line: missing-fields
local REC_MEDICAL = {}

function REC_MEDICAL:revive(playerId)
    return exports.rec_medical:revive(playerId) == true
end

function REC_MEDICAL:kill(playerId)
    return exports.rec_medical:kill(playerId) == true
end

function REC_MEDICAL:isLastStand(playerId)
    return exports.rec_medical:isLastStand(playerId) == true
end

function REC_MEDICAL:isDead(playerId)
    return exports.rec_medical:isDead(playerId) == true
end

return REC_MEDICAL
