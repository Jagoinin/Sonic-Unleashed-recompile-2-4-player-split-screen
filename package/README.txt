UNLEASHED RECOMPILED - SPLIT-SCREEN CO-OP (2-4 PLAYERS)
=======================================================

You need: Unleashed Recompiled already installed and working on this PC
(the folder with UnleashedRecomp.exe and the game and update folders in it),
a graphics card that supports Vulkan, and one controller per player.

INSTALL (once)
1. Copy EVERYTHING in this folder into your Unleashed Recompiled folder
   (next to UnleashedRecomp.exe). Your normal game is not changed.
2. In that folder, run "1 - Install (run once).bat". The two SHA256 lines should match.

PLAY
1. Turn on all the controllers.
2. Run one of:
     Play_Coop_2_Players.bat                 (top / bottom)
     Play_Coop_2_Players_Side_by_Side.bat    (left / right)
     Play_Coop_3_Players.bat
     Play_Coop_4_Players.bat
3. First time only: when all the windows are open, press A on each controller
   in order - Player 1's, then 2's, 3's, 4's. They are remembered after that.
4. Everyone picks the same stage in their own window. The game waits until
   all players have loaded, then everyone starts together.

CHARACTERS
Open coop_players.ini with Notepad and put a character mod's folder (the one
that has mod.ini in it) on a player's line. "sonic" means the normal game.
Mods that have Sonic.ar or +Sonic.ar files next to their mod.ini work best.
Big multi-character packs may only show up as Sonic to the other players.

IF SOMETHING GOES WRONG
- Controllers mixed up: run Reset_Coop_Controllers.bat, then press A on each
  controller in order again.
- A character doesn't show on the other screens: check coop_pN.log
  (N = player number) for "Character:" and "Saved model".
- Player 1's settings and save are copied to the other players each launch.
- Mods enabled in Hedge Mod Manager apply to every player. Don't enable a
  character mod there if you only want it on one player.

The two .bundle files hold the mod's source code (git bundles) for rebuilding.