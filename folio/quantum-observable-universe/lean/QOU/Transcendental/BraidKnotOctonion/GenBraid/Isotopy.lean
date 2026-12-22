/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.GenBraid.Closure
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
number that does not depend on `t` (`realizes_genClosure`). Each vertex is a breakpoint vertex
`(x j, pos p j)` or a corner of a closing rectangle, which depends on `t` only through the last
breakpoint `x K`; so the vertex lists are continuous in `t` (`continuous_verts`). At every `t`
they are realised by the polygonal link `genClosure (B t)`. `[0, 1]` is connected, so
`PolygonalLink.deltaEquiv_of_preconnected` applies.

## What is a THEOREM here

* `GenBraid.realizes_genClosure` — the closure realises the vertex lists `verts B σ (repOf σ a)`.
* `GenBraid.continuous_verts` — the vertex lists of a continuous family are continuous.
* `GenBraid.deltaEquiv_of_isotopy` — **braid isotopy: the closures of the ends of a continuous
  family of braids that never meet are Δ-equivalent.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (closureRect lvl)

namespace GenBraid

variable {n K : ℕ}

/-- **The closure realises the vertex lists of its components.** Stated for any `σ` equal to
`B.perm`, so that a family with a fixed permutation has one type of vertex data. -/
theorem realizes_genClosure (B : GenBraid n K) (hB : B.Distinct) (σ : Equiv.Perm (Fin n))
    (h : B.perm = σ) :
    PolygonalLink.Realizes (N := fun a : Fin (reps σ).card => vertN K σ (repOf σ a))
      (fun a => B.verts σ (repOf σ a)) (B.genClosure hB) := by
  subst h
  exact ⟨rfl, fun _ => rfl⟩

lemma continuous_closureRect (a : ℝ) (j : ℕ) (u : ℝ) :
    Continuous fun m : ℝ => closureRect m a j u := by
  rcases j with _ | _ | _ | _ | j <;> simp only [closureRect] <;> fun_prop

section family

variable {X : Type*} [TopologicalSpace X] (B : X → GenBraid n K)

/-- The vertices of the pieces are continuous in the parameter. -/
lemma continuous_pt_zero (hx : ∀ j, Continuous fun t => (B t).x j)
    (hpos : ∀ p j, Continuous fun t => (B t).pos p j) {σ : Equiv.Perm (Fin n)}
    (hperm : ∀ t, (B t).perm = σ) (p : Fin n) (k : ℕ) :
    Continuous fun t => (B t).pt p k 0 := by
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
    · simpa using ((continuous_closureRect _ _ _).comp (hx (Fin.last K))).fst
    · simpa using ((continuous_closureRect _ _ _).comp (hx (Fin.last K))).snd
    · exact continuous_const

/-- **The vertex lists of a continuous family are continuous.** -/
lemma continuous_verts (hx : ∀ j, Continuous fun t => (B t).x j)
    (hpos : ∀ p j, Continuous fun t => (B t).pos p j) {σ : Equiv.Perm (Fin n)}
    (hperm : ∀ t, (B t).perm = σ) (r : Fin n) :
    Continuous fun t => (B t).verts σ r :=
  continuous_pi fun _ => continuous_pt_zero B hx hpos hperm _ _

end family

/-- **Braid isotopy.** A family of generic geometric braids over `[0, 1]` whose breakpoints and
strand positions are continuous in `t`, whose end permutation is constant and whose strands
never meet has Δ-equivalent closures at its ends. -/
theorem deltaEquiv_of_isotopy (B : unitInterval → GenBraid n K)
    (hx : ∀ j, Continuous fun t => (B t).x j)
    (hpos : ∀ p j, Continuous fun t => (B t).pos p j)
    (hperm : ∀ t, (B t).perm = (B 0).perm) (hD : ∀ t, (B t).Distinct) :
    DeltaEquiv ((B 0).genClosure (hD 0)) ((B 1).genClosure (hD 1)) := by
  set σ := (B 0).perm
  exact PolygonalLink.deltaEquiv_of_preconnected
    (N := fun a : Fin (reps σ).card => vertN K σ (repOf σ a))
    (fun t a => (B t).verts σ (repOf σ a))
    (fun a => continuous_verts B hx hpos hperm _)
    (fun t => ⟨_, realizes_genClosure (B t) (hD t) σ (hperm t)⟩) 0 1
    (realizes_genClosure (B 0) (hD 0) σ (hperm 0))
    (realizes_genClosure (B 1) (hD 1) σ (hperm 1))

end GenBraid

end QOU.MathlibExt.PL
