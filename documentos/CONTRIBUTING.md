# Guia de contribuição

## Organização

Antes de alterar o projeto, ler:

- `AGENTS.md`;
- `README.md`;
- `PRD.md`;
- `specs/historias-de-usuario.md`.

## Convenções

- JavaScript ESM com imports explícitos.
- Respostas de erro no formato `{ "error": { "code", "message" } }`.
- Operações assíncronas nas rotas usam `asyncHandler`.
- Entradas são validadas antes da persistência.
- Senhas são armazenadas como hashes.
- Não registrar nem retornar hashes.
- Não commitar `.env`, bancos SQLite ou `node_modules`.

## Fluxo sugerido

1. Identificar o requisito ou bug.
2. Ler os arquivos relacionados.
3. Implementar uma mudança pequena e completa.
4. Executar o menor teste relacionado.
5. Executar `npm test`.
6. Atualizar documentação diretamente relacionada.

## Alterações no back-end

Para novas rotas:

- criar ou atualizar rota;
- criar ou atualizar controller;
- validar entrada;
- usar persistência por store;
- mapear erros;
- adicionar teste;
- atualizar `docs/openapi.json`.

Para alterações no schema Prisma:

```bash
npx prisma migrate dev --name descricao-da-alteracao
npm run db:generate
npm test
```

Em produção, aplicar migrations com:

```bash
npm run db:migrate
```

## Alterações no front-end

- preservar JavaScript ESM;
- preservar tratamento de rede;
- limpar o token em sessão inválida;
- proteger ações administrativas no navegador e no servidor;
- executar testes de acessibilidade existentes;
- atualizar documentação se o fluxo mudar.

## Evidência

Cada entrega técnica deve informar:

- arquivos alterados;
- testes executados;
- resultado real;
- limites conhecidos;
- documentação atualizada.
