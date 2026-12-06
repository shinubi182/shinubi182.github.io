@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Hexo 本地预览 - 天冠小站
echo ==========================================
echo   Hexo 本地预览
echo   首次启动约 10-20 秒，起来后浏览器打开：
echo   http://localhost:4000
echo   看完按 Ctrl+C 停止，再按任意键关闭窗口
echo ==========================================
echo.
netstat -ano | findstr ":4000 " | findstr "LISTENING" >nul
if not errorlevel 1 (
    echo [提示] 4000 端口已被占用，可能上次预览没关干净。
    echo        先关掉占用程序，或重启电脑后再试。
    echo.
    pause
    exit /b 1
)
call npx hexo server -p 4000
echo.
echo 预览已停止。
pause