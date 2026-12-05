data:extend({

  --------------------------------vehicle scrap armor
  {
    type = "energy-shield-equipment",
    name = "scrap-armor-unworn",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/scrap_armor_equipment.png",
      width = 64,
      height = 64,
      priority = "medium"
    },
    shape =
    {
      width = 2,
      height = 2,
      type = "full"
    },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "500kJ",
      input_flow_limit = "1W",
      usage_priority = "primary-input"
    },
    max_shield_value = 500,
    energy_per_shield = "1kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  ----------------------------
  {
    type = "energy-shield-equipment",
    name = "scrap-armor",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/scrap_armor_equipment.png",
      width = 64,
      height = 64,
      priority = "medium"
    },
    shape =
    {
      width = 2,
      height = 2,
      type = "full"
    },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "500kJ",
      input_flow_limit = "1W",
      usage_priority = "primary-input"
    },
    max_shield_value = 500,
    energy_per_shield = "1kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  --------------item
  {
    type = "item",
    name = "scrap-armor-unworn",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/scrap_armor_iconV.png",
    icon_size = 32,
    place_as_equipment_result = "scrap-armor-unworn",
    ----flags = {"goes-to-main-inventory"},
    subgroup = "ht_shield_rdy",
    order = "d[chargepack]-a[chargepack-1-small]",
    stack_size = 5,
    default_request_amount = 4
  },
  ---------------
  {
    type = "item",
    name = "scrap-armor",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/scrap_armor_icon.png",
    icon_size = 32,
    place_as_equipment_result = "scrap-armor",
    ----flags = {"goes-to-main-inventory"},
    subgroup = "ht_shield",
    order = "d[chargepack]-a[chargepack-1-small-fullycharged]",
    stack_size = 5,
    default_request_amount = 4
  },
  ----------------------------------
  {
    type = "recipe",
    name = "scrap-armor-unworn",
    ingredients =
    {
      { name = "scrap-armor", amount = 1,  type = "item" },
      { name = "repair-pack", amount = 1,  type = "item" },
      { name = "wood",        amount = 25, type = "item" },
    },
    enabled = false,
    subgroup = "ht_shield_rdy",
    order = "a",
    energy_required = 10,
    results =
    {
      { type = "item", name = "scrap-armor-unworn", amount = 1 },
    }
  },
  ----------------
  {
    type = "recipe",
    name = "scrap-armor",
    ingredients =
    {
      { name = "iron-plate", amount = 100, type = "item" },
      { name = "wood",       amount = 100, type = "item" },
    },
    enabled = false,
    subgroup = "ht_shield",
    order = "a",
    energy_required = 3,
    results =
    {
      { type = "item", name = "scrap-armor", amount = 1 },
    }
  },
  ----------------
  --------------------------------vehicle steel armor
  {
    type = "energy-shield-equipment",
    name = "steel-armor-unworn",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/steel_armor_equipment.png",
      width = 64,
      height = 64,
      priority = "medium"
    },
    shape =
    {
      width = 2,
      height = 2,
      type = "full"
    },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "1000kJ",
      input_flow_limit = "1W",
      usage_priority = "primary-input"
    },
    max_shield_value = 1000,
    energy_per_shield = "1kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  ----------------------------
  {
    type = "energy-shield-equipment",
    name = "steel-armor",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/steel_armor_equipment.png",
      width = 64,
      height = 64,
      priority = "medium"
    },
    shape =
    {
      width = 2,
      height = 2,
      type = "full"
    },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "1000kJ",
      input_flow_limit = "1W",
      usage_priority = "primary-input"
    },
    max_shield_value = 1000,
    energy_per_shield = "1kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  --------------item
  {
    type = "item",
    name = "steel-armor-unworn",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/steel_armor_iconV.png",
    icon_size = 32,
    place_as_equipment_result = "steel-armor-unworn",
    ----flags = {"goes-to-main-inventory"},
    subgroup = "ht_shield_rdy",
    order = "d[chargepack]-a[chargepack-1-small]",
    stack_size = 5,
    default_request_amount = 4
  },
  ---------------
  {
    type = "item",
    name = "steel-armor",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/steel_armor_icon.png",
    icon_size = 32,
    place_as_equipment_result = "steel-armor",
    ----flags = {"goes-to-main-inventory"},
    subgroup = "ht_shield",
    order = "d[chargepack]-a[chargepack-1-small-fullycharged]",
    stack_size = 5,
    default_request_amount = 4
  },
  ----------------------------------
  {
    type = "recipe",
    name = "steel-armor-unworn",
    ingredients =
    {
      { name = "steel-armor", amount = 1,  type = "item" },
      { name = "repair-pack", amount = 2,  type = "item" },
      { name = "steel-plate", amount = 50, type = "item" },
    },
    enabled = false,
    subgroup = "ht_shield_rdy",
    order = "b",
    energy_required = 15,
    results =
    {
      { type = "item", name = "steel-armor-unworn", amount = 1 },
    }
  },
  ----------------
  {
    type = "recipe",
    name = "steel-armor",
    ingredients =
    {
      { name = "iron-plate",  amount = 200, type = "item" },
      { name = "steel-plate", amount = 100, type = "item" },
    },
    enabled = false,
    subgroup = "ht_shield",
    order = "b",
    energy_required = 5,
    results =
    {
      { type = "item", name = "steel-armor", amount = 1 },
    }
  },
  --------------------------------vehicle dark armor
  {
    type = "energy-shield-equipment",
    name = "dark-armor-unworn",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/dark_armor_equipment.png",
      width = 64,
      height = 64,
      priority = "medium"
    },
    shape =
    {
      width = 2,
      height = 2,
      type = "full"
    },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "1000kJ",
      input_flow_limit = "1W",
      usage_priority = "primary-input"
    },
    max_shield_value = 5000,
    energy_per_shield = "1kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  ----------------------------
  {
    type = "energy-shield-equipment",
    name = "dark-armor",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/dark_armor_equipment.png",
      width = 64,
      height = 64,
      priority = "medium"
    },
    shape =
    {
      width = 2,
      height = 2,
      type = "full"
    },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "5000kJ",
      input_flow_limit = "1W",
      usage_priority = "primary-input"
    },
    max_shield_value = 5000,
    energy_per_shield = "1kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  --------------item
  {
    type = "item",
    name = "dark-armor-unworn",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/dark_armor_iconV.png",
    icon_size = 32,
    place_as_equipment_result = "dark-armor-unworn",
    ----flags = {"goes-to-main-inventory"},
    subgroup = "ht_shield_rdy",
    order = "d[chargepack]-a[chargepack-1-small]",
    stack_size = 5,
    default_request_amount = 4
  },
  ---------------
  {
    type = "item",
    name = "dark-armor",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/dark_armor_icon.png",
    icon_size = 32,
    place_as_equipment_result = "dark-armor",
    ----flags = {"goes-to-main-inventory"},
    subgroup = "ht_shield",
    order = "d[chargepack]-a[chargepack-1-small-fullycharged]",
    stack_size = 5,
    default_request_amount = 4
  },
  ----------------------------------
  {
    type = "recipe",
    name = "dark-armor-unworn",
    categories = {"chemistry"},
    ingredients =
    {
      { name = "dark-armor",  amount = 1,             type = "item" },
      { name = "plastic-bar", amount = 50,            type = "item" },
      { type = "fluid",       name = "sulfuric-acid", amount = 100 }
    },
    enabled = false,
    subgroup = "ht_shield_rdy",
    order = "c",
    energy_required = 15,
    results =
    {
      { type = "item", name = "dark-armor-unworn", amount = 1 },
    }
  },
  ----------------
  {
    type = "recipe",
    name = "dark-armor",
    categories = {"chemistry"},
    ingredients =
    {
      { name = "iron-stick",   amount = 200,       type = "item" },
      { name = "copper-cable", amount = 200,       type = "item" },
      { name = "plastic-bar",  amount = 200,       type = "item" },
      { type = "fluid",        name = "heavy-oil", amount = 200 },
    },
    enabled = false,
    subgroup = "ht_shield",
    order = "c",
    energy_required = 45,
    results =
    {
      { type = "item", name = "dark-armor", amount = 1 },
    }
  },
  ----------------
  --------------------------------vehicle uranium armor
  {
    type = "energy-shield-equipment",
    name = "ht-uranium-armor-unworn",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/uranium_armor_equipment.png",
      width = 64,
      height = 64,
      priority = "medium"
    },
    shape =
    {
      width = 2,
      height = 2,
      type = "full"
    },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "10000kJ",
      input_flow_limit = "1W",
      usage_priority = "primary-input"
    },
    max_shield_value = 10000,
    energy_per_shield = "1kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  ----------------------------
  {
    type = "energy-shield-equipment",
    name = "ht-uranium-armor",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/uranium_armor_equipment.png",
      width = 64,
      height = 64,
      priority = "medium"
    },
    shape =
    {
      width = 2,
      height = 2,
      type = "full"
    },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "10000kJ",
      input_flow_limit = "1W",
      usage_priority = "primary-input"
    },
    max_shield_value = 10000,
    energy_per_shield = "1kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  --------------item
  {
    type = "item",
    name = "ht-uranium-armor-unworn",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/uranium_armor_iconV.png",
    icon_size = 32,
    place_as_equipment_result = "ht-uranium-armor-unworn",
    ----flags = {"goes-to-main-inventory"},
    subgroup = "ht_shield_rdy",
    order = "d[chargepack]-a[chargepack-1-small]",
    stack_size = 5,
    default_request_amount = 4
  },
  ---------------
  {
    type = "item",
    name = "ht-uranium-armor",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/uranium_armor_icon.png",
    icon_size = 32,
    place_as_equipment_result = "ht-uranium-armor",
    ----flags = {"goes-to-main-inventory"},
    subgroup = "ht_shield",
    order = "d[chargepack]-a[chargepack-1-small-fullycharged]",
    stack_size = 5,
    default_request_amount = 4
  },
  ----------------------------------
  {
    type = "recipe",
    name = "ht-uranium-armor-unworn",
    categories = {"centrifuging"},
    ingredients =
    {
      { name = "ht-uranium-armor", amount = 1,  type = "item" },
      { name = "uranium-238",      amount = 50, type = "item" },
      { name = "sulfur",           amount = 50, type = "item" },
    },
    enabled = false,
    subgroup = "ht_shield_rdy",
    order = "d",
    energy_required = 30,
    results =
    {
      { type = "item", name = "ht-uranium-armor-unworn", amount = 1 },
    }
  },
  ----------------
  {
    type = "recipe",
    name = "ht-uranium-armor",
    categories = {"centrifuging"},
    ingredients =
    {
      { name = "dark-armor-unworn", amount = 2,   type = "item" },
      { name = "uranium-238",       amount = 200, type = "item" },
      { name = "sulfur",            amount = 200, type = "item" },
    },
    enabled = false,
    subgroup = "ht_shield",
    order = "d",
    energy_required = 60,
    results =
    {
      { type = "item", name = "ht-uranium-armor", amount = 1 },
    }
  },
  --------------------------------vehicle dark nano armor
  {
    type = "energy-shield-equipment",
    name = "dark-nano-armor",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/dark_nano_armor_equipment.png",
      width = 64,
      height = 64,
      priority = "medium"
    },
    shape =
    {
      width = 2,
      height = 2,
      type = "full"
    },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "200kJ",
      input_flow_limit = "4MW",
      usage_priority = "primary-input"
    },
    max_shield_value = 5000, --500MJ to fully charge and 125s
    energy_per_shield = "100kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  --------------item
  {
    type = "item",
    name = "dark-nano-armor",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/darknano.png",
    icon_size = 32,
    place_as_equipment_result = "dark-nano-armor",
    ----flags = {"goes-to-main-inventory"},
    subgroup = "ht_shield",
    order = "d[chargepack]-a[chargepack-1-small-fullycharged]",
    stack_size = 5,
    default_request_amount = 4
  },
  ----------------------------------
  {
    type = "recipe",
    name = "dark-nano-armor",
    categories = {"advanced-crafting"},
    ingredients =
    {
      { name = "dark-armor-unworn",     amount = 1,  type = "item" },
      { name = "productivity-module-3", amount = 2,  type = "item" },
      { name = "flying-robot-frame",    amount = 50, type = "item" },
    },
    enabled = false,
    subgroup = "ht_shield",
    order = "e",
    energy_required = 300,
    results =
    {
      { type = "item", name = "dark-nano-armor", amount = 1 },
    }
  },

  ------------------
  --------------------------------vehicle uranium nano armor
  {
    type = "energy-shield-equipment",
    name = "uranium-nano-armor",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/uranium_nano_armor_equipment.png",
      width = 64,
      height = 64,
      priority = "medium"
    },
    shape = { width = 2, height = 2, type = "full" },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "200kJ",
      input_flow_limit = "8MW",
      usage_priority = "primary-input"
    },
    max_shield_value = 10000, --1000MJ to fully charge and 125s
    energy_per_shield = "100kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  --------------item
  {
    type = "item",
    name = "uranium-nano-armor",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/uraniumnano.png",
    icon_size = 32,
    place_as_equipment_result = "uranium-nano-armor",
    subgroup = "ht_shield",
    order = "d[chargepack]-a[chargepack-1-small-fullycharged]",
    stack_size = 5,
    default_request_amount = 4
  },
  ----------------------------------
  {
    type = "recipe",
    name = "uranium-nano-armor",
    categories = {"advanced-crafting"},
    ingredients =
    {
      { name = "ht-uranium-armor-unworn", amount = 1,   type = "item" },
      { name = "productivity-module-3",   amount = 4,   type = "item" },
      { name = "flying-robot-frame",      amount = 100, type = "item" },
    },
    enabled = false,
    subgroup = "ht_shield",
    order = "f",
    energy_required = 600,
    results = { { type = "item", name = "uranium-nano-armor", amount = 1 }, }
  },
  --------------------------------vehicle uranium nano armor x2
  {
    type = "energy-shield-equipment",
    name = "uranium-nano-armor-x2",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/nano-x2.png",
      width = 86,
      height = 64,
      priority = "medium"
    },
    shape = { width = 3, height = 2, type = "full" },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "200kJ",
      input_flow_limit = "16MW",
      usage_priority = "primary-input"
    },
    max_shield_value = 20000,
    energy_per_shield = "95kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  --------------item
  {
    type = "item",
    name = "uranium-nano-armor-x2",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/nano-x2-icon.png",
    icon_size = 32,
    place_as_equipment_result = "uranium-nano-armor-x2",
    subgroup = "ht_shield",
    order = "d[chargepack]-a[chargepack-1-small-fullycharged]",
    stack_size = 5,
    default_request_amount = 4
  },
  ----------------------------------
  {
    type = "recipe",
    name = "uranium-nano-armor-x2",
    --category = "advanced-crafting",
    ingredients =
    {
      { name = "uranium-nano-armor", amount = 2, type = "item" },
      --{"uranium-nano-armor", 1},
      --{"productivity-module-3", 4},
      --{"flying-robot-frame", 100},
    },
    enabled = false,
    subgroup = "ht_shield",
    order = "f",
    energy_required = 10,
    results = { { type = "item", name = "uranium-nano-armor-x2", amount = 1 }, }
  },
  --------------------------------vehicle uranium nano armor x3
  {
    type = "energy-shield-equipment",
    name = "uranium-nano-armor-x3",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/nano-x3.png",
      width = 96,
      height = 64,
      priority = "medium"
    },
    shape = { width = 4, height = 2, type = "full" },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "200kJ",
      input_flow_limit = "24MW",
      usage_priority = "primary-input"
    },
    max_shield_value = 30000,
    energy_per_shield = "90kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  --------------item
  {
    type = "item",
    name = "uranium-nano-armor-x3",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/nano-x3-icon.png",
    icon_size = 32,
    place_as_equipment_result = "uranium-nano-armor-x3",
    subgroup = "ht_shield_rdy",
    order = "d[chargepack]-a[chargepack-1-small-fullycharged]",
    stack_size = 5,
    default_request_amount = 4
  },
  ----------------------------------
  {
    type = "recipe",
    name = "uranium-nano-armor-x3",
    --category = "advanced-crafting",
    ingredients =
    {
      { name = "uranium-nano-armor-x2", amount = 1, type = "item" },
      { name = "uranium-nano-armor",    amount = 1, type = "item" },
    },
    enabled = false,
    subgroup = "ht_shield_rdy",
    order = "f",
    energy_required = 10,
    results = { { type = "item", name = "uranium-nano-armor-x3", amount = 1 }, }
  },
  --------------------------------vehicle uranium nano armor-x4
  {
    type = "energy-shield-equipment",
    name = "uranium-nano-armor-x4",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/nano-x4.png",
      width = 128,
      height = 64,
      priority = "medium"
    },
    shape = { width = 5, height = 2, type = "full" },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "200kJ",
      input_flow_limit = "32MW",
      usage_priority = "primary-input"
    },
    max_shield_value = 40000,
    energy_per_shield = "80kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  --------------item
  {
    type = "item",
    name = "uranium-nano-armor-x4",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/nano-x4-icon.png",
    icon_size = 32,
    place_as_equipment_result = "uranium-nano-armor-x4",
    subgroup = "ht_shield_rdy",
    order = "d[chargepack]-a[chargepack-1-small-fullycharged]",
    stack_size = 5,
    default_request_amount = 4
  },
  ----------------------------------
  {
    type = "recipe",
    name = "uranium-nano-armor-x4",
    --category = "advanced-crafting",
    ingredients =
    {
      { name = "uranium-nano-armor-x3", amount = 1, type = "item" },
      { name = "uranium-nano-armor",    amount = 1, type = "item" },
    },
    enabled = false,
    subgroup = "ht_shield_rdy",
    order = "f",
    energy_required = 10,
    results = { { type = "item", name = "uranium-nano-armor-x4", amount = 1 }, }
  },
  --------------------------------vehicle uranium nano armor-x5
  {
    type = "energy-shield-equipment",
    name = "uranium-nano-armor-x5",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/shield/nano-x5.png",
      width = 160,
      height = 64,
      priority = "medium"
    },
    shape = { width = 5, height = 2, type = "full" },
    energy_source =
    {
      type = "electric",
      buffer_capacity = "200kJ",
      input_flow_limit = "40MW",
      usage_priority = "primary-input"
    },
    max_shield_value = 50000,
    energy_per_shield = "70kJ",
    categories = { "steam", "diesel", "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  --------------item
  {
    type = "item",
    name = "uranium-nano-armor-x5",
    icon = "__WipMod_HeavyTank__/graphics/equipments/shield/nano-x5-icon.png",
    icon_size = 32,
    place_as_equipment_result = "uranium-nano-armor-x5",
    subgroup = "ht_shield_rdy",
    order = "d[chargepack]-a[chargepack-1-small-fullycharged]",
    stack_size = 5,
    default_request_amount = 4
  },
  ----------------------------------
  {
    type = "recipe",
    name = "uranium-nano-armor-x5",
    --category = "advanced-crafting",
    ingredients =
    {
      { name = "uranium-nano-armor-x4", amount = 1, type = "item" },
      { name = "uranium-nano-armor",    amount = 1, type = "item" },
    },
    enabled = false,
    subgroup = "ht_shield_rdy",
    order = "f",
    energy_required = 10,
    results = { { type = "item", name = "uranium-nano-armor-x5", amount = 1 }, }
  },



})
