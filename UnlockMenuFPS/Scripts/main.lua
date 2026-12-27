local function UnlockFPS()
    local gi = FindFirstOf("AGameInstance")
    if gi:IsValid() then
        gi.FpsLimitOnPause = 0
    end

    local engine = FindFirstOf("GameEngine")
    if engine:IsValid() then
        engine.bSmoothFrameRate = false
    end
end

UnlockFPS()
RegisterHook("/Script/Engine.PlayerController:ClientRestart", UnlockFPS)