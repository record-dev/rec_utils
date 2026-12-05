
---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local medical = apiShCfg.medical

local apiShEnums = shApi.Enums
local medicalTypes = apiShEnums.MedicalTypes

if medical ~= medicalTypes.rec then
    return
end

---@type RecUtils.Client.Modules.Medical
---@diagnostic disable-next-line: missing-fields
local REC_MEDICAL = {}

function REC_MEDICAL:isLastStand()
    return exports.rec_medical:isLastStand() == true
end

function REC_MEDICAL:isDead()
    return exports.rec_medical:isDead() == true
end

function REC_MEDICAL:kill()
    return exports.rec_medical:kill() == true
end

return REC_MEDICAL
