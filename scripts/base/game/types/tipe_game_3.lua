-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 OpenLF2 contributors

-- Tipe game 3: LF2 Darkfiren (data/system.dat and data/resource.dat). Only what differs from the shared settings of
-- base/game/tipe_game.lua.
return {
    id = 3,
    kind = "darkfiren",
    name = "LF2 Darkfiren",
    settings = {
        compact_sheet = true,  -- the compact recording sheet of the Darkfiren pack
        center_face_pictures = false,  -- as before: the pictures stay at the corner of the face box
    },
}
