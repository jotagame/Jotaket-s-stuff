JKS = SMODS.current_mod

JKS.config = {
    enable_wipntest_things = true,
    custom_logo = true,
    place_holders = true
}

function SMODS.current_mod.config_tab()
    return {
        n = G.UIT.ROOT,
        config = {align = "cm", padding = 0.1},
        nodes = {
            {
                n = G.UIT.R,
                config = {align = "cm", padding = 0.05},
                nodes = {
                    {
                        n = G.UIT.T,
                        config = {
                            text = "Restart the game to apply changes",
                            colour = G.C.RED,
                            scale = 0.35
                        }
                    }
                }
            },
            create_toggle({
                label = "WIP/TEST features",
                ref_table = JKS.config,
                ref_value = "enable_wipntest_things"
            }),
            create_toggle({
                label = "custom logo",
                ref_table = JKS.config,
                ref_value = "custom_logo"
            }),
            create_toggle({
                label = "PlaceHolders",
                ref_table = JKS.config,
                ref_value = "place_holders"
            })
        }
    }
end