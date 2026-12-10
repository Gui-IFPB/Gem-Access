# Backup e restauração

## Contexto

O GEM Access utiliza SQLite. Em execução local, o banco padrão é `data/gem-access.sqlite`. No Docker Compose, o banco fica no volume `gem-access-data`.

Arquivos SQLite não devem ser versionados. Um ambiente de demonstração pode ser recriado pelo seed, mas dados administrativos e registros reais devem ser preservados por backup.

## Backup local

Para maior segurança, pare a API antes de copiar o banco.

```bash
cp data/gem-access.sqlite backup/gem-access-<data>.sqlite
```

Em PowerShell:

```powershell
New-Item -ItemType Directory -Force backup
Copy-Item data\gem-access.sqlite "backup\gem-access-$((Get-Date -Format 'yyyy-MM-dd-HHmmss')).sqlite"
```

Não considerar o banco copiado válido sem testar sua abertura por Prisma ou por uma ferramenta SQLite.

## Backup no Docker

Com a API em execução, primeiro interrompa o serviço que escreve no banco:

```bash
docker compose stop api
```

O volume pode ser copiado por mecanismo adequado ao ambiente Docker ou por uma rotina que monte o volume com a mesma API e execute o backup do banco.

As instruções exatas dependem do sistema operacional e da configuração do Docker.

Não executar `docker compose down -v` sem autorização explícita, pois o comando pode remover o volume de dados.

## Restauração local

1. Pare a API.
2. Preserve o banco atual.
3. Substitua `data/gem-access.sqlite` pelo arquivo restaurado.
4. Execute as migrations pendentes:

   ```bash
   npm run db:migrate
   ```

5. Inicie a API e verifique `/health`.

## Restauração no Docker

1. Pare os containers.
2. Restaure o arquivo no volume correspondente.
3. Garanta que os arquivos tenham permissão compatível com o usuário `node`.
4. Execute o Compose novamente.
5. Confirme que migrations e aplicação iniciam sem erro.

## Dados demonstrativos

O seed pode reconstruir dados fictícios em desenvolvimento, mas não substitui o backup de dados personalizados.

Recriar um banco vazio em desenvolvimento pode ser útil para demonstração, desde que não exista risco de apagar dados reais ou configurados pela equipe.
