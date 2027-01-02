/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.ExistsLift

/-!
# Gluing primitives along the pieces of a surface

A compact surface is covered by the images of finitely many compact pieces, and `v i` is a primitive
of `ω` along the piece `i`. If the values of the functions `v i` at the same point of the surface
agree modulo `Λ`, then they define a primitive of `ω` modulo `Λ` on the surface.

**Why.** Near a point `p` take a primitive `W`. On the piece `i` the function `v i` differs from `W`
by a constant near each point over `p`, and this constant does not depend on the point modulo `Λ`.
The rest of the piece is compact, so its image stays away from `p`.

Archimedean step: T2 `exists_isTorusMap_of_pieces`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X] [T2Space X]
  {Z : Type*} [TopologicalSpace Z] [CompactSpace Z] {ι : Type*} [Finite ι] {Λ : AddSubgroup ℂ}
  {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ}

theorem exists_isTorusMap_of_pieces (hω : ∀ p, ∃ W, IsPrim ω W p) {q : ι → Z → X}
    (hq : ∀ i, Continuous (q i)) (hs : ∀ x, ∃ i z, q i z = x) {v : ι → Z → ℂ}
    (hv : ∀ i, IsPrimAlong ω (q i) (v i)) (h : ∀ i j z w, q i z = q j w → v i z - v j w ∈ Λ) :
    ∃ u : X → ℂ, IsTorusMap Λ ω u ∧ ∀ i z, u (q i z) - v i z ∈ Λ := by
  choose i z hz using hs
  refine ⟨fun x => v (i x) (z x), fun p => ?_, fun j w => h _ _ _ _ (hz _)⟩
  obtain ⟨W, hW⟩ := hω p
  set c := v (i p) (z p) - W p with hc
  have key : ∀ j, ∀ᶠ x in 𝓝 p, ∀ w, q j w = x → v j w - (W x + c) ∈ Λ := fun j => by
    have h1 : ∀ w, q j w = p → ∀ᶠ w' in 𝓝 w, v j w' - (W (q j w') + c) ∈ Λ := fun w hw => by
      obtain ⟨W', hW', e⟩ := hv j w
      rw [hw] at hW'
      have h2 := (hq j).continuousAt.eventually (hw ▸ hW'.eventually_sub_eq hW : ∀ᶠ x in 𝓝 (q j w),
        W' x - W x = W' p - W p)
      filter_upwards [e, h2] with w' h3 h4
      have h5 := h j (i p) w (z p) (hw.trans (hz p).symm)
      have h6 := e.self_of_nhds
      rw [hw] at h6
      refine (show v j w' - (W (q j w') + c) = v j w - v (i p) (z p) from ?_) ▸ h5
      rw [h3, h6, hc]
      linear_combination h4
    set V := interior {w | v j w - (W (q j w) + c) ∈ Λ} with hV
    have h2 : IsClosed (q j '' Vᶜ) :=
      ((isOpen_interior.isClosed_compl.isCompact).image (hq j)).isClosed
    have h3 : p ∉ q j '' Vᶜ := fun ⟨w, hw, hw'⟩ => hw (mem_interior_iff_mem_nhds.2 (h1 w hw'))
    filter_upwards [h2.isOpen_compl.mem_nhds h3] with x hx w hw
    have h4 : w ∈ V := by
      by_contra h5
      exact hx ⟨w, h5, hw⟩
    have h5 := interior_subset h4
    rw [Set.mem_setOf_eq, hw] at h5
    exact h5
  refine ⟨fun x => W x + c, ?_, ?_⟩
  · refine hW.mono fun x hx => ?_
    have := hx.add (hasMFDerivAt_const (I := 𝓘(ℂ)) (I' := 𝓘(ℂ)) c x)
    exact this.congr_mfderiv (add_zero _)
  · filter_upwards [eventually_all.2 key] with x hx
    exact hx (i x) (z x) (hz x)

end MathlibExt.FormPrimitive
