# Arquitetura do GEM Access

## Visão geral

O projeto utiliza uma arquitetura full-stack com front-end estático, API Express e persistência SQLite por Prisma.

```text
Navegador
  ├─ HTML/CSS
  └─ JavaScript ESM
       └─ assets/js/api.js
            │
            ▼
Express API
  ├─ Rotas
  ├─ Controllers
  ├─ Middleware
  ├─ Autenticação JWT
  └─ Validação
       │
       ▼
Prisma Store
       │
       ▼
SQLite
```

## Front-end

Páginas HTML estáticas em:

- `index.html`
- `dashboard.html`
- `connections.html`
- `locations.html`
- `users.html`
- `alerts.html`
- `reports.html`

O JavaScript está organizado em `assets/js/`:

- `api.js`: chamadas HTTP, token, usuário e tratamento de `401`;
- `app.js`: inicialização das páginas e formulários;
- `renderers.js`: renderização dos dados;
- `reportExport.js`: geração do CSV;
- `utils.js`: utilidades da interface.

## API

`server/app.js` cria a aplicação Express e registra:

- segurança HTTP básica;
- CORS limitado por ambiente;
- JSON com limite de tamanho;
- health check;
- autenticação;
- recursos REST;
- documentação Swagger;
- tratamento centralizado de erros.

### Camadas

- `server/routes/`: declara rotas.
- `server/controllers/`: coordena requisição e resposta.
- `server/middleware/`: validação, `asyncHandler`, 404 e erros.
- `server/models/`: persistência por Prisma ou JSON.
- `server/security/`: derivação e verificação de senhas.
- `server/vpn/`: parser e coleta do laboratório OpenVPN.
- `server/errors/`: estrutura `HttpError`.

## Autenticação

O fluxo é:

1. cadastro ou login recebe credenciais;
2. senha é comparada por scrypt;
3. login cria um JWT HS256;
4. cliente envia `Authorization: Bearer`;
5. middleware verifica assinatura, claims e token revogado;
6. middleware consulta o usuário atual;
7. perfil é usado para autorizar operações administrativas.

O logout grava o `jti` na tabela `revoked_tokens` até o vencimento.

## Persistência

O modelo Prisma define:

- `User`;
- `Server`;
- `Connection`;
- `Alert`;
- `NetworkComponent`;
- `RevokedToken`;
- `VpnSession`.

Relacionamentos importantes:

- `Connection` pertence a um `Server`;
- `Connection` pode referenciar um `User`;
- exclusão de usuário mantém a conexão;
- exclusão de servidor com conexão é bloqueada.

## Adapters de persistência

### Prisma

Usado na aplicação principal. Traduz erros conhecidos como P2002, P2003 e P2025.

### JSON Store

Implementa a mesma interface para demonstração da etapa de front-end e testes. Não é o armazenamento principal da versão full-stack.

## Laboratório OpenVPN

Quando habilitado em desenvolvimento:

1. o coletor executa o status via SSH gerenciado pelo Vagrant;
2. o parser valida o snapshot;
3. sessões válidas são sincronizadas no SQLite;
4. sessões ausentes recebem hora de desconexão;
5. falhas não encerram sessões históricas.

O Docker Compose não inicia essa coleta.

## Segurança

- segredo JWT obrigatório em produção;
- senha mínima em cadastro e seed;
- hash scrypt;
- senha pública nunca retornada;
- CORS limitado;
- JSON limitado a 100 KB;
- cabeçalhos HTTP básicos;
- revogação persistida;
- rate limit em login e registro.
