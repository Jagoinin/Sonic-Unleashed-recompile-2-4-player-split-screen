@echo off
rem Forget which controller belongs to which player. Next launch, press A on each controller in order: P1, P2, P3, P4.
cd /d "%~dp0"
if exist coop_pads.ini del coop_pads.ini
echo Controller assignments reset.
pause