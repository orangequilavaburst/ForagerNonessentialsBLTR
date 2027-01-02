return {
    descriptions = {
        Back = {
            b_j8mod_waterproof = {
                name = "Waterproof Deck",
                text = {
                    "{C:attention}#1#{} card slot available in shop,",
                    "Non-finisher {C:attention}Boss Blinds{}",
                    "are disabled"
                }
            },
            b_j8mod_lakeside = {
                name = "Lakeside Deck",
                text = {
                    "{C:blue}+#1#{} hands every round,",
                    "{C:red}#2# discards every round,",
                    "Interest is {C:attention}doubled,",
                    "{C:red}X#3#{} base Blind size",
                }
            },
            b_j8mod_pinstripes = {
                name = "Pinstripes Deck",
                text = {
                    "Start run with",
                    "#2# copies of each",
                    "{C:attention}even-ranked{} card",
                    "and {C:attention}#1#{} per suit"
                }
            },
            b_j8mod_doodle = {
                name = "Doodle Deck",
                text = {
                    "Every {C:attention{}face card{} is a {C:attention}#1#{}",
                    "{C:red}Discarding{} an unenhanced card",
                    "turns it into a {C:attention}#1#{},",
                    "{C:red}Discarding{} a {C:attention}#1#{} destroys it",
                }
            },
            b_j8mod_graph = {
                name = "Graph Deck",
                text = {
                    "Start run with {C:tarot,T:c_fool}#1#",
                    "All future {C:tarot}#2#{} and {C:planet}#3#",
                    "cards in shop become {C:tarot,T:c_fool}#1#"
                }
            },
            b_j8mod_yoshi = {
                name = "Yoshi Deck",
                text = {
                    "Purchased Jokers' sell",
                    "values become {C:money}$1",
                    "and increase by {C:money}$#1#{}",
                    "at the end of round",
                }
            },
            b_j8mod_hypnotic = {
                name = "Hypnotic Deck",
                text = {
                    "{C:spectral}#4#{} cards may",
                    "appear in the shop,",
                    "Start with {C:tarot,T:c_death}#1#{} and {C:spectral,T:c_trance}#2#{},",
                    "Only {C:attention}consumables you own{}",
                    "appear when possible",
                    "{C:red}X#3#{} base Blind size",
                }
            },
            b_j8mod_promotional = {
                name = "Promotional Deck",
                text = {
                    "{C:j8mod_fn}Forager Nonessentials{}",
                    "Jokers appear more often,",
                    "Start run with {C:attention,T:v_overstock_norm}#1#",
                    "and {C:attention,T:v_overstock_plus}#2#{}"
                }
            },
        },
        Joker = {
            j_j8mod_prophecy = {
                name = "Prophecy",
                text = {
                    "After {C:attention}#1#{} rounds,",
                    "sell this card to create",
                    "{C:attention}#3#{} random {C:spectral}#4#{} cards",
                    "{C:inactive}(Must have room)",
                    "{C:inactive}(Currently {C:attention}#2#{C:inactive}/#1#)",
                },
            },
            j_j8mod_spell_tag = { -- alt for prophecy
                name = "Spell Tag",
                text = {
                    "After {C:attention}#1#{} rounds,",
                    "sell this card to create",
                    "{C:attention}#3#{} random {C:spectral}#4#{} cards",
                    "{C:inactive}(Must have room)",
                    "{C:inactive}(Currently {C:attention}#2#{C:inactive}/#1#)",
                },
            },
            j_j8mod_monty_hall = {
                name = "Monty Hall",
                text = {
                    "Increases {C:attention}listed {C:green,E:1}probabilities{}",
                    "by {C:green}+#2#{} when {C:attention,E:1}failing{} a chance,",
                    "{C:attention}resets{} upon {C:attention,E:1}succeeding{} a chance",
                    "{C:inactive}(Currently {C:attention}+#1#{C:inactive})"
                },
            },
            j_j8mod_metamorphic_joker = {
                name = "Metamorphic Joker",
                text = {
                    "{C:green}#1# in #2#{} chance for",
                    "each played {C:attention}#3#{}",
                    "to become a {C:attention}#4#{}",
                },
            },
            j_j8mod_clownfish = {
                name = "Clownfish",
                text = {
                    "This Joker gains",
                    "{C:chips}+#2#{} Chips when a",
                    "{C:attention}Joker{} effect triggers",
                    "Resets at the end of round",
                    "{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
                },
            },
            j_j8mod_cookie_cutter = {
                name = "Cookie Cutter",
                text = {
                    "This Joker gains",
                    "{C:chips}+#2#{} Chips when a",
                    "card is {C:attention}sold{}",
                    "or {C:attention}destroyed{}",
                    "{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
                },
            },
            j_j8mod_promo_card = {
                name = "Promo Card",
                text = {
                    "{C:attention}+#1#{} choice from Booster Packs"
                },
            },
            j_j8mod_sandwich_pick = {
                name = "Sandwich Pick",
                text = {
                    "If scoring hand contains",
                    "{C:attention}#1#{} or greater cards,",
                    "add a random {C:attention}#4#{}",
                    "to the {C:attention}first scoring card{}",
                    "{C:inactive}({C:attention}#2#{C:inactive} left)",
                },
            },
            j_j8mod_loco_moco = {
                name = "Loco Moco",
                text = {
                    "Every scored {C:attention}card{}",
                    "permanently gains",
                    "{C:mult}+#1#{} Mult when scored",
                    "{C:inactive}({C:attention}#2#{C:inactive} left)",
                },
            },
            j_j8mod_memento = {
                name = "Memento",
                text = {
                    "After {C:attention}#2# Antes{},",
                    "sell this card to create a",
                    "{C:spectral}#3#{} card and {C:spectral}#4#{} card",
                    "{C:inactive}(Must have room)",
                    "{C:inactive}(Currently {C:attention}#1#{C:inactive}/#2#)",
                },
            },
            j_j8mod_meal_ticket = {
                name = "Meal Ticket",
                text = {
                    "When {C:attention}Blind{} is selected,",
                    "create {C:attention}#1# {C:green}food-themed{C:attention} Jokers",
                    "{C:inactive}(Must have room)",
                },
            },
            j_j8mod_graffiti_artist = {
                name = "Graffiti Artist",
                text = {
                    "After defeating a {C:attention}Blind{},",
                    "{C:green}#1# in #2#{} chance to",
                    "obtain its {C:attention}#6#{}",
                    "{C:inactive}#3#{C:attention}#4#{C:inactive}#5#"
                },
            },
            j_j8mod_bookmark = {
                name = "Bookmark",
                text = {
                    "Prevents most recently played",
                    "{C:attention}rank{} from getting {C:red}debuffed{}",
                    "{C:inactive}(Currently {C:attention}#1#{C:inactive})"
                },
            },
            j_j8mod_milkshake = {
                name = "Milkshake",
                text = {
                    "This Joker gains {C:chips}+#2#{} Chips",
                    "per {C:attention}reroll{} in the shop",
                    "{C:green}#3# in #4#{} chance this card",
                    "is destroyed on {C:attention}reroll{}",
                    "{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
                },
            },
            j_j8mod_gourmand = {
                name = "Gourmand",
                text = {
                    "Earn {C:money}$#1#{} at end of round",
                    "Each {C:green}food-themed{C:attention} Joker{} held at",
                    "the end of round {C:attention}gets eaten{}",
                    "and increases payout by {C:money}$#2#{}"
                },
            },
            j_j8mod_needlepoint_joker = {
                name = "Needlepoint Joker",
                text = {
                    "When {C:attention}Blind{} is selected,",
                    "{C:attention}lose all but 1 hand",
                    "and gain {C:money}$#1#{} per hand lost",
                },
            },
            j_j8mod_bathroom_pass = {
                name = "Bathroom Pass",
                text = {
                    "Playing a {C:attention}#3#{}",
                    "{C:green}rerolls{} the {C:attention}Boss Blind{}",
                    "up to {C:attention}#2#{} times per Ante",
                    "{C:inactive}({C:attention}#1#{C:inactive} left)"
                },
            },
            j_j8mod_top_3_joker = {
                name = "Top 3 Joker",
                text = {
                    "When playing a hand with",
                    "exactly {C:attention}#4#{} cards",
                    "turn them into a ",
                    "{C:attention}#1#{}, {C:attention}#2#{},",
                    "and {C:attention}#3#{} respectively"
                },
            },
            j_j8mod_kaleidoscope = {
                name = "Kaleidoscope",
                text = {
                    "Every played {C:attention}#1#{}",
                    "counts as a {C:attention}#2#{}"
                },
            },
            j_j8mod_b1g1f = {
                name = "Buy 1 Get 1 Free!",
                text = {
                    "Buying a {C:attention}Booster Pack{} creates a",
                    "{C:attention}free copy{} of itself in the shop"
                },
            },
            j_j8mod_assimilation_joker = {
                name = "Assimilation Joker",
                text = {
                    --[[
                    "On the {C:attention}first hand{} of a round,",
                    "add the {C:attention}ranks{} of {C:attention}all cards in hand{}",
                    "to this Joker, {C:red}destroy them{}, and transform",
                    "{C:attention}all played cards{} into the saved rank",
                    "{C:inactive}(Aces are worth +{C:attention}1{C:inactive}, face cards are worth +{C:attention}10{C:inactive})",
                    "{C:inactive}(Current rank: {C:attention}#2#{C:inactive})",
                    "{V:1}#3#{V:2}#4#{V:3}#5#"
                    ]]
                    "Each {C:attention}#1#{} held in hand",
                    "after scoring converts to",
                    "the card on its {C:attention}right"
                },
            },
            j_j8mod_copied_homework = {
                name = "Copied Homework",
                text = {
                    "Each {C:attention}#1#{} held in hand",
                    "after scoring converts to",
                    "the card on its {C:attention}right"
                }
            },
            j_j8mod_69_joke = {
                name = "69 Joke",
                text = {
                    "This Joker gains",
                    "{C:mult}+#4#{} Mult and {C:chips}+#3#{} Chips",
                    "on hands with a",
                    "scoring {C:attention}#5#{} and {C:attention}#6#",
                    "{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips and {C:mult}+#2#{C:inactive} Mult)",
                },
            },
            j_j8mod_search_history = {
                name = "Search History",
                text = {
                    "This Joker gains {X:mult,C:white} X#1# {} Mult on hands",
                    "with a scoring {C:attention}#3#{} and {C:attention}#4#{}",
                    "{C:red}Resets{} on hands with a scoring {C:attention}#5#{}",
                    "{C:inactive}(Currently {X:mult,C:white} X#2# {C:inactive}{C:inactive} Mult)",
                },
            },
            j_j8mod_fursona = {
                name = "Fursona",
                text = {
                    "Creates a random {C:attention}Tag{} on hands",
                    "with a scoring {C:attention}#1#{}, {C:attention}#2#{}, and {C:attention}#3#{}"
                },
            },
            j_j8mod_breaker_box = {
                name = "Breaker Box",
                text = {
                    "Upgrades level of",
                    "played {C:attention}#1#{}",
                    "Prevents repeat hand",
                    "types from scoring",
                },
            },
            j_j8mod_monster_card = {
                name = "Monster Card",
                text = {
                    "At end of the round,",
                    "reward {C:money}$#1#{}-{C:money}#2#{} on {C:attention}Small Blinds{},",
                    "a random {C:tarot}#6#{} or {C:planet}#7#{} card on {C:attention}Big Blinds{},",
                    "or {C:attention}#4#{}-{C:attention}#5#{} random Jokers on {C:attention}Boss Blinds{}",
                    "{C:inactive}(Must have room)",

                },
            },
            j_j8mod_crayon_box = {
                name = "Crayon Box",
                text = {
                    "Sell this card to",
                    "enhance all cards in hand",
                    "into a {C:attention}#1#{}, {C:attention}#2#{},",
                    "or {C:attention}#3#{} at random"
                },
            },
            j_j8mod_kitsune_mask = {
                name = "Kitsune Mask",
                text = {
                    "{C:green}#1# in #2#{} chance for each played {C:attention}#3#{} to",
                    "create a {C:spectral}#4#{} card when scored",
                    "Chance {C:green}doubled{} if {C:attention}#3#{} is a {C:attention}#5#",
                    "{C:inactive}(Must have room)",
                },
            },
            j_j8mod_thrift_shop = {
                name = "Thrift Shop",
                text = {
                    "{C:green}#1# in #2#{} chance for each",
                    "shop {C:green}reroll{} to",
                    "create a random {C:attention}Tag{}",
                }
            },
            j_j8mod_marzipan_decoration = {
                name = "Marzipan Decoration",
                text = {
                    "Copies ability of {C:attention}Joker{} to the right",
                    "{C:green}#1# in #2#{} chance this card is",
                    "destroyed after being triggered",
                },
            },
            j_j8mod_modeling_clay = {
                name = "Modeling Clay",
                text = {
                    "Changes ability to a random",
                    "{C:attention}Joker{} at start of round",
                }
            },
            j_j8mod_geode = {
                name = "Geode",
                text = {
                    "Each {C:attention}#2#{} acts as",
                    "a random {C:attention}Enhancement{}",
                    "{s:0.8}Enhancement changes each round",
                    "{C:inactive}(Currently {C:attention}#1#{C:inactive})",
                }
            },
            j_j8mod_hypnotic_joker = {
                name = "Hypnotic Joker",
                text = {
                    "Every played {C:attention}card{} swaps",
                    "between permanently gaining",
                    "{C:chips}+#1#{} Chips or {C:mult}+#2#{} Mult when scored",
                    "{C:inactive}(Currently {V:1}#3#{C:inactive})",
                }
            },
            j_j8mod_funnybones = {
                name = "Funnybones",
                text = {
                    "{C:blue,s:1.1}+#1#{} Chips for each card in hand,",
                    "each {C:attention}Joker{}, and each",
                    "{C:attention}consumable{} you have",
                    "{C:inactive}(...?){}",
                    --  TO LOCALIZERS: see: misc.dictionary.j8mod_funnybones_extra
                }
            },
            j_j8mod_rap_battle = {
                name = "Rap Battle",
                text = {
                    "Retrigger all played cards",
                    "if {C:attention}#3#{} is a {C:attention}#2#{},",
                    "#3# changes",
                    "after scoring",
                },
            },
            j_j8mod_hating_simulator = {
                name = "Hating Simulator",
                text = {
                    "On the {C:attention}first hand{} of a round,",
                    "if the played hand is",
                    "your {C:attention}most played hand,",
                    "{C:red}destroy all played cards{}"
                },
            },
            j_j8mod_weather_together = {
                name = "Weather Together",
                text = {
                    "{C:inactive,s:0.8,E:2}\"The weather...{s:1.0}",
                    "{C:inactive,s:0.8,E:2}...always sticks together.\"{s:1.0}",
                    "{C:purple}Swaps{} Chips and Mult",
                    "{C:inactive}(counted as a {C:chips}+{C:inactive}Chips/{C:mult}+{C:inactive}Mult Joker)"
                },
            },
            j_j8mod_reverse_polarity = {
                name = "Reverse Polarity",
                text = {
                    "{C:purple}Swaps{} Chips and Mult",
                    "{C:inactive}(counted as a {C:chips}+{C:inactive}Chips/{C:mult}+{C:inactive}Mult Joker)"
                },
            },
            j_j8mod_color_cafe = {
                name = "Color Cafe",
                text = {
                    "Playing cards have a",
                    "{C:green}#1# in #2#{} chance to",
                    "become {C:attention}#3#{} when scored"
                },
            },
            j_j8mod_makeup_palette = {
                name = "Makeup Palette",
                text = {
                    "Playing cards have a",
                    "{C:green}#1# in #2#{} chance to",
                    "become {C:attention}#3#{} when scored"
                },
            },
            j_j8mod_werewire = {
                name = "Werewire",
                text = {
                    "Retrigger all {C:attention}#2#{}",
                    "cards and Jokers"
                },
            },
            j_j8mod_pinwheel = {
                name = "Pinwheel",
                text = {
                    "Retrigger all {C:attention}#2#{}",
                    "cards and Jokers"
                }
            },
            j_j8mod_spindown_dice = {
                name = "Spindown Dice",
                text = {
                    "{C:inactive,s:0.8}\"-1\"{s:1.0}",
                    "Selling this {C:green}rerolls{} the {C:dark_edition}ID{} of all",
                    "visible {C:attention}Jokers{}, {C:attention}consumables{},",
                    "{C:attention}Vouchers{}, and {C:attention}Booster Packs{} by {C:attention}#1#{}",
                    "and decreases {C:attention}rank{} of visible",
                    "playing cards by {C:attention}#2#{}"
                },
            },
            j_j8mod_d100 = {
                name = "D100",
                text = {
                    "{C:inactive,s:0.8}\"REEROLLLLL!\"{s:1.0}",
                    "Selling this {C:green}rerolls{} the {C:dark_edition}ID{} of all",
                    "visible {C:attention}Jokers{}, {C:attention}consumables{},",
                    "{C:attention}Vouchers{}, and {C:attention}Booster Packs{} {C:dark_edition}randomly{}",
                    "and changes {C:attention}rank{} of visible",
                    "playing cards to a {C:dark_edition}random rank{}"
                },
            },
            j_j8mod_mizzmanaged = {
                name = "Mizzmanaged",
                text = {
                    "This Joker gains {X:mult,C:white} X#1# {} Mult each",
                    "time a card with a {C:attention}#5#{} scores,",
                    "{X:mult,C:white} X#2# {} Mult if the card is also a {C:attention}#4#",
                    "{C:inactive}(Currently {X:mult,C:white} X#3# {C:inactive} Mult)",
                },
            },
            j_j8mod_iron_maiden = {
                name = "Iron Maiden",
                text = {
                    "This Joker gains {X:mult,C:white} X#1# {} Mult each",
                    "time a card with a {C:attention}#4#{} scores,",
                    "{X:mult,C:white} X#2# {} Mult if the card is also a {C:attention}#4#",
                    "{C:inactive}(Currently {X:mult,C:white} X#3# {C:inactive} Mult)",
                }
            },
            j_j8mod_planetary_domination = {
                name = "Planetary Domination",
                text = {
                    "This Joker gains {C:attention}half{}",
                    "the Chips and Mult from",
                    "a sold {V:1}#3#{} card",
                    "{C:inactive,s:0.8}(Currently {C:chips,s:0.8}+#1#{C:inactive,s:0.8} Chips and {C:mult,s:0.8}+#2#{C:inactive,s:0.8} Mult)",
                },
            },
            j_j8mod_citysweeper = {
                name = "Citysweeper",
                text = {
                    "This Joker gains {C:money}money{}",
                    "equal to the {C:attention}level{} of",
                    "each played poker hand,",
                    "resets when {C:attention}Blind{} is selected",
                    "{C:inactive}(Currently {C:money}+$#1#{C:inactive})",
                },
            },
            j_j8mod_strike_the_earth = {
                name = "Strike the Earth!",
                text = {
                    "Each played {C:attention}#4#{}",
                    "has a {C:green}#1# in #2#{} chance to",
                    "give {C:money}$#3#{} when scored",
                },
            },
            j_j8mod_expansion_plans = {
                name = "Expansion Plans",
                text = {
                    "After spending {C:money}$#2#{} in the shop,",
                    "{C:red}destroy this card{} and add {C:dark_edition}#3#{}",
                    "to a random {C:attention}Joker{} you own",
                    "{s:0.8}Rerolls included",
                    "{C:inactive}(Currently {C:attention}$#1#{C:inactive}/$#2#)"
                },
            },
            j_j8mod_thunder_carnival = {
                name = "Thunder Carnival",
                text = {
                    "Each {C:attention}debuffed{} card becomes",
                    "a {C:attention}#1#{} when played"
                },
            },
            j_j8mod_magic_card = {
                name = "Magic Card",
                text = {
                    "{C:attention}+#1#{} extra cards in Booster Packs"
                },
            },
            j_j8mod_super_fighting_robot = {
                name = "Super Fighting Robot",
                text = {
                    "This Joker gains {X:mult,C:white} X#1# {} Mult",
                    "when {C:attention}Boss Blind{} is defeated",
                    "{C:inactive}(Currently {X:mult,C:white} X#2# {C:inactive} Mult)",
                },
            },
            j_j8mod_puzzle_swap = {
                name = "Puzzle Swap",
                text = {
                    "When {C:attention}Blind{} is selected,",
                    "{C:green}reroll{} held {C:attention}consumables{}",
                    "into another of the same type"
                },
            },
            j_j8mod_the_world_revolving = {
                name = "THE WORLD REVOLVING",
                text = {
                    "{C:inactive,s:0.8,E:1}\"CHAOS, CHAOS!\"{s:1.0}",
                    "{X:mult,C:white} X#1# {} Mult",
                    "Reshuffles cards held in hand",
                    "back into deck after scoring"
                },
            },
            j_j8mod_sleight_of_hand = {
                name = "Sleight of Hand",
                text = {
                    "{X:mult,C:white} X#1# {} Mult",
                    "Reshuffles cards held in hand",
                    "back into deck after scoring"
                },
            },
            j_j8mod_spider_bake_sale = {
                name = "Spider Bake Sale",
                text = {
                    "{C:inactive,s:0.8,E:2}\"#4#\"{s:1.0}",
                    "Add a {C:purple}#1#{} to",
                    "a random {C:attention}playing card{}",
                    "in deck every {C:money}$#3#{} spent",
                    "{s:0.8}Rerolls not included",
                    "{C:inactive}(Currently {C:attention}$#2#{C:inactive}/$#3#)"
                },
            },
            j_j8mod_dreambreaker = {
                name = "Dreambreaker",
                text = {
                    "Reduce Blind score",
                    "requirements by {C:red}#1#%{}",
                    "if no rerolls were used",
                    "in the previous shop"
                },
            },
            j_j8mod_marx_soul = {
                name = "Marx SOUL",
                text = {
                    "Adds the rank of scored",
                    "{C:attention}#1#s{} to played",
                    "{C:attention}#2#'s{} Chips permanently",
                    "after scoring"
                },
            },
            j_j8mod_temmie_joker = {
                name = "Temmie Logic",
                text = {
                    "{C:attention}Selling a Joker{} reduces",
                    "all {C:attention}items on sale{} and {C:green}rerolls{}",
                    "in the Shop by {C:money}$#1#{}"
                },
            },
            j_j8mod_brown_magic = {
                name = "Brown Magic",
                text = {
                    "When {C:attention}Blind{} is selected,",
                    "create {C:attention}#1# {C:dark_edition}#4# {V:1}#2# {C:attention} Jokers",
                    "that {C:attention}perish{} after {C:attention}#3#{} rounds"
                },
            },
            j_j8mod_program_advance = {
                name = "Program Advance",
                text = {
                    "Playing a {C:attention}#1#{} also scores",
                    "cards still in hand that match",
                    "the {C:attention}suit{} of played cards"
                },
            },
            j_j8mod_colony_tile = {
                name = "Colony Tile",
                text = {
                    "{C:attention}+#2#{} hand size if played",
                    "hand contains a {C:attention}#1#{},",
                    "resets when {C:attention}Blind{} is selected",
                    "{C:inactive}(Currently {C:attention}+#3#{C:inactive} hand size)",
                },
            },
            j_j8mod_rule_of_threes = {
                name = "Rule of Threes",
                text = {
                    "{X:mult,C:white} X#2# {} Mult for each",
                    "{C:attention}#1#{} played this run",
                    "{C:inactive}(Currently {X:mult,C:white} X#3# {C:inactive} Mult)",
                },
            },
            j_j8mod_cereal_box = {
                name = "Cereal Box",
                text = {
                    "When entering shop,",
                    "this card destroys",
                    "itself and adds a",
                    "{C:spectral}#1#",
                },
            },
            j_j8mod_community_resource = {
                name = "Community Resource",
                text = {
                    "Each scored {C:attention}#1#{}, {C:attention}#2#{}, {C:attention}#3#{}, {C:attention}#4#{}, and {C:attention}#5#{}",
                    "has a {C:green}#6# in #7#{} chance to",
                    "upgrade level of the",
                    "{C:red}lowest level {C:attention}#8#"
                },
            },
            j_j8mod_j8bit = {
                name = "J8-Bit",
                text = {
                    "Each scored {C:attention}#3#{} and {C:attention}#4#{} becomes {C:dark_edition}#5#",
                    "Retrigger all {C:dark_edition}#5#{} cards and Jokers",
                    "{s:0.8}#2# excluded"
                },
            },
            j_j8mod_niri = {
                name = "Niri",
                text = {
                    --[["{C:attention}+#1#{} hand size for each {C:attention}Joker",
                    "and non-{C:dark_edition}Negative {C:attention}consumable{} you own",
                    "at the start of a Blind",
                    "{C:inactive}(Currently {C:attention}+#2#{C:inactive})",
                    "{C:inactive}(Next Blind: {C:attention}+#3#{C:inactive})"]]
                    {
                        "{C:attention}+#1#{} Booster Packs in shop",
                        "{C:attention}+#1#{} Vouchers in shop",
                    },
                    {
                        "This Joker gains {X:mult,C:white} X#4# {} Mult",
                        "for each Booster Pack opened",
                        "{C:inactive}(Currently {X:mult,C:white} X#3# {C:inactive}{C:inactive} Mult)",
                    }
                },
            },
            j_j8mod_cyber_niri = {
                name = "Cyber Niri",
                text = {
                    --[[
                    "{X:mult,C:white} X#5# {} Mult per held {C:attention}consumable",
                    "{C:attention}+#1# consumable slot for",
                    "every {C:attention}#2#{} hand size",
                    "at the start of a Blind",
                    "{C:inactive}(Currently {C:attention}+#3#{C:inactive})",
                    "{C:inactive}(Next Blind: {C:attention}+#4#{C:inactive})",
                    ]]
                    "Rerolling the shop {C:attention}rerolls",
                    "Booster Packs and Vouchers for sale"
                },
            },
            j_j8mod_cackler = {
                name = "Cackler",
                text = {
                    "Each scored {C:attention}#1#{} also",
                    "scores every {C:attention}#1#{}",
                    "held in hand"
                },
            },
            j_j8mod_maestro = {
                name = "Maestro",
                text = {
                    "Every card in the {C:attention}winning hand",
                    "{C:attention}of a round{} gains a permanent",
                    "additional {X:mult,C:white} X#1# {} Mult"
                },
            },
            j_j8mod_memory_flow = {
                name = "Memory Overflow",
                text = {
                    "Played poker hands count as",
                    "the poker hand {C:attention}#1#{}",
                    "it in #2#,",
                    "switches after hand scores"
                }
            },
            j_j8mod_paparazzi = {
                name = "Paparazzi",
                text = {
                    "Earn {C:money}$#1#{} when a",
                    "{C:attention}#2# scores",
                    "{s:0.8}Enhancement changes each round"
                }
            },
            j_j8mod_xUTDR_playerfriend = {
                name = "PlayerFRIEND",
                text = {
                    "Every scored {C:attention}card{}",
                    "permanently loses {C:chips}#1#{} Chips",
                    "and gains {X:mult,C:white} X#2# {} Mult when scored",
                },
            },
            j_j8mod_xUTDR_gold_widow = {
                name = "Gold Widow",
                text = {
                    "Each scoring {C:attention}#1#{}",
                    "loses its Enhancement",
                    "but gains a {C:money}#2#{}",
                    "after hand is played",
                },
            },
            j_j8mod_xUTDR_mr_sunshine_and_abberant = {
                name = {
                    "Mr. Sunshine",
                    "and Abberant"
                },
                text = {
                    "{C:tarot}#1#{} always appears",
                    "in every {C:tarot}#2#{}"
                },
            },
            j_j8mod_xUTDR_goner_kid = {
                name = "Goner Kid",
                text = {
                    "{C:attention}Booster Packs{} additionally",
                    "contain a {C:spectral}#1#{} card"
                },
            },
            j_j8mod_xUTDR_tactical_dreemurr = {
                name = "Tactical Dreemurr",
                text = {
                    "If played hand is a single {C:attention}#1#,",
                    "destroy it and create a random {C:attention}Tag{}",
                },
            },
            j_j8mod_xellejokers_fizz_fizzle = {
                name = "Fizz Fizzle",
                text = {
                    "+{C:attention}#1#{} to all {C:attention}retriggers{}"
                },
            },
            j_j8mod_xellejokers_girlfriend = {
                name = "Girlfriend",
                text = {
                    "Scores the {C:attention}leftmost{}",
                    "and {C:attention}rightmost{} cards",
                    "{C:attention}held in hand{} alongside",
                    "scoring hand"
                },
            },
            j_j8mod_xellejokers_lazy_worm = {
                name = "Lazy Worm",
                text = {
                    "{C:inactive,s:0.8}\"Pft\"{s:1.0}",
                    "This Joker gains {X:mult,C:white} X#1# {} Mult",
                    "when a {C:rare}#3#{} or {C:legendary}#4#{}",
                    "Joker is obtained",
                    "{C:inactive}(Currently {X:mult,C:white} X#2# {C:inactive}{C:inactive} Mult)",
                },
            },
            j_j8mod_xellejokers_slimy_joker = {
                name = "Slimy Joker",
                text = {
                    "Each {C:attention}#3#{} has a",
                    "{C:green}#1# in #2#{} chance to turn",
                    "either adjacent card",
                    "into a {C:attention}#3#{}"
                },
            },
            j_j8mod_xellejokers_audience_participation = {
                name = "Audience Participation",
                text = {
                    "Create a random {C:attention}consumable{}",
                    "after scoring if {C:attention}#2#{} or more",
                    "{C:attention}#1#s{} are held in hand"
                },
            },
            j_j8mod_xortalab_surface_joker = {
                name = "Surface Joker",
                text = {
                    "{C:green}#1# in #2#{} chance for",
                    "each played {C:attention}#3#{}",
                    "to become a {C:attention}#4#{}",
                },
            },
            j_j8mod_xortalab_keepsake = {
                name = "Keepsake",
                text = {
                    "After {C:attention}#2# Antes{},",
                    "sell this card to create a",
                    "{C:ortalab_mythos}#3#{} card and {C:ortalab_mythos}#4#{} card",
                    "{C:inactive}(Currently {C:attention}#1#{C:inactive}/#2#)",
                    "{C:inactive}(Must have room)",
                },
            },
            j_j8mod_xortalab_self_insert = {
                name = "Self-Insert",
                text = {
                    "Creates a random {C:attention}Tag{} on hands",
                    "containing only {C:attention}#1#s{} and {C:attention}#2#s{}"
                },
            },
            j_j8mod_xortalab_receipt_printer = {
                name = "Receipt Printer",
                text = {
                    "Sell this card to",
                    "enhance all cards in hand",
                    "into a {C:attention}#1#{}, {C:attention}#2#{},",
                    "or {C:attention}#3#{} at random"
                },
            },
            j_j8mod_xortalab_boogie_joker = {
                name = "Boogie Joker",
                text = {
                    "Each played {C:attention}#1#{}",
                    "converts the card on",
                    "its {C:attention}left{} into itself",
                    "after scoring"
                },
            },
        },
        Spectral = {
			c_j8mod_vestige = {
				name = "Vestige",
				text = {
                    "Lose {C:money}$#1#{} and",
                    "creates the last",
                    "consumed {C:attention}Tag{}",
				}
			},
            c_j8mod_vestige_utdr = {
				name = "Grand Hammer",
				text = {
                    "Lose {C:money}$#1#{} and",
                    "creates the last",
                    "consumed {C:attention}Tag{}",
				}
			},
            c_j8mod_vestige_utdr_blackshard = {
				name = "Grand Hammer",
				text = {
                    "Creates the last",
                    "consumed {C:attention}Tag{}",
				}
			},
            c_j8mod_gravity = {
				name = "Gravity",
				text = {
                    "Upgrades level of a random",
                    "{C:attention}#1#{} by {C:attention}#2#{} levels,", -- "k_poker_hand"
                    "downgrades level of most played",
                    "{C:attention}#3#{} by {C:attention}#4#{} levels", -- "k_poker_hand"
                    "{C:inactive}(Currently {C:attention}#5#{C:inactive})" -- most recent poker hand
				}
			},
            c_j8mod_gravity_utdr = {
				name = "Coldwater",
				text = {
                    "Upgrades level of a random",
                    "{C:attention}#1#{} by {C:attention}#2#{} levels,", -- "k_poker_hand"
                    "downgrades level of most played",
                    "{C:attention}#3#{} by {C:attention}#4#{} levels", -- "k_poker_hand"
                    "{C:inactive}(Currently {C:attention}#5#{C:inactive})" -- most recent poker hand
				}
			},
            c_j8mod_gravity_utdr_blackshard = {
				name = "Coldwater",
				text = {
                    "Upgrades level of a random",
                    "{C:attention}#1#{} by {C:attention}#2#{} levels,", -- "k_poker_hand"
				}
			},
            c_j8mod_acolyte = {
				name = "Acolyte",
				text = {
                    "Decreases rank of",
                    "{C:attention}all{} cards in hand",
                    "and creates {C:attention}#1#{}",
                    "random Tags",
				}
			},
            c_j8mod_acolyte_utdr = {
				name = "Legend of LIGHT",
				text = {
                    "Decreases rank of",
                    "{C:attention}all{} cards in hand",
                    "and creates {C:attention}#1#{}",
                    "random Tags",
				}
			},
            c_j8mod_acolyte_utdr_blackshard = {
				name = "Legend of LIGHT",
				text = {
                    "Creates {C:attention}#1#{}",
                    "random Tags",
				}
			},
            c_j8mod_feeblemind = {
				name = "Feeblemind",
				text = {
                    "Randomizes the {C:attention}rank{} of",
                    "{C:attention}all{} cards in hand and",
                    "creates a {C:attention}#1#{}"
				}
			},
            c_j8mod_feeblemind_utdr = {
				name = "Legend of DREAMS",
				text = {
                    "Randomizes the {C:attention}rank{} of",
                    "{C:attention}all{} cards in hand and",
                    "creates a {C:attention}#1#{}"
				}
			},
            c_j8mod_feeblemind_utdr_blackshard = {
				name = "Legend of DREAMS",
				text = {
                    "Creates a {C:attention}#1#{}"
				}
			},
            c_j8mod_youkai = {
				name = "Youkai",
				text = {
                    "Randomizes the {C:attention}suit{} of",
                    "{C:attention}all{} cards in hand and",
                    "creates a {C:attention}#1#{}"
				}
			},
            c_j8mod_youkai_utdr = {
				name = "Legend of HOPE",
				text = {
                    "Randomizes the {C:attention}suit{} of",
                    "{C:attention}all{} cards in hand and",
                    "creates a {C:attention}#1#{}"
                }
			},
            c_j8mod_youkai_utdr_blackshard = {
				name = "Legend of HOPE",
				text = {
                    "Creates a {C:attention}#1#{}"
				}
			},
            c_j8mod_therian = {
				name = "Therian",
				text = {
                    "Destroys all {C:attention}face cards{}",
                    "held in hand and",
                    "creates a {C:attention}#1#{}"
				}
			},
            c_j8mod_therian_utdr = {
				name = "Legend of DARK",
				text = {
                    "Destroys all {C:attention}face cards{}",
                    "held in hand and",
                    "creates a {C:attention}#1#{}"
				}
			},
            c_j8mod_therian_utdr_blackshard = {
				name = "Legend of DARK",
				text = {
                    "Creates a {C:attention}#1#{}"
				}
			},
            c_j8mod_metamorphosis = {
				name = "Metamorphosis",
				text = {
                    "Creates a {C:dark_edition}#1#{},",
                    "{C:dark_edition}#2#{}, and {C:dark_edition}#3#{},",
                    "turns the next non-Boss Blind",
                    "into a Boss Blind"
				}
			},
            c_j8mod_metamorphosis_utdr = {
				name = "Angel's Heaven",
				text = {
                    "Creates a {C:dark_edition}#1#{},",
                    "{C:dark_edition}#2#{}, and {C:dark_edition}#3#{},",
                    "turns the next non-Boss Blind",
                    "into a Boss Blind"
				}
			},
            c_j8mod_metamorphosis_utdr_blackshard = {
				name = "Angel's Heaven",
				text = {
                    "Creates a {C:dark_edition}#1#{},",
                    "{C:dark_edition}#2#{}, and {C:dark_edition}#3#{}",
				}
			},
            c_j8mod_construct = {
				name = "Construct",
				text = {
                    "{C:attention}Doubles{} score requirement",
                    "of next Blind and",
                    "creates an {V:1}#1#{} #2#", -- {rarity} Joker
                    "with a random {C:dark_edition}Edition", -- edition
                    "{C:inactive}(Must have room)"
				}
			},
            c_j8mod_construct_utdr = {
				name = "Gallery",
				text = {
                    "{C:attention}Doubles{} score requirement",
                    "of next Blind and",
                    "creates an {V:1}#1#{} #2#", -- {rarity} Joker
                    "with a random {C:dark_edition}Edition", -- edition
                    "{C:inactive}(Must have room)"
				}
			},
            c_j8mod_construct_utdr_blackshard = {
				name = "Gallery",
				text = {
                    "Creates an {V:1}#1#{} #2#", -- {rarity} Joker
                    "with a random {C:dark_edition}Edition", -- edition
                    "{C:inactive}(Must have room)"
				}
			},
            c_j8mod_synthesis = {
				name = "Synthesis",
				text = {
                    "{C:green}#1# in #2#{} chance to",
                    "redeem a random {C:attention}#3#" -- Voucher
				}
			},
            c_j8mod_synthesis_utdr = {
				name = "Roots",
				text = {
                    "{C:green}#1# in #2#{} chance to",
                    "redeem a random {C:attention}#3#" -- Voucher
				}
			},
            c_j8mod_synthesis_utdr_blackshard = {
				name = "Roots",
				text = {
                    "Redeems a random {C:attention}#3#" -- Voucher
				}
			},
            c_j8mod_euphoria = {
				name = "Euphoria",
				text = {
                    "Add a {C:j8mod_latex}#1#{}",
                    "to {C:attention}#2#{} selected",
                    "card in your hand",
				}
			},
            c_j8mod_euphoria_utdr = {
				name = "Fountain of Darkness",
				text = {
                    "Add a {C:j8mod_latex}#1#{}",
                    "to {C:attention}#2#{} selected",
                    "card in your hand",
				}
			},
            c_j8mod_euphoria_utdr_blackshard = {
				name = "Fountain of Darkness",
				text = {
                    "Add a {C:j8mod_latex}#1#{}",
                    "to {C:attention}#2#{} selected",
                    "card in your hand",
				}
			},
            c_j8mod_silence = {
				name = "Silence",
				text = {
                    "Add a {C:j8mod_vacuum}#1#{}",
                    "to {C:attention}#2#{} selected",
                    "card in your hand",
				}
			},
            c_j8mod_silence_utdr = {
				name = "Endless Night",
				text = {
                    "Add a {C:j8mod_vacuum}#1#{}",
                    "to {C:attention}#2#{} selected",
                    "card in your hand",
				}
			},
            c_j8mod_silence_utdr_blackshard = {
				name = "Endless Night",
				text = {
                    "Add a {C:j8mod_vacuum}#1#{}",
                    "to {C:attention}#2#{} selected",
                    "card in your hand",
				}
			},
		},
        Voucher = {
            v_j8mod_bike_voucher = {
                name = "Bike Voucher",
                text = {
                    "Defeating a {C:attention}Boss Blind{}",
                    "rewards this {C:attention}#1#'s{}",
                    "unclaimed {C:attention}#2#{}"
                }
            },
            v_j8mod_eon_ticket = {
                name = "Eon Ticket",
                text = {
                    "{C:attention}Doubles{} the number",
                    "of {C:attention}#1#{} per Blind"
                }
            },
            v_j8mod_eye_contacts = {
                name = "Eye Contacts",
                text = {
                    "Increases payout of {C:attention}#1#{}",
                    "and {C:attention}#2#{} by {C:money}$#3#{}"
                }
            },
            v_j8mod_golden_eye = {
                name = "Golden Eye",
                text = {
                    "Increases payout of all",
                    "Blinds by {C:money}$#1#{}"
                }
            },
            v_j8mod_expansion_pack = {
                name = "Expansion Pack",
                text = {
                    "{C:attention}+#1#{} extra cards in Booster Packs"
                }
            },
            v_j8mod_stop_n_swap = {
                name = "Stop n' Swap",
                text = {
                    "{C:attention}+#1#{} Booster Packs in shop",
                }
            },
            v_j8mod_meal_ticket = {
                name = "Meal Ticket",
                text = {
                    "Each initial shop contains",
                    "an additional food {C:attention}#1#"
                }
            },
            v_j8mod_lottery_ticket = {
                name = "Lottery Ticket",
                text = {
                    "Each initial shop contains",
                    "an additional {C:attention}free{} copy",
                    "of {V:1}#1#{}"
                }
            },
        },
        Other = {
            j8mod_latex_seal = {
                name = "Latex Seal",
                text = {
                    "{X:mult,C:white} X#3# {} Mult after cards score",
                    "{C:green}#1# in #2#{} chance to create",
                    "a {C:dark_edition}#4#{} after scoring",
                    "if card was in scoring hand"
                },
            },
            j8mod_vacuum_seal = {
                name = "Vacuum Seal",
                text = {
                    "Levels up played {C:attention}#3#{} by",
                    "{C:chips}+#1#{} Chips and {C:mult}+#2#{} Mult if",
                    "card was in scoring hand"
                },
            },
            r_j_j8mod_prophecy = {
                name = "Reference",    -- This is the same across all reference tooltips
                text = { "Deltarune" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_monty_hall = {
                name = "Reference",
                text = { "Let's Make a Deal!" }
            },
            r_j_j8mod_promo_card = {
                name = "Reference",
                text = { "Pokémon Trading", "Card Game" }
            },
            r_j_j8mod_assimilation_joker = {
                name = "Reference",
                text = { "Changed" }
            },
            r_j_j8mod_search_history = {
                name = "Reference",
                text = { "Rule 34" }
            },
            r_j_j8mod_monster_card = {
                name = "Reference",
                text = { "The Binding of", "Isaac: Four Souls" }
            },
            r_j_j8mod_crayon_box = {
                name = "Reference",
                text = { "Crayola" }
            },
            r_j_j8mod_thrift_shop = {
                name = "Reference",
                text = { "Macklemore and", "Ryan Lewis" }
            },
            r_j_j8mod_hypnotic_joker = {
                name = "Reference",
                text = { "Disney's The", "Jungle Book" }
            },
            r_j_j8mod_funnybones = {
                name = "Reference",
                text = { "Undertale" }
            },
            r_j_j8mod_rap_battle = {
                name = "Reference",
                text = { "Friday Night", "Funkin'" }
            },
            r_j_j8mod_hating_simulator = {
                name = "Reference",
                text = { "Friday Night", "Funkin'" }
            },
            r_j_j8mod_weather_together = {
                name = "Reference",    -- This is the same across all reference tooltips
                text = { "Deltarune" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_color_cafe = {
                name = "Reference",    -- This is the same across all reference tooltips
                text = { "Deltarune" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_werewire = {
                name = "Reference",    -- This is the same across all reference tooltips
                text = { "Deltarune" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_spindown_dice = {
                name = "Reference",
                text = { "The Binding", "of Isaac" }
            },
            r_j_j8mod_d100 = {
                name = "Reference",
                text = { "The Binding", "of Isaac" }
            },
            r_j_j8mod_mizzmanaged = {
                name = "Reference",    -- This is the same across all reference tooltips
                text = { "Deltarune" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_strike_the_earth = {
                name = "Reference",        -- This is the same across all reference tooltips
                text = { "Shovel Knight" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_expansion_plans = {
                name = "Reference",          -- This is the same across all reference tooltips
                text = { "Animal Crossing" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_thunder_carnival = {
                name = "Reference",     -- This is the same across all reference tooltips
                text = { "Mega Man 8" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_magic_card = {
                name = "Reference",          -- This is the same across all reference tooltips
                text = { "Mega Man & Bass" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_super_fighting_robot = {
                name = "Reference",   -- This is the same across all reference tooltips
                text = { "Mega Man" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_puzzle_swap = {
                name = "Reference",                  -- This is the same across all reference tooltips
                text = { "StreetPass", "Mii Plaza" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_the_world_revolving = {
                name = "Reference",    -- This is the same across all reference tooltips
                text = { "Deltarune" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_spider_bake_sale = {
                name = "Reference",
                text = { "Undertale" }
            },
            r_j_j8mod_dreambreaker = {
                name = "Reference",
                text = { "Pseudoregalia" }
            },
            r_j_j8mod_marx_soul = {
                name = "Reference",
                text = { "Kirby Super", "Star Ultra" }
            },
            r_j_j8mod_program_advance = {
                name = "Reference",
                text = { "Mega Man", "Battle Network" }
            },
            r_j_j8mod_colony_tile = {
                name = "Reference",
                text = { "Magic Maze", "on Mars" }
            },
            r_j_j8mod_community_resource = {
                name = "Reference",
                text = { "SMODS Wiki" }
            },
            r_j_j8mod_xUTDR_playerfriend = {
                name = "Reference",    -- This is the same across all reference tooltips
                text = { "Deltarune" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_xUTDR_gold_widow = {
                name = "Reference",    -- This is the same across all reference tooltips
                text = { "Deltarune" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_xUTDR_mr_sunshine_and_abberant = {
                name = "Reference",                               -- This is the same across all reference tooltips
                text = { "Undertale 10th", "Anniversary Stream" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_xUTDR_goner_kid = {
                name = "Reference",    -- This is the same across all reference tooltips
                text = { "Undertale" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_xUTDR_tactical_dreemurr = {
                name = "Reference",    -- This is the same across all reference tooltips
                text = { "Undertale" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_xellejokers_fizz_fizzle = {
                name = "Reference",    -- This is the same across all reference tooltips
                text = { "Deltarune" } -- Sub out "Deltarune" for whatever media your Joker is a reference to
            },
            r_j_j8mod_xellejokers_girlfriend = {
                name = "Reference",
                text = { "Friday Night", "Funkin'" }
            },
            r_j_j8mod_xellejokers_lazy_worm = {
                name = "Reference",
                text = { "The Binding", "of Isaac", "(and LazyMattman)" }
            },
            r_j_j8mod_xellejokers_audience_participation = {
                name = "Reference",
                text = { "Paper Mario: The", "Thousand Year Door" }
            },
            r_j_j8mod_xortalab_boogie_joker = {
                name = "Reference",
                text = { "The Boogies" }
            },
            credits_j8 = {
                name = "Artist",
                text = {
                    "J8-Bit",
                    "{s:0.75,C:inactive}j8-bit.bsky.social{}"
                }
            },
            credits_fizlok = {
                name = "Artist",
                text = {
                    "Fizlok",
                    "{s:0.75,C:inactive}fizlok.bsky.social{}"
                }
            },
            credits_catachrome = {
                name = "Artist",
                text = {
                    "CataChrome",
                    "{s:0.75,C:inactive}catachrome.bsky.social{}"
                }
            },
            credits_czarkhasm = {
                name = "Artist",
                text = {
                    "czarkhasm"
                }
            },
            credits_gimmick = {
                name = "Artist",
                text = {
                    "Vibri",
                    "{s:0.75,C:inactive}gimmick.bsky.social{}"
                }
            },
            credits_thatartisan = {
                name = "Artist",
                text = {
                    "ThatArtisan",
                    "{s:0.75,C:inactive}thatartisan.bsky.social{}"
                }
            },
            credits_sharb = {
                name = "Artist",
                text = {
                    "Sharb",
                    "{s:0.75,C:inactive}firengames.com{}"
                }
            },
            credits_vjb = {
                name = "Artist",
                text = {
                    "Veejaybees",
                    "{s:0.75,C:inactive}veejaybees.bsky.social{}"
                }
            },
            credits_overgrownrobot = {
                name = "Artist",
                text = {
                    "overgrown.robot",
                    "{s:0.75,C:inactive}overgrownrobot.dev{}"
                }
            },
            credits_neognw = {
                name = "Artist",
                text = {
                    "NeoGnW",
                    "{s:0.75,C:inactive}neognw.bsky.social{}"
                }
            },
            credits_glasus = {
                name = "Artist",
                text = {
                    "Glasus",
                    "{s:0.75,C:inactive}greendogsandham.bsky.social{}"
                }
            },
            credits_mario_santos = {
                name = "Artist",
                text = {
                    "Mário Santos",
                    "{s:0.75,C:inactive}mariosantos.bsky.social{}"
                }
            },
            credits_anubis_jr = {
                name = "Artist",
                text = {
                    "Anubis Jr.",
                    "{s:0.75,C:inactive}anubis-jr.bsky.social{}"
                }
            },
            credits_igjh = {
                name = "Artist",
                text = {
                    "IGJH",
                    "{s:0.75,C:inactive}igjhspritin.bsky.social{}"
                }
            },
            credits_suplex = {
                name = "Artist",
                text = {
                    "Grizzly Suplex",
                    "{s:0.75,C:inactive}maximumcooldude.bsky.social{}"
                }
            },
            credits_submarine_screw = {
                name = "Artist",
                text = {
                    "Submarine Screw",
                    "{s:0.75,C:inactive}submarinescrew.bsky.social{}"
                }
            },
            credits_mattman = {
                name = "Screams",
                text = {
                    "Lazy Mattman",
                    "{s:0.75,X:red,C:white}@lazymattman{}"
                }
            },
            credits_placeholder = {
                name = "Artist",
                text = {
                    "Placeholder"
                }
            },
            oc_credits_j8 = {
                name = "OC Credits",
                text = {
                    "J8-Bit",
                    "{s:0.75,C:inactive}j8-bit.bsky.social{}"
                }
            },
            oc_credits_thatartisan = {
                name = "OC Credits",
                text = {
                    "ThatArtisan",
                    "{s:0.75,C:inactive}thatartisan.bsky.social{}"
                }
            },
            oc_credits_sift = {
                name = "OC Credits",
                text = {
                    "Sift",
                    "{s:0.75,C:inactive}siftmicro.bsky.social{}"
                }
            },
            oc_credits_thisisbennyk = {
                name = "OC Credits",
                text = {
                    "ThisIsBennyK",
                    "{s:0.75,C:inactive}thisisbennyk.com{}"
                }
            },
            oc_credits_elle = {
                name = "OC Credits",
                text = {
                    "ellestuff",
                    "{s:0.75,C:inactive}ellestuff.dev{}"
                }
            },
            oc_credits_ozoneserpent = {
                name = "OC Credits",
                text = {
                    "ozoneserpent",
                    "{s:0.75,C:inactive}ozoneserpent.bsky.social{}"
                }
            },
            oc_credits_jess = {
                name = "OC Credits",
                text = {
                    "Jess",
                    "{s:0.75,C:inactive}soup587.bsky.social{}"
                }
            },
            oc_credits_submarine_screw = {
                name = "Character Design Credits",
                text = {
                    "Submarine Screw",
                    "{s:0.75,C:inactive}submarinescrew.bsky.social{}"
                }
            },
            oc_pronouns_hehim = {
                name = "OC Pronouns",
                text = {
                    "he/him"
                }
            },
            oc_pronouns_sheher = {
                name = "OC Pronouns",
                text = {
                    "she/her"
                }
            },
            oc_pronouns_theythem = {
                name = "OC Pronouns",
                text = {
                    "they/them"
                }
            },
            requested_by_viomarks = {
                name = "Requested by",
                text = {
                    "Viomarks",
                    "{s:0.75,C:inactive}viomarks.bsky.social{}"
                }
            },
        }
    },
    misc = {
        labels = {
            j8mod_latex_seal = "Latex Seal",
            j8mod_vacuum_seal = "Vacuum Seal",
        },
        dictionary = {
            k_seal = "Seal",
            j8mod_no_deltarune_spoilers = "No Deltarune Spoilers",
            j8mod_no_deltarune_spoilers_desc = {
                "Replaces references to Deltarune Chapters 3-4",
                "with other things. Enable this if you haven't",
                "played past Chapter 2 and don't want to be spoiled.",
                "Does not affect references to Undertale,",
                "Deltarune Chapters 1-2, or any cross-mod Jokers."
            },
            j8mod_furry_mode = "Original Art Direction",
            j8mod_furry_mode_desc = {
                "Some Jokers will have alternate artwork",
                "when enabled which aligns with the original",
                "art direction for said Jokers. Though none",
                "of the artwork contains nudity or any NSFW",
                "material, some players may not be comfortable",
                "with the contents of said Jokers. Not required",
                "but highly recommended to disable for streamers.",
                "Does not affect cross-mod Jokers."
            },
            j8mod_enable_crossmod_jokers = "Cross-Mod Jokers",
            j8mod_enable_crossmod_jokers_desc = {
                "Some Jokers only appear when other",
                "mods are installed. Does not require",
                "all compatible mods to be installed",
                "at the same time, and will only add the Jokers",
                "related to each mod. Requires restart for the",
                "new Jokers to appear/disappear properly."
            },
            j8mod_new_spectrals = "New Spectral Cards",
            j8mod_new_spectrals_desc = {
                "Adds Spectral Cards unique to the mod.",
                "Does not affect the Spectral Cards",
                "which adds the mod's new Seals,",
                "as those are added separately."
            },
            j8mod_new_seals = "New Seals",
            j8mod_new_seals_desc = {
                "Adds new Seals unique to the mod",
                "alongside their associated Spectral Cards.",
            },
            j8mod_new_tags = "New Tags",
            j8mod_new_tags_desc = {
                "Adds new Tags",
                "unique to the mod."
            },
            j8mod_new_vouchers = "New Vouchers",
            j8mod_new_vouchers_desc = {
                "Adds new Vouchers",
                "unique to the mod."
            },
            j8mod_new_blinds = "New Blinds",
            j8mod_new_blinds_desc = {
                "Adds new Blinds",
                "unique to the mod."
            },
            j8mod_monty_hall_open = "Open Door!",
            j8mod_sandwiched_ex = "Sandwiched!",
            j8mod_tagged_ex = "Tagged!",
            j8mod_flushed_ex = "Flushed!",
            j8mod_ranked_ex = "Ranked!",
            j8mod_nice_ex = "Nice!",
            j8mod_pennies_ex = "Pennies!",
            j8mod_loot_ex = "Loot!",
            j8mod_treasure_ex = "Treasure!",
            j8mod_swapped_ex = "Swapped!",
            j8mod_enhanced_ex = "Enhanced!",
            j8mod_chaos_ex = "CHAOS!",
            j8mod_shuffled_ex = "Shuffled!",
            j8mod_muffet_laugh = "Ahuhuhu~",
            j8mod_reduced_ex = "Reduced!",
            j8mod_temmie_text = "ho1!",
            j8mod_free_ex = "Free!",
            j8mod_yeah_ex = "Yeah!",
            j8mod_inactive = "inactive",
            j8mod_program_advance = "Program Advance!",
            j8mod_reroll_ex = "Reroll!",
            j8mod_activate_yuri = "ACTIVATE YURI",
            j8mod_yuri = "Yuri!",
            j8mod_activate_friend = "???",
            j8mod_friend = "!!!",
            j8mod_girlfriend = "That's how you do it!",
            j8mod_card_ex = "Card!",
            j8mod_discover_all = "Discover All Jokers",
            j8mod_undiscover_all = "Undiscover All Jokers",
            j8mod_skip_tag = "Skip Tag",
            j8mod_skip_tag_plural = "Skip Tags",
            j8mod_skip_reward = "Skip Reward",
            j8mod_funnybones_extra = {
                _rank = {
                    _nosuit = "{V:1}(Next card in deck: {V:2}#2#{V:1} of {V:3}no suit{V:1}){}",
                    _anysuit = "{V:1}(Next card in deck: {V:2}#2#{V:1} of {V:3}any suit{V:1}){}",
                    _suit = "{V:1}(Next card in deck: {V:2}#2#{V:1} of {V:3}#3#{V:1}){}",
                },
                _norank = {
                    _nosuit = "{V:1}(Next card in deck: {V:3}#4#{V:1}){}",
                    _anysuit = "{V:1}(Next card in deck: {V:2}rankless{V:1} {V:3}wild card{V:1}){}",
                    _suit = "{V:1}(Next card in deck: {V:2}rankless{V:1} {V:3}#3#{V:1}){}",
                },
                _fallback = {
                    _blank = "{V:1}(Next card in deck: {V:2}rankless{V:1} and {V:3}suitless{V:1})",
                    _blind = "{V:1}(Will display the {V:2}next card{V:1} in the {V:3}deck{V:1})"
                },
            },
        }
    },
}
