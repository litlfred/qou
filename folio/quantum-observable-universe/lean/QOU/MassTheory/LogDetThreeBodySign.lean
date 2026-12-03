/-
# The spectral-determinant binding assembly has the wrong three-body sign

Take the grounded Laplacian `L + g·I` of the complete graph `K_N` with uniform bond weight `w`
and ground weight `g`, `r = w/g > 0`. Its eigenvalues are `g` (once) and `g + N w`
(`N − 1` times), so `f(N) = log det(L + g) − N log g = (N − 1) log(1 + N r)`. This is the
zeta-regularised determinant, the Mellin invariant of the heat trace.

The connected cumulants are `b₂ = f(2) = log(1 + 2r)` and `b₃ = f(3) − 3 b₂ =
log((1 + 3r)² / (1 + 2r)³)`. This file proves `(1 + 3r)² < (1 + 2r)³` for `r > 0`, so `b₃ < 0 < b₂`.
Under either overall sign of the binding, `b₂` and `b₃` have opposite signs. Scope (a): this
family (uniform complete graph) only. Heat-equation gap sweep, issue #11048.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic

namespace QOU.MassTheory.LogDetThreeBodySign

theorem det_ratio_lt (r : ℝ) (hr : 0 < r) : (1 + 3 * r) ^ 2 < (1 + 2 * r) ^ 3 := by
  nlinarith [sq_nonneg r, mul_pos hr hr, mul_pos (mul_pos hr hr) hr]

/-- `b₃ < 0 < b₂` for the log-det assembly on `K₃`. -/
theorem b3_neg_b2_pos (r : ℝ) (hr : 0 < r) :
    Real.log ((1 + 3 * r) ^ 2 / (1 + 2 * r) ^ 3) < 0 ∧ 0 < Real.log (1 + 2 * r) := by
  have h3 : (0 : ℝ) < (1 + 2 * r) ^ 3 := by positivity
  have h2 : (0 : ℝ) < (1 + 3 * r) ^ 2 := by positivity
  refine ⟨Real.log_neg (by positivity) ?_, Real.log_pos (by linarith)⟩
  rw [div_lt_one h3]
  exact det_ratio_lt r hr

end QOU.MassTheory.LogDetThreeBodySign
