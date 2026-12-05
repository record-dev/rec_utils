
---@type RecLib.Client.API, RecLib.Shared.API
local clApi, shApi = require "@rec_lib.client.cl_api", require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config

---@class RecUtils.Client.Api
local api = {

    ---@type RecUtils.Client.Modules.Framework
    Framework = require ("@rec_utils.client.modules._framework." .. apiShCfg.framework),

    Dev = {

        ---@type RecUtils.Client.Modules.Dev.EntityPlacer
        EntityPlacer = require "@rec_utils.client.modules.dev.entityplacer",

        ---@type RecUtils.Client.Modules.Dev.EntityPlacerConfigBuilder
        EntityPlacerConfigBuilder = require "@rec_utils.client.modules.dev.entityplacerConfigBuilder",
    },

    ---@type RecUtils.Client.Modules.Inventory
    Inventory = require ("@rec_utils.client.modules.inventory." .. apiShCfg.inventory),

    Target = {

        ---@type RecUtils.Client.Modules.Target
        Target = require ("@rec_utils.client.modules.target." .. apiShCfg.target),

        ---@type RecUtils.Client.Modules.Target.TargetOptionsConfigBuilder
        OptionConfigBuilder = require "@rec_utils.client.modules.target._configBuilder"
    },

    ---@type RecUtils.Client.Modules.Medical
    Medical = require ("@rec_utils.client.modules.medical." .. apiShCfg.medical),

    ---@type RecUtils.Client.Modules.VehicleFuel
    VehicleFuel = require ("@rec_utils.client.modules.vehiclefuel." .. apiShCfg.vehiclefuel),

    ---@type RecUtils.Client.Modules.Notify
    Notify = require ("@rec_utils.client.modules.notify." .. apiShCfg.notify),

    ---@type RecUtils.Client.Modules.Status
    Status = require ("@rec_utils.client.modules.status." .. apiShCfg.framework),

    ---@type RecUtils.Client.Modules.Clothing
    Clothing = require ("@rec_utils.client.modules.clothing." .. apiShCfg.clothing),

    ---@type RecUtils.Client.Modules.NameTag
    NameTag = require ("@rec_utils.client.modules.nametag." .. apiShCfg.nametag),

    ---@type RecUtils.Client.Modules.Raycast
    Raycast = require "@rec_utils.client.modules.raycast",

    ---@type RecUtils.Client.Modules.HelpText
    HelpText = require "@rec_utils.client.modules.helptext"
}

return api