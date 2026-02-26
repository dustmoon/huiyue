-- 神龟：当你受到伤害时，你可以进行一次判定，如果是红色，你免疫这次伤害，并获得亮出的牌和对你造成伤害的牌；如果是黑色，你可以选择一名其他角色也受到相同的伤害。

local hui__shengui = fk.CreateSkill{
    name = "hui__shengui",
}

Fk:loadTranslationTable{
    ["hui__shengui"] = "神龟",
    [":hui__shengui"] = "当你受到伤害时，你可以进行一次判定，如果是红色，你免疫这次伤害，并获得亮出的牌和对你造成伤害的牌；如果是黑色，你可以选择一名其他角色也受到相同的伤害。",
    ["#hui__shengui-choose"] = "神龟：你可以进行一次判定，若为红色，免疫伤害并获得牌；若为黑色，转移伤害",
    ["$hui__shengui1"] = "神龟通灵，护我其身！",
    ["$hui__shengui2"] = "此乃天意乎？",
}

hui__shengui:addEffect(fk.Damaged, {
    anim_type = "defensive",
    can_trigger = function(self, event, target, player, data)
        return target == player and player:hasSkill(hui__shengui.name) and not player.dead
    end,
    on_cost = function(self, event, target, player, data)
        local room = player.room
        -- 询问玩家是否发动技能
        if room:askToSkillInvoke(player, {
            skill_name = hui__shengui.name,
            prompt = "#hui__shengui-choose"
        }) then
            return true
        end
    end,
    on_use = function(self, event, target, player, data)
        local room = player.room

        -- 进行判定
        local judge = {
            who = player,
            pattern = {
                [".|.|red"] = {"good"},
                ["else"] = {"bad"},
            },
            reason = hui__shengui.name,
        }
        room:judge(judge) ---@cast judge JudgeData

        -- 显示判定牌给所有玩家
        room:showCards({judge.card}, player)

        -- 判断花色颜色
        local color = judge.card.color

        if color == Card.Red then
            -- 红色：免疫伤害，获得判定牌和造成伤害的牌
            player:broadcastSkillInvoke(hui__shengui.name, 1)

            -- 获得判定牌（从判定区移到玩家手牌）
            room:moveCardTo({judge.card}, Card.PlayerHand, player, fk.ReasonJustMove, hui__shengui.name, nil, false, player)

            -- 获得造成伤害的牌（如果存在）
            if data.card and data.card.id then
                local damageCardId = data.card.id
                local cardArea = room:getCardArea(damageCardId)
                if cardArea == Card.Processing or cardArea == Card.PlayerHand then
                    room:moveCardTo({damageCardId}, Card.PlayerHand, player, fk.ReasonJustMove, hui__shengui.name, nil, false, player)
                end
            end
        else
            -- 黑色：选择一名其他角色也受到相同的伤害
            player:broadcastSkillInvoke(hui__shengui.name, 2)

            -- 选择目标
            local tos = room:askToChoosePlayers(player, {
                min_num = 1,
                max_num = 1,
                targets = room:getOtherPlayers(player, false),
                skill_name = hui__shengui.name,
                prompt = "#hui__shengui-choose-target",
                cancelable = true,
            })

            local to = tos[1]
            if to and not to.dead then
                -- 对选中的角色造成相同的伤害
                room:damage{
                    from = data.from,
                    to = to,
                    damage = data.damage,
                    damageType = data.damageType,
                    skillName = hui__shengui.name,
                    chain = data.chain,
                    card = data.card,
                }
            end
        end
    end,
})

-- AI 逻辑
hui__shengui:addAI(Fk.Ltk.AI.newInvokeStrategy{
    think = function(self, ai)
        -- 简单 AI：总是发动
        return true
    end,
})

return hui__shengui
