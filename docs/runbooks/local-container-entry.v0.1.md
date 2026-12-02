# Local container entry v0.1

The [V005 Compose receipt](../../receipts/python-3.15.2-flyway-13.13.0-v005-workbench-proof.json)
and [hosted PostgreSQL receipt](../../receipts/hosted-postgresql-v005-flyway-13.13.0-proof.json)
preserve the workbench, clean installation, and populated upgrade observations
from the prior release line. Use the current database coordinates below for
the V007 candidate.

## Outcome and ownership

Run the existing PostgreSQL workbench factory in a confined application
container. Integration source lives on `develop`; signed releases and
human-held `main` promotion retain their own acceptance. Enterprise #43
owns comparison export and complete journey acceptance. This route owns
container preparation, retained credentials, role grants, and recovery.

The application and local issuer share one operator-controlled process.
Remote identity belongs to #38. A Docker engine, its socket, and a host
administrator can inspect container memory and mounted secrets. Grant that
authority to the local operator; the application receives two read-only
credential files and its ordinary database role.

## Prepare exact artifacts and retained state

Use Python 3.12 on the host, uv, Docker with Compose, and a local Program checkout containing
the exact commit declared in `pyproject.toml`. Host Git credentials stay with
their credential owner. Initial packages/images require network access;
retained images and synchronized artifacts supply repeat execution.

The [combined runtime receipt](../../receipts/python-3.15.2-flyway-13.13.0-workbench-proof.json) records Flyway 13.13.0 applying and replaying migrations on PostgreSQL 17.10 and the Python 3.15.2 ARM64 workbench releasing and replaying a Golden Specimen. The [native restart receipt](../../receipts/owned-postgresql17-python-image-lock-proof.json) records recovery with the same dependency lock.

Commit reviewed Enterprise source before building. The preparer archives exact
Git commits, builds the two packages, exports hash-locked dependencies, and
copies declared image inputs. Publication of a new context is atomic; previous
contexts remain available. Protected `.lims-build-*.log` files retain failed
build diagnostics. Success removes its log; uv caches completed downloads.

From the Enterprise repository root:

~~~sh
STATE_ROOT="$HOME/.local/state/lims-workbench"
mkdir -p "$STATE_ROOT"
chmod 700 "$STATE_ROOT"
python3 scripts/prepare_local_secrets.py "$STATE_ROOT/secrets"
python3 scripts/prepare_container_context.py "$STATE_ROOT/context-001" \
  --program-source /path/to/reviewed-program-checkout
export LIMS_SECRET_DIR="$STATE_ROOT/secrets"
export LIMS_APPLICATION_CONTEXT="$STATE_ROOT/context-001/application"
export LIMS_MIGRATOR_CONTEXT="$STATE_ROOT/context-001/migrator"
export LIMS_RUNTIME_UID="$(id -u)"
export LIMS_RUNTIME_GID="$(id -g)"
test "$LIMS_RUNTIME_UID" -gt 0
docker compose -p lims-local -f infra/docker-compose.yml --profile workbench \
  up -d --build application
~~~

Use a non-root operator account. Local file-backed secrets retain host
ownership; the application UID/GID matches that owner. The standalone image
defaults to `10001:10001`. Managed secret providers need an explicit receiving
ownership policy. A VM runtime needs access to the selected context,
source-mounted setup scripts, and state directory.

Readiness is at `http://127.0.0.1:8000/health/ready`; the workbench is at
`/workbench`. Completed setup jobs may have exited successfully while readiness
is pending. Inspect job exit statuses and application health separately.
`/health/live` observes the process; readiness exercises its database identity
and relations. Optional profiles are `object-storage` and `telemetry`.

## Credential lifetime

| Boundary | Mechanism | Recovery |
| --- | --- | --- |
| Preparation | External 0700 directory; 0600 files; serialized, exclusive atomic publication | Retain existing files and complete missing entries. |
| Build | Exact archives; two wheels; hash-checked registry dependencies; allowlisted contexts | Reuse a matching context or prepare a new named context. |
| Role setup | Protected temporary password file and SQL standard input; normalized output | Finite bootstrap job with retained administrative credential. |
| Migration | Flyway standard-input configuration; input file unlinked before execution | Use the protected inspection and resume route below; retain Flyway history. |
| Application | Two files read at construction; ordinary login; fixed-tenant issuer | Coordinate rotation and recreation. |
| Public return | Source/profile and named normalized outcomes | Receiving PR; detailed diagnostics remain local. |

