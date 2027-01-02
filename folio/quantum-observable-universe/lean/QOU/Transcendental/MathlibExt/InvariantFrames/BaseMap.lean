import QOU.Transcendental.MathlibExt.InvariantFrames.LocalMap
import QOU.Transcendental.MathlibExt.InvariantFrames.System

/-!
# Maps of the base with a given form on the frames

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`. Let `q : W → N` be a family of
frames over a second space, with a section `s` of its projection to the base. A form `Θ` on `W` with
values in the algebra of `u₀` gives a map of the base. Its derivative maps the frames `q (s y)` to
frames with the invariants of `u₀`, up to a fixed linear map `U`. The domain does not depend on the
initial value.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.exists_base_map`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E W : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup W]
  [NormedSpace ℝ W]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **Maps of the base with a given form on the frames.** -/
theorem Geometry.exists_base_map [FiniteDimensional ℝ E] (G : Geometry T g J Γ)
    (hom : ∀ y ∈ T, ∀ y' ∈ T, ∃ σ, IsLocalAut T g J σ y ∧ σ y = y') {u₀ : E × (E →L[ℝ] E)}
    (h₀ : u₀ ∈ frames T)
    -- the family of frames and its section
    {q : W → E × (E →L[ℝ] E)} (hq : ∀ᶠ a in 𝓝 0, DifferentiableAt ℝ q a)
    {s : E → W} {y₀ : E} (s0 : s y₀ = 0)
    (hs : ∀ᶠ y in 𝓝 y₀, ContDiffAt ℝ ∞ s y ∧ (q (s y)).1 = y)
    -- the form
    {Θ : W → W →L[ℝ] E × (E →L[ℝ] E)} (hΘ : ∀ᶠ a in 𝓝 0, ContDiffAt ℝ ∞ Θ a)
    (hΘL : ∀ᶠ a in 𝓝 0, ∀ h, Θ a h ∈ stab (frameField Γ) (invariants T g J) u₀)
    (mc : ∀ᶠ a in 𝓝 0, ∀ h k, fderiv ℝ Θ a h k - fderiv ℝ Θ a k h =
      -structureFn (frameField Γ) u₀ (Θ a h) (Θ a k)) {U : E →L[ℝ] E}
    (hU : ∀ᶠ a in 𝓝 0, ∀ h v, (fderiv ℝ q a h).1 = (q a).2 v → (Θ a h).1 = U v) :
    ∃ V ∈ 𝓝 y₀, ∃ B ∈ 𝓝 u₀, ∀ y₁ ∈ V, ∀ u ∈ B, (∀ φ ∈ invariants T g J, φ u = φ u₀) →
      ∃ F : E → E × (E →L[ℝ] E), F y₁ = u ∧ ∀ y ∈ V, F y ∈ frames T ∧
        (∀ φ ∈ invariants T g J, φ (F y) = φ u₀) ∧ ContDiffAt ℝ ∞ (fun y => (F y).1) y ∧
          ∀ v, fderiv ℝ (fun y => (F y).1) y ((q (s y)).2 v) = (F y).2 (U v) := by
  haveI := FiniteDimensional.complete ℝ E
  obtain ⟨r, hr, H⟩ := (G.frameSystem hom).exists_map h₀ hΘ hΘL mc univ_mem
  obtain ⟨A₁, hA₁, A₂, hA₂, H⟩ := eventually_prod_iff.mp
    (nhds_prod_eq (X := W) (Y := E × (E →L[ℝ] E)) ▸ H)
  have sc : Tendsto s (𝓝 y₀) (𝓝 0) := by
    have := hs.self_of_nhds.1.continuousAt.tendsto
    rwa [s0] at this
  refine ⟨_, inter_mem (inter_mem hs.eventually_nhds (sc.eventually hA₁))
    (inter_mem (sc (Metric.ball_mem_nhds 0 hr)) (sc.eventually (hq.and hU))), _, hA₂, ?_⟩
  rintro y₁ ⟨⟨-, h1⟩, -⟩ u hu hI
  obtain ⟨ψ, h2, h3⟩ := H h1 hu hI
  refine ⟨fun y => ψ (s y), h2, ?_⟩
  rintro y ⟨⟨k1, -⟩, k2, k3, k5⟩
  obtain ⟨-, m1, m2, m3, m4⟩ := h3 (s y) k2
  have k1' := k1.self_of_nhds
  have ds := (k1'.1.differentiableAt (by simp)).hasFDerivAt
  refine ⟨m1, m2, contDiffAt_fst.comp y (m3.comp y k1'.1), fun v => ?_⟩
  have d1 : HasFDerivAt (fun y => (ψ (s y)).1) _ y := hasFDerivAt_fst.comp y (m4.comp y ds)
  have d2 : HasFDerivAt (fun y => (q (s y)).1) _ y :=
    hasFDerivAt_fst.comp y (k3.hasFDerivAt.comp y ds)
  have d3 := d2.unique ((hasFDerivAt_id y).congr_of_eventuallyEq (k1.mono fun z hz => hz.2))
  rw [d1.fderiv]
  change (ψ (s y)).2 (Θ (s y) (fderiv ℝ s y ((q (s y)).2 v))).1 = _
  exact congrArg (ψ (s y)).2 (k5 _ v (DFunLike.congr_fun d3 _))

end MathlibExt.InvariantFrames
