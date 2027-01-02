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

    -- Eye Contacts

    -- Golden Eye

    -- Expansion Pack

    -- Stop n' Swap

    -- Meal Ticket

    -- Lottery Ticket

end