/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollPassClosure
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

set_option autoImplicit false

/-!
# Pass isotopy gives Δ-equivalent closures

Let `V t`, `t ∈ [0, 1]`, be families of passes with a fixed number `M` of vertices per pass
and a fixed strand permutation `σ`, whose vertices move continuously in `t` and whose pieces
never meet. Then the closures at `t = 0` and `t = 1` are Δ-equivalent.

## Why

The component through `r` has `period σ r * M` vertices at every `t`, and vertex `i` is vertex
`i % M` of the pass of `σ ^ (i / M) r`, a continuous function of `t`. At every `t` the vertex
lists are realised by the polygonal link `passClosure (V t)`. `[0, 1]` is connected, so
`PolygonalLink.deltaEquiv_of_preconnected` applies. This is `GenBraid.deltaEquiv_of_isotopy`
with the geometry of the braid taken out; every isotopy of the unrolling of a braided link is
an instance.

## What is a THEOREM here

* `deltaEquiv_passClosure_of_isotopy` — **pass isotopy: the closures of the ends of a continuous
  family of passes whose pieces never meet are Δ-equivalent.**

Archimedean step: T3 deltaEquiv_passClosure_of_isotopy

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GenBraid (reps repOf)

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}

/-- **Pass isotopy.** A family of passes over `[0, 1]` with continuously moving vertices, a
fixed permutation and jointly injective pieces at every time has Δ-equivalent closures at its
ends. -/
theorem deltaEquiv_passClosure_of_isotopy (M : ℕ) (hM : 3 ≤ M) (σ : Equiv.Perm (Fin n))
    (V : unitInterval → Fin n → ℕ → E) (hV : ∀ p k, Continuous fun t => V t p k)
    (h : ∀ t, PassInjective M σ (V t)) :
    DeltaEquiv (passClosure M σ (V 0) hM (h 0)) (passClosure M σ (V 1) hM (h 1)) := by
  have hreal : ∀ t, PolygonalLink.Realizes
      (N := fun a : Fin (reps σ).card => passN M σ (repOf σ a))
      (fun a => passVerts M σ (V t) (repOf σ a)) (passClosure M σ (V t) hM (h t)) :=
    fun t => ⟨rfl, fun _ => rfl⟩
  exact PolygonalLink.deltaEquiv_of_preconnected
    (N := fun a : Fin (reps σ).card => passN M σ (repOf σ a))
    (fun t a => passVerts M σ (V t) (repOf σ a))
    (fun a => continuous_pi fun _ => hV _ _)
    (fun t => ⟨_, hreal t⟩) 0 1 (hreal 0) (hreal 1)

end QOU.MathlibExt.PL
