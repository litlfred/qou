import Mathlib.Topology.MetricSpace.HausdorffDimension
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ExistsPoint.DimHCone
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.LinkingIntegral

/-!
# A point of the 3-sphere off two closed curves: `exists_off_curves`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ExistsPoint`.

Archimedean step: T3 `exists_off_curves`


-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

/-- **There is a point off two closed curves in `S³`.** -/
theorem exists_off_curves {a b : ℝ} {γ η : ℝ → S3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η) :
    ∃ p : S3, (∀ s ∈ Icc 0 a, γ s ≠ p) ∧ ∀ t ∈ Icc 0 b, η t ≠ p := by
  have h1 : dimH ((fun q : ℝ × ℝ => q.1 • (γ q.2).v) '' (Icc 0 1 ×ˢ Icc 0 a) ∪
      (fun q : ℝ × ℝ => q.1 • (η q.2).v) '' (Icc 0 1 ×ˢ Icc 0 b)) < Module.finrank ℝ E4 := by
    rw [dimH_union, finrank_euclideanSpace_fin]
    exact (max_le (dimH_cone hγ) (dimH_cone hη)).trans_lt (by norm_num)
  obtain ⟨z, hz, hzb⟩ := (dense_compl_of_dimH_lt_finrank h1).exists_mem_open (Metric.isOpen_ball (x := (0 : E4)) (ε := 1))
    ⟨0, Metric.mem_ball_self one_pos⟩
  have hz0 : z ≠ 0 := fun e => hz (Or.inl ⟨(0, 0), ⟨⟨le_rfl, zero_le_one⟩, le_rfl, hγ.nonneg⟩, by rw [e]; exact zero_smul _ _⟩)
  have hn := norm_ne_zero_iff.2 hz0
  have hzn : ‖z‖ ∈ Icc (0 : ℝ) 1 := ⟨norm_nonneg _, (mem_ball_zero_iff.1 hzb).le⟩
  have key : ∀ x : S3, x = ⟨‖z‖⁻¹ • z, norm_smul_inv_norm (𝕜 := ℝ) hz0⟩ → ‖z‖ • x.v = z := fun x e => by
    rw [e]; exact smul_inv_smul₀ hn z
  exact ⟨⟨‖z‖⁻¹ • z, norm_smul_inv_norm (𝕜 := ℝ) hz0⟩, fun s hs e => hz (Or.inl ⟨(‖z‖, s), ⟨hzn, hs⟩, key _ e⟩),
    fun t ht e => hz (Or.inr ⟨(‖z‖, t), ⟨hzn, ht⟩, key _ e⟩)⟩

end QOU.FluidDynamics.S3
