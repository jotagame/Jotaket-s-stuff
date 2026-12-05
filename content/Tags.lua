SMODS.Atlas {
    key = "TG_atlas",
    path = "TG_Tags.png",
    px = 68,
    py = 68
}

SMODS.Tag {
    key = "hr_tool_tag",

    atlas = "TG_atlas",
    pos = { x = 0, y = 0 },

    loc_txt = {
        ['name'] = 'Tool Tag',
        ['text'] = {
            [1] = 'Gain a random',
            [2] = '{C:inactive}Tool{} card'
        }
    },

    discovered = true,
    unlocked = true,

    apply = function(self, tag, context)

        if context.type ~= "new_blind_choice" then
            return
        end

        local lock = tag.ID
        G.CONTROLLER.locks[lock] = true

        tag:yep('+', G.C.SECONDARY_SET.Spectral, function()

            SMODS.add_card{
                set = "hr_tool",
                area = G.consumeables,
                key_append = "hr_tool_tag"
            }

            G.CONTROLLER.locks[lock] = nil
            return true
        end)

        tag.triggered = true

        return true
    end
}

