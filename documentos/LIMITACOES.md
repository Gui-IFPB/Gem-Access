# Limitações e decisões

## Dados

- Os dados de dashboard, conexões, usuários, servidores e alertas são majoritariamente demonstrativos.
- A integração OpenVPN separa sessões reais do laboratório dos registros fictícios.
- Coordenadas geográficas podem representar origem aproximada, não localização investigativa precisa.
- A exportação CSV contém somente registros demonstrativos.

## OpenVPN

- A integração lê o status de uma VM local gerenciada por Vagrant.
- Não controla OpenVPN de produção.
- Não substitui ferramentas como OpenVPN Access Server, WireGuard, Zabbix ou Grafana.
- Depende da VM estar ativa.
- Falhas de SSH ou snapshots inválidos não são persistidos como desconexões falsas.
- Não coleta logs institucionais.

## Banco

- SQLite é adequado para protótipo acadêmico e execução local.
- Não oferece todas as capacidades operacionais de um banco distribuído.
- Backups não são automatizados pelo projeto.
- A concorrência é limitada comparada a PostgreSQL ou outro SGBD.

## Docker

- O Compose serve para desenvolvimento local.
- As portas são ligadas a `127.0.0.1`.
- Não configura domínio, TLS ou certificado.
- Não configura proxy reverso.
- Não inicia o laboratório OpenVPN.
- Não substitui monitoramento, alta disponibilidade ou backups gerenciados.

## Autenticação

- JWT possui duração fixa de oito horas.
- Não há refresh token.
- Não há MFA.
- Não há recuperação de senha.
- O logout revoga o identificador no banco.
- Tokens ficam no `sessionStorage`; uma implantação pública deve revisar o modelo de armazenamento.

## API

- Cadastro público cria apenas perfil Usuário.
- Não há interface completa para alterar todos os perfis.
- A validação depende de regras específicas implementadas no middleware.
- A URL base do front-end é local e precisa ser adaptada para outro ambiente.

## Front-end

- É composto por HTML estático e JavaScript ESM.
- Não utiliza framework SPA.
- Não há armazenamento de cache offline.
- Não há gerenciamento completo de timeout de todas as requisições.
- Scripts e testes e2e de navegador podem ainda exigir ferramentas adicionais.
