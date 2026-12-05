SMODS.Atlas {
	key = "JK_atlas",
	path = "JK_Jokers.png",
	px = 71,
	py = 95
}


--simplemente queria ganar las primeras blinds para testear
if JKS.config.enable_wipntest_things then 
SMODS.Joker {
	key = 'JK_Test',
	loc_txt = {
		name = 'Testy',
		text = {
			"{C:mult}+#1# {}Mult why not?"
		}
	},
	config = { extra = { mult = 10000 } },
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.mult } }
	end,
	rarity = 1,
	atlas = "JK_atlas",
	pos = { x = 2, y = 3 },
	cost = 25,
	calculate = function(self, card, context)
		if context.joker_main then
			return {
				mult = card.ability.extra.mult,
			}
		end
	end
}
end
--este joker fue uno de los primeros, me salio a la primera
SMODS.Joker {
    key = "JK_JustKidding",
    loc_txt = {
        name = "Just Kidding!",
        text = {
            "{C:mult}+#1# {}Mult if you have a",
            "{C:attention}J{} and a {C:attention}K{}",
            "in your hand"
        }
    },
    config = { extra = { mult = 50 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,
    rarity = 1,
    atlas = "JK_atlas",
    pos = { x = 1, y = 0 },
    cost = 6,
    calculate = function(self, card, context)
        if context.joker_main then
            local hand_cards = context.full_hand or context.scoring_hand or {}
            local has_j = false
            local has_k = false

        for _, hand_card in ipairs(hand_cards) do
                local id = hand_card:get_id()
                if id == 11 then
                    has_j = true
                elseif id == 13 then
                    has_k = true
                end
            end

            if has_j and has_k then
                return {
                    mult_mod = card.ability.extra.mult,
                    message = "+50",
                    colour = G.C.MULT,
                }
            end
        end
    end
}

--me tomo un MUNDO hacer este joker, valio la pena :)
SMODS.Joker {
    key = "JK_Blaky",
    loc_txt = {
        name = "Blaky",
        text = {
            "{C:green}#1# in #2#{} chance",
            "to add {C:attention}ANY random thing{}",
            "to the {C:attention}shop{} when {C:green}reroll{}"
        }
    },
    config = { extra = { chance = 5 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { 1, card.ability.extra.chance } }
    end,
    rarity = 2,
    atlas = "JK_atlas",
    pos = { x = 1, y = 2 },
    cost = 8,
    calculate = function(self, card, context)
        if not context.blueprint and G.shop_jokers and (context.starting_shop or context.reroll_shop) then
            if pseudorandom("jk_blaky") < 1 / card.ability.extra.chance then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        local shop_area = G.shop_jokers
                        if not shop_area then return true end

                        local new_card = create_card_for_shop(shop_area)
                        if new_card then
                            shop_area:emplace(new_card)
                            new_card:juice_up()
                            new_card:start_materialize()
                        end

                        play_sound('timpani', 1, 0.4)
                        return true
                    end
                }))

                return {
                    message = 'new offer!',
                    colour = G.C.GREEN,
                    card = card
                }
            end
        end
    end
}

--"ya!, ponme en el BRRlatro" -SoyMrRuby 
SMODS.Joker {
    key = 'soymrruby',
    config = {
        extra = { expomult = 1.2 }
    },
    loc_txt = {
        ['name'] = 'SoyMrRuby',
        ['text'] = {
            [1] = 'when a {C:attention}flush{} is played,',
            [2] = 'for every {C:spades}Spades{} or {C:clubs}Clubs{}',
            [3] = 'held in hand',
            [4] = 'gives {X:legendary,C:white}^#1#{} Mult',
            [5] = '{C:inactive}[special guest!]{}'
        }
    },
    pos = {
        x = 3,
        y = 3
    },
    soul_pos = { 
        x = 4,
        y = 3 
    },
    cost = 4,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'JK_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.expomult
            }
        }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.hand and not context.end_of_round then
            if next(context.poker_hands['Flush']) and not (context.other_card:is_suit('Hearts') or context.other_card:is_suit('Diamonds')) then
                return {
                    e_mult = card.ability.extra.expomult
                }
            end
        end
    end
}

