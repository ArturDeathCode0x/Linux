# Comando `useradd`

O comando `useradd` é utilizado para criar novos usuários no Linux.

### 1. Criando um usuário

```bash
sudo useradd -m pedro
```

- `sudo`: executa o comando com privilégios administrativos.
- `useradd`: cria um novo usuário.
- `-m`: cria o diretório pessoal do usuário.
- `pedro`: nome do usuário.

### 2. Definindo uma senha

```bash
sudo passwd pedro
```

O sistema solicitará uma nova senha:

```bash
New password:
Retype new password:
```

Digite a senha e confirme.

### 3. Verificando se o usuário foi criado

Agora vamos acessar o diretório `/home`:

```bash
cd /home
```

Vamos listar os diretórios:

```bash
ls
```

**Resultado:**

```bash
deathcode0x  pedro
```

Isso significa que o diretório pessoal do usuário `pedro` foi criado com sucesso.

### Objetivo do laboratório

Aprender a criar usuários, definir senhas e verificar seus diretórios pessoais no Linux.

---

### Frase do dia

> DeathCode — Aprendendo hoje, evoluindo a cada linha de códig

**DeathCode | Segurança da Informação**