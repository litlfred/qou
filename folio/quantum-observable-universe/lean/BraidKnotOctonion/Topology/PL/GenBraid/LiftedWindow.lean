/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.GenBraid.LiftedClosure
import BraidKnotOctonion.PLListPolygon

set_option autoImplicit false

/-!
# Windows of edges of a component of a lifted closure

Bookkeeping for Δ-moves on one component of `GenBraidZ.genClosure`.

* `Polygon.pathCarrier_rotate_take` — the path through the first `c` vertices of a re-indexed
  polygon is a union of its edges, numbered cyclically from the shift.
* `GenBraidZ.edge_comp_subset` — an edge of a component is a piece of a pass.
* `GenBraidZ.ofFn_verts_rotate` — re-indexing by whole passes moves the component to start at a
  later strand of the same cycle.
* `GenBraidZ.pt_strip_zero`, …, `GenBraidZ.pt_arc_two` — the three coordinates of a piece.

Finite index arithmetic and segments; no limit.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace Polygon

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- The cyclic successor in index form. -/
lemma next_val_mod (P : Polygon 𝕜 E) (i : ℕ) (hi : i % (P.n + 1) < P.n + 1) :
    (P.next ⟨i % (P.n + 1), hi⟩).val = (i + 1) % (P.n + 1) := by
  rw [P.next_val]
  have h1 : (i + 1) % (P.n + 1) = (i % (P.n + 1) + 1) % (P.n + 1) := by
    have hN : 1 < P.n + 1 := by have := P.two_le; omega
    rw [Nat.add_mod, Nat.mod_eq_of_lt hN]
  rw [h1]
  simp only
  split_ifs with h
  · rw [h, Nat.mod_self]
  · rw [Nat.mod_eq_of_lt (a := i % (P.n + 1) + 1) (by omega)]

/-- **A window of a re-indexed polygon is a union of its edges.** -/
theorem pathCarrier_rotate_take (P : Polygon 𝕜 E) (R c : ℕ) :
    pathCarrier 𝕜 (((List.ofFn P.v).rotate R).take c) ⊆
      ⋃ (j : ℕ) (_ : j + 1 < c ∧ j < P.n + 1),
        P.edge ⟨(j + R) % (P.n + 1), Nat.mod_lt _ (Nat.succ_pos _)⟩ := by
  intro z hz
  obtain ⟨i, hi, hz⟩ := mem_pathCarrier.1 hz
  simp only [List.length_take, List.length_rotate, List.length_ofFn] at hi
  have hic : i + 1 < c := lt_of_lt_of_le hi (min_le_left _ _)
  have hiN : i + 1 < P.n + 1 := lt_of_lt_of_le hi (min_le_right _ _)
  refine mem_iUnion₂.2 ⟨i, ⟨hic, by omega⟩, ?_⟩
  simp only [List.getElem_take, List.getElem_rotate, List.length_ofFn, List.getElem_ofFn] at hz
  unfold edge
  convert hz using 2
  congr 1
  apply Fin.ext
  rw [next_val_mod]
  ring_nf

end Polygon

namespace GenBraidZ

open GenBraid (period period_pos pow_eq_of_period pow_period vertN vertN_add)

variable {n K : ℕ} (B : GenBraidZ n K)

/-- **An edge of a component is a piece of a pass.** -/
theorem edge_comp_subset (r : Fin n) (i : Fin ((B.comp B.perm r).n + 1)) :
    (B.comp B.perm r).edge i ⊆
      {z | ∃ u ∈ Icc (0 : ℝ) 1, z = B.pt ((B.perm ^ (i.val / (K + 5))) r) (i.val % (K + 5)) u} := by
  intro z hz
  unfold Polygon.edge at hz
  rw [segment_eq_image] at hz
  obtain ⟨u, hu, rfl⟩ := hz
  refine ⟨u, hu, ?_⟩
  rw [← comp_seg]
  rfl

lemma pow_mod_period (σ : Equiv.Perm (Fin n)) (r : Fin n) (a : ℕ) :
    (σ ^ (a % period σ r)) r = (σ ^ a) r := by
  have := Function.iterate_mod_minimalPeriod_eq (f := σ) (x := r) (n := a)
  simpa only [Equiv.Perm.iterate_eq_pow, period] using this

lemma period_pow_apply (σ : Equiv.Perm (Fin n)) (r : Fin n) (s : ℕ) :
    period σ ((σ ^ s) r) = period σ r := by
  unfold period
  rw [← Equiv.Perm.iterate_eq_pow]
  exact Function.minimalPeriod_apply_iterate
    (Function.minimalPeriod_pos_iff_mem_periodicPts.1 (period_pos σ r)) s

