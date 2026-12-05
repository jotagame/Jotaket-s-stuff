local mod = SMODS.current_mod

local NFS = require("nativefs")
to_big = to_big or function(a) return a end
lenient_bignum = lenient_bignum or function(a) return a end
JF_GLOBALS = JF_GLOBALS or {}

if JKS.config.custom_logo then
    SMODS.Atlas({
        key = "balatro",
        path = "balatro.png",
        px = 333,
        py = 216,
        prefix_config = { key = false },
        atlas_table = "ASSET_ATLAS"
    })
end

SMODS.load_file("content/Jokers.lua")()
SMODS.load_file("content/Concursantes.lua")()
SMODS.load_file("content/enchantments.lua")()
SMODS.load_file("content/consumibles.lua")()
SMODS.load_file("content/Herramienta.lua")()
SMODS.load_file("content/Seals.lua")()
SMODS.load_file("content/Boosterpack.lua")()
SMODS.load_file("content/Editions.lua")()
SMODS.load_file("content/Vouchers.lua")()
SMODS.load_file("content/Tags.lua")()
SMODS.load_file("content/Deck.lua")()
if JKS.config.enable_wipntest_things then 
    SMODS.load_file("content/Coronado.lua")()
end