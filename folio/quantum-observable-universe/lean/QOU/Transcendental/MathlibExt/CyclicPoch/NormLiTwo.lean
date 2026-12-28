import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoSummable

/-!
# An elementary bound for the dilogarithm

Archimedean step: T3 norm_cLiTwo_le_geom
-/

set_option autoImplicit false

namespace MathlibExt.CyclicPoch

open QOU.MathlibExt

/-- `|Li₂ z| ≤ |z|/(1 - |z|)` for `|z| < 1`. -/
theorem norm_cLiTwo_le_geom {z : ℂ} (hz : ‖z‖ < 1) : ‖cLiTwo z‖ ≤ ‖z‖ / (1 - ‖z‖) := by
  have h := (hasSum_geometric_of_lt_one (norm_nonneg z) hz).mul_left ‖z‖
  rw [← div_eq_mul_inv] at h
  refine tsum_of_norm_bounded h fun k => ?_
  rw [norm_div, norm_pow, norm_pow, ← pow_succ']
  refine div_le_self (by positivity) ?_
  have : ‖(k : ℂ) + 1‖ = k + 1 := by rw [← Nat.cast_succ, Complex.norm_natCast, Nat.cast_succ]
  rw [this]
  exact one_le_pow₀ (by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)])

end MathlibExt.CyclicPoch
