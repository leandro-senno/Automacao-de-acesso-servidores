@echo off
setlocal

:: ==============================
:: Caminhos de rede
:: ==============================
set "CAMINHO1=\\ecfs"
set "CAMINHO2=\\dcleots1"
set "CAMINHO3=\\dcwmstms"
set "CAMINHO4=\\dcleoslice"
set "CAMINHO5=\\dcleoslice02"
set "CAMINHO6=\\dcps1"
set "CAMINHO7=\\dcps2"
set "CAMINHO8=\\dcps3"
set "CAMINHO9=\\dcps4"
set "CAMINHO10=\\lj2700dc"

:: ==============================
:: Sites
:: ==============================
set "SITE1=https://redeleo.leomadeiras.com.br/?aspxerrorpath=/Login/Login"
set "SITE2=https://scl4.leomadeiras.com.br/"

:: ==============================
:: Executa os acessos a pastas
:: ==============================
echo ==== ACESSANDO PASTAS DE REDE ====
call :AbrirPasta "%CAMINHO1%"
call :AbrirPasta "%CAMINHO2%"
call :AbrirPasta "%CAMINHO3%"
call :AbrirPasta "%CAMINHO4%"
call :AbrirPasta "%CAMINHO5%"
call :AbrirPasta "%CAMINHO6%"
call :AbrirPasta "%CAMINHO7%"
call :AbrirPasta "%CAMINHO8%"
call :AbrirPasta "%CAMINHO9%"
call :AbrirPasta "%CAMINHO10%"

:: ==============================
:: Executa os acessos a sites
:: ==============================
echo ==== ACESSANDO SITES ====
call :AbrirSite "%SITE1%"
call :AbrirSite "%SITE2%"

endlocal
pause
exit /b


:: ==============================
:: Função AbrirPasta
:: ==============================
:AbrirPasta
set "CAMINHO=%~1"

:: Conecta ao compartilhamento
net use "%CAMINHO%" /persistent:no >nul 2>&1
if errorlevel 1 (
    echo ERRO: Nao foi possivel acessar %CAMINHO%
    goto :EOF
)

:: Mostra OK
echo %CAMINHO% acesso OK

:: Abre a pasta
start "" "%CAMINHO%"

:: Espera 3 segundos
timeout /t 3 /nobreak >nul

:: Reinicia o Explorer para liberar a pasta (opcional)
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe

goto :EOF


:: ==============================
:: Função AbrirSite
:: ==============================
:AbrirSite
set "SITE=%~1"

:: Testa se o site está acessível
powershell -Command "(Invoke-WebRequest -Uri '%SITE%' -UseBasicParsing -TimeoutSec 5).StatusCode" >nul 2>&1

if errorlevel 1 (
    echo ERRO: Nao foi possivel acessar %SITE%
    goto :EOF
)

:: Mostra OK
echo OK - Acesso a %SITE%

:: Abre no navegador padrão
start "" "%SITE%"

goto :EOF
