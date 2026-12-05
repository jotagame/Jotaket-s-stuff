SMODS.ConsumableType {
    key = 'hr_tool',
    primary_colour = HEX('A9A9A9'),
    secondary_colour = HEX('3F3F3F'),
    collection_rows = {
        4,
        4
    },
    shop_rate = 1,
    loc_txt = {
        name = 'Tool',
        collection = 'Tools cards'
    },
    cards = {}
}

SMODS.Atlas {
	key = "HR_atlas",
	path = "HR_Herramientas.png",
	px = 71,
	py = 95
}

--borrando tus errores
SMODS.Consumable {
    key = 'hr_errase',
    set = 'hr_tool',
    pos = {
        x = 0,
        y = 0
    },
    loc_txt = {
        ['name'] = 'ERRASE',
        ['text'] = {
            [1] = '{C:attention}selected{} jokers {C:hearts}errase{}',
            [2] = 'all {C:attention}modifications{}'
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    can_use = function(self, card)
        return #G.jokers.highlighted > 0
    end,
    use = function(self, card, area, copier)
        local used_card = copier or card
        local targets = {}
        for i = 1, #G.jokers.highlighted do
            targets[i] = G.jokers.highlighted[i]
        end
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
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    local joker = targets[i]
                    joker:set_edition(nil, true)
                    joker:set_seal(nil, true)
                    for sticker_key, _ in pairs(SMODS.Stickers) do
                        joker:remove_sticker(sticker_key)
                    end
                    joker.ability.eternal = false
                    joker.ability.perishable = false
                    joker.ability.rental = false
                    joker.ability.pinned = false
                    play_sound('card1')
                    joker:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.jokers:unhighlight_all()
                return true
            end
        }))
        delay(0.5)
    end
}
--copiar, un gran amigo de la programacion
SMODS.Consumable {
    key = 'hr_copiar',
    set = 'hr_tool',
    pos = {
        x = 1,
        y = 0
    },
    config = {
        extra = {
            cards_selected_value0 = 0,
            copy_cards_amount0 = 1
        }
    },
    loc_txt = {
        ['name'] = 'COPY PASTE',
        ['text'] = {
            [1] = 'copy {C:attention}selected cards{}',
            [2] = '{C:inactive}selection is uncapped{}'
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.cards_selected_value0,
                self.config.extra.copy_cards_amount0
            }
        }
    end,
    use = function(self, card, area, copier)
        if #G.hand.highlighted > card.ability.extra.cards_selected_value0 then
            G.E_MANAGER:add_event(Event({
                func = function()
                    local _first_materialize = nil
                    local new_cards = {}
                    for _, selected_card in pairs(G.hand.highlighted) do
                        for i = 1, card.ability.extra.copy_cards_amount0 do
                            G.playing_card = (G.playing_card and G.playing_card + 1) or 1
                            local copied_card = copy_card(selected_card, nil, nil, G.playing_card)
                            copied_card:add_to_deck()
                            G.deck.config.card_limit = G.deck.config.card_limit + 1
                            table.insert(G.playing_cards, copied_card)
                            G.hand:emplace(copied_card)
                            copied_card:start_materialize(nil, _first_materialize)
                            _first_materialize = true
                            new_cards[#new_cards + 1] = copied_card
                        end
                    end
                    SMODS.calculate_context({ playing_card_added = true, cards = new_cards })
                    return true
                end
            }))
            delay(0.6)
        end
    end,
    can_use = function(self, card)
        return #G.hand.highlighted > card.ability.extra.cards_selected_value0
    end
}

--sistema no responde(buffear)
SMODS.Consumable {
    key = 'hr_error',
    set = 'hr_tool',
    pos = {
        x = 2,
        y = 0
    },
    loc_txt = {
        ['name'] = 'ERROR_SEAL',
        ['text'] = {
            [1] = '{C:green}>ERROR TYPE:{}',
            [2] = '{C:green}>tried to aplied a seal{}',
            [3] = '{C:hearts}>seal has corrupted files{}'
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    use = function(self, card, area, copier)
        local used_card = copier or card
        do
            local affected_cards = {}
            local temp_hand = {}
            for _, playing_card in ipairs(G.hand.cards) do temp_hand[#temp_hand + 1] = playing_card end
            pseudoshuffle(temp_hand, pseudoseed('edit_cards'))
            for i = 1, math.min(pseudorandom("RANGE:1|5", 1, 5), #temp_hand) do
            affected_cards[#affected_cards + 1] = temp_hand[i]
            end
            G.E_MANAGER:add_event(Event({
            trigger = 'after', delay = 0.4,
            func = function() play_sound('tarot1'); used_card:juice_up(0.3, 0.5); return true end
            }))
            for i = 1, #affected_cards do
            local percent = 1.15 - (i - 0.999) / (#affected_cards - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
            trigger = 'after', delay = 0.15,
            func = function() affected_cards[i]:flip(); play_sound('card1', percent); affected_cards[i]:juice_up(0.3, 0.3); return true end
            }))
            end
            delay(0.2)
            for i = 1, #affected_cards do
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.1, func = function()
            affected_cards[i]:set_seal('JKS_error_seal', nil, true)
            return true
            end}))
            end
            for i = 1, #affected_cards do
            local percent = 0.85 + (i - 0.999) / (#affected_cards - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15,
            func = function() affected_cards[i]:flip(); play_sound('tarot2', percent, 0.6); affected_cards[i]:juice_up(0.3, 0.3); return true end
            }))
            end
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2,
            func = function() G.hand:unhighlight_all(); return true end
            }))
            delay(0.5)
        end
    end,
    can_use = function(self, card)
        return true
    end
}

