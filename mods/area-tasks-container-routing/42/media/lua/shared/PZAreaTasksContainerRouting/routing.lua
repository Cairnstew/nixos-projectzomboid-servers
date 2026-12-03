-- PZAreaTasksContainerRouting/routing.lua
--
-- Pure decision logic for preset-aware Area Tasks deliveries: given Manage
-- Containers' per-container configuration, does a destination container accept
-- an item?  No game objects, no globals beyond this module, so
-- checks/default.nix can exercise it with plain Lua.
--
-- Manage Containers 1.34 (Build 42) stores, per 1-based container index:
--
--   containersFilters[index]  = { "Food", "Medical" }        -- display categories
--   exclusiveSelection[index] = {
--       Include = { ["Base.Bandage"] = true, ... },          -- keyed sets
--       Exclude = { ["Base.RottenFood"] = true, ... },
--   }
--
-- The advanced view edits exactly those two lists; the simple view edits only
-- containersFilters.  The preset file (`Include:Base.A,Base.B;`) and older
-- hand-edited data use arrays instead, and `ContainerPreset:loadPreset` turns
-- them into keyed sets when the preset is saved to a container.  Both shapes
-- mean the same thing, so the normaliser below accepts both.
--
-- The acceptance test is deliberately the same one Manage Containers' own
-- "Put in assigned containers" action uses
-- (`ISInventoryPaneContextMenu.TransferItems`):
--
--     (category listed AND type not excluded) OR type explicitly included
--
-- Anything the mod does not recognise degrades to "accepts everything", because
-- the alternative is a container that silently swallows a route: a rule set
-- that says nothing (a container that was only renamed, or a config written by
-- a future version) must never behave like a black hole.
PZAreaTasksContainerRouting = PZAreaTasksContainerRouting or { }
if PZAreaTasksContainerRouting.Routing then return end

local Routing = { }
PZAreaTasksContainerRouting.Routing = Routing

--- Copy one category list / include / exclude source into a name set.
---
--- `source` may be an array of names (`{ "Base.Axe" }`) or a keyed set
--- (`{ ["Base.Axe"] = true }`), which is what Build 42's editor writes.  A
--- missing source is empty; a malformed entry is skipped rather than guessed
--- at.  Returns how many distinct names were added.
local function addListed(target, source)
    local count = 0
    if type(source) ~= "table" then return count end
    for key, value in pairs(source) do
        local name
        if type(key) == "string" and key ~= "" and value then
            -- keyed set: ["Module.Item"] = true
            name = key
        elseif type(key) == "number" and type(value) == "string" and value ~= "" then
            -- array: [1] = "Module.Item" (presets and legacy data)
            name = value
        end
        if name and not target[name] then
            target[name] = true
            count = count + 1
        end
    end
    return count
end

--- Build the rule for one container index, or nil when the container is not
--- configured (accepts everything).
---
--- `filters` and `selection` are Manage Containers' `containersFilters` and
--- `exclusiveSelection` tables, keyed by the 1-based container index on the
--- parent IsoObject.  Either may be absent: a container saved by an older
--- version can have only one of them.  A slot with no categories, no includes
--- and no excludes is "unconfigured", not "accepts nothing".
function Routing.rule(filters, selection, index)
    local categories = type(filters) == "table" and filters[index] or nil
    local selected = type(selection) == "table" and selection[index] or nil

    local rule = { categories = { }, include = { }, exclude = { } }
    local listed = addListed(rule.categories, categories)
    if type(selected) == "table" then
        listed = listed + addListed(rule.include, selected.Include)
        listed = listed + addListed(rule.exclude, selected.Exclude)
    end
    if listed == 0 then return nil end
    return rule
end

--- Does this rule accept the item?  `nil` rule means unconfigured.
---
--- `categories` is one name or an array/set of candidate names: the item's
--- display category (Better Sort rewrites that to ClothBody, ToolC, ...) and its
--- base category (the ItemType category, which stays Clothing, Tool, ...).  A
--- Manage Containers list can hold either, so any match accepts.  An explicit
--- exclusion wins over any category match, exactly as upstream.  `fullType`
--- may be nil; an explicit include still wins in that case, and a category rule
--- simply cannot match.
function Routing.accepts(rule, categories, fullType)
    if rule == nil then return true end
    local typ = type(fullType) == "string" and fullType or nil
    if typ and rule.include[typ] then return true end

    local function listed(category)
        return type(category) == "string" and category ~= "" and rule.categories[category]
    end

    local matched = false
    if type(categories) == "string" then
        matched = listed(categories) == true
    elseif type(categories) == "table" then
        for _, category in pairs(categories) do
            if listed(category) then
                matched = true
                break
            end
        end
    end
    if not matched then return false end
    return not (typ and rule.exclude[typ])
end

--- Does any destination accept the item?  `rules` is an array, one entry per
--- selected destination container: a rule table, or `false`/nil for a container
--- with no Manage Containers filter.  A missing/unconfigured entry accepts
--- everything, so a single unconfigured destination never turns an area sweep
--- into a black hole.
function Routing.acceptsAny(rules, category, fullType)
    if type(rules) ~= "table" or #rules == 0 then return true end
    for index = 1, #rules do
        local rule = rules[index]
        if rule == false or rule == nil or Routing.accepts(rule, category, fullType) then
            return true
        end
    end
    return false
end

--- True when at least one destination has a filter.  Used to skip the whole
--- source scan when no selected container was ever configured.
function Routing.anyConfigured(rules)
    if type(rules) ~= "table" then return false end
    for index = 1, #rules do
        local rule = rules[index]
        if rule ~= false and rule ~= nil then return true end
    end
    return false
end

--- Compact rule summary for a log line.
function Routing.describe(rule)
    if rule == nil then return "no filter" end
    local categories, include, exclude = { }, { }, { }
    for category in pairs(rule.categories) do categories[#categories + 1] = category end
    for fullType in pairs(rule.include) do include[#include + 1] = fullType end
    for fullType in pairs(rule.exclude) do exclude[#exclude + 1] = fullType end
    table.sort(categories)
    return string.format("categories=[%s] include=%d exclude=%d",
        table.concat(categories, ","), #include, #exclude)
end
