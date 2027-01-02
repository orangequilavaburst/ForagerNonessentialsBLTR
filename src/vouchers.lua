-- ## VOUCHERS ##
if J8MOD.config.new_vouchers then

    -- Bike Voucher
    SMODS.Voucher {
        key = "bike_voucher",
        atlas = "j8vouchers",
        pos = {x=0, y=0},
        config = {
            extra = {

            }
        },
        requires = {

        },
        unlocked = true,
        discovered = false,
        loc_vars = function(self, info_queue, card)
            return {
                vars = {
                    localize("k_ante"),
                    localize("j8mod_skip_tag_plural")
                }
            }
        end,
        calculate = function(self, card, context)
            if context.round_eval and G.GAME.last_blind and G.GAME.last_blind.boss then
                --print("end of round!")
                for i, blind_state in pairs(G.GAME.round_resets.blind_states) do
                    --print(i .. " " .. blind_state)
                    if blind_state ~= "Skipped" and G.GAME.round_resets.blind_tags[i] ~= nil then
                        --print("give tag for " .. i)
                        SMODS.create_tag({
                            key = G.GAME.round_resets.blind_tags[i],
                        })
                    end
                end
            end
        end,

    }

    -- Eon Ticket
    SMODS.Voucher {
        key = "eon_ticket",
        atlas = "j8vouchers",
        pos = {x=1, y=0},
        config = {
            extra = {
                localize("j8mod_skip_tag_plural")
            }
        },
        requires = {
            "v_j8mod_bike_voucher"
        },
        unlocked = true,
        discovered = false,
        loc_vars = function(self, info_queue, card)
            return {
                vars = {
                    localize("j8mod_skip_tag_plural")
                }
            }
        end,
        -- TODO: support for multiple tags in blinds

    }

    -- Eye Contacts
    SMODS.Voucher {
        key = "eye_contacts",
        atlas = "j8vouchers",
        pos = {x=2, y=0},
        config = {
            extra = {
                payout_inc = 1,
            }
        },
        requires = {

        },
        unlocked = true,
        discovered = false,
        loc_vars = function(self, info_queue, card)
            return {
                vars = {
                    localize({ type = 'name_text', set = "Blind", key = "bl_small" }),
                    localize({ type = 'name_text', set = "Blind", key = "bl_big" }),
                    card.ability.extra.payout_inc
                }
            }
        end,
        calculate = function(self, card, context)
            if context.modify_final_cashout then
                if G.GAME.blind and not G.GAME.blind.boss then
                    return {
                        modify = card.ability.extra.payout_inc,
                    }
                end
            end
        end,
    }

    -- Golden Eye
    
    SMODS.Voucher {
        key = "golden_eye",
        atlas = "j8vouchers",
        pos = {x=3, y=0},
        config = {
            extra = {
                payout_inc = 2,
            }
        },
        requires = {
            "v_j8mod_eye_contacts"
        },
        unlocked = true,
        discovered = false,
        loc_vars = function(self, info_queue, card)
            return {
                vars = {
                    card.ability.extra.payout_inc
                }
            }
        end,
        calculate = function(self, card, context)
            if context.modify_final_cashout then
                return {
                    modify = card.ability.extra.payout_inc,
                }
            end
        end,
    }

    -- Expansion Pack
    SMODS.Voucher {
        key = "expansion_pack",
        atlas = "j8vouchers",
        pos = {x=0, y=1},
        config = {
            extra = {
                booster_mod = 1
            }
        },
        requires = {

        },
        unlocked = true,
        discovered = false,
        loc_vars = function(self, info_queue, card)
            return {
                vars = {
                    card.ability.extra.booster_mod
                }
            }
        end,
        redeem = function(self, card)
		    G.GAME.modifiers.booster_size_mod = (G.GAME.modifiers.booster_size_mod or 0) + card.ability.extra.booster_mod
        end,
    }

    -- Stop n' Swap
    SMODS.Voucher {
        key = "stop_n_swap",
        atlas = "j8vouchers",
        pos = {x=1, y=1},
        config = {
            extra = {
                booster_mod = 1
            }
        },
        requires = {
            "v_j8mod_expansion_pack"
        },
        unlocked = true,
        discovered = false,
        loc_vars = function(self, info_queue, card)
            return {
                vars = {
                    card.ability.extra.booster_mod
                }
            }
        end,
        redeem = function(self, card)
		    SMODS.change_booster_limit(card.ability.extra.booster_mod)
        end,
    }

    -- Meal Ticket
    SMODS.Voucher {
        key = "meal_ticket",
        atlas = "j8vouchers",
        pos = {x=2, y=1},
        config = {
            extra = {
                jokers = 1,
                attributes = { "food" },
            }
        },
        requires = {

        },
        unlocked = true,
        discovered = false,
        loc_vars = function(self, info_queue, card)
            return {
                vars = {
                    localize("k_joker")
                }
            }
        end,
        create_extra_card = function(self, card)
            --print(card)
            if G.shop_jokers then
                for i=1, card.config.extra.jokers do
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        func = function()
                            local new_card = SMODS.add_card({
                                set = "Joker",
                                area = G.shop_jokers,
                                attributes = card.config.extra.attributes,
                                skip_materialize = true,
                                key_append = "j8mod_meal_ticket"
                            })
						    create_shop_card_ui(new_card, "Joker", G.shop_jokers)
                            return true
                        end
                    }))
                end
            end
        end,
        redeem = function(self, card)
            if card.config.center.create_extra_card then
                card.config.center:create_extra_card(self, card)
            end
        end,
        calculate = function(self, card, context)
            if context.starting_shop then
                if card.config.center.create_extra_card then
                    card.config.center:create_extra_card(self, card)
                end
            end
        end,
    }

    -- Lottery Ticket
    SMODS.Voucher {
        key = "lottery_ticket",
        atlas = "j8vouchers",
        pos = {x=3, y=1},
        config = {
            extra = {
                cards = 1,
                card_type = "c_wheel_of_fortune",
            }
        },
        requires = {
            "v_j8mod_meal_ticket"
        },
        unlocked = true,
        discovered = false,
        loc_vars = function(self, info_queue, card)
            local card_center = G.P_CENTERS[card.ability.extra.card_type]
            local color = G.C.FILTER
            if card.ability.extra.card_type ~= nil then
                info_queue[#info_queue + 1] = card_center
                color = G.C.SECONDARY_SET[card_center.set] or G.C.FILTER
            end
            return {
                vars = {
                    localize({ type = 'name_text', key = card_center.key, set = card_center.set }) or localize("k_none"),
                    colours = { color }
                }
            }
        end,
        create_extra_card = function(self, card)
            if G.shop_jokers then
                for i=1, card.config.extra.cards do
                    local card_center = G.P_CENTERS[card.config.extra.card_type]
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        func = function()
                            local wheel = SMODS.add_card({
                                set = card_center.set,
                                key = card_center.key,
                                area = G.shop_jokers,
                                skip_materialize = true,
                            })
                            wheel.cost = 0
						    create_shop_card_ui(wheel, card_center.set, G.shop_jokers)
                            return true
                        end
                    }))
                end
            end
        end,
        redeem = function(self, card)
            if card.config.center.create_extra_card then
                card.config.center:create_extra_card(self, card)
            end
        end,
        calculate = function(self, card, context)
            if context.starting_shop then
                if card.config.center.create_extra_card then
                    card.config.center:create_extra_card(self, card)
                end
            end
        end,
    }

end