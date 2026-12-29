import QOU.Transcendental.MathlibExt.InvariantFrames.LocalMap
import QOU.Transcendental.MathlibExt.InvariantFrames.LocalSection
import QOU.Transcendental.MathlibExt.InvariantFrames.TensorInvariants
import QOU.Transcendental.MathlibExt.InvariantFrames.UniformHomothety

/-!
# A form with values in the algebra of a frame gives a family of frames

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.Geometry.exists_frameFamily`
-/

namespace MathlibExt.InvariantFrames

open Filter Topology
open scoped ContDiff

variable {E W : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup W]
  [NormedSpace ℝ W]
  {T : Set E} {g : E → E →L[ℝ] E →L[ℝ] ℝ} {J : E → E →L[ℝ] E} {Γ : E → E →L[ℝ] E →L[ℝ] E}

/-- **A form with values in the algebra of a frame gives a family of frames**, if its first
component is onto at `0`. -/
theorem Geometry.exists_frameFamily [FiniteDimensional ℝ E] (G : Geometry T g J Γ)
    (hom : ∀ y ∈ T, ∀ y' ∈ T, ∃ σ, IsLocalAut T g J σ y ∧ σ y = y') {y₀ : E} (hy₀ : y₀ ∈ T)
    {Θ : W → W →L[ℝ] E × (E →L[ℝ] E)} (hΘ : ∀ᶠ a in 𝓝 0, ContDiffAt ℝ ∞ Θ a)
    (hΘL : ∀ᶠ a in 𝓝 0, ∀ h, Θ a h ∈
      stab (frameField Γ) (invariants T g J) (y₀, ContinuousLinearMap.id ℝ E))
    (mc : ∀ᶠ a in 𝓝 0, ∀ h k, fderiv ℝ Θ a h k - fderiv ℝ Θ a k h =
      -structureFn (frameField Γ) (y₀, ContinuousLinearMap.id ℝ E) (Θ a h) (Θ a k))
    (sur : Function.Surjective fun h => (Θ 0 h).1) :
    ∃ (q : W → E × (E →L[ℝ] E)) (s : E → W),
      IsFrameFamily g J y₀ (fun v w => g y₀ v w) (J y₀) q s ∧
        ∀ᶠ a in 𝓝 0, ∀ h v, (fderiv ℝ q a h).1 = (q a).2 v → (Θ a h).1 = v := by
  haveI := FiniteDimensional.complete ℝ E
  have h₀ : ((y₀, ContinuousLinearMap.id ℝ E) : E × (E →L[ℝ] E)) ∈ frames T :=
    ⟨hy₀, ContinuousLinearEquiv.refl ℝ E, rfl⟩
  obtain ⟨r, hr, H⟩ := (G.frameSystem hom).exists_map h₀ hΘ hΘL mc univ_mem
  obtain ⟨q, q0, hq⟩ := H.self_of_nhds fun _ _ => rfl
  have near : ∀ᶠ a in 𝓝 (0 : W), a ∈ Metric.ball (0 : W) r := Metric.ball_mem_nhds 0 hr
  have dq {a : W} (ha : a ∈ Metric.ball (0 : W) r) (h : W) :
      (fderiv ℝ q a h).1 = (q a).2 (Θ a h).1 := by
    rw [(hq a ha).2.2.2.2.fderiv]; rfl
  obtain ⟨s, s0, hs⟩ := exists_local_section (p := fun a => (q a).1) (y₀ := y₀)
    (congrArg Prod.fst q0)
    (near.mono fun a ha => contDiffAt_fst.comp a (hq a ha).2.2.2.1) (fun v => by
      obtain ⟨h, hh⟩ := sur v
      refine ⟨h, ?_⟩
      have h1 := near.self_of_nhds
      have h2 : HasFDerivAt (fun a => (q a).1) _ 0 :=
        hasFDerivAt_fst.comp (0 : W) (hq 0 h1).2.2.2.2.differentiableAt.hasFDerivAt
      rw [h2.fderiv]
      change (fderiv ℝ q 0 h).1 = v
      rw [dq h1, q0]
      exact hh)
  refine ⟨q, s, ⟨s0, near.mono fun a ha => (hq a ha).2.2.2.2.differentiableAt, hs,
    near.mono fun a ha => (hq a ha).2.1.2, near.mono fun a ha => ?_, near.mono fun a ha => ?_⟩,
    near.mono fun a ha h v hv => ?_⟩
  · exact (G.tensor_invariants (hq a ha).2.1 (hq a ha).2.2.1).2.1
  · exact (G.tensor_invariants (hq a ha).2.1 (hq a ha).2.2.1).2.2 _ fun v => rfl
  · rw [dq ha] at hv
    obtain ⟨e, he⟩ := (hq a ha).2.1.2
    rw [← he] at hv
    exact e.injective hv

end MathlibExt.InvariantFrames
