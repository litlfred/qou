/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.HasIntegralSum

/-!
# Integrals along closed paths are periods

Archimedean step: T2 `IsTorusMap.mem_of_closed`
-/

set_option autoImplicit false

open Filter Topology unitInterval

open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]
  {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {x y : X} {c : ℂ}

theorem IsTorusMap.mem_of_closed [IsManifold 𝓘(ℂ) 1 X] {Λ : AddSubgroup ℂ} {u : X → ℂ}
    (hu : IsTorusMap Λ ω u) {γ : Path x x} (h : HasIntegral ω γ c) : c ∈ Λ := by
  obtain ⟨G, hG, rfl⟩ := h
  have h2 : IsLocallyConstant fun t : I => ((G t - u (γ t) : ℂ) : ℂ ⧸ Λ) :=
    (IsLocallyConstant.iff_eventually_eq _).2 fun z => by
      obtain ⟨W, hW, e⟩ := hG z
      obtain ⟨W', hW', e'⟩ := hu (γ z)
      have hc := γ.continuous.continuousAt (x := z)
      filter_upwards [e, hc.eventually e', hc.eventually (hW.eventually_sub_eq hW')] with w h3 h4 h5
      rw [eq_comm, QuotientAddGroup.eq, neg_add_eq_sub]
      have h6 := Λ.sub_mem e'.self_of_nhds h4
      have h7 : G w - u (γ w) - (G z - u (γ z)) =
          u (γ z) - W' (γ z) - (u (γ w) - W' (γ w)) := by
        rw [h3, e.self_of_nhds]
        linear_combination h5
      rw [h7]
      exact h6
  have h3 := h2.apply_eq_of_preconnectedSpace 0 1
  rw [QuotientAddGroup.eq, neg_add_eq_sub, γ.source, γ.target] at h3
  simpa using h3

end MathlibExt.FormPrimitive
