local bar = MainActionBar

if not bar then
    return
end

local function ShowBar()
    bar:SetAlpha(1)
end

local function HideBar()
    bar:SetAlpha(0)
end

-- Make the actual action buttons handle mouse interaction.
for _, button in ipairs(bar.actionButtons) do
    button:EnableMouse(true)

    button:HookScript("OnEnter", ShowBar)
    button:HookScript("OnLeave", HideBar)
end

-- Start hidden.
HideBar()