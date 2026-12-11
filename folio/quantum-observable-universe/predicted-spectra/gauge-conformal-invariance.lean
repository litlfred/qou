import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic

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

/-! ### `thm:gauge-conformal-invariance` over a field

`T = [[q − q⁻¹, 1], [1, 0]]` has eigenvalues `q` and `−q⁻¹`, and under a
deformation `q → q'` every pole ratio `λ±ⁿ/λ±ᵐ` (`n m : ℤ`) is rescaled by
`(q'/q)^{±(n−m)}`. Stated over any field with `q, q' ≠ 0`. -/

namespace GaugeConformal

variable {K : Type*} [Field K]

/-- The transfer matrix `T_{γe}(q)`. -/
def transfer (q : K) : Matrix (Fin 2) (Fin 2) K := !![q - q⁻¹, 1; 1, 0]

/-- **Eigenvalues.** `(q, 1)` and `(−q⁻¹, 1)` are eigenvectors of `T_{γe}(q)`
    with eigenvalues `q` and `−q⁻¹`, the two roots of
    `λ² − (q − q⁻¹)λ − 1 = (λ − q)(λ + q⁻¹)`. -/
theorem transfer_eigen (q : K) (hq : q ≠ 0) :
    (transfer q).mulVec ![q, 1] = q • ![q, 1] ∧
    (transfer q).mulVec ![-q⁻¹, 1] = (-q⁻¹) • ![-q⁻¹, 1] := by
  have h : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  constructor <;> ext i <;> fin_cases i <;>
    simp [transfer, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;>
    first | ring1 | linear_combination (-1) * h | linear_combination h

/-- **Pole ratios under `q → q'`, upper eigenvalue.**
    `q'ⁿ / q'ᵐ = (q'/q)^(n−m) · qⁿ / qᵐ`. -/
theorem pole_ratio_plus (q q' : K) (hq : q ≠ 0) (hq' : q' ≠ 0) (n m : ℤ) :
    q' ^ n / q' ^ m = (q' / q) ^ (n - m) * (q ^ n / q ^ m) := by
  rw [← zpow_sub₀ hq', ← zpow_sub₀ hq, div_zpow,
    div_mul_cancel₀ _ (zpow_ne_zero _ hq)]

/-- **Pole ratios under `q → q'`, lower eigenvalue.**
    `(−q'⁻¹)ⁿ / (−q'⁻¹)ᵐ = (q'/q)^(−(n−m)) · (−q⁻¹)ⁿ / (−q⁻¹)ᵐ`. -/
theorem pole_ratio_minus (q q' : K) (hq : q ≠ 0) (hq' : q' ≠ 0) (n m : ℤ) :
    (-q'⁻¹) ^ n / (-q'⁻¹) ^ m
      = (q' / q) ^ (-(n - m)) * ((-q⁻¹) ^ n / (-q⁻¹) ^ m) := by
  have h1 : (-q'⁻¹ : K) ≠ 0 := neg_ne_zero.mpr (inv_ne_zero hq')
  have h2 : (-q⁻¹ : K) ≠ 0 := neg_ne_zero.mpr (inv_ne_zero hq)
  have e : (-q'⁻¹ : K) = (q' / q)⁻¹ * (-q⁻¹) := by field_simp
  rw [← zpow_sub₀ h1, ← zpow_sub₀ h2, e, mul_zpow, inv_zpow, zpow_neg]

/-- **`thm:gauge-conformal-invariance`.** With `α = q'/q`, the pole ratios of
    `λ₊ = q` and `λ₋ = −q⁻¹` transform by `α^{n−m}` and `α^{−(n−m)}`; in
    particular two pole pairs with the same separation are rescaled by the
    same factor. -/
theorem gauge_conformal_invariance_deformation (q q' : K) (hq : q ≠ 0) (hq' : q' ≠ 0)
    (n m : ℤ) :
    q' ^ n / q' ^ m = (q' / q) ^ (n - m) * (q ^ n / q ^ m) ∧
    (-q'⁻¹) ^ n / (-q'⁻¹) ^ m = (q' / q) ^ (-(n - m)) * ((-q⁻¹) ^ n / (-q⁻¹) ^ m) :=
  ⟨pole_ratio_plus q q' hq hq' n m, pole_ratio_minus q q' hq hq' n m⟩

end GaugeConformal

end QOU.Archimedean
