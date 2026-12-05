
---@type RecUtils.Server.Config
local shCfg = require "@rec_utils.config.sh_config"

---@class RecUtils.Client.Utils
local utils = {}



---[[
---     Debug output
---]]
---@param context string
function utils:debugPrint(context, ...)
    if shCfg.debugMode == true then
        print(context, ...)
    end
end

return utils