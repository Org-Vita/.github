# PULL_REQUEST_TEMPLATE

Template de Pull Request padronizado para todos os repositórios da VITA.

---

## 📄 Arquivo

| Arquivo | Descrição |
|---------|-----------|
| [`pull_request_template.md`](pull_request_template.md) | Template completo com checklist de código, testes, docs, segurança, privacidade, performance |

---

## ✅ Checklist Incluído

### Código
- [ ] Lint/format passa
- [ ] Nomes claros e descritivos
- [ ] Sem código comentado desnecessário
- [ ] Sem `console.log`/`print`/debug em produção
- [ ] Tratamento de erros adequado

### Testes
- [ ] Testes unitários adicionados/atualizados
- [ ] Testes de integração passam
- [ ] Testes manuais realizados

### Documentação
- [ ] README atualizado (se mudança visível)
- [ ] Comentários para lógica complexa
- [ ] CHANGELOG atualizado (se aplicável)

### 🔒 Segurança e Privacidade (quando aplicável)
- [ ] **NÃO** expõe dados pessoais, credenciais ou informações confidenciais em logs, erros ou respostas
- [ ] **NUNCA** hardcodeia credenciais, tokens ou chaves
- [ ] Validação/sanitização de entrada adequada
- [ ] Controles de autorização/permissão implementados
- [ ] LGPD: usuário tem controle sobre seus dados

### Performance
- [ ] Sem queries N+1 ou loops desnecessários
- [ ] Índices de banco considerados
- [ ] Bundle size não aumentou significativamente

---

## 🎯 Como Usar

### Via Terminal (GitHub CLI)
```bash
gh pr create --title "feat(exams): adiciona importação PDF"
# Abre editor com template preenchido → preenche → salva → PR criado
```

### Via GitHub Web
1. New Pull Request
2. Template carrega automaticamente
3. Preenche as seções
4. Create pull request

---

## 🔗 Merge Commit

O template **não define a mensagem de merge** — use o [`MERGE_COMMIT_TEMPLATE.md`](../MERGE_COMMIT_TEMPLATE.md) como referência ao fazer merge:

```bash
gh pr merge 42 --merge \
  --subject "feat(exams): adiciona importação PDF digital" \
  --body "Implementa extração de texto nativo para PDFs digitais...

Closes #42
Co-Authored-By: Murilo <murilo.belizario12@gmail.com>
Co-Authored-By: Claude Code <noreply@anthropic.com>"
```

---

## 📦 Como Usar Em Novo Repo

```bash
cp .github/PULL_REQUEST_TEMPLATE/pull_request_template.md /seu-repo/.github/PULL_REQUEST_TEMPLATE/
```