-- ## MOD SETUP ##

J8MOD = SMODS.current_mod
local j8mod_id = J8MOD.id
local j8mod_name = J8MOD.name
--print("mod id: " .. j8mod_id)

loc_colour('red')
G.C.j8mod_LATEX = HEX('2F3142')
G.ARGS.LOC_COLOURS['j8mod_latex'] = G.C.j8mod_LATEX
G.C.j8mod_VACUUM = HEX('A8B4C0')
G.ARGS.LOC_COLOURS['j8mod_vacuum'] = G.C.j8mod_VACUUM
print(G.C)

assert(SMODS.load_file("src/jokers.lua"))()
assert(SMODS.load_file("src/decks.lua"))()
assert(SMODS.load_file("src/spectrals.lua"))()
assert(SMODS.load_file("src/seals.lua"))()
assert(SMODS.load_file("src/tags.lua"))()
assert(SMODS.load_file("src/vouchers.lua"))()
assert(SMODS.load_file("src/blinds.lua"))()
assert(SMODS.load_file("src/cross-mod.lua"))()
assert(SMODS.load_file("src/fusion.lua"))()
assert(SMODS.load_file("config.lua"))()

J8MOD.optional_features = {
	retrigger_joker = true,
	post_trigger = true,
	quantum_enhancements = true
}

to_big = to_big or function(x) return x end

-- ## MOD DESCRIPTION UI

SMODS.current_mod.custom_ui = function(mod_nodes)
	mod_nodes = EMPTY(mod_nodes)

	mod_nodes[#mod_nodes + 1] = {
		n = G.UIT.C,
		config = { padding = 0.1 },
		nodes = {
			{
				n = G.UIT.R,
				config = {
					align = "cm"
				},
				nodes = {
					{
						n = G.UIT.C,
						config = {
							r = 0.1,
							align = "cm",
							padding = 0.1,
							colour = SMODS.Gradients["j8mod_fn"],
						},
						nodes = {
							{
								n = G.UIT.R,
								config = {
									r = 0.5,
									align = "cm",
									padding = 0.2,
									colour = G.C.CLEAR
								},
								nodes = {
									{ n = G.UIT.T, config = { text = "Forager Nonessentials v1.2", scale = .75, colour = G.C.WHITE } }
								}
							}
						}
					}
				}
			},
			{
				n = G.UIT.R,
				config = {
					align = "cm"
				},
				nodes = {
					{
						n = G.UIT.C,
						config = { padding = 0.1 },
						nodes = {
							{
								n = G.UIT.R,
								config = {
									r = 0.1,
									align = "cm",
									minh = 3,
									padding = 0.1,
									colour = G.C.L_BLACK,
								},
								nodes = {
									{ n = G.UIT.C, nodes = { { n = G.UIT.O, config = { object = create_display_card('j_j8mod_j8bit'), align = "cm", } } } },
									{
										n = G.UIT.C,
										config = { align = "cr", padding = 0.1 },
										nodes = {
											{
												n = G.UIT.R,
												config = { align = "cm" },
												nodes = {
													{ n = G.UIT.T, config = { text = "Created by ", scale = .4, colour = G.C.WHITE } },
													{ n = G.UIT.T, config = { text = "J8-Bit", scale = .4, colour = SMODS.Gradients["j8mod_fn"] } }
												}
											},
											{
												n = G.UIT.R,
												config = { align = "cm" },
												nodes = {
													{
														n = G.UIT.C,
														config = { align = "cm" },
														nodes = {
															{
																n = G.UIT.R,
																config = { align = "cm" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "(See Credits for", scale = .3, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cm" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "all contributors!)", scale = .3, colour = G.C.WHITE } },
																}
															},
														}
													}
												}
											}
										}
									}
								}
							},
						}
					},
					{
						n = G.UIT.C,
						config = { padding = 0.1 },
						nodes = {
							{
								n = G.UIT.R,
								config = {
									r = 0.1,
									align = "cm",
									minh = 3,
									padding = 0.1,
									colour = G.C.L_BLACK,
								},
								nodes = {
									{
										n = G.UIT.C,
										config = { align = "cm", padding = 0.1 },
										nodes = {
											{
												n = G.UIT.R,
												config = { align = "cm" },
												nodes = {
													{
														n = G.UIT.C,
														config = { align = "cm" },
														nodes = {
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "A vanilla-adjacent", scale = .4, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "content mod", scale = .4, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "containing:", scale = .4, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "- 60+ new Jokers!", scale = .3, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "- 8 new Decks!", scale = .3, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "- Various references!", scale = .3, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "- Fancy shader effects!", scale = .3, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "- Alternate card art!", scale = .3, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "- Cross-mod content!", scale = .3, colour = G.C.WHITE } },
																}
															},
														}
													}
												}
											}
										}
									},
									{ n = G.UIT.C, nodes = { { n = G.UIT.O, config = { object = create_display_card('j_j8mod_clownfish'), align = "cm", } } } },
								}
							}
						}
					},
					{
						n = G.UIT.C,
						config = { padding = 0.1 },
						nodes = {
							{
								n = G.UIT.R,
								config = {
									r = 0.1,
									align = "cm",
									minh = 3,
									padding = 0.1,
									colour = G.C.L_BLACK,
								},
								nodes = {
									{
										n = G.UIT.C,
										config = { align = "cm", padding = 0.1 },
										nodes = {
											{
												n = G.UIT.R,
												config = { align = "cm" },
												nodes = {
													{
														n = G.UIT.C,
														config = { align = "cm" },
														nodes = {
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "Discover extra Jokers", scale = .4, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "while using these mods:", scale = .4, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "- Undertale/Deltarune Mod", scale = .3, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "- ellejokers.", scale = .3, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cl" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "- Ortalab", scale = .3, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cm" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "(new Jokers will appear when", scale = .25, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cm" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "their respective mod is installed", scale = .25, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cm" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "and when " .. localize("j8mod_enable_crossmod_jokers"), scale = .25, colour = G.C.WHITE } },
																}
															},
															{
																n = G.UIT.R,
																config = { align = "cm" },
																nodes = {
																	{ n = G.UIT.T, config = { text = "is enabled in Config)", scale = .25, colour = G.C.WHITE } },
																}
															},
														}
													}
												}
											}
										}
									},
								}
							}
						}
					},
				}
			},
			{
				n = G.UIT.R,
				config = {
					r = 0.1,
					align = "cm",
					minh = 3,
					padding = 0.1,
					colour = G.C.L_BLACK,
				},
				nodes = {
					{ n = G.UIT.C, nodes = { { n = G.UIT.O, config = { object = create_display_card('j_j8mod_community_resource'), align = "cm", } } } },
					{
						n = G.UIT.C,
						config = { align = "cm", padding = 0.05 },
						nodes = {
							{
								n = G.UIT.R,
								config = {
									align = "cm",
									padding = 0.1,
									colour = G.C.RED,
									emboss = 0.05,
									r = 0.1,
								},
								nodes = {
									{ n = G.UIT.T, config = { text = "Important note for players!", scale = .4, colour = G.C.WHITE, align = "cm" } },
								}
							},
							{ n = G.UIT.R, config = { align = "cl", }, nodes = { { n = G.UIT.T, config = { text = "This mod was developed over several months with the goal to", scale = .3, colour = G.C.WHITE } }, } },
							{ n = G.UIT.R, config = { align = "cl", }, nodes = { { n = G.UIT.T, config = { text = "add fun, creative, interesting, and sometimes self-indulgent", scale = .3, colour = G.C.WHITE } }, } },
							{ n = G.UIT.R, config = { align = "cl", }, nodes = { { n = G.UIT.T, config = { text = "content to compliment the original game of Balatro.", scale = .3, colour = G.C.WHITE } }, } },
							{ n = G.UIT.R, config = { align = "cr", }, nodes = { { n = G.UIT.T, config = { text = "Please visit the Config tab to best customize your experience", scale = .3, colour = G.C.WHITE } }, } },
							{ n = G.UIT.R, config = { align = "cr", }, nodes = { { n = G.UIT.T, config = { text = "with the mod, as some of the original Joker designs were", scale = .3, colour = G.C.WHITE } }, } },
							{ n = G.UIT.R, config = { align = "cr", }, nodes = { { n = G.UIT.T, config = { text = "not intended with a general audience in mind. Thank you!", scale = .3, colour = G.C.WHITE } }, } },
							{ n = G.UIT.R, config = { align = "cm", }, nodes = { { n = G.UIT.T, config = { text = "Disable " .. localize("j8mod_no_deltarune_spoilers") .. " and enable " .. localize("j8mod_furry_mode") .. " for the fully intended experience.", scale = .25, colour = G.C.BLUE } }, } },
							{ n = G.UIT.R, config = { align = "cm", }, nodes = { { n = G.UIT.T, config = { text = "Recommended to turn off " .. localize("j8mod_furry_mode") .. " for streaming to a general audience.", scale = .25, colour = G.C.RED } }, } },

						}
					},
					{ n = G.UIT.C, nodes = { { n = G.UIT.O, config = { object = create_display_card('j_j8mod_kaleidoscope'), align = "cm", } } } },
				}
			},

		}
	}
