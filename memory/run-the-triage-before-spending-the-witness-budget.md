---
$schema: folio-memory/v1
id: run-the-triage-before-spending-the-witness-budget
label: trap
summary: "run the triage before spending the witness budget"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`computations/witness_staleness_triage.py` normalises both producer versions
through `ast.unparse` (comments, docstrings, formatting gone). Re-measured
three times across 1564 commits of `main`: **zero** of ~700 self-stale
witnesses were safe to refresh. Source-identical is necessary, not
sufficient — two further gates bite:

- **Import-cone drift — the one that actually bites.** A producer's source
  can be byte-stable while a module it *calls* changed.
  `binding_canonical.py` is source-stable across its drift window, yet
  `tr_M_atom` moved `0.388 → 0.575` (48%) because
  `tr_m_atom_via_transfer.py` changed. A file-local `git diff` cannot see
  this — use `computations/witness_import_cone_staleness_audit.py`.
- **Bare producers.** Some never emit provenance; the `scriptHash` on disk
  was added downstream. Re-running one *deletes the field the audit keys on*
  (measured: 15 keys in, 7 and 9 out). Fix the producer first.

**Environment is a hazard, not a measured cause here.** The 48% above was
first reported as an environment effect; that was wrong — re-run with
`pyhecke_native 0.9.0`, every recorded package matched and it reproduces
byte-identically. Check the `environment` block, but this corpus has not yet
produced a confirmed environment case.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
