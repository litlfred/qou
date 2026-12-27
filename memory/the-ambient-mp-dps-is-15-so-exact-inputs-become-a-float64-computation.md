---
$schema: folio-memory/v1
id: the-ambient-mp-dps-is-15-so-exact-inputs-become-a-float64-computation
label: trap
summary: "the AMBIENT `mp.dps` is 15, so exact inputs become a float64 computation"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`_precision.py` deliberately does not set `mp.dps` as an import side effect, so
a bare `import hecke_core_legacy` leaves the ambient precision at mpmath's
default **15 dps = 53 bits = exactly float64's significand**. mpmath rounds
every operation to the ambient precision. So a producer can carry genuinely
exact `mpf` inputs and still be a float64 computation, with nothing in the
source to grep for: no `float(`, no `math.`, no literal.

Measured on one seminormal entry (qou-sv7h, PR #6807), after #6794 had made the
builder exact:

    builder entry, significand bits        167
    v*v at ambient dps 15                   53
    v*v inside workdps(COMPUTE_DPS=70)     234
    relative difference per operation   2.5722e-17

and compounded through the accumulator the published result moved 8.3e-15 /
4.1e-15 / 2.9e-15 at k = 5 / 6 / 7.

**Check `mp.dps` at the point of arithmetic, not at the point of construction.**
A `workdps` wrapper on the builder does not extend to its consumer; each entry
point needs its own.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
