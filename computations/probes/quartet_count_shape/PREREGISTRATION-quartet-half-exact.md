# Quartet cell at exactly ½: rows QH-H and QH-L2 (preregistration)

Date 2026-12-28. Coordinator item after Carl's message of 2026-12-28 20:55Z ("They should take on all of them").
Committed before the rows below are scored. Scoring only: production is unchanged, and wiring ½ into production
needs the owner's own tap.

## Change (one number, from Lean, no fit)
`QOU/Nuclear/QuartetCellShareInvariant.lean` (PR #20525): on the TL₄ vacuum module the braid-invariant (vacuum-trace)
share of the six quartet bonds is exactly ½ of the full quartet trace at every q (`share_half`). The loop-half rows
QL-H / QL-L2 (PREREGISTRATION-loop-half.md) use the increment Δ(q₀) = 2([2] − 1)/[2]² instead.

- QH-H: QL-H with Δ replaced by ½ in the cell n_q·Δ·(4 + 2w)·b. Every other term as in QL-H (bulk share 2/[2]², law-H
  Coulomb, production components from rows_cache).
- QH-L2: the same change in QL-L2.

## Predictions (before the run)
Bound worked out before the run: ½ − Δ(q₀) = 1.47·10⁻⁵, cell 12.7 MeV, so the cell moves by at most
1.9·10⁻⁴ MeV per quartet, i.e. a relative change of at most n_q·1.9·10⁻⁴ / B ≤ 6·10⁻⁶ (n_q ≤ A/4, B ≳ 7A from A = 12).
1. In every band, the mean |error| of QH-H and QH-L2 differs from QL-H and QL-L2 by less than 0.001 percentage points.
2. Every signed median moves in the overbinding direction (or not at all), since ½ > Δ(q₀).
3. Light band A ≤ 20: report only.

## Interpretation
- If 1 and 2 hold, the choice between ½ and Δ(q₀) is invisible in the score: the switch is decided by derivation
  (the braid-invariant share), not by error, and the scorecard gives no reason against it.
- A miss of 1 means the bound above is wrong, which would point to a bug in the row code.
