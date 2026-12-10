# Segurança

## Controles implementados

### Senhas

- Cadastro exige senha de 10 a 128 caracteres.
- Senhas são derivadas por scrypt.
- Cada hash usa um salt aleatório.
- Hashs não são incluídos nas respostas públicas.
- Login usa comparação em tempo constante.

### JWT

- Tokens são assinados com HS256.
- Tokens duram oito horas.
- Claims incluem sujeito, papel, email e identificador único.
- Autenticação verifica assinatura, expiração e `jti`.
- Logout revoga o token no armazenamento.
- Usuário revogado ou excluído não consegue continuar autenticado.

### Autorização

- Recursos são autenticados por padrão.
- Operações de criação, substituição, alteração parcial e exclusão exigem perfil Administrador.
- O endpoint `/vpn-lab/status` exige Administrador.
- Interface esconde ações administrativas, mas o servidor valida novamente.

### Rede e HTTP

- `x-powered-by` é desativado.
- `X-Content-Type-Options: nosniff`.
- `X-Frame-Options: DENY`.
- `Referrer-Policy: strict-origin-when-cross-origin`.
- CORS considera origens configuradas.
- JSON limitado a 100 KB.
- Login e registro possuem rate limit.

### Persistência

- Arquivos SQLite e `.env` estão no `.gitignore`.
- Erros internos não retornam detalhes do Prisma ao cliente.
- Seed não importa credenciais reais em produção.
- Certificados privados do laboratório ficam fora do repositório.

## Restrições conhecidas

- O token fica no `sessionStorage` do navegador. Scripts maliciosos por XSS podem tentar lê-lo.
- Não há refresh token.
- Não há recuperação de senha.
- Não há MFA.
- Não há TLS configurado pelo projeto local.
- Docker Compose não representa instalação de produção.
- Não há auditoria completa de todas as ações administrativas.
- Não há política automática de backup.

## Recomendações acadêmicas

1. Não publicar o segredo JWT.
2. Não usar a senha demonstrativa fora do ambiente local.
3. Alterar dados administrativos antes de qualquer teste remoto.
4. Configurar HTTPS e proxy reverso antes de implantar.
5. Preferir cookies `HttpOnly`, `Secure` e `SameSite` em uma versão pública.
6. Adicionar logs de auditoria para criação, alteração e exclusão.
7. Testar restauração do volume SQLite.
8. Restringir os endereços reais que podem usar CORS.
