local beam_blend_mode = "additive"

data:extend({
{
		type = "projectile",
		name = "120mm-crude-shell",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
		collision_box = {{-3.00, -0.00}, {3.00, 0.00}},
		acceleration = -0.03,
		direction_only = true,
		piercing_damage = 1000,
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
						damage = {amount = 500, type = "physical"}
					},
					{
						type = "push-back",
						distance = 1,
					},
					{
						type = "create-sticker",
						sticker = "slow-sticker"
					}
				}
			}
		},
		animation =
		{
			filename = "__WipMod_HeavyTank__/graphics/entities/Projectiles/120mmCrude.png",
			frame_count = 1,
			width = 200,
			height = 1000,
			shift = util.by_pixel(0,30),
			scale = 0.3,
			priority = "high"
		},
	},
	-----------------------------------------------------------------
{
		type = "projectile",
		name = "120mm-shell",
		hidden_in_factoriopedia = true,
		flags = {"not-on-map"},
		collision_box = {{-3.00, -0.00}, {3.00, 0.00}}, --{{-3.00, -3.00}, {3.00, 3.00}},
		acceleration = 0,
		direction_only = true,
		piercing_damage = 30000,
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
						damage = {amount = 500, type = "physical"}
					},
					{
						type = "damage",
						damage = {amount = 400, type = "explosion"}
					},
					{
						type = "push-back",
						distance = 1.5,
					},
					{
						type = "create-sticker",
						sticker = "slow-sticker"
					}
				}
			}
		},
		animation =
		{
			filename = "__WipMod_HeavyTank__/graphics/entities/Projectiles/120mmShells.png",
			frame_count = 1,
			width = 200,
			height = 1000,
			shift = util.by_pixel(0,30),
			scale = 0.3,
			priority = "high"
		},
	},
		-----------------------------------------------------------------

{
		type = "projectile",
		name = "120mm-piercing",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
		collision_box = {{-3.00, -0.00}, {3.00, 0.00}}, --{{-3.00, -3.00}, {3.00, 3.00}},
		acceleration = 0,
		direction_only = true,
		piercing_damage = 30000,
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
					damage = {amount = 1000, type = "piercing"}
			},
			{
			type = "push-back",
			distance = 2,
			},
			{type = "create-sticker",	sticker = "slow-sticker" }
				}
			}
		},
		animation =
		{
			filename = "__WipMod_HeavyTank__/graphics/entities/Projectiles/120mmShells.png",
			frame_count = 1,
			width = 200,
			height = 1000,
		shift = util.by_pixel(0,30),
		scale = 0.3,
			priority = "high"
		},
	},
		-----------------------------------------------------------------

