# GEM Access

> Protótipo web para visualizar conexões VPN, usuários, tráfego, alertas e estado da infraestrutura. O objetivo é reunir essas informações em telas simples para apoiar o acompanhamento demonstrativo de uma rede.

## Ideia, Objetivo Principal & Público-Alvo

- **Ideia & Objetivo:** criar um painel web que reúna informações de sessões VPN, usuários, tráfego, servidores e alertas.
- **Público-Alvo:** administradores de redes e equipes de suporte que acompanham conexões VPN.
- **Problema:** informações de sessões, tráfego e estado da rede podem estar distribuídas entre comandos de terminal, registros de serviço e ferramentas distintas, dificultando uma visão resumida.
- **Solução & Valor:** o GEM Access organiza esses indicadores em dashboard, tabelas, alertas, mapa e relatórios. Os dados existentes continuam demonstrativos; um laboratório OpenVPN local opcional também fornece sessões e contadores reais de teste.

## Benchmarking (Análise Comparativa)

Análise qualitativa de referências; não representa testes comparativos nem uma avaliação completa dos produtos.

| Ferramenta | Pontos Fortes | Limitações | Diferencial da Solução |
| ---------- | ------------- | ---------- | ---------------------- |
| Grafana | Dashboards flexíveis e visualização de métricas | Depende da configuração de fontes de dados e painéis | Protótipo com telas pré-organizadas para informações de conexões VPN |
| Zabbix | Monitoramento de infraestrutura, métricas e alertas | Requer configuração dos itens monitorados e da infraestrutura | Interface acadêmica simplificada para demonstrar conexões, usuários e alertas |
| Webmin | Administração de servidores por interface web | É uma ferramenta geral de administração, não focada em relatórios de sessões VPN | Recorte visual centrado em sessões, tráfego e estado da VPN |
| OpenVPN Access Server | Administração de uma infraestrutura OpenVPN | Voltado ao gerenciamento do serviço OpenVPN | O protótipo apresenta uma visão demonstrativa que também inclui registros WireGuard |

O GEM Access não substitui essas ferramentas nem administra servidores VPN. A integração atual lê somente o status de uma VM local de laboratório.

## Equipe

- **Guilherme Manoel da Silva** - Matrícula: 20232380026 | GitHub: Gui-IFPB
- **Everton Lopes** - Matrícula: 20242380007 a informar | GitHub: Everton-IFPB 
- **Mihael Reinaldo** - Matrícula: 20232380012 a informar | GitHub:Mihael-IFPB

## Documentação & Recursos

