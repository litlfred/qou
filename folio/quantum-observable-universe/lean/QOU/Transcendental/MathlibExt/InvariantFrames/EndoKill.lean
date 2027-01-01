import QOU.Transcendental.MathlibExt.InvariantFrames.MetricKill

/-!
# The algebra of a frame preserves the endomorphism field

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.endo_kill`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **The algebra of a frame preserves the endomorphism field.** -/
theorem Geometry.endo_kill (G : Geometry T g J Γ) {u : E × (E →L[ℝ] E)} (hu : u ∈ frames T)
    {ξ : E × (E →L[ℝ] E)} (hξ : ξ ∈ stab (frameField Γ) (invariants T g J) u) {v v' : E}
    (hv : u.2 v' = J u.1 (u.2 v)) : fderiv ℝ J u.1 (u.2 ξ.1) (u.2 v) =
      (frameField Γ u ξ).2 v' - J u.1 ((frameField Γ u ξ).2 v) := by
  have hn := G.isOpen.mem_nhds hu.1
  have dg := ((G.metric.contDiffAt hn).differentiableAt (by simp)).hasFDerivAt
  have dJ := ((G.endo.contDiffAt hn).differentiableAt (by simp)).hasFDerivAt
  have d2 (v : E) : HasFDerivAt (fun u : E × (E →L[ℝ] E) => u.2 v) _ u :=
    hasFDerivAt_snd.clm_apply (hasFDerivAt_const v u)
  have dg1 : HasFDerivAt (fun u : E × (E →L[ℝ] E) => g u.1) _ u := dg.comp u hasFDerivAt_fst
  have dJ1 : HasFDerivAt (fun u : E × (E →L[ℝ] E) => J u.1) _ u := dJ.comp u hasFDerivAt_fst
  have key (w : E) : g u.1 (fderiv ℝ J u.1 (u.2 ξ.1) (u.2 v) -
      ((frameField Γ u ξ).2 v' - J u.1 ((frameField Γ u ξ).2 v))) (u.2 w) = 0 := by
    have h1 : (fun u : E × (E →L[ℝ] E) => g u.1 (J u.1 (u.2 v)) (u.2 w)) ∈ invariants T g J := by
      refine ⟨fun u hu => ContDiffAt.contDiffWithinAt ?_, fun σ u hσ hu => ?_⟩
      · have h2 : ContDiffAt ℝ ∞ (fun u : E × (E →L[ℝ] E) => g u.1) u :=
          ContDiffAt.comp u (G.metric.contDiffAt (G.isOpen.mem_nhds hu.1)) contDiffAt_fst
        have h3 : ContDiffAt ℝ ∞ (fun u : E × (E →L[ℝ] E) => J u.1) u :=
          ContDiffAt.comp u (G.endo.contDiffAt (G.isOpen.mem_nhds hu.1)) contDiffAt_fst
        exact (h2.clm_apply (h3.clm_apply (contDiffAt_snd.clm_apply contDiffAt_const))).clm_apply
          (contDiffAt_snd.clm_apply contDiffAt_const)
      · have h4 := hσ.self_of_nhds.2.2.2
        exact (congrArg (fun x => g (σ u.1) x (fderiv ℝ σ u.1 (u.2 w)))
          (h4.2 (u.2 v)).symm).trans (h4.1 _ _)
    have h2 := hξ _ h1
    rw [((dg1.clm_apply (dJ1.clm_apply (d2 _))).clm_apply (d2 _)).fderiv] at h2
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply,
      ContinuousLinearMap.flip_apply, ContinuousLinearMap.coe_fst', ContinuousLinearMap.coe_snd',
      ContinuousLinearMap.zero_apply, map_zero, zero_add, map_add] at h2
    have h3 : (frameField Γ u ξ).1 = u.2 ξ.1 := rfl
    have h4 := G.metric_kill hu hξ v' w
    rw [hv] at h4
    rw [h3] at h2
    simp only [map_sub, ContinuousLinearMap.sub_apply]
    linarith
  obtain ⟨e, he⟩ := hu.2
  by_contra h
  obtain ⟨w, hw⟩ := e.surjective (fderiv ℝ J u.1 (u.2 ξ.1) (u.2 v) -
      ((frameField Γ u ξ).2 v' - J u.1 ((frameField Γ u ξ).2 v)))
  have hw' : u.2 w = _ := (DFunLike.congr_fun he w).symm.trans hw
  have h1 := G.pos _ hu.1 _ (sub_ne_zero.mpr h)
  have h2 := key w
  rw [hw'] at h2
  exact h1.ne' h2

end MathlibExt.InvariantFrames
