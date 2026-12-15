# Guia de Contribuição - VITA Organization

> Obrigado por querer contribuir com os projetos da VITA! Este guia explica como participar de forma eficaz.

---

## 🎯 Princípios Gerais

- **Clareza > Quantidade**: Prefira contribuições pequenas, bem explicadas e testadas
- **Aprenda contribuindo**: Valorizamos quem quer entender o "porquê", não só o "como"
- **Seja crítico**: Aponte problemas, sugira alternativas, questione decisões
- **Privacidade primeiro**: Dados de saúde são sensíveis - trate com máximo cuidado
- **Progressivo**: Entregas pequenas e verificáveis > grandes mudanças de uma vez

---

## 🚀 Como Começar

### 1. Escolha um Projeto
- **BioTrace**: Tecnologia em saúde (exames laboratoriais) - *projeto principal atual*
- **VITA Website**: Site institucional da organização
- **Outros**: Futuros projetos da VITA

### 2. Configure o Ambiente
```bash
# Clone o repositório desejado
git clone https://github.com/CaioStack/BioTrace.git  # Exemplo BioTrace
cd BioTrace

# Siga o README do projeto para setup local
```

### 3. Encontre uma Issue
- Veja issues com label `good first issue` para iniciantes
- Issues `help wanted` precisam de colaboradores
- Ou proponha algo novo via *Feature Request*

---

## 🔄 Fluxo de Trabalho (Git Flow)

### Branches Principais
```
main ──────────────────────────────────────► (produção estável)
  ▲
  │         staging ────────────────────► (homologação)
  │           ▲
  │           │     develop ──────────────► (integração contínua)
  │           │       ▲
  └───────────┴───────┴── feature/* ──────► (novas funcionalidades)
                        │
                        ├── bugfix/* ──────► (correções)
                        ├── docs/* ────────► (documentação)
                        └── refactor/* ────► (refatorações)
```

### Regras
1. **NUNCA** commit direto na `main`, `staging` ou `develop`
2. Crie branch a partir de `develop`: `git checkout -b feature/minha-feature develop`
3. Commits pequenos, mensagens claras (ver [Merge Commit Template](MERGE_COMMIT_TEMPLATE.md))
4. Abra PR para `develop`
5. Após revisão e CI verde → merge em `develop`
6. `develop` → `staging` → `main` via PRs de release

---

## ✅ Checklist de Pull Request

Antes de abrir o PR, verifique:

- [ ] Branch criada a partir de `develop` (ou `main` para hotfix)
- [ ] Commits seguem [convenção de mensagens](MERGE_COMMIT_TEMPLATE.md)
- [ ] Código passa lint/format do projeto
- [ ] Testes passam localmente
- [ ] Documentação atualizada (se aplicável)
- [ ] **BioTrace**: Privacidade e segurança validadas
- [ ] Preencheu o [template de PR](PULL_REQUEST_TEMPLATE/pull_request_template.md)

---

## 🧪 Padrões de Código

### Geral
- Nomes descritivos > abreviações
- Funções pequenas, responsabilidade única
- Comentários para "porquê", não "o quê"
- Tratamento de erros explícito

### BioTrace Específico
```typescript
// ✅ Bom: validação explícita, sem dados sensíveis em logs
function processExamPdf(file: File): ExamData {
  if (!file.type === 'application/pdf') {
    throw new ValidationError('Apenas PDFs são aceitos');
  }
  // ... processamento
  logger.info('PDF processado', { fileName: file.name, examType: 'hemograma' });
  // NUNCA: logger.info('Dados:', examData) // Vaza dados de saúde!
}

// ❌ Ruim: sem validação, logs perigosos
function process(file) {
  const data = extract(file);
  console.log(data); // PERIGO: dados de saúde no console!
  return data;
}
```

### Segurança Obrigatória
- **NUNCA** commite segredos (`.env`, chaves, tokens)
- **SEMPRE** valide e sanitize inputs de usuário
- **SEMPRE** verifique autorização antes de acessar dados
- **LGPD**: Usuário = controlador dos dados; nós = processadores

---

## 🏷️ Labels Padrão

| Label | Cor | Uso |
|-------|-----|-----|
| `bug` | 🔴 #d73a4a | Algo não funciona |
| `enhancement` | 🔵 #a2eeef | Nova funcionalidade/melhoria |
| `documentation` | 🟢 #0075ca | Docs |
| `good first issue` | 🟣 #7057ff | Iniciantes |
| `help wanted` | 🟠 #fbca04 | Precisa de colaborador |
| `priority: critical` | 🔴 #b60205 | Bloqueia release |
| `priority: high` | 🟠 #d93f0b | Importante |
| `priority: medium` | 🟡 #fbca04 | Normal |
| `priority: low` | 🟢 #0e8a16 | Nice to have |
| `security` | 🔴 #d73a4a | Vulnerabilidade |
| `privacy` | 🟣 #5319e7 | LGPD/dados sensíveis |
| `breaking change` | ⚫ #000000 | Quebra compatibilidade |
| `triage` | ⚪ #ededed | Precisa análise |
| `wip` | 🟡 #fef2c0 | Em andamento |

---

## 📝 Convenção de Commits

Seguimos [Conventional Commits](https://www.conventionalcommits.org/):

```
<tipo>(<escopo>): <descrição>

[corpo opcional]

[rodapé]
```

**Tipos**: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `chore`, `ci`, `security`, `privacy`

Veja [MERGE_COMMIT_TEMPLATE.md](MERGE_COMMIT_TEMPLATE.md) para detalhes.

---

## 🔒 Segurança e Privacidade (Crítico para BioTrace)

### Reporte de Vulnerabilidades
**NÃO** abra issue pública para falhas de segurança.
Use: [Security Advisory](https://github.com/Org-Vita/.github/security/advisories/new) ou email `security@vita.org.br`

### Dados de Saúde
- Trate **todo** dado laboratorial como sensível (LGPD Art. 5º, II)
- Logs: **apenas metadados** (timestamp, user_id, action, resource_id)
- **NUNCA** valores de exames, nomes de pacientes, diagnósticos em logs
- Criptografia em trânsito (TLS 1.3+) e em repouso (AES-256)
- Minimização: colete apenas o necessário

---

## 🤝 Código de Conduta

Respeitamos todas as pessoas. Não toleramos:
- Assédio, discriminação, linguagem ofensiva
- Comportamento intimidador ou excluintente
- Violação de privacidade alheia

Veja [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) completo.

---

## 📞 Onde Pedir Ajuda

- **Dúvidas técnicas**: [Discussions](https://github.com/orgs/Org-Vita/discussions) ou issue tipo *Question*
- **Bugs/Features**: Issues no repositório do projeto
- **Segurança**: Security Advisory (privado)
- **Geral**: `contato@vita.org.br`

---

## 🙏 Reconhecimento

Todas as contribuições são valiosas:
- Código, docs, reviews, testes, design, ideias, triagem de issues
- Contribuidores frequentes podem ser convidados para *write access*
- Mantenedores atuais: Murilo Belizário, Caio

---

> **Dúvida?** Abra uma issue tipo *Question* ou entre nas Discussions. Estamos aqui para ajudar você a aprender e contribuir!