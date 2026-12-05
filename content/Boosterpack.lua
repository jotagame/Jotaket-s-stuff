SMODS.Atlas {
    key = "BP_atlas",
    path = "BP_boosterpacks.png",
    px = 71,
    py = 95
}

--pense que costaria con los boosterpacks pero al final fue facil, gracias Grace balatro por ser una referencia en tu codigo!
SMODS.Booster {
    key = "bp_editor",
    atlas = "BP_atlas",
    pos = { x = 0, y = 0 },
    config = { choose = 1, extra = 3 },
    loc_txt = {
        name = "Editor pack",
        text = {
            "Choose {C:attention}1 of 3{}",
            "{C:inactive}tools{} cards"
        }
    },
    draw_hand = false,
    select_card = "consumeables",
    group_key = "hr_tool",
    weight = 2,
    kind = "Tools pack",
    create_card = function(self, card, i)
        return {
            set = "hr_tool",
            area = G.pack_cards,
            skip_materialize = true,
            soulable = false
        }
    end,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                math.min(
                    card.ability.choose + (G.GAME.modifiers.booster_choice_mod or 0),
                    math.max(1, card.ability.extra + (G.GAME.modifiers.booster_size_mod or 0))
                ),
                math.max(1, card.ability.extra + (G.GAME.modifiers.booster_size_mod or 0))
            }
        }
    end
}

--este seria como el jumbo
SMODS.Booster {
    key = "bp_canvas",
    atlas = "BP_atlas",
    pos = { x = 1, y = 0 },
    config = { choose = 1, extra = 5 },
    loc_txt = {
        name = "Canva pack",
        text = {
            "Choose {C:attention}1 of 5{}",
            "{C:inactive}tools{} cards"
        }
    },
    draw_hand = false,
    select_card = "consumeables",
    group_key = "hr_tool",
    weight = 1,5,
    kind = "Tools pack",
    create_card = function(self, card, i)
        return {
            set = "hr_tool",
            area = G.pack_cards,
            skip_materialize = true,
            soulable = false
        }
    end,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                math.min(
                    card.ability.choose + (G.GAME.modifiers.booster_choice_mod or 0),
                    math.max(1, card.ability.extra + (G.GAME.modifiers.booster_size_mod or 0))
                ),
                math.max(1, card.ability.extra + (G.GAME.modifiers.booster_size_mod or 0))
            }
        }
    end
}

--y este el mega
SMODS.Booster {
    key = "bp_program",
    atlas = "BP_atlas",
    pos = { x = 2, y = 0 },
    config = { choose = 2, extra = 5 },
    loc_txt = {
        name = "Program pack",
        text = {
            "Choose {C:attention}2 of 5{}",
            "{C:inactive}tools{} cards"
        }
    },
    draw_hand = false,
    select_card = "consumeables",
    group_key = "hr_tool",
    weight = 1,
    kind = "Tools pack",
    create_card = function(self, card, i)
        return {
            set = "hr_tool",
            area = G.pack_cards,
            skip_materialize = true,
            soulable = false
        }
    end,
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                math.min(
                    card.ability.choose + (G.GAME.modifiers.booster_choice_mod or 0),
                    math.max(1, card.ability.extra + (G.GAME.modifiers.booster_size_mod or 0))
                ),
                math.max(1, card.ability.extra + (G.GAME.modifiers.booster_size_mod or 0))
            }
        }
    end
}