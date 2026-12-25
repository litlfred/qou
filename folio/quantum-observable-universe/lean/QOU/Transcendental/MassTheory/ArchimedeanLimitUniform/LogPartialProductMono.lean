import QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `log Φ_n(x; q)` is increasing in `x`

Bean `qou-03lh`. Each factor `1 - x qᵏ` of the denominator is positive and decreasing.
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.QPochhammer
open Finset

/-- For `0 ≤ q ≤ 1` and `0 ≤ x ≤ y < 1`, `log Φ_n(x; q) ≤ log Φ_n(y; q)`. -/
-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
theorem log_partialProductLocal_mono {q x y : ℝ} (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (hx0 : 0 ≤ x)
    (hxy : x ≤ y) (hy1 : y < 1) (n : ℕ) :
    Real.log (partialProductLocal q x n) ≤ Real.log (partialProductLocal q y n) := by
  have pos : ∀ {z : ℝ}, 0 ≤ z → z < 1 → ∀ k : ℕ, 0 < 1 - z * q ^ k := by
    intro z hz0 hz1 k
    have := mul_le_of_le_one_right hz0 (pow_le_one₀ (n := k) hq0 hq1)
    linarith
  have hy0 := hx0.trans hxy
  simp only [partialProductLocal, Real.log_inv, denomPolyLocal_eq_prod]
  refine neg_le_neg (Real.log_le_log (prod_pos fun k _ => pos hy0 hy1 k) ?_)
  refine prod_le_prod₀ (fun k _ => (pos hy0 hy1 k).le) fun k _ => ?_
  have := mul_le_mul_of_nonneg_right hxy (pow_nonneg hq0 k)
  linarith

end QOU.Archimedean