end

-- ## CONFIG UI ##

function G.FUNCS.j8mod_discover_all() -- totally not taken from kcvanilla
	--print("Discover all!")
	for index, center in pairs(G.P_CENTER_POOLS.Joker) do
		--print(tostring(index) .. " " .. center.key .. " ")
		--print((center.original_mod and center.original_mod.id or "Vanilla"))
		if center.original_mod and center.original_mod.id == j8mod_id then
			discover_card(center)
		end
	end
end

function G.FUNCS.j8mod_undiscover_all()
	--print("Undiscover all!")
	for index, center in pairs(G.P_CENTER_POOLS.Joker) do
		--print(tostring(index) .. " " .. center.key .. " ")
		--print((center.original_mod and center.original_mod.id or "Vanilla"))
		if center.original_mod and center.original_mod.id == j8mod_id then
			j8mod_undiscover(center)
		end
	end
end

function j8mod_undiscover(card)
	if G.GAME.seeded or G.GAME.challenge then
		return
	end
	card.discovered = false
	set_discover_tallies()
	G.E_MANAGER:add_event(Event({
		func = (function()
			G:save_progress()
			return true
		end)
	}))
end

local my_config = J8MOD.config

-- Create config UI (Thanks, Paperback!)
J8MOD.config_tab = function()
	local node_list = {
		{
			n = G.UIT.R,
			config = { align = "cm", padding = 0.05 },
			nodes = {
				{ n = G.UIT.C, nodes = { { n = G.UIT.O, config = { object = create_display_card('j_j8mod_the_world_revolving'), align = "cm", } } } },
				{ n = G.UIT.C, nodes = { { n = G.UIT.O, config = { object = create_display_card('j_j8mod_werewire'), align = "cm", } } } },
				{ n = G.UIT.C, nodes = { { n = G.UIT.O, config = { object = create_display_card('j_j8mod_mizzmanaged'), align = "cm", } } } },
				{ n = G.UIT.C, nodes = { { n = G.UIT.O, config = { object = create_display_card('j_j8mod_assimilation_joker'), align = "cm", } } } },
				{ n = G.UIT.C, nodes = { { n = G.UIT.O, config = { object = create_display_card('j_j8mod_expansion_plans'), align = "cm", } } } },
			}
		},
	}
	local option_strings = {}
	for options_key, _ in pairs(my_config) do 
		if options_key ~= j8mod_id then
			table.insert(option_strings, options_key)
		end
	end
	table.sort(option_strings)
	for _, options_key in ipairs(option_strings) do 
		local new_node = {
			n = G.UIT.R,
			config = { align = "cl", padding = 0.025 },
			nodes = {
				{
					n = G.UIT.C,
					config = { align = "cl", padding = -0.25 },
					nodes = {
						create_toggle { col = true, label = "", scale = 0.85, w = 0.15, shadow = true, ref_table = my_config, ref_value = options_key },
					}
				},
				{
					n = G.UIT.C,
					config = { align = "cl", padding = 0.2 },
					nodes = {
						{ n = G.UIT.T, config = { text = localize(J8MOD.prefix .. "_" .. options_key), scale = 0.45, colour = G.C.UI.TEXT_LIGHT, tooltip = { text = localize(J8MOD.prefix .. "_" .. options_key .. "_desc"), scale = 0.5 } } },
					}
				},
			}
		}
		table.insert(node_list, new_node)
	end
	return {
		n = G.UIT.ROOT,
		config = { align = 'cm', padding = 0.05, emboss = 0.05, r = 0.1, colour = G.C.BLACK },
		nodes = {
			{
				n = G.UIT.R,
				config = { align = 'cm' },
				nodes = node_list
			},
		}
	}
