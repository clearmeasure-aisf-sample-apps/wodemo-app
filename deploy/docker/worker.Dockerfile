# wodemo/worker: the NServiceBus endpoint (src/Worker). Uses the ASP.NET Core runtime because ServiceDefaults needs it.
FROM mcr.microsoft.com/dotnet/aspnet:10.0
ARG VERSION=0.0.0-local
ARG REVISION=unknown
LABEL org.opencontainers.image.source="https://github.com/clearmeasure-aisf-sample-apps/wodemo-app" \
      org.opencontainers.image.revision="${REVISION}" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.title="wodemo/worker"
WORKDIR /app
COPY publish/ /app/
USER $APP_UID
ENTRYPOINT ["dotnet", "Worker.dll"]
