# Documentação da API

## Visão geral

A API REST do GEM Access é implementada em Express.js e expõe autenticação, recursos monitorados e estado opcional do laboratório OpenVPN.

- Servidor local: `http://localhost:3000`
- Health check: `GET /health`
- Swagger: `http://localhost:3000/docs/`
- Especificação: `docs/openapi.json`

## Autenticação

Os endpoints protegidos recebem JWT no cabeçalho:

```http
Authorization: Bearer <token>
```

O token é emitido em `POST /auth/register` e `POST /auth/login`, tem duração de oito horas e possui identificador revogável.

## Endpoints principais

| Método | Endpoint | Acesso | Descrição |
|---|---|---|---|
| `GET` | `/health` | Público | Indica que o processo HTTP está ativo |
| `POST` | `/auth/register` | Público | Cria conta com perfil Usuário |
| `POST` | `/auth/login` | Público | Valida credenciais e retorna JWT |
| `POST` | `/auth/logout` | Autenticado | Revoga o token atual |
| `GET` | `/connections` | Autenticado | Lista conexões |
| `POST` | `/connections` | Administrador | Cria conexão |
| `PUT` | `/connections/:id` | Administrador | Substitui conexão |
| `PATCH` | `/connections/:id` | Administrador | Atualiza parcialmente |
| `DELETE` | `/connections/:id` | Administrador | Remove conexão |
| `GET` | `/servers` | Autenticado | Lista servidores |
| `POST` | `/servers` | Administrador | Cria servidor |
| `PUT` | `/servers/:id` | Administrador | Substitui servidor |
| `PATCH` | `/servers/:id` | Administrador | Atualiza servidor |
| `DELETE` | `/servers/:id` | Administrador | Remove servidor |
| `GET` | `/users` | Autenticado | Lista usuários públicos |
| `POST` | `/users` | Administrador | Cria usuário de demonstração |
| `PUT` | `/users/:id` | Administrador | Substitui usuário |
| `PATCH` | `/users/:id` | Administrador | Atualiza usuário |
| `DELETE` | `/users/:id` | Administrador | Remove usuário |
| `GET` | `/alerts` | Autenticado | Lista alertas |
| `POST/PATCH/PUT/DELETE /alerts/:id` | Administrador | Gerencia alertas |
| `GET` | `/network` | Autenticado | Lista componentes de rede |
| `POST/PATCH/PUT/DELETE /network/:id` | Administrador | Gerencia componentes |
| `GET` | `/vpn-lab/status` | Administrador | Consulta estado e histórico do laboratório |

## Controle por perfil

- Perfil `Usuário`: consulta recursos protegidos.
- Perfil `Administrador`: consulta e realiza operações de escrita.
- O painel esconde controles administrativos no navegador, mas o servidor continua impondo a autorização real.

## Formato de sucesso

Operações `GET`, `POST`, `PUT` e `PATCH` retornam JSON:

```json
{
  "id": 1,
  "name": "Servidor principal",
  "status": "online"
}
```

`DELETE` bem-sucedido retorna `204 No Content` sem corpo.

## Formato de erro

Todas as mensagens de erro são padronizadas:

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Dados inválidos.",
    "details": []
  }
}
```

### Códigos comuns

| Status | Código | Significado |
|---|---|---|
| `400` | `VALIDATION_ERROR` | Dados não passaram na validação |
| `400` | `INVALID_JSON` | Corpo continha JSON malformado |
| `401` | `UNAUTHORIZED` | Token ausente, inválido, expirado ou revogado |
| `403` | `FORBIDDEN` | Perfil sem permissão |
| `404` | `NOT_FOUND` | Registro ou rota inexistente |
| `409` | `DUPLICATE_RECORD` | Valor único já utilizado |
| `409` | `RELATION_CONFLICT` | Operação viola relacionamento |
| `413` | `PAYLOAD_TOO_LARGE` | Corpo acima do limite |
| `500` | `PERSISTENCE_ERROR` | Falha no armazenamento |
| `500` | `INTERNAL_ERROR` | Falha interna não prevista |

## Recursos

### Conexões

Campos principais: `user`, `vpnIp`, `sourceIp`, `serverId`, `sourceLocation`, `protocol`, `duration`, `status` e `traffic`.

Protocolo permitido:

- `OpenVPN`
- `WireGuard`

Status permitido:

- `active`
- `alert`
- `offline`

### Servidores

Campos principais: `name`, `city`, `country`, `latitude`, `longitude` e `status`.

Status permitido:

- `online`
- `warning`
- `offline`

### Usuários

Resposta pública não inclui `passwordHash`. Os campos públicos incluem `id`, `name`, `email`, `role` e `lastConnection`.

### Alertas

Campos principais: `severity`, `title`, `description`, `time` e `status`.

### Rede

Campos principais: `name` e `status`.

## OpenAPI

A interface Swagger é servida em `/docs/` e utiliza `docs/openapi.json`.

Antes da apresentação, conferir:

- Todos os endpoints existentes aparecem na especificação.
- `bearerAuth` está configurado.
- Respostas `401`, `403`, `404`, `409` e `500` estão documentadas.
- Exemplos usam dados fictícios.
- Não há senhas reais ou tokens válidos nos exemplos.
