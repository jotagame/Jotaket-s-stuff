SMODS.Atlas {
	key = "CC_atlas",
	path = "CC_Concursantes.png",
	px = 71,
	py = 95
}

--DETALLES SIN ARTE:
--pensando fuera de la caja
SMODS.Joker {
    key = 'abstracto',
    tags = {
        "contestant",
        "Detalles sin Arte"
    },
    config = {
        extra = { cardsdraw = 4 }
    },
    loc_txt = {
        ['name'] = 'Abstracto',
        ['text'] = {
            [1] = 'If scoring hand is',
            [2] = 'a {C:attention}High Card{}, draw {C:attention}#1#{} cards'
        }
    },
    pos = {
        x = 0,
        y = 0
    },
    soul_pos = {
        x = 0,
        y = 5
    },
    cost = 5,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.cardsdraw
            }
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            if context.scoring_name == 'High Card' then
                SMODS.draw_cards(card.ability.extra.cardsdraw)
                return {
                    message = "+"..tostring(card.ability.extra.cardsdraw)..' Cards Drawn',
                    colour = G.C.BLUE
                }
            end
        end
    end
}
--I've been framed! :sob:
SMODS.Joker {
    key = 'cuadro',
    tags = {
        "contestant",
        "Detalles sin Arte"
    },
    config = {
        extra = { discarded_card_count_value0 = 1 }
    },
    loc_txt = {
        ['name'] = 'Cuadro',
        ['text'] = {
            [1] = 'if a {C:red}discard{} is only',
            [2] = '{C:attention}one card{}, give the',
            [3] = '{C:attention}Framed{} {C:enhanced}Enhancement{} to it'
        }
    },
    pos = {
        x = 0,
        y = 0
    },
    soul_pos = {
        x = 0,
        y = 2
    },
    cost = 5,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.discarded_card_count_value0
            }
        }
    end,
    calculate = function(self, card, context)
        if context.discard then
            if #context.full_hand == card.ability.extra.discarded_card_count_value0 then
                return {
                    func = function()
                        
                                context.other_card:set_ability(G.P_CENTERS.m_JKS_framed)
                                    return true
                    end,
                    message = 'Card Modified!',
                    colour = G.C.BLUE
                }
            end
        end
    end
}
--un blueprint pero a los 2 lados

SMODS.Joker {
    key = 'cargador',
    tags = {
        "contestant",
        "Detalles sin Arte"
    },
    loc_txt = {
        ['name'] = 'Cargador',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 0,
        y = 0
    },
    soul_pos = {
        x = 0,
        y = 1
    },
    cost = 0,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}

--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'perla',
    tags = {
        "contestant",
        "Detalles sin Arte"
    },
    loc_txt = {
        ['name'] = 'Perla',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 0,
        y = 0
    },
    soul_pos = {
        x = 0,
        y = 3
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'papel_arrugado',
    tags = {
        "contestant",
        "Detalles sin Arte"
    },
    loc_txt = {
        ['name'] = 'Papel arrugado',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 0,
        y = 0
    },
    soul_pos = {
        x = 0,
        y = 4
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end


--TRABAJO EN PROGRESO (no literalmente):
--mazo, un buen amigo
SMODS.Joker {
    key = 'mazo',
    tags = {
        "contestant",
        "Trabajo en Progreso"
    },
    config = {
        extra = { xmult = 5 },
    },
    loc_txt = {
        ['name'] = 'Mazo',
        ['text'] = {
            [1] = 'playing cards whit the {C:dark_edition}glass enchantment',
            [2] = '{} gives {X:mult,C:white}X#1#{} Mult then {C:red}destroys{} it'
        }
    },
    pos = {
        x = 1,
        y = 0
    },
    soul_pos = {
        x = 1,
        y = 3
    },
    cost = 5,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    in_pool = function(self, args)
        return not (args.type == 'sho' or args.source == 'sho')
    end,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.xmult
            }
        }
    end,
    calculate = function(self, card, context)
        if context.destroy_card and context.destroy_card.should_destroy then
            return { remove = true }
        end
        if context.individual and context.cardarea == G.play then
            context.other_card.should_destroy = false
            if context.other_card.config.center.key == 'm_glass' then
                context.other_card.should_destroy = true
                context.other_card.glass_trigger = true
                context.other_card.should_destroy = true
                return {
                    Xmult = card.ability.extra.xmult,

                }
            end
        end
    end
}
--copia barata de rocky, lo se
SMODS.Joker {
    key = 'lego',
    tags = {
        "contestant",
        "Trabajo en Progreso"
    },
    loc_txt = {
        ['name'] =  'Lego',
        ['text'] = {
            [1] = 'give betwen',
            [2] = '{C:red}+1{} to {C:red}+100{} Mult',
            [3] = 'when hand is played'
        }
    },
    pos = {
        x = 1,
        y = 0
    },
    soul_pos = {
        x = 1,
        y = 5
    },
    cost = 4,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    calculate = function(self, card, context)
        if context.joker_main then
            do
                return {
                    mult = pseudorandom('RANGE:1|100', 1, 100)
                }
            end
        end
    end
}
--TRRRRRRRRRRRRRRRRRR!!!!!!
if JKS.config.enable_wipntest_things then 
SMODS.Joker {
    key = 'taladro',
    tags = {
        "contestant",
        "Trabajo en Progreso"
    },
    config = {
        extra = {
            xmult = 1
        }
    },
    loc_txt = {
        ['name'] = 'Talatro',
        ['text'] = {
            [1] = '{C:red}Destroy{} played cards that are {C:attention}unscored{},',
            [2] = '{C:red}destroyed{} cards accumulate {X:red,C:white}X0.2{} Mult',
            [3] = '{C:inactive}[you have {X:mult,C:white}X#1#{}{C:inactive} Mult]'
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.xmult
            }
        }
    end,
    pos = {
        x = 1,
        y = 0
    },
    soul_pos = {
        x = 1,
        y = 4
    },
    cost = 6,
    rarity = 3,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    calculate = function(self, card, context)
        if context.destroying_card
        and context.cardarea == 'unscored' then
            card.ability.extra.xmult =
                card.ability.extra.xmult + 0.2
            return {
                remove = true
            }
        end
        if context.joker_main then
            if card.ability.extra.xmult > 1 then
                return {
                    Xmult = card.ability.extra.xmult
                }
            end
        end
    end
}
end


