@echo off
title Firsts Leaderboard - Commandes

echo.
echo ========================================
echo    FIRSTS LEADERBOARD - COMMANDES
echo ========================================
echo.

if "%1"=="" (
    echo Usage : add_first.bat [username]
    echo.
    echo Exemples :
    echo   add_first.bat testuser
    echo.
    echo Mode interactif :
    python add_first.py
    pause
) else (
    if "%2"=="" (
        python add_first.py "%1"
    ) else (
        python add_first.py "%1" -c %2
    )
    pause
)