{
		type = "projectile",
		name = "120mm-uranium-piercing",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
		collision_box = {{-3.00, -0.00}, {3.00, 0.00}}, --{{-3.00, -3.00}, {3.00, 3.00}},
		acceleration = 0,
		direction_only = true,
	piercing_damage = 50000,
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
					damage = {amount = 1000, type = "piercing"}
			},
			{
			type = "damage",
					damage = {amount = 1000, type = "pure"}
			},
			{
			type = "push-back",
			distance = 3,
			},
			{type = "create-sticker",	sticker = "slow-sticker" }
				}
			}
		},
		animation =
		{
			filename = "__WipMod_HeavyTank__/graphics/entities/Projectiles/120mmUranium.png",
			frame_count = 1,
			width = 200,
			height = 1000,
		shift = util.by_pixel(0,30),
		scale = 0.3,
			priority = "high"
		},
	},
	-----------------------------------------------------------------
	{
		type = "projectile",
		name = "120mm-explosive-shell",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
		collision_box = {{-3.00, -3.00}, {3.00, 3.00}},
		acceleration = 0,
	piercing_damage = 500,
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
					damage = {amount = 500, type = "physical"}
			},
			{
			type = "push-back",
			distance = 3,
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
			type = "destroy-cliffs",show_in_tooltip = false,
			radius = 8,
			},
					{
						type = "create-entity",
						entity_name = "big-shell-explosion"
					},
					{
						type = "nested-result",
						action =
						{
							type = "area",
							radius = 8,
							action_delivery =
							{
								type = "instant",
								target_effects =
								{
									{
										type = "damage",
										damage = {amount = 2000, type = "explosion"}
									},
								}
							}
						}
					},
			{
						type = "nested-result",show_in_tooltip = false,
						action =
						{
							type = "area",
							target_entities = false,
				trigger_from_target = true,
							repeat_count = 1000,
							radius = 12,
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
		shift = util.by_pixel(0,30),
		scale = 0.3,
			priority = "high"
		},
	},
	-----------------------------------------------------------------
	{
		type = "projectile",
		name = "120mm-plasma-shell",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
		collision_box = {{-3.00, -3.00}, {3.00, 3.00}},
		acceleration = 0,
		piercing_damage = 1000,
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
						damage = {amount = 500, type = "physical"}
					},
					{
						type = "push-back",
						distance = 4,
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
						type = "destroy-cliffs",
						show_in_tooltip = false,
						radius = 8,
					},
					{
						type = "create-entity",
						entity_name = "big-plasma-explosion"
					},
					{
						type = "nested-result",
						action =
						{
							type = "area",
							radius = 8,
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
					},
			{
						type = "nested-result",show_in_tooltip = false,
						action =
						{
							type = "area",
							target_entities = false,
				trigger_from_target = true,
							repeat_count = 1000,
							radius = 18,
							action_delivery =
							{
								type = "projectile",
								projectile = "shockwave",
								starting_speed = 0.75
							}
						}
					},
			{
					type = "nested-result",
					show_in_tooltip = true,
					action =
			{
				type = "area",
				target_entities = false,
				trigger_from_target = true,
				repeat_count = 250,
				radius = 10,
				action_delivery =
				{
					type = "projectile",
					projectile = "ht-napalm-projectile",
					starting_speed = 0.5
				},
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
		shift = util.by_pixel(0,30),
		scale = 0.3,
			priority = "high"
		},
	},
	-----------------------------------------------------------------
	{
		type = "projectile",
		name = "120mm-concussive-shell",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
		collision_box = {{-3.00, -3.00}, {3.00, 3.00}},
		acceleration = 0,
	piercing_damage = 1000,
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
					damage = {amount = 1000, type = "physical"}
			},
			{
			type = "push-back",
			distance = 4,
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
			type = "destroy-cliffs",show_in_tooltip = false,
			radius = 4,
			},
					{
						type = "create-entity",
						entity_name = "big-concussive-explosion"
					},
					{
						type = "nested-result",
						action =
						{
							type = "area",
							radius = 8,
							action_delivery =
							{
								type = "instant",
								target_effects =
								{
									{
										type = "damage",
										damage = {amount = 2000, type = "pure"}
									},
					{
					type = "create-sticker",
					sticker = "stun-sticker"
					}
								}
							}
						}
					},
			{
						type = "nested-result",show_in_tooltip = false,
						action =
						{
							type = "area",
							target_entities = false,
				trigger_from_target = true,
							repeat_count = 1500,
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
			filename = "__WipMod_HeavyTank__/graphics/entities/Projectiles/120mmConcussive.png",
			frame_count = 1,
			width = 200,
			height = 1000,
		shift = util.by_pixel(0,30),
		scale = 0.3,
			priority = "high"
		},
	},


	-----------------------------------------------------------------
	{
		type = "projectile",
		name = "heavytank-cluster-shell",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
		collision_box = {{-1.05, -1.00}, {1.05, 1.00}},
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
							entity_name = "explosion"
						},
					}
				}
			},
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
							damage = {amount = 80, type = "explosion"}
						},
						{
							type = "create-entity",
							entity_name = "explosion"
						},
						{
						type = "push-back",
						distance = 1,
						}
					}
				}
			},
			{
				type = "cluster",
				cluster_count = 3,
				distance = 3,
				distance_deviation = 0,
				action_delivery =
				{
					type = "projectile",
					projectile = "heavytank-cluster",
					direction_deviation = 0.6,
					starting_speed = 2,
					starting_speed_deviation = 0
				}
			}
		},
		light = {intensity = 0.5, size = 4},
		animation =
	{
			filename = "__WipMod_HeavyTank__/graphics/entities/Projectiles/120mmCluster.png",
			frame_count = 1,
			width = 200,
			height = 500,
			shift = util.by_pixel(0,30),
			scale = 0.3,
			priority = "high"
		},
	},
	-----------------------------------------------------------------
	{
		type = "projectile",
		name = "heavytank-uranium-cluster-shell",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
		collision_box = {{-1.05, -1.00}, {1.05, 1.00}},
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
							entity_name = "explosion"
						},
					}
				}
			},
			{
			type = "area",
			radius = 5,
			action_delivery =
			{
				type = "instant",
				target_effects =
				{
					{
						type = "damage",
						damage = {amount = 120, type = "pure"}
					},
					{
						type = "create-entity",
						entity_name = "explosion"
					},
					{
					type = "push-back",
					distance = 1.5,
					}
				}
			}
		},
			{
				type = "cluster",
				cluster_count = 5,
				distance = 3.5,
				distance_deviation = 0,
				action_delivery =
				{
					type = "projectile",
					projectile = "heavytank-cluster",
					direction_deviation = 0.6,
					starting_speed = 3,
					starting_speed_deviation = 0
				}
			}
		},
		light = {intensity = 0.5, size = 4},
		animation =
	{
			filename = "__WipMod_HeavyTank__/graphics/entities/Projectiles/120mmUranium.png",
			frame_count = 1,
			width = 200,
			height = 500,
		shift = util.by_pixel(0,30),
		scale = 0.3,
			priority = "high"
		},
	},
	-----------------------------------------------------------------
	{
		type = "projectile",
		name = "120mm-uranium-shell",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
		collision_box = {{-0.00, -0.00}, {0.00, 0.00}},
		acceleration = 0,
	--piercing_damage = 5000,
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
					damage = {amount = 1000, type = "physical"}
			},
			{
			type = "push-back",
			distance = 4,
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
			type = "destroy-cliffs",show_in_tooltip = false,
			radius = 10,
			},
					{
						type = "create-entity",
						entity_name = "big-uranium-explosion"
					},
			{
						type = "nested-result",
						action =
						{
							type = "area",
							radius = 10,
							action_delivery =
							{
								type = "instant",
								target_effects =
								{
									{
										type = "damage",
										damage = {amount = 5000, type = "explosion"}
									},
								}
							}
						}
					},
					{
						type = "damage",
						damage = {amount = 2000, type = "physical"}
					},
					{
						type = "nested-result",show_in_tooltip = false,
						action =
						{
							type = "area",
							target_entities = false,
				trigger_from_target = true,
							repeat_count = 1500,
							radius = 20,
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
			filename = "__WipMod_HeavyTank__/graphics/entities/Projectiles/120mmUranium.png",
			frame_count = 1,
			width = 200,
			height = 1000,
		shift = util.by_pixel(0,30),
		scale = 0.3,
			priority = "high"
		},
	},
	-----------------------------------------------------------------
	{
		type = "projectile",
		name = "120mm-atomic-shell",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
		collision_box = {{-0.00, -0.00}, {0.00, 0.00}},
		acceleration = 0,
	--piercing_damage = 5000,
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
					-- damage = {amount = 1000, type = "physical"}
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
						radius = 30,
						show_in_tooltip = false,
					},
					{
            type = "create-entity",
            check_buildability = true,
            -- This entity can have surface conditions
            entity_name = "nuke-effects-nauvis"
          },
					{
						type = "create-entity",
						entity_name = "big-atomic-explosion"
					},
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
										damage = {amount = 10000, type = "explosion"}
									},
								}
							}
						}
					},
					{
            type = "create-entity",
            entity_name = "huge-scorchmark",
            offsets = {{ 0, -0.5 }},
            check_buildability = true
          },
          {
            type = "invoke-tile-trigger",
            repeat_count = 1
          },
          {
            type = "destroy-decoratives",
            include_soft_decoratives = true, -- soft decoratives are decoratives with grows_through_rail_path = true
            include_decals = true,
            invoke_decorative_trigger = true,
            decoratives_with_trigger_only = false, -- if true, destroys only decoratives that have trigger_effect set
            radius = 14 -- large radius for demostrative purposes
          },
          {
            type = "create-decorative",
            decorative = "nuclear-ground-patch",
            spawn_min_radius = 11.5,
            spawn_max_radius = 12.5,
            spawn_min = 30,
            spawn_max = 40,
            apply_projection = true,
            spread_evenly = true
          },
					{
						type = "nested-result",
						action =
						{
							type = "area",
							target_entities = false,
							trigger_from_target = true,
							repeat_count = 4000,
							radius = 45,
							action_delivery =
							{
								type = "projectile",
								projectile = "atomic-bomb-wave",
								starting_speed = 0.75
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
							repeat_count = 15000,
							radius = 90,
							action_delivery =
							{
								type = "projectile",
								projectile = "shockwave",
								starting_speed = 1
							}
						}
					},
					{
            type = "nested-result",
            action =
            {
              type = "area",
              show_in_tooltip = false,
              target_entities = false,
              trigger_from_target = true,
              repeat_count = 1000,
              radius = 26,
              action_delivery =
              {
                type = "projectile",
                projectile = "atomic-bomb-wave-spawns-cluster-nuke-explosion",
                starting_speed = 0.5 * 0.7,
                starting_speed_deviation = nuke_shockwave_starting_speed_deviation
              }
            }
          },
          {
            type = "nested-result",
            action =
            {
              type = "area",
              show_in_tooltip = false,
              target_entities = false,
              trigger_from_target = true,
              repeat_count = 700,
              radius = 4,
              action_delivery =
              {
                type = "projectile",
                projectile = "atomic-bomb-wave-spawns-fire-smoke-explosion",
                starting_speed = 0.5 * 0.65,
                starting_speed_deviation = nuke_shockwave_starting_speed_deviation
              }
            }
          },
				}
			}
		},
		animation =
		{
			filename = "__WipMod_HeavyTank__/graphics/entities/Projectiles/120mmAtomic.png",
			frame_count = 1,
			width = 200,
			height = 1000,
			shift = util.by_pixel(0,30),
			scale = 0.3,
			priority = "high"
		},
	},
	---------shock wave
	{
		type = "projectile",
		name = "shockwave",
		flags = {"not-on-map"},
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
							entity_name = "shockwave-wave"
						}
					}
				}
			},
			{
				type = "area",
				show_in_tooltip = false,
				radius = 0.7,
				force = "enemy",
				action_delivery =
				{
					type = "instant",
					show_in_tooltip = false,
					target_effects =
					{
						{
							type = "damage",
							show_in_tooltip = false,
							damage = {amount = 50, type = "impact"}
						},
						{
							type = "create-sticker",
							sticker = "slow-sticker"
						}
					},
				}
			}
		},
		animation =
		{
			filename = "__core__/graphics/empty.png",
			frame_count = 1,
			width = 1,
			height = 1,
			priority = "high"
		},
		shadow =
		{
			filename = "__core__/graphics/empty.png",
			frame_count = 1,
			width = 1,
			height = 1,
			priority = "high"
		}
	},


	{
		type = "sticker",
		name = "slow-sticker",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
		duration_in_ticks = 5*60,
		target_movement_modifier = 0.5
	},


