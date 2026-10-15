# Sonic Unleashed Recompiled: 2–4 Player Split-Screen Co-op

**[⬇ Download the mod (Unleashed-Coop-Mod.zip)](Unleashed-Coop-Mod.zip?raw=1)**: needs your own working Unleashed Recompiled install.

A split-screen co-op mod for [Unleashed Recompiled](https://github.com/hedge-dev/UnleashedRecomp), the PC port of Sonic Unleashed. Up to four players run through stages together on one PC, each with their own controller, their own part of the screen, and their own character.

## Features

- **2, 3 or 4 players**: top/bottom or side-by-side for two players, and a 2×2 grid for three or four.
- **Everyone sees each other**: the other players' characters are drawn in your world, fully animated.
- **A different character for each player**: give each player a character mod (Tails, Shadow, Silver, …) in one settings file. The mod is loaded only for that player, and the other screens draw that character too.
- **Automatic model sharing**: each player's game copies its character model into `coop_models` the first time, so the other games can show it. Works with mods that ship `Sonic.ar` or `+Sonic.ar`.
- **Synced stage starts**: when you all pick the same action stage, whoever finishes loading first waits for the others, then everyone starts together. It gives up after 60 seconds if someone never arrives.
- **Controllers remembered**: press A on each controller in player order once, and it's saved. Reconnecting a Bluetooth controller doesn't confuse it.
- **Your normal game is untouched**: co-op runs from its own exe. Players 2–4 get their own copy of Player 1's save and settings.

## How it works

Each player runs their own copy of the game in a borderless window covering their part of the screen. The copies talk through shared memory. Every frame, each game shares the bone poses of its character, and the other games draw that character in their own world with those poses. The other players' models are read from `coop_models`.

Characters don't interact with each other's game state: each player has their own enemies, rings and score.

## Requirements

- **Unleashed Recompiled** installed and working, with your own copy of the game. **No game files are included here.**
- **Windows** with a **Vulkan**-capable graphics card. This build is Vulkan-only.
- **One controller per player.** (The keyboard only reaches whichever game window is focused.)
- **A reasonably strong PC**, since every player runs a full copy of the game.

## Install

1. Download **[Unleashed-Coop-Mod.zip](Unleashed-Coop-Mod.zip?raw=1)**. On its page, use the download button (or "Download raw file") and unzip it.
2. Copy everything into your Unleashed Recompiled folder, next to `UnleashedRecomp.exe`.
3. Run **`1 - Install (run once).bat`**. It builds `UnleashedRecomp_Coop4.exe` from the parts and shows two SHA256 lines, which should match.

## Play

1. Turn on all the controllers.
2. Run one of these launchers:
   - `Play_Coop_2_Players.bat`: top / bottom
   - `Play_Coop_2_Players_Side_by_Side.bat`: left / right
   - `Play_Coop_3_Players.bat`
   - `Play_Coop_4_Players.bat`
3. **First time only:** once all the windows are open, press **A** on each controller in order: Player 1's, then 2's, 3's and 4's.
4. Everyone goes to the same stage in their own window and starts it.

To reassign controllers, run `Reset_Coop_Controllers.bat` and press A on each controller in order again.

## Characters

Open `coop_players.ini` in Notepad:

```ini
player1 = sonic
player2 = C:\Mods\Tails World Adventure 1.0
player3 = C:\Mods\Shadow Unleashed
player4 = sonic
```

- `sonic` means the normal game.
- For a mod, use the folder that has the mod's `mod.ini` in it, and keep each path on the same line as its player.
- Character mods are **not** included. Download them from their authors.
- Model-swap mods that keep their character in `Sonic.ar` / `+Sonic.ar` work best. Large multi-character packs may only show up as Sonic to the other players.
- Mods you enable in Hedge Mod Manager apply to **every** player. Only enable a character mod there if you want everyone to be that character.

## Troubleshooting

Each player's game writes a log next to the exe: `coop_p1.log`, `coop_p2.log`, and so on.

- **Character missing on other screens:** look for `Character:` and `Saved model for` in that player's log. `Could not get the model` means the mod keeps its character somewhere this mod doesn't read.
- **Player has no controller:** press A on their controller once every window is open, or use the controller reset.
- **Stage doesn't wait for everyone:** syncing only applies to action stages and bosses, not towns.

## Building from source

The changes are in [`patches/`](patches), as a series of commits on top of Unleashed Recompiled (base commit `cf829a9`, "Update username in credits (#1770)"), plus one patch for its `thirdparty/plume` submodule. See [BUILDING.md](BUILDING.md).

## Credits & license

- [Unleashed Recompiled](https://github.com/hedge-dev/UnleashedRecomp) by hedge-dev and contributors. This mod builds on their work and keeps its license, the **GPL-3.0** (see [LICENSE](LICENSE)).
- Sonic Unleashed is © SEGA. This project contains no game assets or game files.
- Character mods belong to their authors.
