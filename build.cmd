@echo off
chcp 65001 >nul
cd /d "%~dp0"

if /i "%~1"=="clean" goto clean
if /i "%~1"=="wordcount" goto wc

echo [build] latexmk -xelatex main.tex
latexmk -xelatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex
if errorlevel 1 (
    echo.
    echo [失败] 看看 main.log 最后的报错，或直接看上面第一个 "!" 开头的行。
    exit /b 1
)
echo.
echo [完成] PDF: %~dp0main.pdf
goto :eof

:clean
echo [clean] 清理中间文件
latexmk -c main.tex
goto :eof

:wc
echo [wordcount] 统计正文字数（去注释、去命令）
if not exist main.tex goto :eof
texcount -inc -sum -q main.tex
goto :eof
