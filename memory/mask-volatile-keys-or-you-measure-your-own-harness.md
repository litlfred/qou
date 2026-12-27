---
$schema: folio-memory/v1
id: mask-volatile-keys-or-you-measure-your-own-harness
label: trap
summary: "mask volatile keys or you measure your own harness"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`timestamp`, `elapsed_seconds`, `measured_at`, `start_time_monotonic` and
the `/invocation/*` block change every run. Also **record WHICH fields
moved**, so a mask gap is re-classifiable from the checkpoint instead of
costing another full sweep. Both errors were made before being caught, the
first one twice.

And **baseline from git** (`git show origin/main:<witness>`), never from a
tree your own sweep writes to — a contaminated baseline produced a 73%
figure of which two of three spot-checked verdicts were false.

**And a MOVED verdict is usually the harness, not the arithmetic.** Measured
over 99 producers in two sweeps (`qou-y98b`, #6454/#6493): five distinct causes
of a false mover — an unlisted field name, a timing formatted into PROSE (no
field-name mask reaches it), a CLI argument the witness itself records, a
CWD-relative write that strays the witness to the repo root, and one genuinely
stale consumer. **Zero were environment drift.** Full worked cases:
`measurement-hygiene-traps.md`.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
