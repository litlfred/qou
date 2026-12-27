---
$schema: folio-memory/v1
id: never-read-a-truncated-numeric-string-as-a-value
label: trap
summary: "never read a truncated numeric string as a value"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
The ≥3-row weights
in `y-lambda-mpfr-proton-witness.json` print as `2.188243022053045885…` under a
40-char slice and are `2.188243…e-72`. I was one commit from filing a live "the
two y_λ tables disagree on support" defect off that slice. They agree; one
serialises a vanishing quantity as exact `0.0`, the other keeps the residue.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
