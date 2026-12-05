require("util")
local hit_effects = require ("__base__.prototypes.entity.hit-effects")
local sounds = require("__base__.prototypes.entity.sounds")
-----------------------------------------------------------------------------------
-----------------------------explosions-------------------------------------------
-----------------------------------------------------------------------------------
data:extend(
{
--------- Big Explosion

 {
    type = "explosion",
    name = "big-shell-explosion",
    flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
    animations =
    {
      {

        filename = "__base__/graphics/entity/bigass-explosion/bigass-explosion-36f-1.png",
        --flags = { "compressed" },
        animation_speed = 0.5,
        width = 324,
        height = 416,
        frame_count = 36,
        shift = util.by_pixel(0, -70),
        stripes =
        {
          {
            filename = "__base__/graphics/entity/bigass-explosion/bigass-explosion-36f-1.png",
            width_in_frames = 6,
            height_in_frames = 3
          },
          {
            filename = "__base__/graphics/entity/bigass-explosion/bigass-explosion-36f-2.png",
            width_in_frames = 6,
            height_in_frames = 3
          }
        }
      }
    },
    light = {intensity = 1, size = 75, color = {r=0.5, g=1.0, b=0.5}},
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
--------- nuke

 {
    type = "explosion",
    name = "big-atomic-explosion",
    flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
    animations =
    {
      {
        --flags = { "compressed" },
        animation_speed = 0.2,
        width = 324,
        height = 416,
        frame_count = 36,
        shift = util.by_pixel(0,-550), --(<>,AV)
		scale = 5,
        stripes =
        {
          {
            filename = "__base__/graphics/entity/bigass-explosion/bigass-explosion-36f-1.png",
            width_in_frames = 6,
            height_in_frames = 3,
          },
          {
            filename = "__base__/graphics/entity/bigass-explosion/bigass-explosion-36f-2.png",
            width_in_frames = 6,
            height_in_frames = 3,
          }
        }
      }
    },
    light = {intensity = 1, size = 75, color = {r=0.5, g=1.0, b=0.5}},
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
--------- uranium explosion

 {
    type = "explosion",
    name = "big-uranium-explosion",
    flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
    animations =
    {
      {
        filename = "__WipMod_HeavyTank__/graphics/entities/uranium-explosion.png",
        --flags = { "compressed" },
        animation_speed = 0.5,
        width = 324,
        height = 416,
        frame_count = 36,
        shift = util.by_pixel(0,-220), --(<>,AV)
		scale = 2,
        stripes =
        {
          {
            filename = "__WipMod_HeavyTank__/graphics/entities/uranium-explosion1.png",
            width_in_frames = 6,
            height_in_frames = 3,
          },
          {
            filename = "__WipMod_HeavyTank__/graphics/entities/uranium-explosion2.png",
            width_in_frames = 6,
            height_in_frames = 3,
          }
        }
      }
    },
    light = {intensity = 1, size = 75, color = {r=0.5, g=1.0, b=0.5}},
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
  --------- concussive explosion

 {
    type = "explosion",
    name = "big-concussive-explosion",
    flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
    animations =
    {
      {
        filename = "__WipMod_HeavyTank__/graphics/entities/concussive-explosion.png",
        --flags = { "compressed" },
        animation_speed = 1, --0.5
        width = 324,
        height = 416,
        frame_count = 36,
        shift = util.by_pixel(0,-70), --(<>,AV)
		scale = 1,
        stripes =
        {
          {
            filename = "__WipMod_HeavyTank__/graphics/entities/concussive-explosion1.png",
            width_in_frames = 6,
            height_in_frames = 3,
          },
          {
            filename = "__WipMod_HeavyTank__/graphics/entities/concussive-explosion2.png",
            width_in_frames = 6,
            height_in_frames = 3,
          }
        }
      }
    },
    light = {intensity = 1, size = 75, color = {r=0.5, g=1.0, b=0.5}},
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
  --------- plasma explosion

 {
    type = "explosion",
    name = "big-plasma-explosion",
    flags = {"not-on-map"},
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
        shift = util.by_pixel(0,-220), --(<>,AV)
				scale = 2,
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
    light = {intensity = 1, size = 75, color = {r=0.5, g=1.0, b=0.5}},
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
  ------------shockwave
  {
    type = "explosion",
    name = "shockwave-wave",
    flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
    animations =
    {
			{
	      filename = "__base__/graphics/entity/explosion/explosion-3.png",
	      draw_as_glow = true,
	      priority = "high",
	      line_length = 6,
	      width = 102,
	      height = 88,
	      frame_count = 17,
	      animation_speed = 0.5,
	      shift = util.by_pixel(-1,1.5),
	      scale = 0.5,
	      usage = "explosion"
	    }
    },
    --light = {intensity = 0.5, size = 10, color = {r=1.0, g=1.0, b=1.0}},
    smoke = "smoke-fast",
    smoke_count = 2,
    smoke_slow_down_factor = 1,
    sound =
    {
      aggregation =
      {
        max_count = 1,
        remove = true
      },
      variations =
      {
        {
          filename = "__base__/sound/small-explosion-1.ogg",
          volume = 0.4
        },
        {
          filename = "__base__/sound/small-explosion-2.ogg",
          volume = 0.4
        }
      }
    }
  },

  ---------end
})

-----------------------------------------------------------------------------------
-----------------------------Storm CLOUD-------------------------------------------
-----------------------------------------------------------------------------------
data:extend(
{{
    type = "smoke-with-trigger",
    name = "ht-storm-cloud",
    flags = {"not-on-map"},
    hidden_in_factoriopedia = true,
    show_when_smoke_off = true,
    animation =
    {
      width = 152,
      height = 120,
      line_length = 5, --5
      frame_count = 45,
      shift = {-0.53125, -0.4375},
      priority = "high",
      animation_speed = 0.2, --0.25
      --scale = 0.7,
      filename = "__base__/graphics/entity/smoke/smoke.png",
      flags = { "smoke" },
    },
    movement_slow_down_factor = 0.5,
    affected_by_wind = true,
    cyclic = true,
    duration = 60 * 10,
    fade_away_duration = 5 * 60,
    spread_duration = 10,
    color = { r = 0.1, g = 0.9, b = 0.9, a = 0.8 },
--	color = { r = 0.7, g = 0.7, b = 0.1 },
    action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects =
        {
          type = "nested-result",
          action =
          {
            type = "area",
            radius = 15,
            action_delivery =
            {
              type = "instant",
              target_effects =
              {
								{
									type = "create-explosion",
									entity_name = "storm-lightning",
									max_length = 30,
                  duration = 30,
								},
								{
                	type = "damage",
                	damage = { amount = 100, type = "electric"}
								},
								{
									type = "play-sound",
                  sound = { category = "weapon", filename = "__WipMod_HeavyTank__/sound/tesla-turret-beam.ogg", volume = 0.3 },
		          	},
								{
		              type = "create-smoke",
		              show_in_tooltip = false,
		              entity_name = "ht-electric-cloud-visual-dummy",
		              initial_height = 0,
									radius = 15,
									color = { r = 0.0, g = 0.95, b = 0.95, a = 0.9 },
		            },
              }
            }
          },
        }
      }
    },
    action_cooldown = 45
  },
  {
    type = "smoke-with-trigger",
    name = "ht-electric-cloud-visual-dummy",
    flags = {"not-on-map"},
    hidden = true,
    show_when_smoke_off = true,
    particle_count = 24,
    particle_spread = { 3.6 * 1.05, 3.6 * 0.6 * 1.05 },
    particle_distance_scale_factor = 0.5,
    particle_scale_factor = { 1, 0.707 },
    particle_duration_variation = 60 * 3,
    wave_speed = { 0.5 / 80, 0.5 / 60 },
    wave_distance = { 1, 0.5 },
    spread_duration_variation = 300 - 20,

    render_layer = "object",

    affected_by_wind = false,
    cyclic = true,
    duration = 60 * 10,
    fade_away_duration = 3 * 60,
    spread_duration = (300 - 20) / 2 ,
    color = { r = 0.1, g = 0.9, b = 0.9, a = 0.8 },

    animation =
    {
      width = 152,
      height = 120,
      line_length = 5,
      frame_count = 60,
      shift = {-0.53125, -0.4375},
      priority = "high",
      animation_speed = 0.25,
      filename = "__base__/graphics/entity/smoke/smoke.png",
      flags = { "smoke" }
    },
    working_sound =
    {
      sound = {filename = "__base__/sound/fight/poison-cloud.ogg", volume = 0.5, audible_distance_modifier = 0.8},
      max_sounds_per_prototype = 1,
      match_volume_to_activity = true
    }
  },

  })

  ---------------------------------------------------------------------------------
-----------------------------ACID CLOUDS ------------------------------------------
-----------------------------------------------------------------------------------
data:extend(
{
  {
    name = "ht-poison-cloud-small",
    type = "smoke-with-trigger",
    flags = {"not-on-map"},
    hidden = true,
    hidden_in_factoriopedia = true,
    show_when_smoke_off = true,
    particle_count = 8,
    particle_spread = { 3.6 * 1.05, 3.6 * 0.6 * 1.05 },
    particle_distance_scale_factor = 0.5,
    particle_scale_factor = { 1, 0.707 },
    wave_speed = { 1/80, 1/60 },
    wave_distance = { 0.3, 0.2 },
    spread_duration_variation = 20,
    particle_duration_variation = 60 * 3,
    render_layer = "object",
    slow_down_factor = 0,
    slow_down_factor = 0,
    affected_by_wind = false,
    cyclic = true,
    duration = 60 * 2,
    fade_away_duration = 1 * 60,
    spread_duration = 10,
    --color = {0.239, 0.875, 0.992, 0.690}, -- #3ddffdb0,
    color = { r = 0.1, g = 0.7, b = 0.1, a = 0.5 },

    animation =
    {
      width = 152,
      height = 120,
      line_length = 5, --5
      frame_count = 60,
      shift = {-0.53125, -0.4375},
      priority = "high",
      animation_speed = 0.5, --0.25
			scale = 0.25,
      filename = "__base__/graphics/entity/smoke/smoke.png",
      flags = { "smoke" }
    },

    created_effect =
    {
      {
        type = "cluster",
        cluster_count = 2,
        distance = 2,
        distance_deviation = 1,
        action_delivery =
        {
          type = "instant",
          target_effects =
          {
            {
              type = "create-smoke",
              show_in_tooltip = false,
              entity_name = "poison-cloud-visual-dummy",
              initial_height = 0
            }
          }
        }
      },
      {
        type = "cluster",
        cluster_count = 2,
        distance = 2 * 1.1,
        distance_deviation = 1,
        action_delivery =
        {
          type = "instant",
          target_effects =
          {
            {
              type = "create-smoke",
              show_in_tooltip = false,
              entity_name = "ht-poison-cloud-visual-dummy",
              initial_height = 0
            }
          }
        }
      }
    },
    action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects =
        {
          type = "nested-result",
          action =
          {
            type = "area",
            radius = 3,
            entity_flags = {"breaths-air"},
            action_delivery =
            {
              type = "instant",
              target_effects =
              {
                type = "damage",
                damage = { amount = 100, type = "acid"}
              }
            }
          }
        }
      }
    },
    action_cooldown = 15
  },
  {
    name = "ht-poison-cloud",
    type = "smoke-with-trigger",
    flags = {"not-on-map"},
    hidden = true,
    hidden_in_factoriopedia = true,
    show_when_smoke_off = true,
    particle_count = 16,
    particle_spread = { 3.6 * 1.05, 3.6 * 0.6 * 1.05 },
    particle_distance_scale_factor = 0.5,
    particle_scale_factor = { 1, 0.707 },
    wave_speed = { 1/80, 1/60 },
    wave_distance = { 0.3, 0.2 },
    spread_duration_variation = 20,
    particle_duration_variation = 60 * 3,
    render_layer = "object",
    slow_down_factor = 0,
    affected_by_wind = false,
    cyclic = true,
    duration = 60 * 20,
    fade_away_duration = 2 * 60,
    spread_duration = 10,
    --color = {0.239, 0.875, 0.992, 0.690}, -- #3ddffdb0,
    color = { r = 0.1, g = 0.7, b = 0.1, a = 0.5 },

    animation =
    {
      width = 152,
      height = 120,
      line_length = 5,
      frame_count = 60,
      shift = {-0.53125, -0.4375},
      priority = "high",
      animation_speed = 0.25,
      filename = "__base__/graphics/entity/smoke/smoke.png",
      flags = { "smoke" }
    },


    created_effect =
    {
      {
        type = "cluster",
        cluster_count = 10,
        distance = 4,
        distance_deviation = 5,
        action_delivery =
        {
          type = "instant",
          target_effects =
          {
            {
              type = "create-smoke",
              show_in_tooltip = false,
              entity_name = "ht-poison-cloud-visual-dummy",
              initial_height = 0
            },
            {
              type = "play-sound",
              sound = sounds.poison_capsule_explosion
            }
          }
        }
      },
      {
        type = "cluster",
        cluster_count = 11,
        distance = 8 * 1.1,
        distance_deviation = 2,
        action_delivery =
        {
          type = "instant",
          target_effects =
          {
            {
              type = "create-smoke",
              show_in_tooltip = false,
              entity_name = "ht-poison-cloud-visual-dummy",
              initial_height = 0
            }
          }
        }
      }
    },
    action =
    {
      type = "direct",
      action_delivery =
      {
        type = "instant",
        target_effects =
        {
          type = "nested-result",
          action =
          {
            type = "area",
            radius = 11,
            entity_flags = {"breaths-air"},
            action_delivery =
            {
              type = "instant",
              target_effects =
              {
                type = "damage",
                damage = { amount = 100, type = "acid"}
              }
            }
          }
        }
      }
    },
    action_cooldown = 30
  },
  {
    type = "smoke-with-trigger",
    name = "ht-poison-cloud-visual-dummy",
    flags = {"not-on-map"},
    hidden = true,
    show_when_smoke_off = true,
    particle_count = 24,
    particle_spread = { 3.6 * 1.05, 3.6 * 0.6 * 1.05 },
    particle_distance_scale_factor = 0.5,
    particle_scale_factor = { 1, 0.707 },
    particle_duration_variation = 60 * 3,
    wave_speed = { 0.5 / 80, 0.5 / 60 },
    wave_distance = { 1, 0.5 },
    spread_duration_variation = 300 - 20,

    render_layer = "object",

    affected_by_wind = false,
    cyclic = true,
    duration = 60 * 20 + 4 * 60,
    fade_away_duration = 3 * 60,
    spread_duration = (300 - 20) / 2 ,
    --color = {0.014, 0.358, 0.395, 0.322}, -- #035b6452
    color = {0.8, 0.1, 0.8, 0.322}, -- #035b6452

    animation =
    {
      width = 152,
      height = 120,
      line_length = 5,
      frame_count = 60,
      shift = {-0.53125, -0.4375},
      priority = "high",
      animation_speed = 0.25,
      filename = "__base__/graphics/entity/smoke/smoke.png",
      flags = { "smoke" }
    },
    working_sound =
    {
      sound = {filename = "__base__/sound/fight/poison-cloud.ogg", volume = 0.5, audible_distance_modifier = 0.8},
      max_sounds_per_prototype = 1,
      match_volume_to_activity = true
    }
  },

})
-----------------------------------------------------------------------------------
-----------------------------------Napalm------------------------------------------
-----------------------------------------------------------------------------------
require "util"
local math3d = require "math3d"

local function make_color(r_,g_,b_,a_)
  return { r = r_ * a_, g = g_ * a_, b = b_ * a_, a = a_ }
end

local fireutil = {}

function fireutil.foreach(table_, fun_)
  for k, tab in pairs(table_) do fun_(tab) end
  return table_
end
-----------------------------------------------------------------------------------
function fireutil.create_fire_pictures(opts)
  local fire_blend_mode = opts.blend_mode or "additive"
  local fire_animation_speed = opts.animation_speed or 0.5
  local fire_scale =  opts.scale or 1
  local fire_tint = {r=1,g=1,b=1,a=1}
 --local fire_flags = { "compressed" }
  local fire_flags = {}
  local retval = {
      {
      filename = "__base__/graphics/entity/fire-flame/fire-flame-01.png",
      line_length = 10,
      width = 84,
      height = 130,
      frame_count = 90,
      blend_mode = fire_blend_mode,
      animation_speed = fire_animation_speed1,
      scale = fire_scale1,
      tint = fire_tint,
      flags = fire_flags,
      shift = { 0, -0.7 }
    },
    {
      filename = "__base__/graphics/entity/fire-flame/fire-flame-02.png",
      line_length = 10,
      width = 82,
      height = 106,
      frame_count = 90,
      blend_mode = fire_blend_mode,
      animation_speed = fire_animation_speed1,
      scale = fire_scale1,
      tint = fire_tint,
      flags = fire_flags,
      shift = { 0, -0.7 }
    },
    {
      filename = "__base__/graphics/entity/fire-flame/fire-flame-03.png",
      line_length = 10,
      width = 84,
      height = 124,
      frame_count = 90,
      blend_mode = fire_blend_mode,
      animation_speed = fire_animation_speed1,
      scale = fire_scale1,
      tint = fire_tint,
      flags = fire_flags,
      shift = { 0, -0.7 }
    },
    {
      filename = "__base__/graphics/entity/fire-flame/fire-flame-04.png",
      line_length = 10,
      width = 84,
      height = 94,
      frame_count = 90,
      blend_mode = fire_blend_mode,
      animation_speed = fire_animation_speed1,
      scale = fire_scale1,
      tint = fire_tint,
      flags = fire_flags,
      shift = { 0, -0.25 }
    },
    {
      filename = "__base__/graphics/entity/fire-flame/fire-flame-01.png",
      line_length = 10,
      width = 84,
      height = 130,
      frame_count = 90,
      blend_mode = fire_blend_mode,
      animation_speed = fire_animation_speed2,
      scale = fire_scale2,
      tint = fire_tint,
      flags = fire_flags,
      shift = { 0, -0.7 }
    },
    {
      filename = "__base__/graphics/entity/fire-flame/fire-flame-02.png",
      line_length = 10,
      width = 82,
      height = 106,
      frame_count = 90,
      blend_mode = fire_blend_mode,
      animation_speed = fire_animation_speed2,
      scale = fire_scale2,
      tint = fire_tint,
      flags = fire_flags,
      shift = { 0, -0.7 }
    },
    {
      filename = "__base__/graphics/entity/fire-flame/fire-flame-03.png",
      line_length = 10,
      width = 84,
      height = 124,
      frame_count = 90,
      blend_mode = fire_blend_mode,
      animation_speed = fire_animation_speed2,
      scale = fire_scale2,
      tint = fire_tint,
      flags = fire_flags,
      shift = { 0, -0.7 }
    },
    {
      filename = "__base__/graphics/entity/fire-flame/fire-flame-04.png",
      line_length = 10,
      width = 84,
      height = 94,
      frame_count = 90,
      blend_mode = fire_blend_mode,
      animation_speed = fire_animation_speed2,
      scale = fire_scale2,
      tint = fire_tint,
      flags = fire_flags,
      shift = { 0, -0.25 }
    }
  }
  return fireutil.foreach(retval, function(tab)
    if tab.shift and tab.scale then tab.shift = { tab.shift[1] * tab.scale, tab.shift[2] * tab.scale } end
  end)
end

--------------------------------------------------------------

function fireutil.create_burnt_patch_pictures()
  local base = {
    filename = "__base__/graphics/entity/fire-flame/burnt-patch.png",
    line_length = 3,
    width = 115,
    height = 56,
    frame_count = 9,
    axially_symmetrical = false,
    direction_count = 1,
    shift = {-0.09375, 0.125},
  }

  local variations = {}

  for y=1,(base.frame_count / base.line_length) do
    for x=1,base.line_length do
      table.insert(variations,
      {
        filename = base.filename,
        width = base.width,
        height = base.height,
        tint = base.tint,
        shift = base.shift,
        x = (x-1) * base.width,
        y = (y-1) * base.height,
      })
    end
  end

  return variations
end

-------------------------------------------------------------------------
data:extend({
-- damage type
{
	type = "damage-type",
	name = "ht-fire"
},
---------------------------------
{
	type = "fire",
	name = "ht-napalm-flame",
	flags = {"placeable-off-grid", "not-on-map"},
	hidden_in_factoriopedia = true,
	color = {r=0, g=0.5, b=0.7, a=0.9},
	damage_per_tick = {amount = 2, type = "ht-fire"},
	maximum_damage_multiplier = 6,
	damage_multiplier_increase_per_added_fuel = 1,
	damage_multiplier_decrease_per_tick = 0.005,

	spawn_entity = "fire-flame-on-tree",

	spread_delay = 300,
	spread_delay_deviation = 180,
	maximum_spread_count = 100,

	flame_alpha = 0.35,
	flame_alpha_deviation = 0.05,

	emissions_per_tick = 0.005,

	add_fuel_cooldown = 10,
	fade_in_duration = 30,
	fade_out_duration = 30,

	initial_lifetime = 60*10, --120
	lifetime_increase_by = 150, --150
	lifetime_increase_cooldown = 4,
	maximum_lifetime = 1800,
	delay_between_initial_flames = 10,
	--initial_flame_count = 1,
	burnt_patch_lifetime = 1800,


	pictures = fireutil.create_fire_pictures({ blend_mode = "normal", animation_speed = 0.2, scale = 0.5}),

	smoke_source_pictures =
	{
		{
			filename = "__base__/graphics/entity/fire-flame/fire-smoke-source-1.png",
			line_length = 8,
			width = 101,
			height = 138,
			frame_count = 31,
			axially_symmetrical = false,
			direction_count = 1,
			shift = {-0.109375, -1.1875},
			animation_speed = 0.5,
			tint = make_color(1, 0.5, 1, 0.75),
		},
		{
			filename = "__base__/graphics/entity/fire-flame/fire-smoke-source-2.png",
			line_length = 8,
			width = 99,
			height = 138,
			frame_count = 31,
			axially_symmetrical = false,
			direction_count = 1,
			shift = {-0.203125, -1.21875},
			animation_speed = 0.5,
		tint = make_color(1, 0.5, 1, 0.75),
		},
	},

	burnt_patch_pictures = fireutil.create_burnt_patch_pictures(),
	burnt_patch_alpha_default = 0.4,
	burnt_patch_alpha_variations =
	{
		{ tile = "stone-path", alpha = 0.26 },
		{ tile = "concrete", alpha = 0.24 },
	},

--	smoke =
--	{
--		{
--			name = "acid-smoke",
--			deviation = {0.5, 0.5},
--			frequency = 0.25 / 2,
--			position = {0.0, -0.8},
--			starting_vertical_speed = 0.05,
--			starting_vertical_speed_deviation = 0.005,
--			vertical_speed_slowdown = 0.99,
--			starting_frame_deviation = 60,
--			height = -0.5,
--		}
--	},

	light = {intensity = 1, size = 20},

	working_sound =
	{
		sound = { filename = "__base__/sound/furnace.ogg" },
		max_sounds_per_type = 3
	},
},

})

require("util")
