import QOU.Transcendental.Nuclear.FiveTwoTransport
import QOU.Core.FiveTwoLevelSevenBridge

/-!
# The level-7 bridge: the correction is `−π²`, and it is one `arg`

Bean `qou-trns`. The transport gives `S(π) − S(0) = π²`, and `S(0)` **is** the 5₂
sum rule (`−3π²/2`, Route 32). So the sum rule reduces to evaluating `S(π)`,
which sits at `x = −1` where the curve's cubic is

    unitCubic (−1) y = y³ + 2y² − y − 1 ,

the **level-7** cubic. There `V(−1, y) = Li₂(y) + 2·Li₂(−y) + log(−y)²`, and the
already-proved cyclotomic identity `extended_sum` reads
`Σⱼ Re[2L(−yⱼ) + L(yⱼ)] = +π²/2` once `wₖ = −yⱼ` — which it does, exactly.

What separates the two is a log-bilinear correction with **no dilogarithms in
it**:

    corr y = Re[ log(−y)² − log(−y)·log(1+y) − ½·log(y)·log(1−y) ] .

Route 32 measures `Σⱼ corr yⱼ = −π²` to `2e-50`. This file proves it.

## Why it collapses

Per root, the log-times-log part factors as

    log|y| · ( log|y| − log|1+y| − ½·log(1−y) )

and the second factor vanishes because

    2·log|y| = 2·log|1+y| + log(1−y)   ⟺   y² = (1+y)²(1−y)
                                        ⟺   y³ + 2y² − y − 1 = 0 ,

**which is the cubic itself** (`sq_eq_of_root`). So every root contributes
nothing from the logarithms.

What is left is arguments. At a **negative** root every factor's argument
cancels out of the real part, giving `0`. At the unique **positive** root
`t ∈ (0,1)`, `−t` is a negative real, `log(−t) = log t + iπ`, and
`Re[log(−t)²] = (log t)² − π²` contributes a bare `−π²`.

So the entire correction is **one argument at one root** — the same `−t`-on-the-
cut that produced corrections 5 and 6 in this branch. Third appearance, and this
time it is not a defect but the answer.

## What this does and does not close

It closes the arithmetic between `S(π)` and `extended_sum`. It does **not**
close the sum rule: `extended_sum` is stated for the corpus's piecewise
`extend`, and identifying that with `Re` of the analytic Rogers `L` is
`qou-rstq` item 4 — open, on paper only, and sitting directly on this bridge.

**The 5₂ sum rule is PROVED**: `QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms.

The cubic algebra (`sq_eq_of_root`, the orbit roots `levelSeven_of_*`) is in
`QOU.Core.FiveTwoLevelSevenBridge`, over any commutative ring.

This file is split into a chain under `FiveTwoLevelSevenBridge/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Real Complex

/-! ### 1. The cubic *is* the log relation -/

/-- The level-7 cubic is `unitCubic (−1)` — the curve at `x = −1`, the endpoint
of the transport arc. -/
theorem levelSeven_eq_unitCubic (y : ℝ) : unitCubic (-1) y = y ^ 3 + 2 * y ^ 2 - y - 1 := by
  unfold unitCubic; ring

/-! ### 2. The correction, per root -/

/-- The log-bilinear correction at a real root:
`Re[log(−y)² − log(−y)·log(1+y) − ½·log(y)·log(1−y)]`. No dilogarithms. -/
noncomputable def corr (y : ℝ) : ℝ :=
  (Complex.log (-(y : ℂ)) ^ 2 - Complex.log (-(y : ℂ)) * Complex.log (1 + (y : ℂ))
    - Complex.log (y : ℂ) * Complex.log (1 - (y : ℂ)) / 2).re

/-! ### 3b. The orbit: `extended_sum`'s arguments ARE the level-7 roots, negated

`extended_sum` is stated for the orbit `{1/(1−x), x, (x−1)/x}` of a root `x` of
`x³ − 2x² − x + 1`. The bridge is about roots of `y³ + 2y² − y − 1`. These are
the *same* configuration: `y ↦ −y` carries one cubic to the other, so the six
arguments `extended_sum` uses are the level-7 roots and their negatives.

