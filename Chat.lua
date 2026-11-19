local addonName, CUI = ...

CUI.Chat = {}
local Chat = CUI.Chat
local Util = CUI.Util

---------------------------------------------------------------------------------------------------

local function AddAlphaHook(frame)
    local dbEntry = CUI.DB.profile.Chat

    frame:HookScript("OnEnter", function() Util.FadeFrame(frame, "IN", dbEntry.HoverAlpha, 0.3) end)
    frame:HookScript("OnLeave", function() Util.FadeFrame(frame, "OUT", dbEntry.Alpha, 0.3) end)
end

local function StyleChatBox(i)
    local dbEntry = CUI.DB.profile.Chat

    _G["ChatFrame"..i]:SetAlpha(dbEntry.Alpha)
    AddAlphaHook(_G["ChatFrame"..i])

    _G["ChatFrame"..i.."EditBoxLeft"]:SetAlpha(0)
    _G["ChatFrame"..i.."EditBoxRight"]:SetAlpha(0)
    _G["ChatFrame"..i.."EditBoxMid"]:SetAlpha(0)

    _G["ChatFrame"..i.."EditBoxFocusLeft"]:SetAlpha(0)
    _G["ChatFrame"..i.."EditBoxFocusRight"]:SetAlpha(0)
    _G["ChatFrame"..i.."EditBoxFocusMid"]:SetAlpha(0)

    _G["ChatFrame"..i.."ButtonFrame"]:SetAlpha(0)
    -- _G["ChatFrame"..i]:SetFont(dbEntry.Font, dbEntry.Size, dbEntry.Outline)
    -- _G["ChatFrame"..i.."EditBox"]:SetFont(dbEntry.Font, dbEntry.Size, dbEntry.Outline)
    -- _G["ChatFrame"..i.."EditBoxHeader"]:SetFont(dbEntry.Font, dbEntry.Size, dbEntry.Outline)

    local chatTab = _G["ChatFrame"..i.."Tab"]

    -- chatTab.HighlightLeft:SetTexture(nil)
    -- chatTab.HighlightMiddle:SetTexture(nil)
    -- chatTab.HighlightRight:SetTexture(nil)
    chatTab.ActiveLeft:SetAlpha(0)
    chatTab.ActiveMiddle:SetAlpha(0)
    chatTab.ActiveRight:SetAlpha(0)
    
    chatTab.Left:SetAlpha(0)
    chatTab.Middle:SetAlpha(0)
    chatTab.Right:SetAlpha(0)
    -- chatTab.noMouseAlpha = 0
end

function Chat.StyleAllChatBoxes()
    for i = 1, NUM_CHAT_WINDOWS do
        StyleChatBox(i)
	end
end

function Chat.Load()
    local frame = CreateFrame("Frame")
    frame:RegisterEvent("CHAT_MSG_WHISPER")
    frame:RegisterEvent("CHAT_MSG_WHISPER_INFORM")
    frame:RegisterEvent("CHAT_MSG_BN_WHISPER")
    frame:RegisterEvent("CHAT_MSG_BN_WHISPER_INFORM")
    frame:SetScript("OnEvent", function()
        for i=NUM_CHAT_WINDOWS+1, NUM_CHAT_WINDOWS+10 do
            local chatTab = _G["ChatFrame"..i.."Tab"]
            if chatTab then
                StyleChatBox(i)
            end
        end
    end)

    QuickJoinToastButton:Hide()

	-- CHAT_TAB_SHOW_DELAY = 0
	-- CHAT_TAB_HIDE_DELAY = 0
	-- CHAT_FRAME_FADE_TIME = 0.2
	-- CHAT_FRAME_FADE_OUT_TIME = 0.2

	-- CHAT_FRAME_BUTTON_FRAME_MIN_ALPHA = 0
	-- CHAT_FRAME_TAB_NORMAL_NOMOUSE_ALPHA = 0
	-- CHAT_FRAME_TAB_SELECTED_NOMOUSE_ALPHA = 0
    -- CHAT_FRAME_DEFAULT_FONT_SIZE = 12

    Chat.StyleAllChatBoxes()

    FCF_FadeOutChatFrame(ChatFrame1)
end