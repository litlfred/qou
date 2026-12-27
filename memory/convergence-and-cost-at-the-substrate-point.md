---
$schema: folio-memory/v1
id: convergence-and-cost-at-the-substrate-point
label: stable
summary: "convergence and cost at the substrate point"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
At `ε₀ = 0.10997858` the A=2 series reach **1 ppb by order 16–18** and **1 ppQ by
order 26**. But the insertion expansion costs `2ⁿ·C(L, ≤k)`, and at `A = 5`
(`n = 15`, `L = 59`) order 26 is `4.1e21` subset-state pairs against `15! = 1.3e12`
for the direct trace. **Convergence is necessary and not sufficient — the
expansion is a structural tool, not a route past the A ≥ 5 barrier.**

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/exact-series-route.md` (owner card "Traps and stable facts only")._
