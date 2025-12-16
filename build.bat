@echo off
setlocal

REM Caminhos relativos
set SRC_DIR=src
set EBIN_DIR=ebin

REM Cria pasta ebin se não existir
if not exist %EBIN_DIR% (
    mkdir %EBIN_DIR%
)

echo Compilando arquivos .erl...

REM Compila todos os arquivos .erl da pasta src para a pasta ebin
for %%f in (%SRC_DIR%\*.erl) do (
    echo Compilando %%f...
    erlc -o %EBIN_DIR% %%f
)

echo.
echo ✅ Compilação concluída.
endlocal
