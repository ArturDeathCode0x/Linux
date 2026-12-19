<div align="center">

# 🚀 09 — Systemd, Gerenciamento de Serviços e Hardening

**Arquitetura do PID 1, Unit Files (`.service`, `.timer`, `.socket`), `systemctl` e Isolamento de Daemons**

[![Módulo 09](https://img.shields.io/badge/Módulo-09%20%2F%2010-1793D1?style=for-the-badge)](../README.md)
[![Systemd](https://img.shields.io/badge/Init%20System-systemd%20%26%20systemctl-2EA043?style=for-the-badge)](../README.md)

[⬅ Módulo 08](../08-usuarios-grupos-e-shadow/README.md) • [Índice](../README.md) • [Módulo 10: Logs & Journalctl ➡](../10-logs-e-journalctl/README.md)

</div>

---

## 📌 Fundamentação Teórica

O **`systemd`** é o gerenciador de sistema e serviços padrão da maioria das distribuições Linux modernas (incluindo Arch Linux, Debian, Fedora e RHEL). Executando como **PID 1**, ele substituiu os antigos scripts sequenciais SysVinit por inicialização paralela baseada em dependências, ativação sob demanda (*socket activation*) e supervisão contínua de processos via **cgroups**.

![Systemd e Gerenciamento de Serviços](./img/09-systemd-servicos.svg)

---

## 🧩 Principais Tipos de Unidades (*Unit Files*)

Os arquivos de unidade ficam em `/usr/lib/systemd/system/` (padrão dos pacotes) e `/etc/systemd/system/` (customizações locais do administrador):

| Extensão | Função Arquitetural | Exemplo |
| :--- | :--- | :--- |
| **`.service`** | Define como iniciar, parar, reiniciar e isolar um daemon ou aplicação em segundo plano. | `sshd.service`, `nginx.service` |
| **`.timer`** | Agenda execuções periódicas baseadas em tempo (substituto moderno do `cron`). | `fstrim.timer`, `backup.timer` |
| **`.socket`** | Escuta portas de rede ou sockets IPC e inicia o `.service` apenas quando chega uma conexão. | `docker.socket` |
| **`.target`** | Agrupa unidades para sincronizar estados do sistema (equivalente aos antigos *runlevels*). | `multi-user.target`, `graphical.target` |

---

## ⚡ Comandos Essenciais do `systemctl`

```bash
# Iniciar, parar ou reiniciar um serviço imediatamente
sudo systemctl start sshd
sudo systemctl restart nginx

# Habilitar ou desabilitar inicialização automática no boot
sudo systemctl enable --now sshd
sudo systemctl disable bluetooth

# Verificar status detalhado, PID, consumo de memória e últimas linhas de log
systemctl status sshd

# Recarregar daemon após criar ou editar arquivos .service
sudo systemctl daemon-reload
```

---

## 🛡️ Auditoria de Hardening em Serviços

O `systemd` permite isolar serviços comprometidos restringindo acesso a `/home`, `/root` e chamadas de sistema (`ProtectSystem=strict`, `ProtectHome=yes`, `NoNewPrivileges=yes`):

```bash
# Avaliar a pontuação de exposição e segurança de todos os serviços ativos
systemd-analyze security
```

---

<div align="center">

[⬅ Módulo 08](../08-usuarios-grupos-e-shadow/README.md) • [Índice](../README.md) • [Módulo 10: Logs & Journalctl ➡](../10-logs-e-journalctl/README.md)

</div>
