<div align="center">

# 🔐 03 — Permissões, Propriedade e Controle de Acesso (DAC)

**Modelo POSIX (`rwx`), Cálculo Octal (`754`), `chmod`, `chown`, `umask` e Bits Especiais (`SUID`, `SGID`, `Sticky`)**

[![Módulo 03](https://img.shields.io/badge/Módulo-03%20%2F%2010-1793D1?style=for-the-badge)](../README.md)
[![Segurança DAC](https://img.shields.io/badge/Segurança-POSIX%20DAC%20%26%20SUID-8B0000?style=for-the-badge)](../README.md)

[⬅ Módulo 02](../02-hierarquia-arquivos-fhs/README.md) • [Índice](../README.md) • [Módulo 04: Processos ➡](../04-processos-e-sinais/README.md)

</div>

---

## 📌 Fundamentação Teórica

O Linux implementa nativamente o controle de acesso discricionário **DAC (*Discretionary Access Control*)** baseado no padrão POSIX. Todo arquivo ou diretório possui um **Dono (`u`)**, um **Grupo (`g`)** e regras para **Outros (`o`)**, representados em 10 caracteres na saída de `ls -l`:

![Modelo de Permissões Linux](./img/03-permissoes-linux.svg)

```text
-   rwx   r-x   r--
│    │     │     └── Outros (o):  4 + 0 + 0 = 4 (somente leitura)
│    │     └──────── Grupo (g):   4 + 0 + 1 = 5 (leitura e execução)
│    └────────────── Dono (u):    4 + 2 + 1 = 7 (leitura, escrita e execução)
└─────────────────── Tipo: (-) arquivo | (d) diretório | (l) link simbólico
```

---

## 🔢 Tabela de Valores Octais e Semântica

| Permissão | Símbolo | Valor Octal | Efeito em Arquivos | Efeito em Diretórios |
| :--- | :---: | :---: | :--- | :--- |
| **Read** | `r` | **4** | Ler o conteúdo do arquivo. | Listar os nomes dentro do diretório (`ls`). |
| **Write** | `w` | **2** | Modificar ou truncar o conteúdo. | Criar, renomear ou apagar arquivos dentro dele. |
| **Execute** | `x` | **1** | Executar como programa ou script. | Entrar no diretório (`cd`) e acessar metadados/inodes. |

---

## ⚠️ Bits Especiais de Permissão (4º Dígito Octal)

| Bit Especial | Valor | Símbolo | Comportamento e Impacto em Segurança |
| :--- | :---: | :---: | :--- |
| **SUID** (*Set User ID*) | `4000` | `rws------` | Executa o binário com os privilégios do **dono do arquivo** (ex.: `/usr/bin/passwd` roda como `root`). Binários SUID mal configurados são vetores clássicos de **Escalação de Privilégios**. |
| **SGID** (*Set Group ID*) | `2000` | `---rws---` | Em diretórios, faz com que novos arquivos herdem automaticamente o **grupo do diretório pai**. |
| **Sticky Bit** | `1000` | `--------t` | Em diretórios compartilhados (como `/tmp`, modo `1777`), impede que um usuário apague arquivos pertencentes a outro usuário. |

---

## 🛠️ Comandos Práticos

```bash
# Definir permissão 750 (rwxr-x---) em um script e 600 (rw-------) em chave privada
chmod 750 deploy.sh
chmod 600 ~/.ssh/id_ed25519

# Alterar dono e grupo recursivamente
sudo chown -R deathcode:wheel /opt/projeto

# Auditoria de segurança: localizar todos os binários com SUID ativo no sistema
find / -perm -4000 -type f 2>/dev/null
```

---

<div align="center">

[⬅ Módulo 02](../02-hierarquia-arquivos-fhs/README.md) • [Índice](../README.md) • [Módulo 04: Processos ➡](../04-processos-e-sinais/README.md)

</div>
