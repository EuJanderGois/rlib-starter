@echo off
REM Caminho do w64devkit (ajuste se o Raylib estiver em outro local)
set W64DEVKIT=C:\raylib\w64devkit

REM Verifica se o diretório existe
if not exist "%W64DEVKIT%" (
    echo ERRO: Pasta do w64devkit nao encontrada em "%W64DEVKIT%"
    exit /b 1
)

REM Adiciona o w64devkit/bin temporariamente ao PATH
set PATH=%W64DEVKIT%\bin;%PATH%

REM Vai para a pasta do projeto (a pasta onde este .bat está)
cd /d "%~dp0"

REM Compila e executa
mingw32-make && mingw32-make run

REM Limpa o console após execução
cls
