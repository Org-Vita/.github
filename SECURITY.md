# Política de Segurança da VITA

## Versões Suportadas

Cada projeto da VITA mantém seu próprio ciclo de versões e define quais versões recebem atualizações de segurança. Consulte a documentação do repositório correspondente para obter essa informação.

---

## Reportando Vulnerabilidades

**Não abra uma issue pública para relatar vulnerabilidades de segurança.**

Utilize os [GitHub Security Advisories](https://github.com/Org-Vita/.github/security/advisories/new) ou o canal privado indicado no repositório do projeto afetado.

### O que incluir no relatório

- Descrição da vulnerabilidade e de seu impacto potencial;
- Passos para reproduzir o problema, quando possível;
- Versões ou commits potencialmente afetados;
- Sugestões de mitigação ou correção, se houver;
- Informações de contato para acompanhamento.

Evite incluir dados pessoais, credenciais, tokens ou informações confidenciais no relatório.

### Tratamento dos relatos

A equipe responsável pelo projeto analisará o relato, confirmará seu recebimento quando possível, investigará o problema e coordenará a correção e a divulgação responsável.

Os prazos de resposta e correção podem variar conforme a gravidade, a complexidade e a disponibilidade da equipe responsável.

---

## Divulgação Responsável

A VITA adota, sempre que possível, o processo de divulgação coordenada:

1. A vulnerabilidade é comunicada por um canal privado;
2. O recebimento é confirmado;
3. O problema é investigado e validado;
4. A equipe responsável prepara e testa uma correção;
5. A correção e as informações públicas são divulgadas de forma coordenada;
6. O crédito a quem reportou pode ser incluído, caso a pessoa autorize.

Solicitamos que detalhes técnicos que permitam explorar a vulnerabilidade não sejam divulgados publicamente antes da disponibilização de uma correção ou de uma orientação de mitigação.

---

## Boas Práticas para Contribuidores

### Segredos e credenciais

- Nunca inclua senhas, tokens, chaves privadas ou credenciais no controle de versão;
- Utilize variáveis de ambiente e arquivos locais ignorados pelo Git;
- Mantenha arquivos de exemplo sem valores reais;
- Revogue e substitua imediatamente credenciais que tenham sido expostas.

### Dependências

- Mantenha dependências atualizadas;
- Revise alertas de segurança e relatórios de auditoria;
- Prefira dependências mantidas e compatíveis com as necessidades do projeto.

### Desenvolvimento

- Valide entradas recebidas de usuários e sistemas externos;
- Aplique o princípio do menor privilégio;
- Verifique permissões antes de permitir acesso ou alterações em recursos;
- Evite registrar dados pessoais, credenciais ou informações confidenciais em logs;
- Utilize criptografia e controles de acesso adequados à natureza dos dados tratados.

---

## Reconhecimento

Agradecemos às pessoas que reportam vulnerabilidades de forma responsável. O reconhecimento público será realizado somente com autorização da pessoa responsável pelo relato.

---

## Contato

Para vulnerabilidades, utilize os [GitHub Security Advisories](https://github.com/Org-Vita/.github/security/advisories/new) ou consulte as instruções de segurança do repositório afetado.

---

## Referências

- [Lei Geral de Proteção de Dados Pessoais (LGPD)](https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709.htm)
- [GitHub - Sobre a divulgação coordenada de vulnerabilidades](https://docs.github.com/en/code-security/security-advisories)
