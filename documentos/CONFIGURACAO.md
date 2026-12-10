# Configuração do projeto

## Arquivo de ambiente

Copie `.env.example` para `.env`:

```bash
cp .env.example .env
```

Não versionar o `.env`. O repositório já inclui o arquivo no `.gitignore`.

## Variáveis

| Variável | Obrigatória | Finalidade |
|---|---|---|
| `PORT` | Não | Porta da API; padrão `3000` |
| `NODE_ENV` | Sim em produção | Define ambiente e comportamento do seed |
| `DATABASE_URL` | Não | URL SQLite do Prisma |
| `GEM_ACCESS_JWT_SECRET` | Sim em produção | Assina e verifica JWT |
| `GEM_ACCESS_ADMIN_EMAIL` | Recomendado | Conta administrativa criada pelo seed |
| `GEM_ACCESS_ADMIN_PASSWORD` | Sim em produção | Senha inicial da conta administrativa |
| `GEM_ACCESS_ALLOWED_ORIGINS` | Recomendado | Origens CORS autorizadas |
| `GEM_ACCESS_OPENVPN_LAB_ENABLED` | Não | Habilita coletor OpenVPN em desenvolvimento |

## JWT

Em produção, `GEM_ACCESS_JWT_SECRET` deve ter pelo menos 32 bytes. Após alterar o segredo em ambiente que já possui tokens emitidos, os tokens antigos deixam de ser válidos.

Use um segredo gerado aleatoriamente:

```bash
openssl rand -base64 48
```

## Conta administrativa

O seed:

- cria ou atualiza a conta administrativa;
- usa perfil `Administrador`;
- exige senha com 10 a 128 caracteres;
- não imprime nem retorna o hash da senha.

Em desenvolvimento, `.env.example` contém uma senha demonstrativa. Essa credencial não deve ser usada em produção.

## CORS

`GEM_ACCESS_ALLOWED_ORIGINS` recebe uma lista separada por vírgulas.

Exemplo:

```text
GEM_ACCESS_ALLOWED_ORIGINS=http://localhost:8080,http://127.0.0.1:8080
```

Em desenvolvimento, origens locais de loopback também podem ser reconhecidas. Em produção, preferir uma lista explícita.

## Banco

O padrão é:

```text
DATABASE_URL=file:./data/gem-access.sqlite
```

O arquivo é criado pelo adaptador SQLite do Prisma. Não use o banco real em pastas versionadas ou temporários compartilhados.

## OpenVPN local

Configuração:

```text
GEM_ACCESS_OPENVPN_LAB_ENABLED=true
```

Essa opção:

- só deve ser usada em desenvolvimento;
- é bloqueada pelo servidor em produção;
- não é iniciada pelo Docker Compose;
- exige Vagrant e VM configurada em `lab/openvpn`.