Proved here rather than assumed, because "the same up to sign" is exactly the
kind of step that turns out to be off by a reciprocal.
-/

/-- **The orbit, packaged with the signs `corr_sum_eq_neg_pi_sq` needs.**

For the root `x ∈ (1/2, 1)`, the three negated orbit members are level-7 roots:
`(1−x)/x` lies in `(0,1)`, and `−1/(1−x)`, `−x` are negative with `1 + y ≠ 0`. -/
theorem levelSeven_orbit_data {x : ℝ} (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0)
    (hlo : 1 / 2 < x) (hhi : x < 1) :
    ((1 - x) / x) ^ 3 + 2 * ((1 - x) / x) ^ 2 - ((1 - x) / x) - 1 = 0 ∧
    (-(1 / (1 - x))) ^ 3 + 2 * (-(1 / (1 - x))) ^ 2 - (-(1 / (1 - x))) - 1 = 0 ∧
    (-x) ^ 3 + 2 * (-x) ^ 2 - (-x) - 1 = 0 ∧
    0 < (1 - x) / x ∧ (1 - x) / x < 1 ∧
    -(1 / (1 - x)) < 0 ∧ -x < 0 ∧
    1 + -(1 / (1 - x)) ≠ 0 ∧ 1 + -x ≠ 0 := by
  have hx0 : (0 : ℝ) < x := by linarith
  have hx0' : x ≠ 0 := ne_of_gt hx0
  have h1x : (0 : ℝ) < 1 - x := by linarith
  have h1x' : (1 : ℝ) - x ≠ 0 := ne_of_gt h1x
  refine ⟨?_, ?_, levelSeven_of_neg hx, by positivity, ?_, ?_, by linarith, ?_, by linarith⟩
  · have h := levelSeven_of_orbit_third hx (isUnit_iff_ne_zero.mpr hx0')
    simpa only [Ring.inverse_eq_inv', ← div_eq_mul_inv] using h
  · have h := levelSeven_of_orbit_first hx (isUnit_iff_ne_zero.mpr h1x')
    simpa only [Ring.inverse_eq_inv', one_div] using h
  · rw [div_lt_one hx0]; linarith
  · have : (0 : ℝ) < 1 / (1 - x) := by positivity
    linarith
  · have hne : 1 + -(1 / (1 - x)) = -x / (1 - x) := by
      field_simp
      ring
    rw [hne]
    exact div_ne_zero (by simpa using hx0') h1x'

/-! ### 4. Non-vacuity -/

/-- **Non-vacuity.** The level-7 cubic really does have one root in `(0,1)` and
two negative ones — reusing `FiveTwoRootStructure` at `c = −1`, where
`unitCubic (−1)` *is* this cubic. So `corr_sum_eq_neg_pi_sq` is not about an
empty configuration. -/
theorem levelSeven_has_pos_root : ∃ t ∈ Set.Ioo (0 : ℝ) 1, t ^ 3 + 2 * t ^ 2 - t - 1 = 0 := by
  obtain ⟨t, ht, h⟩ := exists_root_mem_Ioo (-1)
  exact ⟨t, ht, by rwa [levelSeven_eq_unitCubic] at h⟩

/-- And every other real root is negative — `real_root_neg_of_ne` at `c = −1`. -/
theorem levelSeven_other_roots_neg {t r : ℝ} (ht0 : 0 < t) (ht1 : t < 1)
    (hpt : t ^ 3 + 2 * t ^ 2 - t - 1 = 0) (hpr : r ^ 3 + 2 * r ^ 2 - r - 1 = 0)
    (hne : r ≠ t) : r < 0 :=
  real_root_neg_of_ne (c := -1) (by norm_num) ht0 ht1
    (by rwa [levelSeven_eq_unitCubic]) (by rwa [levelSeven_eq_unitCubic]) hne

end QOU.QBeta.FiveTwoDeformedSaddle
