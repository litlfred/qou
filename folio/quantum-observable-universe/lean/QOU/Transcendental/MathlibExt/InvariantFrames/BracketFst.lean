import QOU.Transcendental.MathlibExt.InvariantFrames.Invariants

/-!
# The first component of the bracket in the algebra of a frame

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.bracket_fst`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **The first component of the bracket in the algebra of a frame.** -/
theorem Geometry.bracket_fst [FiniteDimensional ℝ E] (G : Geometry T g J Γ)
    {u : E × (E →L[ℝ] E)} (hu : u ∈ frames T) (ξ η : E × (E →L[ℝ] E)) :
    u.2 (structureFn (frameField Γ) u ξ η).1 =
      (frameField Γ u ξ).2 η.1 - (frameField Γ u η).2 ξ.1 := by
  obtain ⟨op, sm, inv⟩ := G.frameField_smooth
  have dE := ((sm.contDiffAt (op.mem_nhds hu)).differentiableAt (by simp)).hasFDerivAt
  have h1 : frameField Γ u (structureFn (frameField Γ) u ξ η) =
      fderiv ℝ (frameField Γ) u (frameField Γ u ξ) η -
        fderiv ℝ (frameField Γ) u (frameField Γ u η) ξ := by
    obtain ⟨e, h2⟩ := inv u hu
    rw [structureFn, ← h2, ContinuousLinearMap.inverse_equiv]
    exact e.apply_symm_apply _
  have h2 (ξ η : E × (E →L[ℝ] E)) : (fderiv ℝ (frameField Γ) u ξ η).1 = ξ.2 η.1 := by
    have h3 := (hasFDerivAt_fst (𝕜 := ℝ) (p := frameField Γ u η)).comp u
      (dE.clm_apply (hasFDerivAt_const η u))
    have h5 : HasFDerivAt (fun u : E × (E →L[ℝ] E) => u.2 η.1) _ u :=
      hasFDerivAt_snd.clm_apply (hasFDerivAt_const η.1 u)
    have h4 := DFunLike.congr_fun (h3.unique h5) ξ
    simpa using h4
  have h3 := congrArg Prod.fst h1
  rw [Prod.fst_sub, h2, h2] at h3
  exact h3

end MathlibExt.InvariantFrames
