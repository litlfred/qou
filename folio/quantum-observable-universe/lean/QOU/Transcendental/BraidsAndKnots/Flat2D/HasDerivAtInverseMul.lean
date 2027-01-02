import QOU.Transcendental.BraidsAndKnots.Flat2D.ExistsReference2IsSol2

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `Flat2D`, step 13 of 15: `hasDerivAt_inverse_mul`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T3 hasDerivAt_inverse_mul
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-! ### Uniqueness on an open rectangle -/

/-- If `f' = Ω f`, `g' = Ω g` at `x` and `f x` is a unit, then `f⁻¹ g` is stationary at `x`. -/
theorem hasDerivAt_inverse_mul {f g : ℝ → R} {x : ℝ} {Ω : R}
    (hf : HasDerivAt f (Ω * f x) x) (hg : HasDerivAt g (Ω * g x) x) (hu : IsUnit (f x)) :
    HasDerivAt (fun t => Ring.inverse (f t) * g t) 0 x := by
  obtain ⟨u, hu⟩ := hu
  have hI : HasFDerivAt Ring.inverse (-ContinuousLinearMap.mulLeftRight ℝ R ↑u⁻¹ ↑u⁻¹) (f x) := by
    rw [← hu]; exact hasFDerivAt_ringInverse u
  have h := (hI.comp_hasDerivAt x hf).mul hg
  refine h.congr_deriv ?_
  symm
  simp only [ContinuousLinearMap.neg_apply, ContinuousLinearMap.mulLeftRight_apply,
    Function.comp_apply, neg_mul]
  rw [← hu]
  simp [mul_assoc]

end QOU.KZ.Flat2D
