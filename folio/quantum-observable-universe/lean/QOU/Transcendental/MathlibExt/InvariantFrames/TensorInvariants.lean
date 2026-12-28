import QOU.Transcendental.MathlibExt.InvariantFrames.Invariants

/-!
# The tensors in a frame are invariant functions

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.tensor_invariants`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **The tensors in a frame are invariant functions**: frames with the same invariants give the
same values of `g` and `J`, and these values are smooth functions of the frame. -/
theorem Geometry.tensor_invariants [FiniteDimensional ℝ E] (G : Geometry T g J Γ)
    {u u' : E × (E →L[ℝ] E)} (hu : u ∈ frames T)
    (h : ∀ φ ∈ invariants T g J, φ u = φ u') :
    ContDiffAt ℝ ∞ (fun u : E × (E →L[ℝ] E) => (g u.1, J u.1)) u ∧
    (∀ v w, g u.1 (u.2 v) (u.2 w) = g u'.1 (u'.2 v) (u'.2 w)) ∧
      ∀ J₀ : E → E, (∀ v, J u'.1 (u'.2 v) = u'.2 (J₀ v)) → ∀ v, J u.1 (u.2 v) = u.2 (J₀ v) := by
  have sg {u : E × (E →L[ℝ] E)} (hu : u ∈ frames T) :
      ContDiffAt ℝ ∞ (fun u : E × (E →L[ℝ] E) => g u.1) u :=
    (G.metric.contDiffAt (G.isOpen.mem_nhds hu.1)).comp u contDiffAt_fst
  have sJ {u : E × (E →L[ℝ] E)} (hu : u ∈ frames T) :
      ContDiffAt ℝ ∞ (fun u : E × (E →L[ℝ] E) => J u.1) u :=
    (G.endo.contDiffAt (G.isOpen.mem_nhds hu.1)).comp u contDiffAt_fst
  have met (v w : E) : (fun u : E × (E →L[ℝ] E) => g u.1 (u.2 v) (u.2 w)) ∈ invariants T g J :=
    ⟨fun u hu => (((sg hu).clm_apply (contDiffAt_snd.clm_apply contDiffAt_const)).clm_apply
      (contDiffAt_snd.clm_apply contDiffAt_const)).contDiffWithinAt,
      fun σ u hσ _ => hσ.self_of_nhds.2.2.2.1 _ _⟩
  have cpx (v w : E) : (fun u : E × (E →L[ℝ] E) => g u.1 (J u.1 (u.2 v)) (u.2 w)) ∈
      invariants T g J := by
    refine ⟨fun u hu => (((sg hu).clm_apply ((sJ hu).clm_apply (contDiffAt_snd.clm_apply
      contDiffAt_const))).clm_apply (contDiffAt_snd.clm_apply
        contDiffAt_const)).contDiffWithinAt, fun σ u hσ _ => ?_⟩
    obtain ⟨-, -, -, h1, h2⟩ := hσ.self_of_nhds
    change g (σ u.1) (J (σ u.1) (fderiv ℝ σ u.1 (u.2 v))) (fderiv ℝ σ u.1 (u.2 w)) = _
    rw [← h2, h1]
  refine ⟨(sg hu).prodMk (sJ hu), fun v w => h _ (met v w), fun J₀ hJ₀ v => ?_⟩
  by_contra hne
  have h1 := G.pos _ hu.1 _ (sub_ne_zero.mpr hne)
  obtain ⟨e, he⟩ := hu.2
  obtain ⟨w, hw⟩ : ∃ w, u.2 w = J u.1 (u.2 v) - u.2 (J₀ v) :=
    ⟨e.symm _, by rw [← he]; exact e.apply_symm_apply _⟩
  have h2 : g u.1 (J u.1 (u.2 v) - u.2 (J₀ v)) (u.2 w) = 0 := by
    have h3 := h _ (met (J₀ v) w)
    have h4 := h _ (cpx v w)
    rw [map_sub, ContinuousLinearMap.sub_apply, h3, h4, hJ₀, sub_self]
  rw [hw] at h2
  exact h1.ne' h2

end MathlibExt.InvariantFrames
