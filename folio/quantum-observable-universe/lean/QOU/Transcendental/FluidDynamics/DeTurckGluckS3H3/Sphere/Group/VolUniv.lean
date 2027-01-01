import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group.Structure4

/-!
# The 3-sphere as the group of unit quaternions: `vol_univ`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Group`.

Archimedean step: T2 `vol_univ`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §4.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open scoped Pointwise

namespace QOU.FluidDynamics.S3

lemma vol_univ : vol univ = ENNReal.ofReal (2 * π ^ 2) := by
  let m : S3 := ⟨-(1 : S3).v, by rw [norm_neg, (1 : S3).norm_v]⟩
  have h : (univ : Set S3) = Metric.ball 1 π ∪ {m} := by
    refine (eq_univ_of_forall fun x => ?_).symm
    rcases (S3.dist_le_pi x 1).lt_or_eq with h | h
    · exact Or.inl h
    · refine Or.inr (S3.ext ?_)
      have e := cos_dist 1 x
      rw [dist_comm, h, cos_pi] at e
      exact (inner_eq_neg_one_iff 1 x).1 e.symm
  have hm : vol {m} = 0 := DeTurckGluck.sphereSpace.vol_singleton m
  refine le_antisymm ?_ ?_
  · rw [h]
    refine (measure_union_le _ _).trans ?_
    rw [hm, add_zero, vol_ball _ pi_pos le_rfl, sin_pi, zero_mul, sub_zero, mul_assoc, ← sq]
  · refine le_trans (le_of_eq ?_) (measure_mono (subset_univ (Metric.ball 1 π)))
    rw [vol_ball _ pi_pos le_rfl, sin_pi, zero_mul, sub_zero, mul_assoc, ← sq]

end QOU.FluidDynamics.S3
