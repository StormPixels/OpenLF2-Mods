-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 OpenLF2 contributors

-- Tipe game 2: LF2 original + mod (the original engine layout with other data or another executable: NTSD, fan mods).
-- Only what differs from the shared settings of base/game/tipe_game.lua.
return {
    id = 2,
    kind = "modded",
    name = "LF2 original + mod",
    settings = {
        menu_back_blocks = false,  -- system.dat's <menu_back_N> is not read: the menu picture stays at the left edge
        menu_back_left = true,  -- the screens' own menu picture sits at the viewport's left edge, not centred
    },  -- otherwise the shared settings: vanilla recording sheet, tall backgrounds use 730
}
