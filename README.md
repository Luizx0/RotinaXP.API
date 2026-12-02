# RotinaXP

RotinaXP é uma aplicação para organização da rotina de estudos com backend em .NET (API) e cliente CLI.

Principais arquivos adicionados:

- `src/Infrastructure/RotinaXP.API.Infrastructure/Clients/IbgeClient.cs`
- `src/Infrastructure/RotinaXP.API.Infrastructure/Services/IbgeService.cs`
- `src/Core/RotinaXP.API.Application/Interfaces/Services/IIbgeService.cs`
- `src/Core/RotinaXP.API.Application/DTOs/IbgeDTOs.cs`
- `src/WebApi/Controllers/Admin/IbgeController.cs`
- `tests/Integration/IbgeIntegrationTests.cs`
- `API.DOCUMENTATION.md` (atualizado)
- `QUICKSTART.md` (adicionado)

Como testar localmente:

1. Criar branch:

```powershell
git checkout -b entrega-intermediaria
```

2. Rodar migrations e iniciar a API (veja `QUICKSTART.md`):

```powershell
dotnet ef database update --project src/Infrastructure/RotinaXP.API.Infrastructure/RotinaXP.API.Infrastructure.csproj --startup-project src/WebApi/RotinaXP.API.csproj
dotnet run --project src/WebApi/RotinaXP.API.csproj
```

3. Criar usuário e usar token JWT com claim `role=Admin` para consultar endpoints:

- `GET /admin/ibge/estados`
- `GET /admin/ibge/indicadores?indicadorId=<id>&ano=2021&uf=SP`

Observações:

- Para desenvolvimento/integração de teste, o header `X-User-Role: Admin` é aceito pela policy `RequireAdmin`.

## Como rodar com Docker

Na raiz deste projeto, crie o arquivo de ambiente a partir do exemplo:

```bash
cp .env.example .env
```

Edite `.env` e substitua os valores de exemplo por valores seguros, mantendo a mesma senha em `ROTINAXP_DB_PASSWORD` e `POSTGRES_PASSWORD`. Em seguida, construa e inicie os serviços:

```bash
docker compose up -d --build
```

Para verificar se a API está saudável:

```bash
curl http://localhost:5252/health
```

Você também pode abrir `http://localhost:5252/swagger` para consultar a documentação Swagger, quando disponível no ambiente configurado.

Para acompanhar os containers e encerrar o ambiente:

```bash
docker compose ps
docker compose logs -f api
docker compose down
```

---

Consulte `API.DOCUMENTATION.md` para detalhes de arquitetura, implementação e ideias futuras.