--sin duda algo indispensable en cualquier programa de ilustracion(buffear)
SMODS.Consumable {
    key = 'hr_gotero',
    set = 'hr_tool',
    pos = {
        x = 3,
        y = 0
    },
    config = {
        extra = {
            cards_selected_value0 = 0,
            edit_count0 = 2
        }
    },
    loc_txt = {
        ['name'] = 'DROPPER',
        ['text'] = {
            [1] = 'convert all {C:attention}selected cards{}',
            [2] = 'into a random {C:attention}rank{}',
            [3] = '{C:inactive}all changed cards are the same rank{}'
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.cards_selected_value0,
                self.config.extra.edit_count0
            }
        }
    end,
    use = function(self, card, area, copier)
        local used_card = copier or card
        if #G.hand.highlighted > card.ability.extra.cards_selected_value0 then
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
            local _rank = pseudorandom_element(SMODS.Ranks, 'random_rank')
            for i = 1, #G.hand.highlighted do
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.1, func = function()
            assert(SMODS.change_base(G.hand.highlighted[i], nil, _rank.key))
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
        return #G.hand.highlighted > card.ability.extra.cards_selected_value0
    end
}

--esto se supone que lo hice en ibis paint????????
SMODS.Consumable {
    key = 'hr_gradiente',
    set = 'hr_tool',
    pos = {
        x = 4,
        y = 0
    },
    config = {
        extra = {
            cards_selected_value0 = 0,
            edit_count0 = 2
        }
    },
    loc_txt = {
        ['name'] = 'GRADIENT',
        ['text'] = {
            [1] = '{C:attention}selected{} cards gain',
            [2] = 'a {C:attention}random{} {C:enhanced}enchantment{}',
            [3] = '{C:inactive}selection is uncapped{}'
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.cards_selected_value0,
                self.config.extra.edit_count0
            }
        }
    end,
    use = function(self, card, area, copier)
        local used_card = copier or card
        if #G.hand.highlighted > card.ability.extra.cards_selected_value0 then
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
            local random_enhancement = SMODS.poll_enhancement({ key = 'random_enhance', guaranteed = true, no_replace = true })
            if random_enhancement then G.hand.highlighted[i]:set_ability(G.P_CENTERS[random_enhancement]) end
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
        return #G.hand.highlighted > card.ability.extra.cards_selected_value0
    end
}

