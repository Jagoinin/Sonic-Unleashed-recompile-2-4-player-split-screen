@echo off
rem 3-player split screen: P1 top-left, P2 top-right, P3 bottom-left.
cd /d "%~dp0"
start "" UnleashedRecomp_Coop4.exe --player 3 --players 3
timeout /t 4 /nobreak >nul
start "" UnleashedRecomp_Coop4.exe --player 2 --players 3
timeout /t 4 /nobreak >nul
start "" UnleashedRecomp_Coop4.exe --player 1 --players 3