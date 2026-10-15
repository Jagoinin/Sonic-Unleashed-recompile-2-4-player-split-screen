@echo off
rem 2-player split screen: Player 1 on the left, Player 2 on the right.
cd /d "%~dp0"
start "" UnleashedRecomp_Coop4.exe --player 2 --players 2 --split vertical
timeout /t 4 /nobreak >nul
start "" UnleashedRecomp_Coop4.exe --player 1 --players 2 --split vertical