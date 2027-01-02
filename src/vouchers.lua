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

                }
            }
        end,
        redeem = function(self, card)
        end,
        calculate = function(self, card, context)
            
        end,

    }

    -- Eon Ticket
    SMODS.Voucher {
        key = "eon_ticket",
        atlas = "j8vouchers",
        pos = {x=1, y=0},
        config = {
            extra = {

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

                }
            }
        end,
        redeem = function(self, card)
        end,
        calculate = function(self, card, context)
            
        end,

    }

    -- Eye Contacts
    SMODS.Voucher {
        key = "eye_contacts",
        atlas = "j8vouchers",
        pos = {x=2, y=0},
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

                }
            }
        end,
        redeem = function(self, card)
        end,
        calculate = function(self, card, context)
            
        end,
    }

    -- Golden Eye
    
    SMODS.Voucher {
        key = "golden_eye",
        atlas = "j8vouchers",
        pos = {x=2, y=0},
        config = {
            extra = {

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

                }
            }
        end,
        redeem = function(self, card)
        end,
        calculate = function(self, card, context)
            
        end,
    }

    -- Expansion Pack
    SMODS.Voucher {
        key = "expansion_pack",
        atlas = "j8vouchers",
        pos = {x=0, y=1},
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

                }
            }
        end,
        redeem = function(self, card)
        end,
        calculate = function(self, card, context)
            
        end,
    }

    -- Stop n' Swap
    SMODS.Voucher {
        key = "stop_n_swap",
        atlas = "j8vouchers",
        pos = {x=1, y=1},
        config = {
            extra = {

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

                }
            }
        end,
        redeem = function(self, card)
        end,
        calculate = function(self, card, context)
            
        end,
    }

    -- Meal Ticket
    SMODS.Voucher {
        key = "meal_ticket",
        atlas = "j8vouchers",
        pos = {x=2, y=1},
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

                }
            }
        end,
        redeem = function(self, card)
        end,
        calculate = function(self, card, context)
            
        end,
    }

    -- Lottery Ticket
    SMODS.Voucher {
        key = "lottery_ticket",
        atlas = "j8vouchers",
        pos = {x=3, y=1},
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

                }
            }
        end,
        redeem = function(self, card)
        end,
        calculate = function(self, card, context)
            
        end,
    }

end