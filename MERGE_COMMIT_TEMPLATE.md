# Mensagem de Merge Commit

## Formato Padrão

```
<tipo>(<escopo>): <descrição curta>

<corpo opcional com contexto, motivação, breaking changes>

<rodapé com referências a issues, breaking changes, co-autores>
```

---

## Tipos Permitidos

| Tipo | Descrição | Exemplo |
|------|-----------|---------|
| `feat` | Nova funcionalidade | `feat(auth): adiciona login com OAuth2` |
| `fix` | Correção de bug | `fix(pdf): corrige parsing de hemograma com OCR` |
| `docs` | Documentação | `docs(readme): atualiza instruções de deploy` |
| `style` | Formatação (sem mudança de lógica) | `style: formata código com prettier` |
| `refactor` | Refatoração (sem bug fix nem feature) | `refactor(db): simplifica queries de exames` |
| `perf` | Performance | `perf(api): otimiza busca de histórico` |
| `test` | Testes | `test(extract): adiciona testes unitários OCR` |
| `chore` | Manutenção (build, deps, configs) | `chore(deps): atualiza dependências` |
| `ci` | CI/CD | `ci: adiciona workflow de deploy staging` |
| `security` | Segurança | `security: sanitiza input de upload PDF` |
| `privacy` | Privacidade/LGPD | `privacy: adiciona log de acesso a dados sensíveis` |

---

## Escopos Comuns (BioTrace)

- `auth` - Autenticação/Autorização
- `pdf` - Processamento/Extração de PDF
- `ocr` - Reconhecimento óptico de caracteres
- `exams` - Gestão de exames/indicadores
- `profiles` - Perfis de usuário/múltiplos perfis
- `sharing` - Compartilhamento com profissionais
- `dashboard` - Visualização/gráficos
- `diary` - Diário de saúde
- `api` - API/Backend
- `web` - Frontend/Web
- `db` - Banco de dados/Migrations
- `infra` - Infraestrutura/Deploy
- `docs` - Documentação

---

## Exemplos

### Feature Simples
```
feat(exams): adiciona importação de hemograma via PDF digital

Implementa extração de texto de PDFs digitais (não digitalizados)
para hemograma completo. Inclui validação de campos obrigatórios
e interface de conferência pelo usuário.

Closes #42
```

### Bug Fix
```
fix(ocr): corrige leitura de valores decimais com vírgula

O Tesseract retornava valores como "12,5" em vez de "12.5",
causando erro de parsing. Adicionada normalização de separador
decimal baseada na localidade do laboratório.

Fixes #127
```

### Breaking Change
```
feat(api)!: altera estrutura de resposta de exames

BREAKING CHANGE: O campo `results` agora é um objeto indexado
por código LOINC em vez de array. Clientes devem migrar para
usar `exam.results[loinc_code].value`.

Migration guide: docs/migration-v2.md
Closes #200
```

### Refatoração
```
refactor(db): normaliza tabela de indicadores laboratoriais

Separa `indicators` em `indicator_definitions` (metadados: nome,
unidade, referência, categoria) e `indicator_values` (valores
por exame). Reduz duplicação e facilita novos tipos de exame.
```

---

## Rodapé Obrigatório

### Referências
- `Closes #<número>` - Fecha a issue automaticamente no merge
- `Fixes #<número>` - Sinônimo de Closes
- `Refs #<número>` - Referencia sem fechar
- `Relates to #<número>` - Relacionado

### Co-autores
```
Co-Authored-By: Nome <email@exemplo.com>
Co-Authored-By: Claude Code <noreply@anthropic.com>
```

### Breaking Changes
```
BREAKING CHANGE: <descrição da quebra e como migrar>
```

---

## Regras para BioTrace

1. **Sempre** referencie a issue relacionada (`Closes #X` ou `Refs #X`)
2. **Nunca** faça commit direto na `main` - use PR + merge
3. **Sempre** inclua `Co-Authored-By: Claude Code <noreply@anthropic.com>` se IA auxiliou
4. **Privacidade**: Nunca inclua dados reais de saúde em mensagens de commit
5. **Escopo**: Use escopo específico, não genérico
6. **Idioma**: Português para mensagens (equipe brasileira), inglês aceito para termos técnicos