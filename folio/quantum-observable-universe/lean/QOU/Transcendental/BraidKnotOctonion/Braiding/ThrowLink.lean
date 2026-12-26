/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Braiding.ThrowFar
import QOU.Transcendental.BraidKnotOctonion.Braiding.ThrowNear
import BraidKnotOctonion.PLPolygonalLink

set_option autoImplicit false

/-!
# Throwing a clear edge of a link: the triangle condition holds for all large heights

Let `[a, b]` be the closing edge of component `m` of a polygonal link `L` in `ℝ³`, with
`turn a b ≠ 0`, and suppose the edge is **clear in the direction `σ`** (`σ = ±1`): every other
point of `L` lying over a point `r` of `[a, b]` is strictly on the side `-σ` of `r`. Put
`c t = throwPt a b (σ t)`, the point over `-(a + b)` at height `σ t`. Then for all large `t` the
triangle `conv {a, b, c t}` meets `L` exactly in `[a, b]`: Reidemeister's Δ-move from `[a, b]` to
`[a, c t] ∪ [c t, b]` is admissible.

## Why

`L` is the union of its edges. The triangle is not flat in the plane, since its determinant is
`3 turn a b` (`thrD_throwPt`). An edge of another component, and an edge of component `m` that is
not next to `[a, b]`, is disjoint from `[a, b]`, and `throw_far_eventually` applies. The two
edges next to `[a, b]` meet it in one end, and `throw_near_eventually` applies (at `b` with the
roles of `a` and `b` exchanged). Finitely many edges, so all the conditions hold together for
large `t`.

## What is a THEOREM here

* `throw_link_eventually` — **for all large `t`, the throw triangle meets the link exactly in
  the edge.**

Archimedean step: T3 throw_link_eventually

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Filter