- **Pitch / Apresentação:** link dos slides a informar.
- **Protótipos / Design:** [design](assets/design.png) | [preview atual](assets/preview.png) (imagem a revisar para a proporção 16:9) | Figma: link a informar.
- **Workflow / Kanban:** GitHub Projects: link a informar.
- **Documentação do Projeto:** código do [servidor](server/) e [testes](tests/); esta documentação está no README.
- **Repositório:** [Gui-IFPB/Gem-Access](https://github.com/Gui-IFPB/Gem-Access).

### Execução local

1. Instale as dependências, aplique a migration e carregue os dados demonstrativos:

   ```bash
   cp .env.example .env
   npm install
   npm run db:setup
   npm run dev
   ```

2. Abra [index.html](index.html) com a extensão Live Server do VS Code ou outro servidor HTTP em `localhost`/`127.0.0.1`.
3. A API fica disponível em `http://localhost:3000`. Verifique `/health`; os recursos de dados exigem autenticação pelo login.
4. Execute os testes com:

   ```bash
   npm test
   ```

No ambiente local de desenvolvimento, o seed usa `admin@gemaccess.local` / `gemaccess123` por padrão. Essa conta e senha são exclusivas para demonstração; nunca as use em uma implantação.

Para demonstrar somente a etapa 1.1, pare o Express e execute `npm run frontend:json-server`. Os dois servidores não podem ocupar a mesma porta ao mesmo tempo.

### Laboratório local de VPN

O laboratório acadêmico gratuito de OpenVPN em VM está descrito em [lab/openvpn/README.md](lab/openvpn/README.md). Ele usa rede host-only e certificados exclusivos para demonstração; não use-os fora da VM.

Para exibir as sessões do laboratório no dashboard e em Conexões:

1. Inicie a VM com `vagrant up` em `lab/openvpn` e conecte o cliente.
2. Aplique migrations com `npm run db:migrate`.
3. Configure `GEM_ACCESS_OPENVPN_LAB_ENABLED=true` no `.env` e reinicie a API em desenvolvimento.

O coletor consulta o status versionado do OpenVPN a cada cinco segundos usando o SSH gerenciado pelo Vagrant. O endpoint autenticado `/vpn-lab/status` alimenta as telas e preserva o histórico de sessões e contadores no SQLite. Essa integração é específica ao laboratório local, não é uma configuração de produção, não coleta dados enquanto a VM está desligada e não é habilitada pelo Docker Compose.

### Execução local com Docker

Este Compose é para desenvolvimento local; as portas ficam limitadas a `127.0.0.1`. Ele não configura TLS, proxy reverso, domínio, monitoramento ou backup automatizado e não deve ser tratado como implantação de produção.

1. Gere segredos locais exclusivos e exporte as variáveis. Guarde a senha administrativa em um gerenciador de senhas:

   ```bash
   export GEM_ACCESS_JWT_SECRET="$(openssl rand -base64 48)"
   export GEM_ACCESS_ADMIN_EMAIL="admin@localhost"
   export GEM_ACCESS_ADMIN_PASSWORD="$(openssl rand -base64 24)"
   printf 'Guarde esta senha administrativa: %s\n' "$GEM_ACCESS_ADMIN_PASSWORD"
   docker compose up --build
   ```

2. Acesse a interface em `http://localhost:8080`.
3. A API ficará disponível em `http://localhost:3000`.
4. A documentação Swagger/OpenAPI ficará disponível em `http://localhost:3000/docs/`.

O Compose cria um volume persistente para o banco SQLite. Em modo de produção, o seed cria somente a conta administrativa e não importa os registros demonstrativos. Guarde os segredos: a senha é necessária para entrar e o segredo JWT deve permanecer estável para manter válidos os tokens existentes. O volume Docker não substitui backups; para dados que precisem ser preservados, configure e teste uma rotina de cópia/restauração antes de qualquer implantação.

O Compose não coleta sessões do laboratório OpenVPN: o coletor usa o Vagrant instalado no computador hospedeiro e não é iniciado pelo container. Para visualizar sessões reais do laboratório, siga o fluxo de desenvolvimento local acima, inicie a VM e execute a API no hospedeiro com `GEM_ACCESS_OPENVPN_LAB_ENABLED=true`; use o Live Server para abrir a interface. O banco SQLite local da API do hospedeiro é separado do volume criado pelo Compose.

### Organização do Back-end Express

- `server/routes/`: define as rotas REST dos recursos.
- `server/controllers/`: coordena requisições, operações do modelo e respostas HTTP.
- `server/models/`: `prismaStore.js` implementa persistência relacional com Prisma; `jsonStore.js` permanece como adapter simples para testes e compatibilidade.
- `server/middleware/validateResource.js`: verifica campos obrigatórios, formatos, valores permitidos e campos desconhecidos.
- `server/middleware/errorHandler.js`: transforma erros de validação, JSON inválido, recurso ou rota inexistente e falhas internas em respostas JSON padronizadas.

### Banco de dados e persistência

O servidor usa SQLite por meio do Prisma ORM. O schema fica em `prisma/schema.prisma`, o client é gerado pelo Prisma e a conexão padrão cria `data/gem-access.sqlite`. O arquivo do banco é local e não deve ser versionado.

O schema define `User`, `Server`, `Connection`, `Alert` e `NetworkComponent` (tabela `network`). Um usuário pode ter várias conexões; cada conexão pertence a um servidor e pode estar associada a um usuário. A associação do usuário é opcional para manter registros demonstrativos que ainda não correspondam a uma conta cadastrada, enquanto o nome original continua preservado na conexão. A exclusão de um usuário mantém as conexões e remove somente a associação; servidores com conexões não podem ser excluídos. E-mail de usuário é único. A localização de origem da conexão é armazenada em colunas próprias e convertida para o objeto `sourceLocation` na API.

As migrations SQL versionadas ficam em `prisma/migrations/`. `npm run db:setup` gera o Prisma Client, aplica as migrations e carrega os dados iniciais; em desenvolvimento, importa `data/db.json` uma única vez para iniciar a demonstração, e a carga é ignorada se o banco já contiver registros. `npm run db:generate` regenera apenas o client e `npm run db:migrate` aplica apenas migrations pendentes. Para evoluir o schema durante o desenvolvimento, altere `prisma/schema.prisma` e gere uma migration com `npx prisma migrate dev --name descricao-da-alteracao`. Em produção, o seed não importa fixtures nem cria registros de VPN demonstrativos.

O `prismaStore` integra o client às operações CRUD já expostas pela API. `P2002` (valor único duplicado) vira `409 DUPLICATE_RECORD`; `P2003` (integridade referencial) vira `409 RELATION_CONFLICT`; registro ausente vira `404 NOT_FOUND`. Outros erros do banco são encapsulados como `500 PERSISTENCE_ERROR`, sem expor detalhes internos. A validação de entrada e o middleware central continuam responsáveis pelos erros HTTP padronizados.

Os recursos das entidades são protegidos por login. Contas comuns podem consultar dados, enquanto contas Administrador podem criar, alterar e excluir registros. Senhas usam scrypt e o login retorna um JWT; o logout registra o identificador revogado no banco até o vencimento do token.

Em desenvolvimento, se `GEM_ACCESS_JWT_SECRET` não estiver definido, o servidor gera uma chave aleatória para o processo; os tokens deixam de valer após reiniciar. Em produção, configure `GEM_ACCESS_JWT_SECRET` com pelo menos 32 bytes e defina `GEM_ACCESS_ADMIN_EMAIL` / `GEM_ACCESS_ADMIN_PASSWORD` antes da carga do seed. O seed de produção não carrega dados de demonstração e exige senha administrativa definida. O logout persiste os identificadores revogados na tabela `revoked_tokens`; os registros vencidos são removidos automaticamente.

## Páginas / Telas da Aplicação

As páginas estáticas estão no repositório. O frontend atualmente aponta para a API local `http://localhost:3000`; hospedar somente as páginas no GitHub Pages não disponibiliza a API nem permite autenticação para outros usuários. Para acesso remoto, é necessário implantar uma API autorizada, configurar a origem permitida, HTTPS e uma URL de API apropriada.

- 🏠 **Índice / Login:** [index.html](index.html)
- 📊 **Dashboard:** [dashboard.html](dashboard.html)
- 🔑 **Autenticação:** [index.html](index.html) (login validado pela API)
- 🔌 **Conexões:** [connections.html](connections.html)
- 🌐 **Localização:** [locations.html](locations.html)
- 🚨 **Alertas:** [alerts.html](alerts.html)
- 📋 **Relatórios:** [reports.html](reports.html)
- 👥 **Usuários:** [users.html](users.html)

## Funcionalidades Planejadas (Features)

- [x] Dashboard com contadores de conexões, usuários, tráfego e alertas usando dados fictícios.
- [x] Layout responsivo para dashboard, conexões, localização, usuários, alertas e relatórios.
- [x] Busca por usuário/IP e filtro por status na tela de conexões.
- [x] Consumo de API simulada com `fetch` e JSON Server para a etapa 1.1.
- [x] API REST Express para os recursos do protótipo, com operações CRUD, validação e tratamento centralizado de erros.
- [x] Persistência relacional SQLite com Prisma, migrations, relacionamentos, seed de demonstração em desenvolvimento e tratamento de erros de integridade.
- [x] Login validado pela API, token de sessão no cliente e proteção das rotas de dados.
- [x] Coleta opcional de sessões e contadores do laboratório OpenVPN local, persistência de histórico e exibição separada dos dados demonstrativos.
- [x] Exportação CSV dos registros de conexões demonstrativos, com neutralização de fórmulas de planilhas.
- [ ] Integração autorizada com infraestrutura VPN de produção e notificações automáticas.

## Estratégia para Obtenção de Dados Reais (Hipóteses Técnicas)

O coletor OpenVPN implementado é uma integração funcional com a VM local de laboratório, não com uma infraestrutura institucional ou de produção.

- **Fontes de Dados & Coleta:**
  - OpenVPN: avaliar registros do serviço, por exemplo com `journalctl -u openvpn-server@server`, para identificar conexões, desconexões, horários e usuários. A unidade e o formato variam conforme a instalação.
  - WireGuard: consultar contadores e handshakes recentes com `wg show all transfer` e `wg show all latest-handshakes`; consultas periódicas seriam necessárias para construir histórico.
  - Infraestrutura: considerar API do Zabbix ou métricas via SNMP para estado de servidores, gateways e alertas.
  - Toda coleta dependeria de autorização, escopo de leitura mínimo e cuidados com IPs, identificadores e retenção de logs.
- **Armazenamento & API:** o serviço Express persiste dados demonstrativos e sessões do laboratório OpenVPN em SQLite por Prisma. Conectar fontes externas requer autorização, credenciais e configuração específicas; os demais registros continuam demonstrativos.
