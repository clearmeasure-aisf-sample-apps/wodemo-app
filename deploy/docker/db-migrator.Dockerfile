# wodemo/db-migrator: the DbUp console (src/Database) with its SQL scripts, run as an Argo CD PreSync Job.
# Build context: publish/ (dotnet publish of src/Database), scripts/ (copy of src/Database/scripts), migrate.sh.
# Usage (migrate.sh passes the arguments through): update <server> <database> /app/scripts <user> <password>
FROM mcr.microsoft.com/dotnet/runtime:10.0
ARG VERSION=0.0.0-local
ARG REVISION=unknown
LABEL org.opencontainers.image.source="https://github.com/clearmeasure-aisf-sample-apps/wodemo-app" \
      org.opencontainers.image.revision="${REVISION}" \
      org.opencontainers.image.version="${VERSION}" \
      org.opencontainers.image.title="wodemo/db-migrator"
ENV MIGRATION_DB_READY_TIMEOUT_SECONDS=300 \
    MIGRATION_COMMAND="dotnet /app/ClearMeasure.Bootcamp.Database.dll"
WORKDIR /app
COPY publish/ /app/
COPY scripts/ /app/scripts/
COPY --chmod=0755 migrate.sh /usr/local/bin/migrate.sh
USER $APP_UID
ENTRYPOINT ["/usr/local/bin/migrate.sh"]
