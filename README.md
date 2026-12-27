# Unlock-DAT ( Unlock Default App Throttling )

A lightweight **[RE-UE4SS]([https://github.com](https://github.com/UE4SS-RE/RE-UE4SS))** Lua mod that removes the hardcoded 60 FPS cap in menus, loading screens, and pause states across most Unreal Engine 4 and Unreal Engine 5 games.

---

## ✨ Features

* **Uncaps Menu & Pause FPS:** Resets `FpsLimitOnPause` to `0` so UI screens match your gameplay frame rate.
* **Overrides `t.MaxFPS`:** Automatically applies `t.MaxFPS 0` on level/menu transitions for games that hardcode menu limits.
* **Cutscene Compatibility:** Temporarily Triggers on start of pre-rendered videos or cutscenes to mitigate issues with the game breaking, then reverts to your limit
* **Zero Performance Overhead:** Triggers on startup, during level/menu transitions(I.E. no per-frame loops).

---

## 📦 Requirements

* **[RE-UE4SS]([https://github.com](https://github.com/UE4SS-RE/RE-UE4SS))** (v3.0.0 or newer recommended) installed in your game's `Win64` folder.

---

## 🛠️ Installation

1. Install **[RE-UE4SS]([https://github.com](https://github.com/UE4SS-RE/RE-UE4SS))** (v3.0.0+) into your game's `Win64` directory (`...\<GameName>\Binaries\Win64\`).
2. Download and extract **`unlock-dat.zip`**.
3. Drop the **`unlock-dat`** folder directly into your game's `Mods` folder:

   ```text
   <GameName>\Binaries\Win64\Mods\unlock-dat\
   ```

   *(Because `enabled.txt` is already included inside the folder, you do **not** need to edit `mods.txt`.)*
4. Ensure that at least `shared` from RE-UE4SS is also in the `Mods` folder
5. Launch the game.

> **Mod Manager Users (Vortex / MO2):** You can install `unlock-dat.zip` directly if your game's mod manager extension supports UE4SS `Mods` folder staging.

---
