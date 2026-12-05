@echo off
setlocal enabledelayedexpansion

for /l %%i in (1,1,100) do (
    set "dossier=0%%i"
    set "dossier=!dossier:~-2!"
    md "!dossier!" 2>nul
    set compteur=0
    for %%f in (*.jpg) do (
        if !compteur! lss 100 (
            move "%%f" "!dossier!\" >nul
            set /a compteur+=1
        )
    )
)
echo Organisation terminee!
endlocal