--jeje, obio me tenia que colocarme en el mod :)
SMODS.Joker {
	key = 'JK_Jotaket',
    config = { 
        extra = { repetitions = 5 } 
    },
	loc_txt = {
		name = 'Jotaket',
		text = {
			"Retrigger all",
			"played {C:attention}face{} cards",
            "{C:attention}5{} times",
            "{C:inactive}[I am the creator!]{}"
		}
	},
	rarity = 4,
	atlas = 'JK_atlas',
	pos = { x = 3, y = 1 },
    soul_pos = { x = 4, y = 1 },
	cost = 10,
	calculate = function(self, card, context)
		if context.cardarea == G.play and context.repetition and not context.repetition_only then
			if context.other_card:is_face() then
				return {
					repetitions = card.ability.extra.repetitions,
				}
			end
		end
	end
}

--"lost media found here"
SMODS.Joker {
    key = 'paperbin_dim',
    config = {
        extra = { addchip = 10 }
    },
    loc_txt = {
        ['name'] = '"Paper bin" Dimension',
        ['text'] = {
            [1] = '{C:red}descarted{} cards gain',
            [2] = '{C:attention}permamently{} {C:blue}+#1#{} Chips'
        }
    },
    pos = {
        x = 1,
        y = 3
    },
    cost = 4,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'JK_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.addchip
            }
        }
    end,
    calculate = function(self, card, context)
        if context.discard then
            do
                context.other_card.ability.perma_bonus = context.other_card.ability.perma_bonus or 0
                context.other_card.ability.perma_bonus = context.other_card.ability.perma_bonus + card.ability.extra.addchip
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.CHIPS
                }
            end
        end
    end
}

--joket?????? who is this dude?????
SMODS.Joker {
    key = 'joket',
    config = {
        extra = {
            numerator_0 = 1,
            odds_0 = 6,
            subdollar = 5
        }
    },
    loc_txt = {
        ['name'] = 'Joket?',
        ['text'] = {
            [1] = '{C:green}#2# in #3#{}  to spawn {C:legendary}Alterno{}',
            [2] = 'when sold, {C:red}otherwise{}',
            [3] = '{C:red}it will rob{} you {C:money}$#1#{}',
            [4] = '{C:inactive}if you already have it{}',
            [5] = '{C:inactive}it won´t generate another{}'
        }
    },
    pos = {
        x = 2,
        y = 2
    },
    cost = 6,
    rarity = 2,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'JK_atlas',
    loc_vars = function(self, info_queue, card)
        local new_numerator0, new_denominator0 = SMODS.get_probability_vars(card, self.config.extra.numerator_0, self.config.extra.odds_0, 'j_JKS_joket')
        return {
            vars = {
                self.config.extra.subdollar,
                new_numerator0,
                new_denominator0
            }
        }
    end,
    calculate = function(self, card, context)
        if context.selling_self and not context.blueprint then
            if not (function() for _, v in ipairs(G.jokers.cards or {}) do if v.config and v.config.center and v.config.center.key == 'j_JKS_alterno' then return true end end return false end)() then
                if SMODS.pseudorandom_probability(card, 'group0', card.ability.extra.numerator_0, card.ability.extra.odds_0, 'j_JKS_joket', false) then
                    local created_joker = false
                    if G.jokers and G.jokers.cards and G.jokers.config and #G.jokers.cards + (G.GAME.joker_buffer or 0) < G.jokers.config.card_limit then
                        created_joker = true
                        G.GAME.joker_buffer = (G.GAME.joker_buffer or 0) + 1
                    G.E_MANAGER:add_event(Event({
                    func = function()
                    local joker_card = SMODS.add_card({ set = 'Joker', key = 'j_JKS_alterno' })
                                G.GAME.joker_buffer = math.max(0, (G.GAME.joker_buffer or 1) - 1)
                    return true
                    end
                    }))
                    end
                    return {
                        message = created_joker and localize('k_plus_joker'),
                        colour = G.C.GREEN
                    }
                end
            end
        end
        if context.selling_card and context.main_eval and not context.blueprint then
            if not (function() for _, v in ipairs(G.jokers.cards or {}) do if v.config and v.config.center and v.config.center.key == 'j_JKS_alterno' then return true end end return false end)() then
                return {
                    dollars = -math.min(G.GAME.dollars, card.ability.extra.subdollar),
                    colour = G.C.MONEY
                }
            end
        end
    end
}

