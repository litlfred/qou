import QOU.Transcendental.MathlibExt.InvariantFrames.Level
import QOU.Transcendental.MathlibExt.InvariantFrames.NearFrame
import QOU.Transcendental.MathlibExt.InvariantFrames.System
import QOU.Transcendental.MathlibExt.OpenConstantRank

/-!
# The algebra of a frame acts transitively on the tangent space

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`. The projection of the level set
to the base has constant rank, and it is open by `Geometry.exists_near_frame`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.exists_horizontal`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology Module
open scoped ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **The algebra of a frame acts transitively on the tangent space.** -/
theorem Geometry.exists_horizontal [FiniteDimensional ℝ E] (G : Geometry T g J Γ)
    (hom : ∀ y ∈ T, ∀ y' ∈ T, ∃ σ, IsLocalAut T g J σ y ∧ σ y = y') {u₀ : E × (E →L[ℝ] E)}
    (h₀ : u₀ ∈ frames T) (v : E) :
    ∃ A, (v, A) ∈ stab (frameField Γ) (invariants T g J) u₀ := by
  haveI := FiniteDimensional.complete ℝ E
  obtain ⟨p, p0, ps, pl, pd, pn⟩ := (G.frameSystem hom).exists_level h₀
  generalize stab (frameField Γ) (invariants T g J) u₀ = L at *
  let π : L →ₗ[ℝ] E := LinearMap.fst ℝ E (E →L[ℝ] E) ∘ₗ L.subtype
  let b (a : L) : E := (p a).1
  have db : ∀ᶠ a in 𝓝 0, ContDiffAt ℝ ∞ b a ∧ ∀ h, fderiv ℝ b a h = (fderiv ℝ p a h).1 := by
    filter_upwards [ps] with a ha
    refine ⟨contDiffAt_fst.comp a ha, fun h => ?_⟩
    have h1 : HasFDerivAt b _ a :=
      hasFDerivAt_fst.comp a (ha.differentiableAt (by simp)).hasFDerivAt
    rw [h1.fderiv]; rfl
  obtain ⟨e₀, he₀⟩ := h₀.2
  have d0 (h : L) : fderiv ℝ b 0 h = e₀ (π h) := by
    rw [db.self_of_nhds.2, pd, ← Prod.mk.eta (p := (h : E × (E →L[ℝ] E))), frameField_apply, ← he₀]
    rfl
  have r0 : LinearMap.range (fderiv ℝ b 0).toLinearMap =
      (LinearMap.range π).map (e₀.toLinearEquiv : E →ₗ[ℝ] E) := by
    rw [← LinearMap.range_comp]
    exact congrArg LinearMap.range (LinearMap.ext d0)
  have hsurj := surjective_fderiv_of_open (db.mono fun a h => h.1) (by
    filter_upwards [db, pl] with a k1 k2
    rw [r0, LinearEquiv.finrank_map_eq]
    obtain ⟨e, he⟩ := k2.1.2
    rw [← LinearEquiv.finrank_map_eq e.toLinearEquiv (LinearMap.range π)]
    refine Submodule.finrank_mono ?_
    rintro _ ⟨h, rfl⟩
    obtain ⟨⟨w, B⟩, h1, h2⟩ := k2.2.2 h
    refine ⟨w, ⟨⟨(w, B), h1⟩, rfl⟩, ?_⟩
    change e w = fderiv ℝ b a h
    rw [k1.2, h2, frameField_apply, ← he]; rfl) (by
    intro A hA
    change b '' A ∈ 𝓝 (p 0).1
    rw [p0]
    filter_upwards [G.exists_near_frame hom h₀ (pn A hA)] with y ⟨e, h1, h2⟩
    obtain ⟨a, h3, h4⟩ := h1 h2
    exact ⟨a, h3, congrArg Prod.fst h4⟩)
  obtain ⟨h, hh⟩ := hsurj (e₀ v)
  rw [d0] at hh
  refine ⟨(h : E × (E →L[ℝ] E)).2, ?_⟩
  rw [← e₀.injective hh]
  exact h.2

end MathlibExt.InvariantFrames
