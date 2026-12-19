<div align="center">

# 🧠 01 — Kernel Linux, Espaço do Usuário e Distribuições

**Arquitetura Monolítica Modular, Ring 0 vs. Ring 3, Ecossistema GNU e Famílias de Distribuições**

[![Módulo 01](https://img.shields.io/badge/Módulo-01%20%2F%2010-1793D1?style=for-the-badge)](../README.md)
[![Kernel](https://img.shields.io/badge/Arquitetura-Kernel%20Space%20%26%20User%20Space-2EA043?style=for-the-badge)](../README.md)

[⬅ Voltar ao Índice LinuxBasic](../README.md) • [Próximo Módulo: FHS ➡](../02-hierarquia-arquivos-fhs/README.md)

</div>

---

## 📌 Fundamentação Teórica

O **Linux** é, tecnicamente, o **núcleo (*kernel*)** do sistema operacional — um kernel **monolítico modular** responsável pela abstração de hardware, escalonamento de CPU, gerenciamento de memória virtual, drivers de dispositivos e pilhas de rede.

Para proteger a estabilidade e a segurança do sistema, a arquitetura divide a execução em dois níveis de privilégio de hardware:
* **Kernel Space (Ring 0):** acesso irrestrito ao hardware e à memória física. Apenas o kernel e seus módulos carregáveis (`.ko`) executam aqui.
* **User Space (Ring 3):** ambiente isolado onde rodam shells, daemons, bibliotecas (`glibc`) e aplicações. Toda interação com o hardware ocorre via **System Calls (`syscalls`)** como `open()`, `read()`, `fork()` e `execve()`.

![Arquitetura do Kernel Linux e Distribuições](./img/01-linux-kernel-distribuicoes.svg)

---

## 🐧 Principais Famílias de Distribuições

Uma distribuição Linux combina o **Kernel Linux** com ferramentas **GNU**, gerenciador de inicialização (`systemd`), gerenciador de pacotes e políticas de atualização:

| Família | Exemplos | Gerenciador de Pacotes | Modelo de Lançamento | Perfil Principal |
| :--- | :--- | :---: | :---: | :--- |
| **Arch** | Arch Linux, EndeavourOS, Manjaro | `pacman` + AUR | *Rolling Release* | Minimalismo, controle total, pacotes recentes |
| **Debian** | Debian, Ubuntu, Kali Linux | `dpkg` / `apt` | *Fixed / LTS* | Estabilidade em servidores e pentest (Kali) |
| **Red Hat** | RHEL, Fedora, Rocky Linux | `rpm` / `dnf` | *Enterprise / Semi-rolling* | Ambientes corporativos e SELinux nativo |

---

## 🛠️ Comandos de Inspeção do Kernel

```bash
# Exibir versão exata do kernel, arquitetura e hostname
uname -a

# Listar módulos do kernel carregados na memória
lsmod | head -n 20

# Ler mensagens do ring buffer do kernel (detecção de hardware e drivers)
sudo dmesg -T | tail -n 30

# Verificar parâmetros ajustáveis do kernel em tempo real (sysctl)
sysctl kernel.osrelease kernel.randomize_va_space
```

---

## 🛡️ Relevância em Segurança

* **ASLR (`kernel.randomize_va_space=2`):** randomiza endereços de memória de processos no User Space para mitigar explorações de *buffer overflow*.
* **Módulos de Kernel Maliciosos (LKM Rootkits):** invasores com acesso `root` podem tentar carregar módulos em Ring 0 para ocultar processos e conexões; mitigado via **Secure Boot** e assinatura de módulos.

---

<div align="center">

[⬅ Índice](../README.md) • [Módulo 02: Hierarquia FHS ➡](../02-hierarquia-arquivos-fhs/README.md)

</div>
