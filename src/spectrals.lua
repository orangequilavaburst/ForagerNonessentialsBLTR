-- ## HELPER FUNCTION FOR UT/DR COMPATIBILITY ##
local utdr_mod_exists = next(SMODS.find_mod("UTDR"))

local utdr_check = function(self, card)
    --print(self)
    --print(self.config)
    --print(self.ability)
    if utdr_mod_exists then
        -- set internal function for this being UTDR

        --card.ability.extra.is_utdr = true
        
        -- set key
        -- set sprites
    else
        --card.ability.extra.is_utdr = false
    end
end

local black_shard_check = function(self, card)
    if not utdr_mod_exists then
        card.config.extra.black_shard = false
    else
        local black_shards = next(SMODS.find_card("j_UTDR_black_shard"))
        if #black_shards > 0 then
            -- set internal function for this being UTDR
            card.config.extra.black_shard = true
            -- set key

            -- set sprites
        else
            card.config.extra.black_shard = false
        end
    end
end

local get_spectral_key = function(self, card)
    return card.config.center_key ..
            (card.ability.extra.is_utdr and "_utdr" or "") ..
            (card.ability.extra.black_shard and "_blackshard" or "")
end

-- ## SPECTRALS ##
if J8MOD.config.new_spectrals then

    -- Vestige
    SMODS.Consumable {
        key = "vestige",
        set = "Spectral",
	    discovered = false,
        atlas = "j8spectrals",
        pos = { x = 0, y = 0 },
        attributes = {

        },
        config = {
            extra = {
                is_utdr = false,
                black_shard = false,
                -- card-specific
                money = 4,
            }
        },
        loc_vars = function(self, info_queue, card)
            local tag = G.GAME and G.GAME.last_used_tag
            if tag then
                print(G.GAME.last_used_tag)
                print(G.GAME.last_used_tag.key)
                print(localize{ type = "name_text", set = "Tag", key = tag.key})
                info_queue[#info_queue+1] = G.P_TAGS[tag.key]
            end
            local colour = (tag == nil) and G.C.RED or G.C.GREEN
            local main_end = {
                {
                    n = G.UIT.C,
                    config = { align = "bm", padding = 0.02 },
                    nodes = {
                        {
                            n = G.UIT.C,
                            config = { align = "m", colour = colour, r = 0.05, padding = 0.05 },
                            nodes = {
                                { n = G.UIT.T, config = { text = ' ' .. (tag and localize{ type = "name_text", set = "Tag", key = tag.key} or localize("k_none")) .. ' ', colour = G.C.UI.TEXT_LIGHT, scale = 0.3, shadow = true } },
                            }
                        }
                    }
                }
            }

            return { 
                key = get_spectral_key(self, card), 
                vars = { card.ability.extra.money, tag and localize{ type = "name_text", set = "Tag", key = tag.key} or localize("k_none"),
                },
                main_end = main_end 
            }
        end,
        use = function(self, card, area, copier)
            if G.GAME and G.GAME.last_used_tag then
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        play_sound('timpani')
                        card:juice_up(0.3, 0.5)
                        -- make tag
                        local tag = G.GAME.last_used_tag
                        tag.triggered = false
                        tag:set_ability()
                        add_tag(tag)
                        -- remove stuff
                        if G.GAME.dollars >= 0 and not card.ability.extra.black_shard then
                            ease_dollars(-card.ability.extra.money, true)
                        end
                        return true
                    end
                }))
            end
        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            return G.GAME and G.GAME.last_used_tag and (G.GAME.dollars >= 0 or card.ability.extra.black_shard)
        end,
        set_sprites = function(self, card, front)
            utdr_check(self, card)
        end
    }

    -- Gravity
    SMODS.Consumable {
        key = "gravity",
        set = "Spectral",
	    discovered = false,
        atlas = "j8spectrals",
        pos = { x = 1, y = 0 },
        attributes = {

        },
        config = {
            extra = {
                is_utdr = false,
                black_shard = false,
                -- card-specific
                level_up_amount = 2,
                level_down_amount = 2,
            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            local poker_hand = nil
            if G.GAME then
                local play_more_than = 0
                for handname, values in pairs(G.GAME.hands) do
                    if values.played > 0 and values.played >= play_more_than and SMODS.is_poker_hand_visible(handname) then
                        poker_hand = handname
                        break
                    end
                end
            end
            return { key = get_spectral_key(self, card) , vars = { 
                localize("k_poker_hand"),
                card.ability.extra.level_up_amount,
                localize("k_poker_hand"),
                card.ability.extra.level_down_amount,
                poker_hand and localize(poker_hand, 'poker_hands') or localize("k_none")
             } }
        end,
        use = function(self, card, area, copier)
            local possible_hands = {}
            local most_hand = ""
            local play_more_than = 0
            for handname, values in pairs(G.GAME.hands) do
                if SMODS.is_poker_hand_visible(handname) then
                    table.insert(possible_hands, handname)
                    if values.played > 0 and values.played >= play_more_than and SMODS.is_poker_hand_visible(handname) then
                        play_more_than = values.played
                        most_hand = handname
                        break
                    end
                end
            end
            local random_hand = pseudorandom_element(possible_hands, "j8mod_gravity")
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                func = function()
                    SMODS.upgrade_poker_hands({
                        hands = { random_hand },
                        from = card,
                        level_up = card.ability.extra.level_up_amount
                    })
                    return true
                end
            }))
            if most_hand ~= "" and not card.ability.extra.black_shard then
                local reduce_amount = card.ability.extra.level_down_amount
                if G.GAME.hands[most_hand].level - reduce_amount < 1 then
                    reduce_amount = G.GAME.hands[most_hand].level - 1
                end
                if reduce_amount > 0 then
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.2,
                        func = function()
                            SMODS.upgrade_poker_hands({
                                hands = { most_hand },
                                from = card,
                                level_up = -reduce_amount
                            })
                            return true
                        end
                    }))
                end
            end
            delay(0.5)
        end,
        can_use = function(self, card)
            if card.ability.extra.black_shard then
                return true
            end
            for handname, values in pairs(G.GAME.hands) do
                if values.played > 0 and SMODS.is_poker_hand_visible(handname) then
                    return true
                end
            end
            return false
        end,
        set_sprites = function(self, card, front)
            utdr_check(self, card)
        end
    }

    -- Acolyte
    SMODS.Consumable {
        key = "acolyte",
        set = "Spectral",
	    discovered = false,
        atlas = "j8spectrals",
        pos = { x = 2, y = 0 },
        attributes = {

        },
        config = {
            extra = {
                is_utdr = false,
                black_shard = false,

            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            return { key = get_spectral_key(self, card) , vars = {  } }
        end,
        use = function(self, card, area, copier)

        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            return G.hand and #G.hand.cards > 1
        end,
        set_sprites = function(self, card, front)
            utdr_check(self, card)
        end
    }

    -- Feeblemind
    SMODS.Consumable {
        key = "feeblemind",
        set = "Spectral",
	    discovered = false,
        atlas = "j8spectrals",
        pos = { x = 0, y = 1 },
        attributes = {

        },
        config = {
            extra = {
                is_utdr = false,
                black_shard = false,

            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            return { key = get_spectral_key(self, card) , vars = {  } }
        end,
        use = function(self, card, area, copier)

        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            return G.hand and #G.hand.cards > 1
        end,
        set_sprites = function(self, card, front)
            utdr_check(self, card)
        end
    }

    -- Youkai
    SMODS.Consumable {
        key = "youkai",
        set = "Spectral",
	    discovered = false,
        atlas = "j8spectrals",
        pos = { x = 1, y = 1 },
        attributes = {

        },
        config = {
            extra = {
                is_utdr = false,
                black_shard = false,

            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            return { key = get_spectral_key(self, card) , vars = {  } }
        end,
        use = function(self, card, area, copier)

        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            return G.hand and #G.hand.cards > 1
        end,
        set_sprites = function(self, card, front)
            utdr_check(self, card)
        end
    }

    -- Therian
    SMODS.Consumable {
        key = "therian",
        set = "Spectral",
	    discovered = false,
        atlas = "j8spectrals",
        pos = { x = 2, y = 1 },
        attributes = {

        },
        config = {
            extra = {
                is_utdr = false,
                black_shard = false,

            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            return { key = get_spectral_key(self, card) , vars = {  } }
        end,
        use = function(self, card, area, copier)

        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            return G.hand and #G.hand.cards > 1
        end,
        set_sprites = function(self, card, front)
            utdr_check(self, card)
        end
    }

    -- Metamorphosis
    SMODS.Consumable {
        key = "metamorphosis",
        set = "Spectral",
	    discovered = false,
        atlas = "j8spectrals",
        pos = { x = 0, y = 2 },
        attributes = {

        },
        config = {
            extra = {
                is_utdr = false,
                black_shard = false,

            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            return { key = get_spectral_key(self, card) , vars = {  } }
        end,
        use = function(self, card, area, copier)

        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            return G.hand and #G.hand.cards > 1
        end,
        set_sprites = function(self, card, front)
            utdr_check(self, card)
        end
    }

    -- Construct
    SMODS.Consumable {
        key = "construct",
        set = "Spectral",
	    discovered = false,
        atlas = "j8spectrals",
        pos = { x = 1, y = 2 },
        attributes = {

        },
        config = {
            extra = {
                is_utdr = false,
                black_shard = false,

            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            return { key = get_spectral_key(self, card) , vars = {  } }
        end,
        use = function(self, card, area, copier)

        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            return G.hand and #G.hand.cards > 1
        end,
        set_sprites = function(self, card, front)
            utdr_check(self, card)
        end
    }

    -- Synthesis
    SMODS.Consumable {
        key = "synthesis",
        set = "Spectral",
	    discovered = false,
        atlas = "j8spectrals",
        pos = { x = 2, y = 2 },
        attributes = {

        },
        config = {
            extra = {
                is_utdr = false,
                black_shard = false,

            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            return { key = get_spectral_key(self, card) , vars = {  } }
        end,
        use = function(self, card, area, copier)

        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            return G.hand and #G.hand.cards > 1
        end,
        set_sprites = function(self, card, front)
            utdr_check(self, card)
        end
    }

end

-- ## SPECTRALS FOR SEALS ##
if J8MOD.config.new_seals then

    -- Euphoria
    SMODS.Consumable {
        key = "euphoria",
        set = "Spectral",
	    discovered = false,
        atlas = "j8spectrals",
        pos = { x = 0, y = 3 },
        attributes = {

        },
        config = {
            extra = {
                is_utdr = false,
                black_shard = false,

            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            return { key = get_spectral_key(self, card) , vars = {  } }
        end,
        use = function(self, card, area, copier)

        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            return G.hand and #G.hand.cards > 1
        end,
        set_sprites = function(self, card, front)
            utdr_check(self, card)
        end
    }

    -- Silence
    SMODS.Consumable {
        key = "silence",
        set = "Spectral",
	    discovered = false,
        atlas = "j8spectrals",
        pos = { x = 1, y = 3 },
        attributes = {

        },
        config = {
            extra = {
                is_utdr = false,
                black_shard = false,

            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            return { key = get_spectral_key(self, card) , vars = {  } }
        end,
        use = function(self, card, area, copier)

        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            return G.hand and #G.hand.cards > 1
        end,
        set_sprites = function(self, card, front)
            utdr_check(self, card)
        end
    }

end