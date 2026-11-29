-- Long clips stored as parts cut at sentence pauses (tools/chunk_pack_clips.py, docs/clip_chunks.md).
-- C[clip] = start of part 2, 3, ... in 1/100 seconds; the files are <clip>_c1.ogg .. _cN.ogg. The base
-- add-on (6.1.1+) plays them back to back, and Resume starts the part it was paused in.
local addonName = ...
local C = {
["npc259341_gossip1"]="1399,2525",
["npc259849_gossip1"]="1042",
["npc260687_gossip1"]="1319",
["npc260687_gossip2"]="945,2169",
["npc260687_gossip3"]="999,2154",
["npc260687_gossip4"]="997",
["npc260687_gossip5"]="1128",
["npc260687_gossip6"]="1448",
["npc261198_gossip2"]="1464,2894",
["npc261472_gossip2"]="1463,2934",
["npc261472_gossip3"]="1487,2588",
["npc261474_gossip2"]="1489,2780",
["npc261870_gossip2"]="1347,2069,3322",
["npc261870_gossip3"]="1262,2245,3433",
["npc261870_gossip4"]="1324,2743",
["npc262518_gossip1"]="1411",
["npc263121_gossip3"]="649,1537",
["npc263479_gossip2"]="722,2004,2727",
["npc263482_gossip1"]="1097",
["npc263519_gossip2"]="1449",
["npc263522_gossip2"]="956",
["npc263522_gossip4"]="1381",
["npc264009_gossip4"]="1435,2784",
["npc264009_gossip5"]="1499,2904",
["npc264009_gossip7"]="1443",
["npc264069_gossip1"]="1443",
["npc264070_gossip1"]="1283",
["npc264337_gossip2"]="1388,2822",
["npc265956_gossip1"]="1437",
["npc265956_gossip2"]="1494",
["npc266528_gossip1"]="1343",
["npc266528_gossip1_m"]="1420",
["npc266528_gossip2_m"]="1211",
["npc267923_gossip1"]="1463",
["npc267923_gossip2"]="1277,2409,3538",
["npc267923_gossip3"]="1262,2515",
["npc267923_gossip4"]="1243",
["npc267923_gossip5"]="1047,2369",
["npc267923_gossip6"]="1113,1926,3156",
["npc267923_gossip7"]="1381,2705",
["npc268107_gossip1"]="1492",
["npc268107_gossip2"]="1386,2831,4076",
["npc268107_gossip4"]="1412,2574,3996",
["npc268330_gossip1"]="1309",
["npc268330_gossip2"]="1489",
["npc270705_gossip1"]="953,2001,2782",
}
if SpeakStone_RegisterClipChunks then
    SpeakStone_RegisterClipChunks(addonName, C, 100)
else
    SpeakStonePendingClipChunks = SpeakStonePendingClipChunks or {}
    table.insert(SpeakStonePendingClipChunks, { name = addonName, chunks = C, unit = 100 })
end
