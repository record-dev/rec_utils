
---@type RecLib.Server.API, RecLib.Shared.API
local svApi, shApi = require "@rec_lib.server.sv_api", require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config

---@class RecUtils.Server.Api
local api = {

    ---@type RecUtils.Server.Modules.Framework
    Framework = require ("@rec_utils.server.modules._framework." .. apiShCfg.framework),

    ---@type RecUtils.Server.Modules.Inventory
    Inventory = require ("@rec_utils.server.modules.inventory." .. apiShCfg.inventory),

    ---@type RecUtils.Server.Modules.Bank
    Bank = require ("@rec_utils.server.modules.bank." .. apiShCfg.bank),

    ---@type RecUtils.Server.Modules.Medical
    Medical = require ("@rec_utils.server.modules.medical." .. apiShCfg.medical),

    ---@type RecUtils.Server.Modules.Door
    Door = require ("@rec_utils.server.modules.door." .. apiShCfg.door),

    ---@type RecUtils.Server.Modules.VehicleKeys
    VehicleKeys = require ("@rec_utils.server.modules.vehiclekeys." .. apiShCfg.vehiclekeys ),

    Dispatch = {

        ---@type RecUtils.Server.Modules.Dispatch
        Dispatch = require ("@rec_utils.server.modules.dispatch." .. apiShCfg.dispatch),

        ---@type RecUtils.Server.modules.Dispatch.ConfigBuilder
        DispatchConfigBuilder = require "@rec_utils.server.modules.dispatch._configBuilder",
    },

    ---@type RecUtils.Server.Modules.Notify
    Notify = require ("@rec_utils.server.modules.notify." .. apiShCfg.notify),

    ---@type RecUtils.Server.Modules.Clothing
    Clothing = require ("@rec_utils.server.modules.clothing." .. apiShCfg.clothing),

    ---@type RecUtils.Server.Modules.Garage
    Garage = require ("@rec_utils.server.modules.garage." .. apiShCfg.garage),

    ---@type RecUtils.Server.Modules.NameTag
    NameTag = require ("@rec_utils.server.modules.nametag." .. apiShCfg.nametag),

    WebHook = {

        ---@type RecUtils.Server.Modules.WebHook.WebHook
        WebHook = require "@rec_utils.server.modules.webhook.sv_webhook",

        ---@type RecUtils.Server.Modules.WebHook.EmbedOptionsBuilder
        EmbedOptionsBuilder = require "@rec_utils.server.modules.webhook.sv_embedOptionsBuilder",

        ---@type RecUtils.Server.Modules.WebHook.ComponentsBuilder
        ComponentsBuilder = require "@rec_utils.server.modules.webhook.sv_componentsBuilder",
    },
}

return api