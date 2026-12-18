import QOU.Transcendental.MassTheory.SurfaceExponentIsDimension.ChainEqPerNucleonExp

/-!
# `SurfaceExponentIsDimension`, step 3 of 5: `perNucleonExp_exponent_inj`

Split from `QOU.Transcendental.MassTheory.SurfaceExponentIsDimension` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SurfaceExponentIsDimension.lean`.

Archimedean step: T3 perNucleonExp_exponent_inj
-/

namespace QOU.Mass.SurfaceExponentIsDimension
open QOU.Mass.CoordinationSurfaceDeficit

/-- **Distinct exponents are distinct laws.** If two laws with the same nonzero amplitude agree
at every `A > 0`, their exponents are equal. So the exponent is not free: measuring it measures
`1/d`, and no choice of the other constants can disguise a wrong dimension. -/
theorem perNucleonExp_exponent_inj (a b p p' : ℝ) (hb : b ≠ 0)
    (h : ∀ A : ℝ, 0 < A → perNucleonExp a b p A = perNucleonExp a b p' A) : p = p' := by
  have h2 := h 2 (by norm_num)
  unfold perNucleonExp at h2
  have hrp : (2 : ℝ) ^ (-p) = (2 : ℝ) ^ (-p') := by
    have : b * (2 : ℝ) ^ (-p) = b * (2 : ℝ) ^ (-p') := by linarith
    exact mul_left_cancel₀ hb this
  have h2pos : (1 : ℝ) < (2 : ℝ) := by norm_num
  have hle : -p ≤ -p' := (Real.rpow_le_rpow_left_iff h2pos).mp (le_of_eq hrp)
  have hge : -p' ≤ -p := (Real.rpow_le_rpow_left_iff h2pos).mp (le_of_eq hrp.symm)
  linarith

end QOU.Mass.SurfaceExponentIsDimension
