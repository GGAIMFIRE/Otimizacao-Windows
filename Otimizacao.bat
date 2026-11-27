@echo off
setlocal EnableExtensions
title Nascimento Fix v2.1
color 0F

REM ------------------------------------------------------------
REM Pede permissao de administrador
REM ------------------------------------------------------------
net session >nul 2>&1
if %errorlevel%==0 goto :iniciar
echo.
echo Solicitando permissao de administrador...
powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b

:iniciar
REM ------------------------------------------------------------
REM Cores (ANSI)
REM ------------------------------------------------------------
for /f %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
set "X=%ESC%[0m"
set "P=%ESC%[95m"
set "C=%ESC%[96m"
set "W=%ESC%[97m"
set "G=%ESC%[92m"
set "Y=%ESC%[93m"
set "R=%ESC%[91m"
set "D=%ESC%[90m"
set "V1=%ESC%[38;5;93m"
set "V2=%ESC%[38;5;99m"
set "V3=%ESC%[38;5;135m"
set "V4=%ESC%[38;5;171m"
set "V5=%ESC%[38;5;177m"
set "V6=%ESC%[38;5;75m"

:menu
cls
echo.
echo %V1%   #   #  ###   ####  #### ##### #   # ##### #   # #####  ### 
echo %V2%   ##  # #   # #     #       #   ## ## #     ##  #   #   #   #
echo %V3%   # # # #####  ###  #       #   # # # ####  # # #   #   #   #
echo %V4%   #  ## #   #     # #       #   #   # #     #  ##   #   #   #
echo %V5%   #   # #   # ####   #### ##### #   # ##### #   #   #    ### 
echo.
echo %V6%      N A S C I M E N T O   F I X   v2.1%X%
echo.
echo   %ESC%[48;5;93m    %ESC%[48;5;93m    %ESC%[48;5;99m    %ESC%[48;5;99m    %ESC%[48;5;105m    %ESC%[48;5;105m    %ESC%[48;5;129m    %ESC%[48;5;129m    %ESC%[48;5;135m    %ESC%[48;5;135m    %ESC%[48;5;141m    %ESC%[48;5;141m    %ESC%[48;5;165m    %ESC%[48;5;165m    %ESC%[48;5;171m    %ESC%[48;5;171m    %ESC%[48;5;177m    %ESC%[48;5;177m    %ESC%[48;5;201m    %ESC%[48;5;201m    %ESC%[48;5;207m    %ESC%[48;5;207m    %X%
echo.
echo %C%  ----------------------------------------------------------------------------------------------------------
echo %C%   Hey, %COMPUTERNAME%$ ^| Welcome to NASCIMENTO Fix.
echo %C%  ----------------------------------------------------------------------------------------------------------
echo.
echo %P%  +==========================================================================================================+
echo %P%  ^|%P% [ FIXES ]  %G%%time:~0,5%%P% ^| %G%%date:~-10%%P%                                                                            ^|
echo %P%  +----------------------------------------------------------------------------------------------------------+
echo %P%  ^| %P%[1]%W% Windows Update       %P%[12]%W% CFG (Valorant)         %P%[23]%W% Monitor Settings    %P%[34]%W% Quick ALT+TAB         %P%^|
echo %P%  ^| %P%[2]%W% Microsoft Store      %P%[13]%W% Fivem Telagem          %P%[24]%W% All Sound           %P%[35]%W% Clipboard WIN+V       %P%^|
echo %P%  ^| %P%[3]%W% Xbox                 %P%[14]%W% Epic Games             %P%[25]%W% Night Light         %P%[36]%W% PIN Sign-in           %P%^|
echo %P%  ^| %P%[4]%W% Bluetooth            %P%[15]%W% Disk Management        %P%[26]%W% Notifications       %P%[37]%W% Password login        %P%^|
echo %P%  ^| %P%[5]%W% All Internet         %P%[16]%W% EA Launcher            %P%[27]%W% Brilho via Teclas   %P%[38]%W% Sign in Microsoft     %P%^|
echo %P%  ^| %P%[6]%W% Windows Firewall     %P%[17]%W% DirectX                %P%[28]%W% User Image          %P%[39]%W% Keyboard Buttons      %P%^|
echo %P%  ^| %P%[7]%W% NVIDIA Driver        %P%[18]%W% About Settings         %P%[29]%W% WebCam              %P%[40]%W% Printer               %P%^|
echo %P%  ^| %P%[8]%W% Minecraft Launcher   %P%[19]%W% Network Settings       %P%[30]%W% All Errors w11      %P%[41]%W% Realtek Audio         %P%^|
echo %P%  ^| %P%[9]%W% Microsoft Apps       %P%[20]%W% Devices Settings       %P%[31]%W% Volume on w11       %P%[42]%W% System Defrag         %P%^|
echo %P%  ^| %P%[10]%W% GHUB                %P%[21]%W% Security Center (UI)   %P%[32]%W% Start Menu w11      %P%[43]%W% System Restore        %P%^|
echo %P%  ^| %P%[11]%W% GTA (Rockstar)      %P%[22]%W% System Diagnostics     %P%[33]%W% Bluetooth on w11    %P%[44]%W% Repair Windows        %P%^|
echo %P%  +==========================================================================================================+
echo.
echo %P%  [0]%W% Sair
echo.
set "op="
set /p "op=  %C%> %W%Escolha o numero do fix: %X%"

if "%op%"=="0" goto :sair

echo %op%|findstr /r /c:"^[1-9]$" /c:"^[1-3][0-9]$" /c:"^4[0-4]$" >nul
if errorlevel 1 (
    echo.
    echo   %R%Opcao invalida!%X%
    timeout /t 2 /nobreak >nul
    goto :menu
)

call :fix%op%

echo.
echo %P%  ----------------------------------------------------------------%X%
echo   %G%Concluido.%X% Pressione qualquer tecla para voltar ao menu...
pause >nul
goto :menu

:sair
cls
echo.
echo   %P%Nascimento Fix%X% - ate a proxima!
echo.
timeout /t 1 /nobreak >nul
exit /b

REM ============================================================
REM FUNCOES AUXILIARES
REM ============================================================
:titulo
cls
echo.
echo %P%  ================================================================%X%
echo %P%   FIX %W%%~1%X%
echo %P%  ================================================================%X%
echo.
goto :eof

:passo
echo %C%  [%~1]%X% %~2
goto :eof

:ok
echo %G%  [OK]%X% %~1
goto :eof

:aviso
echo %Y%  [!]%X% %~1
goto :eof

:limpapasta
if not exist "%~1" goto :eof
del /f /s /q "%~1\*" >nul 2>&1
for /d %%D in ("%~1\*") do rd /s /q "%%D" >nul 2>&1
goto :eof

REM Registra novamente um app da Microsoft Store (aceita curinga)
:regpkg
powershell -NoProfile -Command "Get-AppxPackage -AllUsers '%~1' | ForEach-Object { Add-AppxPackage -DisableDevelopmentMode -Register ($_.InstallLocation + '\AppXManifest.xml') -ErrorAction SilentlyContinue }" >nul 2>&1
goto :eof

REM Reinicia os servicos de audio
:reiniciaaudio
net stop audiosrv >nul 2>&1
net stop AudioEndpointBuilder /y >nul 2>&1
net start AudioEndpointBuilder >nul 2>&1
net start audiosrv >nul 2>&1
goto :eof

REM Fecha e reabre o Explorer (barra de tarefas / menu iniciar)
:reiniciaexplorer
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 3 /nobreak >nul
tasklist | find /i "explorer.exe" >nul
if errorlevel 1 start "" explorer.exe
goto :eof

REM ============================================================
REM [1] WINDOWS UPDATE
REM ============================================================
:fix1
call :titulo "1 - Windows Update"
call :passo 1/4 "Parando servicos do Windows Update..."
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1
net stop cryptsvc /y >nul 2>&1
net stop msiserver >nul 2>&1
net stop usosvc >nul 2>&1
call :passo 2/4 "Renomeando as pastas de cache (SoftwareDistribution e catroot2)..."
if exist "%SystemRoot%\SoftwareDistribution.old" rd /s /q "%SystemRoot%\SoftwareDistribution.old" >nul 2>&1
if exist "%SystemRoot%\SoftwareDistribution" ren "%SystemRoot%\SoftwareDistribution" SoftwareDistribution.old >nul 2>&1
if exist "%SystemRoot%\System32\catroot2.old" rd /s /q "%SystemRoot%\System32\catroot2.old" >nul 2>&1
if exist "%SystemRoot%\System32\catroot2" ren "%SystemRoot%\System32\catroot2" catroot2.old >nul 2>&1
call :passo 3/4 "Restaurando o tipo de inicio dos servicos..."
sc config wuauserv start= demand >nul 2>&1
sc config bits start= delayed-auto >nul 2>&1
sc config cryptsvc start= auto >nul 2>&1
sc config usosvc start= delayed-auto >nul 2>&1
call :passo 4/4 "Iniciando os servicos de novo..."
net start cryptsvc >nul 2>&1
net start bits >nul 2>&1
net start wuauserv >nul 2>&1
net start usosvc >nul 2>&1
start "" ms-settings:windowsupdate
call :ok "Cache do Windows Update refeito. Clique em Verificar atualizacoes."
goto :eof

REM ============================================================
REM [2] MICROSOFT STORE
REM ============================================================
:fix2
call :titulo "2 - Microsoft Store"
call :passo 1/3 "Reiniciando servicos da Store..."
net stop ClipSVC >nul 2>&1
net start ClipSVC >nul 2>&1
net start AppXSVC >nul 2>&1
net start InstallService >nul 2>&1
call :passo 2/3 "Registrando de novo a Store e o instalador de apps..."
call :regpkg Microsoft.WindowsStore
call :regpkg Microsoft.StorePurchaseApp
call :regpkg Microsoft.DesktopAppInstaller
call :passo 3/3 "Limpando o cache da Store (wsreset)..."
start "" wsreset.exe
call :ok "Pronto. A Store vai abrir sozinha quando o reset terminar."
goto :eof

REM ============================================================
REM [3] XBOX
REM ============================================================
:fix3
call :titulo "3 - Xbox"
call :passo 1/2 "Registrando de novo os apps do Xbox..."
for %%P in (Microsoft.GamingApp Microsoft.XboxApp Microsoft.XboxGameOverlay Microsoft.XboxGamingOverlay Microsoft.XboxIdentityProvider Microsoft.XboxSpeechToTextOverlay Microsoft.Xbox.TCUI Microsoft.GamingServices) do call :regpkg %%P
call :passo 2/2 "Reiniciando os servicos do Xbox..."
for %%S in (XblAuthManager XblGameSave XboxGipSvc XboxNetApiSvc GamingServices GamingServicesNet) do (
    sc config %%S start= demand >nul 2>&1
    net start %%S >nul 2>&1
)
call :ok "Apps e servicos do Xbox refeitos."
goto :eof

REM ============================================================
REM [4] BLUETOOTH
REM ============================================================
:fix4
call :titulo "4 - Bluetooth"
call :passo 1/2 "Reiniciando os servicos de Bluetooth..."
powershell -NoProfile -Command "Set-Service bthserv -StartupType Manual; Restart-Service bthserv -Force; foreach ($n in 'BTAGService','BthAvctpSvc') { Set-Service $n -StartupType Manual; Start-Service $n }" >nul 2>&1
call :passo 2/2 "Abrindo as configuracoes de Bluetooth..."
start "" ms-settings:bluetooth
call :ok "Servicos reiniciados. Ligue o Bluetooth e pareie de novo se precisar."
goto :eof

REM ============================================================
REM [5] ALL INTERNET
REM ============================================================
:fix5
call :titulo "5 - All Internet"
call :passo 1/5 "Limpando o cache DNS..."
ipconfig /flushdns >nul 2>&1
call :passo 2/5 "Liberando e renovando o IP..."
ipconfig /release >nul 2>&1
ipconfig /renew >nul 2>&1
call :passo 3/5 "Resetando o Winsock..."
netsh winsock reset >nul 2>&1
call :passo 4/5 "Resetando o TCP/IP..."
netsh int ip reset >nul 2>&1
netsh int ipv6 reset >nul 2>&1
call :passo 5/5 "Limpando caches de rede (ARP e NetBIOS)..."
arp -d * >nul 2>&1
nbtstat -R >nul 2>&1
nbtstat -RR >nul 2>&1
call :ok "Rede resetada."
call :aviso "Reinicie o PC para o reset do Winsock e do TCP/IP valer."
goto :eof

REM ============================================================
REM [6] WINDOWS FIREWALL
REM ============================================================
:fix6
call :titulo "6 - Windows Firewall"
call :passo 1/2 "Ligando o servico e o firewall em todos os perfis..."
sc config mpssvc start= auto >nul 2>&1
net start mpssvc >nul 2>&1
netsh advfirewall set allprofiles state on >nul 2>&1
call :passo 2/2 "Regras personalizadas"
set "r="
set /p "r=  Resetar TODAS as regras do firewall para o padrao? (S/N): "
if /i "%r%"=="S" (
    netsh advfirewall reset >nul 2>&1
    call :ok "Regras do firewall resetadas para o padrao."
) else (
    call :ok "Regras mantidas."
)
goto :eof

REM ============================================================
REM [7] NVIDIA DRIVER
REM ============================================================
:fix7
call :titulo "7 - NVIDIA Driver"
call :passo 1/3 "Limpando os caches de shader da NVIDIA e do DirectX..."
call :limpapasta "%LOCALAPPDATA%\NVIDIA\DXCache"
call :limpapasta "%LOCALAPPDATA%\NVIDIA\GLCache"
call :limpapasta "%ProgramData%\NVIDIA Corporation\NV_Cache"
call :limpapasta "%LOCALAPPDATA%\D3DSCache"
call :passo 2/3 "Reiniciando os servicos da NVIDIA..."
net stop NVDisplay.ContainerLocalSystem >nul 2>&1
net start NVDisplay.ContainerLocalSystem >nul 2>&1
call :passo 3/3 "Reiniciar o driver de video (a tela pode piscar)"
set "r="
set /p "r=  Reiniciar o driver de video agora? (S/N): "
if /i "%r%"=="S" powershell -NoProfile -Command "Get-PnpDevice -Class Display -Status OK | ForEach-Object { Disable-PnpDevice -InstanceId $_.InstanceId -Confirm:$false; Start-Sleep 2; Enable-PnpDevice -InstanceId $_.InstanceId -Confirm:$false }" >nul 2>&1
call :ok "Caches da NVIDIA limpos."
call :aviso "Se o problema continuar, reinstale o driver em nvidia.com/Download."
goto :eof

REM ============================================================
REM [8] MINECRAFT LAUNCHER
REM ============================================================
:fix8
call :titulo "8 - Minecraft Launcher"
call :passo 1/3 "Fechando o launcher..."
taskkill /f /im MinecraftLauncher.exe >nul 2>&1
call :passo 2/3 "Limpando o cache do launcher..."
call :limpapasta "%APPDATA%\.minecraft\webcache2"
call :passo 3/3 "Registrando de novo o launcher e os servicos de jogos..."
call :regpkg Microsoft.4297127D64EC6
call :regpkg Microsoft.GamingApp
call :regpkg Microsoft.GamingServices
call :ok "Launcher refeito. Abra o Minecraft Launcher de novo."
goto :eof

REM ============================================================
REM [9] MICROSOFT APPS
REM ============================================================
:fix9
call :titulo "9 - Microsoft Apps"
call :passo 1/1 "Registrando de novo TODOS os apps do Windows (pode demorar alguns minutos)..."
powershell -NoProfile -Command "Get-AppxPackage -AllUsers | ForEach-Object { Add-AppxPackage -DisableDevelopmentMode -Register ($_.InstallLocation + '\AppXManifest.xml') -ErrorAction SilentlyContinue }" >nul 2>&1
call :ok "Apps do Windows registrados de novo."
goto :eof

REM ============================================================
REM [10] GHUB
REM ============================================================
:fix10
call :titulo "10 - GHUB (Logitech G HUB)"
call :passo 1/3 "Fechando o G HUB..."
for %%P in (lghub.exe lghub_agent.exe lghub_system_tray.exe lghub_updater.exe) do taskkill /f /im %%P >nul 2>&1
call :passo 2/3 "Limpando o cache..."
call :limpapasta "%LOCALAPPDATA%\LGHUB\cache"
call :passo 3/3 "Reiniciando o servico do G HUB..."
net stop LGHUBUpdaterService >nul 2>&1
net start LGHUBUpdaterService >nul 2>&1
call :ok "Pronto. Abra o G HUB de novo."
goto :eof

REM ============================================================
REM [11] GTA (ROCKSTAR)
REM ============================================================
:fix11
call :titulo "11 - GTA (Rockstar)"
call :passo 1/3 "Fechando o GTA e o launcher da Rockstar..."
for %%P in (GTA5.exe PlayGTAV.exe GTAVLauncher.exe Launcher.exe SocialClubHelper.exe RockstarService.exe RockstarErrorHandler.exe) do taskkill /f /im %%P >nul 2>&1
call :passo 2/3 "Limpando arquivos de verificacao e logs..."
if exist "%LOCALAPPDATA%\DigitalEntitlements" rd /s /q "%LOCALAPPDATA%\DigitalEntitlements" >nul 2>&1
del /f /q "%USERPROFILE%\Documents\Rockstar Games\GTA V\*.log" >nul 2>&1
del /f /q "%USERPROFILE%\Documents\Rockstar Games\GTA V\*.dmp" >nul 2>&1
call :passo 3/3 "Reiniciando o servico da Rockstar..."
net stop "Rockstar Service" >nul 2>&1
net start "Rockstar Service" >nul 2>&1
call :ok "Pronto. Abra o launcher e faca login de novo se pedir."
goto :eof

REM ============================================================
REM [12] CFG (VALORANT)
REM ============================================================
:fix12
call :titulo "12 - CFG (Valorant)"
call :aviso "Isso reseta as configuracoes locais do Valorant (guarda uma copia: Config.bak)."
set "r="
set /p "r=  Continuar? (S/N): "
if /i not "%r%"=="S" goto :eof
call :passo 1/2 "Fechando o Valorant e o Riot Client..."
for %%P in (VALORANT-Win64-Shipping.exe VALORANT.exe RiotClientServices.exe RiotClientUx.exe RiotClientUxRender.exe) do taskkill /f /im %%P >nul 2>&1
call :passo 2/2 "Resetando a configuracao..."
if exist "%LOCALAPPDATA%\VALORANT\Saved\Config.bak" rd /s /q "%LOCALAPPDATA%\VALORANT\Saved\Config.bak" >nul 2>&1
if exist "%LOCALAPPDATA%\VALORANT\Saved\Config" (
    ren "%LOCALAPPDATA%\VALORANT\Saved\Config" Config.bak >nul 2>&1
    call :ok "Config antiga guardada em Config.bak. O Valorant cria uma nova ao abrir."
) else (
    call :aviso "Pasta de configuracao do Valorant nao encontrada."
)
goto :eof

REM ============================================================
REM [13] FIVEM TELAGEM (tela preta / travada / graficos)
REM ============================================================
:fix13
call :titulo "13 - Fivem Telagem (tela e graficos)"
call :passo 1/3 "Fechando o FiveM e o GTA..."
taskkill /f /im "FiveM*" >nul 2>&1
taskkill /f /im GTA5.exe >nul 2>&1
call :passo 2/3 "Limpando o cache do FiveM e o cache de shaders..."
call :limpapasta "%LOCALAPPDATA%\FiveM\FiveM.app\data\server-cache"
call :limpapasta "%LOCALAPPDATA%\FiveM\FiveM.app\data\server-cache-priv"
call :limpapasta "%LOCALAPPDATA%\FiveM\FiveM.app\data\nui-storage"
if exist "%LOCALAPPDATA%\FiveM\FiveM.app\data\cache" for /d %%D in ("%LOCALAPPDATA%\FiveM\FiveM.app\data\cache\*") do if /i not "%%~nxD"=="game" rd /s /q "%%D" >nul 2>&1
call :limpapasta "%LOCALAPPDATA%\D3DSCache"
call :passo 3/3 "Configuracao grafica do FiveM (resolucao, modo de tela)"
set "r="
set /p "r=  Resetar a configuracao grafica do FiveM? Guarda copia .bak (S/N): "
if /i "%r%"=="S" (
    if exist "%APPDATA%\CitizenFX\gta5_settings.xml" (
        copy /y "%APPDATA%\CitizenFX\gta5_settings.xml" "%APPDATA%\CitizenFX\gta5_settings.xml.bak" >nul 2>&1
        del /f /q "%APPDATA%\CitizenFX\gta5_settings.xml" >nul 2>&1
        call :ok "Configuracao grafica resetada (copia em gta5_settings.xml.bak)."
    ) else (
        call :aviso "Arquivo gta5_settings.xml nao encontrado."
    )
)
call :ok "Cache limpo. Abra o FiveM de novo."
goto :eof

REM ============================================================
REM [14] EPIC GAMES
REM ============================================================
:fix14
call :titulo "14 - Epic Games"
call :passo 1/2 "Fechando a Epic Games..."
for %%P in (EpicGamesLauncher.exe EpicWebHelper.exe UnrealCEFSubProcess.exe) do taskkill /f /im %%P >nul 2>&1
call :passo 2/2 "Limpando o cache web do launcher..."
for /d %%D in ("%LOCALAPPDATA%\EpicGamesLauncher\Saved\webcache*") do rd /s /q "%%D" >nul 2>&1
call :ok "Cache da Epic limpo. Abra o launcher de novo."
goto :eof

REM ============================================================
REM [15] DISK MANAGEMENT
REM ============================================================
:fix15
call :titulo "15 - Disk Management"
start "" diskmgmt.msc
call :ok "Gerenciamento de Disco aberto."
goto :eof

REM ============================================================
REM [16] EA LAUNCHER
REM ============================================================
:fix16
call :titulo "16 - EA Launcher"
call :passo 1/3 "Fechando o app da EA..."
for %%P in (EADesktop.exe EALauncher.exe EABackgroundService.exe EACefSubProcess.exe Origin.exe OriginWebHelperService.exe OriginClientService.exe) do taskkill /f /im %%P >nul 2>&1
call :passo 2/3 "Limpando o cache..."
call :limpapasta "%LOCALAPPDATA%\Electronic Arts\EA Desktop\Cache"
call :passo 3/3 "Reiniciando o servico da EA..."
net stop EABackgroundService >nul 2>&1
net start EABackgroundService >nul 2>&1
call :ok "Pronto. Abra o app da EA de novo."
goto :eof

REM ============================================================
REM [17] DIRECTX
REM ============================================================
:fix17
call :titulo "17 - DirectX"
call :passo 1/3 "Limpando o cache de shaders do DirectX..."
call :limpapasta "%LOCALAPPDATA%\D3DSCache"
call :passo 2/3 "Ativando recursos para jogos antigos (DirectPlay e .NET 3.5). Pode demorar..."
dism /online /enable-feature /featurename:DirectPlay /all /norestart >nul 2>&1
dism /online /enable-feature /featurename:NetFx3 /all /norestart >nul 2>&1
call :passo 3/3 "Abrindo o diagnostico do DirectX (dxdiag)..."
start "" dxdiag.exe
set "r="
set /p "r=  Abrir a pagina de download do DirectX da Microsoft? (S/N): "
if /i "%r%"=="S" start "" "https://www.microsoft.com/en-us/download/details.aspx?id=35"
call :ok "DirectX verificado."
goto :eof

REM ============================================================
REM [18] ABOUT SETTINGS
REM ============================================================
:fix18
call :titulo "18 - About Settings"
start "" ms-settings:about
call :ok "Pagina Sobre aberta."
goto :eof

REM ============================================================
REM [19] NETWORK SETTINGS
REM ============================================================
:fix19
call :titulo "19 - Network Settings"
start "" ms-settings:network
call :ok "Configuracoes de rede abertas."
goto :eof

REM ============================================================
REM [20] DEVICES SETTINGS
REM ============================================================
:fix20
call :titulo "20 - Devices Settings"
start "" ms-settings:connecteddevices
call :ok "Configuracoes de dispositivos abertas."
goto :eof

REM ============================================================
REM [21] SECURITY CENTER (UI)
REM ============================================================
:fix21
call :titulo "21 - Security Center (UI)"
call :passo 1/3 "Registrando de novo a interface do Seguranca do Windows..."
call :regpkg Microsoft.SecHealthUI
call :passo 2/3 "Iniciando os servicos da Central de Seguranca..."
net start SecurityHealthService >nul 2>&1
net start wscsvc >nul 2>&1
call :passo 3/3 "Abrindo o Seguranca do Windows..."
start "" windowsdefender:
call :ok "Interface de seguranca refeita."
goto :eof

REM ============================================================
REM [22] SYSTEM DIAGNOSTICS
REM ============================================================
:fix22
call :titulo "22 - System Diagnostics"
call :passo 1/1 "Gerando o relatorio de diagnostico do sistema (cerca de 60 segundos)..."
start "" perfmon.exe /report
call :ok "O relatorio abre sozinho quando terminar."
goto :eof

REM ============================================================
REM [23] MONITOR SETTINGS
REM ============================================================
:fix23
call :titulo "23 - Monitor Settings"
start "" ms-settings:display
call :ok "Configuracoes de tela abertas."
goto :eof

REM ============================================================
REM [24] ALL SOUND
REM ============================================================
:fix24
call :titulo "24 - All Sound"
call :passo 1/2 "Reiniciando os servicos de audio..."
call :reiniciaaudio
call :passo 2/2 "Abrindo as configuracoes de som..."
start "" ms-settings:sound
call :ok "Audio reiniciado."
goto :eof

REM ============================================================
REM [25] NIGHT LIGHT
REM ============================================================
:fix25
call :titulo "25 - Night Light"
call :passo 1/2 "Limpando a configuracao travada da Luz Noturna..."
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\DefaultAccount\Current\default$windows.data.bluelightreduction.bluelightreductionstate" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\CloudStore\Store\DefaultAccount\Current\default$windows.data.bluelightreduction.settings" /f >nul 2>&1
call :passo 2/2 "Abrindo a Luz Noturna..."
start "" ms-settings:nightlight
call :ok "Pronto. Se continuar bloqueada, reinicie o PC."
goto :eof

REM ============================================================
REM [26] NOTIFICATIONS
REM ============================================================
:fix26
call :titulo "26 - Notifications"
call :passo 1/2 "Ativando as notificacoes e reiniciando o servico..."
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\PushNotifications" /v ToastEnabled /t REG_DWORD /d 1 /f >nul 2>&1
reg delete "HKCU\Software\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" /v NoToastApplicationNotification /f >nul 2>&1
net stop WpnService >nul 2>&1
net start WpnService >nul 2>&1
call :passo 2/2 "Abrindo as configuracoes de notificacoes..."
start "" ms-settings:notifications
call :ok "Notificacoes ativadas."
goto :eof

REM ============================================================
REM [27] BRILHO VIA TECLAS
REM ============================================================
:fix27
call :titulo "27 - Brilho via Teclas"
call :passo 1/2 "Reiniciando o monitor generico (a tela pode piscar)..."
powershell -NoProfile -Command "Get-PnpDevice -Class Monitor -Status OK | ForEach-Object { Disable-PnpDevice -InstanceId $_.InstanceId -Confirm:$false; Start-Sleep 2; Enable-PnpDevice -InstanceId $_.InstanceId -Confirm:$false }" >nul 2>&1
call :passo 2/2 "Abrindo as configuracoes de tela..."
start "" ms-settings:display
call :ok "Teste as teclas de brilho. Se nao voltar, atualize o driver de video."
goto :eof

REM ============================================================
REM [28] USER IMAGE
REM ============================================================
:fix28
call :titulo "28 - User Image"
start "" ms-settings:yourinfo
call :ok "Configuracoes da foto da conta abertas."
goto :eof

REM ============================================================
REM [29] WEBCAM
REM ============================================================
:fix29
call :titulo "29 - WebCam"
call :passo 1/3 "Liberando o acesso a camera nas configuracoes de privacidade..."
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v Value /t REG_SZ /d Allow /f >nul 2>&1
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\webcam" /v Value /t REG_SZ /d Allow /f >nul 2>&1
call :passo 2/3 "Reiniciando o servico da camera e o dispositivo..."
net stop FrameServer >nul 2>&1
net start FrameServer >nul 2>&1
powershell -NoProfile -Command "Get-PnpDevice -Class Camera,Image -Status OK -ErrorAction SilentlyContinue | ForEach-Object { Disable-PnpDevice -InstanceId $_.InstanceId -Confirm:$false; Start-Sleep 2; Enable-PnpDevice -InstanceId $_.InstanceId -Confirm:$false }" >nul 2>&1
call :passo 3/3 "Abrindo as configuracoes de privacidade da camera..."
start "" ms-settings:privacy-webcam
call :ok "Camera reiniciada."
goto :eof

REM ============================================================
REM [30] ALL ERRORS W11
REM ============================================================
:fix30
call :titulo "30 - All Errors w11"
call :aviso "Isso demora. Nao feche a janela."
call :passo 1/2 "DISM: reparando a imagem do Windows..."
dism /online /cleanup-image /restorehealth
call :passo 2/2 "SFC: verificando e reparando arquivos do sistema..."
sfc /scannow
call :ok "Reparo concluido. Reinicie o PC."
goto :eof

REM ============================================================
REM [31] VOLUME ON W11
REM ============================================================
:fix31
call :titulo "31 - Volume on w11"
call :passo 1/3 "Reiniciando os servicos de audio..."
call :reiniciaaudio
call :passo 2/3 "Reiniciando o Explorer (barra de tarefas)..."
call :reiniciaexplorer
call :passo 3/3 "Abrindo o mixer de volume..."
start "" ms-settings:apps-volume
call :ok "Icone e controle de volume refeitos."
goto :eof

REM ============================================================
REM [32] START MENU W11
REM ============================================================
:fix32
call :titulo "32 - Start Menu w11"
call :passo 1/2 "Registrando de novo o Menu Iniciar e a barra de tarefas..."
call :regpkg Microsoft.Windows.ShellExperienceHost
call :regpkg Microsoft.Windows.StartMenuExperienceHost
call :regpkg MicrosoftWindows.Client.CBS
call :regpkg Microsoft.Windows.Search
call :passo 2/2 "Reiniciando o Explorer..."
call :reiniciaexplorer
call :ok "Menu Iniciar refeito."
goto :eof

REM ============================================================
REM [33] BLUETOOTH ON W11
REM ============================================================
:fix33
call :titulo "33 - Bluetooth on w11"
call :passo 1/3 "Reiniciando os servicos de Bluetooth e de dispositivos..."
powershell -NoProfile -Command "foreach ($n in 'bthserv','BTAGService','BthAvctpSvc','DeviceAssociationService') { Set-Service $n -StartupType Manual -ErrorAction SilentlyContinue; Restart-Service $n -Force -ErrorAction SilentlyContinue }" >nul 2>&1
call :passo 2/3 "Reiniciando o adaptador Bluetooth..."
powershell -NoProfile -Command "Get-PnpDevice -Class Bluetooth -Status OK | ForEach-Object { Disable-PnpDevice -InstanceId $_.InstanceId -Confirm:$false; Start-Sleep 2; Enable-PnpDevice -InstanceId $_.InstanceId -Confirm:$false }" >nul 2>&1
call :passo 3/3 "Abrindo as configuracoes de Bluetooth..."
start "" ms-settings:bluetooth
call :ok "Bluetooth reiniciado. O botao deve voltar nas Configuracoes rapidas."
goto :eof

REM ============================================================
REM [34] QUICK ALT+TAB
REM ============================================================
:fix34
call :titulo "34 - Quick ALT+TAB"
call :passo 1/1 "Alt+Tab mostrando so as janelas abertas (sem abas do Edge)..."
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v MultiTaskingAltTabFilter /t REG_DWORD /d 3 /f >nul 2>&1
call :ok "Alt+Tab rapido ativado."
goto :eof

REM ============================================================
REM [35] CLIPBOARD WIN+V
REM ============================================================
:fix35
call :titulo "35 - Clipboard WIN+V"
call :passo 1/2 "Ativando o historico da area de transferencia..."
reg add "HKCU\Software\Microsoft\Clipboard" /v EnableClipboardHistory /t REG_DWORD /d 1 /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v AllowClipboardHistory /f >nul 2>&1
call :passo 2/2 "Reiniciando o servico da area de transferencia..."
powershell -NoProfile -Command "Get-Service cbdhsvc* | ForEach-Object { Restart-Service $_.Name -Force -ErrorAction SilentlyContinue }" >nul 2>&1
call :ok "Pronto. Teste com Win+V."
goto :eof

REM ============================================================
REM [36] PIN SIGN-IN
REM ============================================================
:fix36
call :titulo "36 - PIN Sign-in"
call :aviso "Isso APAGA o PIN atual e os dados do Windows Hello (digital/rosto). Voce cria de novo depois."
set "r="
set /p "r=  Continuar? (S/N): "
if /i not "%r%"=="S" goto :eof
call :passo 1/2 "Limpando a pasta NGC (dados do PIN)..."
net stop NgcCtnrSvc /y >nul 2>&1
net stop NgcSvc /y >nul 2>&1
takeown /f "%SystemRoot%\ServiceProfiles\LocalService\AppData\Local\Microsoft\NGC" /r /d y >nul 2>&1
icacls "%SystemRoot%\ServiceProfiles\LocalService\AppData\Local\Microsoft\NGC" /grant Administrators:F /t >nul 2>&1
rd /s /q "%SystemRoot%\ServiceProfiles\LocalService\AppData\Local\Microsoft\NGC" >nul 2>&1
net start NgcSvc >nul 2>&1
net start NgcCtnrSvc >nul 2>&1
call :passo 2/2 "Abrindo as opcoes de entrada para criar o PIN de novo..."
start "" ms-settings:signinoptions
call :ok "Pronto. Crie o PIN novo em Opcoes de entrada."
goto :eof

REM ============================================================
REM [37] PASSWORD LOGIN
REM ============================================================
:fix37
call :titulo "37 - Password login"
call :passo 1/2 "Liberando o login por senha..."
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\PasswordLess\Device" /v DevicePasswordLessBuildVersion /t REG_DWORD /d 0 /f >nul 2>&1
call :passo 2/2 "Abrindo as opcoes de entrada..."
start "" ms-settings:signinoptions
call :ok "Opcao de senha liberada. Saia e entre de novo para ver."
goto :eof

REM ============================================================
REM [38] SIGN IN MICROSOFT
REM ============================================================
:fix38
call :titulo "38 - Sign in Microsoft"
call :passo 1/3 "Iniciando o servico de login da conta Microsoft..."
sc config wlidsvc start= demand >nul 2>&1
net start wlidsvc >nul 2>&1
call :passo 2/3 "Sincronizando o relogio (hora errada impede o login)..."
net start w32time >nul 2>&1
w32tm /resync >nul 2>&1
call :passo 3/3 "Registrando de novo os componentes de login..."
call :regpkg Microsoft.AAD.BrokerPlugin
call :regpkg Microsoft.AccountsControl
call :regpkg Microsoft.Windows.CloudExperienceHost
start "" ms-settings:emailandaccounts
call :ok "Tente entrar na conta Microsoft de novo."
goto :eof

REM ============================================================
REM [39] KEYBOARD BUTTONS
REM ============================================================
:fix39
call :titulo "39 - Keyboard Buttons"
call :passo 1/2 "Restaurando os padroes de Teclas de Aderencia, Filtro e Alternancia..."
reg add "HKCU\Control Panel\Accessibility\StickyKeys" /v Flags /t REG_SZ /d 506 /f >nul 2>&1
reg add "HKCU\Control Panel\Accessibility\ToggleKeys" /v Flags /t REG_SZ /d 58 /f >nul 2>&1
reg add "HKCU\Control Panel\Accessibility\Keyboard Response" /v Flags /t REG_SZ /d 126 /f >nul 2>&1
call :passo 2/2 "Reiniciando o servico de entrada de texto..."
taskkill /f /im ctfmon.exe >nul 2>&1
start "" ctfmon.exe
start "" ms-settings:easeofaccess-keyboard
call :ok "Padroes restaurados. Teste o teclado."
goto :eof

REM ============================================================
REM [40] PRINTER
REM ============================================================
:fix40
call :titulo "40 - Printer"
call :passo 1/3 "Parando o spooler de impressao..."
net stop spooler /y >nul 2>&1
call :passo 2/3 "Limpando a fila de impressao travada..."
del /f /q "%SystemRoot%\System32\spool\PRINTERS\*" >nul 2>&1
call :passo 3/3 "Iniciando o spooler de novo..."
net start spooler >nul 2>&1
start "" ms-settings:printers
call :ok "Fila limpa e spooler reiniciado."
goto :eof

REM ============================================================
REM [41] REALTEK AUDIO
REM ============================================================
:fix41
call :titulo "41 - Realtek Audio"
call :passo 1/3 "Reiniciando os servicos de audio..."
call :reiniciaaudio
call :passo 2/3 "Reiniciando o dispositivo Realtek..."
powershell -NoProfile -Command "Get-PnpDevice -Status OK | Where-Object { $_.FriendlyName -like '*Realtek*' -and ($_.Class -eq 'MEDIA' -or $_.Class -eq 'AudioEndpoint') } | ForEach-Object { Disable-PnpDevice -InstanceId $_.InstanceId -Confirm:$false; Start-Sleep 2; Enable-PnpDevice -InstanceId $_.InstanceId -Confirm:$false }" >nul 2>&1
call :passo 3/3 "Abrindo as configuracoes de som..."
start "" ms-settings:sound
call :ok "Audio Realtek reiniciado."
goto :eof

REM ============================================================
REM [42] SYSTEM DEFRAG
REM ============================================================
:fix42
call :titulo "42 - System Defrag"
call :passo 1/1 "Otimizando os discos (TRIM no SSD / desfragmentacao no HD). Pode demorar..."
defrag /C /O
call :ok "Discos otimizados."
goto :eof

REM ============================================================
REM [43] SYSTEM RESTORE
REM ============================================================
:fix43
call :titulo "43 - System Restore"
echo %P%  [1]%W% Criar um ponto de restauracao agora%X%
echo %P%  [2]%W% Abrir a Restauracao do Sistema%X%
echo %P%  [3]%W% Ativar a protecao do sistema no disco do Windows%X%
echo.
set "rs="
set /p "rs=  Escolha: "
if "%rs%"=="1" (
    powershell -NoProfile -Command "Enable-ComputerRestore -Drive ($env:SystemDrive + '\'); Checkpoint-Computer -Description 'NASCIMENTO FIX' -RestorePointType MODIFY_SETTINGS"
    call :ok "Ponto de restauracao criado (o Windows permite 1 a cada 24 horas)."
)
if "%rs%"=="2" start "" rstrui.exe
if "%rs%"=="3" (
    powershell -NoProfile -Command "Enable-ComputerRestore -Drive ($env:SystemDrive + '\')" >nul 2>&1
    call :ok "Protecao do sistema ativada."
)
goto :eof

REM ============================================================
REM [44] REPAIR WINDOWS
REM ============================================================
:fix44
call :titulo "44 - Repair Windows"
call :aviso "Isso demora bastante. Nao feche a janela."
call :passo 1/4 "Verificando o disco (somente leitura)..."
chkdsk %SystemDrive% /scan
call :passo 2/4 "Limpando componentes antigos do Windows..."
dism /online /cleanup-image /startcomponentcleanup
call :passo 3/4 "Reparando a imagem do Windows..."
dism /online /cleanup-image /restorehealth
call :passo 4/4 "Verificando os arquivos do sistema..."
sfc /scannow
call :ok "Reparo concluido. Reinicie o PC."
set "r="
set /p "r=  Abrir as opcoes de recuperacao do Windows? (S/N): "
if /i "%r%"=="S" start "" ms-settings:recovery
goto :eof
