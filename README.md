# Org-Vita/.github

> Configurações padrão da organização **VITA** para todos os repositórios.

<div align="center">

  <p>
    <a href="https://github.com/Org-Vita/.github/stargazers" style="text-decoration:none">
      <img src="https://img.shields.io/github/stars/Org-Vita/.github?label=Stars&logo=github&color=5482B4" alt="Stars">
    </a>
    <a href="https://github.com/Org-Vita/.github/actions/workflows/ci.yml" style="text-decoration:none">
      <img src="https://img.shields.io/github/actions/workflow/status/Org-Vita/.github/ci.yml?branch=develop&label=CI&logo=github&color=5482B4" alt="CI">
    </a>
    <a href="https://github.com/Org-Vita/.github/commits/develop/" style="text-decoration:none">
      <img src="https://img.shields.io/github/last-commit/Org-Vita/.github/develop?label=Last%20commit&color=5482B4" alt="Último commit">
    </a>
    <a href="https://github.com/Org-Vita/.github/issues" style="text-decoration:none">
      <img src="https://img.shields.io/github/issues/Org-Vita/.github?label=Issues&color=5482B4" alt="Issues abertas">
    </a>
    <a href="https://github.com/Org-Vita/.github/pulls" style="text-decoration:none">
      <img src="https://img.shields.io/github/issues-pr/Org-Vita/.github?label=Pull%20requests&color=5482B4" alt="Pull requests abertos">
    </a>
    <a href="https://github.com/Org-Vita/.github/graphs/contributors" style="text-decoration:none">
      <img src="https://img.shields.io/github/contributors/Org-Vita/.github?label=Contributors&color=5482B4" alt="Contribuidores">
    </a>
  </p>
</div>

Este repositório define templates, políticas e automações compartilhadas entre os projetos da VITA. Configurações aqui servem como *fallback* — repositórios individuais podem sobrescrever com seus próprios arquivos.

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
| `MERGE_COMMIT_TEMPLATE.md` | Convenção Conventional Commits + exemplos de escopos |
| `CONTRIBUTING.md` | Guia completo: Git flow, padrões, segurança, labels, commits |
| `CODE_OF_CONDUCT.md` | Contributor Covenant v2.1 adaptado |
| `SECURITY.md` | Reporte responsável e divulgação coordenada de vulnerabilidades |
| `dependabot.yml` | Updates semanais: github-actions, docker, npm, pip, cargo, gomod |
| `labels.yml` | Labels padronizados (tipos, prioridade, status e áreas) |
| `.gitmessage` | Template no editor (`git commit`) com guias visuais |
| `setup-git-hooks.sh` | Instala template + hooks + configs Git no repo do projeto |

---

## 📄 Licença

Este repositório de configurações é interno da organização VITA. Projetos individuais definem suas próprias licenças.