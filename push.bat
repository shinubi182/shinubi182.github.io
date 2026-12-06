@echo off
chcp 65001 >nul
cd /d "%~dp0"
title Hexo 发布 - 天冠小站
echo ==========================================
echo   1/4  清理并生成本地站点，先看有没有报错
echo ==========================================
call npx hexo clean
call npx hexo generate
if errorlevel 1 goto :buildfail

echo.
echo ==========================================
echo   2/4  暂存并提交改动
echo ==========================================
git add .
git diff --cached --quiet
if errorlevel 1 (
    git commit -m "更新博客"
) else (
    echo 没有文件改动，跳过提交。
)

echo.
echo ==========================================
echo   3/4  先把远端更新拉下来，避免推送被拒
echo ==========================================
git pull --rebase origin hexo
if errorlevel 1 goto :pullfail

echo.
echo ==========================================
echo   4/4  推送到 GitHub
echo ==========================================
git push origin hexo
if errorlevel 1 goto :pushfail

echo.
echo [成功] 已推送。GitHub Actions 会自动构建，
echo        约 1-2 分钟后 https://shinubi182.github.io 更新。
echo.
pause
exit /b 0

:buildfail
echo.
echo [失败] Hexo 生成报错了，没有提交也没有推送。
echo        请把上面的红字截图发给我。
pause
exit /b 1

:pullfail
echo.
echo [失败] 拉取远端失败，通常是本地和远端改了同一处。
echo        先别重复运行，把上面的提示截图发给我。
pause
exit /b 1

:pushfail
echo.
echo [失败] 推送失败。网络问题可以稍后再运行一次；
echo        权限或密钥问题请截图上面的提示。
pause
exit /b 1