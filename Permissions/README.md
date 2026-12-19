# Linux – Gerenciamento de permissões e acessos
 
Guia prático sobre como o Linux controla **quem pode ler, escrever e executar** arquivos e diretórios. Todos os exemplos podem ser testados no terminal.
 
## Sumário
 
- [1. Lendo a saída do `ls -l`](#1-lendo-a-saída-do-ls--l)
- [2. Tipos de permissão](#2-tipos-de-permissão)
- [3. Dono, grupo e outros](#3-dono-grupo-e-outros)
- [4. Modo numérico (octal)](#4-modo-numérico-octal)
- [5. Modo simbólico](#5-modo-simbólico)
- [6. Valores comuns de chmod](#6-valores-comuns-de-chmod)
- [7. Mudando dono e grupo com chown](#7-mudando-dono-e-grupo-com-chown)
- [8. ACLs: permissões além do básico](#8-acls-permissões-além-do-básico)
- [9. Laboratório prático](#9-laboratório-prático)
- [10. Boas práticas de segurança](#10-boas-práticas-de-segurança)
 
---
 
## 1. Lendo a saída do `ls -l`
 
```bash
┌─[deathcode0x@rootdeathcode0x-20x2006pbo]-[~]
└─❯ ls -l
drwxr-xr-x  5 deathcode0x deathcode0x 4096 Dec 18 05:30 Documents
drwxr-xr-x  3 deathcode0x deathcode0x 4096 Dec 18 05:30 Downloads
```
 
Cada coluna tem um significado:
 
```
drwxr-xr-x  5  deathcode0x  deathcode0x  4096  Dec 18 05:30  Documents
│└┬┘└┬┘└┬┘  │       │            │         │        │          │
│ │  │  │   │       │            │         │        │          └─ nome
│ │  │  │   │       │            │         │        └─ data de modificação
│ │  │  │   │       │            │         └─ tamanho em bytes
│ │  │  │   │       │            └─ grupo
│ │  │  │   │       └─ dono
│ │  │  │   └─ número de links
│ │  │  └─ permissões de outros
│ │  └─ permissões do grupo
│ └─ permissões do dono
└─ tipo (d = diretório, - = arquivo, l = link)
```
 
### Primeiro caractere: o tipo
 
| Símbolo | Significado |
|---|---|
| `-` | Arquivo comum |
| `d` | Diretório |
| `l` | Link simbólico |
 
---
 
## 2. Tipos de permissão
 
| Letra | Inglês | Português | Valor |
|---|---|---|---|
| `r` | read | leitura | **4** |
| `w` | write | escrita | **2** |
| `x` | execute | execução | **1** |
| `-` | — | sem permissão | **0** |
 
### O que cada permissão significa
 
| | Em arquivos | Em diretórios |
|---|---|---|
| `r` | Ler o conteúdo | Listar o que tem dentro (`ls`) |
| `w` | Modificar o conteúdo | Criar, renomear e apagar arquivos dentro |
| `x` | Executar como programa/script | Entrar no diretório (`cd`) |
 
---
 
## 3. Dono, grupo e outros
 
As nove letras são divididas em **três blocos de três**:
 
```
rwx   r-x   r-x
 │     │     │
 │     │     └─ Outros (todo o resto dos usuários)
 │     └─ Grupo (usuários que pertencem ao grupo do arquivo)
 └─ Dono (usuário que é dono do arquivo)
```
 
Exemplo: `rwxr-xr-x`
 
- **Dono (`rwx`)**: pode ler, escrever e executar.
- **Grupo (`r-x`)**: pode ler e executar, mas não escrever.
- **Outros (`r-x`)**: podem ler e executar, mas não escrever.
 
---
 
## 4. Modo numérico (octal)
 
Some os valores de cada bloco separadamente:
 
| Bloco | Letras | Conta | Resultado |
|---|---|---|---|
| Dono | `rwx` | 4 + 2 + 1 | **7** |
| Grupo | `r-x` | 4 + 0 + 1 | **5** |
| Outros | `r-x` | 4 + 0 + 1 | **5** |
 
Resultado: `rwxr-xr-x` = **755**
 
```bash
chmod 755 script.sh
```
 
> ⚠️ Atenção ao separar as letras: são sempre blocos de 3 (`rwx` `r-x` `r-x`). Separar no lugar errado leva a resultados errados. Por exemplo, `rwx-wx--x` seria **731**, e não `rwxr-xr-x`.
 
---
 
## 5. Modo simbólico
 
Em vez de números, use letras para **adicionar (`+`)**, **remover (`-`)** ou **definir (`=`)** permissões.
 
| Quem | Símbolo |
|---|---|
| Dono (user) | `u` |
| Grupo (group) | `g` |
| Outros (others) | `o` |
| Todos (all) | `a` |
 
```bash
chmod u+x script.sh      # dá execução ao dono
chmod g-w arquivo.txt    # remove escrita do grupo
chmod o=r arquivo.txt    # outros ficam só com leitura
chmod a+r arquivo.txt    # todos podem ler
chmod u+x,g-w,o-rwx f    # várias mudanças de uma vez
```
 
---
 
## 6. Valores comuns de chmod
 
| Número | Letras | Uso típico |
|---|---|---|
| `755` | `rwxr-xr-x` | Scripts e diretórios comuns |
| `644` | `rw-r--r--` | Arquivos comuns |
| `700` | `rwx------` | Diretório privado (só o dono acessa) |
| `600` | `rw-------` | Só o dono lê e escreve (ex.: chaves SSH) |
| `777` | `rwxrwxrwx` | Todos podem tudo (**evite!**) |
| `000` | `---------` | Ninguém tem acesso (só o root, que ignora permissões) |
 
---
 
## 7. Mudando dono e grupo com chown
 
```bash
sudo chown usuario arquivo.txt            # muda só o dono
sudo chown usuario:grupo arquivo.txt      # muda dono e grupo
sudo chown :grupo arquivo.txt             # muda só o grupo
sudo chown -R usuario:grupo pasta/        # recursivo (pasta e tudo dentro)
```
 
Exemplo prático:
 
```bash
sudo chown deathcode0x:deathcode0x arquivo.txt
sudo chmod 600 arquivo.txt
```
 
---
 
## 8. ACLs: permissões além do básico
 
As **ACLs** (Access Control Lists) permitem dar acesso a **usuários ou grupos específicos** sem mudar o dono nem o grupo do arquivo.
 
```bash
getfacl arquivo.txt                          # mostra dono, grupo e ACLs
setfacl -m u:outrousuario:r arquivo.txt      # dá leitura a um usuário específico
setfacl -m g:equipe:rw arquivo.txt           # dá leitura e escrita a um grupo
setfacl -x u:outrousuario arquivo.txt        # remove a ACL desse usuário
setfacl -b arquivo.txt                       # remove todas as ACLs
```
 
> Quando um arquivo tem ACL, o `ls -l` mostra um `+` no final das permissões (ex.: `-rw-r--r--+`).
 
---
 
## 9. Laboratório prático
 
Teste tudo na prática:
 
```bash
cd ~ && mkdir lab-perm && cd lab-perm
touch arquivo.txt
ls -l arquivo.txt            # veja o padrão (provavelmente 644)
 
chmod 600 arquivo.txt
ls -l arquivo.txt            # -rw-------
 
chmod 000 arquivo.txt
cat arquivo.txt              # Permission denied!
 
chmod u+r arquivo.txt        # modo simbólico: dá leitura ao dono
cat arquivo.txt              # agora funciona
 
sudo chown root:root arquivo.txt
cat arquivo.txt              # negado de novo: você não é mais o dono
sudo chown deathcode0x:deathcode0x arquivo.txt   # devolve
 
getfacl arquivo.txt          # mostra dono, grupo e ACLs
```
 
### Desafio: permissões em diretório
 
```bash
mkdir pasta && touch pasta/segredo.txt
chmod 600 pasta              # tira o x do diretório
ls pasta                     # lista os nomes, mas...
cat pasta/segredo.txt        # Permission denied (sem x não dá para entrar)
chmod 700 pasta              # corrige
```
 
---
 
## 10. Boas práticas de segurança
 
- Siga o **princípio do menor privilégio**: dê só a permissão necessária.
- **Evite `chmod 777`**. Se algo "só funciona com 777", o problema é outro (dono ou grupo errado).
- Chaves privadas (SSH, TLS) devem ser `600`, e a pasta `~/.ssh` deve ser `700`.
- Cuidado com arquivos **SUID/SGID**, que rodam com privilégios do dono. Para listá-los:
  ```bash
  find / -perm -4000 -type f 2>/dev/null
  ```
- Use `sudo` com moderação e evite trabalhar logado como root.
- Revise permissões com frequência: `ls -l`, `getfacl`, `find`.
 
---
 
## Resumo rápido
 
```text
r = 4   w = 2   x = 1
 
rwxr-xr-x  →  7 5 5  →  chmod 755
rw-r--r--  →  6 4 4  →  chmod 644
rw-------  →  6 0 0  →  chmod 600
```
 
| Comando | Para que serve |
|---|---|
| `ls -l` | Ver permissões |
| `chmod` | Mudar permissões |
| `chown` | Mudar dono e grupo |
| `getfacl` / `setfacl` | Ver e definir ACLs |
 
ss