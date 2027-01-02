/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.ExistsLift

/-!
# A primitive modulo a group is invariant under a map with a fixed point

If `φ` preserves the form `ω` and has a fixed point, then a primitive `u` of `ω` modulo `Λ` has the
same value modulo `Λ` at `x` and at `φ x`.

**Why.** The difference `u ∘ φ - u` is locally constant modulo `Λ`, and it is `0` at the fixed
point.

Archimedean step: T2 `IsTorusMap.sub_mem_of_fixed`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X]
  [PreconnectedSpace X] {Λ : AddSubgroup ℂ} {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {u : X → ℂ}

theorem IsTorusMap.sub_mem_of_fixed (h : IsTorusMap Λ ω u) {φ : X → X}
    (hφ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ)
    (hω : (fun x => (ω (φ x)).comp (mfderiv 𝓘(ℂ) 𝓘(ℂ) φ x)) = ω) {p : X} (hp : φ p = p) (x : X) :
    u (φ x) - u x ∈ Λ := by
  have h1 : IsLocallyConstant fun x => ((u (φ x) - u x : ℂ) : ℂ ⧸ Λ) :=
    (IsLocallyConstant.iff_eventually_eq _).2 fun y => by
      obtain ⟨W, hW, e⟩ := h y
      obtain ⟨W', hW', e'⟩ := h (φ y)
      have hc := (hφ y).continuousAt
      have h2 : IsPrim ω (W' ∘ φ) y := by
        filter_upwards [hc.eventually hW'] with x hx
        have h3 := HasMFDerivAt.comp x hx (hφ x).hasMFDerivAt
        rw [← hω]
        exact h3
      filter_upwards [e, hc.eventually e', h2.eventually_sub_eq hW] with x h3 h4 h5
      rw [eq_comm, QuotientAddGroup.eq, neg_add_eq_sub]
      have h6 := Λ.sub_mem (Λ.sub_mem h4 h3) (Λ.sub_mem e'.self_of_nhds e.self_of_nhds)
      refine (show u (φ x) - u x - (u (φ y) - u y) = _ from ?_) ▸ h6
      simp only [Function.comp_apply] at h5
      linear_combination h5
  have h2 := h1.apply_eq_of_preconnectedSpace p x
  rw [QuotientAddGroup.eq, neg_add_eq_sub, hp, sub_self, sub_zero] at h2
  exact h2

end MathlibExt.FormPrimitive
