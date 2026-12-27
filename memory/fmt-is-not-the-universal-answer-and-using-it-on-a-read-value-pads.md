---
$schema: folio-memory/v1
id: fmt-is-not-the-universal-answer-and-using-it-on-a-read-value-pads
label: trap
summary: "`fmt()` is NOT the universal answer, and using it on a READ value pads"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`AGENTS.md` says "carry `mpmath.mpf` from its source and serialize with
`_precision.fmt`", and an agent reads that as a rule about *all* fields. It is
right for the **computed** row and **wrong for the read row**.

`fmt(mpf("2.2245662"))` → `2.22456620000000000000000000000000000000000000000000000000000` —
a 9-significant-figure measurement printed as if measured to 60. Worse, if the
value reached `mpf` via a `float`, you get the binary tail instead of zeros:
`"8.4817962000000015621026250300928950309753417968750000000000"`, which is the
padding audit's own worked example.

`computations/ame_2020_binding_energies.py` states the rule outright in
`_binding_mev_exact`'s docstring and is the exemplar to copy: parse with
`json.load(..., parse_float=str)`, carry `Decimal`, emit `str(Decimal)`.
`_precision` itself says `fmt` "is right for a value computed at full working
precision and wrong for one that reached mpf from a [limited] source".

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/draining-raw-float64.md` (owner card "Traps and stable facts only")._