-----------------------------------------------------------------
	{
		type = "projectile",
		name = "25mm-crude-shell",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
	collision_box = {{-1.00, -1.00}, {1.00, 1.00}},
		acceleration = 0,
-- direction_only = true,
	piercing_damage = 500,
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
						type = "damage",
						damage = {amount = 50, type = "physical"}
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
		type = "projectile",
		name = "25mm-shell",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
	collision_box = {{-1.50, -1.50}, {1.50, 1.50}},
		acceleration = 0,
-- direction_only = true,
		piercing_damage = 500,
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
						type = "damage",
						damage = {amount = 150, type = "physical"}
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
		type = "projectile",
		name = "25mm-fire-shell",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
	collision_box = {{-1.00, -1.00}, {1.00, 1.00}},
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
						type = "damage",
						damage = {amount = 100, type = "fire"}
					},
					{
						type = "create-entity",
						show_in_tooltip = true,
						entity_name = "ht-napalm-flame"
					},
					{
						type = "create-sticker",
						show_in_tooltip = true,
						sticker = "fire-sticker"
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
		type = "projectile",
		name = "25mm-acid-shell",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
		collision_box = {{-1.00, -1.00}, {1.00, 1.00}},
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
							type = "damage",
							damage = {amount = 100, type = "acid"}
						},
						{
						--type = "create-entity",
							type = "create-smoke",
							show_in_tooltip = true,
							entity_name = "ht-poison-cloud-small",
							initial_height = 0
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
		type = "projectile",
		name = "heavytank-cluster",
		flags = {"not-on-map"},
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
							entity_name = "explosion"
						},
					}
				}
			},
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
						damage = {amount = 100, type = "explosion"}
						},
					}
				}
			}
		},
		light = {intensity = 0.5, size = 4},
		animation =
		{
			filename = "__base__/graphics/entity/grenade/grenade.png",
			frame_count = 1,
			width = 24,
			height = 24,
			priority = "high"
		},
	},

	-----------------------------------------------------------------
				{
		type = "projectile",
		name = "ht-explosive-rocket",
		flags = {"not-on-map"},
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
			{
							type = "destroy-cliffs",show_in_tooltip = false,
							radius = 6,
					},
					{
						type = "create-entity",
						entity_name = "big-artillery-explosion"
					},
					{
						type = "nested-result",
						action =
						{
							type = "area",
							radius = 6,
							action_delivery =
							{
								type = "instant",
								target_effects =
								{
									{
										type = "damage",
										damage = {amount = 2000, type = "explosion"}
									},
								}
							}
						}
					}
				}
			}
		},
		light = {intensity = 0.5, size = 4},


	animation =
		{
		filename = "__base__/graphics/entity/rocket/rocket.png",
			frame_count = 1,
			line_length = 1,
			width = 20,
			height = 60,
			shift = {0, 0},
			priority = "high"
		},
		shadow =
		{
			filename = "__base__/graphics/entity/rocket/rocket-lights.png",
			frame_count = 1,
			width = 7,
			height = 24,
			priority = "high",
			shift = {0, 0}
		},
	},
	-----------------------------------------------------------------
		{
		type = "projectile",
		name = "ht-poison-rocket",
		flags = {"not-on-map"},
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
					entity_name = "ht-poison-cloud"
				}
			}
		},
		light = {intensity = 0.5, size = 4},


	animation =
		{
		filename = "__base__/graphics/entity/rocket/rocket.png",
		frame_count = 1,
		line_length = 1,
			width = 20,
			height = 60,
			shift = {0, 0},
			priority = "high"
		},
		shadow =
		{
			filename = "__base__/graphics/entity/rocket/rocket-lights.png",
			frame_count = 1,
			width = 7,
			height = 24,
			priority = "high",
			shift = {0, 0}
		},
	},
	-----------------------------------------------------------------
				{
	type = "projectile",
		name = "ht-napalm-rocket",
		flags = {"not-on-map"},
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
					type = "nested-result",
					show_in_tooltip = true,
					action =
			{
				type = "area",
				target_entities = false,
				trigger_from_target = true,
				repeat_count = 50,
				radius = 10,
				action_delivery =
				{
					type = "projectile",
					projectile = "ht-napalm-projectile",
					starting_speed = 0.5
				},
			}
				}
			}
		},
		light = {intensity = 0.5, size = 4},
		animation =
		{
			filename = "__base__/graphics/entity/rocket/rocket.png",
			frame_count = 1,
			line_length = 1,
			width = 20,
			height = 60,
			shift = {0, 0},
			priority = "high"
		},
		shadow =
		{
			filename = "__base__/graphics/entity/rocket/rocket-lights.png",
			frame_count = 1,
			width = 7,
			height = 24,
			priority = "high",
			shift = {0, 0}
		},
	},
