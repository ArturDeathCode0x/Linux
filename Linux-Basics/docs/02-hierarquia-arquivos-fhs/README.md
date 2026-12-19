<div align="center">

# 🗂️ 02 — Hierarquia de Sistema de Arquivos (FHS)

**Organização Padrão UNIX/Linux, Diretórios Críticos e Pseudo-Sistemas de Arquivos (`/proc`, `/sys`, `/dev`)**

[![Módulo 02](https://img.shields.io/badge/Módulo-02%20%2F%2010-1793D1?style=for-the-badge)](../README.md)
[![Padrão](https://img.shields.io/badge/Padrão-Filesystem%20Hierarchy%20Standard-2EA043?style=for-the-badge)](../README.md)

[⬅ Módulo 01](../01-kernel-e-distribuicoes/README.md) • [Índice](../README.md) • [Módulo 03: Permissões ➡](../03-permissoes-e-propriedade/README.md)

</div>

---

## 📌 Fundamentação Teórica

No Linux, **"tudo é um arquivo"** (*everything is a file*). Partições de disco, dispositivos físicos, sockets de rede e estruturas internas do kernel são unificados sob uma única árvore invertida que começa no diretório raiz **`/`**, seguindo o **FHS (*Filesystem Hierarchy Standard*)**.

![Hierarquia de Arquivos FHS](./img/02-fhs-hierarquia-arquivos.svg)

---

## 📋 Mapa dos Diretórios Fundamentais

| Diretório | Função Arquitetural | Exemplos Críticos |
| :--- | :--- | :--- |
| **`/`** | Raiz absoluta de toda a árvore de diretórios do sistema. | Ponto de montagem primário |
| **`/bin` e `/sbin`** | Binários essenciais de usuário e administração (no Arch Linux são links simbólicos para `/usr/bin`). | `ls`, `cp`, `bash`, `ip`, `mount` |
| **`/etc`** | Arquivos de configuração global do sistema (somente texto, sem binários). | `/etc/passwd`, `/etc/fstab`, `/etc/ssh/sshd_config` |
| **`/var`** | Dados variáveis gerados continuamente durante a operação do sistema. | `/var/log/`, `/var/cache/pacman/`, `/var/www/` |
| **`/usr`** | Programas, bibliotecas e documentação instalados para os usuários (somente leitura em operação normal). | `/usr/bin/`, `/usr/lib/`, `/usr/share/` |
| **`/home` e `/root`** | Diretórios pessoais dos usuários comuns e diretório isolado do superusuário `root`. | `/home/deathcode/.bashrc` |
| **`/tmp`** | Arquivos temporários voláteis (geralmente montado em RAM via `tmpfs`, limpo no reboot). | Sockets e arquivos temporários de execução |
| **`/boot`** | Imagem do kernel (`vmlinuz-linux`), `initramfs` e carregador de boot (GRUB/systemd-boot). | `/boot/vmlinuz-linux` |

---

## ⚡ Pseudo-Sistemas de Arquivos em Memória

Estes diretórios não ocupam espaço em disco; são interfaces geradas dinamicamente pelo kernel na RAM:
* **`/proc` (`procfs`):** expõe informações de processos em execução (`/proc/<PID>/cmdline`, `/proc/<PID>/maps`) e hardware (`/proc/cpuinfo`, `/proc/meminfo`).
* **`/sys` (`sysfs`):** representa a árvore estruturada de dispositivos, barramentos e drivers do kernel.
* **`/dev` (`devtmpfs`):** nós de dispositivos físicos e virtuais (`/dev/nvme0n1`, `/dev/null`, `/dev/urandom`, `/dev/tty`).

---

## 🛠️ Comandos de Navegação e Inspeção

```bash
# Visualizar pontos de montagem, tipos de filesystem e uso de disco
lsblk -f
df -hT

# Inspecionar informações de CPU e memória diretamente via /proc
cat /proc/meminfo | head -n 5
```

---

<div align="center">

[⬅ Módulo 01](../01-kernel-e-distribuicoes/README.md) • [Índice](../README.md) • [Módulo 03: Permissões ➡](../03-permissoes-e-propriedade/README.md)

</div>
