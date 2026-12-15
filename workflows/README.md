# Workflows

Templates de GitHub Actions para CI/CD padronizado.

---

## 📄 Arquivo

| Arquivo | Descrição |
|---------|-----------|
| [`ci.yml`](ci.yml) | Template completo: lint, test, security, build, deploy-staging, release |

---

## 🔄 Jobs do CI (`ci.yml`)

```mermaid
graph TD
    A[lint] --> B[test]
    B --> C[security]
    C --> D[build]
    D --> E[deploy-staging]  -- push develop --> F[release] -- tags v* -->
```

| Job | Ferramentas | Gatilho |
|-----|-------------|---------|
| `lint` | ESLint/Prettier (Node), Ruff/Black/isort (Python), rustfmt/clippy (Rust) | Push/PR |
| `test` | Jest/Vitest (Node), pytest (Python), cargo test (Rust) | Após lint ✅ |
| `security` | **Trivy** (filesystem + container) → SARIF → GitHub Security tab | Após test ✅ |
| `build` | Docker build, npm build, cargo build --release | Após security ✅ |
| `deploy-staging` | Deploy automático (kubectl, vercel, netlify, etc.) | **Apenas push `develop`** |
| `release` | `softprops/action-gh-release` (changelog automático) | **Apenas tags `v*`** |

---

## ⚙️ Configurações

| Config | Valor |
|--------|-------|
| Permissões | `contents: read`, `pull-requests: read`, `security-events: write` |
| Concorrência | Cancela runs anteriores na mesma branch/PR |
| Triggers | Push/PR para `main`, `staging`, `develop` + `workflow_dispatch` |
| Agendamento | Dependabot separado (ver `dependabot.yml` na raiz) |

---

## 🛠️ Como Adaptar Para Seu Projeto

O arquivo é um **template genérico** — você deve copiar e adaptar:

```bash
# 1. Copia para o repo do projeto
cp .github/workflows/ci.yml /seu-repo/.github/workflows/ci.yml

# 2. Edita conforme sua stack:
#    - Node: descomenta seções npm, ajusta node-version
#    - Python: descomenta seções pip, ajusta python-version
#    - Rust: descomenta seções cargo
#    - Go: descomenta seções gomod
#    - Docker: descomenta seção docker build

# 3. Configura deploy-staging:
#    - Adiciona seus comandos de deploy (kubectl, vercel, netlify, etc.)
#    - Configura environment: staging no GitHub

# 4. Configura release:
#    - Ajusta prerelease detection se usa -rc, -beta, -alpha
```

---

## 🔐 Segurança

- **Trivy** escaneia filesystem + containers para vulnerabilidades (CRITICAL, HIGH)
- Resultados em **SARIF** → aba Security do GitHub
- `dependabot.yml` (na raiz) cuida de updates de dependências separadamente

---

## 📦 Como Usar Em Novo Repo

```bash
cp .github/workflows/ci.yml /seu-repo/.github/workflows/ci.yml
# Edita conforme stack real do projeto
```