# Otimização — By Nascimento

Menu em `.bat` com **44 correções e otimizações para Windows e jogos**, tudo em um único arquivo, com visual colorido no CMD. Escolha o número, o script faz a correção e volta ao menu.

> Arquivo principal: **`Otimizacao.bat`**

---

## Como baixar e usar

1. Clique em **`Otimizacao.bat`** aqui no repositório.
2. Clique em **Download raw file** (ícone de download no canto superior direito do arquivo).
3. Clique com o botão direito no arquivo baixado e escolha **Executar como administrador**
   (se você abrir normalmente, o script pede a permissão sozinho).
4. Digite o número da correção e aperte **Enter**. Digite `0` para sair.

> Se o Windows mostrar o aviso do SmartScreen, clique em **Mais informações → Executar assim mesmo**.
> O código é aberto: você pode ler o arquivo inteiro antes de rodar.

## O que tem no menu

| # | Correção | # | Correção | # | Correção |
|---|---|---|---|---|---|
| 1 | Windows Update | 16 | EA Launcher | 31 | Volume no Windows 11 |
| 2 | Microsoft Store | 17 | DirectX | 32 | Menu Iniciar (Win 11) |
| 3 | Xbox | 18 | Configurações Sobre | 33 | Bluetooth (Win 11) |
| 4 | Bluetooth | 19 | Configurações de rede | 34 | Alt+Tab rápido |
| 5 | Toda a internet | 20 | Configurações de dispositivos | 35 | Clipboard Win+V |
| 6 | Firewall do Windows | 21 | Central de Segurança | 36 | Login com PIN |
| 7 | Driver NVIDIA | 22 | Diagnóstico do sistema | 37 | Login com senha |
| 8 | Minecraft Launcher | 23 | Configurações de monitor | 38 | Login Microsoft |
| 9 | Apps da Microsoft | 24 | Todo o som | 39 | Botões do teclado |
| 10 | GHUB | 25 | Luz noturna | 40 | Impressora |
| 11 | GTA (Rockstar) | 26 | Notificações | 41 | Áudio Realtek |
| 12 | CFG (Valorant) | 27 | Brilho pelas teclas | 42 | Desfragmentar / TRIM |
| 13 | FiveM (telagem) | 28 | Imagem do usuário | 43 | Restauração do sistema |
| 14 | Epic Games | 29 | WebCam | 44 | Reparar o Windows |
| 15 | Gerenciamento de disco | 30 | Todos os erros do Win 11 | | |

## Avisos importantes

- Rode sempre **como administrador**.
- A opção **36 (PIN)** apaga o PIN e os dados do Windows Hello — o script pergunta antes de continuar.
- A opção **44 (Reparar o Windows)** demora bastante (CHKDSK, DISM e SFC). Não feche a janela.
- Antes de usar as correções mais pesadas, use a opção **43** para criar um **ponto de restauração**.
- O script não baixa nada escondido: ele só usa comandos do próprio Windows (`net`, `sc`, `reg`, `dism`, `sfc`, PowerShell).

## Requisitos

- Windows 10 ou Windows 11
- Permissão de administrador

## Créditos

Feito por **Nascimento**.
