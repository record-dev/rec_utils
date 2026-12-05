---@meta

---@class RecUtils.Client.Modules.Framework
---@
---@field setOnPlayerLoaded fun(self: RecUtils.Client.Modules.Framework, onPlayerLoaded: fun() )
---@field setOnPlayerUnLoaded fun(self: RecUtils.Client.Modules.Framework, onPlayerUnLoaded: fun() )

---@class RecUtils.Client.Modules.Inventory
---@field items fun(self: RecUtils.Client.Modules.Inventory, name?: string): RecUtils.Client.Modules.Inventory.Items.Return|nil
---@field getItemCount fun(self: RecUtils.Client.Modules.Inventory, item: string, ): integer
---@field setIsBusy fun(self: RecUtils.Client.Modules.Inventory, isBusy: boolean, ): boolean
---@field displayMetadata fun(self: RecUtils.Client.Modules.Inventory, labels: table<string, string>|table<string, string>[], ): boolean ox_inventory only, labels the metadata keys in the item tooltip, false elsewhere

---@class RecUtils.Client.Modules.Inventory.Items.Return
---@field name string
---@field label string
---@field weight number
---@field stack boolean

---@class RecUtils.Client.Modules.Medical
---@field isLastStand fun(self: RecUtils.Client.Modules.Medical, ): boolean
---@field isDead fun(self: RecUtils.Client.Modules.Medical, ): boolean
---@field kill fun(self: RecUtils.Client.Modules.Medical, ): boolean

---@class RecUtils.Client.Modules.Target
---@field addModel fun(self: RecUtils.Client.Modules.Target, model: integer|integer[]|string|string[], options: RecUtils.Client.Modules.Target.TargetOptionsConfig, ): boolean
---@field removeModel fun(self: RecUtils.Client.Modules.Target, model: integer|integer[]|string|string[], ): boolean
---@field addLocalEntity fun(self: RecUtils.Client.Modules.Target, entity: integer|integer[], options: RecUtils.Client.Modules.Target.TargetOptionsConfig, ): boolean
---@field removeLocalEntity fun(self: RecUtils.Client.Modules.Target, entity: integer|integer[], ): boolean

---@class RecUtils.Client.Modules.VehicleFuel
---@field getFuel fun(self: RecUtils.Client.Modules.VehicleFuel, vehicle: integer, ): integer
---@field setFuel fun(self: RecUtils.Client.Modules.VehicleFuel, vehicle: integer, fuel: integer, ): boolean

---@class RecUtils.Client.Modules.Notify
---@field trigger fun(self: RecUtils.Client.Modules.Notify, notifyType: "success" | "info" | "warning" | "error", titile: string, msg: string, duration?: integer, playSound: boolean, ): boolean

---@class RecUtils.Client.Modules.Status
---@field get fun(self: RecUtils.Client.Modules.Status, name: "hunger" | "thirst" | "stress", ): number|nil # 0 to 100, 100 is full (stress 100 is the worst), nil when the framework has no such status

---@class RecUtils.Client.Modules.Clothing
---@field getClothing fun(self: RecUtils.Client.Modules.Clothing, ): table current ped components/props, shape depends on the adapter
---@field setClothing fun(self: RecUtils.Client.Modules.Clothing, clothingData: table, ): boolean
---@field openMenu fun(self: RecUtils.Client.Modules.Clothing, cb?: fun(clothingData: table|false), fullCustomization?: boolean, ): boolean opens the clothing customization menu for the local player, cb receives false when cancelled
---@field saveOutfit fun(self: RecUtils.Client.Modules.Clothing, name: string, ): boolean persists the current clothing under name (per citizenId, resolved server side)
---@field loadOutfit fun(self: RecUtils.Client.Modules.Clothing, name: string, ): boolean requests a previously saved outfit and applies it once it comes back

---@class RecUtils.Client.Modules.NameTag
---@field getIsVisible fun(self: RecUtils.Client.Modules.NameTag, playerId?: integer, ): boolean whether the player allows others to see the tag (own tag if no playerId), the setting value and not whether it is on the screen
---@field setVisible fun(self: RecUtils.Client.Modules.NameTag, visible: boolean, ): boolean sets the visible setting of your own tag, false when it is not loaded yet or rejected
---@field getTitle fun(self: RecUtils.Client.Modules.NameTag, playerId?: integer, ): string|nil "" = no title, nil = not loaded
---@field getNameTag fun(self: RecUtils.Client.Modules.NameTag, playerId?: integer, ): RecUtils.Client.Modules.NameTag.Info|nil copy of the tag info (own tag if no playerId)

