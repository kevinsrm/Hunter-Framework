
# ☠️ HUNTER FRAMEWORK

**Remote ADB Control Tool**

*Modified and maintained by [kevinsrm](https://github.com/kevinsrm)*

Hunter Framework é uma ferramenta de linha de comando em Python para gerenciar dispositivos Android por meio do **Android Debug Bridge (ADB)**. O projeto reúne conexão ADB sem fio, gerenciamento de dispositivos, operações com arquivos, instalação de APKs, informações do aparelho, logs e espelhamento de tela.

> Use o Hunter Framework somente em dispositivos próprios ou em dispositivos para os quais você tenha autorização explícita.

## Recursos

- Conexão ADB por Wi-Fi.
- Pareamento moderno do Android 11 ou superior usando código de seis dígitos.
- Configuração separada da porta de pareamento e da porta de conexão.
- Listagem e seleção de dispositivos conectados.
- Shell ADB e execução de comandos.
- Instalação e remoção de APKs.
- Captura de tela e gravação de tela.
- Informações do dispositivo e da bateria.
- Backup e restauração via ADB.
- Envio, recebimento, listagem e exclusão de arquivos.
- Operações em lote de transferência de arquivos.
- Visualização de logs do Android (Logcat).
- Compactação e descompactação ZIP/GZIP.
- Espelhamento de tela com ADB e FFplay (opção 17).

## Dependências: instale somente o que for usar

O instalador configura apenas as dependências básicas. **Não é necessário instalar FFmpeg, FFplay ou Termux:X11 para usar as outras funções do Hunter Framework.**

| Componente | Quando é necessário |
|---|---|
| Python 3 | Execução do Hunter Framework |
| ADB / Android Platform Tools | Conexão e gerenciamento dos dispositivos |
| `python3-tqdm` | Barra de progresso utilizada pelo programa |
| FFmpeg / FFplay | Somente para o espelhamento da opção 17 |
| Termux:X11 | Somente para exibir a janela do espelhamento no Android usando Termux |

Instale dependências opcionais apenas quando for utilizar o recurso correspondente.

## Instalação no Android usando Termux e Ubuntu

Este guia considera o uso do Termux com Ubuntu instalado por meio do `proot-distro`.

### 1. Preparar o Termux

No Termux, fora do Ubuntu, execute:

```bash
pkg update && pkg upgrade -y
pkg install proot-distro git -y
```

Se ainda não tiver o Ubuntu instalado:

```bash
proot-distro install ubuntu
```

Entre no Ubuntu:

```bash
proot-distro login ubuntu --shared-tmp
```

### 2. Baixar o Hunter Framework

Dentro do Ubuntu, instale o Git caso ainda não esteja disponível:

```bash
apt update
apt install git -y
```

Clone o repositório. Substitua `SEU_USUARIO` pelo nome de usuário ou organização que hospeda o projeto no GitHub:

```bash
git clone https://github.com/SEU_USUARIO/Hunter-Framework.git
cd Hunter-Framework
```

Se preferir, baixe o ZIP pelo botão **Code > Download ZIP** na página do repositório e extraia o conteúdo no Ubuntu.

### 3. Instalar

Dentro da pasta do projeto:

```bash
chmod +x setup.sh
./setup.sh
```

O instalador configura as dependências básicas e cria o comando `hunter`.

Depois da instalação, inicie o programa de qualquer diretório com:

```bash
hunter
```

O instalador atual foi preparado para Ubuntu/Debian com `apt`. Em outras distribuições, as dependências precisam ser instaladas manualmente.

## Conectar um dispositivo Android por pareamento sem fio

O método principal do Hunter Framework utiliza a função **Depuração sem fio** do Android. Em versões compatíveis, normalmente Android 11 ou superior, o sistema disponibiliza uma porta de pareamento, um código de seis dígitos e uma porta de conexão.

> **Atenção:** a porta de pareamento e a porta de conexão são diferentes. Não use uma no lugar da outra.

### 1. Ativar as opções do desenvolvedor

No Android:

1. Abra **Configurações > Sobre o telefone**.
2. Toque várias vezes em **Número da versão** (o caminho pode variar conforme o fabricante).
3. Volte às configurações e abra **Opções do desenvolvedor**.
4. Ative **Depuração sem fio**.

### 2. Abrir a tela de pareamento

1. Entre em **Depuração sem fio**.
2. Toque em **Parear dispositivo com código de pareamento**.
3. O Android exibirá um endereço IP, uma porta de pareamento e um código de seis dígitos.
4. Deixe essa tela aberta enquanto realiza o pareamento.

### 3. Fazer o pareamento no Hunter

No Hunter Framework, selecione:

```text
[2] Connect to a Device
```

Informe os dados solicitados:

1. **Device IP:** endereço IP mostrado pelo Android.
2. **Connection port:** porta de conexão exibida na tela principal de Depuração sem fio.
3. **Already paired?:** responda `n` se ainda não pareou o computador/ambiente com o dispositivo.
4. **Pairing port:** porta exibida na janela **Parear dispositivo com código**.
5. **6-digit pairing code:** código mostrado pelo Android.

O Hunter executará o pareamento com `adb pair` e, em seguida, tentará conectar usando `adb connect` e a porta de conexão informada.

Se o dispositivo já estiver pareado, responda `y` à pergunta correspondente. Nesse caso, o programa não solicitará novamente a porta de pareamento nem o código; informe a porta de conexão atual.

### 4. Confirmar a conexão

No menu principal, selecione:

```text
[1] Show Connected Devices
```

Ou, no terminal do Ubuntu, execute:

```bash
adb devices
```

O dispositivo conectado deve aparecer com o endereço IP e a porta, seguido do estado `device`.

### Dicas para conexão

- Para a conexão direta por Depuração sem fio, mantenha o celular e o ambiente que executa o ADB na mesma rede local, normalmente no mesmo Wi-Fi.
- As portas podem mudar quando a Depuração sem fio é reiniciada. Confira os valores atuais no Android.
- Se a conexão falhar, confirme IP, porta de conexão, porta de pareamento, código e permissões de firewall.
- A conexão ADB direta não cria, por si só, uma conexão mundial pela internet. Para redes diferentes, seria necessária uma rede privada/VPN configurada entre os dispositivos.
- **Não exponha a porta ADB diretamente à internet.** Isso pode permitir acesso indevido ao dispositivo.
- Não tente conectar a dispositivos encontrados em mecanismos de busca como Shodan. Conecte-se somente a dispositivos próprios ou autorizados.

## Espelhamento de tela — opção 17

O espelhamento utiliza `adb`, `screenrecord` e `ffplay`. No cenário Termux + Ubuntu, o **Termux:X11** fornece a janela gráfica.

**Esses componentes são opcionais.** Se você não pretende usar a opção 17, pule esta seção; as outras funções ADB não precisam deles.

### 1. Instalar o aplicativo Termux:X11

Instale o APK pelo repositório oficial:

- [Termux:X11 — GitHub oficial e downloads](https://github.com/termux/termux-x11)

Use também o repositório oficial do projeto para consultar instruções e versões. Evite APKs de sites não oficiais.

### 2. Instalar o pacote Termux:X11 no Termux

No Termux normal, fora do Ubuntu:

```bash
pkg install x11-repo -y
pkg install termux-x11-nightly -y
```

Abra o aplicativo Termux:X11 no Android pelo menos uma vez.

### 3. Iniciar o servidor gráfico

No Termux normal:

```bash
termux-x11 :1 &
```

Mantenha o servidor ativo.

### 4. Instalar FFmpeg/FFplay no Ubuntu

Entre no Ubuntu com o compartilhamento de diretório temporário:

```bash
proot-distro login ubuntu --shared-tmp
```

Dentro do Ubuntu:

```bash
apt update
apt install ffmpeg -y
```

Confira se o FFplay foi instalado:

```bash
ffplay -version
```

### 5. Configurar a tela gráfica no Ubuntu

Ainda dentro do Ubuntu:

```bash
export DISPLAY=:1
```

Se abrir uma nova sessão do Ubuntu, execute novamente esse comando.

### 6. Iniciar o espelhamento

Com o Termux:X11 aberto, o servidor gráfico ativo e o dispositivo conectado ao ADB:

```bash
hunter
```

No menu do Hunter Framework, selecione:

```text
[17] Mirror Screen
```

O programa usará o dispositivo ADB selecionado e abrirá a transmissão pelo FFplay. Para encerrar, feche a janela do FFplay ou interrompa o processo.

**Observação sobre duração:** a função usa o `screenrecord` do Android, que possui limite de duração por gravação (normalmente até 180 segundos). Portanto, a transmissão atual pode terminar após esse período.

### Links úteis

- [Termux — GitHub oficial](https://github.com/termux/termux-app)
- [Termux:X11 — GitHub oficial](https://github.com/termux/termux-x11)
- [FFmpeg — site oficial](https://ffmpeg.org/)
- [Android Debug Bridge (ADB) — documentação Android](https://developer.android.com/tools/adb)

## Menu de funções

| Opção | Função |
|---:|---|
| 1 | Mostrar dispositivos conectados |
| 2 | Conectar a um dispositivo |
| 3 | Desconectar dispositivos |
| 4 | Acessar o shell do dispositivo |
| 5 | Instalar APK |
| 6 | Instalar vários APKs |
| 7 | Tirar captura de tela |
| 8 | Gravar a tela |
| 9 | Listar aplicativos instalados |
| 10 | Reiniciar dispositivo |
| 11 | Fazer backup |
| 12 | Restaurar backup |
| 13 | Enviar arquivo (opção identificada como transferência segura no menu) |
| 14 | Receber arquivo (opção identificada como transferência segura no menu) |
| 15 | Desinstalar aplicativo |
| 16 | Mostrar informações do dispositivo |
| 17 | Espelhar a tela |
| 18 | Executar comando personalizado |
| 19 | Shell interativo |
| 20 | Listar arquivos no dispositivo |
| 21 | Excluir arquivo no dispositivo |
| 22 | Verificar informações da bateria |
| 23 | Executar script |
| 24 | Navegador interativo de arquivos |
| 25 | Transferência de arquivos em lote |
| 26 | Conectar via Wi-Fi ADB (método TCP/IP legado) |
| 27 | Compactar/descompactar arquivos |
| 28 | Visualizar logs do dispositivo (Logcat) |
| 0 | Sair |

Algumas operações dependem das permissões concedidas pelo Android, da versão do sistema e do estado da conexão ADB.

**Nota de validação:** no código desta versão, as opções 13 e 14 fazem referência a `cipher_suite`, mas essa variável não está inicializada. A transferência criptografada precisa ser corrigida e testada antes de ser considerada funcional ou segura.

## Segurança e uso responsável

O Hunter Framework oferece acesso a operações que podem alterar dados e configurações do dispositivo.

- Use apenas em aparelhos próprios ou com autorização explícita.
- Revise comandos antes de executá-los, especialmente nas opções de shell, comando personalizado, scripts e exclusão de arquivos.
- Tenha cuidado com desinstalação de aplicativos, restauração de backups e operações de arquivos.
- Não execute comandos destrutivos sem compreender seus efeitos.
- Não exponha ADB diretamente à internet.
- Faça backup dos dados importantes antes de operações de manutenção.

O ADB sem privilégios de root possui limitações impostas pelo Android. O acesso disponível varia conforme o dispositivo, as permissões e a configuração do sistema.

## Logs

O Hunter Framework grava seus logs em:

```text
logs/hunter_framework.log
```

Eles podem ajudar a identificar erros de conexão e acompanhar operações realizadas.

## Licença e créditos

Este projeto contém código derivado de um projeto anterior distribuído sob a licença MIT. O aviso de copyright e a licença original foram mantidos no arquivo [LICENSE](LICENSE), conforme os termos da licença.

As modificações e a manutenção desta versão são realizadas por **kevinsrm**.

Consulte o arquivo `LICENSE` antes de redistribuir ou modificar o projeto.

---

**HUNTER FRAMEWORK v2.0**

*Modified by kevinsrm*
