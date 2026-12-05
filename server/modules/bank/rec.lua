
---[[
---     Support rec_bank
---]]

---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local bankType = apiShCfg.bank

local apiShEnums = shApi.Enums
local bankTypes = apiShEnums.BankTypes

if bankType ~= bankTypes.rec then
    return
end

local recBank = exports.rec_bank

---@type RecUtils.Server.Modules.Bank
---@diagnostic disable-next-line: missing-fields
local REC_BANKING = {}

function REC_BANKING:getAccount(society)

    ---@type number
    local money = recBank:getAccount(society)

    return {
        money = type(money) == "number" and money or 0,
    }
end

return REC_BANKING
