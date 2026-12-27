-- 0 unlocks framerate for gameplay & menus, but I would still suggest artificially capping your if you set to 0, and stick with <= 60 for cutscenes
local MenuAndGameplayCap = 0
local CutsceneCap = 60

local function ApplyFPS(cap)
    -- Change FPS limit on pause seperately to hopefully fix issue with cutscenes
    local gi = FindFirstOf("GameInstance")
    if gi and gi:IsValid() then
        pcall(function()
            gi.FpsLimitOnPause = cap
        end)
    end

    -- As a stopgap, just set total fps to the cap param. This probably forces a lower fps if your limit on pause is higher. Not sure though
    local kismet = StaticFindObject("/Script/Engine.Default__KismetSystemLibrary")
    local pc = FindFirstOf("PlayerController")
    if kismet and kismet:IsValid() and pc and pc:IsValid() then
        kismet:ExecuteConsoleCommand(pc, "t.MaxFPS " .. tostring(cap), pc)
    end
end

-- Initial call during game boot to apply to gameplay and pause menus
ApplyFPS(MenuAndGameplayCap)

-- Apply at load and level transitions
RegisterHook("/Script/Engine.PlayerController:ClientRestart", function()
    ApplyFPS(MenuAndGameplayCap)
end)

-- Temporarily cap to 60 FPS during pre-rendered videos
pcall(function()
    RegisterHook("/Script/MediaAssets.MediaPlayer:OpenSource", function()
        ApplyFPS(CutsceneCap)
    end)
    RegisterHook("/Script/MediaAssets.MediaPlayer:Close", function()
        ApplyFPS(MenuAndGameplayCap)
    end)
end)

-- Temporarily cap to 60 FPS during in-engine LevelSequence cutscenes (Bosses)
pcall(function()
    RegisterHook("/Script/LevelSequence.LevelSequencePlayer:Play", function()
        ApplyFPS(CutsceneCap)
    end)
    RegisterHook("/Script/LevelSequence.LevelSequencePlayer:Stop", function()
        ApplyFPS(MenuAndGameplayCap)
    end)
end)
