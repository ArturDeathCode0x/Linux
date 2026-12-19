# Linux – Comandos utilizados (permissões e acessos)

Referência rápida de todos os comandos usados no guia de [permissões e acessos](README.md). Cada comando tem a sintaxe, o que faz e um exemplo.

## Sumário

- [Navegação e arquivos](#navegação-e-arquivos)
- [Permissões: chmod](#permissões-chmod)
- [Dono e grupo: chown](#dono-e-grupo-chown)
- [ACLs: getfacl e setfacl](#acls-getfacl-e-setfacl)
- [Privilégios: sudo](#privilégios-sudo)
- [Busca: find](#busca-find)
- [Tabela de permissões](#tabela-de-permissões)

---

## Navegação e arquivos

| Comando | O que faz | Exemplo |
|---|---|---|
| `ls -l` | Lista arquivos em formato detalhado (permissões, dono, grupo, tamanho, data) | `ls -l` |
| `ls -l arquivo` | Mostra os detalhes de um arquivo específico | `ls -l arquivo.txt` |
| `cd` | Entra em um diretório (precisa de `x` nele) | `cd lab-perm` |
| `cd ~` | Vai para o diretório home | `cd ~` |
| `mkdir` | Cria um diretório | `mkdir lab-perm` |
| `touch` | Cria um arquivo vazio (ou atualiza a data de um existente) | `touch arquivo.txt` |
| `cat` | Exibe o conteúdo de um arquivo (precisa de `r`) | `cat arquivo.txt` |
| `&&` | Executa o próximo comando só se o anterior der certo | `cd ~ && mkdir lab-perm` |

### Lendo o `ls -l`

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

---

## Permissões: chmod

Muda as permissões de arquivos e diretórios.

```bash
chmod [modo] arquivo
```

### Modo numérico (octal)

`r` = 4, `w` = 2, `x` = 1. Some os valores de cada bloco (dono, grupo, outros).

| Comando | Letras | Efeito |
|---|---|---|
| `chmod 755 script.sh` | `rwxr-xr-x` | Dono faz tudo; grupo e outros leem e executam |
| `chmod 644 arquivo.txt` | `rw-r--r--` | Dono lê e escreve; grupo e outros só leem |
| `chmod 600 arquivo.txt` | `rw-------` | Só o dono lê e escreve |
| `chmod 700 pasta` | `rwx------` | Só o dono acessa o diretório |
| `chmod 777 arquivo` | `rwxrwxrwx` | Todos podem tudo (**evite**) |
| `chmod 000 arquivo` | `---------` | Ninguém tem acesso (só o root) |

### Modo simbólico

Quem: `u` (dono), `g` (grupo), `o` (outros), `a` (todos).
Operação: `+` (adiciona), `-` (remove), `=` (define exatamente).

| Comando | Efeito |
|---|---|
| `chmod u+x script.sh` | Dá execução ao dono |
| `chmod u+r arquivo.txt` | Dá leitura ao dono |
| `chmod g-w arquivo.txt` | Remove escrita do grupo |
| `chmod o=r arquivo.txt` | Outros ficam só com leitura |
| `chmod a+r arquivo.txt` | Todos podem ler |
| `chmod u+x,g-w,o-rwx arquivo` | Várias mudanças de uma vez |

### Opção útil

| Opção | Efeito | Exemplo |
|---|---|---|
| `-R` | Aplica recursivamente (pasta e tudo dentro) | `chmod -R 755 pasta/` |

---

## Dono e grupo: chown

Muda o dono e/ou o grupo de um arquivo. Normalmente exige `sudo`.

```bash
sudo chown [dono]:[grupo] arquivo
```

| Comando | Efeito |
|---|---|
| `sudo chown usuario arquivo.txt` | Muda só o dono |
| `sudo chown usuario:grupo arquivo.txt` | Muda dono e grupo |
| `sudo chown :grupo arquivo.txt` | Muda só o grupo |
| `sudo chown root:root arquivo.txt` | Entrega o arquivo ao root |
| `sudo chown deathcode0x:deathcode0x arquivo.txt` | Devolve o arquivo ao usuário |
| `sudo chown -R usuario:grupo pasta/` | Recursivo (pasta e tudo dentro) |

---

## ACLs: getfacl e setfacl

As **ACLs** (Access Control Lists) dão acesso a usuários ou grupos específicos sem mudar o dono nem o grupo do arquivo.

| Comando | Efeito |
|---|---|
| `getfacl arquivo.txt` | Mostra dono, grupo, permissões e ACLs |
| `setfacl -m u:usuario:r arquivo.txt` | Dá leitura a um usuário específico |
| `setfacl -m u:usuario:rw arquivo.txt` | Dá leitura e escrita a um usuário |
| `setfacl -m g:equipe:rw arquivo.txt` | Dá leitura e escrita a um grupo |
| `setfacl -x u:usuario arquivo.txt` | Remove a ACL de um usuário |
| `setfacl -b arquivo.txt` | Remove todas as ACLs |

| Opção | Significado |
|---|---|
| `-m` | *modify* (adiciona ou modifica uma regra) |
| `-x` | remove uma regra específica |
| `-b` | *blank* (remove todas as ACLs) |

> Arquivos com ACL aparecem com um `+` no final no `ls -l` (ex.: `-rw-r--r--+`).

---

## Privilégios: sudo

Executa um comando com privilégios de administrador (root).

```bash
sudo comando
```

| Exemplo | Efeito |
|---|---|
| `sudo chown root:root arquivo.txt` | Muda o dono (exige root) |
| `sudo chmod 600 arquivo.txt` | Muda permissões de arquivos de outro usuário |

> Use `sudo` com moderação. Evite trabalhar logado como root.

---

## Busca: find

Procura arquivos por critérios, incluindo permissões.

```bash
find / -perm -4000 -type f 2>/dev/null
```

| Parte | Significado |
|---|---|
| `/` | Onde buscar (raiz do sistema) |
| `-perm -4000` | Arquivos com o bit **SUID** ativo |
| `-type f` | Apenas arquivos comuns |
| `2>/dev/null` | Descarta mensagens de erro (como "Permission denied") |

> Arquivos SUID rodam com os privilégios do dono (muitas vezes root). Vale auditar essa lista.

---

## Tabela de permissões

| Letra | Nome | Valor | Em arquivos | Em diretórios |
|---|---|---|---|---|
| `r` | read (leitura) | 4 | Ler o conteúdo | Listar o conteúdo |
| `w` | write (escrita) | 2 | Modificar o conteúdo | Criar, renomear e apagar dentro |
| `x` | execute (execução) | 1 | Executar como programa | Entrar (`cd`) |
| `-` | sem permissão | 0 | — | — |

### Conversão rápida

| Número | Letras |
|---|---|
| 0 | `---` |
| 1 | `--x` |
| 2 | `-w-` |
| 3 | `-wx` |
| 4 | `r--` |
| 5 | `r-x` |
| 6 | `rw-` |
| 7 | `rwx` |

Exemplo: `rwxr-xr-x` = `rwx` (7) + `r-x` (5) + `r-x` (5) = **755**