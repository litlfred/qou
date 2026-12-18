import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import QOU.Transcendental.Observations.ConnectorStokesJacobianReal.StokesJacobianGtInvHbarSq

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `ConnectorStokesJacobianReal`, step 8 of 11: `inv_one_sub_exp_neg_sq_eq`

Split from `QOU.Transcendental.Observations.ConnectorStokesJacobianReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConnectorStokesJacobianReal.lean`.

Archimedean step: T1 inv_one_sub_exp_neg_sq_eq
-/

namespace QOU.Observations.ConnectorStokesJacobian
open Real Filter Topology Finset

/-! ## Item 5: the `Â²` factorisation of `1/ℏ_q²` -/

/-- The `Â` generating function `Â(x) = (x/2) / sinh(x/2)`. -/
noncomputable def Ahat (x : ℝ) : ℝ := (x / 2) / Real.sinh (x / 2)

/-- **`Â²` identity.** For real `t ≠ 0`, `1/(1 − e⁻ᵗ)² = eᵗ/t² · Â(t)²`. -/
theorem inv_one_sub_exp_neg_sq_eq {t : ℝ} (ht : t ≠ 0) :
    1 / (1 - Real.exp (-t)) ^ 2 = Real.exp t / t ^ 2 * Ahat t ^ 2 := by
  unfold Ahat
  have ha : 0 < Real.exp (t / 2) := Real.exp_pos _
  have hsh : Real.sinh (t / 2) ≠ 0 := by
    have h2 : t / 2 ≠ 0 := by intro h; apply ht; linarith
    exact Real.sinh_ne_zero.mpr h2
  have h1 : 1 - Real.exp (-t) ≠ 0 := by
    intro h
    have : Real.exp (-t) = Real.exp 0 := by rw [Real.exp_zero]; linarith
    exact ht (by simpa using Real.exp_injective this)
  have hsinh : Real.sinh (t / 2) = (Real.exp (t / 2) - (Real.exp (t / 2))⁻¹) / 2 := by
    rw [Real.sinh_eq, Real.exp_neg]
  have he : Real.exp t = Real.exp (t / 2) ^ 2 := by
    rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
  have hen : Real.exp (-t) = ((Real.exp (t / 2))⁻¹) ^ 2 := by
    rw [Real.exp_neg, he, inv_pow]
  rw [hsinh] at hsh ⊢
  rw [hen] at h1 ⊢
  rw [he]
  have hd : rexp (t / 2) - (rexp (t / 2))⁻¹ ≠ 0 := by intro hd; apply hsh; rw [hd, zero_div]
  have h := inv_one_sub_sq_eq_ahat_sq_alg (K := ℝ) (u := rexp (t / 2)) (t := t)
    (IsUnit.mk0 _ ha.ne') (IsUnit.mk0 _ ht) (IsUnit.mk0 _ two_ne_zero)
    (by rw [Ring.inverse_eq_inv']; exact IsUnit.mk0 _ hd)
  simpa only [Ring.inverse_eq_inv', div_eq_mul_inv, one_mul] using h

end QOU.Observations.ConnectorStokesJacobian
