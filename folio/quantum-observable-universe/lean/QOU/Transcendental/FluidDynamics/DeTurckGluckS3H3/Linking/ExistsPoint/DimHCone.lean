import Mathlib.Topology.MetricSpace.HausdorffDimension
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ExistsPoint.Closed4Lipschitz
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.LinkingIntegral

/-!
# A point of the 3-sphere off two closed curves: `dimH_cone`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ExistsPoint`.

Archimedean step: T3 `dimH_cone`


-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

/-- The cone over a closed curve has Hausdorff dimension at most `2`. -/
lemma dimH_cone {a : ℝ} {γ : ℝ → S3} (h : ClosedCurve a γ) :
    dimH ((fun q : ℝ × ℝ => q.1 • (γ q.2).v) '' (Icc 0 1 ×ˢ Icc 0 a)) ≤ 2 := by
  obtain ⟨L, hL⟩ := Closed4.lipschitz (x := fun s => (γ s).v) ⟨h.nonneg, h.cont, by rw [h.closed], h.ex⟩
  have hL' : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 a, ‖(γ s).v - (γ t).v‖ ≤ L * |s - t| := fun s hs t ht => by
    rcases le_total s t with hst | hst
    · rw [norm_sub_rev, abs_sub_comm, abs_of_nonneg (sub_nonneg.2 hst)]; exact hL s hs t ht hst
    · rw [abs_of_nonneg (sub_nonneg.2 hst)]; exact hL t ht s hs hst
  have h1 : LipschitzOnWith (1 + L) (fun q : ℝ × ℝ => q.1 • (γ q.2).v) (Icc 0 1 ×ˢ Icc 0 a) := by
    refine LipschitzOnWith.of_dist_le_mul fun p hp q hq => ?_
    have e : p.1 • (γ p.2).v - q.1 • (γ q.2).v = (p.1 - q.1) • (γ p.2).v + q.1 • ((γ p.2).v - (γ q.2).v) := by module
    have d1 : |p.1 - q.1| ≤ dist p q := by rw [Prod.dist_eq, ← Real.dist_eq]; exact le_max_left _ _
    have d2 : |p.2 - q.2| ≤ dist p q := by rw [Prod.dist_eq, ← Real.dist_eq]; exact le_max_right _ _
    rw [dist_eq_norm, e, NNReal.coe_add, NNReal.coe_one, add_mul, one_mul]
    refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [norm_smul, (γ p.2).norm_v, mul_one]; exact d1
    · rw [norm_smul, Real.norm_of_nonneg hq.1.1]
      refine (mul_le_of_le_one_left (norm_nonneg _) hq.1.2).trans ((hL' _ hp.2 _ hq.2).trans ?_)
      exact mul_le_mul_of_nonneg_left d2 L.coe_nonneg
  refine h1.dimH_image_le.trans ((dimH_mono (subset_univ _)).trans (le_of_eq ?_))
  rw [Real.dimH_univ_eq_finrank]; simp [Module.finrank_prod]

end QOU.FluidDynamics.S3
