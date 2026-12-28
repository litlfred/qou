import QOU.Transcendental.MathlibExt.InvariantFrames.Invariants

/-!
# The algebra of a frame preserves the metric

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.metric_kill`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **The algebra of a frame preserves the metric.** -/
theorem Geometry.metric_kill (G : Geometry T g J Γ) {u : E × (E →L[ℝ] E)} (hu : u ∈ frames T)
    {ξ : E × (E →L[ℝ] E)} (hξ : ξ ∈ stab (frameField Γ) (invariants T g J) u) (v w : E) :
    fderiv ℝ g u.1 (u.2 ξ.1) (u.2 v) (u.2 w) + g u.1 ((frameField Γ u ξ).2 v) (u.2 w) +
      g u.1 (u.2 v) ((frameField Γ u ξ).2 w) = 0 := by
  have dg := ((G.metric.contDiffAt (G.isOpen.mem_nhds hu.1)).differentiableAt (by simp)).hasFDerivAt
  have d2 (v : E) : HasFDerivAt (fun u : E × (E →L[ℝ] E) => u.2 v) _ u :=
    hasFDerivAt_snd.clm_apply (hasFDerivAt_const v u)
  have dg1 : HasFDerivAt (fun u : E × (E →L[ℝ] E) => g u.1) _ u := dg.comp u hasFDerivAt_fst
  have h1 : (fun u : E × (E →L[ℝ] E) => g u.1 (u.2 v) (u.2 w)) ∈ invariants T g J := by
    refine ⟨fun u hu => ContDiffAt.contDiffWithinAt ?_, fun σ u hσ hu =>
      hσ.self_of_nhds.2.2.2.1 _ _⟩
    have h2 : ContDiffAt ℝ ∞ (fun u : E × (E →L[ℝ] E) => g u.1) u :=
      ContDiffAt.comp u (G.metric.contDiffAt (G.isOpen.mem_nhds hu.1)) contDiffAt_fst
    exact (h2.clm_apply (contDiffAt_snd.clm_apply contDiffAt_const)).clm_apply
      (contDiffAt_snd.clm_apply contDiffAt_const)
  have h2 := hξ _ h1
  rw [((dg1.clm_apply (d2 _)).clm_apply (d2 _)).fderiv] at h2
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply,
    ContinuousLinearMap.flip_apply, ContinuousLinearMap.coe_fst', ContinuousLinearMap.coe_snd',
    ContinuousLinearMap.zero_apply, map_zero, zero_add] at h2
  have h3 : (frameField Γ u ξ).1 = u.2 ξ.1 := rfl
  rw [h3] at h2
  linarith

end MathlibExt.InvariantFrames
