<div align="center">

# 📦 05 — Gerenciamento de Pacotes: Pacman & AUR (Arch Linux)

**Repositórios Oficiais Binários, Cache de Pacotes, `PKGBUILD`, `makepkg` e Auditoria de Segurança no AUR**

[![Módulo 05](https://img.shields.io/badge/Módulo-05%20%2F%2010-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)](../README.md)
[![Pacman & AUR](https://img.shields.io/badge/Arch%20Linux-pacman%20%26%20makepkg-2EA043?style=for-the-badge)](../README.md)

[⬅ Módulo 04](../04-processos-e-sinais/README.md) • [Índice](../README.md) • [Módulo 06: Bash & Variáveis ➡](../06-bash-e-variaveis-ambiente/README.md)

</div>

---

## 📌 Fundamentação Teórica

O **Arch Linux** separa claramente os **repositórios oficiais** (`core`, `extra`, `multilib`) — gerenciados pelo **`pacman`** com pacotes binários pré-compilados e assinados criptograficamente por desenvolvedores confiáveis — do **AUR (*Arch User Repository*)**, um repositório comunitário baseado em scripts de compilação (**`PKGBUILD`**).

![Gerenciamento de Pacotes Pacman e AUR](./img/05-pacman-aur.svg)

---

## ⚡ Comandos Essenciais do `pacman`

| Comando | Ação Executada | Observação Técnica |
| :--- | :--- | :--- |
| `sudo pacman -Syu` | Sincroniza bases e atualiza todo o sistema | **Nunca** execute `pacman -Sy <pacote>` (atualização parcial quebra dependências). |
| `sudo pacman -S <pkg>` | Instala pacote dos repositórios oficiais | Resolve e baixa dependências automaticamente. |
| `sudo pacman -Rns <pkg>` | Remove pacote, configs e dependências órfãs | Mantém o sistema limpo sem resíduos em `/etc`. |
| `pacman -Ss <termo>` | Pesquisa pacotes disponíveis nos repositórios | Busca por nome e descrição. |
| `pacman -Qs <termo>` | Lista pacotes já instalados localmente | Consulta o banco local `/var/lib/pacman/local/`. |
| `pacman -Ql <pkg>` | Lista todos os arquivos instalados por um pacote | Útil para descobrir onde binários e configs foram gravados. |
| `sudo pacman -Sc` | Limpa pacotes antigos do cache | Cache armazenado em `/var/cache/pacman/pkg/`. |

---

## 🏗️ Fluxo Manual Seguro de Construção no AUR

Em vez de confiar cegamente em *AUR helpers* (`yay`, `paru`) sem inspeção, o fluxo padrão auditável utiliza `git` e `makepkg`:

```bash
# 1. Clonar o repositório do pacote no AUR
git clone https://aur.archlinux.org/pacote-exemplo.git
cd pacote-exemplo

# 2. SEMPRE auditar o PKGBUILD e scripts .install antes de compilar!
less PKGBUILD

# 3. Compilar, resolver dependências e instalar o pacote gerado (.pkg.tar.zst)
makepkg -si
```

---

## 🛡️ Segurança na Cadeia de Suprimentos (*Supply Chain*)

* **Verificação PGP (`pacman-key`):** o `pacman` valida assinaturas digitais em cada pacote oficial antes da extração.
* **Auditoria de `PKGBUILD`:** como qualquer usuário pode submeter receitas ao AUR, inspecionar a variável `source=()` e as funções `build()`/`package()` evita a execução de código malicioso durante a compilação.

---

<div align="center">

[⬅ Módulo 04](../04-processos-e-sinais/README.md) • [Índice](../README.md) • [Módulo 06: Bash & Variáveis ➡](../06-bash-e-variaveis-ambiente/README.md)

</div>
