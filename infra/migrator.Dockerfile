FROM flyway/flyway:13.15.0-alpine@sha256:56ecd1448d433845255ef64c7f467bc549c6ede036dcdd25761e8b1f6598662d

WORKDIR /flyway/project
COPY flyway.conf ./flyway.conf
COPY sql ./sql
COPY infra/run-flyway-with-secret.sh /usr/local/bin/run-flyway-with-secret

COPY infra/secret-files.sh /usr/local/lib/lims/secret-files.sh

ENTRYPOINT ["/usr/local/bin/run-flyway-with-secret"]
CMD ["migrate"]
