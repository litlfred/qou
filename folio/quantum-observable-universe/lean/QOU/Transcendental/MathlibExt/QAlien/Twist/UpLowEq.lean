import QOU.Transcendental.MathlibExt.QAlien.Twist.BlkLow

/-!
# The operators `t^μ` and conjugation by them: `Up.low_eq`

A step of `Twist`.

Archimedean step: T1 Up.low_eq
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Finset

namespace Slopes

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup E'] [NormedSpace ℂ E'] [NormedAddCommGroup E''] [NormedSpace ℂ E'']

variable (σ : Slopes ℂ E) (τ : Slopes ℂ E') (ρ : Slopes ℂ E'')

variable {σ τ ρ}

/-- For `t ≠ 0` and block triangular `X`, `low t X` is the conjugate by `t^μ`. -/
theorem Up.low_eq {X : E →L[ℂ] E'} (hX : Up σ τ 0 X) {t : ℂ} (ht : t ≠ 0) :
    low σ τ t X = (τ.w t⁻¹).comp (X.comp (σ.w t)) := by
  refine ext_blk σ τ fun μ ν x => ?_
  rw [blk_low, ContinuousLinearMap.comp_apply, ContinuousLinearMap.comp_apply, P_dg, dg_P, map_smul,
    map_smul, smul_smul]
  rcases lt_or_ge ν μ with h | h
  · rw [hX μ ν (by linarith), smul_zero, smul_zero]
  · rw [← zpow_natCast, Int.toNat_of_nonneg (by linarith), inv_zpow, ← zpow_neg, ← zpow_add₀ ht]
    congr 2; ring

end Slopes

end MathlibExt.QAlien
