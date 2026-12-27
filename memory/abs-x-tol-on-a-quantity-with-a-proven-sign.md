---
$schema: folio-memory/v1
id: abs-x-tol-on-a-quantity-with-a-proven-sign
label: trap
summary: "`abs(x) > tol` on a quantity with a PROVEN sign"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
**Worked case.** The aggregation gap `free - atom` is `>= 0` structurally,
because aggregation is a relaxation and `x_p + x_n` is an explicit feasible point
of the aggregate with cost exactly `free`. I detected "gap opens" with
`abs(gap) > 1e-9`. What that caught was a run of **negative** gaps at
`-1.79e-11`, `-1.79e-10`, `-1.79e-9` — structurally impossible, i.e. LP solver
noise scaling with the perturbation. I reported a knife-edge radius of `3e-8`
off the back of it. There was no knife edge at that radius; along that direction
the gap never opened at all, even at a 63 % perturbation of the cost.

**Rule.** If you can prove a sign, assert the sign. `gap > tol`, never
`abs(gap) > tol`. And count the sign violations you see — if a "structurally
impossible" value shows up at all, that is your noise floor announcing itself,
and it is far above machine epsilon.

The corrected measurement (positive-only, relative threshold) found zero spurious
negatives and a real boundary established by **linear scaling over six decades**
(`gap/eps` constant to `< 5e-8` from `1e-1` down to `1e-6`) rather than by a
radius. A scaling law is a much stronger boundary claim than a threshold
crossing.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