---@class RecUtils.Client.Modules.NameTag.Info
---@field playerId integer
---@field firstName string
---@field lastName string
---@field visible boolean
---@field displayJob boolean
---@field displayId boolean
---@field isBeginner boolean
---@field title string
---@field routingBucket integer
---@field label? string may contain the job emoji

---@class RecUtils.Server.Modules.Framework.DoesRequiredJobsExist.Args.Job
---@field ranks table<integer, true>
---@field onDutyOnly boolean
---@

---@class RecUtils.Server.Modules.Framework
---@field getPlayers fun(self: RecUtils.Server.Modules.Framework,  ): RecUtils.Server.Modules.Framework.GetPlayers.Return[]
---@field getPlayerData fun(self: RecUtils.Server.Modules.Framework, playerId: integer): RecUtils.Server.Modules.Framework.GetPlayers.Return.PlayerData|nil
---@field getCitizenIdByPlayerId fun(self: RecUtils.Server.Modules.Framework, playerId: integer): string|nil
---@field getMoneys fun(self: RecUtils.Server.Modules.Framework, playerId: integer): table<RecUtils.Server.Modules.Framework.MoneyTypes, integer>|nil
---@field getMoney fun(self: RecUtils.Server.Modules.Framework, playerId: integer, moneyType: RecUtils.Server.Modules.Framework.MoneyTypes, ): integer|nil
---@field addMoney fun(self: RecUtils.Server.Modules.Framework, playerId: integer, amount: integer, moneyType?: RecUtils.Server.Modules.Framework.MoneyTypes, ): boolean moneyType defaults to "bank"
---@field removeMoney fun(self: RecUtils.Server.Modules.Framework, playerId: integer, amount: integer, moneyType?: RecUtils.Server.Modules.Framework.MoneyTypes, ): boolean moneyType defaults to "bank"
---@field hasJob fun(self: RecUtils.Server.Modules.Framework, playerId: integer, job: string|string[], grades?: table<integer, true>, onDutyOnly: boolean, ): boolean
---@field getJobs fun(self: RecUtils.Server.Modules.Framework): table<string, RecUtils.Server.Modules.Framework.GetJobs.Return>
---@field hasGang fun(self: RecUtils.Server.Modules.Framework, playerId: integer, gang: string|string[], ranks?: table<integer, true>): boolean
---@field getGangs fun(self: RecUtils.Server.Modules.Framework): table<string, RecUtils.Server.Modules.Framework.GetJobs.Return>
---@field getResourceName fun(self: RecUtils.Server.Modules.Framework): string|nil resource the adapter calls into, nil when it cannot be named
---@field isReady fun(self: RecUtils.Server.Modules.Framework): boolean whether that resource has started
---@field waitUntilReady fun(self: RecUtils.Server.Modules.Framework, timeoutMs?: integer): boolean blocks until it has, false on timeout
---@field doesRequiredJobsExist fun(self: RecUtils.Server.Modules.Framework, requiredJobs: table<string, RecUtils.Server.Modules.Framework.DoesRequiredJobsExist.Args.Job>, needed: integer): boolean
---@field setOnPlayerLoaded fun(self: RecUtils.Server.Modules.Framework, onPlayerLoaded: fun(playerId: integer, ) )
---@field setOnPlayerUnLoaded fun(self: RecUtils.Server.Modules.Framework, onPlayerUnLoaded: fun(playerId: integer, ) )
---@field setOnMoneyChange fun(self: RecUtils.Server.Modules.Framework, onMoneyChange: RecUtils.Server.Modules.Framework.OnMoneyChange )
---@field characterSchema fun(self: RecUtils.Server.Modules.Framework): RecUtils.Server.Modules.Framework.CharacterSchema|nil
---@field vehicleSchema fun(self: RecUtils.Server.Modules.Framework): RecUtils.Server.Modules.Framework.VehicleSchema|nil

---@class RecUtils.Server.Modules.Framework.GetPlayers.Return
---@field PlayerData RecUtils.Server.Modules.Framework.GetPlayers.Return.PlayerData
---@

