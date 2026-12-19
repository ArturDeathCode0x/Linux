<div align="center">

# 🔀 07 — Fluxos Padrão (`stdin`, `stdout`, `stderr`) e Redirecionamento

**Descritores de Arquivo (`0`, `1`, `2`), Operadores de Redirecionamento, Pipes (`|`) e Composição de Ferramentas**

[![Módulo 07](https://img.shields.io/badge/Módulo-07%20%2F%2010-1793D1?style=for-the-badge)](../README.md)
[![POSIX Streams](https://img.shields.io/badge/I%2FO-stdin%20%7C%20stdout%20%7C%20stderr-2EA043?style=for-the-badge)](../README.md)

[⬅ Módulo 06](../06-bash-e-variaveis-ambiente/README.md) • [Índice](../README.md) • [Módulo 08: Usuários & Shadow ➡](../08-usuarios-grupos-e-shadow/README.md)

</div>

---

## 📌 Fundamentação Teórica

Todo processo iniciado no Linux recebe automaticamente **três descritores de arquivo (*File Descriptors — FD*)** abertos pelo kernel para entrada e saída de dados:

![Fluxos Padrão stdin stdout stderr](./img/07-stdin-stdout-stderr.svg)

| FD | Nome | Abreviação | Dispositivo Padrão | Finalidade |
| :---: | :--- | :---: | :--- | :--- |
| **`0`** | *Standard Input* | `stdin` | Teclado (`/dev/tty`) | Canal de entrada de dados para o comando. |
| **`1`** | *Standard Output* | `stdout` | Tela do Terminal | Saída normal com os resultados esperados do programa. |
| **`2`** | *Standard Error* | `stderr` | Tela do Terminal | Canal exclusivo para mensagens de erro e diagnóstico (permite separar erros dos dados úteis). |

---

## 🧭 Operadores de Redirecionamento e Encadeamento

| Operador | Ação Técnica | Exemplo Prático |
| :--- | :--- | :--- |
| `>` | Redireciona `stdout` (FD 1) para arquivo, **sobrescrevendo** o conteúdo. | `ip a > interfaces.txt` |
| `>>` | Redireciona `stdout` (FD 1) para arquivo, **anexando** ao final. | `date >> auditoria.log` |
| `<` | Alimenta `stdin` (FD 0) a partir do conteúdo de um arquivo. | `sort < alvos.txt` |
| `2>` | Redireciona apenas `stderr` (FD 2) para um arquivo (ou `/dev/null`). | `find / -name "*.conf" 2>/dev/null` |
| `&>` ou `>arq 2>&1` | Redireciona simultaneamente `stdout` e `stderr` para o mesmo destino. | `./build.sh &> build.log` |
| `\|` (*Pipe*) | Conecta a `stdout` do comando à esquerda diretamente na `stdin` do comando à direita. | `ss -tulnp \| grep LISTEN` |
| `tee` | Duplica a saída: exibe no terminal **e** grava em arquivo ao mesmo tempo. | `nmap -sV 10.0.0.1 \| tee scan.txt` |

---

## 🛠️ Pipeline Prático de Análise de Logs

```bash
# Extrair os 10 IPs com mais falhas de autenticação SSH sem exibir erros de permissão
grep "Failed password" /var/log/auth.log 2>/dev/null   | awk '{print $(NF-3)}'   | sort   | uniq -c   | sort -nr   | head -n 10
```

---

<div align="center">

[⬅ Módulo 06](../06-bash-e-variaveis-ambiente/README.md) • [Índice](../README.md) • [Módulo 08: Usuários & Shadow ➡](../08-usuarios-grupos-e-shadow/README.md)

</div>
