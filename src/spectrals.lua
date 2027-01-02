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
            local tag = G.GAME and G.GAME.j8mod_last_used_tag
            if tag then
                --print(G.GAME.j8mod_last_used_tag)
                --print(G.GAME.j8mod_last_used_tag.key)
                --print(localize { type = "name_text", set = "Tag", key = tag.key })
                info_queue[#info_queue + 1] = G.P_TAGS[tag.key]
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
                                { n = G.UIT.T, config = { text = ' ' .. (tag and localize { type = "name_text", set = "Tag", key = tag.key } or localize("k_none")) .. ' ', colour = G.C.UI.TEXT_LIGHT, scale = 0.3, shadow = true } },
                            }
                        }
                    }
                }
            }

            return {
                key = get_spectral_key(self, card),
                vars = { card.ability.extra.money, tag and localize { type = "name_text", set = "Tag", key = tag.key } or
                localize("k_none"),
                },
                main_end = main_end
            }
        end,
        use = function(self, card, area, copier)
            if G.GAME and G.GAME.j8mod_last_used_tag then
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        play_sound('timpani')
                        card:juice_up(0.3, 0.5)
                        -- make tag
                        SMODS.create_tag({key = G.GAME.j8mod_last_used_tag.key})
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
            return G.GAME and G.GAME.j8mod_last_used_tag and (G.GAME.dollars >= 0 or card.ability.extra.black_shard)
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
            return {
                key = get_spectral_key(self, card),
                vars = {
                    localize("k_poker_hand"),
                    card.ability.extra.level_up_amount,
                    localize("k_poker_hand"),
                    card.ability.extra.level_down_amount,
                    poker_hand and localize(poker_hand, 'poker_hands') or localize("k_none")
                }
            }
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
                tags = 2,
            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            return { key = get_spectral_key(self, card), vars = { card.ability.extra.tags } }
        end,
        use = function(self, card, area, copier)
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            if not card.ability.extra.black_shard then
                for i = 1, #G.hand.cards do
                    local percent = 1.15 - (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.15,
                        func = function()
                            G.hand.cards[i]:flip()
                            play_sound('card1', percent)
                            G.hand.cards[i]:juice_up(0.3, 0.3)
                            return true
                        end
                    }))
                end
                for i = 1, #G.hand.cards do
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            assert(SMODS.modify_rank(G.hand.cards[i], -1))
                            return true
                        end
                    }))
                end
                for i = 1, #G.hand.cards do
                    local percent = 0.85 + (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.15,
                        func = function()
                            G.hand.cards[i]:flip()
                            play_sound('tarot2', percent, 0.6)
                            G.hand.cards[i]:juice_up(0.3, 0.3)
                            return true
                        end
                    }))
                end
            end
            delay(0.125)
            for i = 1, card.ability.extra.tags do
                G.E_MANAGER:add_event(Event({
                    trigger = "immediate",
                    func = function()
                        SMODS.create_tag({seed = 'j8mod_acolyte'})
                        return true
                    end
                }))
            end
            delay(0.5)
        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            return G.hand and #G.hand.cards > 1 or card.ability.extra.black_shard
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
                tag_type = "tag_meteor"
            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            --print(localize{ type = "name_text", set = "Tag", key = tag.key})
            info_queue[#info_queue + 1] = G.P_TAGS[card.ability.extra.tag_type]
            return { key = get_spectral_key(self, card), vars = { localize { type = "name_text", set = "Tag", key = card.ability.extra.tag_type } } }
        end,
        use = function(self, card, area, copier)
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            if not card.ability.extra.black_shard then
                for i = 1, #G.hand.cards do
                    local percent = 1.15 - (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.15,
                        func = function()
                            G.hand.cards[i]:flip()
                            play_sound('card1', percent)
                            G.hand.cards[i]:juice_up(0.3, 0.3)
                            return true
                        end
                    }))
                end
                for i = 1, #G.hand.cards do
                    local _rank = pseudorandom_element(SMODS.Ranks, 'j8mod_feeblemind')
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            assert(SMODS.change_base(G.hand.cards[i], nil, _rank.key))
                            return true
                        end
                    }))
                end
                for i = 1, #G.hand.cards do
                    local percent = 0.85 + (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.15,
                        func = function()
                            G.hand.cards[i]:flip()
                            play_sound('tarot2', percent, 0.6)
                            G.hand.cards[i]:juice_up(0.3, 0.3)
                            return true
                        end
                    }))
                end
            end
            delay(0.125)
            SMODS.create_tag({key = card.ability.extra.tag_type})
            delay(0.5)
        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            return G.hand and #G.hand.cards > 1 or card.ability.extra.black_shard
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
                tag_type = "tag_charm"
            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            --print(localize{ type = "name_text", set = "Tag", key = tag.key})
            info_queue[#info_queue + 1] = G.P_TAGS[card.ability.extra.tag_type]
            return { key = get_spectral_key(self, card), vars = { localize { type = "name_text", set = "Tag", key = card.ability.extra.tag_type } } }
        end,
        use = function(self, card, area, copier)
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            if not card.ability.extra.black_shard then
                for i = 1, #G.hand.cards do
                    local percent = 1.15 - (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.15,
                        func = function()
                            G.hand.cards[i]:flip()
                            play_sound('card1', percent)
                            G.hand.cards[i]:juice_up(0.3, 0.3)
                            return true
                        end
                    }))
                end
                for i = 1, #G.hand.cards do
                    local _suit = pseudorandom_element(SMODS.Suits, 'j8mod_youkai')
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            assert(SMODS.change_base(G.hand.cards[i], _suit.key))
                            return true
                        end
                    }))
                end
                for i = 1, #G.hand.cards do
                    local percent = 0.85 + (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.15,
                        func = function()
                            G.hand.cards[i]:flip()
                            play_sound('tarot2', percent, 0.6)
                            G.hand.cards[i]:juice_up(0.3, 0.3)
                            return true
                        end
                    }))
                end
            end
            delay(0.125)
            SMODS.create_tag({key = card.ability.extra.tag_type})
            delay(0.5)
        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            return G.hand and #G.hand.cards > 1 or card.ability.extra.black_shard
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
                tag_type = "tag_buffoon"
            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            info_queue[#info_queue + 1] = G.P_TAGS[card.ability.extra.tag_type]
            return { key = get_spectral_key(self, card), vars = { localize { type = "name_text", set = "Tag", key = card.ability.extra.tag_type } } }
        end,
        use = function(self, card, area, copier)
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            if not card.ability.extra.black_shard then
                local destroyed_cards = {}

                for _, playing_card in ipairs(G.hand.cards) do
                    if playing_card:is_face() then
                        destroyed_cards[#destroyed_cards + 1] = playing_card
                    end
                end
                SMODS.destroy_cards(destroyed_cards)

                delay(0.5)
            end
            G.E_MANAGER:add_event(Event({
                trigger = "immediate",
                func = function()
                    SMODS.create_tag({
                        key = card.ability.extra.tag_type,
                    })
                    return true
                end
            }))
            delay(0.3)
        end,
        can_use = function(self, card)
            -- return true
            -- require hand to exist
            local face_check = false

            for _, playing_card in ipairs(G.hand.cards) do
                if playing_card:is_face() then
                    face_check = true
                    break
                end
            end
            return G.hand and #G.hand.cards > 1 and face_check or card.ability.extra.black_shard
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
                tag_types = { "tag_foil", "tag_holo", "tag_polychrome" }
            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            local vars = {}
            for _, tag in ipairs(card.ability.extra.tag_types) do
                info_queue[#info_queue + 1] = G.P_TAGS[tag]
                table.insert(vars, localize { type = "name_text", set = "Tag", key = tag })
            end
            return { key = get_spectral_key(self, card), vars = vars }
        end,
        use = function(self, card, area, copier)
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1')
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            if not card.ability.extra.black_shard then
                G.GAME.j8mod_blind_upgrades_queued = (G.GAME.j8mod_blind_upgrades_queued or 0) + 1
                for blind_type, blind in pairs(G.GAME.round_resets.blind_choices) do
                    --print(blind_type .. ": " .. blind)
                    if G.GAME.j8mod_blind_upgrades_queued > 0 then
                        if blind_type ~= "Boss" and G.GAME.round_resets.blind_states[blind_type] == "Upcoming" or G.GAME.round_resets.blind_states[blind_type] == "Select" then
                            G.E_MANAGER:add_event(Event({
                                trigger = "after",
                                func = function()
                                    local do_anim = G.blind_select_opts or G.STATE == G.STATES.BLIND_SELECT
                                    J8MOD.switch_blind(blind_type, "boss", do_anim)
                                    return true
                                end
                            }))
                            G.GAME.j8mod_blind_upgrades_queued = G.GAME.j8mod_blind_upgrades_queued - 1
                        end
                    end
                end
            end
            delay(0.125)
            for _, tag in ipairs(card.ability.extra.tag_types) do
                SMODS.create_tag({
                    key = tag,
                    immediate = true
                })
            end
            delay(0.5)
        end,
        can_use = function(self, card)
            -- return true
            return true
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
                rarity = "Uncommon"
            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            return { key = get_spectral_key(self, card), vars = {localize("k_" .. string.lower(card.ability.extra.rarity)), localize("k_joker"), colours = {G.C.RARITY[card.ability.extra.rarity]}} }
        end,
        use = function(self, card, area, copier)
            if not card.ability.extra.black_shard then
                G.GAME.j8mod_blind_score_doubles_queued = (G.GAME.j8mod_blind_score_doubles_queued or 0) + 1
            end
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('timpani')
                    SMODS.add_card({ set = 'Joker', rarity = card.ability.extra.rarity, key_append = 'j8mod_construct', edition = SMODS.poll_edition { key = "j8mod_construct", guaranteed = true } })
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
            delay(0.6)
        end,
        can_use = function(self, card)
            return #G.jokers.cards < G.jokers.config.card_limit or card.area == G.jokers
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
                odds = 4,
            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'j8mod_synthesis')
            return { key = get_spectral_key(self, card), vars = { numerator, denominator, localize("k_voucher") } }
        end,
        use = function(self, card, area, copier)
            if card.ability.extra.black_shard or SMODS.pseudorandom_probability(card, 'j8mod_synthesis', 1, card.ability.extra.odds) then
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    func = function()
                        card:start_dissolve()
                        return true
                    end
                }))
                -- thanks Astra
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    func = function()
                        local voucher_pool = SMODS.get_clean_pool("Voucher")
                        local eligible_vouchers = {}
                        for i=1, #voucher_pool do
                            if G.P_CENTERS[voucher_pool[i]].requires then
                                eligible_vouchers[#eligible_vouchers+1] = voucher_pool[i]
                            end
                        end
                        local chosen_voucher = SMODS.add_card({
                            set = "Voucher",
                            key = pseudorandom_element(eligible_vouchers, "j8mod_synthesis"),
                            area = G.play,
                        })
                        chosen_voucher.cost = 0
                        G.FUNCS.use_card({config = { ref_table = chosen_voucher}})
                        return true
                    end
                }))
            else
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        attention_text({
                            text = localize('k_nope_ex'),
                            scale = 1.3,
                            hold = 1.4,
                            major = card,
                            backdrop_colour = G.C.SECONDARY_SET.Spectral,
                            align = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK or G.STATE == G.STATES.SMODS_BOOSTER_OPENED) and
                                'tm' or 'cm',
                            offset = { x = 0, y = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK or G.STATE == G.STATES.SMODS_BOOSTER_OPENED) and -0.2 or 0 },
                            silent = true
                        })
                        G.E_MANAGER:add_event(Event({
                            trigger = 'after',
                            delay = 0.06 * G.SETTINGS.GAMESPEED,
                            blockable = false,
                            blocking = false,
                            func = function()
                                play_sound('tarot2', 0.76, 0.4)
                                return true
                            end
                        }))
                        play_sound('tarot2', 1, 0.4)
                        card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
            end
        end,
        can_use = function(self, card)
            return true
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
                seal = "j8mod_Latex"
            },
            max_highlighted = 1
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
            return { key = get_spectral_key(self, card), vars = { localize { type = 'name_text', set = "Other", key = string.lower(card.ability.extra.seal) .. "_seal"}, card.ability.max_highlighted } }
        end,
        use = function(self, card, area, copier)
            local conv_card = G.hand.highlighted[1]
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound('tarot1')
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
    
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    conv_card:set_seal(card.ability.extra.seal, nil, true)
                    return true
                end
            }))
    
            delay(0.5)
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.2,
                func = function()
                    G.hand:unhighlight_all()
                    return true
                end
            }))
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
                seal = "j8mod_Vacuum"
            },
            max_highlighted = 1
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            info_queue[#info_queue + 1] = G.P_SEALS[card.ability.extra.seal]
            return { key = get_spectral_key(self, card), vars = { localize { type = 'name_text', set = "Other", key = string.lower(card.ability.extra.seal) .. "_seal"}, card.ability.max_highlighted} }
        end,
        use = function(self, card, area, copier)
            local conv_card = G.hand.highlighted[1]
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound('tarot1')
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
    
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    conv_card:set_seal(card.ability.extra.seal, nil, true)
                    return true
                end
            }))
    
            delay(0.5)
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.2,
                func = function()
                    G.hand:unhighlight_all()
                    return true
                end
            }))
        end,
        set_sprites = function(self, card, front)
            utdr_check(self, card)
        end
    }
end
