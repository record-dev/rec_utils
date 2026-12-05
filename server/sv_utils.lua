
---@type RecLib.Server.API, RecLib.Shared.API
local svApi, shApi = require "@rec_lib.server.sv_api", require "@rec_lib.shared.sh_api"

---@type RecUtils.Shared.Config, RecUtils.Server.Config
local shCfg, svCfg = require "@rec_utils.config.sh_config", require "@rec_utils.config.sv_config"

---@class RecUtils.Server.Utils
local utils = {}


---[[
---     Debug output
---]]
function utils:debugPrint(...)
    if svCfg.debugMode == true then
        print(...)
    end
end

return utils