@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion

rem 使用PowerShell获取当前时间，格式更可靠
for /f "tokens=1-6 delims=- " %%a in ('powershell -Command "Get-Date -Format 'yyyy-MM-dd-HH-mm-ss'"') do (
    set "TIME_STR=%%a-%%b-%%c-%%d-%%e-%%f"
)

set "TARGET_DIR=build\web-desktop-debug"
set "OUTPUT_FILE_PATH=build\wildfireworks-内网!TIME_STR!.7z"
set "SEVENZIP=C:\Program Files\7-Zip\7z.exe"

echo !SEVENZIP!
echo !TIME_STR!
echo !OUTPUT_FILE_PATH!

echo 正在检查目标文件夹...
if not exist "!TARGET_DIR!" (
    echo 错误: 文件夹 "!TARGET_DIR!" 不存在。
    echo 请先构建 web-desktop-debug 项目。
    pause
    exit /b 1
)

echo 正在进入 !TARGET_DIR! 目录...
pushd "!TARGET_DIR!"

if !ERRORLEVEL! neq 0 (
    echo 错误: 无法进入目录 "!TARGET_DIR!"。
    pause
    exit /b 1
)

echo 正在压缩当前目录内容到 "!OUTPUT_FILE_PATH!"...
echo 如果目标文件已存在，它将被替换。

"!SEVENZIP!" a -y "..\wildfireworks-内网!TIME_STR!.7z" "*"

if !ERRORLEVEL! neq 0 (
    echo.
    echo 压缩过程中发生错误。
    echo 请检查 7-Zip 是否安装在 "!SEVENZIP!" 路径下。
) else (
    echo.
    echo 压缩完成。文件已保存到 !OUTPUT_FILE_PATH!
)

popd
endlocal