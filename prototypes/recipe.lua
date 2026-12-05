data:extend(
  {
    -----------------------------------------------------------------------------------------------
    -------------------------------------------------------------Experimental TANK------------------------
    -----------------------------------------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_experimental_tank",
      energy_required = 120,
      categories = {"advanced-crafting"},
      enabled = false,
      subgroup = "experimental-tank",
      order = "a",
      ingredients =
      {
        { name = "HeavyTank_heavy_tank",  amount = 1,   type = "item" },
        { name = "dark-armor-unworn",     amount = 8,   type = "item" },
        { name = "repair-pack",           amount = 400, type = "item" },
        { name = "speed-module-3",        amount = 25,  type = "item" },
        { name = "productivity-module-3", amount = 25,  type = "item" },
      },
      results = { { name = "HeavyTank_experimental_tank", amount = 1, type = "item" } },
    },

    -----------------------------------------------------------------------------------------------
    -------------------------------------------------------------HEAVY TANK------------------------
    -----------------------------------------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_heavy_track",
      energy_required = 30,
      categories = {"advanced-crafting"},
      enabled = false,
      subgroup = "heavy-tank",
      ingredients =
      {
        { name = "express-transport-belt", amount = 20, type = "item" },
        { name = "flying-robot-frame",     amount = 2,  type = "item" },
        { name = "steel-plate",            amount = 50, type = "item" },
        { name = "plastic-bar",            amount = 50, type = "item" },
      },
      results = { { name = "HeavyTank_heavy_track", amount = 1, type = "item" } },
    },
    -------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_heavy_frame",
      energy_required = 60,
      categories = {"advanced-crafting"},
      enabled = false,
      subgroup = "heavy-tank",
      ingredients =
      {
        { name = "substation",         amount = 10,  type = "item" },
        { name = "flying-robot-frame", amount = 10,  type = "item" },
        { name = "steel-plate",        amount = 250, type = "item" },
        { name = "plastic-bar",        amount = 250, type = "item" },
      },
      results = { { name = "HeavyTank_heavy_frame", amount = 1, type = "item" } },
    },
    -------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_heavy_tower",
      categories = {"advanced-crafting"},
      energy_required = 60,
      enabled = false,
      subgroup = "heavy-tank",
      ingredients =
      {
        { name = "rocket-launcher",       amount = 10,  type = "item" },
        { name = "speed-module-2",        amount = 5,   type = "item" },
        { name = "productivity-module-2", amount = 5,   type = "item" },
        { name = "gun-turret",            amount = 6,   type = "item" },
        { name = "steel-plate",           amount = 100, type = "item" },
        { name = "processing-unit",       amount = 50,  type = "item" },

      },
      results = { { name = "HeavyTank_heavy_tower", amount = 1, type = "item" } },
    },
    -------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_heavy_engine",
      categories = {"advanced-crafting"},
      energy_required = 60,
      enabled = false,
      subgroup = "heavy-tank",
      ingredients =
      {
        { name = "steel-plate",      amount = 500, type = "item" },
        { name = "advanced-circuit", amount = 500, type = "item" },
        { name = "copper-plate",     amount = 500, type = "item" },
      },
      results = { { name = "HeavyTank_heavy_engine", amount = 1, type = "item" } },
    },
    -------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_heavy_tank",
      energy_required = 120,
      categories = {"advanced-crafting"},
      enabled = false,
      subgroup = "heavy-tank",
      ingredients =
      {
        { name = "HeavyTank_heavy_track",  amount = 4,   type = "item" },
        { name = "HeavyTank_heavy_frame",  amount = 1,   type = "item" },
        { name = "HeavyTank_heavy_tower",  amount = 1,   type = "item" },
        { name = "HeavyTank_heavy_engine", amount = 1,   type = "item" },
        { name = "repair-pack",            amount = 100, type = "item" },
      },
      results = { { name = "HeavyTank_heavy_tank", amount = 1, type = "item" } },
    },
    ------------------------------------------------------------------------------------------------------------------------------------------------
    -------------------------------------------------------------MEDIUM TANK-------------------------------------------------------------------------
    ------------------------------------------------------------------------------------------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_medium_track",
      energy_required = 15,
      enabled = false,
      categories = {"advanced-crafting"},
      subgroup = "medium-tank",
      ingredients =
      {
        { name = "fast-transport-belt",  amount = 20, type = "item" },
        { name = "electric-engine-unit", amount = 2,  type = "item" },
        { name = "steel-plate",          amount = 25, type = "item" },
        { name = "copper-plate",         amount = 25, type = "item" },
      },
      results = { { name = "HeavyTank_medium_track", amount = 1, type = "item" } },
    },
    -------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_medium_frame",
      energy_required = 30,
      categories = {"advanced-crafting"},
      enabled = false,
      subgroup = "medium-tank",
      ingredients =
      {
        { name = "storage-tank",         amount = 3,   type = "item" },
        { name = "electric-engine-unit", amount = 10,  type = "item" },
        { name = "steel-plate",          amount = 100, type = "item" },
        { name = "iron-gear-wheel",      amount = 100, type = "item" },
      },
      results = { { name = "HeavyTank_medium_frame", amount = 1, type = "item" } },
    },
    -------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_medium_tower",
      energy_required = 30,
      categories = {"advanced-crafting"},
      enabled = false,
      subgroup = "medium-tank",
      ingredients =
      {
        { name = "rocket-launcher",  amount = 10,  type = "item" },
        { name = "gun-turret",       amount = 6,   type = "item" },
        { name = "steel-plate",      amount = 100, type = "item" },
        { name = "advanced-circuit", amount = 100, type = "item" },
      },
      results = { { name = "HeavyTank_medium_tower", amount = 1, type = "item" } },
    },
    -------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_medium_engine",
      energy_required = 30,
      categories = {"advanced-crafting"},
      enabled = false,
      subgroup = "medium-tank",
      ingredients =
      {
        { name = "pump",             amount = 20, type = "item" },
        { name = "advanced-circuit", amount = 50, type = "item" },
        { name = "engine-unit",      amount = 50, type = "item" },
        { name = "steel-plate",      amount = 25, type = "item" },
      },
      results = { { name = "HeavyTank_medium_engine", amount = 1, type = "item" } },
    },
    -------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_medium_tank",
      energy_required = 60,
      categories = {"advanced-crafting"},
      enabled = false,
      subgroup = "medium-tank",
      ingredients =
      {
        { name = "HeavyTank_medium_track",  amount = 4,  type = "item" },
        { name = "HeavyTank_medium_frame",  amount = 1,  type = "item" },
        { name = "HeavyTank_medium_tower",  amount = 1,  type = "item" },
        { name = "HeavyTank_medium_engine", amount = 1,  type = "item" },
        { name = "repair-pack",             amount = 50, type = "item" },
      },
      results = { { name = "HeavyTank_medium_tank", amount = 1, type = "item" } },
    },
    ------------------------------------------------------------------------------------------------------------------------------------------------
    -------------------------------------------------------------SCRAP TANK-------------------------------------------------------------------------
    ------------------------------------------------------------------------------------------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_scrap_track",
      energy_required = 10,
      enabled = false,
      subgroup = "scrap-tank",
      ingredients =
      {
        { name = "transport-belt", amount = 20, type = "item" },
        { name = "engine-unit",    amount = 2,  type = "item" },
        { name = "iron-plate",     amount = 25, type = "item" },
        { name = "copper-plate",   amount = 20, type = "item" },
      },
      results = { { name = "HeavyTank_scrap_track", amount = 1, type = "item" } },
    },
    -------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_scrap_frame",
      energy_required = 20,
      enabled = false,
      subgroup = "scrap-tank",
      ingredients =
      {
        { name = "boiler",       amount = 10,  type = "item" },
        { name = "engine-unit",  amount = 10,  type = "item" },
        { name = "iron-plate",   amount = 200, type = "item" },
        { name = "copper-plate", amount = 200, type = "item" },
      },
      results = { { name = "HeavyTank_scrap_frame", amount = 1, type = "item" } },
    },
    -------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_scrap_tower",
      energy_required = 20,
      enabled = false,
      subgroup = "scrap-tank",
      ingredients =
      {
        { name = "submachine-gun", amount = 2,   type = "item" },
        { name = "pipe",           amount = 20,  type = "item" },
        { name = "iron-plate",     amount = 150, type = "item" },
        { name = "copper-plate",   amount = 75,  type = "item" },
      },
      results = { { name = "HeavyTank_scrap_tower", amount = 1, type = "item" } },
    },
    -------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_scrap_engine",
      energy_required = 20,
      enabled = false,
      subgroup = "scrap-tank",
      ingredients =
      {
        { name = "steam-engine",       amount = 4,  type = "item" },
        { name = "electronic-circuit", amount = 50, type = "item" },
        { name = "iron-gear-wheel",    amount = 25, type = "item" },
        { name = "copper-plate",       amount = 75, type = "item" },
      },
      results = { { name = "HeavyTank_scrap_engine", amount = 1, type = "item" } },
    },
    -------------------------------------------------------------
    {
      type = "recipe",
      name = "HeavyTank_scrap_tank",
      energy_required = 30,
      enabled = false,
      subgroup = "scrap-tank",
      ingredients =
      {
        { name = "HeavyTank_scrap_track",  amount = 4,  type = "item" },
        { name = "HeavyTank_scrap_frame",  amount = 1,  type = "item" },
        { name = "HeavyTank_scrap_tower",  amount = 1,  type = "item" },
        { name = "HeavyTank_scrap_engine", amount = 1,  type = "item" },
        { name = "repair-pack",            amount = 10, type = "item" },
      },
      results = { { name = "HeavyTank_scrap_tank", amount = 1, type = "item" } },
    },
    ------------------------------------------------------------------------------------------------------------------------------------------------
    -------------------------------------------------------------FUEL-------------------------------------------------------------------------
    ------------------------------------------------------------------------------------------------------------------------------------------------
    {
      type = "recipe",
      name = "heavy-diesel",
      categories = {"chemistry"},
      energy_required = 1,
      enabled = false,
      ingredients =
      {
        { type = "fluid", name = "heavy-oil", amount = 10 }
      },
      results =
      {
        { type = "item", name = "heavy-diesel", amount = 10 }
      },
      main_product = "",
      icon = "__WipMod_HeavyTank__/graphics/icons/heavyfuel.png",
      icon_size = 32,
      subgroup = "heavy-tank-fuel",
      order = "a",
      crafting_machine_tint =
      {
        primary = { r = 0.290, g = 0.027, b = 0.000, a = 0.000 },   -- #49060000
        secondary = { r = 0.722, g = 0.465, b = 0.190, a = 0.000 }, -- #b8763000
        tertiary = { r = 0.870, g = 0.365, b = 0.000, a = 0.000 },  -- #dd5d0000
      }
    },
    --------------------------------------------------------------------------------
    {
      type = "recipe",
      name = "light-diesel",
      categories = {"chemistry"},
      energy_required = 1,
      enabled = false,
      ingredients =
      {
        { type = "fluid", name = "light-oil", amount = 10 }
      },
      results =
      {
        { type = "item", name = "light-diesel", amount = 10 }
      },
      main_product = "",
      icon = "__WipMod_HeavyTank__/graphics/icons/lightfuel.png",
      icon_size = 32,
      subgroup = "heavy-tank-fuel",
      order = "b",
      crafting_machine_tint =
      {
        primary = { r = 0.290, g = 0.027, b = 0.000, a = 0.000 },   -- #49060000
        secondary = { r = 0.722, g = 0.465, b = 0.190, a = 0.000 }, -- #b8763000
        tertiary = { r = 0.870, g = 0.365, b = 0.000, a = 0.000 },  -- #dd5d0000
      }
    },
    --------------------------------------------------------------------------------
    {
      type = "recipe",
      name = "LPG",
      categories = {"chemistry"},
      energy_required = 1,
      enabled = false,
      ingredients =
      {
        { type = "fluid", name = "petroleum-gas", amount = 10 }
      },
      results =
      {
        { type = "item", name = "LPG", amount = 10 }
      },
      main_product = "",
      icon = "__WipMod_HeavyTank__/graphics/icons/gasfuel.png",
      icon_size = 32,
      subgroup = "heavy-tank-fuel",
      order = "c",
      crafting_machine_tint =
      {
        primary = { r = 0.290, g = 0.027, b = 0.000, a = 0.000 },   -- #49060000
        secondary = { r = 0.722, g = 0.465, b = 0.190, a = 0.000 }, -- #b8763000
        tertiary = { r = 0.870, g = 0.365, b = 0.000, a = 0.000 },  -- #dd5d0000
      }
    },
    --------------------------------------------------------------------------------
		{
      type = "recipe",
      name = "deep-water",
      energy_required = 10,
      enabled = false,
      categories = {"chemistry"},
      ingredients = { { type = "fluid", name = "water", amount = 100 } },
      icon = "__base__/graphics/icons/fluid/water.png",
      subgroup = "heavy-tank-fuel",
      order = "e",
      results =
      {
        {
          name = "deep-water",
          type = "fluid",
          amount = 100
        },
      },
      crafting_machine_tint =
      {
        primary = { r = 0.970, g = 0.0, b = 0.000, a = 0.000 },
        secondary = { r = 0.350, g = 0.0, b = 0.0, a = 0.0 },
        tertiary = { r = 0.430, g = 0.0, b = 0.0, a = 0.000 },
      }
    },
    {
      type = "recipe",
      name = "iodine-from-seaweed",
      energy_required = 2,
      enabled = false,
      categories = {"chemistry"},
      ingredients = { { type = "fluid", name = "deep-water", amount = 100 } },
      icon = "__WipMod_HeavyTank__/graphics/icons/iodine.png",
      icon_size = 32,
      subgroup = "heavy-tank-fuel",
      order = "f",
      results =
      {
        {
          name = "iodine-powder",
          independent_probability = 0.05, --0.05
          type = "item",
          amount = 1
        },
        --	  {",0}
        --	  {
        --       name = "iodine-123",
        --       probability = 0.01,
        --      amount = 1
        --    },
      },
      crafting_machine_tint =
      {
        primary = { r = 0.970, g = 0.0, b = 0.000, a = 0.000 },
        secondary = { r = 0.350, g = 0.0, b = 0.0, a = 0.0 },
        tertiary = { r = 0.430, g = 0.0, b = 0.0, a = 0.000 },
      }
    },
    --------------------------------------------------------------------------------
    {
      type = "recipe",
      name = "cyclotron-enrichment-process",
      energy_required = 20,
      enabled = false,
      categories = {"centrifuging"},
      ingredients = { { name = "iodine-powder", amount = 10, type = "item" } },
      icon = "__WipMod_HeavyTank__/graphics/icons/iodine-123.png",
      icon_size = 32,
      subgroup = "heavy-tank-fuel",
      order = "g",
      results = { { name = "iodine-123", amount = 1, type = "item" } },
    },
    --------------------------------------------------------------------------------
    {
      type = "recipe",
      name = "iodine-fuel-cell",
      energy_required = 20,
      enabled = false,
      categories = {"centrifuging"},
      ingredients = {
        { name = "iodine-123", amount = 5, type = "item" },
        { name = "iron-plate", amount = 2, type = "item" }
      },
      icon = "__WipMod_HeavyTank__/graphics/icons/iodine-cell.png",
      icon_size = 32,
      subgroup = "heavy-tank-fuel",
      order = "h",
      results = { { name = "iodine-fuel-cell", amount = 1, type = "item" } },
    },

  })