--usalo como referencia, no robes(posible nerfeo)
SMODS.Consumable {
    key = 'hr_imagen',
    set = 'hr_tool',
    pos = {
        x = 0,
        y = 1
    },
    loc_txt = {
        ['name'] = 'IMAGE',
        ['text'] = {
            [1] = 'generate a {C:legendary}legendary{} joker',
            [2] = 'whit {C:hearts}perishable{} stiker',
            [3] = '{C:inactive}must have room{}'
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    use = function(self, card, area, copier)
        do
            local created_joker = false
            if G.jokers and G.jokers.cards and G.jokers.config and #G.jokers.cards + (G.GAME.joker_buffer or 0) < G.jokers.config.card_limit then
                created_joker = true
                G.GAME.joker_buffer = (G.GAME.joker_buffer or 0) + 1
            G.E_MANAGER:add_event(Event({
            func = function()
            local joker_card = SMODS.add_card({ set = 'Joker', rarity = 'Legendary', stickers = { 'perishable' }, force_stickers = true })
                        G.GAME.joker_buffer = math.max(0, (G.GAME.joker_buffer or 1) - 1)
            return true
            end
            }))
            end
        end
    end,
    can_use = function(self, card)
        return true
    end
}

--selectame esta
SMODS.Consumable {
    key = 'hr_laze',
    set = 'hr_tool',
    pos = {
        x = 1,
        y = 1
    },
    config = {
        extra = {
            cards_selected_value0 = 0,
            edit_count0 = 2
        }
    },
    loc_txt = {
        ['name'] = 'LAZE',
        ['text'] = {
            [1] = '{C:attention}selected{} cards gain',
            [2] = 'the {C:attention}"selection"{} seal'
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.cards_selected_value0,
                self.config.extra.edit_count0
            }
        }
    end,
    use = function(self, card, area, copier)
        local used_card = copier or card
        if #G.hand.highlighted > card.ability.extra.cards_selected_value0 then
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
            G.hand.highlighted[i]:set_seal('JKS_sl_selection', nil, true)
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
        return #G.hand.highlighted > card.ability.extra.cards_selected_value0
    end
}

--puede que sea algo roto (aun asi esta bien)
SMODS.Consumable {
    key = 'hr_move',
    set = 'hr_tool',
    pos = {
        x = 2,
        y = 1
    },
    config = {
        extra = { card_draw0 = 10 }
    },
    loc_txt = {
        ['name'] = 'MOVE',
        ['text'] = {
            [1] = 'when used, draw',
            [2] = '{C:attention}10 cards{} to hand'
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.card_draw0
            }
        }
    end,
    use = function(self, card, area, copier)
        do
            SMODS.draw_cards(card.ability.extra.card_draw0)
        end
    end,
    can_use = function(self, card)
        return true
    end
}

--recien me doy cuenta que pincel es lo mismo en ingles.... aun asi en un futuro tengo que hacer las traducciones -_-
SMODS.Consumable {
    key = 'hr_pincel',
    set = 'hr_tool',
    pos = {
        x = 3,
        y = 1
    },
    loc_txt = {
        ['name'] = 'PINCEL',
        ['text'] = {
            [1] = 'create bewten {C:attention}3 to 6{}',
            [2] = 'Playing Cards',
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    use = function(self, card, area, copier)
        do
            for _ = 1, pseudorandom("RANGE:3|6", 3, 6) do SMODS.add_card({ set = 'Base' }) end
        end
    end,
    can_use = function(self, card)
        return true
    end
}

--que seria el codigo sin texto....Scratch dices? pues cuentame como funciona el codigo internamente! (sisi que si hay codigo sin texto, esto es una broma jaja sisi ñam ñam -_-)
SMODS.Consumable {
    key = 'hr_text',
    set = 'hr_tool',
    pos = {
        x = 4,
        y = 1
    },
    loc_txt = {
        ['name'] = 'TEXT',
        ['text'] = {
            [1] = 'it use the {C:red}backpace{} to',
            [2] = 'eliminate the {C:attention}text{} of',
            [3] = 'the {C:hearts}BOSS blind{}',
            [4] = '{C:inactive}(disable the boss blind){}'
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    use = function(self, card, area, copier)
        if G.GAME.blind.boss then
            if G.GAME.blind and G.GAME.blind.boss and not G.GAME.blind.disabled then G.GAME.blind:disable(); play_sound('timpani') end
        end
    end,
    can_use = function(self, card)
        return G.GAME.blind.boss
    end
}

--unico en ibis paint!.... no se si contar el de Aseprite
SMODS.Consumable {
    key = 'hr_filter',
    set = 'hr_tool',
    pos = {
        x = 0,
        y = 2
    },
    config = {
        extra = {
            cards_selected_value0 = 0,
            edit_count0 = 2
        }
    },
    loc_txt = {
        ['name'] = 'FILTER',
        ['text'] = {
            [1] = 'gives a random {C:dark_edition}Edition{}',
            [2] = 'to {C:attention}selected{} cards'
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.cards_selected_value0,
                self.config.extra.edit_count0
            }
        }
    end,
    use = function(self, card, area, copier)
        local used_card = copier or card
        if #G.hand.highlighted > card.ability.extra.cards_selected_value0 then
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
            local random_edition = SMODS.poll_edition({ key = 'random_edition', no_negative = true, guaranteed = true })
            if random_edition then G.hand.highlighted[i]:set_edition(random_edition, true) end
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
        return #G.hand.highlighted > card.ability.extra.cards_selected_value0
    end
}

--no sabia si contarlo como filtro o como algo unico, porque en ibis es distinto, al final opte por hacer esto
SMODS.Consumable {
    key = 'hr_invert',
    set = 'hr_tool',
    pos = {
        x = 1,
        y = 2
    },
    loc_txt = {
        ['name'] = 'INVERT',
        ['text'] = {
            [1] = 'makes a {C:attention}random{} {C:dark_edition}negative{} {C:attention}joker{}',
            [2] = 'whit the {C:purple}eternal stiker'
        }
    },
    cost = 10,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    use = function(self, card, area, copier)
        do
            local created_joker = true
            G.E_MANAGER:add_event(Event({
            func = function()
            local joker_card = SMODS.add_card({ set = 'Joker', edition = 'e_negative', stickers = { 'eternal' }, force_stickers = true })
            return true
            end
            }))
        end
    end,
    can_use = function(self, card)
        return true
    end
}

--una herramienta para los flojos pero inteligentes, no se a lo que me refiero
SMODS.Consumable {
    key = 'hr_fill',
    set = 'hr_tool',
    pos = {
        x = 2,
        y = 2
    },
    config = {
        extra = {
            cards_selected_value0 = 0,
            edit_count0 = 2
        }
    },
    loc_txt = {
        ['name'] = 'FILL',
        ['text'] = {
            [1] = 'set all {C:attention}selected cards{}',
            [2] = 'into a random {C:attention}suit{}'
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.cards_selected_value0,
                self.config.extra.edit_count0
            }
        }
    end,
    use = function(self, card, area, copier)
        local used_card = copier or card
        if #G.hand.highlighted > card.ability.extra.cards_selected_value0 then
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
            local _suit = pseudorandom_element(SMODS.Suits, 'random_suit')
            assert(SMODS.change_base(G.hand.highlighted[i], _suit.key))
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
        return #G.hand.highlighted > card.ability.extra.cards_selected_value0
    end
}

--importar desde la nube :u
SMODS.Consumable {
    key = 'hr_import',
    set = 'hr_tool',
    pos = {
        x = 3,
        y = 2
    },
    loc_txt = {
        ['name'] = 'IMPORT',
        ['text'] = {
            [1] = 'make the {C:attention}selected{} shop item',
            [2] = '{C:money}free{}'
        }
    },
    cost = 5,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',
    use = function(self, card, area, copier)
        local function get_selected_shop_card()
            if G.shop_jokers and G.shop_jokers.highlighted and #G.shop_jokers.highlighted > 0 then
                return G.shop_jokers.highlighted[1]
            end
            if G.shop_booster and G.shop_booster.highlighted and #G.shop_booster.highlighted > 0 then
                return G.shop_booster.highlighted[1]
            end
            if G.shop_vouchers and G.shop_vouchers.highlighted and #G.shop_vouchers.highlighted > 0 then
                return G.shop_vouchers.highlighted[1]
            end
            return nil
        end
        local shop_card = get_selected_shop_card()
        if not shop_card then
        end
        shop_card.ability.couponed = true
        shop_card.base_cost = 0
        shop_card.extra_cost = 0
        shop_card.cost = 0
        if shop_card.set_cost then
            shop_card:set_cost()
        end
    end,
    can_use = function(self, card)
        return (G.shop_jokers and G.shop_jokers.highlighted and #G.shop_jokers.highlighted > 0)
            or (G.shop_booster and G.shop_booster.highlighted and #G.shop_booster.highlighted > 0)
            or (G.shop_vouchers and G.shop_vouchers.highlighted and #G.shop_vouchers.highlighted > 0)
    end
}

--exportar tu arte da dinero? pues no veo el dinero en mis manos...
SMODS.Consumable {
    key = 'hr_export',
    set = 'hr_tool',
    pos = {
        x = 4,
        y = 2
    },
    config = {
        extra = {}
    },
    loc_txt = {
        ['name'] = 'EXPORT',
        ['text'] = {
            [1] = 'Select a Joker',
            [2] = '{C:hearts}destroy{} it and gain',
            [3] = '{X:money,C:white}X3{} its sell value'
        }
    },
    cost = 2,
    unlocked = true,
    discovered = true,
    atlas = 'HR_atlas',

    loc_vars = function(self, info_queue, card)
        return {
            vars = {}
        }
    end,

    can_use = function(self, card)
        if #G.jokers.highlighted ~= 1 then
            return false
        end

        local joker = G.jokers.highlighted[1]

        return joker
            and not SMODS.is_eternal(joker)
            and not joker.getting_sliced
    end,

    use = function(self, card, area, copier)

        local joker = G.jokers.highlighted[1]

        if not joker then
            return
        end

        local sell_value = joker.sell_cost or 0

        ease_dollars(sell_value * 3)

        joker.getting_sliced = true

        SMODS.destroy_cards(joker)
    end
}