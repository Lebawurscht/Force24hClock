local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")

local function Enforce24h()
  SetCVar("timeMgrUseMilitaryTime", "1")
  SetCVar("timeMgrUseLocalTime", "1")
end

local function LockCheckbox()
  if not TimeManagerMilitaryTimeCheck then return end

  -- Always show checked
  TimeManagerMilitaryTimeCheck:SetChecked(true)

  -- Prevent user changes
  TimeManagerMilitaryTimeCheck:SetScript("OnClick", function(self)
    self:SetChecked(true)
    Enforce24h()
  end)
end

-- Enforce on login / world entry
frame:SetScript("OnEvent", Enforce24h)

-- Hook UI load
hooksecurefunc("TimeManager_LoadUI", function()
  LockCheckbox()

  if TimeManagerFrame then
    TimeManagerFrame:HookScript("OnShow", LockCheckbox)
  end
end)

print("|cff00ff00Force24hClock:|r 24-hour format enforced (locked).")
