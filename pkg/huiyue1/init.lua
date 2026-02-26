local extension = Package:new("huiyue1")
extension.extensionName = "huiyue"

-- 加载技能
extension:loadSkillSkelsByPath("./packages/huiyue/pkg/huiyue1/skills")

Fk:loadTranslationTable{
    ["huiyue1"] = "灰月壹",
}

-- 灰曹操
General:new(extension, "hui__caocao", "wei", 3):addSkills { "hui__shengui", "hui__tengshe" }
Fk:loadTranslationTable{
    ["hui__caocao"] = "曹操",
    ["#hui__caocao"] = "浊世枭雄",
    ["illustrator:hui__caocao"] = "待补充",
    ["cv:hui__caocao"] = "待补充",

    -- 阵亡语音
    ["~hui__caocao"] = "神龟虽寿，犹有竟时……",

    -- 技能翻译
    ["hui__shengui"] = "神龟",
    [":hui__shengui"] = "当你受到伤害时，你可以亮出牌堆上的一张牌，如果是红色，你免疫这次伤害，并获得亮出的牌和对你造成伤害的牌；如果是黑色，你可以选择一名其他角色也受到相同的伤害。",

    ["hui__tengshe"] = "腾蛇",
    [":hui__tengshe"] = "出牌阶段限一次，你可以亮出牌堆上的一张牌，如果是红色，你摸两张牌，并对自己造成一点伤害；如果是黑色，你可以弃置任一其他角色一张牌。",

    ["#hui__shengui-choose"] = "神龟：你可以亮出牌堆顶的一张牌，若为红色，免疫伤害并获得牌；若为黑色，转移伤害",
    ["#hui__shengui-choose-target"] = "神龟：选择一名其他角色承受伤害",
    ["#hui__tengshe-choose"] = "腾蛇：你可以亮出牌堆顶的一张牌，若为红色，摸两张牌并自损；若为黑色，弃置一名角色一张牌",
    ["#hui__tengshe-target"] = "腾蛇：选择一名其他角色",
    ["#hui__tengshe-discard"] = "腾蛇：选择要弃置的牌",
}

return extension
