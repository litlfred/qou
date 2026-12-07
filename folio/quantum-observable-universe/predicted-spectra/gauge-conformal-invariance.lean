import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# QOU.Archimedean.gauge_conformal_invariance
-/

namespace QOU.Archimedean

/-- The Hecke coefficient h = q - q⁻¹. -/
noncomputable def hecke (q : ℝ) : ℝ := q - 1 / q

/-- The eigenvalues of T_{γe}: λ± = ½[h ± √(h² + 4)]. -/
noncomputable def eigenvalue_plus (q : ℝ) : ℝ :=
  (hecke q + Real.sqrt (hecke q ^ 2 + 4)) / 2

noncomputable def eigenvalue_minus (q : ℝ) : ℝ :=
  (hecke q - Real.sqrt (hecke q ^ 2 + 4)) / 2

/--
Cancellation of a global scale factor in an eigenvalue-power ratio:
`(α λⁿ) / (α λᵐ) = λⁿ / λᵐ` for `α > 0`, with `λ = λ₊(q_local)`. This is
`mul_div_mul_left`. It does **not** compare two values of `q`: `q_baseline`
is unused and no deformation `q → q'` appears, so the invariance of pole ratios
under a change of substrate parameter is not proved here.
-/
theorem gauge_conformal_invariance (q_local : ℝ) (q_baseline : ℝ) (n m : ℕ) (α : ℝ) (hα : α > 0) :
    let lam_loc := eigenvalue_plus q_local
    (α * lam_loc^n) / (α * lam_loc^m) = lam_loc^n / lam_loc^m := by
  intro lam_loc
  have hα_ne_zero : α ≠ 0 := by linarith
  exact mul_div_mul_left (lam_loc^n) (lam_loc^m) hα_ne_zero

end QOU.Archimedean
