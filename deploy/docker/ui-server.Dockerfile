# wodemo/ui-server: the Blazor UI and API host (src/UI/Server). Build context: a folder holding publish/.
FROM mcr.microsoft.com/dotnet/aspnet:10.0
ARG VERSION=0.0.0-local
ARG REVISION=unknown
LABEL org.opencontainers.image.source="https://github.com/clearmeasure-aisf-sample-apps/wodemo-app" \
      org.opencontainers.image.revision="${REVISION}" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.title="wodemo/ui-server"
WORKDIR /app
COPY publish/ /app/
EXPOSE 8080
USER $APP_UID
ENTRYPOINT ["dotnet", "ClearMeasure.Bootcamp.UI.Server.dll"]
