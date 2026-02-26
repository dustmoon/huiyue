-- 联袭：每当你造成一次非火属性伤害时，你可以摸一张牌。

local hui__lianxi = fk.CreateSkill{
    name = "hui__lianxi",
}

Fk:loadTranslationTable{
    ["hui__lianxi"] = "联袭",
    [":hui__lianxi"] = "每当你造成一次非火属性伤害时，你可以摸一张牌。",
    ["#hui__lianxi-trigger"] = "联袭：是否摸一张牌？",
    ["$hui__lianxi1"] = "连环计成，敌阵可破！",
    ["$hui__lianxi2"] = "此乃联营之功！",
}

-- 造成伤害后摸牌
hui__lianxi:addEffect(fk.DealDamage, {
    anim_type = "drawcard",
    can_trigger = function(self, event, target, player, data)
        -- 检查是否是非火属性伤害
        if data.damageType == fk.FireDamage then
            return false
        end
        -- 检查是否是自己造成的伤害
        if data.from ~= player then
            return false
        end
        return player:hasSkill(hui__lianxi.name) and not player.dead
    end,
    on_cost = function(self, event, target, player, data)
        local room = player.room
        -- 询问玩家是否发动技能
        if room:askToSkillInvoke(player, {
            skill_name = hui__lianxi.name,
            prompt = "#hui__lianxi-trigger",
        }) then
            return true
        end
    end,
    on_use = function(self, event, target, player, data)
        player:broadcastSkillInvoke(hui__lianxi.name, 1)
        player:drawCards(1, hui__lianxi.name)
    end,
})

-- AI 逻辑
hui__lianxi:addAI(Fk.Ltk.AI.newInvokeStrategy{
    think = function(self, ai)
        -- 简单 AI：总是发动
        return true
    end,
})

return hui__lianxi
