/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.ExistsLift
import QOU.Transcendental.MathlibExt.FormPrimitive.PathIntegral
import QOU.Transcendental.MathlibExt.FormPrimitive.Sum

/-!
# Integrals along closed paths

If `ω` has a primitive modulo the group `Λ`, then its integral along a closed path is in `Λ`.

Archimedean step: T2 `IsTorusMap.mem_of_closed`
-/

set_option autoImplicit false

open Filter Topology unitInterval

open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]
  {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {x y : X} {c : ℂ}

theorem HasIntegral.symm {γ : Path x y} (h : HasIntegral ω γ c) : HasIntegral ω γ.symm (-c) := by
  obtain ⟨G, hG, rfl⟩ := h
  refine ⟨G ∘ σ, hG.comp unitInterval.continuous_symm, ?_⟩
  simp

theorem HasIntegral.sum {n : ℕ} {ω : Fin n → ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {γ : Path x y}
    {c : Fin n → ℂ} (h : ∀ j, HasIntegral (ω j) γ (c j)) (a : Fin n → ℂ) :
    HasIntegral (∑ j, a j • ω j) γ (∑ j, a j * c j) := by
  choose G hG hc using h
  refine ⟨_, IsPrimAlong.sum hG a, ?_⟩
  simp only [← hc, mul_sub, Finset.sum_sub_distrib]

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

/-- **The periods of the forms `ω`**: the vectors of their integrals along one closed path through
`x`. -/
def periodSubgroup [IsManifold 𝓘(ℂ) 1 X] {n : ℕ} (ω : Fin n → ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ)
    (hω : ∀ c x, ∃ W, IsPrim (ω c) W x) (x : X) : AddSubgroup (Fin n → ℂ) where
  carrier := {v | ∃ γ : Path x x, ∀ c, HasIntegral (ω c) γ (v c)}
  zero_mem' := ⟨Path.refl x, fun c => HasIntegral.refl (hω c x)⟩
  add_mem' := by
    rintro v w ⟨γ, h⟩ ⟨γ', h'⟩
    exact ⟨γ.trans γ', fun c => (h c).trans (h' c)⟩
  neg_mem' := by
    rintro v ⟨γ, h⟩
    exact ⟨γ.symm, fun c => (h c).symm⟩

/-- The periods do not depend on the point. -/
theorem periodSubgroup_le [IsManifold 𝓘(ℂ) 1 X] {n : ℕ} {ω : Fin n → ∀ x : X,
    TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ}
    (hω : ∀ c x, ∃ W, IsPrim (ω c) W x) {δ : Path x y} {d : Fin n → ℂ}
    (hd : ∀ c, HasIntegral (ω c) δ (d c)) : periodSubgroup ω hω y ≤ periodSubgroup ω hω x := by
  rintro v ⟨γ, h⟩
  refine ⟨(δ.trans γ).trans δ.symm, fun c => ?_⟩
  have h1 := ((hd c).trans (h c)).trans (hd c).symm
  rwa [show d c + v c + -d c = v c by ring] at h1

end MathlibExt.FormPrimitive
