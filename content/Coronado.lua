SMODS.ConsumableType {
    key = 'crw_crowned',
    primary_colour = HEX('ffd000'),
    secondary_colour = HEX('ff7300'),
    collection_rows = {
        4,
        4
    },
    shop_rate = 0,
    loc_txt = {
        name = 'Crowned',
        collection = 'Crowned cards'
    },
    cards = {}
}

SMODS.Atlas {
	key = "CRW_atlas",
	path = "CRW_crowned.png",
	px = 71,
	py = 95
}
if JKS.config.enable_wipntest_things then 
--sip, si hace algo, fuiste al codigo para ver si de verdad no hace nada?
SMODS.Consumable {
    key = 'nothing',
    set = 'crw_crowned',
    pos = {
        x = 0,
        y = 1
    },
    config = {
        extra = {
            numerator_0 = 1,
            odds_0 = 100
        }
    },
    loc_txt = {
        ['name'] = 'Nothing',
        ['text'] = {
            [1] = '{C:white}1 in 100 to give{}',
            [2] = '{C:white}+1 Joker slot{}'
        }
    },
    cost = 0,
    unlocked = true,
    discovered = true,
    atlas = 'CRW_atlas',
    loc_vars = function(self, info_queue, card)
        local new_numerator0, new_denominator0 =
            SMODS.get_probability_vars(
                card,
                self.config.extra.numerator_0,
                self.config.extra.odds_0,
                'c_JKS_nothing'
            )
        return {
            vars = {
                new_numerator0,
                new_denominator0
            }
        }
    end,
    use = function(self, card, area, copier)
        if SMODS.pseudorandom_probability(
            card,
            'group0',
            card.ability.extra.numerator_0,
            card.ability.extra.odds_0,
            'c_JKS_nothing',
            false
        ) then
            G.jokers.config.card_limit = G.jokers.config.card_limit + 1
            return {
                message = '+1 Joker Slot',
                colour = G.C.BLUE
            }
        end
    end,
    can_use = function(self, card)
        return true
    end
}
end
--NO!, simplemente NO y listo