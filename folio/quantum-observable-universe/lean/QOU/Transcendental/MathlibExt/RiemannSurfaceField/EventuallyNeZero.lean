/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroAtDichotomy

set_option autoImplicit false

/-!
# The identity theorem

The set of the points near which a function vanishes is open. If every point has a punctured neighbourhood where the function is zero
or has no zeros, then the complement is open too, so on a connected surface one of the two sets is empty.

Archimedean step: T3 `eventually_ne_zero`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- **Identity theorem:** let `f` be a function on a connected Riemann surface that is, near every point `p`, either zero or without
zeros, except perhaps at `p`. If `f` is not zero near one point, then it has no zeros in a punctured neighbourhood of any point. -/
theorem eventually_ne_zero [T1Space X] [PreconnectedSpace X] {f : X → ℂ}
    (hf : ∀ p, (∀ᶠ x in 𝓝[≠] p, f x = 0) ∨ ∀ᶠ x in 𝓝[≠] p, f x ≠ 0) {q : X}
    (hq : ¬ ∀ᶠ x in 𝓝[≠] q, f x = 0) (p : X) : ∀ᶠ x in 𝓝[≠] p, f x ≠ 0 := by
  have hopen : ∀ Q : ℂ → Prop, IsOpen {p : X | ∀ᶠ x in 𝓝[≠] p, Q (f x)} := fun Q => by
    refine isOpen_iff_mem_nhds.2 fun p hp => ?_
    have h1 := eventually_eventually_nhdsWithin.2 hp
    rw [Set.mem_setOf_eq, eventually_nhdsWithin_iff] at hp
    rw [eventually_nhdsWithin_iff] at h1
    filter_upwards [h1] with x hx
    by_cases e : x = p
    · rw [e]; exact eventually_nhdsWithin_iff.2 hp
    · have h2 := hx e
      rw [(isOpen_compl_singleton (x := p)).nhdsWithin_eq e] at h2
      exact nhdsWithin_le_nhds h2
  have hc : IsClopen {p : X | ∀ᶠ x in 𝓝[≠] p, f x ≠ 0} := by
    refine ⟨⟨?_⟩, hopen fun w => w ≠ 0⟩
    have := punctured_neBot (X := X)
    convert hopen (fun w => w = 0) using 1
    ext p
    refine ⟨fun h => (hf p).resolve_right h, fun h h' => ?_⟩
    obtain ⟨x, h1, h2⟩ := (Filter.Eventually.and (show ∀ᶠ x in 𝓝[≠] p, f x = 0 from h) (show ∀ᶠ x in 𝓝[≠] p, f x ≠ 0 from h')).exists
    exact h2 h1
  have := hc.eq_univ ⟨q, (hf q).resolve_left hq⟩
  exact Set.eq_univ_iff_forall.1 this p

end RiemannSurfaceField
