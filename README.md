# Org-Vita/.github

> Configurações padrão da organização **VITA** para todos os repositórios.

<div align="center">

  <p>
    <a href="ISSUE_TEMPLATE/">
      <img src="https://img.shields.io/badge/Templates-Issues-5482B4" alt="Templates de Issues">
    </a>
    <a href="PULL_REQUEST_TEMPLATE/">
      <img src="https://img.shields.io/badge/Templates-Pull%20Requests-5482B4" alt="Template de Pull Requests">
    </a>
    <a href="workflows/">
      <img src="https://img.shields.io/badge/Automação-GitHub%20Actions-5482B4" alt="Workflows de automação">
    </a>
    <a href="hooks/">
      <img src="https://img.shields.io/badge/Padronização-Git%20Hooks-5482B4" alt="Git Hooks">
    </a>
    <a href="SECURITY.md">
      <img src="https://img.shields.io/badge/Políticas-Segurança-5482B4" alt="Política de segurança">
    </a>
    <a href="dependabot.yml">
      <img src="https://img.shields.io/badge/Dependências-Dependabot-5482B4" alt="Atualização de dependências">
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