end

J8MOD.credits_list = {
	["Artists"] = {
		"J8-Bit",
		"Fizlok",
		"Vibri",
		"czarkhasm",
		"Sharb",
		"Veejaybees",
		"ThatArtisan",
		"BlueberryGrizzly",
		"CataChrome",
		"overgrown.robot",
		"NeoGnW",
		"Glasus",
		"Anubis Jr.",
		"Mário Santos",
		"IGJH",
		"Grizzly Suplex",
		"Submarine Screw"
	},
	["Designers"] = {
		"J8-Bit",
		"FluffiestTail",
		"slyck",
		"ThatArtisan",
	},
	["Programmers"] = {
		"J8-Bit",
		"Vivian Giacobbi",
		"CyanSoCalico"
	},
	["Playtesters"] = {
		"FluffiestTail",
		"twilightparasite",
		"vlep",
		"Fizlok",
		"czarkhasm",
		"Laxidaze3",
		"AxolotlDreams",
		"ThatArtisan",
		"puppy_parade",
		"Megazed101",
		"oozywoozy12",
		"vybes.",
		"Catsoulz",
		"Steven Bills",
		"ellestuff.",
		"AgentTheVandal",
		"Nxkoo",
		"soso",
		"Jonmcbane",
		"CyansoCalico"
	},
	["Special Thanks"] = {
		"ThisIsBennyK",
		"FluffiestTail",
		"Catsoulz",
		"Jaylung",
		"Emiridian",
		"Darkwitt",
		"Ghost12Salt",
		"somethingcom515",
		"metanite64",
		"borb43",
		"nh6574",
		"Vivian Giacobbi",
		"TheOneGoofAli",
		"Viomarks",
		"ellestuff.",
		"scruby",
		"Submarine Screw",
		"Dr. Spectred",
		"Roffle",
		"Bean",
		"Lazy Mattman",
		"Holiday Matsuri",
		"The Balatro Discord",
		"Potato Patch",
		"SMODS devs",
		"VanillaRemade devs",
		"Paperback devs",
		"Ortalab devs",
		"localthunk",
		"...and you!"
	}
}

SMODS.current_mod.extra_tabs = function()
	local credits_nodes = {}
	local colors = { G.C.RED, G.C.GOLD, G.C.GREEN, G.C.BLUE, G.C.PURPLE }
	local color_index = 0
	local key_order = { "Artists", "Designers", "Programmers", "Playtesters", "Special Thanks" }
	for _, header in ipairs(key_order) do
		local credits_subnodes = {}
		table.insert(credits_subnodes, {
			n = G.UIT.R,
			config = {
				align = "cm",
				colour = colors[color_index + 1],
				r = 0.05,
				emboss = 0.05,
				padding = 0.1
			},
			nodes = {

				{
					n = G.UIT.T,
					config = {
						align = 'cm',
						text = header,
						colour = G.C.UI.TEXT_LIGHT,
						scale = 0.325,
						padding = 0.325
					}
				},
			}
		})
		for _, name in ipairs(J8MOD.credits_list[header]) do
			table.insert(credits_subnodes, {
				n = G.UIT.R,
				config = {
					align = "cl"
				},
				nodes = {
					{
						n = G.UIT.T,
						config = {
							align = 'cl',
							text = name,
							colour = G.C.UI.TEXT_LIGHT,
							scale = 0.25,
							padding = 0.01
						}
					},
				}
			})
		end
		table.insert(credits_nodes, {
			n = G.UIT.C,
			config = {
				align = 'tm',
				r = 0.1,
				colour = G.C.TEXT_DARK,
				outline = 1,
				outline_colour = G.C.L_BLACK,
				emboss = 0.1,
				padding = 0.05,
				minw = 2,
				minh = 2
			},
			nodes = credits_subnodes
		})
		color_index = (color_index + 1) % #colors
	end
	return {
		{
			label = "Credits",
			tab_definition_function = function()
				return {
					n = G.UIT.ROOT,
					config = {
						r = 0.1,
						align = "tm",
						padding = 0.1,
						colour = G.C.BLACK
					},
					nodes = {
						{
							n = G.UIT.C,
							config = {
								padding = 0.05,
								align = "tm",
								minh = 2
							},
							nodes = {
								{
									n = G.UIT.R,
									config = {
										padding = 0.05,
										align = "cm",
									},
									nodes = {
										{
											n = G.UIT.T,
											config = {
												align = 'cm',
												text = "Credits",
												colour = G.C.UI.TEXT_LIGHT,
												scale = 0.5,
												padding = 0.05
											}
										},
									}
								},
								{
									n = G.UIT.R,
									config = {
										padding = 0.125,
										align = "cm"
									},
									nodes = credits_nodes
								}
							}
						}
					}
				}
			end
		}
	}
end

-- ## JOKER ATLASES ##

SMODS.Atlas {

	key = "j8jokers-temp",
	path = "jokers-placeholder.png",
	px = 71,
	py = 95

}

