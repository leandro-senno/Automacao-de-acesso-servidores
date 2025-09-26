@echo off
setlocal

:: ==============================
:: Caminhos de rede
:: ==============================
set "CAMINHO1=\\pasta"
set "CAMINHO2=\\pasta"
set "CAMINHO3=\\pasta"
set "CAMINHO4=\\pasta"
set "CAMINHO5=\\pasta"
set "CAMINHO6=\\pasta"
set "CAMINHO7=\\pasta"
set "CAMINHO8=\\pasta"
set "CAMINHO9=\\pasta"
set "CAMINHO10=\\pasta"

:: ==============================
:: Sites
:: ==============================
set "SITE1=site"
set "SITE2=site"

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

