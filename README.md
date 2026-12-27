# Unlock-DAT
**Unlock Default App Throttling**

A lightweight [UE4SS](https://github.com) Lua mod that removes the hardcoded 60 FPS cap in menus, loading screens, and pause states across most Unreal Engine 4 and Unreal Engine 5 games.

---

### ✨ Features
* **Uncaps Menu & Pause FPS:** Resets `FpsLimitOnPause` to `0` so UI screens match your gameplay frame rate.
* **Disables Engine Smoothing:** Turns off `bSmoothFrameRate` to prevent artificial frame pacing caps.
* **Overrides `t.MaxFPS`:** Automatically applies `t.MaxFPS 0` on level/menu transitions for games that hardcode menu limits.
* **Zero Performance Overhead:** Only triggers on startup and during level/menu transitions (`ClientRestart`)—no per-frame loops.

---

### 📦 Requirements
* **[RE-UE4SS]([https://github.com](https://github.com/UE4SS-RE/RE-UE4SS))** (v3.0.0 or newer recommended) installed in your game's `Win64` folder.

---

### 🛠️ Installation
1. Install **[RE-UE4SS]([https://github.com](https://github.com/UE4SS-RE/RE-UE4SS))** (v3.0.0+) into your game's `Win64` directory (`...\<GameName>\Binaries\Win64\`).
2. Download and extract **`UnlockDAT.zip`**.
3. Drop the **`UnlockDAT`** folder directly into your game's `Mods` folder:
   ```text
   <GameName>\Binaries\Win64\Mods\UnlockDAT\
   ```
   *(Because `enabled.txt` is already included inside the folder, you do **not** need to edit `mods.txt`.)*
4. Launch the game.

> **Mod Manager Users (Vortex / MO2):** You can install `UnlockDAT.zip` directly if your game's mod manager extension supports UE4SS `Mods` folder staging.

---

### ⚙️ How It Works
Whenever the game initializes or transitions to a new menu/map (`PlayerController:ClientRestart`), Unlock-DAT runs a single pass to:
1. Set `GameInstance.FpsLimitOnPause = 0`
2. Set `GameEngine.bSmoothFrameRate = false`
3. Execute `t.MaxFPS 0` via `KismetSystemLibrary`