--de aqui hasta el proximo concursante (electricidad) es SOLAMENTE el codigo de el cubo de GD, gracias claude, creo que no lo hubiera hecho solo sin el :sob:



-- Modos de Cubo de GD 
local GD_MODE_ORDER = { 'cube', 'robot', 'swing', 'wave', 'dual', 'ship', 'spider', 'ball', 'ufo' }
local GD_MODES = {
    cube   = { name = 'Cube',   soul = { x = 1, y = 1 }, text = { '{C:chips}+10{} Chips for every', 'card scored' } },
    robot  = { name = 'Robot',  soul = { x = 0, y = 6 }, text = { '{C:mult}+5{} Mult for every', 'card scored' } },
    swing  = { name = 'Swing',  soul = { x = 1, y = 6 }, text = { '{C:chips}+20{} Chips or {C:mult}+20{} Mult', '{C:inactive}(random each hand){}' } },
    wave   = { name = 'Wave',   soul = { x = 2, y = 6 }, text = { 'Can give or take {C:money}$5{}', 'at end of round' } },
    dual   = { name = 'Dual',   soul = { x = 3, y = 6 }, text = { '{C:attention}Halves{} the blind requirement', 'on your {C:attention}last hand{}' } },
    ship   = { name = 'Ship',   soul = { x = 4, y = 6 }, text = { '{C:chips}+2{} permanent Chips for', 'each card scored' } },
    spider = { name = 'Spider', soul = { x = 5, y = 6 }, text = { '{C:green}1 in 2{} chance to', '{C:attention}retrigger{} played cards' } },
    ball   = { name = 'Ball',   soul = { x = 6, y = 6 }, text = { '{X:mult,C:white}X1.5{} Mult or {X:chips,C:white}X1.5{} Chips', '{C:inactive}(random each hand){}' } },
    ufo    = { name = 'UFO',    soul = { x = 4, y = 5 }, text = { '{C:money}+$1{} for each', 'card scored' } },
}
local function gd_inject_loc()
    if not (G and G.localization and G.localization.descriptions) then return end
    local other = G.localization.descriptions.Other
    if not other then return end
    for key, m in pairs(GD_MODES) do
        local entry = { name = m.name, text = m.text }
        entry.name_parsed = { loc_parse_string(m.name) }
        entry.text_parsed = {}
        for _, line in ipairs(m.text) do
            entry.text_parsed[#entry.text_parsed + 1] = loc_parse_string(line)
        end
        other['gd_mode_' .. key] = entry
    end
end
gd_inject_loc()
local gd_init_localization_ref = init_localization
function init_localization()
    gd_init_localization_ref()
    gd_inject_loc()
end
SMODS.Joker {
    key = 'cubo_de_gd',
    tags = {
        "contestant",
        "Trabajo en Progreso"
    },
    config = {
        extra = {
            mode = 'cube'
        }
    },
    loc_txt = {
        ['name'] = 'Cubo de GD',
        ['text'] = {
            [1] = 'changes {C:attention}hability{} when a',
            [2] = '{C:attention}blind{} is selected',
            [3] = '{C:inactive}[current gamemode:{} {C:attention}#1#{}{C:inactive}]{}'
        }
    },
    pos = {
        x = 1,
        y = 0
    },
    soul_pos = {
        x = 1,
        y = 1
    },
    cost = 7,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    loc_vars = function(self, info_queue, card)
        local mode = (card.ability and card.ability.extra and card.ability.extra.mode) or 'cube'
        info_queue[#info_queue + 1] = { set = 'Other', key = 'gd_mode_' .. mode }
        return { vars = { GD_MODES[mode].name } }
    end,
    set_sprites = function(self, card, front)
        if card.ability and card.ability.extra and card.children.floating_sprite then
            card.children.floating_sprite:set_sprite_pos(GD_MODES[card.ability.extra.mode].soul)
        end
    end,
    load = function(self, card, card_table, other_card)
        if card.children.floating_sprite then
            card.children.floating_sprite:set_sprite_pos(GD_MODES[card.ability.extra.mode].soul)
        end
    end,
    calculate = function(self, card, context)
        local mode = card.ability.extra.mode
        if context.setting_blind and not context.blueprint then
            G.GAME.gd_dual_halved = nil 
            local candidates = {}
            for _, k in ipairs(GD_MODE_ORDER) do
                if k ~= mode then candidates[#candidates + 1] = k end
            end
            local new_mode = pseudorandom_element(candidates, pseudoseed('cubo_gd_mode'))
            card.ability.extra.mode = new_mode
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.2,
                func = function()
                    if card.children.floating_sprite then
                        card.children.floating_sprite:set_sprite_pos(GD_MODES[new_mode].soul)
                    end
                    card:juice_up(0.5, 0.5)
                    play_sound('card1')
                    return true
                end
            }))
            return { message = GD_MODES[new_mode].name }
        end
        if context.individual and context.cardarea == G.play then
            if mode == 'cube' then
                return { chips = 10 }
            elseif mode == 'robot' then
                return { mult = 5 }
            elseif mode == 'ufo' then
                return { dollars = 1 }
            elseif mode == 'ship' then
                local c = context.other_card
                c.ability.perma_bonus = (c.ability.perma_bonus or 0) + 2
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.CHIPS,
                    card = card
                }
            end
        end
        if context.repetition and context.cardarea == G.play and mode == 'spider' then
            if pseudorandom('cubo_spider') < G.GAME.probabilities.normal / 2 then
                return {
                    message = localize('k_again_ex'),
                    repetitions = 1,
                    card = card
                }
            end
        end
        if context.joker_main then
            if mode == 'swing' then
                if pseudorandom('cubo_swing') < 0.5 then
                    return { chips = 20 }
                else
                    return { mult = 20 }
                end
            elseif mode == 'ball' then
                if pseudorandom('cubo_ball') < 0.5 then
                    return { xmult = 1.5 }
                else
                    return { xchips = 1.5 }
                end
            end
        end
        if context.end_of_round and not context.individual and not context.repetition
            and not context.game_over and mode == 'wave' then
            if pseudorandom('cubo_wave') < 0.5 then
                return { dollars = 5 }
            else
                return { dollars = -5 }
            end
        end
        if context.before and mode == 'dual'
            and G.GAME.current_round.hands_left == 0 and not G.GAME.gd_dual_halved then
            G.GAME.gd_dual_halved = true
            local new_chips = G.GAME.blind.chips / 2
            if type(new_chips) == 'number' then new_chips = math.floor(new_chips) end
            G.GAME.blind.chips = new_chips
            G.GAME.blind.chip_text = number_format(new_chips)
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.2,
                func = function()
                    G.HUD_blind:recalculate()
                    G.GAME.blind:wiggle()
                    return true
                end
            }))
            return { message = 'Halved!' }
        end
    end
}



