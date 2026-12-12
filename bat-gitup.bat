@echo off
SETLOCAL EnableExtensions DisableDelayedExpansion
for /F %%a in ('echo prompt $E ^| cmd') do (
  set "ESC=%%a"
)
SETLOCAL EnableDelayedExpansion

echo 目前目錄: %CD%

:: 檢測當前目錄是否為 Git 資料夾
git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
    echo !ESC![91m[錯誤] 當前目錄不是 Git 儲存庫，已取消同步作業。!ESC![0m
    exit /b 1
)

echo !ESC![101;93m===== 1/3 與遠端同步===== 開始 !ESC![0m
git pull
echo !ESC![92m===== 1/3 與遠端同步===== 結束!ESC![0m
echo.

echo !ESC![101;93m===== 2/3 變更記錄===== 開始!ESC![0m
git add --all

:: 接收指令後方所有參數作為註解，若無參數則預設為 update
set "mes=%*"
if "%mes%"=="" (set "mes=update")

echo %mes%
git commit -m "%mes%"
echo !ESC![92m===== 2/3 變更記錄===== 結束!ESC![0m
echo.

echo !ESC![101;93m===== 3/3 上傳更新 ===== 開始!ESC![0m
git push
echo !ESC![92m===== 3/3 上傳更新 ===== 結束!ESC![0m
::timeout 10
::exit