SMODS.Atlas {

	key = "j8jokers",
	path = "jokers.png",
	px = 71,
	py = 95

}

SMODS.Atlas {

	key = "j8jokers2",
	path = "jokers-2.png",
	px = 71,
	py = 95

}

SMODS.Atlas {

	key = "j8jokers-dlc",
	path = "jokers-dlc.png",
	px = 71,
	py = 95

}

SMODS.Atlas {

	key = "j8jokers-dlc2",
	path = "jokers-dlc-2.png",
	px = 71,
	py = 95

}

SMODS.Atlas {
	key = "j8jokers-clownfish",
	path = "jokers-clownfish.png",
	px = 71, py = 95
}
SMODS.Atlas {
	key = "j8jokers-werewire",
	path = "jokers-werewire.png",
	px = 71, py = 95
}
SMODS.Atlas {
	key = "j8jokers-hypno",
	path = "jokers-hypno.png",
	px = 71, py = 95
}
SMODS.Atlas {
	key = "j8jokers-yuri",
	path = "jokers-yuri.png",
	px = 71, py = 95
}
SMODS.Atlas {
	key = "j8jokers-clay",
	path = "jokers-clay.png",
	px = 71, py = 95
}
SMODS.Atlas {
	key = "j8jokers-prophecy",
	path = "jokers-prophecy.png",
	px = 71, py = 95
}
SMODS.Atlas {
	key = "j8jokers-jevil",
	path = "jokers-jevil.png",
	px = 71, py = 95
}
SMODS.Atlas {
	key = "j8jokers-swatch",
	path = "jokers-swatch.png",
	px = 71, py = 95
}
SMODS.Atlas {
	key = "j8jokers-bn",
	path = "jokers-bn.png",
	px = 74, py = 98
}

SMODS.Atlas {
	key = "swatchlings",
	path = "swatchlings.png",
	px = 71, py = 95
}

SMODS.Atlas {
	key = "j8jokers-yoshi",
	path = "jokers-yoshi.png",
	px = 71, py = 95
}

SMODS.Atlas {
	key = "j8jokers-dice",
	path = "jokers-dice.png",
	px = 71, py = 95
}

-- ## OTHER ATLASES ##


SMODS.Atlas {

	key = "j8decks",
	path = "decks-temp.png",
	px = 71,
	py = 95

}


SMODS.Atlas {

	key = "j8decks2",
	path = "decks-2.png",
	px = 71,
	py = 95

}

SMODS.Atlas {

	key = "j8spectrals",
	path = "spectrals.png",
	px = 65,
	py = 95

}

SMODS.Atlas {

	key = "j8spectrals-utdr",
	path = "spectrals-prophecy.png",
	px = 65,
	py = 95

}

SMODS.Atlas {

	key = "j8seals",
	path = "seals.png",
	px = 71,
	py = 95

}

SMODS.Atlas {

	key = "j8tags",
	path = "tags.png",
	px = 34,
	py = 34

}

SMODS.Atlas {

	key = "j8vouchers",
	path = "vouchers.png",
	px = 61,
	py = 95

}

SMODS.Atlas {
    key = "j8blinds",
    path = "blinds.png",
    px = 34,
    py = 34,
}

-- ## OBJECT TYPES/POOLS ##

SMODS.ObjectType({
	key = "j8mod_waterproof_banned_jokers", -- The prefix is not added automatically so it's recommended to add it yourself
	default = "j_splash",
	cards = {
		j_splash = true,
		j_erosion = true,
		j_seltzer = true,
	},
})

SMODS.ObjectType({
	key = "j8mod_lakeside_banned_jokers", -- The prefix is not added automatically so it's recommended to add it yourself
	default = "j_drunkard",
	cards = {
		j_drunkard = true,
		j_merry_andy = true,
		j_trading = true,
		j_burnt = true,
		j_yorick = true,
	},
})

SMODS.ObjectType({
	key = "j8mod_lakeside_banned_vouchers", -- The prefix is not added automatically so it's recommended to add it yourself
	default = "v_wasteful",
	cards = {
		v_wasteful = true,
		v_recyclomancy = true,
	},
})

-- ## HOOKS ##
local align_hook = CardArea.align_cards
function CardArea:align_cards()
	align_hook(self)
	if self then
		if #self.cards > 0 and self == G.jokers then
			for k, card in ipairs(self.cards) do
				if card.config.center.key == "j_j8mod_weather_together" and card.ability.extra then --condition to rotate
					card.children.center.role.r_bond = 'Weak'
					card.children.center.role.role_type = 'Major'
					local t = card.T
					card.children.center.T = setmetatable({}, {
						__index = function(_, k)
							if k == "r" then
								--return math.pi / 2.0
								return card.ability.extra.rot_extra --amount to rotate by (in radians)
							end
							return t[k]
						end,
						__newindex = function(_, k, v)
							t[k] = v
						end
					})
				end
			end
		end
	end
end

local set_cost_hook = Card.set_cost
function Card.set_cost(self)
	set_cost_hook(self)
	--if self.ability.brown_magic then
	--#self.sell_cost = 0
	if self.ability.yoshi then
		if self.ability.couponed then
			self.cost = 0
		end
		self.sell_cost = 1 + self.ability.extra_value
	end
end

local card_score_hook = SMODS.score_card
function SMODS.score_card(card, context)
	local g = card_score_hook(card, context)
	if not SMODS.has_no_rank(card) and context.cardarea == G.play then
		--print(card.base.value)
		G.GAME.current_round.j8mod_bookmark_rank = card.base.value
	end
	return g
end

