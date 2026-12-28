import QOU.Transcendental.MathlibExt.InvariantFrames.BaseMap
import QOU.Transcendental.MathlibExt.InvariantFrames.CompactFrames

/-!
# Maps of the base with a given form, on a domain that does not depend on the frame

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.exists_uniform_base_map`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E W : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup W]
  [NormedSpace ℝ W]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **Maps of the base with a given form on the frames.** The initial value is any frame at the
point of `u₀` with the invariants of `u₀`. These frames form a compact set, so one domain `V` is
enough. -/
theorem Geometry.exists_uniform_base_map [FiniteDimensional ℝ E] (G : Geometry T g J Γ)
    (hom : ∀ y ∈ T, ∀ y' ∈ T, ∃ σ, IsLocalAut T g J σ y ∧ σ y = y') {u₀ : E × (E →L[ℝ] E)}
    (h₀ : u₀ ∈ frames T)
    {q : W → E × (E →L[ℝ] E)} (hq : ∀ᶠ a in 𝓝 0, DifferentiableAt ℝ q a)
    {s : E → W} {y₀ : E} (s0 : s y₀ = 0)
    (hs : ∀ᶠ y in 𝓝 y₀, ContDiffAt ℝ ∞ s y ∧ (q (s y)).1 = y)
    {Θ : W → W →L[ℝ] E × (E →L[ℝ] E)} (hΘ : ∀ᶠ a in 𝓝 0, ContDiffAt ℝ ∞ Θ a)
    (hΘL : ∀ᶠ a in 𝓝 0, ∀ h, Θ a h ∈ stab (frameField Γ) (invariants T g J) u₀)
    (mc : ∀ᶠ a in 𝓝 0, ∀ h k, fderiv ℝ Θ a h k - fderiv ℝ Θ a k h =
      -structureFn (frameField Γ) u₀ (Θ a h) (Θ a k)) {U : E →L[ℝ] E}
    (hU : ∀ᶠ a in 𝓝 0, ∀ h v, (fderiv ℝ q a h).1 = (q a).2 v → (Θ a h).1 = U v) :
    ∃ V ∈ 𝓝 y₀, ∀ y₁ ∈ V, ∀ e : E →L[ℝ] E, e.IsInvertible →
      (∀ φ ∈ invariants T g J, φ (u₀.1, e) = φ u₀) →
      ∃ F : E → E × (E →L[ℝ] E), F y₁ = (u₀.1, e) ∧ ∀ y ∈ V, F y ∈ frames T ∧
        (∀ φ ∈ invariants T g J, φ (F y) = φ u₀) ∧ ContDiffAt ℝ ∞ (fun y => (F y).1) y ∧
          ∀ v, fderiv ℝ (fun y => (F y).1) y ((q (s y)).2 v) = (F y).2 (U v) := by
  have key := (G.isCompact_frames h₀).induction_on
    (p := fun A => ∃ V ∈ 𝓝 y₀, ∀ y₁ ∈ V, ∀ e ∈ A, e.IsInvertible →
      (∀ φ ∈ invariants T g J, φ (u₀.1, e) = φ u₀) →
      ∃ F : E → E × (E →L[ℝ] E), F y₁ = (u₀.1, e) ∧ ∀ y ∈ V, F y ∈ frames T ∧
        (∀ φ ∈ invariants T g J, φ (F y) = φ u₀) ∧ ContDiffAt ℝ ∞ (fun y => (F y).1) y ∧
          ∀ v, fderiv ℝ (fun y => (F y).1) y ((q (s y)).2 v) = (F y).2 (U v))
    ⟨Set.univ, univ_mem, fun _ _ _ h => h.elim⟩
    (fun A B hAB ⟨V, hV, h⟩ => ⟨V, hV, fun y₁ hy e he => h y₁ hy e (hAB he)⟩)
    (fun A B ⟨V, hV, h⟩ ⟨V', hV', h'⟩ => by
      refine ⟨V ∩ V', inter_mem hV hV', fun y₁ hy e he h1 h2 => ?_⟩
      rcases he with he | he
      · obtain ⟨F, h3, h4⟩ := h y₁ hy.1 e he h1 h2
        exact ⟨F, h3, fun y hy => h4 y hy.1⟩
      · obtain ⟨F, h3, h4⟩ := h' y₁ hy.2 e he h1 h2
        exact ⟨F, h3, fun y hy => h4 y hy.2⟩)
    (fun e he => by
      have h1 : ((u₀.1, e) : E × (E →L[ℝ] E)) ∈ frames T := ⟨h₀.1, he.1⟩
      have h2 := (G.frameSystem hom).stab_eq he.2
      have h3 (ξ η : E × (E →L[ℝ] E)) : structureFn (frameField Γ) (u₀.1, e) ξ η =
          structureFn (frameField Γ) u₀ ξ η := by
        refine sub_eq_zero.mp ((Module.forall_dual_apply_eq_zero_iff ℝ _).mp fun l => ?_)
        rw [map_sub, sub_eq_zero]
        exact he.2 _ (G.invariants_closed.2 (LinearMap.toContinuousLinearMap l) ξ η)
      obtain ⟨V, hV, B, hB, H⟩ := G.exists_base_map hom h1 hq s0 hs hΘ (by rw [h2]; exact hΘL)
        (by simp only [h3]; exact mc) hU
      have c : Tendsto (fun e' : E →L[ℝ] E => (u₀.1, e')) (𝓝 e) (𝓝 (u₀.1, e)) :=
        (Continuous.prodMk_right u₀.1).tendsto e
      refine ⟨_, mem_nhdsWithin_of_mem_nhds (c hB), V, hV, fun y₁ hy e' he' h4 h5 => ?_⟩
      obtain ⟨F, k1, k2⟩ := H y₁ hy (u₀.1, e') he' fun φ hφ => (h5 φ hφ).trans (he.2 φ hφ).symm
      refine ⟨F, k1, fun y hy => ?_⟩
      obtain ⟨l1, l2, l3⟩ := k2 y hy
      exact ⟨l1, fun φ hφ => (l2 φ hφ).trans (he.2 φ hφ), l3⟩)
  obtain ⟨V, hV, h⟩ := key
  exact ⟨V, hV, fun y₁ hy e h1 h2 => h y₁ hy e ⟨h1, h2⟩ h1 h2⟩

end MathlibExt.InvariantFrames
