
---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local nametag = apiShCfg.nametag

local apiShEnums = shApi.Enums
local nametagTypes = apiShEnums.NameTagTypes

if nametag ~= nametagTypes.rec then
    return
end

---@type RecUtils.Server.Modules.NameTag
---@diagnostic disable-next-line: missing-fields
local REC_NAMETAG = {}

function REC_NAMETAG:setTitle(playerId, title)
    return exports.rec_nametag:setTitle(playerId, title) == true
end

function REC_NAMETAG:getTitle(playerId)
    return exports.rec_nametag:getTitle(playerId)
end

function REC_NAMETAG:getIsVisible(playerId)
    return exports.rec_nametag:getIsVisible(playerId) == true
end

function REC_NAMETAG:setVisible(playerId, visible)
    return exports.rec_nametag:setVisible(playerId, visible) == true
end

function REC_NAMETAG:getNameTag(playerId)
    return exports.rec_nametag:getNameTag(playerId)
end

return REC_NAMETAG
