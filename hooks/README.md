# Hooks

Git hooks compartilhados para validação local de commits.

---

## 📄 Arquivo

| Arquivo | Descrição |
|---------|-----------|
| [`commit-msg`](commit-msg) | Hook validador: Conventional Commits + escopos de cada projeto + bloqueio dados sensíveis (LGPD) |

---

## 🛡️ O Que Valida (`commit-msg`)

| # | Validação | Ação |
|---|-----------|------|
| 1 | Formato Conventional Commits | ❌ Rejeita se inválido |
| 2 | Tipo válido (`feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `chore`, `ci`, `security`, `privacy`) | ❌ Rejeita |
| 3 | Escopo sugerido para o projeto (`auth`, `pdf`, `ocr`, `exams`, `profiles`, `sharing`, `dashboard`, `diary`, `api`, `web`, `db`, `infra`, `docs`) | ⚠️ Avisa se não padrão |
| 4 | Descrição imperativa, minúscula, ≥3 chars | ❌ Rejeita / ⚠️ Avisa |
| 5 | Tamanho linha 1 (≤100 hard, ≤72 recomendado) | ❌ Rejeita / ⚠️ Avisa |
| 6 | Corpo explicativo para `feat`/`fix`/`refactor`/`security`/`privacy` | ⚠️ Avisa |
| 7 | Rodapé com issue (`Closes #123`, `Refs #456`) para `feat`/`fix` | ⚠️ Avisa |
| 8 | `Co-Authored-By: Claude Code` se menciona IA | ⚠️ Avisa |
| 9 | **🚨 Dados sensíveis** (valores exames, nomes, CPF, termos hemograma) | ❌ **BLOQUEIA** |

---

## 🚫 Padrões Bloqueados (LGPD)

O hook **rejeita o commit** se detecta (case-insensitive):

- Números decimais: `12.5`, `12,5` (valores de exames)
- Termos hemograma: `hemoglobina`, `leucócitos`, `eritrócitos`, `plaquetas`, `hematócrito`
- Outros exames: `glicose`, `colesterol`, `triglicerídeos`, `ureia`, `creatinina`
- Dados pessoais: `paciente`, `nome próprio`, `cpf`, `rg`, `sus`

> **Por que?** Commits ficam no histórico **para sempre**. Vazar dado de saúde viola LGPD.

---

## 📦 Instalação

### Opção 1: Script Automático (Recomendado)
```bash
# No repo do projeto
cp .github/hooks/commit-msg .github/hooks/
cp .github/setup-git-hooks.sh .github/
bash .github/setup-git-hooks.sh
# Instala: template .gitmessage + hook commit-msg + hook prepare-commit-msg + configs Git
```

### Opção 2: Manual
```bash
cp .github/hooks/commit-msg /seu-repo/.git/hooks/commit-msg
chmod +x /seu-repo/.git/hooks/commit-msg
git config commit.template .gitmessage
```

---

## ⚡ Como Funciona

```bash
$ git commit -m "fix(exams): corrige hemoglobina 14.5"
❌ POSSÍVEL DADO SENSÍVEL DETECTADO!
Padrão: hemoglobina
NUNCA inclua valores de exames, nomes de pacientes, CPF, etc. em commits.

$ git commit -m "fix(exams): corrige parsing decimal vírgula"
✅ Commit message válido: fix(exams): corrige parsing decimal vírgula
```

---

## 📝 Template de Commit (`.gitmessage`)

O script também configura o template que abre no editor:

```bash
git commit
# Abre editor com guias visuais:
# ┌─── GUIA RÁPIDO: ESCOLHA O TIPO ────────────────────────────┐
# │ Adiciona feature nova (...)              → feat            │
# │ Conserta bug quebrado                    → fix             │
# │ Vulnerabilidade/segurança                → security        │
# │ Protege dados sensíveis (LGPD)           → privacy         │
# └────────────────────────────────────────────────────────────┘
#
# ┌─── ESCOPOS (ONDE mexeu?) ────────────────────────┐
# │ auth  pdf  ocr  exams  profiles  sharing  dashboard       │
# │ diary  api  web  db  infra  docs                             │
# └────────────────────────────────────────────────────────────┘
#
# ┌─── DESCRIÇÃO (imperativo, minúscula, específico) ─────────┐
# │ ✅ adiciona importação PDF digital                         │
# │ ✅ corrige parsing decimal vírgula                         │
# │ ❌ Adiciona feature        ❌ Corrigi bug                  │
# └────────────────────────────────────────────────────────────┘
```

---

## 📦 Como Usar Em Novo Repo

```bash
# Copia hook + script de setup
cp .github/hooks/commit-msg /seu-repo/.github/hooks/
cp .github/setup-git-hooks.sh /seu-repo/.github/

# Roda setup
cd /seu-repo
bash .github/setup-git-hooks.sh
```