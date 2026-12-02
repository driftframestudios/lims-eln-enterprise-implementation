# Database evolution

This historical overview follows the migration chain through V005. The [current migration guide](database-migrations.md) and Flyway inventory describe the complete released chain through V007 and its verification.

## Migration history through V005

V001 is the historical baseline. V002 adds the
trusted tenant authority, finite temporal checks, exact measurement primitives,
custody history and CAS, and immutable outbox semantics. V003 adds
schema-qualified privileged execution and function-governed outbox lease CAS.
V004 preserves V003, replaces calendar-relative caller input
with 1 through 900 integer seconds, restricts initial-state authority, completes
the transition matrix, and adds immutable attempt, outcome, acknowledgement, and
recovery-release evidence. It also binds stored measurement scale, complete
inbox lineage, and complete custody-event coordinates. Its provenance gate
accepts initial ready rows with zero attempts and routes historical attempt or
terminal state to explicit disposition before upgrade. V004 locks the affected
relations before preflight and gives lock acquisition a 30-second budget;
contention produces a transactional rollback for a scheduled retry. Flyway
V005 retains those canonical records, binds every inbox fact to its specimen,
records append-only quarantine resolutions with exact replacement lineage, and
offers security-invoker workbench projections. A bounded recording routine
accepts only quarantined sources and accepted or replayed replacements from the
same tenant and specimen.
## Migration identities and authority

At this historical stage, Flyway Community 13.8.1 owned migration discovery, ordering, locking, transactions,
history, validation, information, target selection, and replay. Cluster roles
remain a separate privileged deployment concern. Flyway authenticates as the
least-privilege `laboratory_migrator` login. Its released `afterConnect.sql`
callback verifies the authenticated session identity, effective owner identity,
and database-scoped startup setting. Privileged provisioning configures each
new target-database session to start as the no-login `laboratory_owner` role.
The owner holds target database and schema creation authority; `RESET ROLE`
selects the configured owner default, while `SET ROLE NONE` returns the session
to the narrowly privileged migrator identity. The credential can deliberately
select `laboratory_owner` through its released `SET TRUE` membership; secret
delivery therefore remains scoped to the migration job.
## Outbox ownership and tenant protection

Migration 004 transfers outbox tables and trusted routines to the no-login
`laboratory_outbox_authority`. PostgreSQL ownership transfer is enabled by one
explicit `ADMIN FALSE, INHERIT FALSE, SET TRUE` membership from that role to
`laboratory_owner`; the owner can select the role for transfer while routine
sessions receive zero inherited outbox authority. V004 supplies and withdraws
the new owner's schema-creation capability inside the migration transaction.
Release inventory and hosted catalog proofs bind the edge, the resulting object
owners, and the absence of that creation capability at head.
Forced row-level security remains active during migration. A dedicated policy
permits cross-tenant evolution only when a security-invoker verifier observes
the complete catalog-backed migrator/owner coordinate. The ordinary tenant
predicate becomes SQL `NULL` for that coordinate alone; runtime and trusted
routine paths continue through signed tenant assertions.

See the [migration and upgrade posture](database-migrations.md) and the
[data primitive corrective ledger](data-primitive-corrective-ledger.md)
for adoption, probability framing, remaining gaps, and evidence gates.

[Return to the repository README](../README.md)
