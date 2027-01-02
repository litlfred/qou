import QOU.Transcendental.MathlibExt.InvariantFrames.RightTranslate

/-!
# The frames of a locally homogeneous space are a frame system

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.frameSystem`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology Module
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **The frames of a locally homogeneous space are a frame system.** -/
theorem Geometry.frameSystem [FiniteDimensional ℝ E] (G : Geometry T g J Γ)
    (hom : ∀ y ∈ T, ∀ y' ∈ T, ∃ σ, IsLocalAut T g J σ y ∧ σ y = y') :
    FrameSystem (frameField Γ) (frames T) (invariants T g J) := by
  obtain ⟨op, sm, inv⟩ := G.frameField_smooth
  obtain ⟨cd, cb⟩ := G.invariants_closed
  have le {u u'} (hu : u ∈ frames T) (hu' : u' ∈ frames T) :
      finrank ℝ (stab (frameField Γ) (invariants T g J) u) ≤
        finrank ℝ (stab (frameField Γ) (invariants T g J) u') := by
    obtain ⟨σ, h1, h2⟩ := hom u.1 hu.1 u'.1 hu'.1
    have h3 : stab (frameField Γ) (invariants T g J) (lift σ u) =
        stab (frameField Γ) (invariants T g J) u := by
      ext ξ
      exact forall₂_congr fun φ hφ => iff_of_eq (congrArg (· = 0) ((cd φ hφ ξ).2 σ u h1 hu.2))
    obtain ⟨⟨h4, e, he⟩, -, -⟩ := h1.lift G hu.2
    obtain ⟨e', he'⟩ := hu'.2
    let h : E ≃L[ℝ] E := e'.trans e.symm
    have h5 : translate h (lift σ u) = u' := by
      refine Prod.ext h2 (ContinuousLinearMap.ext fun x => ?_)
      change (lift σ u).2 (e.symm (e' x)) = u'.2 x
      rw [← he, ← he']; exact e.apply_symm_apply _
    let F : E × (E →L[ℝ] E) →ₗ[ℝ] E × (E →L[ℝ] E) :=
      { toFun := fun ξ => (h.symm ξ.1, (h.symm : E →L[ℝ] E).comp (ξ.2.comp (h : E →L[ℝ] E)))
        map_add' := fun x y => Prod.ext (map_add _ _ _)
          (ContinuousLinearMap.ext fun z => map_add h.symm _ _)
        map_smul' := fun c x => Prod.ext (map_smul _ _ _)
          (ContinuousLinearMap.ext fun z => map_smul h.symm c _) }
    have hF : Function.Injective F := fun x y hxy => by
      refine Prod.ext (h.symm.injective (congrArg Prod.fst hxy))
        (ContinuousLinearMap.ext fun z => ?_)
      have := DFunLike.congr_fun (congrArg Prod.snd hxy) (h.symm z)
      change h.symm (x.2 (h (h.symm z))) = h.symm (y.2 (h (h.symm z))) at this
      rw [h.apply_symm_apply] at this
      exact h.symm.injective this
    have h6 : ∀ ξ ∈ stab (frameField Γ) (invariants T g J) u,
        F ξ ∈ stab (frameField Γ) (invariants T g J) u' := by
      rintro ⟨v, A⟩ hξ
      rw [← h5]
      refine ((G.mem_stab_mul h).2 _ ⟨h4, e, he⟩ _ _).mpr ?_
      rw [h3]
      convert hξ using 2
      · exact h.apply_symm_apply v
      · refine ContinuousLinearMap.ext fun x => ?_
        change h (h.symm (A (h (h.symm x)))) = A x
        rw [h.apply_symm_apply, h.apply_symm_apply]
    exact LinearMap.finrank_le_finrank_of_injective (f := F.restrict h6) fun x y hxy =>
      Subtype.ext (hF (congrArg Subtype.val hxy))
  refine ⟨op, sm, inv, fun φ hφ => hφ.1, cd, cb, fun u hu u' hu' => ?_⟩
  exact le_antisymm (le hu hu') (le hu' hu)

end MathlibExt.InvariantFrames
