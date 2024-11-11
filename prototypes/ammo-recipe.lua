data:extend({

  --------------------------------------------------------------------------------------------------------
  ----------------------------------------------------AMMUNITIONS-----------------------------------------
  --------------------------------------------------------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-concussive-cannon-shell",
    energy_required = 20,
    enabled = false,
    subgroup = "experimental-tank",
    category = "advanced-crafting",
    order = "b",
    ingredients =
    {
      { name = "low-density-structure", amount = 10,   type = "item" },
      { name = "rocket-fuel",           amount = 10,   type = "item" },
      { name = "heat-pipe",             amount = 4,    type = "item" },
      { name = "steam",                 amount = 1000, type = "fluid" },
    },
    results = { { name = "HeavyTank-concussive-cannon-shell", type = "item", amount = 1 } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-plasma-cannon-shell",
    energy_required = 20,
    enabled = false,
    subgroup = "experimental-tank",
    category = "advanced-crafting",
    order = "c",
    ingredients =
    {
      { name = "low-density-structure", amount = 10, type = "item" },
      { name = "battery",               amount = 20, type = "item" },
      { name = "rocket-fuel",           amount = 10, type = "item" },
      { name = "processing-unit",   amount = 2,  type = "item" },
    },
    results = { { name = "HeavyTank-plasma-cannon-shell", type = "item", amount = 1 } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-uranium-cluster-shell",
    energy_required = 20,
    enabled = false,
    subgroup = "experimental-tank",
    category = "advanced-crafting",
    order = "d",
    ingredients =
    {
      { name = "low-density-structure", amount = 10, type = "item" },
      { name = "uranium-238",           amount = 40, type = "item" },
      { name = "rocket-fuel",           amount = 10, type = "item" },
    },
    results = { { name = "HeavyTank-uranium-cluster-shell", type = "item", amount = 1 } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-uranium-piercing-cannon-shell",
    energy_required = 20,
    enabled = false,
    subgroup = "experimental-tank",
    category = "advanced-crafting",
    order = "e",
    ingredients =
    {
      { name = "low-density-structure", amount = 10, type = "item" },
      { name = "uranium-238",           amount = 40, type = "item" },
      { name = "rocket-fuel",           amount = 10, type = "item" },
    },
    results = { { name = "HeavyTank-uranium-piercing-cannon-shell", type = "item", amount = 1 } },
  },
  ------------------------------------------------------- -------------------------------------------------------
  --------------------------------------------------------------------------------------------------------------
  --------------------------------------------------------------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-crude-cannon-shell",
    energy_required = 10,
    enabled = false,
    subgroup = "heavy-tank-shells",
    order = "a",
    ingredients =
    {
      { name = "steel-plate",  amount = 2, type = "item" },
      { name = "copper-plate", amount = 8, type = "item" },
      { name = "coal",         amount = 8, type = "item" },
    },
    results = { { name = "HeavyTank-crude-cannon-shell", type = "item", amount = 1 } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-piercing-cannon-shell",
    energy_required = 10,
    enabled = false,
    subgroup = "heavy-tank-shells",
    order = "e",
    ingredients =
    {
      { name = "steel-plate", amount = 25, type = "item" },
      { name = "plastic-bar", amount = 20, type = "item" },
      { name = "explosives",  amount = 40, type = "item" },
    },
    results = { { name = "HeavyTank-piercing-cannon-shell", type = "item", amount = 1 } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-basic-cannon-shell",
    energy_required = 10,
    enabled = false,
    subgroup = "heavy-tank-shells",
    order = "b",
    ingredients =
    {
      { name = "steel-plate", amount = 5, type = "item" },
      { name = "plastic-bar", amount = 4, type = "item" },
      { name = "explosives",  amount = 4, type = "item" },
    },
    results = { { name = "HeavyTank-basic-cannon-shell", type = "item", amount = 1 } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-explosive-cannon-shell",
    energy_required = 10,
    enabled = false,
    subgroup = "heavy-tank-shells",
    order = "c",
    ingredients =
    {
      { name = "steel-plate", amount = 5,  type = "item" },
      { name = "plastic-bar", amount = 4,  type = "item" },
      { name = "explosives",  amount = 20, type = "item" },
    },
    results = { { name = "HeavyTank-explosive-cannon-shell", type = "item", amount = 1 } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-cluster-shell",
    energy_required = 10,
    enabled = false,
    subgroup = "heavy-tank-shells",
    order = "d",
    ingredients =
    {
      { name = "steel-plate", amount = 25, type = "item" },
      { name = "plastic-bar", amount = 20, type = "item" },
      { name = "explosives",  amount = 40, type = "item" },
    },
    results = { { name = "HeavyTank-cluster-shell", type = "item", amount = 1 } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-uranium-cannon-shell",
    energy_required = 10,
    enabled = false,
    subgroup = "heavy-tank-shells",
    order = "f",
    ingredients =
    {
      { name = "low-density-structure", amount = 4,  type = "item" },
      { name = "uranium-238",           amount = 20, type = "item" },
      { name = "rocket-fuel",           amount = 4,  type = "item" },
    },
    results = { { name = "HeavyTank-uranium-cannon-shell", type = "item", amount = 1 } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-atomic-cannon-shell",
    energy_required = 10,
    enabled = false,
    subgroup = "heavy-tank-shells",
    order = "g",
    ingredients =
    {
      { name = "low-density-structure", amount = 4,  type = "item" },
      { name = "uranium-235",           amount = 50, type = "item" },
      { name = "rocket-fuel",           amount = 4,  type = "item" },
      { name = "processing-unit",       amount = 25, type = "item" },
    },
    results = { { name = "HeavyTank-atomic-cannon-shell", type = "item", amount = 1 } },

  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-crude-autocannon-shell",
    energy_required = 5,
    enabled = false,
    subgroup = "heavy-tank-auto",
    order = "a",
    ingredients =
    {
      { name = "steel-plate",  amount = 2, type = "item" },
      { name = "copper-plate", amount = 8, type = "item" },
      { name = "coal",         amount = 8, type = "item" },
    },
    results = { { name = "HeavyTank-crude-autocannon-shell", type = "item", amount = 1 } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-autocannon-shell",
    energy_required = 5,
    enabled = false,
    subgroup = "heavy-tank-auto",
    order = "b",
    ingredients =
    {
      { name = "steel-plate", amount = 10, type = "item" },
      { name = "plastic-bar", amount = 5,  type = "item" },
      { name = "explosives",  amount = 10, type = "item" },
    },
    results = { { name = "HeavyTank-autocannon-shell", type = "item", amount = 1 } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-fire-autocannon-shell",
    energy_required = 5,
    category = "chemistry",
    enabled = false,
    subgroup = "heavy-tank-auto",
    order = "e",
    ingredients =
    {
      { name = "HeavyTank-autocannon-shell", amount = 1,         type = "item" },
      { type = "fluid",                      name = "heavy-oil", amount = 25 },
      { type = "fluid",                      name = "light-oil", amount = 25 },
    },
    results = { { name = "HeavyTank-fire-autocannon-shell", amount = 1, type = "item" } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-acid-autocannon-shell",
    energy_required = 5,
    category = "chemistry",
    enabled = false,
    subgroup = "heavy-tank-auto",
    order = "f",
    ingredients =
    {
      { name = "HeavyTank-autocannon-shell", amount = 1,             type = "item" },
      --{"sulfuric-acid-barrel", 1},
      { type = "fluid",                      name = "sulfuric-acid", amount = 50 },
    },
    results = { { name = "HeavyTank-acid-autocannon-shell", amount = 1, type = "item" } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-multi-rocket",
    energy_required = 0.5,
    enabled = false,
    subgroup = "heavy-tank-rockets",
    order = "a",
    ingredients =
    {
      { name = "rocket",     amount = 1,  type = "item" },
      { name = "explosives", amount = 15, type = "item" },
    },
    results = { { name = "HeavyTank-multi-rocket", amount = 1, type = "item" } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-multi-acid-rocket",
    energy_required = 1,
    category = "chemistry",
    enabled = false,
    subgroup = "heavy-tank-rockets",
    order = "c",
    ingredients =
    {
      { name = "rocket", amount = 1,             type = "item" },
      { type = "fluid",  name = "sulfuric-acid", amount = 50 },
    },
    results = { { name = "HeavyTank-multi-acid-rocket", amount = 1, type = "item" } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-multi-napalm-rocket",
    energy_required = 1,
    category = "chemistry",
    enabled = false,
    subgroup = "heavy-tank-rockets",
    order = "b",
    ingredients =
    {
      { name = "rocket", amount = 1,         type = "item" },
      { type = "fluid",  name = "heavy-oil", amount = 25 },
      { type = "fluid",  name = "light-oil", amount = 25 },
    },
    results = { { name = "HeavyTank-multi-napalm-rocket", amount = 1, type = "item" } },
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-multi-storm-rocket",
    category = "chemistry",
    ingredients =
    {
      { name = "rocket",           amount = 1,     type = "item" },
      { name = "advanced-circuit", amount = 1,     type = "item" },
      { type = "fluid",            name = "steam", amount = 100 },
    },
    enabled = false,
    subgroup = "heavy-tank-rockets",
    order = "k",
    energy_required = 1,
    results =
    {
      { type = "item", name = "HeavyTank-multi-storm-rocket", amount = 1 },
    }
  },
  -------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-uranium-rocket",
    ingredients =
    {
      { name = "low-density-structure", amount = 4,  type = "item" },
      { name = "uranium-238",           amount = 20, type = "item" },
      { name = "rocket-fuel",           amount = 4,  type = "item" },
    },
    enabled = false,
    subgroup = "heavy-tank-rockets",
    order = "l",
    energy_required = 1,
    results =
    {
      { type = "item", name = "HeavyTank-uranium-rocket", amount = 1 },
    }
  },
  ----------------
  {
    type = "recipe",
    name = "heavy-land-mine",
    energy_required = 10,
    enabled = false,
    subgroup = "ht_equipment",
    order = "g",
    ingredients =
    {
      { name = "land-mine",  amount = 1, type = "item" },
      { name = "explosives", amount = 5, type = "item" },
    },
    results = { { name = "heavy-land-mine", amount = 1, type = "item" } },
  },
  ----------------
  {
    type = "recipe",
    name = "normal-land-mine",
    energy_required = 0.05,
    enabled = false,
    subgroup = "ht_equipment",
    order = "f",
    ingredients =
    {
      { name = "land-mine", amount = 1, type = "item" },
    },
    results = { { name = "normal-land-mine", amount = 1, type = "item" } },
  },


})
