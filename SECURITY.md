# Política de Segurança da VITA

## Versões Suportadas

Atualmente, a VITA mantém os seguintes projetos ativos:

| Projeto | Versão Suportada | Status |
|---------|------------------|--------|
| BioTrace | Em desenvolvimento (branch `develop`) | 🚧 Planejamento |
| VITA Website | `main` | ✅ Ativo |

**Nota**: BioTrace ainda não possui versão funcional lançada. Esta política se aplica ao código em desenvolvimento.

---

## Reportando Vulnerabilidades

**NÃO** abra issue pública para vulnerabilidades de segurança.

### Canais Privados (Preferenciais)

1. **GitHub Security Advisories** (recomendado):
   - https://github.com/Org-Vita/.github/security/advisories/new
   - Ou no repositório específico do projeto (ex: BioTrace)

2. **Email**: `security@vita.org.br`

### O que Incluir no Relatório

- Descrição da vulnerabilidade e impacto potencial
- Passos para reproduzir (PoC se possível)
- Versões/commits afetados
- Sugestão de mitigação ou correção (se tiver)
- Seus dados de contato para follow-up

### Tempo de Resposta

| Severidade | Confirmação | Atualização | Correção |
|------------|-------------|-------------|----------|
| Crítica | ≤ 24h | ≤ 72h | ≤ 7 dias |
| Alta | ≤ 48h | ≤ 5 dias | ≤ 14 dias |
| Média/Baixa | ≤ 5 dias | ≤ 14 dias | Próximo release |

---

## Divulgação Responsável

Seguimos **divulgação coordenada**:

1. Você reporta privadamente
2. Confirmamos o recebimento no prazo definido para a severidade
3. Investigamos e validamos
4. Desenvolvemos correção em branch privada
5. Lançamos correção + advisory público simultaneamente
6. Crédito ao reporter (se desejado) no advisory

**Não** divulgue publicamente antes da correção ser lançada.

---

## Escopo de Segurança (BioTrace)

Por lidar com **dados de saúde sensíveis** (LGPD Art. 5º, II), o BioTrace tem requisitos elevados:

### Proteção de Dados
- Criptografia em trânsito: TLS 1.3+
- Criptografia em repouso: AES-256
- Minimização: coletar apenas necessário
- Pseudonimização quando possível
- Logs: **apenas metadados** (nunca valores de exames)

### Controle de Acesso
- Autenticação forte (MFA opcional mas recomendado)
- Autorização baseada em roles (RBAC)
- Perfis isolados (um usuário ≠ um perfil)
- Compartilhamento: temporário, revogável, auditado

### Auditoria
- Log de todos acessos a dados sensíveis
- Retenção de logs: mínimo 1 ano (LGPD)
- Alertas para acessos anômalos

---

## Boas Práticas para Contribuidores

### Segredos
```bash
# ❌ NUNCA commite
echo "DATABASE_URL=postgres://user:pass@host/db" > .env
git add .env

# ✅ SEMPRE use .env.example + variáveis de ambiente
cp .env.example .env
# Edite .env localmente (gitignored)
```

### Dependências
- `dependabot` habilitado para updates automáticos
- Revise `npm audit` / `cargo audit` / `pip-audit` antes de merge
- Prefira dependências bem mantidas, populares

### Código
```typescript
// ✅ Validação de entrada
function uploadPdf(file: File, userId: string) {
  if (file.type !== 'application/pdf') throw new Error('Invalid file');
  if (file.size > 10_000_000) throw new Error('File too large');
  // Sanitize filename, validate user owns profile, etc.
}

// ❌ Sem validação
function upload(file, userId) { return save(file); }
```

---

## Hall of Fame / Reconhecimento

Agradecemos publicamente (com permissão) pesquisadores que reportam vulnerabilidades responsavelmente.

| Pesquisador | Vulnerabilidade | Data | Projeto |
|-------------|-----------------|------|---------|
| — | — | — | — |

---

## Contato

- **Segurança**: `security@vita.org.br`
- **Privacidade/LGPD**: `privacy@vita.org.br` (DPO: Murilo Belizário)
- **Geral**: `contato@vita.org.br`

---

## Referências Legais

- **LGPD** (Lei 13.709/2018) - Dados de saúde = dados sensíveis (Art. 5º, II)
- **Marco Civil da Internet** (Lei 12.965/2014)
- **Código de Defesa do Consumidor** (Lei 8.078/1990)
- **Resolução CFM 2.217/2018** - Prontuário eletrônico