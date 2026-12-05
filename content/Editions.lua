SMODS.Shader {
    key = 'monochrome',
    path = 'monochrome.fs'
}

SMODS.Edition {
    key = 'ed_monochrom',
    shader = 'monochrome',
    config = {
        extra = {
            Xchips0 = 1.5,
            numerator_0 = 1,
            odds_0 = 2,
            Xmult0 = 1.5,
            numerator_1 = 1,
            odds_1 = 4,
            dollars0 = 10,
            numerator_2 = 1,
            odds_2 = 6
        }
    },
    in_shop = false,
    weight = 1,
    extra_cost = 5,
    apply_to_float = true,
    badge_colour = HEX('FF0000'),
    sound = {
        sound = 'paper1',
        per = 1.2,
        vol = 0.4
    },
    loc_txt = {
        ['name'] = 'Monochrome',
        ['label'] = 'Monochrome',
        ['text'] = {
            [1] = 'when {C:attention}triggered{} it can:',
            [2] = '{C:green}1 in 2{} to give {X:chips,C:white}X1,5{} Chips',
            [3] = '{C:green}1 in 4{} to give {X:mult,C:white}X1,5{} Mult',
            [4] = '{C:green}1 in 6{} to give {C:money}$10{} Dollars'
        }
    },
    unlocked = true,
    discovered = true,
    loc_vars = function(self, info_queue, card)
        local new_numerator0, new_denominator0 = SMODS.get_probability_vars(card, self.config.extra.numerator_0, self.config.extra.odds_0, 'e_JKS_ed_monochrom')
        local new_numerator1, new_denominator1 = SMODS.get_probability_vars(card, self.config.extra.numerator_1, self.config.extra.odds_1, 'e_JKS_ed_monochrom')
        local new_numerator2, new_denominator2 = SMODS.get_probability_vars(card, self.config.extra.numerator_2, self.config.extra.odds_2, 'e_JKS_ed_monochrom')
        return {
            vars = {
                self.config.extra.Xchips0,
                self.config.extra.Xmult0,
                self.config.extra.dollars0,
                new_numerator0,
                new_denominator0,
                new_numerator1,
                new_denominator1,
                new_numerator2,
                new_denominator2
            }
        }
    end,
    get_weight = function(self)
        return G.GAME.edition_rate * self.weight
    end,
    calculate = function(self, card, context)
        if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
            local result = {}
            if SMODS.pseudorandom_probability(card, 'group0', self.config.extra.numerator_0, self.config.extra.odds_0, 'e_JKS_ed_monochrom', false) then
                result.Xchips = self.config.extra.Xchips0
            end
            if SMODS.pseudorandom_probability(card, 'group1', self.config.extra.numerator_1, self.config.extra.odds_1, 'e_JKS_ed_monochrom', false) then
                result.Xmult = self.config.extra.Xmult0
            end
            if SMODS.pseudorandom_probability(card, 'group2', self.config.extra.numerator_2, self.config.extra.odds_2, 'e_JKS_ed_monochrom', false) then
                result.dollars = self.config.extra.dollars0
                result.colour = G.C.MONEY
            end
            if next(result) then
                return result
            end
        end
    end
}
