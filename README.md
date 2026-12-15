# Org-Vita/.github

> Configurações padrão da organização **VITA** para todos os repositórios.

Este repositório define templates, políticas e automações compartilhadas entre todos os projetos da VITA (incluindo **BioTrace**). Configurações aqui servem como *fallback* — repositórios individuais podem sobrescrever com seus próprios arquivos.

---

## 📁 Estrutura

```text
.github/
├── README.md                      # Este arquivo
├── profile/
│   └── README.md                  # Perfil público da organização (github.com/Org-Vita)
├── ISSUE_TEMPLATE/
│   ├── config.yml                 # Configuração do seletor de templates
│   ├── bug_report.yml             # Template de bug report
│   ├── feature_request.yml        # Template de feature request
│   ├── documentation.yml          # Template de melhoria de documentação
│   └── question.yml               # Template de dúvida técnica
├── PULL_REQUEST_TEMPLATE/
│   └── pull_request_template.md   # Template de PR com checklist
├── MERGE_COMMIT_TEMPLATE.md       # Guia de mensagens de merge (Conventional Commits)
├── CONTRIBUTING.md                # Guia de contribuição (Git flow, padrões, segurança)
├── CODE_OF_CONDUCT.md             # Código de conduta (Contributor Covenant v2.1)
├── SECURITY.md                    # Política de segurança e LGPD
├── dependabot.yml                 # Updates automáticos de dependências (semanal)
├── labels.yml                     # Labels padronizados (para `gh label import`)
├── workflows/
│   └── ci.yml                     # Template de CI (lint, test, security, build, deploy)
├── .gitmessage                    # Template de commit local (git commit)
├── hooks/
│   └── commit-msg                 # Hook de validação (Conventional Commits + LGPD)
└── setup-git-hooks.sh             # Script de instalação automática (roda no repo do projeto)
```

---

## 📄 O Que É Cada Arquivo

### Perfil da Organização
| Arquivo | Descrição |
|---------|-----------|
| `profile/README.md` | Aparece em `github.com/Org-Vita`. Identidade, áreas, BioTrace, badges, equipe. |

### Templates de Issue
| Arquivo | Uso |
|---------|-----|
| `ISSUE_TEMPLATE/config.yml` | Desabilita issues em branco; links para docs, discussões, security. |
| `ISSUE_TEMPLATE/bug_report.yml` | Bug: severidade, reprodução, ambiente, check de privacidade (LGPD). |
| `ISSUE_TEMPLATE/feature_request.yml` | Feature: alinhamento escopo BioTrace, prioridade, privacidade. |
| `ISSUE_TEMPLATE/documentation.yml` | Docs: tipo, localização, diff atual vs sugerido, padrões VITA. |
| `ISSUE_TEMPLATE/question.yml` | Dúvida: categoria técnica, foco em aprendizado (Murilo). |

### Pull Request & Merge
| Arquivo | Descrição |
|---------|-----------|
| `PULL_REQUEST_TEMPLATE/pull_request_template.md` | Checklist: código, testes, docs, **segurança**, **privacidade**, performance, breaking changes. |
| `MERGE_COMMIT_TEMPLATE.md` | Convenção Conventional Commits + escopos BioTrace + exemplos + rodapé obrigatório. |

### Políticas e Guias
| Arquivo | Descrição |
|---------|-----------|
| `CONTRIBUTING.md` | Guia completo: Git flow, padrões de código, segurança obrigatória (LGPD), labels, commits, onde pedir ajuda. |
| `CODE_OF_CONDUCT.md` | Contributor Covenant v2.1 adaptado (menção a dados de saúde). Contato: `conduct@vita.org.br`. |
| `SECURITY.md` | Reporte responsável (Security Advisory), divulgação coordenada, escopo BioTrace (Art. 5º II LGPD), criptografia, auditoria. |

### Automações
| Arquivo | Descrição |
|---------|-----------|
| `dependabot.yml` | Updates semanais (segundas 9h-11h30 BRT): github-actions, docker, npm, pip, cargo, gomod. Grupos dev/prod. |
| `labels.yml` | 35 labels: tipos, prioridade, status, facilidade, mudança, áreas BioTrace. Importar: `gh label import < labels.yml`. |
| `workflows/ci.yml` | Template CI: lint (multi-lang), test, security (Trivy SARIF), build, deploy-staging (push develop), release (tags v*). |

