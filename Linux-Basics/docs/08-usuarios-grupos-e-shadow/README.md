<div align="center">

# 👤 08 — Usuários, Grupos, `/etc/shadow` e Privilégios (`sudo`)

**Identificadores UID/GID, Armazenamento Seguro de Hashes Criptográficos e Controle Granular via `sudoers`**

[![Módulo 08](https://img.shields.io/badge/Módulo-08%20%2F%2010-1793D1?style=for-the-badge)](../README.md)
[![Autenticação](https://img.shields.io/badge/Segurança-UID%2FGID%20%26%20%2Fetc%2Fshadow-8B0000?style=for-the-badge)](../README.md)

[⬅ Módulo 07](../07-fluxos-padrao-e-redirecionamento/README.md) • [Índice](../README.md) • [Módulo 09: Systemd & Serviços ➡](../09-systemd-e-servicos/README.md)

</div>

---

## 📌 Fundamentação Teórica

O kernel Linux não reconhece nomes de usuário como `root` ou `deathcode` — ele identifica contas e controla permissões exclusivamente por números inteiros: **UID (*User ID*)** e **GID (*Group ID*)**.

![Usuários Grupos e Shadow](./img/08-usuarios-grupos-shadow.svg)

| Faixa de UID | Categoria de Conta | Características |
| :---: | :--- | :--- |
| **`0`** | Superusuário (`root`) | Ignora restrições DAC padrão; controle irrestrito sobre o sistema. |
| **`1 – 999`** | Contas de Sistema / Daemons | Criadas para isolar serviços (`http`, `nobody`, `systemd-network`) geralmente com shell `/usr/bin/nologin`. |
| **`1000+`** | Usuários Humanos | Contas regulares criadas para operadores e administradores do sistema. |

---

## 📂 Arquivos Críticos de Identidade e Autenticação

* **`/etc/passwd` (Permissão `644` — legível por todos):** armazena metadados públicos das contas em 7 campos separados por `:`:
  ```text
  deathcode:x:1000:1000:DeathCode:/home/deathcode:/bin/bash
  ```
  *(O `x` no segundo campo indica que o hash da senha está protegido em `/etc/shadow`).*

* **`/etc/shadow` (Permissão `640` ou `600` — restrito ao `root`):** armazena os hashes criptográficos com *salt* aleatório (`$y$` yescrypt ou `$6$` SHA-512) e políticas de expiração de senha:
  ```text
  deathcode:$y$j9T$SaltAleatorio$HashDerivadoSeguro...:20074:0:99999:7:::
  ```

* **`/etc/group` (Permissão `644`):** define os grupos secundários do sistema (ex.: `wheel`, `docker`, `wireshark`).

---

## 🛡️ Administração e Princípio do Menor Privilégio

```bash
# Criar usuário comum com diretório home (-m), grupo administrativo (-G wheel) e shell Bash
sudo useradd -m -G wheel -s /bin/bash analista
sudo passwd analista

# Editar regras de elevação de privilégio com validação de sintaxe obrigatória
sudo visudo

# Inspecionar UID, GID e grupos ativos da sessão atual
id
```

---

<div align="center">

[⬅ Módulo 07](../07-fluxos-padrao-e-redirecionamento/README.md) • [Índice](../README.md) • [Módulo 09: Systemd & Serviços ➡](../09-systemd-e-servicos/README.md)

</div>
