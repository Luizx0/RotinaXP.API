FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

COPY . .
RUN dotnet restore "RotinaXP.API.sln"
RUN dotnet publish "src/WebApi/RotinaXP.API.csproj" -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS runtime
WORKDIR /app
ENV ASPNETCORE_URLS=http://+:5252
EXPOSE 5252

COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "RotinaXP.API.dll"]
