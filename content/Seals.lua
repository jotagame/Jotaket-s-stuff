SMODS.Atlas {
	key = "SL_atlas",
	path = "SL_Seals.png",
	px = 71,
	py = 95
}

--"un error ah ocurrido perfectamente"
SMODS.Seal {
    key = 'error_seal',
    pos = {
        x = 1,
        y = 0
    },
    config = {
        extra = {
            e_mult0 = 2,
            numerator_0 = 1,
            odds_0 = 10
        }
    },
    badge_colour = HEX('00ffdd'),
    loc_txt = {
        ['name'] = 'ERROR SEAL',
        ['label'] = 'ERROR SEAL',
        ['text'] = {
            [1] = '{X:legendary,C:white}^2{} Mult,',
            [2] = '{C:green}1 in 10{} to {X:red,C:blue}crash{}',
            [3] = 'the game'
        }
    },
    atlas = 'SL_atlas',
    unlocked = true,
    discovered = true,
    loc_vars = function(self, info_queue, card)
        local new_numerator0, new_denominator0 = SMODS.get_probability_vars(card, self.config.extra.numerator_0, self.config.extra.odds_0, 's_JKS_error_seal')
        return {
            vars = {
                self.config.extra.e_mult0,
                new_numerator0,
                new_denominator0
            }
        }
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            do
                if SMODS.pseudorandom_probability(card, 'group0', card.ability.seal.extra.numerator_0, card.ability.seal.extra.odds_0, 's_JKS_error_seal', false) then
                    error("ERROR_SEAL_TYPE = NULL")
                end
                return {
                    e_mult = card.ability.seal.extra.e_mult0
                }
            end
        end
    end
}

--haha... ok no
SMODS.Seal {
    key = 'sl_selection',
    pos = {
        x = 2,
        y = 0
    },
    config = {
        extra = { card_draw0 = 2 }
    },
    badge_colour = HEX('FFFF00'),
    loc_txt = {
        ['name'] = 'selected seal',
        ['label'] = 'selected seal',
        ['text'] = {
            [1] = 'draw 2 cards',
            [2] = 'when {C:attention}scored{}',
            [3] = '{C:inactive}usefull whit retrigers or{}',
            [4] = '{C:inactive}more cards whit same seal{}'
        }
    },
    atlas = 'SL_atlas',
    unlocked = true,
    discovered = true,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.card_draw0
            }
        }
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            do
                SMODS.draw_cards(card.ability.seal.extra.card_draw0)
            end
        end
    end
}

--=+
SMODS.Seal {
    key = 'sl_proto',
    pos = {
        x = 0,
        y = 2
    },
    config = {
        extra = { Xmult0 = 1.2 }
    },
    badge_colour = HEX('FF0000'),
    loc_txt = {
        ['name'] = 'proto+',
        ['label'] = 'proto+',
        ['text'] = {
            [1] = 'gives {X:mult,C:white}X1.2{} Mult',
            [2] = 'when {C:attention}scored'
        }
    },
    atlas = 'SL_atlas',
    unlocked = true,
    discovered = true,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.Xmult0
            }
        }
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            local seal_data = (card and card.ability and card.ability.seal and card.ability.seal.extra) or self.config.extra or {}
            return {
                Xmult = seal_data.Xmult0
            }
        end
    end
}

--=+-=-
SMODS.Seal {
    key = 'electro',
    pos = {
        x = 1,
        y = 1
    },
    config = {
        extra = { Xchips0 = 1.5 }
    },
    badge_colour = HEX('0000FF'),
    loc_txt = {
        ['name'] = 'Electro-',
        ['label'] = 'Electro-',
        ['text'] = {
            [1] = 'gives {X:blue,C:white}X1,5{} Chips',
            [2] = 'when {C:attention}scored{}'
        }
    },
    atlas = 'SL_atlas',
    unlocked = true,
    discovered = true,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.Xchips0
            }
        }
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            local seal_data = (card and card.ability and card.ability.seal and card.ability.seal.extra) or self.config.extra or {}
            return {
                xchips = seal_data.Xchips0
            }
        end
    end
}

--faster Faster FASTER FASTER!!!
SMODS.Seal {
    key = 'faster',
    pos = {
        x = 2,
        y = 1
    },
    config = {
        extra = {
            mult_per_speed = 10
        }
    },
    badge_colour = HEX('FF9400'),
    loc_txt = {
        name = 'FASTER',
        label = 'FASTER',
        text = {
            'add {C:red}Mult{} based on the',
            '{C:diamonds}speed{} of the game:',
            '{X:mult,C:white}(+#1#)x(game speed){}'
        }
    },
    atlas = 'SL_atlas',
    unlocked = true,
    discovered = true,
    sound = {
        sound = 'ambientFire2',
        per = 1.2,
        vol = 0.4
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.mult_per_speed
            }
        }
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            local game_speed = G.SETTINGS.GAMESPEED or 1
            local mult = self.config.extra.mult_per_speed * game_speed

            return {
                mult = mult,
                colour = G.C.MULT
            }
        end
    end
}