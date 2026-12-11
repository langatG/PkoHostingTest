# Build environment
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

WORKDIR /src

COPY PkoHostingTest.csproj ./

RUN dotnet restore PkoHostingTest.csproj

COPY . .

RUN dotnet publish PkoHostingTest.csproj \
    -c Release \
    -o /app/publish \
    --no-restore \
    /p:UseAppHost=false

# Production environment
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final

WORKDIR /app

COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://+:8080
ENV ASPNETCORE_ENVIRONMENT=Production

EXPOSE 8080

USER $APP_UID

ENTRYPOINT ["dotnet", "PkoHostingTest.dll"]