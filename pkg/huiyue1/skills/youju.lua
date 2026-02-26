-- 诱据（觉醒技）：当你造成火属性伤害时，若你的手牌数多于你的体力值，你须自减一点体力上限，摸两张牌，并永久获得技能"联袭"。

local hui__youju = fk.CreateSkill{
    name = "hui__youju",
    -- 标记：是否已觉醒
    -- _hui__youju_awakened: 1 = 已觉醒，0 or nil = 未觉醒
}

Fk:loadTranslationTable{
    ["hui__youju"] = "诱据",
    [":hui__youju"] = "当你造成火属性伤害时，若你的手牌数多于你的体力值，你须自减一点体力上限，摸两张牌，并永久获得技能'联袭'。",
    ["#hui__youju-awake"] = "诱据：觉醒时机，是否立即觉醒？",
    ["$hui__youju1"] = "时机已到，就此觉醒！",
    ["$hui__youju2"] = "联营破敌，在此一举！",
    ["#hui__youju-awaken"] = "诱据觉醒！",
}

-- 觉醒技逻辑
hui__youju:addEffect(fk.DealDamage, {
    anim_type = "awake",
    can_trigger = function(self, event, target, player, data)
        -- 检查是否已觉醒
        if player:getMark("_hui__youju_awakened") > 0 then
            return false
        end
        -- 检查是否造成火属性伤害
        if data.damageType ~= fk.FireDamage then
            return false
        end
        -- 检查手牌数是否多于体力值
        if #player.handcards <= player.hp then
            return false
        end
        -- 检查是否还有体力上限
        if player.max_hp <= 1 then
            return false
        end
        return player:hasSkill(hui__youju.name) and not player.dead
    end,
    on_cost = function(self, event, target, player, data)
        local room = player.room
        -- 觉醒技强制发动
        return true
    end,
    on_use = function(self, event, target, player, data)
        local room = player.room
        player:broadcastSkillInvoke(hui__youju.name, 1)

        -- 自减一点体力上限
        room:loseMaxHp(player, 1, hui__youju.name)

        -- 摸两张牌
        player:drawCards(2, hui__youju.name)

        -- 标记已觉醒
        room:addPlayerMark(player, "_hui__youju_awakened", 1)

        -- 获得技能"联袭"
        room:handleAddLoseSkills(player, "hui__lianxi", nil, nil, true)

        -- 播放觉醒语音
        player:broadcastSkillInvoke(hui__youju.name, 2)
    end,
})

return hui__youju
