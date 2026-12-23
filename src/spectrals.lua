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
            }
        },
        loc_vars = function(self, info_queue, card)
            -- info_queue[#info_queue+1] = {}
            return { 
                key = get_spectral_key(self, card), 
                vars = {  } 
            }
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