local end_consumeable_hook = G.FUNCS.end_consumeable
function G.FUNCS.end_consumeable(e, delayfac)
	local g = end_consumeable_hook(e, delayfac)
	if G.jokers and G.jokers.cards then
		--print('test! :D ')
		for _, bogo in ipairs(SMODS.find_card("j_j8mod_b1g1f")) do -- For each copy of Buy 1 Get 1 Free
			--print("bogo #" .. tostring(_))
			if (G.shop) then
				--print(bogo.ability.extra.saved_packs)
				while #bogo.ability.extra.saved_packs > 0 do
					local new_booster = bogo.ability.extra.saved_packs[1]
					--print(new_booster)
					G.E_MANAGER:add_event(Event({
						trigger = "after",
						func = function()
							local pack = SMODS.add_booster_to_shop(new_booster) --(context.card.config.center.key)
							pack.states.visible = nil
							pack.ability.j8mod_bogo = true
							pack.cost = 0
							G.E_MANAGER:add_event(Event({
								delay = 1.0,
								trigger = "after",
								func = function()
									pack:start_materialize()
									bogo:juice_up()
									save_run()
									return true
								end
							}))
							return true
						end
					}))
					table.remove(bogo.ability.extra.saved_packs, 1)
				end
			end
		end
	end
	return g
end