---@class RecUtils.Server.Modules.Framework.GetPlayers.Return.PlayerData
---@field source integer
---@field citizenId string
---@field charinfo RecUtils.Server.Modules.Framework.GetPlayers.Return.PlayerData.CharInfo
---@field job RecUtils.Server.Modules.Framework.GetPlayers.Return.PlayerData.Job

---@class RecUtils.Server.Modules.Framework.GetPlayers.Return.PlayerData.CharInfo
---@field firstname string
---@field lastname string

---@class RecUtils.Server.Modules.Framework.GetPlayers.Return.PlayerData.Job
---@field name string
---@field label string
---@field grade RecUtils.Server.Modules.Framework.GetPlayers.Return.PlayerData.Job.Grade
---@field onduty boolean

---@class RecUtils.Server.Modules.Framework.GetPlayers.Return.PlayerData.Job.Grade
---@field level integer
---@

---@class RecUtils.Server.Modules.Framework.GetJobs.Return
---@field label string
---@field type? string
---@field grades? table grade definitions as the framework keeps them, keyed by level (string or number); nil when it has none
---@

---[[
---     Currency kinds normalized across frameworks
---     getMoneys only returns the kinds the framework actually holds, so read with `or 0`
---]]
---@alias RecUtils.Server.Modules.Framework.MoneyTypes "cash" | "bank" | "black_money" | "crypto"

---[[
---     One money movement, normalized across frameworks
---     amount is always positive, the direction is carried by isRemove.
---     reason is whatever the calling resource passed, so it doubles as the
---     faucet / sink label an economy tracker groups by.
---]]
---@class RecUtils.Server.Modules.Framework.MoneyChange
---@field source integer
---@field moneyType RecUtils.Server.Modules.Framework.MoneyTypes
---@field amount integer
---@field isRemove boolean
---@field reason string

---@alias RecUtils.Server.Modules.Framework.OnMoneyChange fun(change: RecUtils.Server.Modules.Framework.MoneyChange)

---@class RecUtils.Server.Modules.Inventory
---@field items fun(self: RecUtils.Server.Modules.Inventory, name?: string): RecUtils.Server.Modules.Inventory.Items.Return|nil
---@field getInventory fun(self: RecUtils.Server.Modules.Inventory, inv: integer|string, ): RecUtils.Server.Modules.Inventory.GetInventory.Return|false
---@field getInventoryItems fun(self: RecUtils.Server.Modules.Inventory, inv: integer|string, ): table<integer, { name: string, count: integer, slot?: integer, metadata?: table, }>
---@field openInventory fun(self: RecUtils.Server.Modules.Inventory, playerId: integer, inv: integer|string, ): boolean
---@field openPlayerInventory fun(self: RecUtils.Server.Modules.Inventory, playerId: integer, targetId: integer, ): boolean opens targetId's player inventory on playerId's screen, bypassing the inventory's own police / steal gate
---@field getItem fun(self: RecUtils.Server.Modules.Inventory, inv: integer|string, item: string|string[], metaData?: string|table, ): RecUtils.Server.Modules.Inventory.GetItem.Return|RecUtils.Server.Modules.Inventory.GetItem.Return[]
---@field getItemCount fun(self: RecUtils.Server.Modules.Inventory, playerId: integer, item: string, ):integer
---@field addItem fun(self: RecUtils.Server.Modules.Inventory, inv: integer|string, item: string|string[], amount: integer, metaData?: string|table, slot?: integer, cb?: fun(success: boolean, response?: string) ): boolean, string?
---@field removeItem fun(self: RecUtils.Server.Modules.Inventory, inv: integer|string|table, item: string, amount: integer, metaData?: string|table, slot?: integer, ): boolean, string?
---@field canCarryItem fun(self: RecUtils.Server.Modules.Inventory, inv: integer|string|table, item: RecUtils.Server.Modules.Inventory.CanCarryItem.Args.Item|RecUtils.Server.Modules.Inventory.CanCarryItem.Args.Item[], ): boolean
---@field registerStash fun(self: RecUtils.Server.Modules.Inventory, id: integer|string, label: string, slots: integer, maxWeight: integer, owner?: string|boolean, groups?: { [string]: integer, }[], coords?: vector3|vector3[] ): boolean
---@field createTemporaryStash fun(self: RecUtils.Server.Modules.Inventory, properties: RecUtils.Server.Modules.Inventory.CreateTemporaryStash.Args.Properties, ): string
---@field clearInventory fun(self: RecUtils.Server.Modules.Inventory, id: integer|string, keep?: string|string[] )
---@field stashSchema fun(self: RecUtils.Server.Modules.Inventory): RecUtils.Server.Modules.Inventory.StashSchema|nil
---@field imageSource fun(self: RecUtils.Server.Modules.Inventory): RecUtils.Server.Modules.Inventory.ImageSource|nil
---@field itemImages fun(self: RecUtils.Server.Modules.Inventory): table<string, string>
---@field onUsedItem fun(self: RecUtils.Server.Modules.Inventory, item: string, onUsedItem: RecUtils.Server.Modules.Inventory.OnUsedItem, ): boolean
---@field getSlot fun(self: RecUtils.Server.Modules.Inventory, inv: integer|string, slot: integer, ): RecUtils.Server.Modules.Inventory.GetSlot.Return|nil
---@field setMetadata fun(self: RecUtils.Server.Modules.Inventory, inv: integer|string, slot: integer, metadata: table, ): boolean replaces the whole metadata of the slot
---@field getDurability fun(self: RecUtils.Server.Modules.Inventory, inv: integer|string, slot: integer, ): number|nil 0 to 100, qb reads info.quality
---@field setDurability fun(self: RecUtils.Server.Modules.Inventory, inv: integer|string, slot: integer, durability: number, ): boolean
---@field capabilities fun(self: RecUtils.Server.Modules.Inventory, ): RecUtils.Server.Modules.Inventory.Capabilities

