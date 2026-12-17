# Guia de Contribuição da VITA

> Obrigado por querer contribuir com os projetos da VITA! Este guia explica como participar de forma eficaz.

---

## 🎯 Princípios Gerais

- **Clareza > Quantidade**: Prefira contribuições pequenas, bem explicadas e testadas
- **Aprenda contribuindo**: Valorizamos quem quer entender o "porquê", não só o "como"
- **Seja crítico**: Aponte problemas, sugira alternativas, questione decisões
- **Privacidade primeiro**: Proteja dados pessoais, informações confidenciais e credenciais
- **Progressivo**: Entregas pequenas e verificáveis > grandes mudanças de uma vez

---

## 🚀 Como Começar

### 1. Escolha um Projeto
- Consulte os repositórios da organização e escolha a iniciativa com a qual deseja contribuir.
- Leia o README e a documentação do projeto para compreender seus objetivos e tecnologias.
- Se tiver dúvidas sobre onde contribuir, abra uma discussão ou uma issue do tipo *Question*.

### 2. Configure o Ambiente
```bash
# Clone o repositório desejado
git clone https://github.com/Org-Vita/NOME-DO-REPOSITORIO.git
cd NOME-DO-REPOSITORIO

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
- [ ] Requisitos de segurança e privacidade do projeto verificados
- [ ] Preencheu o [template de PR](PULL_REQUEST_TEMPLATE/pull_request_template.md)

---

## 🧪 Padrões de Código

### Geral
- Nomes descritivos > abreviações
- Funções pequenas, responsabilidade única
- Comentários para "porquê", não "o quê"
- Tratamento de erros explícito

### Segurança e Privacidade

Adapte os cuidados ao tipo de informação e aos riscos envolvidos no projeto. Não registre dados pessoais, credenciais ou informações confidenciais em logs. Valide entradas e limite o acesso aos recursos conforme as permissões necessárias.

### Segurança Obrigatória
- **NUNCA** commite segredos (`.env`, chaves, tokens)
- **SEMPRE** valide e sanitize inputs de usuário
- **SEMPRE** verifique autorização antes de acessar dados
- **LGPD**: Usuário = controlador dos dados; nós = processadores

---

## 🏷️ Labels Padrão

| Label | Cor | Uso |
|-------|-----|-----|
| `bug` | #5482B4 | Algo não funciona |
| `enhancement` | #7EA0C5 | Nova funcionalidade/melhoria |
| `documentation` | #C2E8FF | Docs |
| `good first issue` | #C2E8FF | Iniciantes |
| `help wanted` | #7EA0C5 | Precisa de colaborador |
| `priority: critical` | #011025 | Bloqueia release |
| `priority: high` | #052659 | Importante |
| `priority: medium` | #5482B4 | Normal |
| `priority: low` | #7EA0C5 | Nice to have |
| `security` | #052659 | Vulnerabilidade |
| `privacy` | #011025 | LGPD/dados sensíveis |
| `breaking change` | #011025 | Quebra compatibilidade |
| `triage` | #C2E8FF | Precisa análise |
| `wip` | #7EA0C5 | Em andamento |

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

## 🔒 Segurança e Privacidade

### Reporte de Vulnerabilidades
**NÃO** abra issue pública para falhas de segurança.
Use: [Security Advisory](https://github.com/Org-Vita/.github/security/advisories/new) ou email `security@vita.org.br`

### Proteção de Informações
- Colete e utilize apenas os dados necessários à finalidade do projeto.
- Proteja informações pessoais e confidenciais durante o armazenamento e a transmissão.
- Defina controles de acesso adequados.
- Respeite a legislação e as normas aplicáveis ao contexto do projeto.

---

## 🤝 Código de Conduta

Respeitamos todas as pessoas. Não toleramos:
- Assédio, discriminação, linguagem ofensiva
- Comportamento intimidador ou excludente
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