/-- **Throwing a clear edge.** For all large `t`, the triangle with the closing edge `[a, b]`
of component `m` and the far point `throwPt a b (σ t)` meets the link exactly in `[a, b]`. -/
theorem throw_link_eventually (L : PolygonalLink ℝ (Fin 3 → ℝ)) (m : Fin L.k) {σ : ℝ}
    (hσ : σ * σ = 1) (hturn : turn ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) ≠ 0)
    (hclear : ∀ z ∈ L.carrier, ∀ r ∈ segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0),
      pr z = pr r → z ≠ r → σ * (z 2 - r 2) < 0) :
    ∀ᶠ t in atTop, convexHull ℝ {(L.comp m).v (Fin.last _), (L.comp m).v 0,
      throwPt ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) (σ * t)} ∩ L.carrier =
        segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) := by
  obtain ⟨a, ha⟩ : ∃ a, (L.comp m).v (Fin.last _) = a := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b, (L.comp m).v 0 = b := ⟨_, rfl⟩
  rw [ha, hb] at hturn hclear ⊢
  have he : (L.comp m).edge (Fin.last _) = segment ℝ a b := by
    rw [Polygon.edge_last, ha, hb]
  have hedge : ∀ i j, (L.comp i).edge j ⊆ L.carrier := fun i j =>
    ((L.comp i).edge_subset_carrier j).trans (L.comp_carrier_subset i)
  have hDab : thrD a b (throwPt a b 0) ≠ 0 := by
    rw [thrD_throwPt]; exact mul_ne_zero three_ne_zero hturn
  have hDba : thrD b a (throwPt b a 0) ≠ 0 := by
    rw [thrD_throwPt, turn_swap]; exact mul_ne_zero three_ne_zero (neg_ne_zero.mpr hturn)
  set c : ℝ → Fin 3 → ℝ := fun t => throwPt a b (σ * t) with hcdef
  have hc0 : ∀ t, c t 0 = throwPt a b 0 0 := fun _ => rfl
  have hc1 : ∀ t, c t 1 = throwPt a b 0 1 := fun _ => rfl
  have hc2 : ∀ t, c t 2 = throwPt a b 0 2 + σ * t := fun _ => by simp [c]
  have hc0' : ∀ t, c t 0 = throwPt b a 0 0 := fun _ => by simp [c, add_comm]
  have hc1' : ∀ t, c t 1 = throwPt b a 0 1 := fun _ => by simp [c, add_comm]
  have hc2' : ∀ t, c t 2 = throwPt b a 0 2 + σ * t := fun _ => by simp [c]
  have hsymm : ∀ t, convexHull ℝ {b, a, c t} = convexHull ℝ {a, b, c t} := fun t => by
    rw [Set.insert_comm]
  -- a far edge
  have hfar : ∀ p q, segment ℝ p q ⊆ L.carrier → Disjoint (segment ℝ p q) (segment ℝ a b) →
      ∀ᶠ t in atTop, segment ℝ p q ∩ convexHull ℝ {a, b, c t} ⊆ segment ℝ a b := by
    intro p q hpq hdisj
    filter_upwards [throw_far_eventually hσ c hc0 hc1 hc2 hDab hdisj
      (fun z hz => hclear z (hpq hz))] with t ht
    rw [ht]; exact empty_subset _
  -- the edges of component `m`
  have hm : ∀ j, ∀ᶠ t in atTop, (L.comp m).edge j ∩ convexHull ℝ {a, b, c t} ⊆ segment ℝ a b := by
    intro j
    by_cases hj : j = Fin.last _
    · subst hj
      rw [he]
      exact Eventually.of_forall fun _ => inter_subset_left
    have hs := (L.simple m).2 (Fin.last _) j (Ne.symm hj)
    rw [he] at hs
    by_cases h0 : j = (L.comp m).next (Fin.last _)
    · rw [if_pos h0] at hs
      have hj0 : (L.comp m).v j = b := by rw [h0, Polygon.next_last, hb]
      have hej : (L.comp m).edge j = segment ℝ b ((L.comp m).v ((L.comp m).next j)) := by
        rw [Polygon.edge, hj0]
      rw [hej] at hs ⊢
      have hmeet : segment ℝ b ((L.comp m).v ((L.comp m).next j)) ∩ segment ℝ b a ⊆ {b} := by
        rw [inter_comm, segment_symm ℝ b a, hs, hj0]
      have hcl : ∀ z ∈ segment ℝ b ((L.comp m).v ((L.comp m).next j)), ∀ r ∈ segment ℝ b a,
          pr z = pr r → z ≠ r → σ * (z 2 - r 2) < 0 := fun z hz r hr =>
        hclear z (hedge m j (hej.symm ▸ hz)) r (segment_symm ℝ a b ▸ hr)
      filter_upwards [throw_near_eventually hσ c hc0' hc1' hc2' hDba hmeet hcl] with t ht
      rw [← hsymm t]
      exact ht.trans (singleton_subset_iff.mpr (right_mem_segment ℝ a b))
    rw [if_neg h0] at hs
    by_cases h1 : Fin.last _ = (L.comp m).next j
    · rw [if_pos h1] at hs
      have hej : (L.comp m).edge j = segment ℝ a ((L.comp m).v j) := by
        rw [Polygon.edge, ← h1, ha, segment_symm]
      rw [hej, ha] at hs
      rw [hej]
      have hmeet : segment ℝ a ((L.comp m).v j) ∩ segment ℝ a b ⊆ {a} := by
        rw [inter_comm, hs]
      have hcl : ∀ z ∈ segment ℝ a ((L.comp m).v j), ∀ r ∈ segment ℝ a b,
          pr z = pr r → z ≠ r → σ * (z 2 - r 2) < 0 := fun z hz r hr =>
        hclear z (hedge m j (hej.symm ▸ hz)) r hr
      filter_upwards [throw_near_eventually hσ c hc0 hc1 hc2 hDab hmeet hcl] with t ht
      exact ht.trans (singleton_subset_iff.mpr (left_mem_segment ℝ a b))
    · rw [if_neg h1] at hs
      exact hfar _ _ (hedge m j) (disjoint_iff_inter_eq_empty.mpr (by rw [inter_comm]; exact hs))
  -- every edge
  have key : ∀ i j, ∀ᶠ t in atTop,
      (L.comp i).edge j ∩ convexHull ℝ {a, b, c t} ⊆ segment ℝ a b := by
    intro i j
    by_cases hi : i = m
    · subst hi; exact hm j
    · refine hfar _ _ (hedge i j) ?_
      rw [← he]
      exact (L.disjoint hi).mono ((L.comp i).edge_subset_carrier j)
        ((L.comp m).edge_subset_carrier _)
  have hall : ∀ᶠ t in atTop, ∀ i j,
      (L.comp i).edge j ∩ convexHull ℝ {a, b, c t} ⊆ segment ℝ a b :=
    eventually_all.2 fun i => eventually_all.2 fun j => key i j
  filter_upwards [hall] with t ht
  apply Subset.antisymm
  · rintro z ⟨hzT, hzL⟩
    obtain ⟨i, hzi⟩ := mem_iUnion.mp hzL
    obtain ⟨j, hzj⟩ := mem_iUnion.mp hzi
    exact ht i j ⟨hzj, hzT⟩
  · exact subset_inter (segment_subset_convexHull (by simp) (by simp))
      (he ▸ hedge m (Fin.last _))

end QOU.MathlibExt.PL
