import QOU.Transcendental.MathlibExt.InvariantFrames.FrameField

/-!
# The lift of a local automorphism to the frames preserves the parallelism

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.IsLocalAut.lift`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- The lift of a map to the frames. -/
noncomputable def lift (σ : E → E) (u : E × (E →L[ℝ] E)) : E × (E →L[ℝ] E) :=
  (σ u.1, (fderiv ℝ σ u.1).comp u.2)

/-- **The lift of a local automorphism to the frames preserves the parallelism.** -/
theorem IsLocalAut.lift [FiniteDimensional ℝ E] (G : Geometry T g J Γ) {σ : E → E}
    {u : E × (E →L[ℝ] E)} (hσ : IsLocalAut T g J σ u.1) (hu : u.2.IsInvertible) :
    lift σ u ∈ frames T ∧ ContDiffAt ℝ ∞ (lift σ) u ∧
      ∀ ξ, frameField Γ (InvariantFrames.lift σ u) ξ =
        fderiv ℝ (InvariantFrames.lift σ) u (frameField Γ u ξ) := by
  obtain ⟨hy, hy', sm, iso, -⟩ := hσ.self_of_nhds
  have dσ := (sm.differentiableAt (by simp)).hasFDerivAt
  have sm' : ContDiffAt ℝ ∞ (fderiv ℝ σ) u.1 := sm.fderiv_right (m := ∞) (by simp)
  have dσ' : HasFDerivAt (fderiv ℝ σ) (fderiv ℝ (fderiv ℝ σ) u.1) u.1 :=
    (sm'.differentiableAt (by simp)).hasFDerivAt
  have inj : Function.Injective (fderiv ℝ σ u.1).toLinearMap := by
    refine (injective_iff_map_eq_zero _).mpr fun v hv => ?_
    by_contra h
    have h1 := G.pos u.1 hy v h
    have h2 : fderiv ℝ σ u.1 v = 0 := hv
    rw [← iso, h2, map_zero] at h1
    exact lt_irrefl _ h1
  refine ⟨⟨hy', ?_⟩, ?_, fun ⟨v, A⟩ => ?_⟩
  · obtain ⟨e, he⟩ := hu
    refine ⟨e.trans (LinearEquiv.ofInjectiveEndo _ inj).toContinuousLinearEquiv, ?_⟩
    refine ContinuousLinearMap.ext fun v => ?_
    change fderiv ℝ σ u.1 (e v) = fderiv ℝ σ u.1 (u.2 v)
    rw [← he]; rfl
  · exact (sm.comp u contDiffAt_fst).prodMk ((sm'.comp u contDiffAt_fst).clm_comp contDiffAt_snd)
  · have h1 : HasFDerivAt (InvariantFrames.lift σ) _ u :=
      (dσ.comp u hasFDerivAt_fst).prodMk ((dσ'.comp u hasFDerivAt_fst).clm_comp hasFDerivAt_snd)
    rw [h1.fderiv, frameField_apply, frameField_apply]
    refine Prod.ext rfl (ContinuousLinearMap.ext fun x => ?_)
    have h2 := hσ.connection G (u.2 v) (u.2 x)
    simp only [InvariantFrames.lift, ContinuousLinearMap.sub_apply,
      ContinuousLinearMap.comp_apply, ContinuousLinearMap.prod_apply,
      ContinuousLinearMap.add_apply, ContinuousLinearMap.compL_apply,
      ContinuousLinearMap.flip_apply, ContinuousLinearMap.coe_fst', ContinuousLinearMap.coe_snd',
      Function.comp_apply, map_sub]
    rw [← h2]
    abel

end MathlibExt.InvariantFrames
