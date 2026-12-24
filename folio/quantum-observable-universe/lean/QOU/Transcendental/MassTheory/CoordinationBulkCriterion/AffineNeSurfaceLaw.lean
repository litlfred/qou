import QOU.Transcendental.MassTheory.CoordinationBulkCriterion.AffineEqPerNucleonExp

/-!
# `CoordinationBulkCriterion`, step 2 of 3: `affine_ne_surfaceLaw`

Split from `QOU.Transcendental.MassTheory.CoordinationBulkCriterion` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CoordinationBulkCriterion.lean`.

Archimedean step: T3 affine_ne_surfaceLaw
-/

set_option autoImplicit false
namespace QOU.Mass.CoordinationBulkCriterion
open QOU.Mass.SurfaceExponentIsDimension

/-- **No affine bond count is a surface law.** For `ε ≠ 0` and `β ≠ 0`, the affine law differs
from the `p` law with the same amplitude at some `A > 0`, for every `p ≠ 1`. The exponent is the
obstruction; no choice of `α`, `β` or `ε` removes it. -/
theorem affine_ne_surfaceLaw (ε α β : ℝ) (hε : ε ≠ 0) (hβ : β ≠ 0) (p : ℝ) (hp : p ≠ 1) :
    ∃ A : ℝ, 0 < A ∧
      perNucleonExp (ε * α) (-(ε * β)) 1 A ≠ perNucleonExp (ε * α) (-(ε * β)) p A := by
  by_contra hcon
  push_neg at hcon
  have hb : -(ε * β) ≠ 0 := neg_ne_zero.mpr (mul_ne_zero hε hβ)
  exact hp (perNucleonExp_exponent_inj (ε * α) (-(ε * β)) 1 p hb (fun A hA => hcon A hA)).symm

end QOU.Mass.CoordinationBulkCriterion
