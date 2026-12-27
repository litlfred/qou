---
$schema: folio-memory/v1
id: detector-rows-37-38-a-lean-false-positive-and-two-value-audit-invisibl
label: trap
summary: "detector rows 37-38: a Lean FALSE positive, and two value-audit invisibles"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
references:
  - kind: agent
    id: convention-auditor
---
- **Lean `RE_C_SQRTVAR` matched `coneRow5Numerator q / (q ^ 2 + 1) ^ 2`** —
  the applied argument `q` taken as the numerator, `^ 2` on the denominator
  ignored. A convention-D rational function reported as C-actionable. The
  mirror of every spelling row: shape-matching errs in *both* directions, and
  the false-positive direction costs an agent a "fix" of something right.
  Guarded (`_sqrtvar_hit`); selftest still finds the 18 recorded C sites.
- **`z_old = 1.0/(q0**0.5 + qi0**0.5)`** (`nucleon-lp-convention-probe.py:87`)
  is `z_C` exactly and the value audit lists it **nowhere** — `**0.5` is not the
  `sqrt` call its resolver keys on and `qi0` is an imported inverse. The shape
  audit sees it but files it "probes / exploratory" because it is named
  `z_old`. Neither detector describes a labelled 3-convention comparison.
- **`Q0`** was not in the value audit's `_Q_VARS`, so `1/(Q0 + 1/Q0)` (= `1/[2]_q`,
  NOT C) sat UNRESOLVED — the bucket invisible in both directions. Added; the
  principled fix (resolve every variable at its binding) is still not done.
- Diffing the shape audit's `--list` against the value audit's `--all` on one
  tree is the cheap way to find the next one: a site in exactly one of them is
  a blind spot in the other.

_Converted 2026-12-27 from `.claude/agent-memory/convention-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