---[[
---     One item use, normalized across inventories
---     metaData is nil when the item carries none.
---]]
---@class RecUtils.Server.Modules.Inventory.UsedItem
---@field source integer
---@field name string
---@field slot? integer
---@field metaData? table

---@alias RecUtils.Server.Modules.Inventory.OnUsedItem fun(usedItem: RecUtils.Server.Modules.Inventory.UsedItem)

---@class RecUtils.Server.Modules.Inventory.ImageSource
---@field resource string
---@field dir string

---@class RecUtils.Server.Modules.Framework.CharacterSchema
---@field table string
---@field citizenIdColumn string
---@field inventoryColumn? string nil when the inventory resource owns the storage
---@field countKey? string key holding the quantity in each item of inventoryColumn, "count" when nil
---@field moneyColumn? string JSON column holding the balances, nil when the framework keeps none
---@field moneyKeys? table<string, RecUtils.Server.Modules.Framework.MoneyTypes> key inside moneyColumn = money kind
---@field lastLoginColumn? string nil counts every row
---@field nameColumns? string[] plain columns joined with a space
---@field nameJsonColumn? string one JSON column...
---@field nameJsonKeys? string[] ...and the keys to read out of it

---@class RecUtils.Server.Modules.Framework.VehicleSchema
---@field table string
---@field citizenIdColumn string
---@field itemColumns string[] columns holding a JSON item array

---@class RecUtils.Server.Modules.Inventory.StashSchema
---@field table string
---@field nameColumn string
---@field ownerColumn? string nil when the stash rows carry no owner
---@field dataColumn string
---@field updatedColumn? string
---@field countKey? string key holding the quantity in each item, "count" when nil

---@class RecUtils.Server.Modules.Inventory.Items.Return
---@field name string
---@field label string
---@field weight number
---@field stack boolean

---@class RecUtils.Server.Modules.Inventory.GetInventory.Return
---@field id string
---@field label string
---@field type string
---@field slots integer
---@field weight integer
---@field maxWeight number
---@field owner boolean
---@

---@class RecUtils.Server.Modules.Inventory.GetItem.Return
---@field name string
---@field count integer
---@field weight number
---@field stack boolean

---@class RecUtils.Server.Modules.Inventory.GetSlot.Return
---@field name string
---@field count integer
---@field slot integer
---@field metadata table
---@field weight number

---@class RecUtils.Server.Modules.Inventory.Capabilities
---@field metadata boolean getSlot / setMetadata work
---@field slotWrite boolean setMetadata / setDurability write back to the slot
---@field stashItems boolean items of a stash can be read and written by slot
---@field metadataStacks boolean items with different metadata stack separately

---@class RecUtils.Server.Modules.Inventory.CanCarryItem.Args.Item
---@field name string
---@field amount integer

