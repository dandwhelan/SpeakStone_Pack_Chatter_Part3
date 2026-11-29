local addonName = ...

local voice = {
    races = {
        BE = "Blood Elf",
        Dc = "Dracthyr",
        Dr = "Draenei",
        To = "Tortollan",
        Tr = "Troll",
    },
    npc = {
        [259341] = "DcM",
        [259375] = "BEF",
        [259644] = "M",
        [259849] = "M",
        [260573] = "BEF",
        [260638] = "BEF",
        [260942] = "DcF",
        [261198] = "M",
        [261870] = "ToM",
        [262204] = "TrM",
        [262726] = "M",
        [262755] = "M",
        [262758] = "F",
        [262798] = "TrM",
        [262877] = "F",
        [262880] = "TrF",
        [263011] = "BEM",
        [263099] = "F",
        [263100] = "BEM",
        [263103] = "BEM",
        [263104] = "F",
        [263108] = "M",
        [263121] = "BEF",
        [263479] = "F",
        [263482] = "F",
        [263519] = "DrF",
        [263520] = "DrM",
        [263522] = "DrM",
        [263987] = "BEM",
        [263990] = "DrF",
        [264069] = "M",
        [264070] = "BEM",
        [264268] = "BEF",
        [264611] = "TrM",
        [265581] = "M",
        [265903] = "BEM",
        [265956] = "BEF",
        [266165] = "M",
        [266234] = "M",
        [268228] = "TrF",
        [268330] = "F",
        [269987] = "M",
        [272056] = "TrF",
        [275672] = "BEF",
        [276376] = "BEF",
        [276380] = "M",
    },
    quest = {
    },
}

-- SpeakStone_RegisterSoundPack is defined at the top of
-- the base addon's SpeakStone_Main.lua. If this pack loads
-- first, that global does not exist yet -- queue instead, and
-- the base addon drains the queue itself once it loads.
if SpeakStone_RegisterSoundPack then
    SpeakStone_RegisterSoundPack(addonName, SpeakStoneSoundLengths_Pack_Chatter_Part3, voice)
else
    SpeakStonePendingSoundPacks = SpeakStonePendingSoundPacks or {}
    table.insert(SpeakStonePendingSoundPacks,
        { name = addonName, index = SpeakStoneSoundLengths_Pack_Chatter_Part3, voice = voice })
end
