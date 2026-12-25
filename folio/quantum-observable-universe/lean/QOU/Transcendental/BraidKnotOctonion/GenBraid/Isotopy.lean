/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.GenBraid.Closure
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

set_option autoImplicit false

/-!
# Braid isotopy gives Δ-equivalent closures

Let `B t`, `t ∈ [0, 1]`, be generic geometric braids with `K` strip pieces whose breakpoints and
strand positions move continuously in `t`, whose end permutation does not change, and whose
strands never meet. Then the closures of `B 0` and `B 1` are Δ-equivalent.

## Why

The closure of `B t` has one component per cycle of the fixed permutation `σ`, and the
component through `r` is `polyOf ℝ (verts (B t) σ r)` with `period σ r * (K + 5)` vertices, a
number that does not depend on `t`. Each vertex is a breakpoint vertex
`(x j, pos p j)` or a corner of a closing rectangle, which depends on `t` only through the last
breakpoint `x K`; so the vertex lists are continuous in `t`. At every `t`
they are realised by the polygonal link `genClosure (B t)`. `[0, 1]` is connected, so
`PolygonalLink.deltaEquiv_of_preconnected` applies.

## What is a THEOREM here

* `GenBraid.deltaEquiv_of_isotopy` — **braid isotopy: the closures of the ends of a continuous
  family of braids that never meet are Δ-equivalent.**

This is the one archimedean statement of the generic-braid package; every other module of it
(`QOU.BraidsAndKnots.GenBraid.*`, `BraidKnotOctonion.Topology.PL.GenBraid.*`) is algebraic.

Archimedean step: T3 deltaEquiv_of_isotopy

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (closureRect)

namespace GenBraid

variable {n K : ℕ}

/-- **Braid isotopy.** A family of generic geometric braids over `[0, 1]` whose breakpoints and
strand positions are continuous in `t`, whose end permutation is constant and whose strands
never meet has Δ-equivalent closures at its ends. -/
theorem deltaEquiv_of_isotopy (B : unitInterval → GenBraid n K)
    (hx : ∀ j, Continuous fun t => (B t).x j)
    (hpos : ∀ p j, Continuous fun t => (B t).pos p j)
    (hperm : ∀ t, (B t).perm = (B 0).perm) (hD : ∀ t, (B t).Distinct) :
    DeltaEquiv ((B 0).genClosure (hD 0)) ((B 1).genClosure (hD 1)) := by
  -- Each closure realises the vertex lists of its components, with a vertex count that
  -- depends only on the permutation.
  have hreal : ∀ (C : GenBraid n K) (hC : C.Distinct) (τ : Equiv.Perm (Fin n)), C.perm = τ →
      PolygonalLink.Realizes (N := fun a : Fin (reps τ).card => vertN K τ (repOf τ a))
        (fun a => C.verts τ (repOf τ a)) (C.genClosure hC) := by
    intro C hC τ h
    subst h
    exact ⟨rfl, fun _ => rfl⟩
  set σ := (B 0).perm
  -- The corners of the closing rectangles move continuously with the last breakpoint.
  have hrect : ∀ (a : ℝ) (j : ℕ) (u : ℝ), Continuous fun m : ℝ => closureRect m a j u := by
    intro a j u
    rcases j with _ | _ | _ | _ | j <;> simp only [closureRect] <;> fun_prop
  -- So every vertex, and hence every vertex list, is continuous in `t`.
  have hpt : ∀ (p : Fin n) (k : ℕ), Continuous fun t => (B t).pt p k 0 := by
    intro p k
    by_cases hk : k < K
    · simp only [fun t => (B t).pt_strip p hk 0, xlerp_zero, lerpYZ_zero]
      refine continuous_pi fun i => ?_
      fin_cases i
      · simpa using hx _
      · simpa using (hpos p _).fst
      · simpa using (hpos p _).snd
    · simp only [fun t => (B t).pt_arc p hk 0, hperm]
      refine continuous_pi fun i => ?_
      fin_cases i
      · simpa using ((hrect _ _ _).comp (hx (Fin.last K))).fst
      · simpa using ((hrect _ _ _).comp (hx (Fin.last K))).snd
      · exact continuous_const
  -- `[0, 1]` is connected, so the realised links at the two ends are Δ-equivalent.
  exact PolygonalLink.deltaEquiv_of_preconnected
    (N := fun a : Fin (reps σ).card => vertN K σ (repOf σ a))
    (fun t a => (B t).verts σ (repOf σ a))
    (fun a => continuous_pi fun _ => hpt _ _)
    (fun t => ⟨_, hreal _ (hD t) σ (hperm t)⟩) 0 1
    (hreal _ (hD 0) σ (hperm 0)) (hreal _ (hD 1) σ (hperm 1))

end GenBraid

end QOU.MathlibExt.PL