---@class RecUtils.Server.Modules.Inventory.CreateTemporaryStash.Args.Properties
---@field label string
---@field slots integer
---@field maxWeight integer
---@field owner? integer|string|boolean
---@field groups? table<string, integer>
---@field coords? vector3
---@field items? { [number]: string, [number]: number, [number]?: table }[]

---@class RecUtils.Server.Modules.Bank
---@field getAccount fun(self: RecUtils.Server.Modules.Bank, society: string, ): RecUtils.Server.Modules.Bank.GetAccount.Return

---@class RecUtils.Server.Modules.Bank.GetAccount.Return
---@field money number

---@class RecUtils.Server.Modules.Medical
---@field revive fun(self: RecUtils.Server.Modules.Medical, playerId: integer, ): boolean
---@field kill fun(self: RecUtils.Server.Modules.Medical, playerId: integer, ): boolean
---@field isLastStand fun(self: RecUtils.Server.Modules.Medical, playerId: integer, ): boolean # first stage of the downed state, false on adapters without one
---@field isDead fun(self: RecUtils.Server.Modules.Medical, playerId: integer, ): boolean

---@class RecUtils.Server.Modules.Door
---@field getDoor fun(self: RecUtils.Server.Modules.Door, doorId: integer|string, ): table doorId is the string Config.DoorList key on qb-doorlock
---@field getDoorFromName fun(self: RecUtils.Server.Modules.Door, name: string, ): table
---@field getAllDoors fun(self: RecUtils.Server.Modules.Door, ): table<integer, RecUtils.Server.Modules.Door.GetAllDoors.Return>
---@field setDoorState fun(self: RecUtils.Server.Modules.Door, doorId: integer|string, state: integer, ): boolean doorId is the string Config.DoorList key on qb-doorlock

---@class RecUtils.Server.Modules.Door.GetAllDoors.Return
---@field id integer
---@field name string
---@field state integer
---@

---@class RecUtils.Server.Modules.VehicleKeys
---@field hasKey fun(self: RecUtils.Server.Modules.VehicleKeys, playerId: integer, vehicle: integer, ): boolean
---@field giveKey fun(self: RecUtils.Server.Modules.VehicleKeys, playerId: integer, vehicle: integer, skipNotify?: boolean, ): boolean
---@field removeKey fun(self: RecUtils.Server.Modules.VehicleKeys, playerId: integer, vehicle: integer, skipNotify?: boolean, ): boolean

---@class RecUtils.Server.Modules.Dispatch
---@field call fun(self: RecUtils.Server.Modules.Dispatch, config: RecUtils.Server.modules.Dispatch.ConfigBuilder, ): boolean

---@class RecUtils.Server.Modules.Notify
---@field trigger fun(self: RecUtils.Server.Modules.Notify, playerId: integer, notifyType: "success" | "info" | "warning" | "error", titile: string, msg: string, duration?: integer, playSound: boolean, ): boolean

---@class RecUtils.Server.Modules.Clothing
---@field giveClothing fun(self: RecUtils.Server.Modules.Clothing, playerId: integer, fullCustomization?: boolean, ): boolean opens the clothing menu on the target player (tailor / dresser use case)
---@field saveOutfit fun(self: RecUtils.Server.Modules.Clothing, citizenId: string, name: string, clothingData: table, ): boolean
---@field loadOutfit fun(self: RecUtils.Server.Modules.Clothing, citizenId: string, name: string, ): table|nil
---@field getOutfits fun(self: RecUtils.Server.Modules.Clothing, citizenId: string, ): string[]
---@field deleteOutfit fun(self: RecUtils.Server.Modules.Clothing, citizenId: string, name: string, ): boolean