Prepared values are 32 random bytes encoded as 64 lowercase hexadecimal digits.
The shell receiver also admits bounded ASCII letters, digits, period,
underscore, tilde, and hyphen for established fixtures. Native file admission
retains its broader printable-ASCII contract. Other encodings receive an
explicit adapter.

Temporary files use a restrictive job-owned directory and cleanup on success,
failure, SIGINT, and SIGTERM. Each client receives standard input through a scoped descriptor and runs in an owned session/process group. The descriptor preserves exact input bytes across the pinned shells and restores any caller-owned descriptor after launch. Termination reaches the
launcher and its descendants; a one-second grace interval precedes forced
group termination and a completed wait. Setup containers use an init process
to reap orphaned descendants. Cleanup follows confirmed group exit. An
unconfirmed exit retains protected temporary files for operator recovery. Forced host/process termination may retain
protected temporary data; remove the named stopped job or temporary storage
after preserving recovery evidence. Interrupted publication can retain a
private `.pending-*` entry. Reconcile any same-inode pending link while keeping
completed credentials intact before repeating preparation.

Setup sessions suppress statement/error-statement logging before credential
SQL. This applies to the stock local database configuration. Audit extensions,
privileged instrumentation, and managed providers retain separate inspection
boundaries. The pinned PostgreSQL image owns initial cluster setup; that
upstream lifecycle remains distinct from repository-owned setup and the
running application.

## Inspect and resume a stopped migration

Retain the selected Compose project, exact prepared contexts, source checkout,
database volumes, and secret directory. Confirm that the original setup job has
exited before inspecting its outcome. Select the existing project below; retain
the same Docker context and exported preparation variables used at startup.

The wrapper accepts Flyway commands and keeps ordinary output value-free.
For a local inspection, Flyway's `outputFile` writes its report inside one named
diagnostic container. Copy that report into an operator-owned 0700 directory
before removing that container. The database stays in place. Run this block
from the repository root after PostgreSQL is reachable:

~~~sh
PROJECT=lims-local
(
  umask 077
  recovery_dir="$(mktemp -d "$STATE_ROOT/migration-review.XXXXXXXX")" || exit 1
  recovery_job="lims-$(basename "$recovery_dir")"
  if docker compose -p "$PROJECT" -f infra/docker-compose.yml --profile workbench \
      run --name "$recovery_job" --no-deps database-migrator \
      -outputType=json -outputFile=/tmp/migration-review.json info \
      > "$recovery_dir/command.log" 2>&1; then
    inspection_status=0
  else
    inspection_status=$?
  fi
  if docker cp "$recovery_job:/tmp/migration-review.json" \
      "$recovery_dir/status.json" >> "$recovery_dir/command.log" 2>&1; then
    chmod 600 "$recovery_dir/status.json" || exit 1
    docker rm "$recovery_job" >> "$recovery_dir/command.log" 2>&1 || exit 1
  else
    printf '%s\n' 'Inspection remains held; retain the named diagnostic container and local log.'
    exit 1
  fi
  printf 'Inspection exit status: %s; review the protected local report.\n' "$inspection_status"
  exit "$inspection_status"
)
~~~

The local report and command log belong to the operator. Keep their paths,
database coordinates, and detailed error text with that owner. A failed copy
leaves the named container available; recover its report and confirm its exit
before removing that container. The `info` result describes migration status;
checksum admission belongs to `validate`:

~~~sh
docker compose -p "$PROJECT" -f infra/docker-compose.yml --profile workbench \
  run --rm --no-deps database-migrator validate
~~~

