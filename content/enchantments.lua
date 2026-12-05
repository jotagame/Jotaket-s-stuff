SMODS.Atlas {
	key = "ENC_atlas",
	path = "ENC_Enchantments.png",
	px = 71,
	py = 95
}

--UNO-... ops, juego de cartas equivocado
SMODS.Enhancement {
    key = 'wilder',
    pos = {
        x = 0,
        y = 0
    },
    loc_txt = {
        ['name'] = 'WILDER',
        ['text'] = {
            [1] = 'when {C:red}discarted{},',
            [2] = 'can change into',
            [3] = 'any {C:attention}rank and suit{}'
        }
    },
    atlas = 'ENC_atlas',
    any_suit = true,
    replace_base_card = false,
    always_scores = true,
    unlocked = true,
    discovered = true,
    no_collection = false,
    weight = 5,
    calculate = function(self, card, context)
        if context.discard and context.other_card == card then
            do
                return {
                    func = function()
                        
                                assert(SMODS.change_base(context.other_card, pseudorandom_element(SMODS.Suits, 'edit_card_suit').key, pseudorandom_element(SMODS.Ranks, 'edit_card_rank').key))
                                    return true
                    end,
                    message = 'Card Modified!',
                    colour = G.C.BLUE
                }
            end
        end
    end
}

--enmarcado
SMODS.Enhancement {
    key = 'framed',
    pos = {
        x = 1,
        y = 0
    },
    config = {
        extra = {
            Xmult0 = 3
        }
    },
    loc_txt = {
        ['name'] = 'Framed',
        ['text'] = {
            [1] = '{X:red,C:white}X#1#{} Mult, after scoring,',
            [2] = '{C:hearts}remove{} the enchantment'
        }
    },
    atlas = 'ENC_atlas',
    any_suit = false,
    replace_base_card = false,
    no_rank = false,
    unlocked = true,
    discovered = true,
    weight = 1,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.Xmult0
            }
        }
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return {
                Xmult = card.ability.extra.Xmult0
            }
        end
        if context.after and context.cardarea == G.play then
            card:set_ability(G.P_CENTERS.c_base)
            return nil
        end
    end
}