# Testes do GEM Access

## Objetivo

Este documento descreve a estratégia de validação da API, da persistência, da interface estática e das integrações opcionais. Os testes utilizam o executor nativo `node:test`, sem dependência adicional de framework.

## Como executar

Na raiz do projeto:

```bash
npm test
```

Durante o desenvolvimento, o comando pode ser executado após alterar JavaScript no front-end, no servidor, no banco ou no laboratório OpenVPN.

## Cobertura existente

| Arquivo | Responsabilidade |
|---|---|
| `tests/server.test.js` | Rotas REST, validação, autenticação, autorização, logout, erros HTTP e retorno padronizado |
| `tests/prisma-store.test.js` | Migrations, seed, relacionamentos, CRUD, integridade e tradução de erros Prisma |
| `tests/module-structure.test.mjs` | Módulos front-end, `fetch`, armazenamento da sessão e cabeçalho Bearer |
| `tests/accessibility-markup.test.mjs` | Navegação acessível, link de salto, tabelas, cabeçalhos e conteúdo da página de login |
| `tests/openvpn-lab.test.mjs` | Isolamento da rede da VM e proteção dos materiais privados |
| `tests/openvpn-status-parser.test.mjs` | Parser de status, clientes ativos, contadores e falhas de coleta |
| `tests/report-export.test.mjs` | CSV, BOM UTF-8, separador e neutralização de fórmulas |

## Cenários essenciais

### API REST

- Listar, criar, substituir, alterar e remover recursos.
- Enviar corpo inválido, JSON malformado e campos desconhecidos.
- Confirmar `201`, `204`, `400`, `404`, `409` e `500`.
- Conferir o formato `{ "error": { "code", "message" } }`.

### Cadastro e login

- Cadastro com dados válidos.
- Rejeição de senha curta.
- Rejeição de e-mail duplicado.
- Login válido.
- Login com credenciais incorretas.
- Ausência de `passwordHash` nas respostas públicas.

### JWT e controle de acesso

- Requisição sem token retorna `401`.
- Token inválido retorna `401`.
- Logout revoga o token.
- Usuário comum não pode criar, substituir, alterar ou excluir registros.
- Administrador pode executar operações administrativas.
- A alteração do perfil no banco é refletida pelas novas verificações de autorização.

### Persistência

- Migration aplicada em banco temporário.
- Seed somente importa fixtures em desenvolvimento.
- Seed de produção cria apenas a configuração administrativa necessária.
- E-mail único e relacionamento entre conexão, usuário e servidor.
- Exclusão de servidor relacionada a conexão retorna conflito.
- Erros P2002 e P2003 são traduzidos para erros HTTP.

### OpenVPN

- Status vazio representa o laboratório sem clientes.
- Snapshot incompleto não é persistido.
- Snapshot válido sincroniza sessões e contadores.
- Falha SSH marca o laboratório como indisponível.
- Material privado não é enviado à API nem versionado.

### Front-end

- Requisições autenticadas enviam Bearer.
- Login e cadastro armazenam token e usuário.
- Resposta `401` limpa a sessão.
- Erros de rede apresentam mensagem ao usuário.
- A interface administrativa oculta ações não permitidas.
- Tabelas e navegação possuem marcações acessíveis.

### Exportação

- CSV inclui cabeçalho amigável para planilhas.
- O arquivo possui BOM UTF-8.
- Aspas e caracteres especiais são escapados.
- Conteúdo iniciado por `=` ou outras fórmulas é neutralizado.

## Cenários a ampliar

Os testes atuais não substituem uma validação manual ou e2e do navegador. Sugere-se ampliar a qualidade da entrega com:

- Cadastro realizado pela interface.
- Login realizado pela interface.
- Redirecionamento para login sem token.
- Logout pela interface.
- Mensagens visíveis para `401`, `403` e API indisponível.
- Timeout de carregamento da API.
- Navegação responsiva em celular e desktop.
- Execução de CRUD por perfil Administrador.
- Bloqueio de CRUD por perfil Usuário.
- Atualização automática do estado da sessão.

Se Playwright ou outra ferramenta e2e for instalada, os cenários podem ser organizados em `tests/e2e/`.

## Evidência de execução

A execução final deve ser registrada nesta seção após `npm test`:

```text
Data da execução:
Ambiente:
Comando:
Resultado:
Quantidade de testes:
Falhas:
Observações:
```

Não atribuir resultado aprovado sem antes executar o comando e anexar a saída real.
