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
local function no_inject_loc()
    if G and G.localization and G.localization.misc and G.localization.misc.dictionary then
        G.localization.misc.dictionary.ph_no_saved = 'Saved by NO!'
    end
end
no_inject_loc()
if not JKS_no_loc_hooked then
    JKS_no_loc_hooked = true
    local no_init_loc_ref = init_localization
    function init_localization()
        no_init_loc_ref()
        no_inject_loc()
    end
end
local function no_find_card()
    if not (G and G.consumeables) then return nil end
    for _, c in ipairs(G.consumeables.cards) do
        if c.config.center.original_key == 'no' and not c.no_used and not c.getting_sliced then
            return c
        end
    end
    return nil
end
local function no_consume(c, text)
    c.no_used = true
    G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
            card_eval_status_text(c, 'extra', nil, nil, nil, { message = text, colour = G.C.RED })
            c:juice_up(0.5, 0.5)
            c.getting_sliced = true
            c:start_dissolve()
            return true
        end
    }))
end
if not JKS_no_money_hooked then
    JKS_no_money_hooked = true
    local no_ease_dollars_ref = ease_dollars
    function ease_dollars(mod, instant)
        if type(mod) == 'number' and mod < 0 and G.STATE then
            local S = G.STATES
            if G.STATE == S.HAND_PLAYED or G.STATE == S.DRAW_TO_HAND
                or G.STATE == S.ROUND_EVAL or G.STATE == S.NEW_ROUND then
                local c = no_find_card()
                if c then
                    no_consume(c, 'NO!')
                    return
                end
            end
        end
        return no_ease_dollars_ref(mod, instant)
    end
end
SMODS.Consumable {
    key = 'no',
    set = 'crw_crowned',
    pos = {
        x = 0,
        y = 0
    },
    loc_txt = {
        ['name'] = 'NO!',
        ['text'] = {
            [1] = 'it uses {C:attention}automaticaly{} to',
            [2] = '{C:attention}prevent{} you from {C:red}lossing{},',
            [3] = 'involuntary {C:red}loss of money{} and activating',
            [4] = 'the {C:red}boss blind{}'
        }
    },
    cost = 0,
    unlocked = true,
    discovered = true,
    atlas = 'CustomConsumables',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {}
        }
    end,
    can_use = function(self, card)
        return false
    end,
    calculate = function(self, card, context)
        if card.no_used or card.getting_sliced then return end
        if context.game_over then
            no_consume(card, 'NO!')
            return { saved = 'ph_no_saved' }
        end
        if context.setting_blind and G.GAME.blind and G.GAME.blind.boss
            and not G.GAME.blind.disabled then
            no_consume(card, 'NO!')
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.3,
                func = function()
                    G.GAME.blind:disable()
                    play_sound('timpani')
                    return true
                end
            }))
        end
    end
}