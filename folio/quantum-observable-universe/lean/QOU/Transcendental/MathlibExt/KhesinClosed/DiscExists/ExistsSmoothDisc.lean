import QOU.Transcendental.MathlibExt.KhesinClosed.DiscExists.ExistsDiscMap

/-!
# Every closed curve bounds a disc: `exists_smooth_disc`

One step towards `exists_isDisc`; see `DiscExists.lean`.

Archimedean step: T1 exists_smooth_disc
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- A continuous disc is made smooth inside, with the same boundary. -/
theorem exists_smooth_disc (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {G₀ : ℂ → M}
    (hG₀ : ContinuousOn G₀ (Metric.closedBall 0 1)) :
    ∃ G : ℂ → M, ContinuousOn G (Metric.closedBall 0 1) ∧
      ContMDiffOn 𝓘(ℝ, ℂ) I 1 G (Metric.ball 0 1) ∧ ∀ w ∉ Metric.ball (0 : ℂ) 1, G w = G₀ w := by
  let B : OpenPartialHomeomorph ℂ ℂ := OpenPartialHomeomorph.univUnitBall
  have hBs : B.source = univ := rfl
  have hBt : B.target = Metric.ball 0 1 := rfl
  have hB : Continuous B := by
    have := B.continuousOn
    rwa [hBs, continuousOn_univ] at this
  have hBm : ∀ z, B z ∈ Metric.ball (0 : ℂ) 1 := fun z => B.map_source (hBs ▸ mem_univ z)
  obtain ⟨g, hg, hgd⟩ := exists_smooth_near (f := fun z => G₀ (B z)) (e := fun z => 1 - ‖B z‖) hI
    (hG₀.comp_continuous hB fun z => Metric.ball_subset_closedBall (hBm z))
    (continuous_const.sub hB.norm) fun z => sub_pos.2 (mem_ball_zero_iff.1 (hBm z))
  have hex : ∀ w : ℂ, ∃ x : M, (w ∈ Metric.ball (0 : ℂ) 1 → x = g (B.symm w)) ∧
      (w ∉ Metric.ball (0 : ℂ) 1 → x = G₀ w) := fun w => by
    by_cases hw : w ∈ Metric.ball (0 : ℂ) 1
    · exact ⟨_, fun _ => rfl, fun h => absurd hw h⟩
    · exact ⟨_, fun h => absurd h hw, fun _ => rfl⟩
  choose G G1 G2 using hex
  have hsm : ContMDiffOn 𝓘(ℝ, ℂ) I 1 G (Metric.ball 0 1) := by
    have h1 : ContDiffOn ℝ 1 B.symm (Metric.ball (0 : ℂ) 1) :=
      OpenPartialHomeomorph.contDiffOn_univUnitBall_symm
    exact (hg.comp_contMDiffOn (contMDiffOn_iff_contDiffOn.2 h1)).congr fun w hw => G1 w hw
  have hd : ∀ w ∈ Metric.closedBall (0 : ℂ) 1, dist (G w) (G₀ w) ≤ 1 - ‖w‖ := fun w hw => by
    by_cases hwb : w ∈ Metric.ball (0 : ℂ) 1
    · have h1 : B (B.symm w) = w := B.right_inv (hBt ▸ hwb)
      have h2 := hgd (B.symm w)
      rw [h1] at h2
      rw [G1 w hwb]; exact h2.le
    · rw [G2 w hwb, dist_self]
      exact sub_nonneg.2 (mem_closedBall_zero_iff.1 hw)
  refine ⟨G, fun w hw => ?_, hsm, G2⟩
  by_cases hwb : w ∈ Metric.ball (0 : ℂ) 1
  · exact (hsm.continuousOn.continuousAt (Metric.isOpen_ball.mem_nhds hwb)).continuousWithinAt
  · have h1 : ‖w‖ = 1 := le_antisymm (mem_closedBall_zero_iff.1 hw)
      (not_lt.1 fun h => hwb (mem_ball_zero_iff.2 h))
    change Tendsto G _ (𝓝 (G w))
    rw [G2 w hwb]
    refine tendsto_iff_dist_tendsto_zero.2 ?_
    have h2 : Tendsto (fun z => (1 - ‖z‖) + dist (G₀ z) (G₀ w)) (𝓝[Metric.closedBall 0 1] w)
        (𝓝 0) := by
      have h3 : Tendsto (fun z : ℂ => 1 - ‖z‖) (𝓝[Metric.closedBall 0 1] w) (𝓝 (1 - ‖w‖)) :=
        ((continuous_const.sub continuous_norm).tendsto w).mono_left nhdsWithin_le_nhds
      have h4 := h3.add (tendsto_iff_dist_tendsto_zero.1 (hG₀ w hw))
      rwa [h1, sub_self, zero_add] at h4
    refine squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg) ?_ h2
    filter_upwards [self_mem_nhdsWithin] with z hz
    exact (dist_triangle _ (G₀ z) _).trans (by linarith [hd z hz])

end MathlibExt.KhesinClosed
