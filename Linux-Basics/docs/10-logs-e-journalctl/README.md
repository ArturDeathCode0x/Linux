<div align="center">

# 📜 10 — Auditoria de Logs do Sistema e `journalctl`

**Coleta Centralizada via `systemd-journald`, Filtros Estruturados, Níveis de Severidade Syslog e Resposta a Incidentes**

[![Módulo 10](https://img.shields.io/badge/Módulo-10%20%2F%2010-1793D1?style=for-the-badge)](../README.md)
[![Forensics & Logs](https://img.shields.io/badge/Auditoria-journalctl%20%26%20Syslog-8B0000?style=for-the-badge)](../README.md)

[⬅ Módulo 09](../09-systemd-e-servicos/README.md) • [Voltar ao Índice LinuxBasic 🏠](../README.md)

</div>

---

## 📌 Fundamentação Teórica

O daemon **`systemd-journald`** coleta e indexa eventos provenientes do kernel, serviços `systemd`, saída padrão/erro de daemons e mensagens `syslog` em um diário binário estruturado e autenticado, consultado por meio da ferramenta **`journalctl`**.

![Logs e Monitoramento com journalctl](./img/10-systemd-servicos.svg)

---

## 🚨 Níveis de Prioridade Syslog (`-p`)

| Código | Nível | Significado Operacional |
| :---: | :--- | :--- |
| **`0`** | `emerg` | Sistema inutilizável (pânico crítico). |
| **`1`** | `alert` | Ação corretiva imediata necessária. |
| **`2`** | `crit` | Condições críticas de hardware ou software. |
| **`3`** | `err` | Erros de execução em serviços ou drivers. |
| **`4`** | `warning` | Alertas preventivos que não interrompem o serviço. |
| **`5`** | `notice` | Eventos normais, porém relevantes para auditoria. |
| **`6`** | `info` | Mensagens informativas rotineiras. |
| **`7`** | `debug` | Detalhes granulares para depuração. |

---

## 🔍 Consultas Forenses e de Diagnóstico com `journalctl`

```bash
# Acompanhar logs de um serviço específico em tempo real (follow)
journalctl -u sshd.service -f

# Exibir apenas erros e eventos críticos (níveis 0 a 3) desde o último boot
journalctl -b -p err

# Filtrar eventos por janela de tempo exata (essencial em resposta a incidentes)
journalctl --since "2026-12-17 08:00:00" --until "2026-12-17 12:00:00"

# Exibir logs exclusivos do kernel (equivalente ao dmesg com timestamps legíveis)
journalctl -k -b

# Verificar espaço ocupado pelos logs em disco e limitar retenção a 500 MB
journalctl --disk-usage
sudo journalctl --vacuum-size=500M
```

---

## 🛡️ Boas Práticas de Segurança em Logs

* **Persistência em Disco:** garantir que `/var/log/journal/` exista para que os logs sobrevivam a reinicializações após um incidente ou queda de energia.
* **Proteção contra Adulteração:** restringir leitura do journal apenas ao `root` e aos grupos `systemd-journal` / `wheel`, e encaminhar eventos críticos para um servidor **SIEM / Syslog remoto** imutável.

---

<div align="center">

[⬅ Módulo 09](../09-systemd-e-servicos/README.md) • [Voltar ao Índice LinuxBasic 🏠](../README.md)

</div>