--ElEcTrIcItY AaAaAaAaAaAaAAaaaAAAAaaaAAaaA<a<a<a<a>aaadsxzxachgfdcahgfcsdhga
SMODS.Joker {
    key = 'electricidad',
    tags = {
        "contestant",
        "Trabajo en Progreso"
    },
    loc_txt = {
        ['name'] = 'Electricidad',
        ['text'] = {
            [1] = '{C:attention}Retriger{} the joker on',
            [2] = 'the right {C:attention}twice{} but the',
            [3] = 'joker on the left is {C:red}debufed{}',
            [4] = '{C:inactive}[the left joker is needed to work]{}'
        }
    },
    pos = {
        x = 1,
        y = 0
    },
    soul_pos = {
        x = 1,
        y = 2
    },
    cost = 0,
    rarity = 2,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    calculate = function(self, card, context)
        if context.retrigger_joker_check and not context.retrigger_joker and not card.debuff then
            local pos
            for i, j in ipairs(G.jokers.cards) do
                if j == card then pos = i break end
            end
            if pos and pos > 1 and G.jokers.cards[pos + 1] == context.other_card then
                return {
                    message = localize('k_again_ex'),
                    repetitions = 2,
                    card = card
                }
            end
        end
    end,
    update = function(self, card, dt)
        local source = 'electricidad_' .. tostring(card.sort_id)
        local left = nil
        if card.area == G.jokers and not card.debuff then
            for i, j in ipairs(G.jokers.cards) do
                if j == card then
                    left = G.jokers.cards[i - 1]
                    break
                end
            end
        end
        if card.electricidad_target ~= left then
            if card.electricidad_target then
                SMODS.debuff_card(card.electricidad_target, false, source)
            end
            if left then
                SMODS.debuff_card(left, true, source)
            end
            card.electricidad_target = left
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if card.electricidad_target then
            SMODS.debuff_card(card.electricidad_target, false, 'electricidad_' .. tostring(card.sort_id))
            card.electricidad_target = nil
        end
    end
}


