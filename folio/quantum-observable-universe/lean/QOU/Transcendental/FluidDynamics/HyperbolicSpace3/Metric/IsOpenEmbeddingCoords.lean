import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.Coords
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.MemBallIff

/-!
# Hyperbolic 3-space, upper half-space model: `isOpenEmbedding_coords`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric`.

Archimedean step: T3 `isOpenEmbedding_coords`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

namespace H3

/-- **The topology is that of the coordinates.** -/
theorem isOpenEmbedding_coords : IsOpenEmbedding coords := by
  have hopen : IsOpen {x : ℂ × ℝ | 0 < x.2} := isOpen_lt continuous_const continuous_snd
  have hrange : range coords = {x : ℂ × ℝ | 0 < x.2} :=
    Subset.antisymm (range_subset_iff.2 pos) fun x h => ⟨⟨x.1, x.2, h⟩, rfl⟩
  refine ⟨⟨isInducing_iff_nhds.2 fun p => ?_, fun _ _ h =>
    H3.ext (congrArg Prod.fst h) (congrArg Prod.snd h)⟩, hrange ▸ hopen⟩
  apply le_antisymm
  · -- the coordinates are continuous
    rw [← Filter.map_le_iff_le_comap]
    change Filter.Tendsto coords (𝓝 p) (𝓝 (coords p))
    refine tendsto_iff_dist_tendsto_zero.2 ?_
    have hbound : ∀ q : H3, dist (coords q) (coords p) ≤ p.t * (Real.exp (dist q p) - 1) := by
      intro q
      have h := UpperHalfPlane.dist_coe_le (pt ‖p.z - q.z‖ q.t q.pos) (pt 0 p.t p.pos)
      have e : dist (pt ‖p.z - q.z‖ q.t q.pos) (pt 0 p.t p.pos) = dist q p := by
        rw [dist_comm q p, dist_def, dist_comm]
      rw [e] at h
      refine le_trans ?_ h
      have h1 := Complex.abs_re_le_norm
        ((pt ‖p.z - q.z‖ q.t q.pos : ℂ) - (pt 0 p.t p.pos : ℂ))
      have h2 := Complex.abs_im_le_norm
        ((pt ‖p.z - q.z‖ q.t q.pos : ℂ) - (pt 0 p.t p.pos : ℂ))
      change |‖p.z - q.z‖ - 0| ≤ _ at h1
      change |q.t - p.t| ≤ _ at h2
      rw [sub_zero, abs_norm] at h1
      rw [Prod.dist_eq, Complex.dist_eq (pt ‖p.z - q.z‖ q.t q.pos : ℂ)]
      refine max_le ?_ h2
      change dist q.z p.z ≤ _
      rw [dist_comm, Complex.dist_eq]
      exact h1
    refine squeeze_zero (fun _ => dist_nonneg) hbound ?_
    have h1 : Filter.Tendsto (fun q : H3 => dist q p) (𝓝 p) (𝓝 0) :=
      tendsto_iff_dist_tendsto_zero.1 Filter.tendsto_id
    have h2 := ((Real.continuous_exp.tendsto 0).comp h1).sub_const 1 |>.const_mul p.t
    simpa using h2
  · -- balls are open in the coordinates
    rw [Metric.nhds_basis_ball.ge_iff]
    intro R hR
    rw [Filter.mem_comap]
    refine ⟨{x : ℂ × ℝ | ‖x.1 - p.z‖ ^ 2 < 2 * x.2 * p.t * Real.cosh R - x.2 ^ 2 - p.t ^ 2},
      IsOpen.mem_nhds (isOpen_lt (by fun_prop) (by fun_prop)) ?_, fun q (hq : _ < _) =>
        (mem_ball_iff p q hR).2 hq⟩
    exact (mem_ball_iff p p hR).1 (Metric.mem_ball_self hR)

end H3

end QOU.FluidDynamics
