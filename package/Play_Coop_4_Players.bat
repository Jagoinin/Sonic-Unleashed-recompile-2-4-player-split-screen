@echo off
rem 4-player split screen: P1 top-left, P2 top-right, P3 bottom-left, P4 bottom-right.
cd /d "%~dp0"
start "" UnleashedRecomp_Coop4.exe --player 4 --players 4
timeout /t 4 /nobreak >nul
start "" UnleashedRecomp_Coop4.exe --player 3 --players 4
timeout /t 4 /nobreak >nul
start "" UnleashedRecomp_Coop4.exe --player 2 --players 4
timeout /t 4 /nobreak >nul
start "" UnleashedRecomp_Coop4.exe --player 1 --players 4