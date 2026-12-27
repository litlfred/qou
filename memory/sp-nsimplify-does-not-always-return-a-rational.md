---
$schema: folio-memory/v1
id: sp-nsimplify-does-not-always-return-a-rational
label: trap
summary: "`sp.nsimplify` does not always return a `Rational`"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`tr_M_fraction` reduced `together(y_λ).subs(q, qv)` with `sp.nsimplify` and read
`.p`/`.q`. At `q = 3/2` the result stays an unevaluated `Mul` with a `Pow(-1)` and
`.p` raises `AttributeError`. Latent since the c1 probe merged — the two points it
used (8/7, 11/10) happened to reduce. Use `sp.cancel(...).as_numer_denom()`.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/exact-series-route.md` (owner card "Traps and stable facts only")._
