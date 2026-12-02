# Bounded caller and durable execution

## Bounded caller

AI, workflow, service, and human callers enter through the same service-owned
operation boundary. A call carries a task-scoped caller grant, accountable
actor, tenant, named operation, exact resources, typed payload, request time,
and—when the effect requires it—an independent approval bound to the exact
call identity, caller, actor, tenant, immutable operation contract, resource
set, effect class, payload digest, and service-evaluated time window.

The reference registry exposes:

| Operation | Implementation effect | Governance effect |
|---|---|---|
| `specimen.read` | `read` | `read` |
| `specimen.review_flag.set` | `idempotent_narrow_write` | `narrow_write` |
| `specimen.quarantine.bulk` | `approval_gated_broad_write` | `broad_write` |
| `specimen.golden_journey.execute` | `idempotent_narrow_write` | `narrow_write` |
| `specimen.golden_journey.recover_instrument` | `idempotent_narrow_write` | `narrow_write` |

The invocation ledger reserves a tenant and call identity before execution,
replays an exact completed call, surfaces in-progress work, and routes
changed-content collisions to recovery. The receipt store records decisions,
effects, contract and invocation digests, grants, budget windows, approvals,
result digests, request times, and record times independently from caller
memory. Grants, approvals, budgets, resource scopes, payloads, and serialized
outcomes become immutable construction snapshots, keeping authority and retries
stable when caller-owned objects change.

`InMemoryInvocationLedger` is the deterministic conformance model. A production
`DbApiInvocationLedger` implements the PostgreSQL binding with tenant-scoped
insertion, exact-content collision checks, leases, fencing-token compare-and-set
transitions, completed-outcome replay, and an owned `recovery_required` state.
Expired leases and ambiguous write exceptions enter reconciliation; they do not
become automatic write retries.

The production transaction contract calls for reservation, tenant-scoped
effects, outcome, receipt publication, and an outbox in one service-owned
transaction. `InMemoryAtomicExecutor` proves rollback behavior for lifecycle
plus idempotency and custody plus outbox. `record_custody_transfer` supplies the
durable custody CAS, append-only event, exact replay, and outbox transaction.
`PostgresWorkbenchService` now composes the bounded Golden Specimen aggregate,
events, idempotency state, custody, instrument facts, vendor projection,
receipt, and outbox records on one connection. Its configured synthetic proof
observes late-failure rollback and a clean retry, then reconstructs the response
from canonical stored state after restart. Separate-transaction or external-
write uncertainty remains in `recovery_required` and receives reconciliation
ownership.
Database adapters attempt rollback and each acquired cursor/connection release
once. The first control interruption remains observable after the remaining
cleanup attempts; ordinary transaction failures keep their existing meaning.
Local exception diagnostics retain named `cleanup_failures`, with value-free
stage/type notes. Receipt and invocation adapters share their transaction owner;
the workbench retains its whole-request SQLSTATE retry translation.

External vendor effects use a stable request identity, qualified SDK and API
bands, response-identity checks, and authoritative readback for timeouts,
cleanup ambiguity, or unexpected confirmation. Driver and SDK bands accept
complete released `major.minor.patch` coordinates. Deployment qualification
binds these integration boundaries to the service-owned transaction and
recovery policy.

The credential-free LabKey JSON API exemplar adds tenant-scoped selection,
identity and revision confirmation, bounded read retry, and rate-limit
boundaries with cursor pagination. Its transport receives runtime credentials
from the narrow consumer boundary. A configured LabKey environment remains
responsible for qualifying container paths, schemas, permissions, API behavior,
and version coordinates against the [documented LabKey APIs](https://www.labkey.org/Documentation/wiki-page.view?name=viewApis).

The released source coordinates and digests live in
[`release/bounded-caller-bindings.json`](../release/bounded-caller-bindings.json).

[Return to the Enterprise README](../README.md).
