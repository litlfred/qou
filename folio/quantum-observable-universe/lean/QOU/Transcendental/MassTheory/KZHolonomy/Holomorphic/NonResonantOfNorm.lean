import QOU.BraidsAndKnots.FuchsianFormal
import Mathlib.Analysis.Normed.Ring.Units
import Mathlib.Analysis.Normed.Operator.Mul

/-!
# Small residues are not resonant

If `2 ‖D‖ < 1`, each indicial operator `X ↦ k X − [D, X]`, `k ≥ 1`, is invertible, by the Neumann series.

Archimedean step: T3 `nonResonant_of_norm`
-/

set_option autoImplicit false

namespace QOU.KZ.FuchsianFormal

theorem nonResonant_of_norm {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] {D : A} (h : 2 * ‖D‖ < 1) : NonResonant D := fun k hk => by
  let T : A →L[ℂ] A := (k : ℂ)⁻¹ • (ContinuousLinearMap.mul ℂ A D - (ContinuousLinearMap.mul ℂ A).flip D)
  have hk' : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hk0 : (k : ℂ) ≠ 0 := by exact_mod_cast hk.ne'
  have hT : ‖T‖ < 1 := by
    refine lt_of_le_of_lt (ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun X => ?_) h
    change ‖(k : ℂ)⁻¹ • (D * X - X * D)‖ ≤ _
    rw [norm_smul, norm_inv, Complex.norm_natCast]
    have e1 : ‖D * X - X * D‖ ≤ 2 * ‖D‖ * ‖X‖ := by
      refine (norm_sub_le _ _).trans ?_
      have := norm_mul_le D X
      have := norm_mul_le X D
      nlinarith
    calc (k : ℝ)⁻¹ * ‖D * X - X * D‖ ≤ 1 * ‖D * X - X * D‖ := mul_le_mul_of_nonneg_right (inv_le_one_of_one_le₀ hk') (norm_nonneg _)
      _ ≤ _ := by rw [one_mul]; exact e1
  have hb : Function.Bijective (1 - T : A →L[ℂ] A) := by
    let u := Units.oneSub T hT
    refine Function.bijective_iff_has_inverse.2 ⟨(↑u⁻¹ : A →L[ℂ] A), fun X => ?_, fun X => ?_⟩
    · exact DFunLike.congr_fun u.inv_mul X
    · exact DFunLike.congr_fun u.mul_inv X
  have he : indicial D k = fun X => (k : ℂ) • (1 - T) X := funext fun X => by
    change (k : A) * X - (D * X - X * D) = (k : ℂ) • (X - (k : ℂ)⁻¹ • (D * X - X * D))
    rw [smul_sub, smul_smul, mul_inv_cancel₀ hk0, one_smul, Nat.cast_smul_eq_nsmul, nsmul_eq_mul]
  rw [he]
  exact (Homeomorph.smulOfNeZero _ hk0).bijective.comp hb

end QOU.KZ.FuchsianFormal
