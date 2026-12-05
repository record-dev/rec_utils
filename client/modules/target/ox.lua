
---@type RecLib.Client.API, RecLib.Shared.API
local clApi, shApi = require "@rec_lib.client.cl_api", require "@rec_lib.shared.sh_api"
local apiShCfg = shApi.Config
local target = apiShCfg.target

local apiShEnums = shApi.Enums
local medicalTypes = apiShEnums.TargetTypes

if target ~= medicalTypes.ox then
    return
end

---@type RecUtils.Client.Modules.Target
---@diagnostic disable-next-line: missing-fields
local OX_TARGET = {}

local ox_target = exports.ox_target

function OX_TARGET:addModel(model, options)

    local newOptions = clApi.Class.Target.Ox.OxTargetConfigBuilder:new(options.label)
        :setDistance(options.distance)
        :setEvent(options.clientEvent)
        :setIcon(options.icon)
        :setIconColor(options.iconColor)
        :setCanInteract(options.onCanInteract)
        :setOnSelect(options.onSelect)
        :build()

    ox_target:addModel(model, { newOptions, })

    return true
end

function OX_TARGET:removeModel(model)

    ox_target:removeModel(model)

    return true
end

function OX_TARGET:addLocalEntity(entity, options)

    local newOptions = clApi.Class.Target.Ox.OxTargetConfigBuilder:new(options.label)
        :setDistance(options.distance)
        :setEvent(options.clientEvent)
        :setIcon(options.icon)
        :setIconColor(options.iconColor)
        :setCanInteract(options.onCanInteract)
        :setOnSelect(options.onSelect)
        :build()

    ox_target:addLocalEntity(entity, { newOptions, })

    return true
end

function OX_TARGET:removeLocalEntity(entity)

    ox_target:removeLocalEntity(entity)

    return true
end


return OX_TARGET