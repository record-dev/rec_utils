
---@type REC_Library.Shared.API
local shApi = require "@REC_Library.shared.sh_api"
local apiShCfg = shApi.Config
local inventory = apiShCfg.inventory

local apiShEnums = shApi.Enums
local invTypes = apiShEnums.InventoryTypes

if inventory ~= invTypes.ox then
    return
end

---@type REC_Utils.Server.Modules.Inventory
---@diagnostic disable-next-line: missing-fields
local OX_INVENTORY = {}

local ox_inventory = exports.ox_inventory

function OX_INVENTORY:items(name)
    return ox_inventory:Items(name)
end

function OX_INVENTORY:getInventory(inv)
    return ox_inventory:GetInventory(inv)
end

-- slot keyed table straight from ox_inventory, walk it with pairs
function OX_INVENTORY:getInventoryItems(inv)
    return ox_inventory:GetInventoryItems(inv) or {}
end

function OX_INVENTORY:openInventory(playerId, inv)
    TriggerClientEvent('ox_inventory:openInventory', playerId, 'stash', inv)
    return true
end

-- forceOpenInventory skips the police / canSteal gate that the 'player' type normally has
function OX_INVENTORY:openPlayerInventory(playerId, targetId)
    return ox_inventory:forceOpenInventory(playerId, "player", targetId) ~= nil
end

function OX_INVENTORY:getItem(inv, item, metaData)
    return ox_inventory:GetItem(inv, item, metaData)
end

function OX_INVENTORY:getItemCount(playerId, item)
    return ox_inventory:GetItemCount(playerId, item)
end

function OX_INVENTORY:addItem(inv, item, amount, metaData, slot, cb)
    return ox_inventory:AddItem(inv, item, amount, metaData, slot, cb)
end

function OX_INVENTORY:removeItem(inv, item, amount, metaData, slot)
    return ox_inventory:RemoveItem(inv, item, amount, metaData, slot)
end

function OX_INVENTORY:canCarryItem(inv, item)

    -- a bare name counts as one, a single { name, amount } entry is wrapped
    local items = (function ()
        if type(item) == "string" then
            return { { name = item, amount = 1, }, }
        elseif type(item) == "table" and item.name ~= nil then
            return { item, }
        elseif type(item) == "table" then
            return item
        end
        return {}
    end)()

    local totalWeight = 0 --[[@as number]]
    for _, entry in ipairs(items) do
        local itemData = self:items(entry.name)
        if itemData == nil then
            goto continue
        end

        totalWeight = totalWeight + ( itemData.weight * (entry.amount or 1) )

        ::continue::
    end

    -- CanCarryWeight answers nil for an unknown inventory
    local canHold = ox_inventory:CanCarryWeight(inv, totalWeight)
    return canHold == true
end

---[[
---     Item in one slot, nil when the slot is empty or the item has expired
---]]
function OX_INVENTORY:getSlot(inv, slot)
    local invItem = ox_inventory:GetSlot(inv, slot)
    if invItem == nil then
        return nil
    end

    return {
        name = invItem.name,
        count = invItem.count,
        slot = invItem.slot,
        metadata = invItem.metadata,
        weight = invItem.weight,
    }
end

function OX_INVENTORY:setMetadata(inv, slot, metadata)
    if type(metadata) ~= "table" then
        return false
    end

    if ox_inventory:GetSlot(inv, slot) == nil then
        return false
    end

    ox_inventory:SetMetadata(inv, slot, metadata)
    return true
end

function OX_INVENTORY:getDurability(inv, slot)
    local invItem = ox_inventory:GetSlot(inv, slot)
    if invItem == nil then
        return nil
    end

    local durability = invItem.metadata?.durability
    if type(durability) ~= "number" then
        return nil
    end

    return durability
end

function OX_INVENTORY:setDurability(inv, slot, durability)
    if type(durability) ~= "number" then
        return false
    end

    if ox_inventory:GetSlot(inv, slot) == nil then
        return false
    end

    ox_inventory:SetDurability(inv, slot, math.max(0, math.min(100, durability)))
    return true
end

function OX_INVENTORY:capabilities()
    return {
        metadata = true,
        slotWrite = true,
        stashItems = true,
        metadataStacks = true,
    }
end

function OX_INVENTORY:registerStash(id, label, slots, maxWeight, owner, groups, coords)
    return ox_inventory:RegisterStash(id, label, slots, maxWeight, owner, groups, coords)
end

function OX_INVENTORY:createTemporaryStash(properties)
    return ox_inventory:CreateTemporaryStash(properties)
end

function OX_INVENTORY:clearInventory(inv, keep)
    return ox_inventory:ClearInventory(inv, keep)
end

---[[
---     Where the stored stashes live, for resources that count items across the server
---     ox_inventory keeps player inventories in this table too once the framework
---     stops writing them onto the character row.
---]]
function OX_INVENTORY:stashSchema()
    return {
        table = "ox_inventory",
        nameColumn = "name",
        ownerColumn = "owner",
        dataColumn = "data",
        updatedColumn = "lastupdated",
    }
end

---[[
---     Resource and directory the item sprites are shipped in
---]]
function OX_INVENTORY:imageSource()
    return {
        resource = "ox_inventory",
        dir = "web/images",
    }
end

---[[
---     Item name -> sprite file, for items that override the default <name>.png
---     client.image is stripped from the server side item list, so the data files
---     are read directly.
---]]
function OX_INVENTORY:itemImages()

    ---@type table<string, string>
    local images = {}

    ---@param name string
    ---@param item { client?: { image?: string } }
    local function store(name, item)
        if type(item) ~= "table" then
            return
        end

        local image = item.client?.image
        if image ~= nil then
            images[name] = image
        end
    end

    local itemsSuccess, items = pcall(require, "@ox_inventory.data.items")
    if itemsSuccess == true and type(items) == "table" then
        for name, item in pairs(items) do
            store(name, item)
        end
    end

    -- weapons are nested per Weapons / Ammo / Components / Tints category
    local weaponsSuccess, weapons = pcall(require, "@ox_inventory.data.weapons")
    if weaponsSuccess == true and type(weapons) == "table" then
        for _, category in pairs(weapons) do
            if type(category) == "table" then
                for name, item in pairs(category) do
                    store(name, item)
                end
            end
        end
    end

    return images
end

---[[
---     Called after a player has used the item
---     ox_inventory only fires this for items it treats as usable, and consumption
---     follows the item definition (consume) rather than the callback.
---]]
function OX_INVENTORY:onUsedItem(item, onUsedItem)

    ---@param playerId integer
    ---@param name string
    ---@param slot integer
    ---@param metaData? table
    AddEventHandler("ox_inventory:usedItem", function (playerId, name, slot, metaData)

        if name ~= item then
            return
        end

        onUsedItem({
            source = playerId,
            name = name,
            slot = slot,
            metaData = metaData,
        })
    end)

    return true
end

return OX_INVENTORY