import QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolCylinder
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolLeOfDisjoint

/-!
# Groups with a common commuting isometry: `vol_eq_top_of_translation`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `vol_eq_top_of_translation`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **A group that commutes with a translation** `(z, t) ↦ (z + c, t)`, `c ≠ 0`, keeps every height and moves `z` by the
same map at every height. So the vertical cylinder over a small disc is disjoint from its translates, and a set that
meets every orbit has infinite volume. -/
theorem vol_eq_top_of_translation {D : Subgroup (H3 ≃ᵢ H3)} [Countable D] {K : H3 → H3} {c : ℂ} (hc0 : c ≠ 0)
    (hKz : ∀ p, (K p).z = p.z + c) (hKt : ∀ p, (K p).t = p.t) (hK : ∀ f ∈ D, ∀ p, f (K p) = K (f p))
    (hU : ∃ U ∈ nhds pO, ∀ f ∈ D, f ≠ 1 → ∀ p ∈ U, f p ∉ U)
    {F : Set H3} (hF : MeasurableSet F) (hc : ∀ p, ∃ f ∈ D, f p ∈ F) : H3.vol F = ⊤ := by
  have ht : ∀ f ∈ D, ∀ p, (f p).t = p.t := fun f hf p => by
    have h1 := eq_of_dist (f.dist_eq p (K p))
    rw [hK f hf] at h1
    simp only [hKz, hKt, sub_self, sub_add_cancel_left, norm_neg] at h1
    have h2 : 0 < ‖c‖ ^ 2 := by positivity
    have h3 : p.t * p.t = (f p).t * (f p).t := mul_left_cancel₀ h2.ne' (by linarith)
    exact ((mul_self_inj_of_nonneg p.pos.le (f p).pos.le).1 h3).symm
  have hz : ∀ f ∈ D, ∀ (z : ℂ) (s t : ℝ) (hs : 0 < s) (ht : 0 < t), (f ⟨z, s, hs⟩).z = (f ⟨z, t, ht⟩).z :=
    fun f hf z s t hs ht' => by
      have h1 := eq_of_dist (f.dist_eq ⟨z, s, hs⟩ ⟨z, t, ht'⟩)
      rw [ht f hf, ht f hf] at h1
      simp only [sub_self, norm_zero] at h1
      have h2 : ‖(f ⟨z, s, hs⟩).z - (f ⟨z, t, ht'⟩).z‖ ^ 2 = 0 := by
        have := mul_right_cancel₀ (mul_pos hs ht').ne' h1
        linarith
      exact sub_eq_zero.1 (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h2))
  obtain ⟨U, hUn, hU⟩ := hU
  have hι : Continuous fun z : ℂ => (⟨z, 1, one_pos⟩ : H3) :=
    H3.isOpenEmbedding_coords.isInducing.continuous_iff.2 (by exact continuous_id.prodMk continuous_const)
  obtain ⟨r, hr, hrU⟩ := Metric.mem_nhds_iff.1 (hι.continuousAt (x := 0) hUn)
  rw [← top_le_iff, ← vol_cylinder (A := Metric.ball 0 r) measurableSet_ball (Metric.measure_ball_pos _ _ hr).ne']
  refine vol_le_of_disjoint (D := D)
    (measurableSet_ball.preimage (measurable_fst.comp H3.isOpenEmbedding_coords.measurableEmbedding.measurable)) hF hc ?_
  intro f hf hf1 p hp hfp
  refine hU f hf hf1 ⟨p.z, 1, one_pos⟩ (hrU hp) ?_
  have h1 : f ⟨p.z, 1, one_pos⟩ = ⟨(f p).z, 1, one_pos⟩ := H3.ext (hz f hf p.z 1 p.t one_pos p.pos) (ht f hf _)
  rw [h1]; exact hrU hfp

end QOU.HyperbolicVolume
