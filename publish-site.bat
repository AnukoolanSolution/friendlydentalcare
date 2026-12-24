@echo off
setlocal

rem Publishes the dental care website: commits every change in this folder
rem and pushes it to GitHub, so GitHub Pages picks it up automatically.
rem Just double-click this file after editing index.html — no GitHub website,
rem no login prompts, nothing else to do.

cd /d "%~dp0"

echo Checking for changes...
git add -A

git diff --cached --quiet
if %errorlevel%==0 (
    echo Nothing changed since the last publish. Nothing to do.
    pause
    exit /b 0
)

echo Saving your changes...
git commit -m "Website update %date% %time%"

echo Publishing to the live site...
git push

if %errorlevel% neq 0 (
    echo.
    echo Something went wrong while publishing. Copy the message above and
    echo send it to whoever set this up for you.
    pause
    exit /b 1
)

echo.
echo Done! The website will update in a minute or two.
pause
