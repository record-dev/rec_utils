
---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local bankType = apiShCfg.bank

local apiShEnums = shApi.Enums
local bankTypes = apiShEnums.BankTypes

if bankType ~= bankTypes.qb then
    return
end

local qb_Banking = exports["qb-banking"]

---@type RecUtils.Server.Modules.Bank
---@diagnostic disable-next-line: missing-fields
local QB_BANKING = {}

function QB_BANKING:getAccount(society)
    return {
        money = qb_Banking:GetAccountBalance(society) or 0,
    }
end

return QB_BANKING
