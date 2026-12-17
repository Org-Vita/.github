# Hooks do Git

Hooks compartilhados para aplicar verificações locais antes da criação de commits.

## Arquivos

| Arquivo | Descrição |
|---|---|
| [`commit-msg`](commit-msg) | Valida o formato da mensagem e verifica padrões comuns de credenciais expostas. |

## O que o hook verifica

| Verificação | Ação |
|---|---|
| Formato Conventional Commits | Rejeita mensagens fora do padrão |
| Tipos de commit permitidos | Rejeita tipos não reconhecidos |
| Escopos sugeridos | Apenas avisa sobre escopos não padronizados |
| Descrição e tamanho da mensagem | Rejeita descrições inválidas ou excessivamente longas |
| Referência a issue | Recomenda referência em commits de funcionalidade e correção |
| Possíveis credenciais | Rejeita padrões comuns de tokens e chaves privadas |

O hook não substitui ferramentas de análise de segurança e não garante a detecção de todos os segredos. Nunca inclua credenciais, dados pessoais ou informações confidenciais no histórico do Git.

## Instalação

### Com o script de configuração

No repositório que contém os arquivos compartilhados, execute:

```bash
bash setup-git-hooks.sh
```

Consulte o próprio script para verificar os caminhos e configurações aplicados.

### Instalação manual

```bash
cp hooks/commit-msg /caminho/do/repositorio/.git/hooks/commit-msg
chmod +x /caminho/do/repositorio/.git/hooks/commit-msg
```

## Mensagens de commit

O modelo [`.gitmessage`](../.gitmessage) apresenta orientações e exemplos para criar mensagens consistentes.

Os tipos seguem a convenção Conventional Commits. As descrições devem ser escritas em português, e os escopos devem refletir a estrutura de cada projeto.
