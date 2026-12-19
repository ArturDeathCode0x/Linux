#!/bin/bash

GREEN='\033[1;32m'
BLUE='\033[1;34m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
RESET='\033[0m'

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
