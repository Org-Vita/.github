# Modelo de Mensagem de Commit

## Formato

```
<tipo>(<escopo>): <descrição curta>

<contexto ou motivação, quando necessário>

<referência a issues ou mudanças incompatíveis>
```

## Tipos de commit

| Tipo | Quando usar | Exemplo |
|---|---|---|
| `feat` | Nova funcionalidade | `feat(api): adiciona endpoint de consulta` |
| `fix` | Correção de problema | `fix(ui): corrige alinhamento do menu` |
| `docs` | Documentação | `docs(readme): atualiza instruções de instalação` |
| `style` | Formatação sem alterar lógica | `style: padroniza formatação do código` |
| `refactor` | Reestruturação interna | `refactor(core): simplifica validação de entrada` |
| `perf` | Melhoria de desempenho | `perf(api): otimiza consulta de registros` |
| `test` | Testes | `test(api): adiciona testes de integração` |
| `chore` | Manutenção e dependências | `chore(deps): atualiza dependências` |
| `ci` | Integração e entrega contínuas | `ci: ajusta execução dos testes` |
| `security` | Segurança | `security(auth): reforça controle de acesso` |
| `privacy` | Privacidade | `privacy(core): reduz exposição de informações` |

## Escopos

O escopo deve representar a parte do projeto afetada. Exemplos comuns:

- `api` — APIs e integrações;
- `web`, `ui` ou `frontend` — interface;
- `backend` ou `core` — lógica da aplicação;
- `db` — banco de dados;
- `infra` — infraestrutura e implantação;
- `tests` — testes;
- `docs` — documentação.

Esses exemplos não formam uma lista obrigatória. Cada repositório pode definir escopos adequados à sua arquitetura.

## Exemplos

### Nova funcionalidade

```
feat(api): adiciona endpoint de consulta

Permite consultar os registros associados ao recurso solicitado
e retorna uma resposta padronizada.

Closes #42
```

### Correção

```
fix(ui): corrige posicionamento do menu

Ajusta o comportamento do menu em telas menores para evitar
sobreposição com o conteúdo.

Fixes #127
```

### Mudança incompatível

```
feat(api)!: altera formato da resposta

BREAKING CHANGE: a resposta passa a utilizar uma estrutura
padronizada. Os consumidores devem atualizar o tratamento
dos campos retornados.

Closes #200
```

## Rodapés

- `Closes #123` — fecha a issue relacionada;
- `Fixes #123` — indica correção relacionada;
- `Refs #123` — referencia sem fechar;
- `BREAKING CHANGE:` — descreve uma mudança incompatível.

## Orientações

1. Escreva mensagens claras e objetivas;
2. Utilize português nas descrições;
3. Prefira um escopo específico e coerente com o projeto;
4. Relacione a issue correspondente quando houver;
5. Nunca inclua senhas, tokens, chaves ou dados confidenciais em mensagens de commit;
6. Siga o fluxo de branches e revisão definido no repositório.

A estrutura segue a convenção [Conventional Commits](https://www.conventionalcommits.org/).
