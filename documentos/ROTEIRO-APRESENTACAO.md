# Roteiro de apresentação

## Preparação

Antes da apresentação:

1. Confirmar que as dependências estão instaladas.
2. Confirmar que migrations e seed foram aplicados.
3. Confirmar que a API responde em `/health`.
4. Confirmar que o Swagger está disponível em `/docs/`.
5. Abrir o front-end em servidor HTTP.
6. Preparar uma conta Administrador exclusiva para demonstração.
7. Preparar uma conta Usuário com senha conhecida pela equipe.
8. Executar `npm test`.
9. Avisar que os dados principais são demonstrativos.

Não mostrar o conteúdo real do `.env`, segredo JWT ou senha administrativa.

## Roteiro recomendado

### 1. Visão geral

Apresentar:

- objetivo do painel;
- público-alvo;
- arquitetura front-end, Express, Prisma e SQLite;
- separação entre dados demonstrativos e laboratório OpenVPN.

### 2. Inicialização

Executar:

```bash
npm run dev
npm test
```

Mostrar `http://localhost:3000/health` e `http://localhost:3000/docs/`.

### 3. Cadastro e login

Demonstrar:

1. cadastro de uma conta comum;
2. login válido;
3. armazenamento da sessão no navegador;
4. redirecionamento ao dashboard;
5. acesso sem token redirecionado ao login.

### 4. Controle de acesso

Com perfil Usuário:

- consultar o dashboard;
- tentar criar ou alterar um registro;
- demonstrar `403 FORBIDDEN`.

Com perfil Administrador:

- criar uma conexão ou alerta;
- alterar o registro;
- excluir o registro;
- demonstrar `204 No Content`.

### 5. Persistência

Mostrar:

- entidades no Prisma;
- migrations;
- relacionamento entre usuários, servidores e conexões;
- banco SQLite;
- ausência de `passwordHash` nas respostas públicas.

### 6. API e erros

No Swagger, demonstrar:

- endpoint protegido;
- Bearer JWT;
- resposta de sucesso;
- erro de validação;
- erro de autenticação;
- erro de permissão;
- formato padronizado.

### 7. Testes

Apresentar os arquivos em `tests/` e explicar:

- testes da API;
- testes de autenticação;
- testes de banco;
- testes OpenVPN;
- testes de acessibilidade;
- testes de relatório.

Não mencionar quantidade de testes sem uma saída real de `npm test`.

### 8. Integração OpenVPN

Somente se o laboratório estiver ativo:

- iniciar a VM;
- habilitar `GEM_ACCESS_OPENVPN_LAB_ENABLED=true`;
- mostrar estado ativo ou sem clientes;
- distinguir dados reais do laboratório dos dados demonstrativos;
- explicar que falhas não devem apagar o histórico.

### 9. Encerramento

Demonstrar:

- logout;
- token revogado;
- redirecionamento ao login;
- Docker opcional;
- backups e limitações.

## Argumentos para perguntas

- Por que SQLite: persistência acadêmica simples e integrada ao Prisma.
- Por que JWT: autenticação stateless no cabeçalho Bearer.
- Por que scrypt: derivação segura das senhas.
- Por que perfil no token e no banco: privilégios são revalidados contra a conta durante a autenticação.
- Por que dados demonstrativos: evita confundir registros fictícios com infraestrutura real.