--Space age changes.
if mods["space-age"] then
  --table.insert(data.raw["recipe"]["HeavyTank_experimental_tank"].ingredients,{"tungsten-plate", 500})
  data.raw["recipe"]["HeavyTank_experimental_tank"].ingredients = {
    { name = "HeavyTank_heavy_tank",  amount = 1,   type = "item" },
    { name = "dark-armor-unworn",     amount = 8,   type = "item" },
    { name = "speed-module-3",        amount = 25,  type = "item" },
    { name = "productivity-module-3", amount = 25,  type = "item" },
    { name = "repair-pack",           amount = 400, type = "item" },
    { name = "tungsten-plate",        amount = 250, type = "item" },
    { name = "quantum-processor",     amount = 150, type = "item" },
  }

  data.raw["recipe"]["HeavyTank_heavy_track"].ingredients = {
    { name = "express-transport-belt", amount = 20, type = "item" },
    { name = "flying-robot-frame",     amount = 2,  type = "item" },
    { name = "tungsten-plate",         amount = 50, type = "item" },
    { name = "plastic-bar",            amount = 50, type = "item" },
  }


  data.raw["recipe"]["HeavyTank_heavy_frame"].ingredients = {
    { name = "substation",         amount = 10,  type = "item" },
    { name = "flying-robot-frame", amount = 10,  type = "item" },
    { name = "tungsten-plate",     amount = 250, type = "item" },
    { name = "plastic-bar",        amount = 250, type = "item" },
    { name = "superconductor",     amount = 100, type = "item" },
    { name = "holmium-plate",      amount = 100, type = "item" },
  }

  data.raw["recipe"]["HeavyTank_heavy_tower"].ingredients = {
    { name = "rocket-launcher",       amount = 10,  type = "item" },
    { name = "teslagun",              amount = 1,   type = "item" },
    { name = "speed-module-2",        amount = 5,   type = "item" },
    { name = "productivity-module-2", amount = 5,   type = "item" },
    { name = "gun-turret",            amount = 6,   type = "item" },
    { name = "tungsten-plate",        amount = 100, type = "item" },
    { name = "processing-unit",       amount = 50,  type = "item" },
  }

  data.raw["recipe"]["HeavyTank_heavy_engine"].ingredients = {
    { name = "tungsten-plate",   amount = 500, type = "item" },
    { name = "advanced-circuit", amount = 500, type = "item" },
    { name = "copper-plate",     amount = 500, type = "item" },
  }

  data.raw["recipe"]["HeavyTank_heavy_tank"].ingredients = {
    { name = "HeavyTank_heavy_track",  amount = 4,   type = "item" },
    { name = "HeavyTank_heavy_frame",  amount = 1,   type = "item" },
    { name = "HeavyTank_heavy_tower",  amount = 1,   type = "item" },
    { name = "HeavyTank_heavy_engine", amount = 1,   type = "item" },
    { name = "repair-pack",            amount = 100, type = "item" },
    { name = "supercapacitor",         amount = 50,  type = "item" },
  }

end