--[[

local create_card_ref = create_card
function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
    --pre
    local card = create_card_ref(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
    --post
	if G.GAME then
		if G.GAME.selected_back.name == "b_j8mod_hypnotic" then
			local new_key = replace_with_player_consumable(card.ability.set)
			if new_key ~= nil then
				card:set_ability(new_key)
			end
		elseif G.GAME.selected_back == "b_j8mod_graph" then
			if (card.ability.set == "Tarot" or card.ability.set == "Planet") and (area == G.shop_jokers or area == G.consumeables) then
				card:set_ability("c_fool")
			end
		end
	end
    return card
end

]]


-- This hook is for Cyber Niri's rewrite
local rrs = G.FUNCS.reroll_shop
function G.FUNCS.reroll_shop(e)
	SMODS.calculate_context({ j8bit_pre_reroll = true })
	return rrs(e)
end

local cardarea_emplace_hook = CardArea.emplace
function CardArea:emplace(card, location, stay_flipped)
	local ret = cardarea_emplace_hook(self, card, location, stay_flipped)

	if self == G.play then return ret end

	if (G.GAME.selected_back and G.GAME.selected_back.effect and G.GAME.selected_back.effect.center and G.GAME.selected_back.effect.center.key == "b_j8mod_hypnotic") then
		--print("on hypnotic deck")
		if self ~= G.jokers then
			local new_key = replace_with_player_consumable(card.ability.set)
			if new_key ~= nil then
				--print("replacing " .. card.ability.set .. " with " .. new_key)
				card:set_ability(new_key)
			end
		end
	elseif (G.GAME.selected_back and G.GAME.selected_back.effect and G.GAME.selected_back.effect.center and G.GAME.selected_back.effect.center.key == "b_j8mod_graph") then
		--print("on graph deck")
		if (card.ability.set == "Tarot" or card.ability.set == "Planet") and (self == G.shop_jokers) then
			--print("replacing " .. card.ability.set .. " with The Fool")
			card:set_ability("c_fool")
		end
	end

	return ret
end

--these next four functions are specifically to account for cards that create consumeables in Hypnotic Deck

local create_card_hook = create_card
function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
	if (G.GAME.selected_back and G.GAME.selected_back.effect and G.GAME.selected_back.effect.center and G.GAME.selected_back.effect.center.key == "b_j8mod_hypnotic"
			and G.GAME.round ~= 0 and area == G.consumeables) then
		forced_key = replace_with_player_consumable(_type) or forced_key
	end
	return create_card_hook(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
end

local add_joker_hook = add_joker
function add_joker(joker, edition, silent, eternal)
	if (G.GAME.selected_back and G.GAME.selected_back.effect and G.GAME.selected_back.effect.center and G.GAME.selected_back.effect.center.key == "b_j8mod_hypnotic"
			and G.GAME.round ~= 0 and G.P_CENTERS[joker].consumeable) then
		joker = replace_with_player_consumable(_type) or joker
	end
	return add_joker_hook(joker, edition, silent, eternal)
end

local SMODS_create_card_hook = SMODS.create_card
function SMODS.create_card(t)
	if (G.GAME.selected_back and G.GAME.selected_back.effect and G.GAME.selected_back.effect.center and G.GAME.selected_back.effect.center.key == "b_j8mod_hypnotic"
			and G.GAME.round ~= 0 and t.area == G.consumeables) then
		t.key = replace_with_player_consumable(_type) or t.key
	end
	return SMODS_create_card_hook(t)
end

local SMODS_add_card_hook = SMODS.add_card
function SMODS.add_card(t)
	if (G.GAME.selected_back and G.GAME.selected_back.effect and G.GAME.selected_back.effect.center and G.GAME.selected_back.effect.center.key == "b_j8mod_hypnotic"
			and G.GAME.round ~= 0 and t.area == G.consumeables) then
		t.key = replace_with_player_consumable(_type) or t.key
	end
	return SMODS_add_card_hook(t)
end

-- ## MOD CALCULATE ##

SMODS.current_mod.calculate = function(self, context)
    -- Vestige stuff
	if context.tag_triggered and G.GAME then
		G.GAME.j8mod_last_used_tag = context.tag_triggered
		return nil, true
	end
	-- Metamorphosis stuff
	if G.GAME.j8mod_blind_upgrades_queued then
		if context.starting_shop and G.GAME.j8mod_blind_upgrades_queued > 0 then
			print("metamorphosis stuff")
            --print("changing ante!")
			for blind_type, blind in pairs(G.GAME.round_resets.blind_choices) do
				print(blind_type .. ": " .. blind)
				if G.GAME.j8mod_blind_upgrades_queued > 0 then
					if blind_type ~= "Boss" and G.GAME.round_resets.blind_states[blind_type] == "Upcoming" or G.GAME.round_resets.blind_states[blind_type] == "Select" then
						J8MOD.switch_blind(blind_type, "boss", false)
						G.GAME.j8mod_blind_upgrades_queued = G.GAME.j8mod_blind_upgrades_queued - 1
					end
				end
			end
            return nil, true
        end
	end
	-- Construct stuff
	if G.GAME.j8mod_blind_score_doubles_queued then
		
	end
end

-- This changes variables globally each round
function SMODS.current_mod.reset_game_globals(run_start)
	if run_start then
		G.GAME.current_round.j8mod_bookmark_rank = "None"
		G.GAME.j8mod_last_used_tag = nil
		G.GAME.j8mod_blind_upgrades_queued = 0
		G.GAME.j8mod_blind_score_doubles_queued = 0
	end
end

-- ## GRADIENTS ##

SMODS.Gradient({
	key = 'fn',
	colours = { HEX('FDB157'), HEX('FDB157'), HEX('FD5F55'), HEX('8755bf'), HEX('8755bf'), HEX('FD5F55'), },
	cycle = 4,
	interpolation = 'linear'
})

J8MOD.badge_colour = SMODS.Gradients["j8mod_fn"]

SMODS.Gradient({
	key = 'lesbian',
	colours = { HEX('D52D00'), HEX('EF7627'), HEX('FF9A56'), HEX('FFFFFF'), HEX('D162A4'), HEX('B55690'), HEX('A30262') },
	cycle = 2,
	interpolation = 'linear'
})

SMODS.Gradient({
	key = 'friend',
	colours = { HEX('FFF200'), HEX('FFAEC9') },
	cycle = 5,
	interpolation = 'trig'
})

-- ## FUSIONS

SMODS.current_mod.add_fusion("mizzmanaged", { "j_UTDR_tasque_manager", "j_UTDR_missmizzle" }, "j_j8mod_mizzmanaged",
	'j8mod_activate_yuri', 'j8mod_yuri', SMODS.Gradients["j8mod_lesbian"], true)
SMODS.current_mod.add_fusion("playerfriend", { "j_UTDR_FRIEND", "j_UTDR_vessel" }, "j_j8mod_xUTDR_playerfriend",
	'j8mod_activate_friend', 'j8mod_friend', SMODS.Gradients["j8mod_friend"], false)

-- ## SHADERS ##

J8MOD.load_custom_image = function(filename)
	local full_path = (J8MOD.path .. "assets/extra_images/" .. filename)
	local file_data = assert(NFS.newFileData(full_path), ("Failed to create file_data"))
	local tempimagedata = assert(love.image.newImageData(file_data), ("Failed to create tempimagedata"))
	return (assert(love.graphics.newImage(tempimagedata), ("Failed to create return image")))
end

J8MOD.prophecy_texture = J8MOD.load_custom_image("depths.png")

SMODS.Shader({ key = 'ww', path = 'ww.fs' })
SMODS.Shader({ key = 'spiral', path = 'spiral.fs' })
SMODS.Shader({ key = 'yuri', path = 'yuri.fs' })
SMODS.Shader({ key = 'normal_mapped', path = 'normal_mapped.fs' })
SMODS.Shader({ key = 'prophecy', path = 'prophecy.fs' })
SMODS.Shader({ key = 'jevil', path = 'jevil.fs' })
SMODS.Shader({ key = 'scroll', path = 'scroll.fs' })
SMODS.Shader({ key = 'wiggly', path = 'wiggly.fs' })

-- ## DRAW STEPS ##

SMODS.DrawStep({
	key = "waterproof_shader",
	order = 5,
	func = function(card, layer)
		if (
				card.back == "selected_back" and G.GAME.selected_back.effect.center.key == "b_j8mod_waterproof"
			) or (
				card.back == "viewed_back" and G.GAME.viewed_back.effect.center.key == "b_j8mod_waterproof"
			) then
			card.children.back:draw_shader('booster', nil, card.ARGS.send_to_shader, true)
		end
	end,
	conditions = { vortex = false, facing = "back" }
})

SMODS.DrawStep {
	key = "decoration",
	order = 30,
	func = function(card, layer)
		if card and card.config.center.discovered or card.bypass_discovery_center then
			if card.config.center == G.P_CENTERS["j_j8mod_prophecy"] then
				if not J8MOD.config.no_deltarune_spoilers then
					card.config.j8mod_decoration = card.config.j8mod_decoration or
						SMODS.create_sprite(card.T.x, card.T.y, card.T.w, card.T.h, 'j8mod_j8jokers-prophecy',
							{ x = 1, y = 0 })
					card.config.j8mod_decoration.role.draw_major = card
					G.SHADERS['j8mod_prophecy']:send("depths_texture", J8MOD.prophecy_texture)
					--G.SHADERS['j8mod_prophecy']:send("depths_dimensions", {J8MOD.prophecy_texture:getWidth(), J8MOD.prophecy_texture:getHeight()})
					card.config.j8mod_decoration:draw_shader('j8mod_prophecy', nil, card.ARGS.send_to_shader, nil,
						card.children.center)
				else
					if card.config.j8mod_decoration then
						card.config.j8mod_decoration = nil
					end
				end
			elseif card.config.center == G.P_CENTERS["j_j8mod_hypnotic_joker"] then
				card.config.j8mod_decoration = card.config.j8mod_decoration or
					SMODS.create_sprite(card.T.x, card.T.y, card.T.w, card.T.h, 'j8mod_j8jokers-hypno',
						{ x = 1, y = 0 })
				card.config.j8mod_decoration.role.draw_major = card
				card.config.j8mod_decoration:draw_shader('j8mod_spiral', nil, card.ARGS.send_to_shader, nil,
					card.children.center)
			elseif card.config.center == G.P_CENTERS["j_j8mod_werewire"] then
				if not J8MOD.config.no_deltarune_spoilers then
					card.config.j8mod_decoration = card.config.j8mod_decoration or
						SMODS.create_sprite(card.T.x, card.T.y, card.T.w, card.T.h, 'j8mod_j8jokers-werewire',
							{ x = 1, y = 0 })
					card.config.j8mod_decoration.role.draw_major = card
					card.config.j8mod_decoration:draw_shader('j8mod_ww', nil, card.ARGS.send_to_shader, nil,
						card.children.center)
				else
					if card.config.j8mod_decoration then
						card.config.j8mod_decoration = nil
					end
				end
			elseif card.config.center == G.P_CENTERS["j_j8mod_mizzmanaged"] then
				if not J8MOD.config.no_deltarune_spoilers then
					card.config.j8mod_decoration = card.config.j8mod_decoration or
						SMODS.create_sprite(card.T.x, card.T.y, card.T.w, card.T.h, 'j8mod_j8jokers-yuri',
							{ x = 1, y = J8MOD.config.furry_mode and 1 or 0 })
					card.config.j8mod_decoration.role.draw_major = card
					card.config.j8mod_decoration:draw_shader('j8mod_yuri', nil, card.ARGS.send_to_shader, nil,
						card.children.center)
				else
					if card.config.j8mod_decoration then
						card.config.j8mod_decoration = nil
					end
				end
			elseif card.config.center == G.P_CENTERS["j_j8mod_the_world_revolving"] then
				if not J8MOD.config.no_deltarune_spoilers then
					card.config.j8mod_decoration = card.config.j8mod_decoration or
						SMODS.create_sprite(card.T.x, card.T.y, card.T.w, card.T.h, 'j8mod_j8jokers-jevil',
							{ x = 1, y = 0 })
					card.config.j8mod_decoration.role.draw_major = card
					card.config.j8mod_decoration:draw_shader('j8mod_jevil', nil, card.ARGS.send_to_shader, nil,
						card.children.center)
				else
					if card.config.j8mod_decoration then
						card.config.j8mod_decoration = nil
					end
				end
			elseif card.config.center == G.P_CENTERS["j_j8mod_color_cafe"] then
				if not J8MOD.config.no_deltarune_spoilers then
					card.config.j8mod_decoration2 = card.config.j8mod_decoration2 or
						SMODS.create_sprite(card.T.x, card.T.y, card.T.w, card.T.h,
							'j8mod_swatchlings',
							{ x = 0, y = 0 })
					card.config.j8mod_decoration2.role.draw_major = card
					G.SHADERS['j8mod_scroll']:send("scroll_speed", { 0.125, 0.0 })
					card.config.j8mod_decoration2:draw_shader('j8mod_scroll', nil, card.ARGS.send_to_shader, nil,
						card.children.center, 0, 0)

					card.config.j8mod_decoration = card.config.j8mod_decoration or
						SMODS.create_sprite(card.T.x, card.T.y, card.T.w, card.T.h, 'j8mod_j8jokers-swatch',
							{ x = 1, y = 0 })
					card.config.j8mod_decoration.role.draw_major = card
					card.config.j8mod_decoration:draw_shader(
						card.edition and (card.edition.shader or string.sub(card.edition.key, 3)) or 'dissolve', nil,
						card.edition and card.ARGS.send_to_shader or nil, nil,
						card.children.center, 0, 0)
				else
					if card.config.j8mod_decoration then
						card.config.j8mod_decoration = nil
					end
					if card.config.j8mod_decoration2 then
						card.config.j8mod_decoration2 = nil
					end
				end
			elseif card.config.center == G.P_CENTERS["j_j8mod_clownfish"] then
				card.config.j8mod_decoration2 = card.config.j8mod_decoration2 or
					SMODS.create_sprite(card.T.x, card.T.y, card.T.w, card.T.h,
						'j8mod_j8jokers-clownfish',
						{ x = 1, y = 0 })
				card.config.j8mod_decoration2.role.draw_major = card
				card.config.j8mod_decoration2:draw_shader('j8mod_wiggly', nil, card.ARGS.send_to_shader, nil,
					card.children.center, 0, 0)

				card.config.j8mod_decoration = card.config.j8mod_decoration or
					SMODS.create_sprite(card.T.x, card.T.y, card.T.w, card.T.h, 'j8mod_j8jokers-clownfish',
						{ x = 2, y = 0 })
				card.config.j8mod_decoration.role.draw_major = card
				card.config.j8mod_decoration:draw_shader(
					card.edition and (card.edition.shader or string.sub(card.edition.key, 3)) or 'dissolve', nil,
					card.edition and card.ARGS.send_to_shader or nil, nil,
					card.children.center, 0, 0)
			end
		end
	end,
	conditions = { vortex = false, facing = 'front' }
}

-- ## FUNCTIONS ##

-- replaces a card with a card in the player's consumables if possible; takes a set and returns the KEY
function replace_with_player_consumable(set)
	--print(set)
	local shuffled_consumeables = {}
	for i, consumeable in ipairs(G.consumeables.cards) do
		--print(consumeable.config.center.key)
		table.insert(shuffled_consumeables, consumeable)
	end
	pseudoshuffle(shuffled_consumeables, "j8mod_shuffle")
	for i, consumeable in ipairs(shuffled_consumeables) do
		--print("checking "..consumeable.config.center.key)
		if consumeable.ability.set == set then
			return consumeable.config.center.key
		end
	end
	return nil
end

-- changes the index of the card/voucher/etc
function sign(num)
	if num > 0 then
		return 1
	elseif num < 0 then
		return -1
	else
		return 0
	end
end

function get_rarity_index(rarity)
	if rarity == "Common" then
		return 1
	elseif rarity == "Uncommon" then
		return 2
	elseif rarity == "Rare" then
		return 3
	elseif rarity == "Legendary" then
		return 4
	else
		return rarity
	end
end

function spindown(card, amount, allcards)
	local key = card.config.center.key
	local set = card.ability.set

	local index = 0
	if set == "Default" or set == "Enhanced" then -- playing card
		SMODS.modify_rank(card, amount)
		--[[
	elseif set == "Joker" then
		--print("Joker count: " .. #G.P_CENTER_POOLS.Joker)
		for i, joker in ipairs(G.P_CENTER_POOLS.Joker) do
			--print(i .. " " .. inspectDepth(joker))
			if joker.key == key then
				index = i
				--print("Found " .. key .. " at index " .. i)
				break
			end
		end
		index = 1 + (index + #G.P_CENTER_POOLS.Joker + amount - 1) % #G.P_CENTER_POOLS.Joker
		card:set_ability(G.P_CENTER_POOLS.Joker[index].key)
	elseif set == "Planet" then
		--print(G.P_CENTER_POOLS.Planet)
		for i, planet in ipairs(G.P_CENTER_POOLS.Planet) do
			if planet.key == key then
				index = i
				break
			end
		end
		index = 1 + (index + #G.P_CENTER_POOLS.Planet + amount - 1) % #G.P_CENTER_POOLS.Planet
		card:set_ability(G.P_CENTER_POOLS.Planet[index].key)
	elseif set == "Tarot" then
		--print(G.P_CENTER_POOLS.Tarot)
		for i, tarot in ipairs(G.P_CENTER_POOLS.Tarot) do
			if tarot.key == key then
				index = i
				break
			end
		end
		index = 1 + (index + #G.P_CENTER_POOLS.Tarot + amount - 1) % #G.P_CENTER_POOLS.Tarot
		card:set_ability(G.P_CENTER_POOLS.Tarot[index].key)
	elseif set == "Voucher" then
		--print(G.P_CENTER_POOLS.Voucher)
		for i, voucher in ipairs(G.P_CENTER_POOLS.Voucher) do
			if voucher.key == key then
				index = i
				break
			end
		end
		index = 1 + (index + #G.P_CENTER_POOLS.Voucher + amount - 1) % #G.P_CENTER_POOLS.Voucher
		card:set_ability(G.P_CENTER_POOLS.Voucher[index].key)
	elseif set == "Spectral" then
		--print(G.P_CENTER_POOLS.Spectral)
		for i, spectral in ipairs(G.P_CENTER_POOLS.Spectral) do
			if spectral.key == key then
				index = i
				break
			end
		end
		index = 1 + (index + #G.P_CENTER_POOLS.Spectral + amount - 1) % #G.P_CENTER_POOLS.Spectral
		card:set_ability(G.P_CENTER_POOLS.Spectral[index].key)
	]]
	else
		for i, thing in ipairs(G.P_CENTER_POOLS[set]) do
			if thing.key == key then
				index = i
				break
			end
		end
		index = 1 + (index + #G.P_CENTER_POOLS[set] + amount - 1) % #G.P_CENTER_POOLS[set]
		new_key = G.P_CENTER_POOLS[set][index].key
		-- In Hypnotic Deck, only randomizes the first spun-down consumable of its set; the rest copy
		if G.GAME.selected_back and G.GAME.selected_back.effect and G.GAME.selected_back.effect.center
			and G.GAME.selected_back.effect.center.key == "b_j8mod_hypnotic" and card.ability.consumeable and allcards then
			for k, v in pairs(allcards) do
				if v.ability.set == set then
					if (card.area ~= G.pack_cards) and (v ~= card) then
						new_key = v.config.center.key
					end
					break
				end
			end
		end

		card:set_ability(new_key)
		card:set_cost()
		if card.area == G.shop_vouchers or card.area == G.shop_jokers or card.area == G.shop_booster then
			create_shop_card_ui(card, set, card.area)
		end
	end
end

-- totally not taken from slimeutils. thanks elle
function create_display_card(key)
	local card = Card(G.ROOM.T.x, G.ROOM.T.y, G.CARD_W * .75, G.CARD_H * .75, nil, G.P_CENTERS[key],
		{ bypass_discovery_center = true, bypass_discovery_ui = true })
	card.no_ui = true
	card.states.drag.can = false
	return card
end

-- used for some Spectral card shenanigans
J8MOD.switch_blind = function(blind_type, blind_change_to, fancy_animation) -- Camel Case, lower case, boolean
	--print(blind_type .. " into blind of kind " .. blind_change_to)	
	if fancy_animation and G.blind_select_opts then
		G.E_MANAGER:add_event(Event({
			trigger = 'after',
			delay = 1.0,
			func = function()
				play_sound('other1')
				G.blind_select_opts[string.lower(blind_type)]:set_role({ xy_bond = 'Weak' })
				G.blind_select_opts[string.lower(blind_type)].alignment.offset.y = 20
				return true
			end
		}))
		G.E_MANAGER:add_event(Event({
			trigger = 'after',
			delay = 0.3,
			func = (function()
				local par = G.blind_select_opts[string.lower(blind_type)].parent
				G.GAME.round_resets.blind_choices[blind_type] = SMODS.get_new_blind(blind_change_to)

				--print(G.GAME.round_resets.blind_choices[blind_type])

				G.blind_select_opts[string.lower(blind_type)]:remove()
				G.blind_select_opts[string.lower(blind_type)] = UIBox {
					T = { par.T.x, 0, 0, 0, },
					definition =
					{ n = G.UIT.ROOT, config = { align = "cm", colour = G.C.CLEAR }, nodes = {
						UIBox_dyn_container({ create_UIBox_blind_choice(blind_type) }, false, get_blind_main_colour(blind_type), mix_colours(G.C.BLACK, get_blind_main_colour(blind_type), 0.8))
					} },
					config = { align = "bmi",
						offset = { x = 0, y = G.ROOM.T.y + 9 },
						major = par,
						xy_bond = 'Weak'
					}
				}
				par.config.object = G.blind_select_opts[string.lower(blind_type)]
				par.config.object:recalculate()
				G.blind_select_opts[string.lower(blind_type)].parent = par
				G.blind_select_opts[string.lower(blind_type)].alignment.offset.y = 0

				return true
			end)
		}))
	else
		G.GAME.round_resets.blind_choices[blind_type] = SMODS.get_new_blind(blind_change_to)
	end
end