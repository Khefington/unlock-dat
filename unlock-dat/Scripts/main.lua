local UEHelpers = require("UEHelpers")
-- Default: 0
-- 0 removes limit, setting number > 0 sets the limit
local FPSCap = 0
local is_bSmoothEnabled = false

local function UnlockFPS()
    -- 1. Remove pause/menu FPS limit on GameInstance
    local gi = FindFirstOf("GameInstance")
    if gi and gi:IsValid() then
        -- Safely check if the property exists in this specific UE game before writing
        pcall(function()
            gi.FpsLimitOnPause = FPSCap
        end)
    end

    -- 2. Disable engine-level frame rate smoothing
    local engine = FindFirstOf("GameEngine")
    if engine and engine:IsValid() then
        pcall(function()
            engine.bSmoothFrameRate = is_bSmoothEnabled
        end)
    end

    -- 3. Fallback: Force t.MaxFPS 0 via KismetSystemLibrary for stubborn menu caps
    local kismet = StaticFindObject("/Script/Engine.Default__KismetSystemLibrary")
    local pc = UEHelpers.GetPlayerController()
    if kismet and kismet:IsValid() and pc and pc:IsValid() then
        kismet:ExecuteConsoleCommand(pc, "t.MaxFPS " + FPSCap, pc)
    end
end

-- Run immediately on script load
UnlockFPS()

-- Re-apply whenever a new level, menu, or player controller initializes
RegisterHook("/Script/Engine.PlayerController:ClientRestart", function()
    UnlockFPS()
end)
