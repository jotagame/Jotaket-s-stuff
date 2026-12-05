SMODS.Atlas {
    key = "VC_atlas",
    path = "VC_Vouchers.png",
    px = 71,
    py = 95
}
--esto es para modificar el peso de los jokers con "contestant" tag:
local jks_old_get_weight_of_object = SMODS.get_weight_of_object
function SMODS.get_weight_of_object(obj, opt_weight, args)
    local weight, modified_weight = jks_old_get_weight_of_object(obj, opt_weight, args)
    if obj and obj.set == 'Joker'
    and G.GAME
    and G.GAME.jks_contestant_shop_rate then
        if obj.tags then
            for _, tag in ipairs(obj.tags) do
                if tag == 'contestant' then
                    modified_weight = modified_weight * G.GAME.jks_contestant_shop_rate
                    break
                end
            end
        end
    end

    return weight, modified_weight
end
--y esto es para que no ocupen joker slots:
local jks_old_count_property = CardArea.count_property
function CardArea:count_property(property)
    local value = jks_old_count_property(self, property)
    if property == 'extra_slots_used'
    and self.config
    and self.config.type == 'joker'
    and G.GAME
    and G.GAME.jks_contestants_free_slots then
        for _, joker in ipairs(self.cards) do
            if joker.config
            and joker.config.center
            and joker.config.center.tags then
                for _, tag in ipairs(joker.config.center.tags) do
                    if tag == 'contestant' then
                        value = value - 1
                        break
                    end
                end
            end
        end
    end
    return value
end


SMODS.Voucher {
    key = 'tool_voucher',
    pos = {
        x = 0,
        y = 1
    },
    config = {
        extra = { item_rate0 = 3 }
    },
    loc_txt = {
        ['name'] = 'TOOL voucher',
        ['text'] = {
            [1] = '{C:inactive}TOOL{} cards are {C:spades}x3{} times',
            [2] = 'more common on the {C:attention}shop{}'
        },
        ['unlock'] = {
            [1] = 'No description'
        }
    },
    cost = 10,
    unlocked = true,
    discovered = true,
    atlas = 'VC_atlas',
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.item_rate0
            }
        }
    end,
    redeem = function(self, card)
        do
            G.GAME.hr_tool_rate = G.GAME.hr_tool_rate * card.ability.extra.item_rate0
        end
    end
}

SMODS.Voucher {
    key = 'downland_voucher',
    pos = {
        x = 0,
        y = 0
    },
    soul_pos = {
        x = 1,
        y = 0
    },

    config = {
        extra = {
            numerator_0 = 1,
            odds_0 = 5
        }
    },

    loc_txt = {
        ['name'] = 'DOWNLAND voucher',
        ['text'] = {
            [1] = '{C:green}#1# in #2#{} chance to create',
            [2] = 'a {C:inactive}Tool{} Tag when a',
            [3] = '{C:attention}Blind{} is selected'
        },
        ['unlock'] = {
            [1] = 'No description'
        }
    },

    cost = 10,
    unlocked = true,
    discovered = true,

    requires = {
        'v_tool_voucher'
    },

    atlas = 'VC_atlas',

    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(
            card,
            self.config.extra.numerator_0,
            self.config.extra.odds_0,
            'v_JKS_downland_voucher'
        )

        return {
            vars = {
                numerator,
                denominator
            }
        }
    end,

    calculate = function(self, card, context)

        if context.setting_blind then

            if SMODS.pseudorandom_probability(
                card,
                'group0',
                card.ability.extra.numerator_0,
                card.ability.extra.odds_0,
                'v_JKS_downland_voucher',
                false
            ) then

                add_tag(Tag("tag_JKS_hr_tool_tag"))

                return {
                    message = "Tool Tag!",
                    colour = G.C.GREEN
                }
            end
        end
    end
}

SMODS.Voucher {
    key = 'new_contestants_portal',
    pos = {
        x = 1,
        y = 1
    },
    loc_txt = {
        ['name'] = 'New contestants portal',
        ['text'] = {
            [1] = '{C:attention}"contestants"{} are {X:attention,C:white}X3{} more',
            [2] = 'common to appear in the {C:money}shop{}'
        },
        ['unlock'] = {
            [1] = 'No description'
        }
    },
    cost = 10,
    unlocked = true,
    discovered = true,
    atlas = 'VC_atlas',
    redeem = function(self, card)
        G.GAME.jks_contestant_shop_rate = 3
    end,
    draw = function(self, card, layer)
        if (layer == 'card' or layer == 'both')
        and card.sprite_facing == 'front'
        and (card.config.center.discovered or card.bypass_discovery_center) then
            card.children.center:draw_shader('voucher', nil, card.ARGS.send_to_shader)
        end
    end
}

SMODS.Voucher {
    key = 'bpud_portal',
    pos = {
        x = 2,
        y = 1
    },
    loc_txt = {
        ['name'] = 'BPUD\'s portal',
        ['text'] = {
            [1] = '{C:attention}"contestant"{} jokers {C:dark_edition}no longer{}',
            [2] = 'occupy a {C:attention}joker slot{}'
        },
        ['unlock'] = {
            [1] = 'No description'
        }
    },
    cost = 10,
    unlocked = true,
    discovered = true,
    requires = { 'v_new_contestants_portal' },
    atlas = 'VC_atlas',
    redeem = function(self, card)
        G.GAME.jks_contestants_free_slots = true
    end,
    draw = function(self, card, layer)
        if (layer == 'card' or layer == 'both')
        and card.sprite_facing == 'front'
        and (card.config.center.discovered or card.bypass_discovery_center) then
            card.children.center:draw_shader('voucher', nil, card.ARGS.send_to_shader)
        end
    end
}