Resume after the observed prerequisite has changed and validation succeeds.
Examples include restored database reachability, delivery of the retained
credential, or restoration of the reviewed source/context pair. Pending
migrations follow the accepted version sequence. A failed migration, checksum
disagreement, unexpected applied version, or unresolved transaction outcome
goes to the database/migration owner with the protected report and exact source
coordinate. Keep history and migration bytes intact; `repair`, `baseline`,
`clean`, manual history edits, and volume reset require their own reviewed
disposition. V004's historical-data rejection follows the explicit disposition
in [database evolution](../database-migrations.md#fresh-and-successor-paths).

After that admission, stop the application and confirm all three setup jobs
have exited. Remove only those stopped job containers, then let the existing
dependency chain rerun preparation and start the application:

~~~sh
(
  set -e
  : "${PROJECT:?Select the retained Compose project before resuming}"
  docker compose -p "$PROJECT" -f infra/docker-compose.yml --profile workbench stop application
  docker compose -p "$PROJECT" -f infra/docker-compose.yml --profile workbench \
    rm -f database-role-provisioner database-migrator database-role-bootstrap
  docker compose -p "$PROJECT" -f infra/docker-compose.yml --profile workbench up -d application
)
~~~

Continue after successful setup-job exits, application readiness, and exact
retained-request replay. An unchanged failure remains held for its named owner.
For a lost application commit acknowledgement, use the
[original-request reconciliation route](local-workbench-entry.v0.1.md#reconcile-an-uncertain-commit).

## Restart, independent experiment, rotation, and reset

Restart retains volumes and credentials. Reuse the Compose project and exact
request bytes for replay. New run/specimen identities create an independent
workbench experiment. A separate project, secret directory, and loopback port
provide a separate database experiment.

Rotate application/outbox/recovery/evidence passwords through a staged
directory. Keep bootstrap, migrator, and `local-compose-v1` key files unchanged:

1. Stop the application and retain the current secret directory and database.
2. Prepare a separate 0700 candidate directory; copy retained files with 0600
   permissions. Replace only intended role passwords using secure local
   generation. Values stay out of shell arguments and output.
3. Select the candidate via `LIMS_SECRET_DIR` and run only
   `docker compose ... run --rm --no-deps database-role-bootstrap`.
   Password updates and verifier admission share one database transaction.
4. A confirmed transaction rollback retains database passwords. A lost commit
   acknowledgement has an uncertain outcome. For either unsuccessful setup
   result, select the previous directory and reapply its passwords through the
   same bootstrap job using the retained administrator credential. Require a
   successful reconciliation before recreating the application.
5. A confirmed successful transaction followed by application failure has an explicit
   rollback: select the previous directory, rerun bootstrap, recreate the
   application, and observe readiness.
6. Readiness plus retained-state replay admits the candidate directory.
   Retire previous files through the operator's retention policy.

Bootstrap-password rotation and signing-key rollover require separately
reviewed procedures with their database/issuer owners. Existing volumes retain
their initialized administrator password; a replaced file changes its mounted
input.

Reset is a distinct operator action naming one project and its volumes.
Ordinary stop preserves volumes. The [local observation export](local-observation-export.v0.1.md)
validates the existing typed contract and publishes exact bytes atomically to
protected storage. Identical bytes reuse the accepted file; a conflict preserves
it. Complete journey acceptance remains with #43.

## Focused observations and handback

~~~sh
.venv/bin/python -m unittest discover -s tests -p 'test_local_container_security.py' -v
.venv/bin/python -m unittest discover -s tests -p 'test_database_migrations.py' -v
LIMS_CONTAINER_TRANSPORT_CHECKS=1 \
  .venv/bin/python -m unittest discover -s tests -p 'test_local_container_security.py' -v
~~~

The opt-in image checks use Docker's selected context (`DOCKER_CONTEXT` may select
an existing context). All three pinned images must be available, and the engine must
be able to read the repository helper file. Credential-free direct/nested input,
caller-descriptor retention, and stalled-descendant checks exercise the real
shells; ordinary unit runs retain their host-shell coverage.

Canary checks cover child arguments/environments, protected input, output,
termination cleanup, malformed files, partial setup, and context admission
through controlled clients. Configured evidence separately covers actual image
configuration/history, user/mounts/writable paths, database role, first run,
restart, exact replay, changed-content rejection, and independent experiments.

Use one receiving PR for source/lock/image identities, actual platform,
normalized outcomes, and coverage. Keep logs, private paths, payloads, and
credentials local. Renew only observations affected by a changed boundary.

Sources: [Compose secrets](https://docs.docker.com/compose/how-tos/use-secrets/),
[Compose trust model](https://docs.docker.com/compose/trust-model/),
[PostgreSQL password files](https://www.postgresql.org/docs/17/libpq-pgpass.html),
[Flyway standard-input configuration](https://documentation.red-gate.com/fd/config-files-parameter-277578859.html).
Protected inspection uses Flyway's
[output-file parameter](https://documentation.red-gate.com/fd/output-file-306939921.html)
and [migration-status command](https://documentation.red-gate.com/flyway/reference/commands/info).
Return to [native entry](local-workbench-entry.v0.1.md) or
[infrastructure orientation](../../infra/README.md).
