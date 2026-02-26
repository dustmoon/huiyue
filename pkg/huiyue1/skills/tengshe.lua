-- 腾蛇：出牌阶段限一次，你可以亮出牌堆上的一张牌，如果是红色，你摸两张牌，并对自己造成一点伤害；如果是黑色，你可以弃置任一其他角色一张牌。

local hui__tengshe = fk.CreateSkill{
    name = "hui__tengshe",
}

Fk:loadTranslationTable{
    ["hui__tengshe"] = "腾蛇",
    [":hui__tengshe"] = "出牌阶段限一次，你可以亮出牌堆上的一张牌，如果是红色，你摸两张牌，并对自己造成一点伤害；如果是黑色，你可以弃置任一其他角色一张牌。",
    ["#hui__tengshe-choose"] = "腾蛇：你可以亮出牌堆顶的一张牌，若为红色，摸两张牌并自损；若为黑色，弃置一名角色一张牌",
    ["#hui__tengshe-target"] = "腾蛇：选择一名其他角色",
    ["#hui__tengshe-discard"] = "腾蛇：选择要弃置的牌",
    ["$hui__tengshe1"] = "腾蛇乘风，纵横天地！",
    ["$hui__tengshe2"] = "尔等，皆成灰土！",
}

-- 主动技能效果
hui__tengshe:addEffect("active", {
    anim_type = "offensive",
    prompt = "#hui__tengshe-choose",
    card_filter = Util.FalseFunc,
    on_use = function(self, room, effect)
        local player = effect.from

        -- 亮出牌堆顶的一张牌
        local cardId = room:getNCards(1)[1]
        local card = Fk:getCardById(cardId)

        -- 显示这张牌给所有玩家
        room:revealCards{cardId, reason = hui__tengshe.name}

        -- 判断花色颜色
        local color = card.color

        if color == Card.Red then
            -- 红色：摸两张牌，对自己造成一点伤害
            room:broadcastSkillInvoke(hui__tengshe.name, 1)

            -- 摸两张牌
            player:drawCards(2, hui__tengshe.name)

            -- 对自己造成一点伤害
            room:loseHp(player, 1, hui__tengshe.name)
        else
            -- 黑色：弃置任一其他角色一张牌
            room:broadcastSkillInvoke(hui__tengshe.name, 2)

            -- 选择目标
            local tos = room:askToChoosePlayers(player, {
                min_num = 1,
                max_num = 1,
                targets = room:getOtherPlayers(player, false),
                skill_name = hui__tengshe.name,
                prompt = "#hui__tengshe-target",
                cancelable = true,
            })

            if #tos > 0 then
                local to = tos[1]
                if to and not to.dead and not to:isKongcheng() then
                    -- 选择要弃置的牌
                    local cards = room:askToChooseCards(player, {
                        min_num = 1,
                        max_num = 1,
                        player = to,
                        pattern = ".|.|.|.|.|hand,equip,judge",
                        skill_name = hui__tengshe.name,
                        prompt = "#hui__tengshe-discard::" .. to.id,
                    })

                    if #cards > 0 then
                        room:throwCard(cards, hui__tengshe.name, to, player)
                    end
                end
            end
        end
    end,
})

-- AI 逻辑 - 出牌阶段主动技能
hui__tengshe:addAI(Fk.Ltk.AI.newActiveStrategy{
    think = function(self, ai)
        -- 简单 AI：总是发动
        return {
            card = { skill = hui__tengshe.name, subcards = {} },
        }, 100
    end,
})

return hui__tengshe
