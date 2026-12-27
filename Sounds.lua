-- Sounds: the in-game sounds offered for warnings. Saved settings store the key, not the sound ID.
local _, ns = ...

ns.SILENT = "NONE"
ns.LOUD_COMBO = "RAID_WARNING_AND_ALARM"

-- Keys are Blizzard's own SOUNDKIT names unless `kits` lists the sounds to play together.
local tones = {
    { key = ns.SILENT, label = "None (silent)", kits = {} },
    -- Soft
    { key = "TELL_MESSAGE", label = "Whisper" },
    { key = "MAP_PING", label = "Map ping" },
    { key = "UI_BNET_TOAST", label = "Friend online" },
    { key = "AUCTION_WINDOW_OPEN", label = "Auction house open" },
    { key = "LOOT_WINDOW_COIN_SOUND", label = "Coins" },
    { key = "IG_QUEST_LIST_COMPLETE", label = "Quest complete" },
    { key = "GM_CHAT_WARNING", label = "GM message" },
    -- Loud
    { key = "READY_CHECK", label = "Ready check" },
    { key = "RAID_WARNING", label = "Raid warning" },
    { key = "RAID_BOSS_EMOTE_WARNING", label = "Boss emote" },
    { key = "UI_RAID_BOSS_WHISPER_WARNING", label = "Boss whisper" },
    { key = "ALARM_CLOCK_WARNING_1", label = "Alarm clock 1" },
    { key = "ALARM_CLOCK_WARNING_2", label = "Alarm clock 2" },
    { key = "ALARM_CLOCK_WARNING_3", label = "Alarm clock 3" },
    { key = "PVP_ENTER_QUEUE", label = "Battleground queue joined" },
    { key = "PVP_THROUGH_QUEUE", label = "Battleground ready" },
    { key = "UI_BATTLEGROUND_COUNTDOWN_FINISHED", label = "Battleground start" },
    { key = "UI_GARRISON_TOAST_INVASION_ALERT", label = "Invasion alert" },
    { key = ns.LOUD_COMBO, label = "Raid warning + alarm clock", kits = { "RAID_WARNING", "ALARM_CLOCK_WARNING_3" } },
}

local tonesByKey = {}
for _, tone in ipairs(tones) do
    tone.kits = tone.kits or { tone.key }
    tonesByKey[tone.key] = tone
end

function ns.PlayTone(key)
    local tone = tonesByKey[key]
    if not tone then return end
    for _, kit in ipairs(tone.kits) do
        if SOUNDKIT[kit] then PlaySound(SOUNDKIT[kit]) end
    end
end

-- Dropdown contents; leaves out any sound this game version doesn't have.
function ns.GetToneOptions()
    local container = Settings.CreateControlTextContainer()
    for _, tone in ipairs(tones) do
        local available = true
        for _, kit in ipairs(tone.kits) do available = available and SOUNDKIT[kit] ~= nil end
        if available then container:Add(tone.key, tone.label) end
    end
    return container:GetData()
end
