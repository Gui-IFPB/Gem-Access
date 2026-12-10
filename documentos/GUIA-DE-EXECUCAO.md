# Guia de execução

## Pré-requisitos

- Node.js 22 recomendado.
- npm.
- Prisma CLI disponível pelas dependências do projeto.
- Docker Engine e Docker Compose, somente para execução em containers.
- Vagrant e VirtualBox ou compatível, somente para o laboratório OpenVPN.

## Configuração local

1. Instale as dependências:

   ```bash
   npm install
   ```

2. Copie o arquivo de ambiente:

   ```bash
   cp .env.example .env
   ```

3. Configure um segredo JWT válido:

   ```text
   GEM_ACCESS_JWT_SECRET=<segredo com pelo menos 32 bytes>
   ```

4. Configure a conta administrativa:

   ```text
   GEM_ACCESS_ADMIN_EMAIL=admin@example.local
   GEM_ACCESS_ADMIN_PASSWORD=<senha exclusiva de demonstração>
   ```

5. Gere o cliente, aplique migrations e execute o seed:

   ```bash
   npm run db:setup
   ```

6. Inicie a API:

   ```bash
   npm run dev
   ```

7. Abra o front-end por Live Server ou por outro servidor HTTP local:

   ```text
   http://localhost:5500/index.html
   ```

No desenvolvimento, a API aceita origens locais para CORS conforme [`.env.example`](../.env.example).

## URLs locais

| Serviço | Endereço |
|---|---|
| API | `http://localhost:3000` |
| Health check | `http://localhost:3000/health` |
| Swagger | `http://localhost:3000/docs/` |
| Front-end | Servido pelo Live Server ou pelo container frontend |

## Execução com Docker

Gere os valores necessários e execute:

```bash
export GEM_ACCESS_JWT_SECRET="$(openssl rand -base64 48)"
export GEM_ACCESS_ADMIN_EMAIL="admin@localhost"
export GEM_ACCESS_ADMIN_PASSWORD="$(openssl rand -base64 24)"

docker compose up --build
```

O front-end fica disponível em `http://localhost:8080` e a API em `http://localhost:3000`.

O Compose exige estas variáveis:

- `GEM_ACCESS_JWT_SECRET`
- `GEM_ACCESS_ADMIN_EMAIL`
- `GEM_ACCESS_ADMIN_PASSWORD`

## Banco de dados

Gerar o Prisma Client:

```bash
npm run db:generate
```

Aplicar migrations:

```bash
npm run db:migrate
```

Executar seed:

```bash
npm run db:seed
```

O banco padrão fica em `data/gem-access.sqlite`. Esse arquivo não deve ser versionado.

## Testes

```bash
npm test
```

Consulte [TESTES.md](TESTES.md) para os cenários cobertos.

## Laboratório OpenVPN

A integração é opcional e não deve ser habilitada em produção.

```bash
GEM_ACCESS_OPENVPN_LAB_ENABLED=true npm run dev
```

Na pasta `lab/openvpn`:

```bash
vagrant up
vagrant ssh openvpn-lab
```

A coleta usa o comando SSH do Vagrant. Certificados e perfis privados não devem ser enviados à API ou adicionados ao repositório.

## Encerramento

- Pressione `Ctrl+C` para encerrar a API local.
- Execute `docker compose down` para encerrar os containers sem remover o volume.
- Use `docker compose down -v` somente quando quiser remover o volume explicitamente e tiver autorização para apagar os dados.
