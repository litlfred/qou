# Results: the volume family at the cyclotomic places (issue #21641, bean qou-0fgy)

Preregistration: `PREREGISTRATION.md`. It was committed before the first run, and Amendment 1 was
committed before any run at L ≥ 9. Producer: `volume_family_probe.py`. Witness:
`volume-family.witness.json`. Traces use exact integers. Volumes come from SnapPy high precision
(about 63 digits). Run time is about 3 minutes.

## Outcome

**V1 is untested.** No scored cell fell on a non-cancelling place, so no cell is a test of the
conjecture. Numerically, the volume maximisers sit at the **largest** action, not the smallest, in all
6 informative cells.

| L | hyperbolic closures / words | max volume | Φ₄ | Φ₈ | other Φ_n (n ≤ 12) |
|---|---|---|---|---|---|
| 4–8 | 0 (not scored) | — | — | — | — |
| 9 | 18 / 512 | 5.3334895669 | disagrees: actions {1, 2}, maximisers at 2 | disagrees: {−1, 0}, maximisers at 0 | uninformative |
| 10 | 190 / 1024 | 8.9293178231 | disagrees (cancelling): {1, 2}, maximisers at 2 | disagrees: {−1, 0}, maximisers at 0 | uninformative |
| 11 | 1012 / 2048 | 11.3407198070 | disagrees: {1, 2}, maximisers at 2 | disagrees: {−1, 0}, maximisers at 0 | uninformative |

"Uninformative" means every word in F_L has the same action there. That is true at Φ₁, Φ₂, Φ₃, Φ₅–Φ₇
and Φ₉–Φ₁₂ for every L. At ∞, all of F_L has degree L by construction.

## What the disagreement is (descriptive, not preregistered)

On F_L, the Φ₄ action does not track volume. It tracks hyperbolicity:

| L | non-hyperbolic, a_{Φ₄} = 1 | non-hyperbolic, a_{Φ₄} = 2 | hyperbolic, a_{Φ₄} = 2 |
|---|---|---|---|
| 9 | 38 | 456 | 18 |
| 10 | 182 | 652 | 190 |
| 11 | 662 | 374 | 1012 |

Every hyperbolic closure has a_{Φ₄} = 2. Hence the volume maximisers sit at the top of the action
range, and the least-action words at Φ₄ are all non-hyperbolic. So the volume family is not a least-action
family at the cyclotomic places. If it is anything there, it is a maximisation, consistent with the
remark's own reading of volume maximisation as a dual (max) problem. That reading is not tested here.

## Stationarity family

Not testable here. The corpus gives it no finite feasible set of braid words, and its place q → 1 is Φ₁,
where every trace tested is a unit.

## Scope

Scope (a): positive 3-braids of length 9–11 under the volume rule. The words are positive, but the
places where they differ (Φ₄, Φ₈) are not decided by the cone test. So this is a numerical disagreement
with the conjecture's spirit, not a counterexample to its statement.
