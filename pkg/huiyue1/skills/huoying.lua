-- 火营：你可以将红色【杀】转化为火【杀】使用。当你使用"火营"转化的火【杀】造成伤害时，你摸一张牌，且该【杀】不被计入本回合使用次数限制。

local hui__huoying = fk.CreateSkill{
    name = "hui__huoying",
}

Fk:loadTranslationTable{
    ["hui__huoying"] = "火营",
    [":hui__huoying"] = "你可以将红色【杀】转化为火【杀】使用。当你使用"火营"转化的火【杀】造成伤害时，你摸一张牌，且该【杀】不被计入本回合使用次数限制。",
    ["#hui__huoying-fire"] = "火营：将此【杀】作为火【杀】使用",
    ["$hui__huoying1"] = "火烧连营，就此一举！",
    ["$hui__huoying2"] = "助我以火破敌！",
}

-- 转换技能：将红色杀转化为火杀
hui__huoying:addSkillFilter(function(player, card)
    return card.name == "slash" and card.color == Card.Red
end)

-- 视为使用火杀
hui__huoying:addViewSkill(function(player, card)
    if card.name == "slash" and card.color == Card.Red then
        return {name = "fire_slash", subcards = {card.id}}
    end
end)

-- 造成伤害后摸牌
hui__huoying:addEffect(fk.DealDamage, {
    anim_type = "drawcard",
    can_trigger = function(self, event, target, player, data)
        return player:hasSkill(hui__huoying.name)
            and data.card
            and data.card.name == "fire_slash"
            and data.from == player
            and not player.dead
    end,
    on_cost = Util.TrueFunc,
    on_use = function(self, event, target, player, data)
        player:broadcastSkillInvoke(hui__huoying.name, 1)
        player:drawCards(1, hui__huoying.name)
    end,
})

-- AI 逻辑
hui__huoying:addAI(Fk.Ltk.AI.newViewSkill{
    think = function(self, ai, card)
        if card.name == "slash" and card.color == Card.Red then
            return {name = "fire_slash", subcards = {card.id}}
        end
    end,
})

return hui__huoying
