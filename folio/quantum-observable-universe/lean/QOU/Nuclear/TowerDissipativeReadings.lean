/-
# The E₀ tower factor under the dissipative sign: two readings

`QOU.QBeta.towerSum_of_const` (`TowerGeometricSum.lean`) gives the ruled E₀ tower factor
`1/(1 - x)`, `x = ℏ_q²`, as the series `Σ_{k≥0} xᵏ` with every level added with a plus sign.
PR #11039 (`QOU.Observations.BraneTowerResolvent`) shows the corpus q-heat equation
`∂ₜu = −Δ_q u` is dissipative, so on a mode the tower is the resolvent form `x/(1+x)`, whose
expansion alternates in sign.

Two readings of the E₀ factor are compatible with that sign, and nothing in the corpus picks
one (bean `qou-y3bm`, issue #11048):

* **A** keeps the order-zero term and adds the resolvent tower: `1 + x/(1+x) = (1+2x)/(1+x)`.
* **B** alternates from the first level: `Σ_{k≥0} (−x)ᵏ = 1/(1+x)`.

This file proves the facts that separate them. Nothing here selects a reading.

**Status (owner ruling 2026-12-03).** The ruled factor `1/(1 − x)` stays canonical. Readings A
and B are kept as labelled backup alternatives ("Keep the other Tower as back up").

* `readingA_eq`: `A = (1+2x)/(1+x)`.
* `ruled_sub_readingA`: `1/(1−x) − A = 2x²/(1−x²)`, so A agrees with the ruled factor to
  second order in `x`.
* `readingA_add_readingB`: `(A − 1) + (B − 1) = 0`. The two readings are mirror images about
  the order-zero value.
* `one_lt_readingA`, `readingB_lt_one`: A raises E₀ and B lowers it, for every `x > 0`.
* `readingB_hasSum`: for `0 ≤ x < 1` the alternating series sums to B.

At the proton pin `x = ℏ_q² = 0.0098171865…`: ruled `+0.99145 %`, A `+0.97217 %`,
B `−0.97217 %` (`computations/probes/heat_gap_sweep/probe.py`; not used in any proof).
-/
import Mathlib.Analysis.SpecificLimits.Normed

namespace QOU.Nuclear.TowerDissipativeReadings

/-- The ruled E₀ tower factor, all levels with a plus sign. -/
noncomputable def ruled (x : ℝ) : ℝ := 1 / (1 - x)

/-- Reading A: order-zero term plus the resolvent tower `x/(1+x)`. -/
noncomputable def readingA (x : ℝ) : ℝ := 1 + x / (1 + x)

/-- Reading B: the tower alternates from the first level. -/
noncomputable def readingB (x : ℝ) : ℝ := 1 / (1 + x)

theorem readingA_eq (x : ℝ) (hx : 0 ≤ x) : readingA x = (1 + 2 * x) / (1 + x) := by
  unfold readingA
  have h : (1 + x) ≠ 0 := by linarith
  field_simp
  ring

theorem ruled_sub_readingA (x : ℝ) (hx : 0 ≤ x) (hx1 : x < 1) :
    ruled x - readingA x = 2 * x ^ 2 / (1 - x ^ 2) := by
  unfold ruled readingA
  have h1 : (1 - x) ≠ 0 := by linarith
  have h2 : (1 + x) ≠ 0 := by linarith
  have h3 : (1 - x ^ 2) ≠ 0 := by nlinarith
  field_simp
  ring

theorem readingA_add_readingB (x : ℝ) (hx : 0 ≤ x) :
    (readingA x - 1) + (readingB x - 1) = 0 := by
  unfold readingA readingB
  have h : (1 + x) ≠ 0 := by linarith
  field_simp
  ring

theorem one_lt_readingA (x : ℝ) (hx : 0 < x) : 1 < readingA x := by
  unfold readingA
  have : 0 < x / (1 + x) := by positivity
  linarith

theorem readingB_lt_one (x : ℝ) (hx : 0 < x) : readingB x < 1 := by
  unfold readingB
  rw [div_lt_one (by linarith)]
  linarith

theorem readingB_hasSum (x : ℝ) (hx : 0 ≤ x) (hx1 : x < 1) :
    HasSum (fun n : ℕ => (-x) ^ n) (readingB x) := by
  have habs : |(-x)| < 1 := by rw [abs_neg, abs_of_nonneg hx]; exact hx1
  have hg := hasSum_geometric_of_abs_lt_one habs
  have hval : (1 - -x)⁻¹ = readingB x := by
    unfold readingB
    rw [sub_neg_eq_add, one_div]
  rwa [hval] at hg

end QOU.Nuclear.TowerDissipativeReadings
