-- ## SEALS ##
if J8MOD.config.new_seals then

    SMODS.Seal {
        key = 'Latex',
        pos = { x = 0, y = 0 },
        discovered = false,
        atlas = "j8seals",
        config = { 
            extra = { 
                tag_type = "tag_negative",
                xmult = 0.25,
                odds = 6,
            }
        },
        badge_colour = G.C.j8mod_LATEX,
        loc_vars = function(self, info_queue, card)
            info_queue[#info_queue + 1] = G.P_TAGS[card.ability.seal.extra.tag_type]
            local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.seal.extra.odds, 'j8mod_latex')
            return { vars = { numerator, denominator, card.ability.seal.extra.xmult, localize { type = "name_text", set = "Tag", key = card.ability.seal.extra.tag_type } } }
        end,
        calculate = function(self, card, context)
            if context.final_scoring_step then
                return {
                    xmult = card.ability.seal.extra.xmult,
                }
            end
            if context.after then
                if SMODS.pseudorandom_probability(card, 'j8mod_latex', 1, card.ability.seal.extra.odds) then
                    return {
                        message = localize("j8mod_tagged_ex"),
                        colour = G.ARGS.LOC_COLOURS['j8mod_latex'],
                        func = function()
                            SMODS.create_tag({key = card.ability.seal.extra.tag_type})
                            return true
                        end
                    }
                end
            end
        end,
    }

    SMODS.Seal {
        key = 'Vacuum',
        pos = { x = 1, y = 0 },
        discovered = false,
        atlas = "j8seals",
        config = { 
            extra = { 
                chips = 1,
                mult = 1,
            }
        },
        badge_colour = G.C.j8mod_VACUUM,
        loc_vars = function(self, info_queue, card)
            return { vars = { card.ability.seal.extra.chips, card.ability.seal.extra.mult, localize("k_poker_hand") } }
        end,
        calculate = function(self, card, context)
            if context.after then
                local was_scored = false
                for _, playing_card in ipairs(context.scoring_hand) do
                    if playing_card == card then
                        was_scored = true
                        break
                    end
                end
                if was_scored then
                    return {
                        message = localize("k_upgrade_ex"),
                        colour = G.ARGS.LOC_COLOURS['j8mod_vacuum'],
                        func = function()
                            SMODS.upgrade_poker_hands({
                                hands = context.scoring_name, 
								from = card,
								func = function(base, hand, param, level_up)
									local inc = 0
									if param == "chips" then
										inc = card.ability.seal.extra.chips
                                    elseif param == "mult" then
                                        inc = card.ability.seal.extra.mult
									end
									return base + inc
								end
                            })
                            return true
                        end
                    }
                end
            end
        end,
    }

end