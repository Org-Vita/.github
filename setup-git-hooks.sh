#!/bin/bash
# Script: setup-git-hooks.sh
# Configura templates e hooks de commit no repositório atual
# Uso: bash .github/setup-git-hooks.sh
# (Execute DENTRO do repositório do projeto, ex: BioTrace/)

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_step() { echo -e "${BLUE}▶ $1${NC}"; }
print_success() { echo -e "${GREEN}✅ $1${NC}"; }
print_warning() { echo -e "${YELLOW}⚠️  $1${NC}"; }
print_error() { echo -e "${RED}❌ $1${NC}"; }

# ===========================================
# VERIFICAÇÕES INICIAIS
# ===========================================
if [ ! -d ".git" ]; then
    print_error "Não está em um repositório Git! Execute 'git init' primeiro."
    exit 1
fi

REPO_ROOT=$(git rev-parse --show-toplevel)
cd "$REPO_ROOT"

print_step "Configurando Git hooks e templates em: $REPO_ROOT"

# ===========================================
# 1. TEMPLATE DE COMMIT (.gitmessage)
# ===========================================
print_step "Configurando template de commit (.gitmessage)..."

# Copia o template da org para o projeto (se não existir local)
if [ ! -f ".gitmessage" ]; then
    if [ -f ".github/.gitmessage" ]; then
        cp .github/.gitmessage .gitmessage
        print_success "Copiado .github/.gitmessage → .gitmessage"
    else
        print_warning ".github/.gitmessage não encontrado — criando template básico"
        cat > .gitmessage << 'EOF'
# <tipo>(<escopo>): <descrição curta imperativa, máx 72 chars>
# Tipos: feat, fix, docs, style, refactor, perf, test, chore, ci, security, privacy
# Escopos: auth, pdf, ocr, exams, profiles, sharing, dashboard, diary, api, web, db, infra, docs
#
# Exemplo: feat(exams): adiciona importação de hemograma via PDF
#
# Corpo opcional (motivação)
#
# Rodapé:
# Closes #123
# Co-Authored-By: Claude Code <noreply@anthropic.com>
EOF
    fi
else
    print_info ".gitmessage já existe — mantendo o local"
fi

# Configura o Git para usar o template
git config commit.template .gitmessage
print_success "git config commit.template .gitmessage"

# ===========================================
# 2. HOOK commit-msg (validação)
# ===========================================
print_step "Instalando hook commit-msg..."

HOOK_SOURCE=".github/hooks/commit-msg"
HOOK_DEST=".git/hooks/commit-msg"

if [ -f "$HOOK_SOURCE" ]; then
    cp "$HOOK_SOURCE" "$HOOK_DEST"
    chmod +x "$HOOK_DEST"
    print_success "Hook commit-msg instalado"
else
    print_warning "Hook source não encontrado em $HOOK_SOURCE"
    print_info "Crie o hook manualmente ou copie da org"
fi

# ===========================================
# 3. HOOK prepare-commit-msg (opcional - pré-preenche)
# ===========================================
print_step "Instalando hook prepare-commit-msg (opcional)..."

cat > .git/hooks/prepare-commit-msg << 'EOF'
#!/bin/bash
# Hook: prepare-commit-msg
# Pré-preenche mensagem se for merge, squash, etc.
# Não interfere em commits normais

COMMIT_MSG_FILE="$1"
COMMIT_SOURCE="$2"
SHA1="$3"

# Só auto-preenche para merges automáticos (não para commits manuais)
if [ "$COMMIT_SOURCE" = "merge" ] || [ "$COMMIT_SOURCE" = "squash" ]; then
    exit 0
fi

# Para commits normais, não faz nada (deixa o template .gitmessage abrir no editor)
exit 0
EOF
chmod +x .git/hooks/prepare-commit-msg
print_success "Hook prepare-commit-msg instalado"

# ===========================================
# 4. CONFIGURAÇÕES GIT RECOMENDADAS
# ===========================================
print_step "Aplicando configurações Git recomendadas..."

# Assina commits com GPG se configurado (opcional)
# git config commit.gpgsign true

# Mostra diff no editor de commit
git config commit.verbose true

# Rebase automático ao pull (evita merge commits desnecessários)
git config pull.rebase true

# Push default para current branch
git config push.default current

# Auto setup remote tracking
git config push.autoSetupRemote true

# Melhor diff para renames
git config diff.renames true

# Case insensitive no Windows/macOS (evita problemas)
git config core.ignorecase false

print_success "Configurações Git aplicadas"

# ===========================================
# 5. VERIFICAÇÃO FINAL
# ===========================================
echo ""
print_step "Verificação final:"
echo "  Template: $(git config commit.template)"
echo "  Hook commit-msg: $( [ -x .git/hooks/commit-msg ] && echo 'instalado' || echo 'FALTANDO' )"
echo "  Hook prepare-commit-msg: $( [ -x .git/hooks/prepare-commit-msg ] && echo 'instalado' || echo 'FALTANDO' )"
echo ""

print_success "Setup concluído! 🎉"
echo ""
echo "Próximos passos:"
echo "  1. Faça um commit de teste: git commit (vai abrir editor com template)"
echo "  2. Teste validação: git commit -m 'tipo invalido: descrição' (deve falhar)"
echo "  3. Commit válido: git commit -m 'feat(exams): adiciona importação PDF'"
echo ""
echo "Dica: Adicione este script ao README do projeto para novos contribuidores!"