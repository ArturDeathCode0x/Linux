<div align="center">

# 🐧 LinuxBasic — Arquitetura, Administração e Segurança em Sistemas Linux

**Repositório Modular de Estudos Práticos em Linux & Arch Linux com Documentação Individual por Tópico**

[![Arch Linux](https://img.shields.io/badge/Foco-Arch%20Linux%20%26%20POSIX-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)](#-mapa-de-tópicos-do-repositório)
[![Módulos](https://img.shields.io/badge/Estrutura-10%20Módulos%20Independentes-2EA043?style=for-the-badge)](#-mapa-de-tópicos-do-repositório)
[![Cybersecurity Focus](https://img.shields.io/badge/Segurança-Hardening%20%26%20Admin-8B0000?style=for-the-badge)](#-mapa-de-tópicos-do-repositório)

[Explorar Módulos](#-mapa-de-tópicos-do-repositório) • [Estrutura de Pastas](#-estrutura-de-pastas) • [Autor & GitHub](#-autor)

</div>

---

## 📌 Sobre o Repositório

Este repositório organiza os fundamentos essenciais de **Sistemas Operacionais Linux** de forma **modular**, separando cada assunto em seu próprio diretório com um **`README.md` dedicado**, fundamentos teóricos, comandos comentados, diagramas técnicos em SVG e boas práticas de segurança.

---

## 🧭 Mapa de Tópicos do Repositório

| Módulo | Diretório | Conceitos-Chave | Documentação |
| :---: | :--- | :--- | :---: |
| **01** | [`01-kernel-e-distribuicoes/`](./01-kernel-e-distribuicoes/README.md) | Kernel monolítico, Ring 0 vs. Ring 3, GNU, SysVinit vs. systemd e famílias de distros | [Acessar](./01-kernel-e-distribuicoes/README.md) |
| **02** | [`02-hierarquia-arquivos-fhs/`](./02-hierarquia-arquivos-fhs/README.md) | Padrão FHS (`/`), `/etc`, `/var`, `/usr`, `/proc`, `/sys`, `/dev` e sistemas de arquivos virtuais | [Acessar](./02-hierarquia-arquivos-fhs/README.md) |
| **03** | [`03-permissoes-e-propriedade/`](./03-permissoes-e-propriedade/README.md) | Modelo DAC (`rwx`), cálculo octal (`754`), `chmod`, `chown`, `umask` e bits especiais (`SUID`, `SGID`, `Sticky`) | [Acessar](./03-permissoes-e-propriedade/README.md) |
| **04** | [`04-processos-e-sinais/`](./04-processos-e-sinais/README.md) | PID/PPID, estados (`R`, `S`, `D`, `Z`, `T`), sinais POSIX (`SIGTERM`, `SIGKILL`, `SIGHUP`), `ps` e `htop` | [Acessar](./04-processos-e-sinais/README.md) |
| **05** | [`05-gerenciamento-pacotes-pacman-aur/`](./05-gerenciamento-pacotes-pacman-aur/README.md) | Arquitetura do `pacman`, cache `/var/cache/pacman/pkg/`, `PKGBUILD`, `makepkg` e segurança no AUR | [Acessar](./05-gerenciamento-pacotes-pacman-aur/README.md) |
| **06** | [`06-bash-e-variaveis-ambiente/`](./06-bash-e-variaveis-ambiente/README.md) | Shell Bash, variáveis locais vs. exportadas (`env`), resolução do `$PATH` e arquivos de perfil | [Acessar](./06-bash-e-variaveis-ambiente/README.md) |
| **07** | [`07-fluxos-padrao-e-redirecionamento/`](./07-fluxos-padrao-e-redirecionamento/README.md) | File Descriptors (`0` stdin, `1` stdout, `2` stderr), redirecionadores (`>`, `>>`, `2>&1`), pipes (`|`) e `tee` | [Acessar](./07-fluxos-padrao-e-redirecionamento/README.md) |
| **08** | [`08-usuarios-grupos-e-shadow/`](./08-usuarios-grupos-e-shadow/README.md) | UID/GID, `/etc/passwd`, `/etc/shadow` (hashes SHA-512/yescrypt), `/etc/group` e `sudoers` | [Acessar](./08-usuarios-grupos-e-shadow/README.md) |
| **09** | [`09-systemd-e-servicos/`](./09-systemd-e-servicos/README.md) | PID 1, Unit Files (`.service`, `.timer`, `.socket`), `systemctl` e hardening de serviços | [Acessar](./09-systemd-e-servicos/README.md) |
| **10** | [`10-logs-e-journalctl/`](./10-logs-e-journalctl/README.md) | Logs binários estruturados, `journalctl`, filtros por unidade/prioridade/tempo e auditoria de incidentes | [Acessar](./10-logs-e-journalctl/README.md) |

---

## 📂 Estrutura de Pastas

```text
LinuxBasic/
├── README.md                                   # Índice geral do repositório Linux
├── 01-kernel-e-distribuicoes/
│   ├── README.md
│   └── img/
├── 02-hierarquia-arquivos-fhs/
│   ├── README.md
│   └── img/
├── 03-permissoes-e-propriedade/
│   ├── README.md
│   └── img/
├── 04-processos-e-sinais/
│   ├── README.md
│   └── img/
├── 05-gerenciamento-pacotes-pacman-aur/
│   ├── README.md
│   └── img/
├── 06-bash-e-variaveis-ambiente/
│   ├── README.md
│   └── img/
├── 07-fluxos-padrao-e-redirecionamento/
│   ├── README.md
│   └── img/
├── 08-usuarios-grupos-e-shadow/
│   ├── README.md
│   └── img/
├── 09-systemd-e-servicos/
│   ├── README.md
│   └── img/
└── 10-logs-e-journalctl/
    ├── README.md
    └── img/
```

---

## 👨‍💻 Autor

<div align="center">

**DeathCode (`deathcode0x`)**  
Estudante e pesquisador em **Sistemas Linux (Arch Linux), Infraestrutura e Segurança da Informação**

[![GitHub](https://img.shields.io/badge/GitHub-deathcode0x-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/deathcode0x)

</div>
