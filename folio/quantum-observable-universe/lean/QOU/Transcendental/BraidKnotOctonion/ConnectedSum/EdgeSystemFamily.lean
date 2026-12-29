/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.EdgeSystem
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected
import Mathlib.Topology.LocallyConstant.Basic

set_option autoImplicit false

/-!
# Continuous families of edge systems

Let the edges `(s x i, t x i)` of an edge system move continuously with `x ∈ [0, 1]` and form an
edge system at every `x`. Which edge follows which cannot change along the way: the condition
`t x i = s x j` is closed in `x`, there are finitely many `j`, and `[0, 1]` is connected. So the
links at the two ends have the same cycles, and `PolygonalLink.deltaEquiv_of_preconnected`
applies to their vertex lists.

## What is a THEOREM here

* `EdgeSystem.deltaEquiv_of_family` : **the links at the ends of a continuous family of edge
  systems are Δ-equivalent.**

Archimedean step: T3 deltaEquiv_of_family

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Topology

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {I : Type*}

namespace EdgeSystem

/-- **The links at the ends of a continuous family of edge systems are Δ-equivalent.** -/
theorem deltaEquiv_of_family [Finite I] (s t : unitInterval → I → E)
    (hs : ∀ i, Continuous fun x => s x i) (ht : ∀ i, Continuous fun x => t x i)
    (h : ∀ x, EdgeSystem ℝ (s x) (t x)) {L L' : PolygonalLink ℝ E}
    (hL : L.dedges = edgeSet (s 0) (t 0)) (hL' : L'.dedges = edgeSet (s 1) (t 1)) :
    DeltaEquiv L L' := by
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin I
  choose σ hσ using fun x => (h x).exists_perm
  -- the successor of an edge does not change
  have hconst : ∀ x i, σ x i = σ 0 i := by
    intro x i
    have hiff : ∀ x j, σ x i = j ↔ t x i = s x j := fun x j =>
      ⟨fun hj => by rw [hσ x i, hj], fun hj => (h x).start_injective ((hσ x i).symm.trans hj)⟩
    have hclosed : ∀ j, IsClosed {x | σ x i = j} := fun j => by
      simp only [hiff]
      exact isClosed_eq (ht i) (hs j)
    have hloc : IsLocallyConstant fun x => σ x i := by
      rw [IsLocallyConstant.iff_isOpen_fiber]
      intro j
      have : {x | σ x i = j} = (⋃ k ∈ {k : I | k ≠ j}, {x | σ x i = k})ᶜ := by
        ext x
        simp only [mem_setOf_eq, mem_compl_iff, mem_iUnion, not_exists]
        exact ⟨fun hx k hk hx' => hk (hx'.symm.trans hx),
          fun H => by_contra fun hne => H _ hne rfl⟩
      show IsOpen {x | σ x i = j}
      rw [this, isOpen_compl_iff]
      exact Set.Finite.isClosed_biUnion (Set.toFinite _) fun k _ => hclosed k
    exact hloc.apply_eq_of_preconnectedSpace x 0
  -- transport to `Fin n`
  set τ : Equiv.Perm (Fin n) := e.symm.trans ((σ 0).trans e)
  have hτ : ∀ x i, t x (e.symm i) = s x (e.symm (τ i)) := fun x i => by
    rw [hσ x, hconst]; simp [τ]
  have hc : ∀ x, CycInj ℝ (s x ∘ e.symm) τ := fun x i j u u' hu hu' he => by
    obtain ⟨h1, h2⟩ := (h x).inj (e.symm i) (e.symm j) u u' hu hu' (by rw [hτ, hτ]; exact he)
    exact ⟨e.symm.injective h1, h2⟩
  have hset : ∀ x, edgeSet (s x ∘ e.symm) ((s x ∘ e.symm) ∘ τ) = edgeSet (s x) (t x) := by
    intro x
    ext y
    constructor
    · rintro ⟨i, rfl⟩; exact ⟨e.symm i, Prod.ext rfl (hτ x i)⟩
    · rintro ⟨i, rfl⟩
      refine ⟨e i, Prod.ext (by simp) ?_⟩
      have := hτ x (e i)
      rw [Equiv.symm_apply_apply] at this
      exact this.symm
  choose M hM hMe using fun x => (hc x).exists_link
  have hd : DeltaEquiv (M 0) (M 1) := PolygonalLink.deltaEquiv_of_preconnected
    (N := fun a : Fin (GenBraid.reps τ).card => GenBraid.period τ (GenBraid.repOf τ a) - 3)
    (fun x a => cycVerts (s x ∘ e.symm) τ (GenBraid.repOf τ a))
    (fun a => continuous_pi fun i => hs _) (fun x => ⟨M x, hM x⟩) 0 1 (hM 0) (hM 1)
  refine Relation.EqvGen.trans _ _ _ (PolygonalLink.deltaEquiv_of_dedges_eq ?_)
    (Relation.EqvGen.trans _ _ _ hd (PolygonalLink.deltaEquiv_of_dedges_eq ?_))
  · rw [hL, hMe, hset]
  · rw [hL', hMe, hset]

end EdgeSystem

end QOU.MathlibExt.PL
