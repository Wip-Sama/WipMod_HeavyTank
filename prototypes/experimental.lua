local pull = -2
local dmg = 0
local aoe = 10

data:extend
({

  --- HE SHELLS
  {
    type = "recipe",
    name = "HeavyTank-autocannon-he-shell",
    energy_required = 5,
    enabled = false,
    subgroup = "heavy-tank-auto",
    order = "c",
    ingredients =
    {
      { name = "HeavyTank-autocannon-shell", amount = 1,  type = "item" },
      { name = "explosives",                 amount = 10, type = "item" },
    },
    results = { { name = "HeavyTank-autocannon-he-shell", amount = 1, type = "item" } },
  },


  -------------------------------------------------------
  {
    type = "ammo",
    name = "HeavyTank-autocannon-he-shell",
    icon = "__WipMod_HeavyTank__/graphics/icons/25mm-autocannon-mag-he.png",
    icon_size = 32,
    ----flags = {"goes-to-main-inventory"},
    ammo_category = "HeavyTank-autocannon-shell",
    ammo_type =
    {
      categories = {"HeavyTank-autocannon-shell"},
      --			target_type = "direction",
      action =
      {
        type = "direct",
        repeat_count = 2,
        action_delivery =
        {
          type = "projectile",
          projectile = "25mm-he-shell",
          starting_speed = 4,
          direction_deviation = 0.03,
          range_deviation = 0,
          max_range = 75,
          min_range = 0,
        }
      },
    },
    magazine_size = 10,
    subgroup = "heavy-tank-auto",
    order = "a[basic-clips]-b[piercing-rounds-magazine]",
    stack_size = 200
  },

  -------------------------------------------------------
  {
    type = "projectile",
    name = "25mm-he-shell",
    flags = { "not-on-map" },
		hidden_in_factoriopedia = true,
    collision_box = { { -1.00, -1.00 }, { 1.00, 1.00 } },
    acceleration = 0,
    -- direction_only = true,
    action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects =
        {
          {
            type = "damage",
            damage = { amount = 150, type = "physical" }
          }
        }
      }
    },
    final_action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects =
        {
          {
            type = "create-entity",
            entity_name = "explosion"
          },
          {
            type = "nested-result",
            action =
            {
              type = "area",
              radius = 3,
              action_delivery =
              {
                type = "instant",
                target_effects =
                {
                  {
                    type = "damage",
                    damage = { amount = 100, type = "explosion" }
                  },
                }
              }
            }
          },
        }
      }
    },
    animation =
    {
      filename = "__WipMod_HeavyTank__/graphics/entities/25mmShell.png",
      frame_count = 1,
      width = 12,
      height = 125,
      priority = "high"
    },
  },
  -----------------------------------------------------------------


  --- Cluster SHELLS
  {
    type = "recipe",
    name = "HeavyTank-autocannon-cluster-shell",
    energy_required = 5,
    enabled = false,
    subgroup = "heavy-tank-auto",
    order = "d",
    ingredients =
    {
      { name = "HeavyTank-autocannon-shell", amount = 1, type = "item" },
      { name = "explosives",                 amount = 5, type = "item" },
      { name = "iron-plate",                 amount = 5, type = "item" },
    },
    results = { { name = "HeavyTank-autocannon-cluster-shell", amount = 1, type = "item" } },
  },


  -------------------------------------------------------
  {
    type = "ammo",
    name = "HeavyTank-autocannon-cluster-shell",
    icon = "__WipMod_HeavyTank__/graphics/icons/25mm-autocannon-mag-cluster.png",
    icon_size = 32,
    ammo_category = "HeavyTank-autocannon-shell",
    ammo_type =
    {
      categories = {"HeavyTank-autocannon-shell"},
      --			target_type = "direction",
      action =
      {
        type = "direct",
        repeat_count = 2,
        action_delivery =
        {
          type = "projectile",
          projectile = "25mm-cluster-shell",
          starting_speed = 4,
          direction_deviation = 0.03,
          range_deviation = 0,
          max_range = 75,
          min_range = 0,
        }
      },
    },
    magazine_size = 10,
    subgroup = "heavy-tank-auto",
    order = "a[basic-clips]-b[piercing-rounds-magazine]",
    stack_size = 200
  },

  -------------------------------------------------------
  {
    type = "projectile",
    name = "25mm-cluster-shell",
    flags = { "not-on-map" },
		hidden_in_factoriopedia = true,
    collision_box = { { -1.00, -1.00 }, { 1.00, 1.00 } },
    acceleration = 0,
    -- direction_only = true,
    action =
    {
      {
        type = "cluster",
        cluster_count = 5,
        distance = 5,
        distance_deviation = 2.5,
        action_delivery =
        {
          type = "projectile",
          projectile = "heavytank-small-cluster",
          direction_deviation = 0.6,
          starting_speed = 2,
          starting_speed_deviation = 0
        }
      }
    },
    final_action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects =
        {
          {
            type = "create-entity",
            entity_name = "explosion"
          },
          {
            type = "nested-result",
            action =
            {
              type = "area",
              radius = 3,
              action_delivery =
              {
                type = "instant",
                target_effects =
                {
                  {
                    type = "damage",
                    damage = { amount = 100, type = "explosion" }
                  },
                }
              }
            }
          }
        }
      }
    },
    animation =
    {
      filename = "__WipMod_HeavyTank__/graphics/entities/25mmShell.png",
      frame_count = 1,
      width = 12,
      height = 125,
      priority = "high"
    },
  },
  -----------------------------------------------------------------
  -----------------------------------------------------------------
  {
    type = "projectile",
    name = "heavytank-small-cluster",
    flags = { "not-on-map" },
		hidden_in_factoriopedia = true,
    acceleration = 0,
    action =
    {
      {
        type = "direct",
        action_delivery =
        {
          type = "instant",
          target_effects =
          {
            {
              type = "create-entity",
              entity_name = "explosion-hit"
            },
          }
        }
      },
      {
        type = "area",
        radius = 2,
        action_delivery =
        {
          type = "instant",
          target_effects =
          {
            {
              type = "damage",
              damage = { amount = 25, type = "explosion" }
            },
          }
        }
      }
    },
    light = { intensity = 0.5, size = 4 },
    animation =
    {
      filename = "__base__/graphics/entity/grenade/grenade.png",
      frame_count = 1,
      width = 24,
      height = 24,
      priority = "high"
    },
  },
  -------------------------------------------------------------------------------------------------------
  --- Plasma SHELLS
  {
    type = "recipe",
    name = "HeavyTank-autocannon-plasma-shell",
    energy_required = 5,
    enabled = false,
    subgroup = "heavy-tank-auto",
    order = "h",
    ingredients =
    {
      { name = "HeavyTank-autocannon-shell", amount = 1, type = "item" },
      { name = "battery",                    amount = 5, type = "item" },
      { name = "processing-unit",            amount = 1, type = "item" },
    },
    results = { { name = "HeavyTank-autocannon-plasma-shell", amount = 1, type = "item" } },
  },


  -------------------------------------------------------
  {
    type = "ammo",
    name = "HeavyTank-autocannon-plasma-shell",
    icon = "__WipMod_HeavyTank__/graphics/icons/25mm-autocannon-mag-plasma.png",
    icon_size = 32,
    ammo_category = "HeavyTank-autocannon-shell",
    ammo_type =
    {
      categories = {"HeavyTank-autocannon-shell"},
      --			target_type = "direction",
      action =
      {
        type = "direct",
        repeat_count = 2,
        action_delivery =
        {
          type = "projectile",
          projectile = "25mm-plasma-shell",
          starting_speed = 4,
          direction_deviation = 0.03,
          range_deviation = 0,
          max_range = 100,
          min_range = 0,
        }
      },
    },
    magazine_size = 10,
    subgroup = "heavy-tank-auto",
    order = "a[basic-clips]-b[piercing-rounds-magazine]",
    stack_size = 200
  },

  -------------------------------------------------------
  {
    type = "projectile",
    name = "25mm-plasma-shell",
    flags = { "not-on-map" },
		hidden_in_factoriopedia = true,
    collision_box = { { -1.00, -1.00 }, { 1.00, 1.00 } },
    acceleration = 0,
    -- direction_only = true,
    action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects =
        {
          {
            type = "damage",
            damage = { amount = 100, type = "physical" }
          }
        }
      }
    },
    final_action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects =
        {
          {
            type = "create-entity",
            entity_name = "ht-small-plasma-explosion"
          },
          {
            type = "nested-result",
            action =
            {
              type = "area",
              radius = 4,
              action_delivery =
              {
                type = "instant",
                target_effects =
                {
                  {
                    type = "damage",
                    damage = { amount = 100, type = "electric" }
                  },
                  {
                    type = "damage",
                    damage = { amount = 100, type = "fire" }
                  },
                }
              }
            }
          }
        }
      }
    },
    animation =
    {
      filename = "__WipMod_HeavyTank__/graphics/entities/25mmShell.png",
      frame_count = 1,
      width = 12,
      height = 125,
      priority = "high"
    },
  },
  -----------------------------------------------------------------


  {
    type = "explosion",
    name = "ht-small-plasma-explosion",
    flags = { "not-on-map" },
		hidden_in_factoriopedia = true,
    animations =
    {
      {
        filename = "__WipMod_HeavyTank__/graphics/entities/plasma-explosion.png",
        --flags = { "compressed" },
        animation_speed = 0.5,
        width = 324,
        height = 416,
        frame_count = 36,
        shift = util.by_pixel(0, -55), --(<>,AV)(0,-220)
        scale = 0.5,
        stripes =
        {
          {
            filename = "__WipMod_HeavyTank__/graphics/entities/plasma-explosion1.png",
            width_in_frames = 6,
            height_in_frames = 3,
          },
          {
            filename = "__WipMod_HeavyTank__/graphics/entities/plasma-explosion2.png",
            width_in_frames = 6,
            height_in_frames = 3,
          }
        }
      }
    },
    light = { intensity = 1, size = 75, color = { r = 0.5, g = 1.0, b = 0.5 } },
    sound =
    {
      aggregation =
      {
        max_count = 2,
        remove = true
      },
      variations =
      {
        {
          filename = "__base__/sound/fight/large-explosion-1.ogg",
          volume = .5
        },
        {
          filename = "__base__/sound/fight/large-explosion-2.ogg",
          volume = .5
        }
      }
    },
  },


  --- belted SHELLS
  {
    type = "recipe",
    name = "HeavyTank-autocannon-belted-shell",
    energy_required = 5,
    enabled = false,
    subgroup = "heavy-tank-auto",
    order = "g",
    ingredients =
    {
      { name = "HeavyTank-autocannon-shell", amount = 10, type = "item" },
      { name = "express-transport-belt",     amount = 10, type = "item" },
    },
    results = { { name = "HeavyTank-autocannon-belted-shell", amount = 1, type = "item" } },
  },


  -------------------------------------------------------
  {
    type = "ammo",
    name = "HeavyTank-autocannon-belted-shell",
    icon = "__WipMod_HeavyTank__/graphics/icons/25mm-autocannon-mag-belted.png",
    icon_size = 32,
    ammo_category = "HeavyTank-autocannon-shell",
    ammo_type =
    {
      categories = {"HeavyTank-autocannon-shell"},
      target_type = "direction",
      cooldown_modifier = 0.2,
      action =
      {
        type = "direct",
        repeat_count = 2,
        action_delivery =
        {
          type = "projectile",
          projectile = "25mm-shell",
          starting_speed = 4,
          direction_deviation = 0.3,
          range_deviation = 0,
          max_range = 50,
          min_range = 50,
        }
      },
    },
    magazine_size = 100,
    subgroup = "heavy-tank-auto",
    order = "a[basic-clips]-b[piercing-rounds-magazine]",
    stack_size = 200
  },

  -------------------------------------------------------




  -----------------------------------------------------------------

  -- { -- Swarm Guided Rockets
  -- type = "recipe",
  -- name = "guided-swarm-rocket",
  -- energy_required = 5,
  -- enabled = true,
  -- subgroup = "heavy-tank-auto",
  -- order="z",
  -- ingredients =
  -- {
  -- {"steel-plate", 10},
  -- {"plastic-bar", 5},
  -- {"explosives", 10},

  -- result = "guided-swarm-rocket",
  -- },



  -- {
  -- type = "ammo",
  -- name = "guided-swarm-rocket",
  -- icon = "__base__/graphics/icons/rocket.png",
  -- icon_size = 32,
  -- ammo_type =
  -- {
  -- categories = {"rocket"},
  -- cooldown_modifier = 1/3,
  -- action =
  -- {
  -- type = "direct",
  -- action_delivery =
  -- {
  -- type = "projectile",
  -- projectile = "guided-swarm-rocket",
  -- starting_speed = 1,
  -- source_effects =
  -- {
  -- type = "create-entity",
  -- entity_name = "explosion-hit"
  -- }
  -- }
  -- }
  -- },
  -- subgroup = "ammo",
  -- magazine_size = 10,
  -- order = "d[rocket-launcher]-a[basic]",
  -- stack_size = 200
  -- },
  ---------------------------------------------------------------
  -- {
  -- type = "projectile",
  -- name = "guided-swarm-rocket",
  -- flags = {"not-on-map"},
  -- acceleration = 0.05,
  -- action =
  -- {
  -- type = "direct",
  -- action_delivery =
  -- {
  -- type = "instant",
  -- target_effects =
  -- {
  -- {
  -- type = "create-entity",
  -- entity_name = "explosion"
  -- },
  -- {
  -- type = "damage",
  -- damage = {amount = 1000, type = "physical"}
  -- }
  -- }
  -- }
  -- },
  -- light = {intensity = 0.5, size = 2},
  -- animation =
  -- {
  -- filename = "__base__/graphics/entity/rocket/rocket.png",
  -- frame_count = 8,
  -- line_length = 8,
  -- width = 9,
  -- scale = 0.75,
  -- height = 35,
  -- shift = {0, 0},
  -- priority = "high"
  -- },

  -- },




  ------------------------------Nuclear mk3
  {
    type = "item",
    name = "experimental-thermonuclear-reactor",
    icon = "__WipMod_HeavyTank__/graphics/equipments/thermonucleargenerator.png",
    icon_size = 32,
    place_as_equipment_result = "experimental-thermonuclear-reactor",
    ----flags = { "goes-to-main-inventory" },
    subgroup = "ht_equipment",
    order = "d",
    stack_size = 2
  },
  ----------------
  {
    type = "recipe",
    name = "experimental-thermonuclear-reactor",
    categories = {"advanced-crafting"},
    ingredients =
    {
      { name = "low-density-structure", amount = 200, type = "item" },
      { name = "efficiency-module-3",  amount = 20,  type = "item" },
      { name = "upgraded-reactor",      amount = 4,   type = "item" },
    },
    enabled = false,
    subgroup = "ht_equipment",
    order = "d",
    energy_required = 30,
    results =
    {
      { type = "item", name = "experimental-thermonuclear-reactor", amount = 1 },
    }
  },
  ---------------
  {
    type = "generator-equipment",
    name = "experimental-thermonuclear-reactor",
    sprite =
    {
      filename = "__WipMod_HeavyTank__/graphics/equipments/reactor2.png",
      width = 320,
      height = 320,
      priority = "medium"
    },
    shape =
    {
      width = 5,
      height = 5,
      type = "full"
    },
		energy_source = {
      type = "electric",
      usage_priority = "secondary-output"
    },
		burner = {
			type = "burner",
			fuel_categories = {"experimental-fuel"},
			effectivity = 0.85,
			fuel_inventory_size = 4,
			burnt_inventory_size = 4
		},
    power = "250MW",
    categories = { "nuclear" }
  },


  --------------------------------------------------------------------------------------------------------------
  --------------------------------------------------------------------------------------------------------------
  ------------------------------electron-cannon
  {
    type = "item",
    name = "ht-electron-cannon",
    icon = "__WipMod_HeavyTank__/graphics/equipments/electron-cannon-icon.png",
    icon_size = 32,
    place_as_equipment_result = "ht-electron-cannon",
    ----flags = { "goes-to-main-inventory" },
    subgroup = "ht_laser_plasma",
    order = "n",
    stack_size = 5
  },
  ----------------

  {
    type = "recipe",
    name = "ht-electron-cannon",
    --category = "advanced-crafting",
    ingredients = {
      { name = "ht-plasma-mk4",         amount = 1,   type = "item" },
      { name = "gatling-laser-mk4",     amount = 1,   type = "item" },
      { name = "battery",               amount = 200, type = "item" },
      { name = "low-density-structure", amount = 50,  type = "item" },
      { name = "processing-unit",   amount = 50,  type = "item" },
    },
    enabled = false,
    subgroup = "ht_laser_plasma",
    order = "n",
    energy_required = 30,
    results =
    {
      { type = "item", name = "ht-electron-cannon", amount = 1 },
    }
  },
  ---------------
  --  })

  {
    type = "active-defense-equipment",
    name = "ht-electron-cannon",
    sprite = {
      filename = "__WipMod_HeavyTank__/graphics/equipments/electron-cannon-equip.png",
      width = 256,
      height = 160,
      priority = "medium"
    },
    shape = { width = 5, height = 3, type = "full" },
    energy_source = {
      type = "electric",
      usage_priority = "secondary-input",
      buffer_capacity = "75MJ"
    },
    attack_parameters = {
      type = "projectile",
      ammo_category = "electric",
      cooldown = 20,
      projectile_center = { 0, 0 }, ---{0, -0.875},
      projectile_creation_distance = 4,
      range = 40,
      sound = { filename = "__WipMod_HeavyTank__/sound/laser_2.ogg", volume = 0.6 },
      damage_modifier = 1,
      ammo_type = {
        type = "projectile",
        categories = {"ht-energy-turret"},
        energy_consumption = "20MJ",
        action = { {
          type = "line",
          range = 80,
          width = 3,
          force = "enemy",
          action_delivery = {
            type = "projectile",
            projectile = "ht-electron-projectile-dmg",
            starting_speed = 5,
          }
        },
          {
            type = "direct",
            action_delivery = {
              type = "projectile",
              projectile = "ht-electron-projectile-graphic",
              starting_speed = 5,
              max_range = 80,
            }
          }
        }
      }
    },
    automatic = true,
    categories = { "nuclear", "tank", "vehicle", "armoured-vehicle" }
  },
  -----------------------------------projectile

  {
    type = "projectile",
    name = "ht-electron-projectile-dmg",
    flags = { "not-on-map" },
		hidden_in_factoriopedia = true,
    acceleration = 0,
    action = {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects = { { type = "damage", damage = { amount = 250, type = "electric" } },
          { type = "damage",         damage = { amount = 250, type = "fire" } },
          { type = "damage",         damage = { amount = 250, type = "laser" } },
          { type = "create-sticker", sticker = "slow-sticker" }, }
      }
    },
    animation = {
      filename = "__base__/graphics/entity/laser/laser-to-tint-medium.png",
      tint = { r = 1, g = 0.78, b = 0 },
      scale = 1,
      frame_count = 1,
      width = 1,
      height = 1,
      priority = "high",
      blend_mode = "additive"
    },
  },

  -----------
  {
    type = "projectile",
    name = "ht-electron-projectile-graphic",
    flags = { "not-on-map" },
		hidden_in_factoriopedia = true,
    direction_only = true,
    acceleration = 0,
    action = { type = "direct" },
    animation = {
      filename = "__base__/graphics/entity/laser/laser-to-tint-medium.png",
      tint = { r = 1, g = 0.78, b = 0 },
      scale = 5,
      frame_count = 1,
      width = 12,
      height = 33,
      priority = "high",
      blend_mode = "additive"
    },
  },


  --------------------------------------------------------------------------------------------------------------
  ---- anti matter 120mm

  {
    type = "recipe",
    name = "HeavyTank-cannon-AM-shell",
    energy_required = 5,
    enabled = false,
    subgroup = "heavy-tank-shells-adv",
    order = "x",
    ingredients =
    {
      { name = "low-density-structure", amount = 10, type = "item" },
      { name = "rocket-fuel",           amount = 10, type = "item" },
      { name = "AM-payload",            amount = 1,  type = "item" },
    },
    results = { { name = "HeavyTank-cannon-AM-shell", amount = 1, type = "item" } },
  },


  -------------------------------------------------------


  {
    type = "ammo",
    name = "HeavyTank-cannon-AM-shell",
    icon = "__WipMod_HeavyTank__/graphics/icons/120shells/12-antimattershells.png",
    icon_size = 32,
    ammo_category = "HeavyTank-cannon-shell",
    ammo_type =
    {
      categories = {"HeavyTank-cannon-shell"},
      target_type = "direction",
      action =
      {
        type = "direct",
        repeat_count = 1,
        action_delivery =
        {
          type = "projectile",
          projectile = "120mm-AM-shell",
          starting_speed = 3,
          direction_deviation = 0,
          range_deviation = 0,
          max_range = 100,
          min_range = 25,
          source_effects =
          { { type = "create-explosion", entity_name = "120mm-muzzle-fire1" },
            { type = "create-explosion", entity_name = "120mm-muzzle-fire2" } }
        }
      },
    },
    subgroup = "heavy-tank-shells-adv",
    order = "z[cannon-shell]-a[basic]",
    stack_size = 200
  },

  -----------------------------------------------------------------
  {
    type = "projectile",
    name = "120mm-AM-shell",
    flags = { "not-on-map" },
		hidden_in_factoriopedia = true,
    collision_box = { { -0.00, -0.00 }, { 0.00, 0.00 } },
    acceleration = 0,
    --piercing_damage = 500,
    -- action =
    -- {
    -- type = "direct",
    -- action_delivery =
    -- {
    -- type = "instant",
    -- target_effects =
    -- {
    -- {
    -- type = "damage",
    -- damage = {amount = 500, type = "physical"}
    -- },
    -- {
    -- type = "push-back",
    -- distance = 3,
    -- }
    -- }
    -- }
    -- },
    final_action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects =
        {
          {
            type = "destroy-cliffs",
            show_in_tooltip = false,
            radius = 18,
          },
          {
            type = "create-entity",
            entity_name = "blackhole-explosion"
          },
          {
            type = "nested-result",
            action =
            {
              type = "area",
              radius = 18,
              action_delivery =
              {
                type = "instant",
                target_effects =
                {
                  {
                    type = "damage",
                    damage = { amount = 10000, type = "pure" }
                  },
                }
              }
            }
          },
          {
            type = "nested-result",
            show_in_tooltip = false,
            action =
            {
              type = "area",
              target_entities = false,
              trigger_from_target = true,
              repeat_count = 3000,
              radius = 30,
              action_delivery =
              {
                type = "projectile",
                projectile = "shockwave",
                starting_speed = 0.75
              }
            }
          }
        }
      }
    },
    animation =
    {
      filename = "__WipMod_HeavyTank__/graphics/entities/Projectiles/120mmExplosive.png",
      frame_count = 1,
      width = 200,
      height = 1000,
      shift = util.by_pixel(0, 30),
      scale = 0.3,
      priority = "high"
    },
  },
  --------------------------------------------------------------------------------------------------------------
  ---------------------- 120 AM Piercing

  {
    type = "recipe",
    name = "HeavyTank-cannon-AM-piercing-shell",
    energy_required = 5,
    enabled = false,
    subgroup = "heavy-tank-shells-adv",
    order = "z",
    ingredients =
    {
      { name = "low-density-structure", amount = 10, type = "item" },
      { name = "rocket-fuel",           amount = 10, type = "item" },
      { name = "AM-payload",            amount = 5,  type = "item" },
    },
    results = { { name = "HeavyTank-cannon-AM-piercing-shell", amount = 1, type = "item" } },
  },


  -------------------------------------------------------


  {
    type = "ammo",
    name = "HeavyTank-cannon-AM-piercing-shell",
    icon = "__WipMod_HeavyTank__/graphics/icons/120shells/13-antimatterpiercing.png",
    icon_size = 32,
    ammo_category = "HeavyTank-cannon-shell",
    ammo_type =
    {
      categories = {"HeavyTank-cannon-shell"},
      target_type = "direction",
      action =
      {
        {
          type = "direct",
          show_in_tooltip = false,
          repeat_count = 100,
          action_delivery =
          {
            type = "projectile",
            projectile = "120mm-push-back",
            starting_speed = 10,
            direction_deviation = 0.5,
            range_deviation = 0,
            max_range = 25,
            min_range = 25,
          }
        },

        {
          type = "direct",
          repeat_count = 3,
          action_delivery =
          {
            type = "projectile",
            projectile = "120mm-AM-piercing-shell",
            starting_speed = 0, --4
            direction_deviation = 0,
            range_deviation = 0,
            max_range = 300,
            min_range = 20,
            source_effects =
            { { type = "create-explosion", entity_name = "120mm-muzzle-fire1" },
              { type = "create-explosion", entity_name = "120mm-muzzle-fire2" } }
          }
        }
      },
    },
    subgroup = "heavy-tank-shells-adv",
    order = "z[cannon-shell]-a[basic]",
    stack_size = 200
  },

  -----------------------------------------------------------------
  {
    type = "projectile",
    name = "120mm-push-back",
    flags = { "not-on-map" },
		hidden_in_factoriopedia = true,
		hidden_in_factoriopedia = true,
    collision_box = { { -4.00, -4.00 }, { 4.00, 4.00 } }, --{{-3.00, -3.00}, {3.00, 3.00}},
    acceleration = 0,
    direction_only = true,
    show_in_tooltip = false,
    piercing_damage = 50000,
    action =
    {
      type = "direct",
      show_in_tooltip = false,
      action_delivery =
      {
        type = "instant",
        show_in_tooltip = false,
        target_effects = {
          { type = "push-back", distance = 30 },
          { type = "damage",    damage = { amount = 50, type = "pure" } } }
      }
    },
    animation =
    {
      filename = "__WipMod_HeavyTank__/graphics/entities/Projectiles/120mmUranium.png",
      frame_count = 1,
      width = 1,
      height = 1,
      shift = util.by_pixel(0, 30),
      scale = 0.03,
      priority = "high"
    },
  },
  -----------------------------------------------------------------
  {
    type = "projectile",
    name = "120mm-AM-piercing-shell",
    flags = { "not-on-map" },
		hidden_in_factoriopedia = true,
		hidden_in_factoriopedia = true,
    collision_box = { { -3.00, -0.00 }, { 3.00, 0.00 } },
    acceleration = 0.25,
    direction_only = true,
    piercing_damage = 5000000,
    -- action =
    -- {
    -- type = "direct",
    -- action_delivery =
    -- {
    -- type = "instant",
    -- target_effects =
    -- {
    -- {
    -- type = "damage",
    -- damage = {amount = 500, type = "physical"}
    -- },
    -- {
    -- type = "push-back",
    -- distance = 3,
    -- }
    -- }
    -- }
    -- },
    action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects =
        {
          {
            type = "destroy-cliffs",
            show_in_tooltip = false,
            radius = 14,
          },
          {
            type = "create-entity",
            entity_name = "blackhole-explosion"
          },
          {
            type = "nested-result",
            action =
            {
              type = "area",
              radius = 14,
              --force = "enemy",
              action_delivery =
              {
                type = "instant",
                target_effects =
                {
                  {
                    type = "damage",
                    damage = { amount = 10000, type = "pure" }
                  },
                }
              }
            }
          },
          {
            type = "nested-result",
            show_in_tooltip = false,
            action =
            {
              type = "area",
              target_entities = false,
              trigger_from_target = true,
              repeat_count = 3000,
              radius = 30,
              action_delivery =
              {
                type = "projectile",
                projectile = "shockwave",
                starting_speed = 0.75
              }
            }
          }
        }
      }
    },
    animation =
    {
      filename = "__WipMod_HeavyTank__/graphics/entities/Projectiles/120mmExplosive.png",
      frame_count = 1,
      width = 200,
      height = 1000,
      shift = util.by_pixel(0, 30),
      scale = 0.3,
      priority = "high"
    },
  },
  --------------------------------------------------------------------------------------------------------------

  {
    type = "item",
    name = "AM-payload",
    icon = "__WipMod_HeavyTank__/graphics/icons/AM-payload.png",
    icon_size = 32,
    subgroup = "heavy-tank-antimatter",
    order = "r[uranium-processing]-a[uranium-fuel-cell]",
    stack_size = 50
  },
  {
    type = "recipe",
    name = "AM-payload",
    energy_required = 10,
    enabled = false,
    categories = {"ht-accelerator"},
    subgroup = "heavy-tank-antimatter",
    order = "d",
    ingredients =
    {
      --{"low-density-structure", 1},
      { name = "battery",             amount = 2, type = "item" },
      { name = "processing-unit", amount = 1, type = "item" },
    },
    results = { { name = "AM-payload", amount = 1, type = "item" } },
  },
  --------------------------------------------------------------------------------------------------------------
  {
    type = "recipe",
    name = "AM-fuel-cell",
    energy_required = 150,
    enabled = false,
    categories = {"ht-accelerator"},
    subgroup = "heavy-tank-antimatter",
    order = "c",
    ingredients =
    {
      { name = "AM-empty-cell", amount = 1, type = "item" },
    },
    results = { { name = "AM-fuel-cell", amount = 1, type = "item" } },
  },

  {
    type = "recipe",
    name = "AM-empty-cell",
    energy_required = 10,
    enabled = false,
    --  categories = {"ht-accelerator"},
    subgroup = "heavy-tank-antimatter",
    order = "b",
    ingredients =
    {
      { name = "low-density-structure", amount = 1, type = "item" },
      { name = "battery",               amount = 2, type = "item" },
      { name = "processing-unit",   amount = 1, type = "item" },
    },
    results = { { name = "AM-empty-cell", amount = 1, type = "item" } },
  },

  {
    type = "item",
    name = "AM-empty-cell",
    icon = "__WipMod_HeavyTank__/graphics/icons/AM-empty-cell.png",
    icon_size = 32,
    subgroup = "heavy-tank-antimatter",
    order = "r[uranium-processing]-a[uranium-fuel-cell]",
    stack_size = 10
  },

  {
    type = "item",
    name = "AM-fuel-cell",
    icon = "__WipMod_HeavyTank__/graphics/icons/AM-fuel-cell.png",
    icon_size = 32,
    fuel_categories = {"experimental-fuel"},
    fuel_acceleration_multiplier = 1.75,
    fuel_top_speed_multiplier = 1.5,
		subgroup = "heavy-tank-antimatter",
    order = "r[uranium-processing]-a[uranium-fuel-cell]",
    burnt_result = "AM-empty-cell",
    fuel_value = "25GJ",
    stack_size = 1
  },
  --------------------------------------------------------------------------------------------------------------
  --------------------------------------------------------------------------------------------------------------
  {
    type = "recipe",
    name = "HeavyTank-blackhole-rocket",
    energy_required = 0.5,
    enabled = false,
    --category = "ht-accelerator",
    subgroup = "heavy-tank-rockets",
    order = "k",
    ingredients =
    {
      { name = "low-density-structure", amount = 10, type = "item" },
      { name = "rocket-fuel",           amount = 10, type = "item" },
      { name = "AM-payload",            amount = 1,  type = "item" },
    },
    results = { { name = "HeavyTank-blackhole-rocket", amount = 1, type = "item" } },
  },


  -------------------------------------------------------
  {
    type = "ammo",
    name = "HeavyTank-blackhole-rocket",
    icon = "__WipMod_HeavyTank__/graphics/icons/antimatter-rocket.png",
    icon_size = 32,
    ammo_category = "rocket",
    ammo_type =
    {
      categories = {"rocket"},
      cooldown_modifier = 10,
      target_type = "position",
      action =
      {
        type = "direct",
        action_delivery =
        {
          type = "projectile",
          projectile = "ht-blackhole-rocket",
          starting_speed = 0.5,
          max_range = 300,
          min_range = 20,
          direction_deviation = 0.0,
          range_deviation = 0.0,
        }
      },
    },
    subgroup = "heavy-tank-rockets",
    order = "a[basic-clips]-b[piercing-rounds-magazine]",
    stack_size = 200
  },

  -------------------------------------------------------

  {
    type = "projectile",
    name = "ht-blackhole-rocket",
    flags = { "not-on-map" },
		hidden_in_factoriopedia = true,
    acceleration = 0.005,
    action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects =
        {
          type = "create-entity",
          show_in_tooltip = true,
          entity_name = "ht-blackhole"
        }
      }
    },
    final_action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects =
        {
          { type = "destroy-cliffs", radius = 100, show_in_tooltip = false, },
          --{type = "create-entity", entity_name = "blackhole-explosion"}

        }
      },
    },
    light = { intensity = 0.5, size = 4 },

    animation =
    {
      filename = "__base__/graphics/entity/rocket/rocket.png",
      frame_count = 1,
      line_length = 1,
      width = 20,
      height = 60,
      shift = { 0, 0 },
      priority = "high"
    },
    shadow =
    {
      filename = "__base__/graphics/entity/rocket/rocket-lights.png",
      frame_count = 1,
      width = 7,
      height = 24,
      priority = "high",
      shift = { 0, 0 }
    },
  },


  -------------------------------------------------------

  {
    type = "smoke-with-trigger",
    name = "ht-blackhole",
    flags = { "not-on-map" },
		hidden_in_factoriopedia = true,
    show_when_smoke_off = true,
    animation =
    {
      filename = "__WipMod_HeavyTank__/graphics/entities/BlackHole.png",
      --flags = { "compressed" },
      priority = "low",
      width = 500,
      height = 500,
      frame_count = 9,
      animation_speed = 1.5,
      line_length = 3,
      scale = 2,
    },
    slow_down_factor = 0,
    affected_by_wind = false,
    cyclic = true,
    duration = 2 * 60,
    fade_away_duration = 0.5 * 60,
    spread_duration = 1.5 * 60,
    color = { a = 1 },
    --   color = { r = 0.7, g = 0.7, b = 0.1, a = 0.5 },
    action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",

        target_effects =
        {
          { type = "nested-result", show_in_tooltip = false, action = { type = "area", radius = 5 * aoe, action_delivery = { type = "instant", target_effects = { { type = "push-back", distance = pull }, { type = "damage", damage = { amount = dmg, type = "pure" } } } } } },
          { type = "nested-result", show_in_tooltip = false, action = { type = "area", radius = 4 * aoe, action_delivery = { type = "instant", target_effects = { { type = "push-back", distance = pull }, { type = "damage", damage = { amount = dmg, type = "pure" } } } } } },
          { type = "nested-result", show_in_tooltip = false, action = { type = "area", radius = 3 * aoe, action_delivery = { type = "instant", target_effects = { { type = "push-back", distance = pull }, { type = "damage", damage = { amount = dmg, type = "pure" } } } } } },
          { type = "nested-result", show_in_tooltip = false, action = { type = "area", radius = 2 * aoe, action_delivery = { type = "instant", target_effects = { { type = "push-back", distance = pull }, { type = "damage", damage = { amount = dmg, type = "pure" } } } } } },
          { type = "nested-result", show_in_tooltip = false, action = { type = "area", radius = 1 * aoe, action_delivery = { type = "instant", target_effects = { { type = "push-back", distance = pull }, { type = "damage", damage = { amount = dmg, type = "pure" } } } } } },
          { type = "nested-result", show_in_tooltip = false, action = { type = "area", radius = 3, action_delivery = { type = "instant", target_effects = { { type = "push-back", distance = pull }, { type = "damage", damage = { amount = 99999, type = "pure" } } } } } }
        }
      }
    },
    action_cooldown = 4
  },



  --------- BlackHole explosion

  {
    type = "explosion",
    name = "blackhole-explosion",
    flags = { "not-on-map" },
		hidden_in_factoriopedia = true,
    animations =
    {
      {
        filename = "__WipMod_HeavyTank__/graphics/entities/blackhole-explosion.png",
        --flags = { "compressed" },
        animation_speed = 0.5,
        width = 324,
        height = 416,
        frame_count = 36,
        shift = util.by_pixel(0, -220), --(<>,AV)
        scale = 2,
        stripes =
        {
          {
            filename = "__WipMod_HeavyTank__/graphics/entities/blackhole-explosion1.png",
            width_in_frames = 6,
            height_in_frames = 3,
          },
          {
            filename = "__WipMod_HeavyTank__/graphics/entities/blackhole-explosion2.png",
            width_in_frames = 6,
            height_in_frames = 3,
          }
        }
      }
    },
    light = { intensity = 1, size = 75, color = { r = 0.5, g = 1.0, b = 0.5 } },
    sound =
    {
      aggregation =
      {
        max_count = 2,
        remove = true
      },
      variations =
      {
        {
          filename = "__base__/sound/fight/large-explosion-1.ogg",
          volume = 1.0
        },
        {
          filename = "__base__/sound/fight/large-explosion-2.ogg",
          volume = 1.0
        }
      }
    },
  },


})

--Space age changes.
if mods["space-age"] then

  data.raw["recipe"]["AM-fuel-cell"].ingredients = {
    { name = "AM-empty-cell", amount = 1, type = "item" },
    { name = "fusion-power-cell", amount = 2, type = "item" },
    { name = "fluoroketone-cold", amount = 200, type = "fluid" },
    --{ name = "fusion-plasma", amount = 100, type = "fluid" },
  }

  data.raw["recipe"]["experimental-thermonuclear-reactor"].ingredients = {
    { name = "low-density-structure", amount = 200, type = "item" },
    { name = "efficiency-module-3",   amount = 20,  type = "item" },
    { name = "upgraded-reactor",      amount = 4,   type = "item" },
    { name = "supercapacitor",        amount = 200, type = "item" },
    { name = "quantum-processor",     amount = 200, type = "item" },
  }

end