---@class RecUtils.Server.Modules.Garage
---@field getGarages fun(self: RecUtils.Server.Modules.Garage, ): table<string, RecUtils.Server.Modules.Garage.GarageInfo> keyed by garage name
---@field getVehicles fun(self: RecUtils.Server.Modules.Garage, citizenId: string, filter?: RecUtils.Server.Modules.Garage.Filter, ): RecUtils.Server.Modules.Garage.Vehicle[]
---@field getVehicle fun(self: RecUtils.Server.Modules.Garage, id: string|integer, ): RecUtils.Server.Modules.Garage.Vehicle|nil
---@field getVehicleByPlate fun(self: RecUtils.Server.Modules.Garage, plate: string, ): RecUtils.Server.Modules.Garage.Vehicle|nil
---@field isOwner fun(self: RecUtils.Server.Modules.Garage, citizenId: string, plate: string, ): boolean
---@field addVehicle fun(self: RecUtils.Server.Modules.Garage, citizenId: string, model: string, opts?: RecUtils.Server.Modules.Garage.AddVehicle.Opts, ): string|integer|nil registers a vehicle into the player's stock without a live entity, returns its id
---@field removeVehicle fun(self: RecUtils.Server.Modules.Garage, id: string|integer, ): boolean
---@field setOwner fun(self: RecUtils.Server.Modules.Garage, id: string|integer, citizenId: string, ): boolean
---@field storeVehicle fun(self: RecUtils.Server.Modules.Garage, playerId: integer, vehicle: integer, garage: string, opts?: RecUtils.Server.Modules.Garage.StoreVehicle.Opts, ): boolean parks a live vehicle into garage on behalf of playerId and deletes the entity
---@field impoundVehicle fun(self: RecUtils.Server.Modules.Garage, vehicle: integer, opts?: RecUtils.Server.Modules.Garage.ImpoundVehicle.Opts, ): boolean moves a live vehicle into the impound lot and deletes the entity

---@class RecUtils.Server.Modules.Garage.GarageInfo
---@field key string
---@field label string
---@field type "personal" | "shared" | "impound"
---@field coords vector3|nil

---@class RecUtils.Server.Modules.Garage.Vehicle
---@field id string|integer rec: uid, qb / qbx: player_vehicles.id
---@field citizenId string|nil
---@field model string model name
---@field plate string
---@field garage string|nil
---@field state RecUtils.Shared.Enum.GarageVehicleStates
---@field properties table|nil ox_lib vehicle properties

---@class RecUtils.Server.Modules.Garage.Filter
---@field garage? string
---@field states? RecUtils.Shared.Enum.GarageVehicleStates[]

---@class RecUtils.Server.Modules.Garage.AddVehicle.Opts
---@field plate? string defaults to a generated plate
---@field garage? string defaults to the adapter's first personal garage (rec) or no garage (qb / qbx)
---@field properties? table ox_lib vehicle properties
---@field vehType? string rec only, defaults to "automobile"
---@field label? string rec only, shown in the menu instead of the model name

---@class RecUtils.Server.Modules.Garage.StoreVehicle.Opts
---@field model? string required by rec, the server cannot reverse an entity's model hash back into a name
---@field properties? table ox_lib vehicle properties captured client side before the call
---@field vehType? string rec only, defaults to "automobile"

---@class RecUtils.Server.Modules.Garage.ImpoundVehicle.Opts
---@field model? string required by rec
---@field garage? string defaults to the adapter's first impound garage (rec) or keeps the current garage (qb / qbx)
---@field reason? string
---@field fee? integer
---@field ownerCitizenId? string rec only, who may release it
---@field properties? table ox_lib vehicle properties captured client side before the call

---@class RecUtils.Server.Modules.NameTag
---@field setTitle fun(self: RecUtils.Server.Modules.NameTag, playerId: integer, title: string|nil, ): boolean nil removes the title
---@field getTitle fun(self: RecUtils.Server.Modules.NameTag, playerId: integer, ): string|nil "" = no title, nil = not loaded
---@field getIsVisible fun(self: RecUtils.Server.Modules.NameTag, playerId: integer, ): boolean the setting value, not whether the tag is on the screen
---@field setVisible fun(self: RecUtils.Server.Modules.NameTag, playerId: integer, visible: boolean, ): boolean trusted call, skips allowActions and the cooldown
---@field getNameTag fun(self: RecUtils.Server.Modules.NameTag, playerId: integer, ): RecUtils.Server.Modules.NameTag.Info|nil copy of the tag info

---@class RecUtils.Server.Modules.NameTag.Info
---@field playerId integer
---@field citizenId string
---@field firstName string
---@field lastName string
---@field orgFirstName? string
---@field orgLastName? string
---@field visible boolean
---@field displayJob boolean
---@field displayId boolean
---@field isBeginner boolean
---@field title string
---@field routingBucket integer

---[[
---     Locales
---]]

---@class RecUtils.Locales
---@