### Commits Locais (Copiados para o Repo do Projeto)
| Arquivo | Descrição |
|---------|-----------|
| `.gitmessage` | Template no editor (`git commit`). Guias: tipo, escopo, descrição imperativa, quando precisa corpo. |
| `hooks/commit-msg` | Hook validador: formato, tipo, escopo, descrição, tamanho, corpo obrigatório (feat/fix/security/privacy), issue ref, **bloqueia dados sensíveis**. |
| `setup-git-hooks.sh` | Instala tudo no repo do projeto: `git config commit.template`, copia hooks, configs recomendadas. |

---

## 🏢 Sobre a VITA

**VITA** — Ciência, Tecnologia e Inovação.

Organização independente criada por **Murilo** e **Caio** para reunir, estruturar e desenvolver projetos de diferentes áreas:

| Área | Envolve |
|------|---------|
| Ciência e Pesquisa | Investigação, metodologia, produção de conhecimento |
| Tecnologia e Engenharia | Desenvolvimento de software e soluções técnicas |
| Inovação | Transformação de ideias em projetos concretos |
| Empreendedorismo | Construção de iniciativas com propósito e sustentabilidade |

### Projeto Atual: BioTrace
- **O que é**: Iniciativa de tecnologia em saúde para centralizar, organizar e acompanhar exames laboratoriais
- **Primeiro exame**: Hemograma completo
- **Importação**: PDF (digital + OCR)
- **Plataforma**: Web (computadores e mobile)
- **Princípio central**: Privacidade e proteção de dados dos usuários (LGPD)
- **Estado**: Planejamento e estruturação

---

## ⚙️ Como Usar Em Um Novo Repositório

```bash
# 1. No repo do projeto (ex: BioTrace)
cd /caminho/do/projeto

# 2. Copia arquivos desejados (exemplos)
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

## 🔧 Convenções Adotadas

### Commits (Conventional Commits + Extensões)
```
<tipo>(<escopo>): <descrição>

[corpo]

[rodapé]
```

| Tipo | Quando Usar |
|------|-------------|
| `feat` | Nova funcionalidade |
| `fix` | Correção de bug |
| `docs` | Documentação |
| `style` | Formatação (sem lógica) |
| `refactor` | Reorganização |
| `perf` | Performance |
| `test` | Testes |
| `chore` | Manutenção, deps, configs |
| `ci` | CI/CD |
| `security` | Vulnerabilidade |
| `privacy` | **LGPD / dados sensíveis** |

**Escopos BioTrace**: `auth`, `pdf`, `ocr`, `exams`, `profiles`, `sharing`, `dashboard`, `diary`, `api`, `web`, `db`, `infra`, `docs`.

### Branch Protection (Recomendado)
| Branch | Proteção |
|--------|----------|
| `main` | PR obrigatório + review + CI verde + assinatura |
| `staging` | PR obrigatório + CI verde |
| `develop` | CI obrigatório |

---

## 🔐 Segurança e Privacidade (Inegociável)

- **Dados de saúde = dados sensíveis** (LGPD Art. 5º, II)
- **NUNCA** commite segredos, tokens, chaves
- **NUNCA** loggue valores de exames, nomes, CPF
- **SEMPRE** valide e sanitize inputs
- **SEMPRE** verifique autorização antes de acessar dados
- Hook `commit-msg` **bloqueia** commits com dados sensíveis

---

## 📞 Contatos

| Assunto | Email |
|---------|-------|
| Geral | `contato@vita.org.br` |
| Segurança (vulnerabilidades) | `security@vita.org.br` ou [Security Advisory](https://github.com/Org-Vita/.github/security/advisories/new) |
| Privacidade / LGPD (DPO: Murilo) | `privacy@vita.org.br` |
| Conduta | `conduct@vita.org.br` |

---

## 📝 Co-Autoria

> **Regra da organização**: Quando um colaborador trabalha com IA (Claude Code), o commit inclui **apenas** o humano + IA como co-autores.

```text
Co-Authored-By: Murilo <murilo.belizario12@gmail.com>
Co-Authored-By: Claude Code <noreply@anthropic.com>
```

O mesmo vale para Caio ou qualquer outro membro.

---

## 📄 Licença

Este repositório de configurações é interno da organização VITA. Projetos individuais definem suas próprias licenças.