/-- **Re-indexing a component by whole passes.** -/
theorem ofFn_verts_rotate (σ : Equiv.Perm (Fin n)) (r : Fin n) (s : ℕ) :
    (List.ofFn (B.verts σ r)).rotate (s * (K + 5)) = List.ofFn (B.verts σ ((σ ^ s) r)) := by
  have hM : 0 < K + 5 := by omega
  have hl : (List.ofFn (B.verts σ r)).length = period σ r * (K + 5) := by
    rw [List.length_ofFn, vertN_add]
  apply List.ext_getElem
  · simp only [List.length_rotate, List.length_ofFn, vertN_add, period_pow_apply]
  · intro i h1 h2
    rw [List.getElem_rotate, List.getElem_ofFn, List.getElem_ofFn]
    simp only [verts, compVerts]
    rw [hl]
    have e1 : (σ ^ ((i + s * (K + 5)) % (period σ r * (K + 5)) / (K + 5))) r =
        (σ ^ (i / (K + 5))) ((σ ^ s) r) := by
      rw [Nat.mod_mul_left_div_self, Nat.add_mul_div_right _ _ hM, pow_mod_period, pow_add,
        Equiv.Perm.mul_apply]
    have e2 : (i + s * (K + 5)) % (period σ r * (K + 5)) % (K + 5) = i % (K + 5) := by
      rw [Nat.mod_mul_left_mod, Nat.add_mul_mod_self_right]
    rw [e1, e2]

/-! ## Coordinates of a piece -/

lemma pt_strip_zero (p : Fin n) {k : ℕ} (h : k < K) (u : ℝ) : B.pt p k u 0 = B.xlerp ⟨k, h⟩ u := by
  rw [B.pt_strip p h]; rfl
lemma pt_strip_one (p : Fin n) {k : ℕ} (h : k < K) (u : ℝ) :
    B.pt p k u 1 = (B.lerpYZ p ⟨k, h⟩ u).1 := by
  rw [B.pt_strip p h]; rfl
lemma pt_strip_two (p : Fin n) {k : ℕ} (h : k < K) (u : ℝ) :
    B.pt p k u 2 = (B.lerpYZ p ⟨k, h⟩ u).2 := by
  rw [B.pt_strip p h]; rfl
lemma pt_arc_zero (p : Fin n) {k : ℕ} (h : ¬ k < K) (u : ℝ) :
    B.pt p k u 0 = (GeomBraid.closureRect (B.x (Fin.last K)) (GeomBraid.lvl (B.perm p)) (k - K) u).1 := by
  rw [B.pt_arc p h]; rfl
lemma pt_arc_one (p : Fin n) {k : ℕ} (h : ¬ k < K) (u : ℝ) :
    B.pt p k u 1 = (GeomBraid.closureRect (B.x (Fin.last K)) (GeomBraid.lvl (B.perm p)) (k - K) u).2 := by
  rw [B.pt_arc p h]; rfl
lemma pt_arc_two (p : Fin n) {k : ℕ} (h : ¬ k < K) (u : ℝ) : B.pt p k u 2 = B.ζ (B.perm p) := by
  rw [B.pt_arc p h]; rfl

end GenBraidZ

namespace GenBraid

variable {n : ℕ}

/-- **Every strand lies in the cycle of some representative.** -/
theorem exists_rep (σ : Equiv.Perm (Fin n)) (x : Fin n) :
    ∃ a : Fin (reps σ).card, σ.SameCycle (repOf σ a) x := by
  set S := Finset.univ.filter (fun y => σ.SameCycle y x) with hSdef
  have hS : S.Nonempty := ⟨x, by simp only [S, Finset.mem_filter, Finset.mem_univ, true_and]; exact Equiv.Perm.SameCycle.refl _ _⟩
  have hrS : S.min' hS ∈ S := S.min'_mem hS
  have hrx : σ.SameCycle (S.min' hS) x := by simpa [S] using hrS
  have hr : S.min' hS ∈ reps σ := by
    simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and]
    intro s hs
    exact S.min'_le s (by simp only [S, Finset.mem_filter, Finset.mem_univ, true_and]; exact hs.symm.trans hrx)
  refine ⟨((reps σ).orderIsoOfFin rfl).symm ⟨S.min' hS, hr⟩, ?_⟩
  have : repOf σ (((reps σ).orderIsoOfFin rfl).symm ⟨S.min' hS, hr⟩) = S.min' hS := by
    simp only [repOf, ← Finset.coe_orderIsoOfFin_apply, OrderIso.apply_symm_apply]
  rw [this]; exact hrx

/-- **Representatives in one cycle are one representative.** -/
theorem rep_eq_of_sameCycle (σ : Equiv.Perm (Fin n)) {a b : Fin (reps σ).card}
    (h : σ.SameCycle (repOf σ a) (repOf σ b)) : a = b := by
  have ha := repOf_mem σ a
  have hb := repOf_mem σ b
  simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and] at ha hb
  exact ((reps σ).orderEmbOfFin rfl).injective (le_antisymm (ha _ h) (hb _ h.symm))

end GenBraid

end QOU.MathlibExt.PL