--ooohhh! i know this dude!
SMODS.Joker {
    key = 'alterno',
    config = {
        extra = { setprob = 1 }
    },
    loc_txt = {
        ['name'] = 'Alterno',
        ['text'] = {
            [1] = 'set {C:attention}ALL{} listed {C:green}probability{}',
            [2] = 'to {C:green}#1# in #1#{} if posible'
        }
    },
    pos = {
        x = 6,
        y = 1
    },
    cost = 6,
    rarity = 4,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = false,
    unlocked = true,
    discovered = true,
    atlas = 'JK_atlas',

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.setprob
            }
        }
    end,
    calculate = function(self, card, context)
        if context.mod_probability and not context.blueprint then
            do
                return {
                    numerator = card.ability.extra.setprob,
                    denominator = card.ability.extra.setprob,
                    colour = G.C.GREEN
                }
            end
        end
    end
}

--el lugar donde Death P.A.C.T sufrio su primera eliminacion, tambien de la serie
SMODS.Joker {
    key = 'pillar_valley',
    config = {
        extra = {
            handtyperand = 'High Card'
        }
    },
    loc_txt = {
        ['name'] = 'pillar valley',
        ['text'] = {
            [1] = 'add to deck a {C:attention}random card{}',
            [2] = 'with {C:attention}any modification{}',
            [3] = 'if played hand is a {C:attention}[#1#]{}',
            [4] = '{C:inactive}hand type changes every round{}'
        }
    },
    pos = {
        x = 5,
        y = 2
    },
    cost = 4,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'JK_atlas',
    set_ability = function(self, card, initial)
        if not G.GAME then return end
        if not G.GAME.current_round then return end
        G.GAME.current_round.handtyperand_hand = 'High Card'
    end,
    loc_vars = function(self, info_queue, card)
        local hand_type = 'High Card'
        if G.GAME
            and G.GAME.current_round
            and G.GAME.current_round.handtyperand_hand then
            hand_type = G.GAME.current_round.handtyperand_hand
        end
        return {
            vars = {
                localize(hand_type, 'poker_hands')
            }
        }
    end,
    calculate = function(self, card, context)
        if context.setting_blind and not context.blueprint then
            local handtyperand_hands = {}
            for handname, hand_data in pairs(G.GAME.hands) do
                if hand_data.visible then
                    handtyperand_hands[#handtyperand_hands + 1] = handname
                end
            end
            if #handtyperand_hands > 0 then
                G.GAME.current_round.handtyperand_hand =
                    pseudorandom_element(
                        handtyperand_hands,
                        pseudoseed(
                            'pillar_valley_hand'
                            .. G.GAME.round_resets.ante
                        )
                    )
            end
            return {
                message = localize(
                    G.GAME.current_round.handtyperand_hand,
                    'poker_hands'
                ),
                colour = G.C.FILTER
            }
        end
        if context.joker_main and not context.blueprint then
            local hand_type =
                G.GAME.current_round.handtyperand_hand
                or 'High Card'
            if context.scoring_name == hand_type then
                local new_card = SMODS.add_card({
                    set = 'Base',
                    no_edition = true,
                    key_append = 'pillar_valley_card'
                })
                if not new_card then
                    return nil
                end
                local modification_types = {
                    'enhancement',
                    'seal',
                    'edition'
                }
                local modification =
                    pseudorandom_element(
                        modification_types,
                        pseudoseed(
                            'pillar_valley_mod'
                            .. G.GAME.round_resets.ante
                        )
                    )
                if modification == 'enhancement' then
                    local enhancement =
                        SMODS.poll_enhancement({
                            key = 'pillar_valley_enhancement',
                            guaranteed = true
                        })
                    if enhancement
                        and G.P_CENTERS[enhancement] then
                        new_card:set_ability(
                            G.P_CENTERS[enhancement]
                        )
                    else
                        modification = 'seal'
                    end
                end
                if modification == 'seal' then
                    local seal =
                        SMODS.poll_seal({
                            key = 'pillar_valley_seal',
                            guaranteed = true
                        })
                    if seal and G.P_SEALS[seal] then
                        new_card:set_seal(
                            seal,
                            nil,
                            true
                        )
                    else
                        modification = 'edition'
                    end
                end
                if modification == 'edition' then
                    local edition =
                        SMODS.poll_edition({
                            key = 'pillar_valley_edition',
                            guaranteed = true,
                            no_negative = false
                        })
                    if edition
                        and G.P_CENTERS[edition] then
                        new_card:set_edition(
                            edition,
                            true,
                            true
                        )
                    end
                end
                return {
                    message = 'Added Card!',
                    colour = G.C.GREEN
                }
            end
        end
    end
}

--ya no estamos de broma, esto es cosa seria
SMODS.Joker {
    key = 'jk',
    config = {
        extra = {
            create_consumable_count0 = 1,
            numerator_0 = 1,
            odds_0 = 2
        }
    },
    loc_txt = {
        ['name'] = 'JK',
        ['text'] = {
            [1] = '{C:green}#2# in #3#{} to create #1#',
            [2] = '{C:dark_edition}negative{} {C:inactive}Tool{}',
            [3] = 'at the {C:attention}start of a blind{}',
            [4] = '{C:inactive}time to make a good run!{}'
        }
    },
    pos = {
        x = 5,
        y = 3
    },
    soul_pos = { x = 6, y = 3 },
    cost = 10,
    rarity = 4,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'JK_atlas',
    loc_vars = function(self, info_queue, card)
        local new_numerator0, new_denominator0 = SMODS.get_probability_vars(card, self.config.extra.numerator_0, self.config.extra.odds_0, 'j_JKS_jk')
        return {
            vars = {
                self.config.extra.create_consumable_count0,
                new_numerator0,
                new_denominator0
            }
        }
    end,
    calculate = function(self, card, context)
        if context.setting_blind and context.main_eval then
            do
                if SMODS.pseudorandom_probability(card, 'group0', card.ability.extra.numerator_0, card.ability.extra.odds_0, 'j_JKS_jk', false) then
                    SMODS.add_card({ area = G.consumeables, edition = 'e_negative', set = 'hr_tool' })
                    return {
                        message = "here you go",
                        colour = G.C.GREEN
                    }
                end
            end
        end
    end
}

--O C H O ! ! ! ! ! ! ! ! ! !
SMODS.Joker {
    key = 'eight',
    config = {
        extra = {
            var_multacc0 = 0.08,
            var_multacc1 = 1,
            multacc = 1
        }
    },
    loc_txt = {
        ['name'] = 'E I G H T',
        ['text'] = {
            [1] = 'for each {C:attention}8{} {C:attention}HELD{} in hand',
            [2] = 'sums {X:mult,C:white}X#1#{}, for each {C:attention}PLAYED{}',
            [3] = '{C:attention}8{} gives the {X:mult,C:white}Xmult{} acumulated,',
            [4] = 'reset when {C:red}boss blind{} is defeated',
            [5] = '{C:inactive}[you have {X:mult,C:white}X#3#{} {C:inactive}mult acumulated]{}'
        }
    },
    pos = {
        x = 2,
        y = 4
    },
    cost = 8,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'JK_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.var_multacc0, 
                card.ability.extra.var_multacc1, 
                card.ability.extra.multacc       
            }
        }
    end,
    calculate = function(self, card, context)
        if context.individual
            and context.cardarea == G.hand
            and not context.end_of_round
            and context.other_card:get_id() == 8 then
            return {
                func = function()
                    card.ability.extra.multacc =
                        card.ability.extra.multacc
                        + card.ability.extra.var_multacc0
                    return true
                end,
                colour = G.C.GREEN
            }
        end
        if context.individual
            and context.cardarea == G.play
            and context.other_card:get_id() == 8 then
            return {
                Xmult = card.ability.extra.multacc
            }
        end
        if context.end_of_round
            and context.main_eval
            and G.GAME.blind.boss then
            return {
                func = function()
                    card.ability.extra.multacc =
                        card.ability.extra.var_multacc1
                    return true
                end,
                colour = G.C.BLUE
            }
        end
    end
}