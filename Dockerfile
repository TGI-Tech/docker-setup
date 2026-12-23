FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY src/Api/Api.csproj Api/
RUN dotnet restore Api/Api.csproj
COPY src/Api/ Api/
RUN dotnet publish Api/Api.csproj -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
EXPOSE 8080
COPY --from=build /app/publish .
# Run as the non-root user included in the .NET image.
USER $APP_UID
ENTRYPOINT ["dotnet", "Api.dll"]
