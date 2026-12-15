# Org-Vita/.github

> Configurações padrão da organização **VITA** para todos os repositórios.

Este repositório define templates, políticas e automações compartilhadas entre todos os projetos da VITA (incluindo **BioTrace**). Configurações aqui servem como *fallback* — repositórios individuais podem sobrescrever com seus próprios arquivos.

---

## 📁 Estrutura

```text
.github/
├── README.md                      # Este arquivo
├── profile/                       # Perfil público da organização
├── ISSUE_TEMPLATE/                # Templates de issues
├── PULL_REQUEST_TEMPLATE/         # Template de pull request
├── workflows/                     # Workflows de CI/CD
├── hooks/                         # Git hooks (commit-msg)
├── MERGE_COMMIT_TEMPLATE.md       # Guia de mensagens de merge
├── CONTRIBUTING.md                # Guia de contribuição
├── CODE_OF_CONDUCT.md             # Código de conduta
├── SECURITY.md                    # Política de segurança
├── dependabot.yml                 # Updates automáticos de dependências
├── labels.yml                     # Labels padronizados
├── .gitmessage                    # Template de commit local
└── setup-git-hooks.sh             # Script de instalação automática
```

---

## 📂 Pastas (Cada uma com seu README)

| Pasta | Descrição | README |
|-------|-----------|--------|
| [`profile/`](profile/README.md) | Perfil público da organização (github.com/Org-Vita) | ✅ |
| [`ISSUE_TEMPLATE/`](ISSUE_TEMPLATE/README.md) | Templates: bug, feature, docs, question | ✅ |
| [`PULL_REQUEST_TEMPLATE/`](PULL_REQUEST_TEMPLATE/README.md) | Template de PR com checklist | ✅ |
| [`workflows/`](workflows/README.md) | CI template (lint, test, security, build, deploy) | ✅ |
| [`hooks/`](hooks/README.md) | Git hook `commit-msg` de validação | ✅ |

---

## 📄 Arquivos na Raiz

| Arquivo | Descrição |
|---------|-----------|
| `MERGE_COMMIT_TEMPLATE.md` | Convenção Conventional Commits + escopos BioTrace + exemplos |
| `CONTRIBUTING.md` | Guia completo: Git flow, padrões, segurança, labels, commits |
| `CODE_OF_CONDUCT.md` | Contributor Covenant v2.1 adaptado |
| `SECURITY.md` | Reporte responsável, divulgação coordenada, escopo BioTrace (LGPD) |
| `dependabot.yml` | Updates semanais: github-actions, docker, npm, pip, cargo, gomod |
| `labels.yml` | 35 labels padronizados (tipos, prioridade, status, áreas BioTrace) |
| `.gitmessage` | Template no editor (`git commit`) com guias visuais |
| `setup-git-hooks.sh` | Instala template + hooks + configs Git no repo do projeto |

---

## ⚙️ Como Usar Em Um Novo Repositório

```bash
# 1. No repo do projeto (ex: BioTrace)
cd /caminho/do/projeto

# 2. Copia arquivos desejados
cp -r ../.github/ISSUE_TEMPLATE .github/
cp ../.github/PULL_REQUEST_TEMPLATE/pull_request_template.md .github/PULL_REQUEST_TEMPLATE/
cp ../.github/.gitmessage .github/
cp ../.github/hooks/commit-msg .github/hooks/
cp ../.github/setup-git-hooks.sh .github/

# 3. Roda setup (instala template + hooks + configs)
bash .github/setup-git-hooks.sh

# 4. Adapta para o projeto (ex: workflows/ci.yml com stack real)
# 5. Importa labels: gh label import < .github/labels.yml
```

> **Nota**: Arquivos em `.github/` do repositório do projeto **sobrescrevem** os da organização.

---

## 🔐 Segurança e Privacidade (Inegociável)

- **Dados de saúde = dados sensíveis** (LGPD Art. 5º, II)
- **NUNCA** commite segredos, tokens, chaves
- **NUNCA** loggue valores de exames, nomes, CPF
- **SEMPRE** valide e sanitize inputs
- **SEMPRE** verifique autorização antes de acessar dados
- Hook `commit-msg` **bloqueia** commits com dados sensíveis

---

## 📄 Licença

Este repositório de configurações é interno da organização VITA. Projetos individuais definem suas próprias licenças.