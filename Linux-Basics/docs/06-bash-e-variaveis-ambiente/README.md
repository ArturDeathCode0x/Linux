<div align="center">

# 💻 06 — Shell Bash, Variáveis de Ambiente e `$PATH`

**Interpretador de Comandos, Escopo de Variáveis, Resolução de Executáveis e Arquivos de Inicialização**

[![Módulo 06](https://img.shields.io/badge/Módulo-06%20%2F%2010-1793D1?style=for-the-badge)](../README.md)
[![Bash](https://img.shields.io/badge/Shell-GNU%20Bash%20%26%20%24PATH-2EA043?style=for-the-badge)](../README.md)

[⬅ Módulo 05](../05-gerenciamento-pacotes-pacman-aur/README.md) • [Índice](../README.md) • [Módulo 07: Fluxos Padrão ➡](../07-fluxos-padrao-e-redirecionamento/README.md)

</div>

---

## 📌 Fundamentação Teórica

O **Bash (*Bourne Again SHell*)** é a interface textual entre o usuário e o kernel Linux, atuando tanto como interpretador interativo quanto como linguagem de automação (*Shell Scripting*).

![Shell Bash e Variáveis de Ambiente](./img/06-bash-variaveis-path.svg)

---

## 🌐 Variáveis Locais vs. Variáveis de Ambiente

| Tipo | Declaração | Visibilidade | Exemplos Comuns |
| :--- | :--- | :--- | :--- |
| **Variável Local (Shell)** | `ALVO="192.168.1.10"` | Existe apenas na instância atual do Bash; não é herdada por processos filhos. | Variáveis temporárias em scripts |
| **Variável de Ambiente** | `export EDITOR="nvim"` | Exportada para o ambiente do processo e herdada por todos os subprocessos criados. | `PATH`, `HOME`, `USER`, `SHELL`, `LANG` |

---

## 🔍 Como o Bash Resolve Comandos: A Variável `$PATH`

Quando você digita um comando sem caminho absoluto (ex.: `nmap`), o Bash percorre sequencialmente os diretórios listados em **`$PATH`**, separados por dois-pontos (`:`):

```text
/usr/local/sbin:/usr/local/bin:/usr/bin:/home/deathcode/.local/bin
```

O primeiro executável correspondente encontrado é iniciado. Se não existir em nenhum diretório do `$PATH`, retorna `command not found`.

---

## 📂 Hierarquia de Arquivos de Perfil

* **`/etc/profile` e `/etc/bash.bashrc`:** configurações globais aplicadas a todos os usuários.
* **`~/.bash_profile`:** executado em shells de login (TTY, conexões SSH).
* **`~/.bashrc`:** executado em shells interativos sem login (novas abas de terminal gráfico); local ideal para `alias`, funções e ajustes no `$PATH`.

---

## 🛠️ Comandos e Segurança no `$PATH`

```bash
# Verificar qual binário exato será executado e o tipo de comando
which python3
type -a ls

# Adicionar diretório pessoal de scripts ao PATH de forma segura
export PATH="$HOME/.local/bin:$PATH"
```

> **Alerta de Segurança (*PATH Hijacking*):** nunca inclua o diretório atual (`.`) no início do `$PATH` (especialmente para o `root`), pois um invasor poderia plantar um binário falso chamado `ls` ou `sudo` em `/tmp` e sequestrar a execução.

---

<div align="center">

[⬅ Módulo 05](../05-gerenciamento-pacotes-pacman-aur/README.md) • [Índice](../README.md) • [Módulo 07: Fluxos Padrão ➡](../07-fluxos-padrao-e-redirecionamento/README.md)

</div>
