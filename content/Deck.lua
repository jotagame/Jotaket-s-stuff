SMODS.Atlas {
    key = "DK_atlas",
    path = "DK_Decks.png",
    px = 71,
    py = 95
}

SMODS.Back {
    key = "place_holder_deck",
    pos = {
        x = 0,
        y = 0
    },
    config = {
        extra = {
            create_consumable_count0 = 6
        }
    },
    loc_txt = {
        name = "Place holder deck",
        text = {
            "Start with {C:attention}6{} {C:dark_edition}Negative{} {C:inactive}TOOL{} cards"
        }
    },
    unlocked = true,
    discovered = true,
    atlas = "DK_atlas",
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.create_consumable_count0
            }
        }
    end,
    apply = function(self, back)
        local count = self.config.extra.create_consumable_count0
        delay(0.4)
        G.E_MANAGER:add_event(Event({
            func = function()
                for i = 1, count do
                    SMODS.add_card({
                        area = G.consumeables,
                        edition = 'e_negative',
                        set = 'hr_tool'
                    })
                end
                return true
            end
        }))
    end
}

SMODS.Back {
    key = 'dk_blueprint',
    pos = {
        x = 1,
        y = 0
    },
    loc_txt = {
        ['name'] = 'Blueprint Deck',
        ['text'] = {
            [1] = 'start with 4 {C:legendary}eternal{} {C:planet}Blueprints{}'
        }
    },
    unlocked = true,
    discovered = true,
    atlas = 'DK_atlas',
    apply = function(self, back)
        local card = back
        local context = {}
        do
            local created_joker = true
            G.E_MANAGER:add_event(Event({
                func = function()
                    for i = 1, 4 do
                        SMODS.add_card({
                            set = 'Joker',
                            key = 'j_blueprint',
                            stickers = { 'eternal' },
                            force_stickers = true
                        })
                    end
                    return true
                end
            }))
        end
    end
}

SMODS.Back {
    key = 'the_godly_deck',
    pos = {
        x = 2,
        y = 0
    },
    config = {
        extra = {
            starting_dollars0 = 30,
            item_rate0 = 0.25,
            item_rate1 = 0.25,
            item_rate2 = 0.25,
            item_rate3 = 0.25
        },
        vouchers = { 'v_glow_up' }
    },
    loc_txt = {
        ['name'] = 'THE GODLY DECK',
        ['text'] = {
            [1] = 'makes the run of your',
            [2] = '{C:money,s:2.5}DREAMS{}'
        }
    },
    unlocked = true,
    discovered = true,
    atlas = 'DK_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.starting_dollars0,
                self.config.extra.item_rate0,
                self.config.extra.item_rate1,
                self.config.extra.item_rate2,
                self.config.extra.item_rate3
            }
        }
    end,
    apply = function(self, back)
        local card = back
        local context = {}
        do
            G.GAME.starting_params.dollars = self.config.extra.starting_dollars0
            G.GAME.common_rate = self.config.extra.item_rate0
            G.GAME.uncommon_rate = self.config.extra.item_rate1
            G.GAME.rare_rate = self.config.extra.item_rate2
            G.GAME.legendary_rate = self.config.extra.item_rate3
            G.E_MANAGER:add_event(Event({
                func = function()
                    for _, v in pairs(G.playing_cards) do
                            v:set_ability(G.P_CENTERS['m_steel'])
                            v:set_seal('Red', true, true)
                            v:set_edition('e_polychrome', true, true)
                            SMODS.change_base(v, 'Hearts')
                            SMODS.change_base(v, nil, 'King')
                    end
                    G.GAME.starting_deck_size = #G.playing_cards
                    return true
                end
            }))
        end
    end
}