-----------------------------------------------------------------
	{
		type = "projectile",
		name = "ht-napalm-projectile",
		flags = {"not-on-map"},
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
						type = "create-entity",
						show_in_tooltip = true,
						entity_name = "ht-napalm-flame"
					}
				}
			},
		},
		animation =
		{
			filename = "__core__/graphics/empty.png",
			frame_count = 1,
			width = 1,
			height = 1,
			priority = "high"
		},
		shadow =
		{
			filename = "__core__/graphics/empty.png",
			frame_count = 1,
			width = 1,
			height = 1,
			priority = "high"
		}
	},
-----------------------------------------------------------------
	{
		type = "projectile",
		name = "ht-uranium-rocket",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,
		acceleration = 0,
		action =
		{
			type = "direct",
			action_delivery =
			{
				type = "instant",
				target_effects =
				{
					{
							type = "destroy-cliffs",show_in_tooltip = false,
							radius = 6,
					},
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
						entity_name = "big-uranium-explosion"
					},
					{
						type = "nested-result",
						action =
						{
							type = "area",
							radius = 10,
							action_delivery =
							{
								type = "instant",
								target_effects =
								{
									{
										type = "damage",
										damage = {amount = 5000, type = "explosion"}
									},
								}
							}
						}
					},
					{
						type = "nested-result",show_in_tooltip = false,
						action =
						{
							type = "area",
							target_entities = false,
							trigger_from_target = true,
							repeat_count = 1500,
							radius = 20,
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
		light = {intensity = 0.5, size = 4},
		animation =
		{
			filename = "__base__/graphics/entity/rocket/rocket.png",
			frame_count = 1,
			line_length = 1,
			width = 20,
			height = 60,
			shift = {0, 0},
			priority = "high"
		},
		shadow =
		{
			filename = "__base__/graphics/entity/rocket/rocket-lights.png",
			frame_count = 1,
			width = 7,
			height = 24,
			priority = "high",
			shift = {0, 0}
		},
	},
--------------------------------------------------- storm capsule
{
		type = "projectile",
		name = "storm-capsule",
		flags = {"not-on-map"},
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
					entity_name = "ht-storm-cloud",
					-- Chain effect must go first in case the beam kills the target
          {
            type = "nested-result",
            action =
            {
              type = "direct",
              action_delivery =
              {
                type = "chain",
                chain = "chain-tesla-gun-chain",
              }
            }
          },
          {
            type = "nested-result",
            action =
            {
              type = "direct",
              action_delivery =
              {
                type = "beam",
                beam = "chain-tesla-gun-beam-start",
                source_offset = {0, -1.31439 },
                max_length = 30,
                duration = 30,
                add_to_shooter = false,
                destroy_with_source_or_target = false
              }
            }
          }

				}
			}
		},
		light = {intensity = 0.5, size = 4},
		animation =
		{
			filename = "__base__/graphics/entity/rocket/rocket.png",
			frame_count = 1,
			line_length = 1,
			width = 20,
			height = 60,
			shift = {0, 0},
			priority = "high"
		},
		shadow =
		{
			filename = "__base__/graphics/entity/rocket/rocket-lights.png",
			frame_count = 1,
			width = 7,
			height = 24,
			priority = "high",
			shift = {0, 0}
		},
	},

	------------------------------



{
		type = "explosion",
		name = "storm-lightning",
		flags = {"not-on-map"},
		hidden_in_factoriopedia = true,

		rotate = true,
		beam = true,
	--------
		animations =
		{
			{
				filename = "__WipMod_HeavyTank__/graphics/entities/beam/chain-body-1.png",
				line_length = 10,
				width = 104,
				height = 80,
				frame_count = 40,
				blend_mode = blend_mode or beam_blend_mode
			},
			{
				filename = "__WipMod_HeavyTank__/graphics/entities/beam/chain-body-2.png",
				line_length = 10,
				width = 112,
				height = 86,
				frame_count = 40,
				blend_mode = blend_mode or beam_blend_mode
			},
			{
				filename = "__WipMod_HeavyTank__/graphics/entities/beam/chain-body-3.png",
				line_length = 10,
				width = 108,
				height = 88,
				frame_count = 40,
				blend_mode = blend_mode or beam_blend_mode
			},
			{
				filename = "__WipMod_HeavyTank__/graphics/entities/beam/chain-body-4.png",
				line_length = 10,
				width = 102,
				height = 90,
				frame_count = 40,
				blend_mode = blend_mode or beam_blend_mode
			},
			{
				filename = "__WipMod_HeavyTank__/graphics/entities/beam/chain-body-5.png",
				line_length = 10,
				width = 106,
				height = 82,
				frame_count = 40,
				blend_mode = blend_mode or beam_blend_mode
			},
			{
				filename = "__WipMod_HeavyTank__/graphics/entities/beam/chain-body-6.png",
				line_length = 10,
				width = 114,
				height = 92,
				frame_count = 40,
				blend_mode = blend_mode or beam_blend_mode
			},
		}
}
})
