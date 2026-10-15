@echo off
rem Builds UnleashedRecomp_Coop4.exe in this folder from the three parts.
cd /d "%~dp0"
if not exist "UnleashedRecomp.exe" (
  echo This folder doesn't look like an Unleashed Recompiled install ^(no UnleashedRecomp.exe here^).
  echo Copy everything from the mod folder into your Unleashed Recompiled folder first, then run this again.
  pause
  exit /b 1
)
copy /b UnleashedRecomp_Coop4.part1 + UnleashedRecomp_Coop4.part2 + UnleashedRecomp_Coop4.part3 "UnleashedRecomp_Coop4.exe" >nul
if errorlevel 1 (echo Install failed. Close the game first. & pause & exit /b 1)
echo Installed UnleashedRecomp_Coop4.exe
echo Expected SHA256: dd6e33da32dcfe88eaf1b8a12a1223ff0ca9eafcc60156c56cf7f729f663110f
certutil -hashfile "UnleashedRecomp_Coop4.exe" SHA256
pause