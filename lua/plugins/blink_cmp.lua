--[[
SPDX-License-Identifier: AGPL-3.0-or-later

Copyright © 2026 RemasteredArch

This file is part of nvim-config.

nvim-config is free software: you can redistribute it and/or modify it under
the terms of the GNU Affero General Public License as published by the Free
Software Foundation, either version 3 of the License, or (at your option) any
later version.

nvim-config is distributed in the hope that it will be useful, but WITHOUT ANY
WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A
PARTICULAR PURPOSE. See the GNU Affero General Public License for more details.

You should have received a copy of the GNU Affero General Public License along
with nvim-config. If not, see <https://www.gnu.org/licenses/>.
]]

--- @require "lazy"

--- @type LazyPluginSpec
return {
    "saghen/blink.cmp",
    version = "1.*",

    --- @module "blink.cmp"
    --- @type blink.cmp.Config
    opts = {
        keymap = require("config.keymap").blink_cmp(),
        appearance = {
            nerd_font_variant = "normal"
        },
        sources = {
            providers = {
                -- It's not clear to me what this is actually doing, but whatever.
                lazydev = {
                    name = "LazyDev",
                    module = "lazydev.integrations.blink",
                    score_offset = 100
                }
            }
        }
    }
}