--NUEVA ALANZA:
--money money moooney!
SMODS.Joker {
    key = '500',
    tags = {
        "contestant",
        "Nueva Alianza"
    },
    config = {
        extra = {
            dollars0 = 5,
            numerator_0 = 1,
            odds_0 = 3
        }
    },
    loc_txt = {
        name = '$500',
        text = {
            '{C:green}#2# in #3#{} chance to give',
            '{C:money}$#1#{} when a card with',
            'an {C:dark_edition}Edition{} scores'
        }
    },
    pos = {
        x = 5,
        y = 0
    },
    soul_pos = {
        x = 5,
        y = 1
    },
    cost = 4,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    loc_vars = function(self, info_queue, card)
        local new_numerator0, new_denominator0 =
            SMODS.get_probability_vars(
                card,
                card.ability.extra.numerator_0,
                card.ability.extra.odds_0,
                'j_JKS_500'
            )

        return {
            vars = {
                card.ability.extra.dollars0,
                new_numerator0,
                new_denominator0
            }
        }
    end,
    calculate = function(self, card, context)
        if context.individual
        and context.cardarea == G.play
        and context.other_card
        and context.other_card.edition then

            if SMODS.pseudorandom_probability(
                card,
                'group0',
                card.ability.extra.numerator_0,
                card.ability.extra.odds_0,
                'j_JKS_500'
            ) then

                return {
                    dollars = card.ability.extra.dollars0,
                    colour = G.C.MONEY
                }
            end
        end
    end
}
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'confort',
    tags = {
        "contestant",
        "Nueva Alianza"
    },
    loc_txt = {
        ['name'] = 'Confort',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 5,
        y = 0
    },
    soul_pos = {
        x = 5,
        y = 2
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'galleta',
    tags = {
        "contestant",
        "Nueva Alianza"
    },
    loc_txt = {
        ['name'] = 'Galleta',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 5,
        y = 0
    },
    soul_pos = {
        x = 5,
        y = 3
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'limon',
    tags = {
        "contestant",
        "Nueva Alianza"
    },
    loc_txt = {
        ['name'] = 'Limon',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 5,
        y = 0
    },
    soul_pos = {
        x = 5,
        y = 4
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'billete',
    tags = {
        "contestant",
        "Nueva Alianza"
    },
    loc_txt = {
        ['name'] = 'Billete',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 5,
        y = 0
    },
    soul_pos = {
        x = 5,
        y = 5
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end


--CLASE LIBRE:
--rallando hasta que se quede sin punta
SMODS.Joker {
    key = 'cc_lapiz',
    tags = {
        "contestant",
        "Clase Libre"
    },
    config = {
        extra = {
            generic_compare_rhs_value20 = 1,
            generic_compare_rhs_value21 = 1,
            generic_compare_rhs_value22 = 1,
            var_xMult0 = 0.5,
            xMult = 20,
            addchip = 50
        }
    },
    loc_txt = {
        ['name'] = 'lapiz',
        ['text'] = {
            [1] = 'do {X:mult,C:white}X#1# {}, lose {X:mult,C:white}X0.5{} when',
            [2] = '{C:attention}playing card scores{}, if it drained',
            [3] = 'to less than {X:mult,C:white}X1{}, gives',
            [4] = '{C:blue}+50{} Chips instead'
        }
    },
    pos = {
        x = 2,
        y = 0
    },
    soul_pos = {
        x = 2,
        y = 2
    },
    cost = 5,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card and card.ability.extra and card.ability.extra.xMult or self.config.extra.xMult
            }
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            if card.ability.extra.xMult > card.ability.extra.generic_compare_rhs_value20 then
                return {
                    Xmult = card.ability.extra.xMult
                }
            else
                if card.ability.extra.xMult <= card.ability.extra.generic_compare_rhs_value21 then
                    return {
                        chips = card.ability.extra.addchip
                    }
                end
            end
        end
        if context.individual and context.cardarea == G.play then
            if card.ability.extra.xMult > card.ability.extra.generic_compare_rhs_value22 then
                card.ability.extra.xMult = math.max(0, (card.ability.extra.xMult) - card.ability.extra.var_xMult0)
                return {
                    colour = G.C.RED,
                    extra = {
                        message = '-0,5',
                        colour = G.C.MULT
                    }
                }
            end
        end
    end
}
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'cuadernillo',
    tags = {
        "contestant",
        "Clase Libre"
    },
    loc_txt = {
        ['name'] = 'Cuadernillo',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 2,
        y = 0
    },
    soul_pos = {
        x = 2,
        y = 1
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'saca_corchete',
    tags = {
        "contestant",
        "Clase Libre"
    },
    loc_txt = {
        ['name'] = 'Saca Corchete',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 2,
        y = 0
    },
    soul_pos = {
        x = 2,
        y = 3
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--me sorprende que goma y lapiz se lleven bien y eso que... bueno ya sabes
SMODS.Joker {
    key = 'goma',
    tags = {
        "contestant",
        "Clase Libre"
    },
    config = {
        extra = {
            generic_compare_rhs_value20 = 1,
            generic_compare_rhs_value21 = 1,
            generic_compare_rhs_value22 = 1,
            var_xChips0 = 0.5,
            xChips = 20,
            addmult = 50
        }
    },
    loc_txt = {
        ['name'] = 'Goma',
        ['text'] = {
            [1] = 'do {X:chips,C:white}X#1# {}, lose {X:chips,C:white}X0.5{} when',
            [2] = '{C:attention}playing card scores{}, if it drained',
            [3] = 'to less than {X:chips,C:white}X1{}, gives',
            [4] = '{C:red}+50{} Mult instead'
        }
    },
    pos = {
        x = 2,
        y = 0
    },
    soul_pos = {
        x = 2,
        y = 5
    },
    cost = 5,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card and card.ability.extra and card.ability.extra.xChips
                    or self.config.extra.xChips
            }
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            if card.ability.extra.xChips > card.ability.extra.generic_compare_rhs_value20 then
                return {
                    Xchips = card.ability.extra.xChips
                }
            else
                if card.ability.extra.xChips <= card.ability.extra.generic_compare_rhs_value21 then
                    return {
                        mult = card.ability.extra.addmult
                    }
                end
            end
        end
        if context.individual and context.cardarea == G.play then
            if card.ability.extra.xChips > card.ability.extra.generic_compare_rhs_value22 then
                card.ability.extra.xChips = math.max(
                    0,
                    card.ability.extra.xChips - card.ability.extra.var_xChips0
                )
                return {
                    colour = G.C.RED,
                    extra = {
                        message = '-0.5',
                        colour = G.C.CHIPS
                    }
                }
            end
        end
    end
}

--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'tablet',
    tags = {
        "contestant",
        "Clase Libre"
    },
    loc_txt = {
        ['name'] = 'Tablet',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 2,
        y = 0
    },
    soul_pos = {
        x = 2,
        y = 4
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end


--CAPTADO EN CAMARA:
--*click*... uuu~ un payaso!
SMODS.Joker {
    key = 'camara',
    tags = {
        "contestant",
        "Captado en Camara"
    },
    config = {
        extra = {
            create_consumable_count0 = 1,
            numerator_0 = 1,
            odds_0 = 5,
            randhand = 'Full House'
        }
    },
    loc_txt = {
        ['name'] = 'camara',
        ['text'] = {
            [1] = '{C:green}#3# in #4#{} to give a',
            [2] = '{C:inactive}IMAGE{} card when',
            [3] = '{C:attention}[#1#]{} is played',
            [4] = '{C:inactive}[changes when a{}',
            [5] = '{C:inactive}hand is played]{}'
        }
    },
    pos = {
        x = 3,
        y = 0
    },
    soul_pos = {
        x = 3,
        y = 1
    },
    cost = 7,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    set_ability = function(self, card, initial)
        if not G.GAME or not G.GAME.current_round then return end
        G.GAME.current_round.randhand_hand = 'Full House'
    end,
    loc_vars = function(self, info_queue, card)
        local new_numerator0, new_denominator0 = SMODS.get_probability_vars(card, self.config.extra.numerator_0, self.config.extra.odds_0, 'j_JKS_camara')
        return {
            vars = {
                localize((G.GAME.current_round.randhand_hand or 'Full House'), 'poker_hands'),
                self.config.extra.create_consumable_count0,
                new_numerator0,
                new_denominator0
            }
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            if context.scoring_name == G.GAME.current_round.randhand_hand then
                if SMODS.pseudorandom_probability(card, 'group0', card.ability.extra.numerator_0, card.ability.extra.odds_0, 'j_JKS_camara', false) then
                    SMODS.add_card({ area = G.consumeables, key = 'c_JKS_hr_imagen', set = 'hr_tool' })
                    return {
                        message = localize('k_plus_consumable'),
                        colour = G.C.GREEN
                    }
                end
            else
                do
                    local randhand_hands = {}
                    for handname, _ in pairs(G.GAME.hands) do
                    if G.GAME.hands[handname].visible then
                    randhand_hands[#randhand_hands + 1] = handname
                    end
                    end
                    if randhand_hands[1] then
                    G.GAME.current_round.randhand_hand = pseudorandom_element(randhand_hands, pseudoseed('randhand' .. G.GAME.round_resets.ante))
                    end
                    return {
                        colour = G.C.FILTER
                    }
                end
            end
        end
    end
}
--personalidad segura pero muy egoista
SMODS.Joker {
    key = 'candado',
    tags = {
        "contestant",
        "Captado en Camara"
    },
    loc_txt = {
        ['name'] = 'Candado',
        ['text'] = {
            [1] = 'When a {C:attention}Blind{} is selected,',
            [2] = 'give {C:purple}Eternal{} to the {C:attention}Joker on the right{}.',
            [3] = 'If it is already {C:purple}Eternal{}, {C:red}remove it',
            [4] = 'and {C:red}destroy{} this Joker'
        }
    },
    pos = {
        x = 3,
        y = 0
    },
    soul_pos = {
        x = 3,
        y = 2
    },
    cost = 4,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    calculate = function(self, card, context)
        if context.setting_blind and not context.blueprint then
            local joker_index = nil
            for i, joker in ipairs(G.jokers.cards) do
                if joker == card then
                    joker_index = i
                    break
                end
            end
            if joker_index then
                local right_joker = G.jokers.cards[joker_index + 1]
                if right_joker then
                    if right_joker.ability.eternal then
                        right_joker.ability.eternal = nil
                        G.E_MANAGER:add_event(Event({
                            trigger = 'after',
                            delay = 0.1,
                            func = function()
                                card:start_dissolve()
                                return true
                            end
                        }))
                        return {
                            message = 'Unlocked!',
                            colour = G.C.RED
                        }
                    else
                        right_joker.ability.eternal = true
                        right_joker:juice_up(0.5, 0.5)
                        return {
                            message = 'Eternal!',
                            colour = G.C.PURPLE
                        }
                    end
                end
            end
        end
    end
}
--mostrando la cara a todo el publico
SMODS.Joker {
    key = 'cara',
    tags = {
        "contestant",
        "Captado en Camara"
    },
    config = {
        extra = {
            mult = 0
        }
    },
    loc_txt = {
        ['name'] = 'CARA',
        ['text'] = {
            [1] = 'Each {C:attention}Face Card{} played acomulate {C:red}+1{} Mult.',
            [2] = 'Playing a {C:attention}non-Face{} Card {C:red}resets{} the Mult.',
            [3] = '{C:inactive}[Currently you have{} {C:red}+#1#{}{C:inactive} Mult]'
        }
    },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.mult
            }
        }
    end,
    pos = {
        x = 3,
        y = 0
    },
    soul_pos = {
        x = 3,
        y = 3
    },
    cost = 4,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    calculate = function(self, card, context)
        if context.individual
        and context.cardarea == G.play
        and not context.blueprint then
            local played_card = context.other_card
            if played_card:is_face() then
                card.ability.extra.mult =
                    card.ability.extra.mult + 1
            else
                card.ability.extra.mult = 0
            end
        end
        if context.joker_main then
            if card.ability.extra.mult > 0 then
                return {
                    mult = card.ability.extra.mult
                }

            end
        end
    end
}
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'fantasma',
    tags = {
        "contestant",
        "Captado en Camara"
    },
    loc_txt = {
        ['name'] = 'Fantasma',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 3,
        y = 0
    },
    soul_pos = {
        x = 3,
        y = 4
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'llave',
    tags = {
        "contestant",
        "Captado en Camara"
    },
    loc_txt = {
        ['name'] = 'Llave',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 3,
        y = 0
    },
    soul_pos = {
        x = 3,
        y = 5
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end


--COMIDA RAPIDA:
--fuegito (corregir #1# in #2#)
SMODS.Joker {
    key = 'guisante_en_llamas',
    tags = {
        "contestant",
        "Comida Rapida"
    },
    loc_txt = {
        name = 'Guisante en Llamas',
        text = {
            '{C:green}1 in 2{} chance to add a {C:diamonds}Faster Seal',
            'to the {C:attention}rightmost{} card on',
            'played hand'
        }
    },
    pos = {
        x = 6,
        y = 0
    },
    soul_pos = {
        x = 6,
        y = 2
    },
    cost = 5,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    calculate = function(self, card, context)
        if context.joker_main then
            local hand_cards = context.full_hand or context.scoring_hand or {}
            if #hand_cards == 0 then
                return nil
            end
            local rightmost_card = hand_cards[#hand_cards]
            if not rightmost_card then
                return nil
            end
            if rightmost_card.seal then
                return nil
            end
            local seal_key = G.P_SEALS and (
                G.P_SEALS['JKS_faster'] and 'JKS_faster'
                or G.P_SEALS['faster'] and 'faster'
            ) or nil
            if not seal_key then
                return nil
            end
            if SMODS.pseudorandom_probability(
                card,
                'guisante_en_llamas',
                1,
                2
            ) then
                rightmost_card:set_seal(seal_key, true)
                return {
                    message = 'Faster!',
                    colour = HEX('FF9400')
                }
            end
        end
    end
}
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'bebida',
    tags = {
        "contestant",
        "Comida Rapida"
    },
    loc_txt = {
        ['name'] = 'Bebida',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 6,
        y = 0
    },
    soul_pos = {
        x = 6,
        y = 1
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'guisante',
    tags = {
        "contestant",
        "Comida Rapida"
    },
    loc_txt = {
        ['name'] = 'Guisante',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 6,
        y = 0
    },
    soul_pos = {
        x = 6,
        y = 3
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'papas_fritas',
    tags = {
        "contestant",
        "Comida Rapida"
    },
    loc_txt = {
        ['name'] = 'Papas fritas',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 6,
        y = 0
    },
    soul_pos = {
        x = 6,
        y = 4
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'platillo',
    tags = {
        "contestant",
        "Comida Rapida"
    },
    loc_txt = {
        ['name'] = 'Platillo',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 6,
        y = 0
    },
    soul_pos = {
        x = 6,
        y = 5
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end

--DEATH PROBOCATION AND CREATING TRUTHS (DEATH P.A.C.T):
--son polooolos son polooolos
SMODS.Joker {
    key = 'proto_electro_',
    tags = {
        "contestant",
        "Death P.A.C.T"
    },
    config = {
        extra = {
            suit_count_count0 = 1,
            suit_count_count1 = 1
        }
    },
    loc_txt = {
        ['name'] = 'Proto+ & Electro-',
        ['text'] = {
            [1] = 'if {C:attention}ALL{} played cards are',
            [2] = '{C:hearts}Hearts{} or {C:diamonds}Diamonds{}, create',
            [3] = 'a card whit the {C:hearts}proto+{} seal,',
            [4] = 'if played whit other suits, it create it whit the',
            [5] = '{C:clubs}electro-{} seal'
        }
    },
    pos = {
        x = 4,
        y = 0
    },
    soul_pos = {
        x = 4,
        y = 4
    },
    cost = 6,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.suit_count_count0,
                self.config.extra.suit_count_count1
            }
        }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local hand_cards = context.full_hand or context.scoring_hand or {}
            if #hand_cards == 0 then return nil end

            local red_count = 0
            local black_count = 0

            for _, playing_card in ipairs(hand_cards) do
                if playing_card and (playing_card:is_suit('Hearts') or playing_card:is_suit('Diamonds')) then
                    red_count = red_count + 1
                elseif playing_card and (playing_card:is_suit('Spades') or playing_card:is_suit('Clubs')) then
                    black_count = black_count + 1
                end
            end

            if red_count == #hand_cards then
                local seal_key = G.P_SEALS and (G.P_SEALS['JKS_sl_proto'] and 'JKS_sl_proto' or G.P_SEALS['sl_proto'] and 'sl_proto') or nil
                if seal_key then
                    local chosen_suit = pseudorandom_element({ 'Hearts', 'Diamonds' }, pseudoseed('proto_electro_red' .. G.GAME.round_resets.ante))
                    local rank_obj = pseudorandom_element(SMODS.Ranks, pseudoseed('proto_electro_rank' .. G.GAME.round_resets.ante))
                    local chosen_rank = rank_obj and rank_obj.card_key or 'A'
                    local created_card = SMODS.add_card({
                        set = 'Base',
                        area = G.hand,
                        suit = chosen_suit,
                        rank = chosen_rank,
                        seal = seal_key
                    })

                    if created_card then
                        return {
                            message = 'Added Card!',
                            colour = G.C.GREEN
                        }
                    end
                end
            elseif black_count == #hand_cards then
                local seal_key = G.P_SEALS and (G.P_SEALS['JKS_electro'] and 'JKS_electro' or G.P_SEALS['electro'] and 'electro') or nil
                if seal_key then
                    local chosen_suit = pseudorandom_element({ 'Spades', 'Clubs' }, pseudoseed('proto_electro_black' .. G.GAME.round_resets.ante))
                    local rank_obj = pseudorandom_element(SMODS.Ranks, pseudoseed('proto_electro_rank' .. G.GAME.round_resets.ante))
                    local chosen_rank = rank_obj and rank_obj.card_key or 'A'
                    local created_card = SMODS.add_card({
                        set = 'Base',
                        area = G.hand,
                        suit = chosen_suit,
                        rank = chosen_rank,
                        seal = seal_key
                    })

                    if created_card then
                        return {
                            message = 'Added Card!',
                            colour = G.C.GREEN
                        }
                    end
                end
            end
        end
    end
}
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'oscuridad',
    tags = {
        "contestant",
        "Death P.A.C.T"
    },
    loc_txt = {
        ['name'] = 'Oscuridad',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 4,
        y = 0
    },
    soul_pos = {
        x = 4,
        y = 1
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'plasma',
    tags = {
        "contestant",
        "Death P.A.C.T"
    },
    loc_txt = {
        ['name'] = 'Plasma',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 4,
        y = 0
    },
    soul_pos = {
        x = 4,
        y = 2
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'nacho',
    tags = {
        "contestant",
        "Death P.A.C.T"
    },
    loc_txt = {
        ['name'] = 'Nacho',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 4,
        y = 0
    },
    soul_pos = {
        x = 4,
        y = 3
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end

--"Los Cancelados"
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'sombrero',
    tags = {
        "contestant",
        "Cancelados"
    },
    loc_txt = {
        ['name'] = 'Sombrero de copa',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    soul_pos = {
        x = 8,
        y = 0
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'sacapunta',
    tags = {
        "contestant",
        "Cancelados"
    },
    loc_txt = {
        ['name'] = 'Saca Puntas',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    soul_pos = {
        x = 7,
        y = 1
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'corona',
    tags = {
        "contestant",
        "Cancelados"
    },
    loc_txt = {
        ['name'] = 'Corona',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    soul_pos = {
        x = 8,
        y = 1
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'gdtxt',
    tags = {
        "contestant",
        "Cancelados"
    },
    loc_txt = {
        ['name'] = 'Globo de texto',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    soul_pos = {
        x = 7,
        y = 2
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'dado',
    tags = {
        "contestant",
        "Cancelados"
    },
    loc_txt = {
        ['name'] = 'Dado',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    soul_pos = {
        x = 8,
        y = 2
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'led',
    tags = {
        "contestant",
        "Cancelados"
    },
    loc_txt = {
        ['name'] = 'LED',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    soul_pos = {
        x = 7,
        y = 3
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'comodin',
    tags = {
        "contestant",
        "Cancelados"
    },
    loc_txt = {
        ['name'] = 'Comodín',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    soul_pos = {
        x = 8,
        y = 3
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'caja',
    tags = {
        "contestant",
        "Cancelados"
    },
    loc_txt = {
        ['name'] = 'Caja',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    soul_pos = {
        x = 7,
        y = 4
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'pinza',
    tags = {
        "contestant",
        "Cancelados"
    },
    loc_txt = {
        ['name'] = 'Pinza Caiman',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    soul_pos = {
        x = 8,
        y = 4
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'neutron',
    tags = {
        "contestant",
        "Cancelados"
    },
    loc_txt = {
        ['name'] = 'Neutrón',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    soul_pos = {
        x = 7,
        y = 5
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'tv',
    tags = {
        "contestant",
        "Cancelados"
    },
    loc_txt = {
        ['name'] = 'TV vieja',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    soul_pos = {
        x = 8,
        y = 5
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'bateriayboton',
    tags = {
        "contestant",
        "Cancelados"
    },
    loc_txt = {
        ['name'] = 'Batería y Botón',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    soul_pos = {
        x = 7,
        y = 6
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end
--(PH)
if JKS.config.place_holders then
SMODS.Joker {
    key = 'opuesto',
    tags = {
        "contestant",
        "Cancelados"
    },
    loc_txt = {
        ['name'] = 'Opuesto',
        ['text'] = {
            [1] = 'this is just a place holder',
            [2] = 'it does literaly nothing'
        }
    },
    pos = {
        x = 7,
        y = 0
    },
    soul_pos = {
        x = 8,
        y = 6
    },
    cost = 0,
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CC_atlas'
}
end