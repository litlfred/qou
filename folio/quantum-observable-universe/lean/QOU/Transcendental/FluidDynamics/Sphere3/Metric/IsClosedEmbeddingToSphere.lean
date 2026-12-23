import QOU.Transcendental.FluidDynamics.Sphere3.Metric.DistLePi
import QOU.Transcendental.FluidDynamics.Sphere3.Metric.NormSubLeDist
import QOU.Transcendental.FluidDynamics.Sphere3.Metric.ToSphereSurjective

/-!
# The unit 3-sphere with its geodesic distance: `isClosedEmbedding_toSphere`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

Archimedean step: T3 `isClosedEmbedding_toSphere`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

/-- The topology is that of the unit sphere of `ℝ⁴`. -/
theorem isClosedEmbedding_toSphere : IsClosedEmbedding toSphere := by
  -- the topology is that of `ℝ⁴`
  have isEmbedding_v : IsEmbedding v := by
    refine ⟨isInducing_iff_nhds.2 fun p => ?_, fun _ _ h => S3.ext h⟩
    apply le_antisymm
    · rw [← Filter.map_le_iff_le_comap]
      change Filter.Tendsto v (𝓝 p) (𝓝 p.v)
      have h1 : Filter.Tendsto (fun q : S3 => dist q p) (𝓝 p) (𝓝 0) :=
        tendsto_iff_dist_tendsto_zero.1 Filter.tendsto_id
      exact tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun _ => dist_nonneg)
        (fun q => (dist_eq_norm q.v p.v).trans_le (norm_sub_le_dist q p)) h1)
    · rw [Metric.nhds_basis_ball.ge_iff]
      intro R hR
      rw [Filter.mem_comap]
      have hc : Continuous fun x : E4 => arccos ⟪x, p.v⟫ := by fun_prop
      have hd : ∀ q : S3, arccos ⟪q.v, p.v⟫ = dist q p := fun q => by
        rw [← cos_dist, arccos_cos dist_nonneg (dist_le_pi _ _)]
      refine ⟨{x | arccos ⟪x, p.v⟫ < R}, (isOpen_lt hc continuous_const).mem_nhds ?_, fun q hq => ?_⟩
      · change arccos ⟪p.v, p.v⟫ < R
        rw [hd, dist_self]; exact hR
      · rw [Metric.mem_ball, ← hd]; exact hq
  refine ⟨IsEmbedding.of_comp ?_ continuous_subtype_val isEmbedding_v, ?_⟩
  · exact isEmbedding_v.continuous.subtype_mk _
  · rw [toSphere_surjective.range_eq]; exact isClosed_univ

end S3

end QOU.FluidDynamics
