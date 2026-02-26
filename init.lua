-- SPDX-License-Identifier: GPL-3.0-or-later

local prefix = "packages.huiyue.pkg."

-- 灰月包第一个扩展：灰月壹
local huiyue1 = require(prefix.."huiyue1")

Fk:loadTranslationTable{ ["huiyue"] = "灰月包" }

return {
    huiyue1,
}
