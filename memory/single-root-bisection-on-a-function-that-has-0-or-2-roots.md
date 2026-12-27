---
$schema: folio-memory/v1
id: single-root-bisection-on-a-function-that-has-0-or-2-roots
label: trap
summary: "single-root bisection on a function that has 0 or 2 roots"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
**Worked case.** I located dual-vertex transitions by bisecting the margin over
`h in [0.02, 3]`, assuming one sign change. For one parameter choice the margin
has **no** root in that range and the bisection returned `h* = 2.0009` — a
number with no meaning, which I then tabulated alongside real ones and used to
claim a non-monotonicity.

**Rule.** Scan a grid for sign changes FIRST, bisect only inside a bracketed one,
and return `None` when there is no bracket. Report the bracket count. The
committed probes do this and the proton/neutron values were never affected — but
only because they happen to have a single crossing each, which I had not checked.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
