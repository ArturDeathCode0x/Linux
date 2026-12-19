# DEATHCODE - CRON MANAGER

## Gerenciamento de tarefas agendadas no Linux

O **Cron** é um serviço utilizado para executar comandos e scripts automaticamente em horários programados. Ele é útil para backups, manutenção, monitoramento e outras tarefas recorrentes.

Este projeto contém um menu interativo em Bash para gerenciar o serviço `cronie` e as tarefas do usuário no `crontab`.

## Requisitos

- Arch Linux ou distribuição que utilize `systemd`
- Bash
- `cronie`
- `crontab`
- `systemctl`

## 1. Instalação no Arch Linux

Instale o pacote:

```bash
sudo pacman -S cronie
```

Habilite e inicie o serviço:

```bash
sudo systemctl enable --now cronie
```

Verifique o status:

```bash
systemctl status cronie
```

## 2. O que é Crontab?

O `crontab` permite criar, editar, listar e remover tarefas agendadas do usuário.

| Comando | Função |
|---|---|
| `crontab -e` | Editar tarefas agendadas |
| `crontab -l` | Listar tarefas |
| `crontab -r` | Remover todas as tarefas do usuário |
| `sudo crontab -e` | Editar as tarefas do usuário root |

> Atenção: `crontab -r` remove todas as tarefas do usuário sem pedir confirmação. Use com cuidado.

## 3. Estrutura de uma tarefa Cron

Uma entrada possui cinco campos de data e hora, seguidos pelo comando:

```text
* * * * * comando
| | | | |
| | | | +--- Dia da semana (0-7; domingo pode ser 0 ou 7)
| | | +----- Mês (1-12)
| | +------- Dia do mês (1-31)
| +--------- Hora (0-23)
+----------- Minuto (0-59)
```

### Exemplos

| Expressão | Execução |
|---|---|
| `* * * * *` | A cada minuto |
| `*/5 * * * *` | A cada 5 minutos |
| `0 * * * *` | No início de cada hora |
| `0 8 * * *` | Todos os dias às 08h |
| `0 */2 * * *` | A cada 2 horas |
| `0 8 * * 1` | Toda segunda-feira às 08h |

## 4. Código do projeto

O arquivo `cron-manager.sh` apresenta um menu para listar e editar tarefas e consultar ou controlar o serviço `cronie`.

```bash
#!/bin/bash

GREEN='\\033[1;32m'
BLUE='\\033[1;34m'
YELLOW='\\033[1;33m'
RED='\\033[1;31m'
RESET='\\033[0m'

while true; do
    clear

    echo -e "${GREEN}"
    echo "================================"
    echo "       DEATHCODE - CRON MANAGER"
    echo "================================"
    echo -e "${RESET}"

    echo -e "${BLUE}[1]${RESET} Listar tarefas agendadas"
    echo -e "${BLUE}[2]${RESET} Editar Crontab"
    echo -e "${BLUE}[3]${RESET} Ver status do Cron"
    echo -e "${BLUE}[4]${RESET} Iniciar Cron"
    echo -e "${BLUE}[5]${RESET} Parar Cron"
    echo -e "${BLUE}[6]${RESET} Reiniciar Cron"
    echo -e "${BLUE}[7]${RESET} Sair"

    echo
    read -r -p "Escolha uma opção: " opcao

    case "$opcao" in
        1)
            echo -e "${YELLOW}Tarefas agendadas:${RESET}"
            crontab -l || echo "Nenhuma tarefa encontrada."
            ;;
        2)
            crontab -e
            ;;
        3)
            systemctl status cronie --no-pager
            ;;
        4)
            sudo systemctl start cronie
            echo -e "${GREEN}Cron iniciado!${RESET}"
            ;;
        5)
            sudo systemctl stop cronie
            echo -e "${RED}Cron parado!${RESET}"
            ;;
        6)
            sudo systemctl restart cronie
            echo -e "${GREEN}Cron reiniciado!${RESET}"
            ;;
        7)
            echo -e "${GREEN}Saindo...${RESET}"
            exit 0
            ;;
        *)
            echo -e "${RED}Opção inválida!${RESET}"
            ;;
    esac

    echo
    read -r -p "Pressione ENTER para continuar..."
done
```

## 5. Entendendo as partes principais

### Variáveis de cores

As variáveis armazenam códigos ANSI para colorir as mensagens exibidas no terminal.

### `while true`

Mantém o menu em execução até que o usuário escolha sair.

### `case`

Analisa a opção digitada e executa o bloco correspondente.

### `crontab -l` e `crontab -e`

O primeiro lista as tarefas do usuário atual; o segundo abre o editor para criar ou alterar tarefas.

### `systemctl`

Controla o serviço `cronie`: `start` inicia, `stop` interrompe, `restart` reinicia e `status` consulta o estado.

## 6. Como executar

Dê permissão de execução:

```bash
chmod +x cron-manager.sh
```

Execute:

```bash
./cron-manager.sh
```

As opções de iniciar, parar e reiniciar o serviço solicitam privilégios administrativos por meio do `sudo`.

## 7. Laboratório prático: criar uma tarefa automática

Crie um script de monitoramento:

```bash
nano ~/monitoramento.sh
```

Conteúdo:

```bash
#!/bin/bash
echo "Sistema monitorado: $(date)" >> "$HOME/monitoramento.log"
```

Dê permissão:

```bash
chmod +x ~/monitoramento.sh
```

Abra o Crontab:

```bash
crontab -e
```

Adicione a linha abaixo, substituindo `SEU_USUARIO` pelo nome do seu usuário:

```cron
*/5 * * * * /home/SEU_USUARIO/monitoramento.sh
```

O script será executado a cada cinco minutos. Confira o arquivo:

```bash
cat ~/monitoramento.log
```

**Observação:** o Cron utiliza o ambiente e o fuso horário do sistema. Para scripts agendados, prefira caminhos absolutos e não dependa de variáveis de ambiente que só existem no terminal interativo.

## 8. O que pratiquei

- Administração de serviços com Systemd
- Automação de tarefas com Cron
- Uso do Crontab
- Estruturas condicionais com `case`
- Laços de repetição com `while`
- Variáveis e cores ANSI no Bash
- Execução automática de scripts

## Conclusão

Projeto desenvolvido para praticar administração Linux, automação e Shell Script, conhecimentos úteis em infraestrutura e segurança da informação.

**Autor:** DeathCode  
**Área de estudo:** Linux | Segurança da Informação

*O processo pode ser lento, mas no final dá certo!*
