import QOU.Transcendental.MassTheory.TotallyGeodesicFaces.VReflectInvolutive

/-!
# `TotallyGeodesicFaces`, step 2 of 7: `vReflect_fixed_iff`

Split from `QOU.Transcendental.MassTheory.TotallyGeodesicFaces` so that each module carries one archimedean step.
The file's overview is in `TotallyGeodesicFaces.lean`. Statement and proof unchanged.

Archimedean step: T3 vReflect_fixed_iff
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped RealInnerProductSpace

/-- **Fixed-set characterisation.**  For a unit normal, `vReflect n d` fixes `p`
iff `p` lies on the corpus vertical plane `p₀·n.1 + p₁·n.2 = d`. -/
theorem vReflect_fixed_iff {n : ℝ × ℝ} (hn : n.1 ^ 2 + n.2 ^ 2 = 1) (d : ℝ) (p : E) :
    vReflect n d p = p ↔ p 0 * n.1 + p 1 * n.2 = d := by
  rw [vReflect, sub_eq_self, smul_eq_zero, inner_verticalPlaneNormal]
  constructor
  · rintro (hs | hz)
    · have h2 : (2 : ℝ) ≠ 0 := by norm_num
      rcases mul_eq_zero.mp hs with h | h
      · exact absurd h h2
      · linear_combination h
    · exact absurd hz (verticalPlaneNormal_ne_zero hn)
  · intro hp
    left
    linear_combination 2 * hp

end QOU.Archimedean
