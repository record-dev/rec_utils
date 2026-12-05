
---@type RecLib.Shared.API
local shApi = require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local bankType = apiShCfg.bank

local apiShEnums = shApi.Enums
local bankTypes = apiShEnums.BankTypes

if bankType ~= bankTypes.tgg then
    return
end

local tgg_Banking = exports["tgg-banking"]

---@type RecUtils.Server.Modules.Bank
---@diagnostic disable-next-line: missing-fields
local TGG_BANKING = {}

function TGG_BANKING:getAccount(society)
    return {
        money = tgg_Banking:GetSocietyAccountMoney(society) or 0,
    }
end

return TGG_BANKING
