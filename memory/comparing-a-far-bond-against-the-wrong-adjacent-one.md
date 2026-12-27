---
$schema: folio-memory/v1
id: comparing-a-far-bond-against-the-wrong-adjacent-one
label: trap
summary: "comparing a far bond against the wrong adjacent one"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
references:
  - kind: agent
    id: convention-auditor
---
In ordering `ppn` the far bond spans nucleons 1 and 3, which are `p` and `n`, so
it must be compared against the adjacent **p-n** bond at generator 5 — not the
`p-p` bond at generator 2. Against the wrong one it reads as a `0.187`
discrepancy and looks exactly like distance decay; against the right one it
agrees to `1.11e-15`. An assertion caught this mid-probe. If you think you have
found distance decay in the trace, check the bond *types* first.

_Converted 2026-12-27 from `.claude/agent-memory/convention-auditor/functional-and-bond-topology.md` (owner card "Traps and stable facts only")._
