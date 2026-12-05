require("util")

data:extend({

    {
        type = "recipe-category",
        name = "ht-accelerator"
    },
    ---------------------item---------------------
    {
        type = "item",
        name = "ht-particle-accelerator",
        icon = "__WipMod_HeavyTank__/graphics/icons/particle-accelerator.png",
        icon_size = 32,
        place_result = "ht-particle-accelerator",
        ----flags = {"goes-to-main-inventory"},
        subgroup = "heavy-tank-antimatter",
        order = "d[active-defense]-a[personal-laser-defense-equipment]",
        stack_size = 1
    },


    ---------------------recipe---------------------

    {
        type = "recipe",
        name = "ht-particle-accelerator",
        ingredients = {
            { name = "heat-pipe",             amount = 200,  type = "item" },
            { name = "low-density-structure", amount = 200,  type = "item" },
            { name = "refined-concrete",      amount = 1000, type = "item" },
            { name = "substation",            amount = 50,   type = "item" },
            { name = "speed-module-3",        amount = 10,   type = "item" },
            { name = "productivity-module-3", amount = 10,   type = "item" },
        },
        enabled = false,
        subgroup = "heavy-tank-antimatter",
        order = "a",
        energy_required = 600,
        results = { { type = "item", name = "ht-particle-accelerator", amount = 1 }, }
    },



    {
        type = "assembling-machine",
        name = "ht-particle-accelerator",
        icon = "__WipMod_HeavyTank__/graphics/icons/particle-accelerator.png",
        icon_size = 32,
        flags = { "placeable-neutral", "placeable-player", "player-creation" },
        minable = { hardness = 0.2, mining_time = 0.5, result = "ht-particle-accelerator" },
        max_health = 2000,
        --corpse = "big-remnants",
        --dying_explosion = "medium-explosion",
				corpse = "nuclear-reactor-remnants",
    		dying_explosion = {
		      type = "direct",
					name = "big-atomic-explosion",
					action_delivery =
		      {
		        type = "instant",
		        target_effects =
		        {
		          {
		            type = "nested-result",
								action =
								{
									type = "area",
									radius = 20,
									action_delivery =
									{
										type = "instant",
										target_effects =
										{
											{
												type = "damage",
												damage = {amount = 1500, type = "electric"}
											},
											{
												type = "damage",
												damage = {amount = 1500, type = "fire"}
											},
										}
									}
								}
		          }
		        }
		      }
		    },
        resistances = { { type = "fire", percent = 70 } },
        --collision_box = { { -2.2 * 1.5, -2.2 * 1.5 }, { 2.2 * 1.5, 2.2 * 1.5 } },
        --selection_box = { { -2.5 * 1.5, -2.5 * 1.5 }, { 2.5 * 1.5, 2.5 * 1.5 } },
        collision_box = {{-3.2, -3.2}, {3.2, 3.2}},
        selection_box = {{-3.5, -3.5}, {3.5, 3.5}},

        --always_draw_idle_animation = true,

        graphics_set =
    		{
						always_draw_idle_animation = true,
      			idle_animation = {
		            layers = {
		                {
		                    filename = "__WipMod_HeavyTank__/graphics/entities/acelerador.png",
		                    --priority = "high",
		                    width = 302,
		                    height = 318,
		                    scale = 0.75,
		                    shift = util.by_pixel(-5, -7),
		                    --frame_count = 1,
		                },
										{
				                filename = "__WipMod_HeavyTank__/graphics/entities/acelerador-shadow.png",
				                width = 525,
				                height = 323,
				                scale = 0.75,
				                shift = { 1.625 * 1.5, 0 },
				                draw_as_shadow = true
		            		}
							}
					},

					working_visualisations = {
						{
          		effect = "uranium-glow",
          		fadeout = true,
          		light = {intensity = 0.2, size = 9.9, shift = {0, 0}, color = {0, 1, 0}}
        		},
        		{
          		effect = "uranium-glow",
		          fadeout = true,
		          animation =
		      		{
		            filename = "__WipMod_HeavyTank__/graphics/entities/acelerador-luzes.png",
		            width = 320,
		            height = 320,
		            scale = 0.75,
		            shift = { -0.03125, -0.1875 },
		            blend_mode = "additive",
								draw_as_glow = true,
								--frame_count = 1,
                animation_speed = 0.5,
		      	}
					}
				},
			},

      crafting_categories = { "ht-accelerator" },
      crafting_speed = 1,
      energy_source =
      {
          type = "electric",
          usage_priority = "secondary-input",
          drain = "5MW",
          emissions = 0,
      },

      energy_usage = "495MW",
      ingredient_count = 10,
      open_sound = { filename = "__base__/sound/machine-open.ogg", volume = 0.85 },
      close_sound = { filename = "__base__/sound/machine-close.ogg", volume = 0.75 },
      vehicle_impact_sound = { filename = "__base__/sound/car-metal-impact.ogg", volume = 0.65 },
      module_specification =
      {
          module_slots = 0
      },
      --allowed_effects = {"consumption", "speed", "productivity", "pollution"},
    },
})


--Space age changes.
if mods["space-age"] then


  data.raw["recipe"]["ht-particle-accelerator"].ingredients = {
    { name = "heat-pipe",             amount = 200,  type = "item" },
    { name = "low-density-structure", amount = 200,  type = "item" },
    { name = "refined-concrete",      amount = 1000, type = "item" },
    { name = "speed-module-3",        amount = 10,   type = "item" },
    { name = "productivity-module-3", amount = 10,   type = "item" },
    { name = "carbon-fiber",          amount = 500,  type = "item" },
    { name = "holmium-plate",         amount = 100,  type = "item" },
    { name = "tungsten-plate",        amount = 1000, type = "item" },
    { name = "quantum-processor",     amount = 300,  type = "item" },
  }

  data.raw["assembling-machine"]["ht-particle-accelerator"].fluid_boxes =
  {
    {
      production_type = "input",
      filter = "fluoroketone-cold",
      --pipe_picture = require("__space-age__.prototypes.entity.electromagnetic-plant-pictures").pipe_pictures,
      --pipe_picture_frozen = require("__space-age__.prototypes.entity.electromagnetic-plant-pictures").pipe_pictures_frozen,
      --pipe_covers = pipecoverspictures(),
      volume = 100,
      secondary_draw_orders = { north = -1 },
      pipe_connections = {{ flow_direction="input", direction = defines.direction.north, position = {0, -3} }}
    },
  }

  data.raw["assembling-machine"]["ht-particle-accelerator"].fluid_boxes_off_when_no_fluid_recipe = true

end