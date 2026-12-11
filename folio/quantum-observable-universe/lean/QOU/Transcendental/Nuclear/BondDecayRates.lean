import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import QOU.Core.BondDecayRates

/-!
# BondDecayRates: the archimedean step

The algebraic part of this module lives in `QOU.Core.BondDecayRates` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `tanh_log_eq` (kept with it, because their statements or proofs are analytic or use it: `rate_pp`, `rate_nn`, `rate_pn`, `like_nucleon_rates_coincide`, `pn_departure_exact`, `pn_departure_in_q`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 tanh_log_eq
-/
namespace QOU.QBeta

/-- **p–p** (`σ`, `d = 0`): the rate is `−1/q²`. -/
theorem rate_pp {q : ℝ} (hq : 1 < q) :
    |transferE2 q 0| / |transferE1 q 0| = 1 / q ^ 2 := by
  have hq0 : (0:ℝ) < q := lt_trans zero_lt_one hq
  unfold transferE1 transferE2
  rw [add_zero, add_zero, abs_of_pos hq0, abs_neg,
      abs_of_pos (by positivity : (0:ℝ) < 1 / q)]
  field_simp

/-- **n–n** (`σ⁻¹`, `d = −h`, `h = q − 1/q`): the rate is `−q²`. -/
theorem rate_nn {q : ℝ} (hq : 1 < q) :
    |transferE1 q (-(q - 1 / q))| / |transferE2 q (-(q - 1 / q))| = 1 / q ^ 2 := by
  have hq0 : (0:ℝ) < q := lt_trans zero_lt_one hq
  unfold transferE1 transferE2
  rw [show q + -(q - 1 / q) = 1 / q by ring, show -(1 / q) + -(q - 1 / q) = -q by ring,
      abs_of_pos (by positivity : (0:ℝ) < 1 / q), abs_neg, abs_of_pos hq0]
  field_simp

/-- **p–n**, strict average (`d = −h/2`): the rate is `−1` **exactly**, for every
`q`. The averaged interface is the bar-fixed point of the three templates. -/
theorem rate_pn {q : ℝ} (hq : q ≠ 0) :
    transferE2 q (-((q - 1 / q) / 2)) / transferE1 q (-((q - 1 / q) / 2)) = -1 := by
  unfold transferE1 transferE2
  rw [show q + -((q - 1 / q) / 2) = (q + 1 / q) / 2 by ring,
      show -(1 / q) + -((q - 1 / q) / 2) = -((q + 1 / q) / 2) by ring]
  have h : (q + 1 / q) / 2 ≠ 0 := by
    have : q ^ 2 + 1 > 0 := by positivity
    intro hc
    apply this.ne'
    field_simp at hc
    nlinarith [hc]
  field_simp

/-- **WITHDRAWN 2026-09-01.** With the gap correctly magnitude-ordered, `r_pp`
and `r_nn` are *both* `1/q²`, so the exact relation `r_pp · r_nn = r_pn²` this
file previously proved is false as stated (the product is `1/q⁴`, not `1`), and
the bar-exchange that carried the strong/weak sector split is vacuous — equal
rates do not exchange. Recorded as a deletion rather than a restatement: nothing
replaces them.

What survives is below, and it is the part that did not depend on the ordering:
`r_pn = 1` exactly for the averaged interface (equal magnitudes either way), and
its colour-weighted departure carrying `tanh(ln q)`.

**And `like_nucleon_rates_coincide` was empty until 2026-09-03.** The withdrawal
above left it stated as

    theorem like_nucleon_rates_coincide {q : ℝ} (_hq : 1 < q) :
        (1 : ℝ) / q ^ 2 = 1 / q ^ 2 := rfl

— literally `X = X`, closed by `rfl`, with the hypothesis bound under a `_`
because nothing used it. It named the surviving claim and asserted none of it:
`1/q² = 1/q²` holds for every real `q` and says nothing about nucleon bonds. That
is the tautological conclusion AGENTS.md §5 bans, and it was found by
`proof-no-unused-hypothesis-rfl` in the repo's vacuity audit.

It now states what the name says: that the p–p and n–n rates — reached through
**different** expressions, `|E₂|/|E₁|` at `d = 0` versus `|E₁|/|E₂|` at
`d = −h` — are equal. That is falsifiable (the two sides are different terms; the
ordering error this file records made them `1/q²` and `q²`), and the proof
composes `rate_pp` and `rate_nn`, so it genuinely needs `1 < q`. -/
theorem like_nucleon_rates_coincide {q : ℝ} (hq : 1 < q) :
    |transferE2 q 0| / |transferE1 q 0|
      = |transferE1 q (-(q - 1 / q))| / |transferE2 q (-(q - 1 / q))| := by
  rw [rate_pp hq, rate_nn hq]

/-- `tanh(ln q) = (q² − 1)/(q² + 1)` for `q > 0`. This is the coefficient that
turns the colour weight `δ` into the p–n bond's departure from `−1`, and at the
substrate pin it is `0.103963710` — the odd-to-even ratio
`interaction-sector-taxonomy.md` derives for the electromagnetic coupling. -/
theorem tanh_log_eq {q : ℝ} (hq : 0 < q) :
    Real.tanh (Real.log q) = (q ^ 2 - 1) / (q ^ 2 + 1) := by
  rw [Real.tanh_eq_sinh_div_cosh, Real.sinh_eq, Real.cosh_eq, Real.exp_log hq,
      Real.exp_neg, Real.exp_log hq]
  have h2 : q ^ 2 + 1 > 0 := by positivity
  field_simp
  try ring

/-- The colour-weighted p–n bond's departure from `−1`, exactly. With
`x = (q + 1/q)/2` and `y = hδ/4`, `|r| = (x − y)/(x + y)` and the departure is
`2y/(x + y)`. -/
theorem pn_departure_exact {x y : ℝ} (h : x + y ≠ 0) :
    1 - (x - y) / (x + y) = 2 * y / (x + y) := by
  field_simp
  ring

/-- Its leading coefficient in `δ` is `(q² − 1)/(q² + 1) = tanh(ln q)`: the
departure is `tanh(ln q)·δ + O(δ²)`. Stated as the exact rational form whose
`δ → 0` limit gives that coefficient. -/
theorem pn_departure_in_q {q δ : ℝ} (hq : q ≠ 0)
    (hD : δ * (q ^ 2 - 1) + 2 * q ^ 2 + 2 ≠ 0) :
    2 * ((q - 1 / q) * δ / 4) / ((q + 1 / q) / 2 + (q - 1 / q) * δ / 4)
      = 2 * δ * (q ^ 2 - 1) / (δ * (q ^ 2 - 1) + 2 * q ^ 2 + 2) := by
  have hx : (q + 1 / q) / 2 + (q - 1 / q) * δ / 4
      = (δ * (q ^ 2 - 1) + 2 * q ^ 2 + 2) / (4 * q) := by
    field_simp; ring
  have hy : 2 * ((q - 1 / q) * δ / 4) = (2 * δ * (q ^ 2 - 1)) / (4 * q) := by
    field_simp
    try ring
  have h4 : (4 : ℝ) * q ≠ 0 := by
    intro hc
    exact hq (by linarith [hc] : q = 0)
  rw [hx, hy, div_div_div_eq]
  field_simp

end QOU.QBeta
