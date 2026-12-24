/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingContinuousAtLift

set_option autoImplicit false

/-!
# Embeddings in a projective space: `eventually_coord_ne`

Archimedean step: T3 `eventually_coord_ne`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*}

namespace IsEmbedding

variable {F : X → X → ι → ℂ} (h : IsEmbedding F)

include h

theorem eventually_coord_ne [T1Space X] [PreconnectedSpace X] {p : X} {j : ι} (hj : F p p j ≠ 0) (q : X) :
    ∀ᶠ x in 𝓝[≠] q, F x x j ≠ 0 := by
  have key : ∀ q, ∀ᶠ x in 𝓝[≠] q, (F x x j = 0 ↔ F q x j = 0) := fun q => nhdsWithin_le_nhds ((h.scale q).mono fun x hx => by
    obtain ⟨c, hc, e⟩ := hx
    rw [e, Pi.smul_apply, smul_eq_mul, mul_eq_zero, or_iff_right hc])
  refine eventually_ne_zero (f := fun x => F x x j) (fun q => ?_) (q := p) (fun h0 => ?_) q
  · refine (MeroAt.dichotomy (f := fun x => F q x j) (h.holo q j).meromorphicAt).imp (fun h1 => ?_) fun h1 => ?_
    · filter_upwards [h1, key q] with x a b using b.2 a
    · filter_upwards [h1, key q] with x a b using fun e => a (b.1 e)
  · have h1 := nhdsWithin_le_nhds ((h.continuousAt_lift p j).eventually_ne hj) (s := {p}ᶜ)
    have := punctured_neBot p
    obtain ⟨x, a, b, c⟩ := (h0.and ((key p).and h1)).exists
    exact c (b.1 a)

end IsEmbedding

end RiemannSurfaceField
