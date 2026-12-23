import QOU.BraidsAndKnots.FuchsianFormal
import Mathlib.Analysis.Normed.Ring.Units
import Mathlib.Analysis.Normed.Operator.Mul

/-!
# Small residues are non-resonant

In a complete normed algebra `B`, `κ D` is non-resonant for all `κ` near `0`: for `k ≥ 1` the
operator `X ↦ k X - [κ D, X]` differs from `k` by an operator of norm at most `2 ‖κ D‖ < 1`, so it
is invertible by the geometric series. No finite dimension.

Archimedean step: T2 `eventually_nonResonant`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.KZ.FuchsianFormal Filter Topology

variable {B : Type*} [NormedRing B] [NormedAlgebra ℂ B] [CompleteSpace B]

/-- **Small residues are non-resonant.** -/
theorem eventually_nonResonant (D : B) : ∀ᶠ κ : ℂ in nhds 0, NonResonant (κ • D) := by
  let T : ℂ → B →L[ℂ] B := fun κ =>
    ContinuousLinearMap.mul ℂ B (κ • D) - (ContinuousLinearMap.mul ℂ B).flip (κ • D)
  have hT : Continuous T := by
    have h : Continuous fun κ : ℂ => κ • D := continuous_id.smul continuous_const
    exact ((ContinuousLinearMap.mul ℂ B).continuous.comp h).sub
      ((ContinuousLinearMap.mul ℂ B).flip.continuous.comp h)
  have hT0 : T 0 = 0 := by simp [T]
  have h1 : ∀ᶠ κ in 𝓝 0, ‖T κ‖ < 1 := by
    have := hT.norm.tendsto 0
    rw [hT0, norm_zero] at this
    exact this.eventually_lt_const one_pos
  filter_upwards [h1] with κ hκ k hk
  have hk0 : (k : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hk.ne'
  have hk1 : ‖(k : ℂ)⁻¹ • T κ‖ < 1 := by
    rw [norm_smul, norm_inv, Complex.norm_natCast]
    have : (k : ℝ)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by exact_mod_cast hk)
    exact (mul_le_of_le_one_left (norm_nonneg _) this).trans_lt hκ
  have hu : IsUnit (1 - (k : ℂ)⁻¹ • T κ) := isUnit_one_sub_of_norm_lt_one hk1
  have hb := (MulAction.bijective (Units.mk0 (k : ℂ) hk0)).comp
    (ContinuousLinearEquiv.unitsEquiv ℂ B hu.unit).bijective
  convert hb using 1
  funext X
  show (k : B) * X - (κ • D * X - X * (κ • D)) =
    (k : ℂ) • (X - (k : ℂ)⁻¹ • (κ • D * X - X * (κ • D)))
  rw [smul_sub, smul_smul, mul_inv_cancel₀ hk0, one_smul, Nat.cast_smul_eq_nsmul, nsmul_eq_mul]

end KZHolonomy.Cabling
