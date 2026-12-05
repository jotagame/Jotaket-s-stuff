SMODS.Atlas {
	key = "CB_atlas",
	path = "CB_tarot.png",
	px = 65,
	py = 95
}

SMODS.Atlas {
	key = "SC_atlas",
	path = "SC_spectral.png",
	px = 71,
	py = 95
}

SMODS.Consumable {
    key = 'portal',
    set = 'Tarot',
    pos = {
        x = 0,
        y = 0
    },
    config = {
        extra = {
            cards_selected_value0 = 0,
            selec = 3
        }
    },
    loc_txt = {
        ['name'] = 'portal',
        ['text'] = {
            [1] = 'select {C:attention}#1#{} cards',
            [2] = 'to be {C:enhanced}WILDER{}'
        }
    },
    cost = 3,
    unlocked = true,
    discovered = true,
    atlas = 'CB_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.selec,
                self.config.extra.cards_selected_value0
            }
        }
    end,
    use = function(self, card, area, copier)
        local used_card = copier or card
        if #G.hand.highlighted <= card.ability.extra.selec and #G.hand.highlighted > card.ability.extra.cards_selected_value0 then
            G.E_MANAGER:add_event(Event({
            trigger = 'after', delay = 0.4,
            func = function() play_sound('tarot1'); used_card:juice_up(0.3, 0.5); return true end
            }))
            for i = 1, #G.hand.highlighted do
            local percent = 1.15 - (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
            trigger = 'after', delay = 0.15,
            func = function() G.hand.highlighted[i]:flip(); play_sound('card1', percent); G.hand.highlighted[i]:juice_up(0.3, 0.3); return true end
            }))
            end
            delay(0.2)
            for i = 1, #G.hand.highlighted do
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.1, func = function()
            G.hand.highlighted[i]:set_ability(G.P_CENTERS['m_JKS_wilder'])
            return true
            end}))
            end
            for i = 1, #G.hand.highlighted do
            local percent = 0.85 + (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15,
            func = function() G.hand.highlighted[i]:flip(); play_sound('tarot2', percent, 0.6); G.hand.highlighted[i]:juice_up(0.3, 0.3); return true end
            }))
            end
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2,
            func = function() G.hand:unhighlight_all(); return true end
            }))
            delay(0.5)
        end
    end,
    can_use = function(self, card)
        return #G.hand.highlighted <= card.ability.extra.selec and #G.hand.highlighted > card.ability.extra.cards_selected_value0
    end
}

--"I wana show you that i, am worth as you are. is it okay to stay down, when rou're standing so bright!" -una cancion que nunca salio, que descance en paz GRACE :(
SMODS.Consumable {
    key = 'sc_superior',
    set = 'Spectral',
    pos = {
        x = 0,
        y = 0
    },
    config = {
        extra = {
            cards_selected_value0 = 0,
            cards_selected_value1 = 3,
            rank_change0 = 1
        }
    },
    loc_txt = {
        ['name'] = 'Superior',
        ['text'] = {
            [1] = 'select {C:attention}2{} playing cards to',
            [2] = 'add {C:attention}double{} their value as',
            [3] = 'permanent {C:red}Mult{}',
            [4] = '{C:red}decrease{} the {C:attention}rank{} of the card'
        }
    },
    cost = 4,
    unlocked = true,
    discovered = true,
    atlas = 'SC_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.cards_selected_value0,
                self.config.extra.cards_selected_value1,
                self.config.extra.rank_change0
            }
        }
    end,
    can_use = function(self, card)
        return #G.hand.highlighted > card.ability.extra.cards_selected_value0
            and #G.hand.highlighted < card.ability.extra.cards_selected_value1
    end,
    use = function(self, card, area, copier)
        local used_card = copier or card
        local targets = {}
        for i = 1, #G.hand.highlighted do
            targets[i] = G.hand.highlighted[i]
        end
        local to_destroy = {}
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                used_card:juice_up(0.3, 0.5)
                return true
            end
        }))
        for i = 1, #targets do
            local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    targets[i]:flip()
                    play_sound('card1', percent)
                    targets[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #targets do
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    local c = targets[i]
                    if c:get_id() == 2 then
                        to_destroy[#to_destroy + 1] = c
                    else
                        local value = c.base.nominal or 0
                        c.ability.perma_mult = (c.ability.perma_mult or 0) + (value * 2)
                        assert(SMODS.modify_rank(c, -card.ability.extra.rank_change0))
                    end
                    return true
                end
            }))
        end
        for i = 1, #targets do
            local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3

            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    targets[i]:flip()
                    play_sound('tarot2', percent, 0.6)
                    targets[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                if #to_destroy > 0 then
                    SMODS.destroy_cards(to_destroy)
                end
                G.hand:unhighlight_all()
                return true
            end
        }))
        delay(0.5)
    end
}

SMODS.Consumable {
    key = 'panel',
    set = 'Spectral',
    pos = {
        x = 1,
        y = 1
    },
    loc_txt = {
        ['name'] = '--PANEL--',
        ['text'] = {
            [1] = '{C:red}Destroy{} all non-{C:attention}Eternal{} Jokers,',
            [2] = 'create a {C:legendary}modded Legendary{} Joker',
            [3] = 'and {C:attention}3{} {C:inactive}Tool{} cards'
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    can_repeat_soul = true,
    atlas = 'SC_atlas',
    use = function(self, card, area, copier)
        if G.jokers and G.jokers.cards then
            local jokers_to_destroy = {}
            for _, joker in ipairs(G.jokers.cards) do
                if not SMODS.is_eternal(joker) then
                    jokers_to_destroy[#jokers_to_destroy + 1] = joker
                end
            end
            if #jokers_to_destroy > 0 then
                SMODS.destroy_cards(jokers_to_destroy)
            end
        end
        local modded_legendary_pool = {}
        if G.P_JOKER_RARITY_POOLS
            and G.P_JOKER_RARITY_POOLS[4] then
            for _, center in ipairs(G.P_JOKER_RARITY_POOLS[4]) do
                if center
                    and center.set == 'Joker'
                    and center.mod then

                    modded_legendary_pool[#modded_legendary_pool + 1] = center
                end
            end
        end
        if #modded_legendary_pool > 0 then
            local selected_joker = pseudorandom_element(
                modded_legendary_pool,
                pseudoseed('panel_legendary')
            )
            G.E_MANAGER:add_event(Event({
                func = function()
                    if G.jokers
                        and G.jokers.config
                        and #G.jokers.cards < G.jokers.config.card_limit then
                        SMODS.add_card({
                            key = selected_joker.key,
                            set = 'Joker'
                        })
                    end
                    return true
                end
            }))
        end
        for i = 1, 3 do
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.add_card({
                        set = 'hr_tool'
                    })
                    return true
                end
            }))

        end
    end,
    can_use = function(self, card)
        return true
    end
}
