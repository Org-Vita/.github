# ISSUE_TEMPLATE

Templates de issues padronizados para todos os repositórios da VITA.

---

## 📋 Templates Disponíveis

| Arquivo | Uso | Labels Aplicadas |
|---------|-----|------------------|
| [`config.yml`](config.yml) | Configuração do seletor (desabilita issues em branco, links úteis) | — |
| [`bug_report.yml`](bug_report.yml) | Reporte de bugs com severidade, reprodução, check de privacidade | `bug`, `triage` |
| [`feature_request.yml`](feature_request.yml) | Nova funcionalidade com alinhamento objetivos do projeto, prioridade, privacidade | `enhancement`, `triage` |
| [`documentation.yml`](documentation.yml) | Melhorias de documentação com padrões VITA | `documentation`, `triage` |
| [`question.yml`](question.yml) | Dúvidas técnicas com foco em aprendizado | `question`, `triage` |

---

## 🎯 Como Funciona

1. Usuário clica em **New Issue**
2. GitHub mostra os 4 tipos (Bug, Feature, Docs, Question)
3. Usuário escolhe → formulário específico abre
4. Labels aplicadas automaticamente
5. Issue criada com estrutura padronizada

---

## 🔧 Configuração (`config.yml`)

```yaml
blank_issues_enabled: false  # Força uso de template
contact_links:
  - name: 📖 Repositórios da VITA
    url: https://github.com/orgs/Org-Vita/repositories
  - name: 💬 Discussões Gerais
    url: https://github.com/orgs/Org-Vita/discussions
  - name: 🔒 Vulnerabilidade
    url: https://github.com/Org-Vita/.github/security/policy
```

---

## 📝 Orientações gerais

Os templates incluem campos para registrar requisitos relevantes de **segurança e privacidade**:

- **Bug/Feature**: Checkboxes para registrar requisitos de segurança e privacidade aplicáveis
- **Feature**: Checkboxes de alinhamento com os objetivos e limites do projeto
- **Question**: Incentiva a descrição do contexto e do que já foi pesquisado

---

## 📦 Como Usar Em Novo Repo

```bash
cp -r .github/ISSUE_TEMPLATE /seu-repo/.github/
# Adapta se necessário (ex: adiciona labels específicas do projeto)
```