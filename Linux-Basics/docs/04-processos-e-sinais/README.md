<div align="center">

# ⚙️ 04 — Gerenciamento de Processos e Sinais POSIX

**Ciclo de Vida (`fork`/`exec`), Estados de Execução, Sinais (`SIGTERM`, `SIGKILL`, `SIGHUP`) e Monitoramento**

[![Módulo 04](https://img.shields.io/badge/Módulo-04%20%2F%2010-1793D1?style=for-the-badge)](../README.md)
[![POSIX](https://img.shields.io/badge/Controle-Processos%20%26%20Sinais-2EA043?style=for-the-badge)](../README.md)

[⬅ Módulo 03](../03-permissoes-e-propriedade/README.md) • [Índice](../README.md) • [Módulo 05: Pacman & AUR ➡](../05-gerenciamento-pacotes-pacman-aur/README.md)

</div>

---

## 📌 Fundamentação Teórica

Um **processo** é uma instância ativa de um programa em execução na memória, identificada por um número único (**PID — *Process ID***) e vinculada a um processo pai (**PPID — *Parent Process ID***). No Linux moderno, o primeiro processo criado pelo kernel após o boot é o **`systemd` (PID 1)**, ancestral de todos os demais processos do espaço do usuário.

![Gerenciamento de Processos e Sinais POSIX](./img/04-processos-sinais.svg)

---

## 🔄 Estados de um Processo no Kernel

| Código | Estado | Descrição Técnica |
| :---: | :--- | :--- |
| **`R`** | *Running / Runnable* | Em execução ativa na CPU ou pronto na fila do escalonador. |
| **`S`** | *Interruptible Sleep* | Aguardando evento (entrada de teclado, pacote de rede, timer); pode ser acordado por sinais. |
| **`D`** | *Uninterruptible Sleep* | Aguardando operação crítica de I/O (disco/kernel); não responde a sinais até concluir. |
| **`T`** | *Stopped* | Execução suspensa manualmente (`Ctrl+Z` / `SIGSTOP`) ou via depurador (`gdb`). |
| **`Z`** | *Zombie (Defunct)* | Processo finalizado que ainda aguarda o processo pai ler seu código de saída via `wait()`. |

---

## 📡 Sinais POSIX Essenciais

Os sinais são interrupções assíncronas enviadas pelo kernel ou por usuários para controlar processos:

| Sinal | Número | Ação Padrão | Uso Operacional |
| :--- | :---: | :--- | :--- |
| **`SIGHUP`** | `1` | Recarregar / Terminar | Instrui daemons (Nginx, SSHD) a relerem arquivos de configuração sem derrubar conexões. |
| **`SIGINT`** | `2` | Interromper (`Ctrl+C`) | Solicita interrupção limpa a partir do terminal controlador. |
| **`SIGKILL`** | `9` | Término Imediato | Encerra o processo diretamente no kernel; **não pode ser capturado nem ignorado** (não salva dados). |
| **`SIGTERM`** | `15` | Término Gracioso | Sinal padrão do comando `kill`; permite que o processo feche arquivos e sockets antes de sair. |
| **`SIGSTOP`** | `19` | Pausar Execução | Congela o processo na memória (retomado com `SIGCONT` / `18`). |

---

## 🛠️ Comandos de Monitoramento e Controle

```bash
# Listar árvore hierárquica de processos com PIDs
pstree -p

# Inspecionar processos que mais consomem memória RAM
ps aux --sort=-%mem | head -n 10

# Encerrar processo graciosamente (SIGTERM 15) e forçadamente (SIGKILL 9)
kill -15 <PID>
kill -9 <PID>

# Ajustar prioridade de escalonamento (Niceness: -20 maior prioridade a +19 menor)
nice -n 10 ./tarefa_pesada.sh
```

---

<div align="center">

[⬅ Módulo 03](../03-permissoes-e-propriedade/README.md) • [Índice](../README.md) • [Módulo 05: Pacman & AUR ➡](../05-gerenciamento-pacotes-pacman-aur/README.md)

</div>
