@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo.
echo   正在启动本地预览服务器...
echo   稍等一秒，浏览器会自动打开 http://localhost:8000
echo   停止：在这个窗口按 Ctrl+C
echo.
start "" http://localhost:8000/index.html
python -m http.server 8000
if errorlevel 1 (
  echo.
  echo   没有找到 python 命令。可以改用：
  echo     py -m http.server 8000
  echo   或者直接把这个文件夹上传到 https 网站，用手机打开。
  pause
)
