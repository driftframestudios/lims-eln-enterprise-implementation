# Evidence, release, and current inventory

[`release/public-inspection-manifest.json`](release/public-inspection-manifest.json)
gives a reviewer one deterministic inventory for the repository-owned
post-release source state. The separate `release_subject` retains the
immutable v0.3.2 tag object and accepted source coordinate. The current
inventory includes the exact Flyway 13.13.0 source and its separately observed
hosted database receipt without recasting that post-release work as part of the
signed release. It binds every current
FastAPI and domain source, Flyway V001 through
V007, local contract and synthetic input, operational configuration, behavior
proof, evidence record, and public orientation file by path, byte length,
SHA-256 digest, group digest, and one aggregate content identity. The signed
annotated tag `v0.3.1` identifies the prior accepted source release. Its later
[`promotion receipt`](receipts/promotion-receipt.json) records the tag object,
accepted commit and tree, tagged archive SHA-256, hosted checks, merge and tag
signature results, and where human approval was recorded alongside GitHub's
review state. The distinct
[`0.3.2 candidate receipt`](receipts/promotion-candidate.json) preserves the
bytes and external coordinates that entered review. The later
[`0.3.2 observation`](receipts/promotion-observation-v0.3.2.json) records the
accepted tag object, commit, tree, archive SHA-256, hosted validation, signature
results, and review route. Verify the checked-in inventory directly:

```sh
python3 scripts/build_public_inspection_manifest.py --check
```

## Received contracts and comparison

[`release/external-contract-coordinates.json`](release/external-contract-coordinates.json)
binds the accepted Program package commit and scoped source digest together
with the accepted Governance 2.2.0 tag object, commit, tree, and archive digest.
It also binds the accepted Simulation and Comparative annotated tags that
reproduce the canonical selected-future closure digest.
The Comparative 0.3.1 coordinate remains the historical input that helped
select that future. A separate `comparison_return` records what the later
Comparison 0.3.2 run found: 10 agreements, four explainable variations, and
three measurement differences across 17 Golden Specimen paths. The analyte,
value, and unit differences now belong to accountable scientific mapping; the
comparison itself leaves their equivalence open. Its signed release, accepted
observation record, Golden report, and deterministic Pages projection retain
separate coordinates so each claim can be reproduced at the source that
establishes it.
The Program consumer observation uses a clean Python 3.12 environment, reads
the installed distribution's PEP 610 record, and exercises the released
catalog, scenario, example observations, four administrative resources, and nine
schemas. The [Program package handoff](docs/runbooks/program-package-handoff.v0.1.md)
provides the isolated receiving route and its recovery boundary. Reproduce that receiving
proof from adjacent accepted checkouts after installing the `contracts` extra:

```sh
python3 scripts/validate_received_contracts.py \
  --require-installed-program \
  --program-source ../lims-eln-program-specification \
  --governance-source ../site-reading-governance \
  --simulation-source ../lims-eln-simulated-final-state \
  --comparison-source ../lims-eln-comparative-evidence
```

## Configured database evidence

The ordinary hosted pull-request proof remains self-contained and
credential-free. Configured-environment receipts retain their own system, time,
performer, reviewer, artifact, assurance, and limitation fields. Exact local
bytes, cross-repository acceptance, and environment evidence therefore remain
independently inspectable facts.

The ordinary local proof runs configured-database tests when their explicit
synthetic DSNs and verification key are present. CI also provisions PostgreSQL
17, provisions cluster roles separately, applies the Flyway chain, validates
and inspects history, targets V003, proves transactional V004 rejection, applies
V004 through the current head, replays the head, compares clean and upgraded
schemas, and exercises unsigned and
tampered tenant contexts, temporary-relation shadowing, custody CAS/replay,
measurement lineage, tenant-scoped outbox identity, immutable outbox content,
worker crash/reclaim, stale-fence rejection, and the durable FastAPI workbench's
restart, exact replay, changed-content collision, tenant isolation, rollback,
instrument recovery, and canonical-digest checks.

The [hosted database receipt](receipts/hosted-postgresql-flyway-13.13.0-proof.json) records clean V007 migration and a V003 upgrade using Flyway 13.13.0. Its [plan observations](receipts/postgresql-flyway-13.13.0-plan-observations.json) carry both jobs’ measurements. The [preceding setup-python receipt](receipts/hosted-postgresql-setup-python-7.1.0-proof.json) preserves the 13.11.1 workflow observation.

### Earlier database observations

The earlier [resource cleanup hosted receipt](receipts/hosted-postgresql-resource-cleanup-proof.json)
records successful PostgreSQL 17.10 and Flyway 13.8.1 clean/upgrade database jobs
at source `ae213e7c01262431030a2a8d81129bed090f1376`, after the transaction and
export resource ownership repair. The
[resource cleanup plan observations](receipts/postgresql-resource-cleanup-plan-observations.json)
retain the actual planner and buffer results. The source workflow's Python jobs
rejected the earlier current-source receipt binding; this successor records the
successful database jobs, and its admission receives separate complete Python
validation. The separate
[native PostgreSQL 17 recovery receipt](receipts/owned-postgresql17-stream-ownership-proof.json)
records fast restart, immediate crash recovery and rollback at source
`a35dbaae69e8488a976bc580b3ea90addf12a9b1`, after the export stream follow-up,
using direct SQL migration execution. Local fault-injection tests cover teardown
interruptions, descriptor reuse and export publication state. The
[preceding native cleanup receipt](receipts/owned-postgresql17-resource-cleanup-proof.json)
retains its own source observation. The retained
[V007 hosted](receipts/hosted-postgresql-v007-proof.json),
[prior native recovery](receipts/owned-postgresql17-recovery-proof.json) and
[V005 hosted](receipts/hosted-postgresql-proof.json) receipts keep their original
source coordinates and evidence.

[Return to the Enterprise README](README.md).
