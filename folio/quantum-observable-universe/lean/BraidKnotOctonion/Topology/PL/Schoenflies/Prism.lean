/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.MoveSphere

set_option autoImplicit false

/-!
# The prism over a flat complex, and small moves of its vertices

Let `p v` be the vertices of a complex in the plane `φ = 0`, and let `φ e = 1`. The prism over the complex has the
vertices `p v` and `p v + e`. Order the vertices `v`. For a simplex `A` of the complex and a vertex `x` the
**staircase simplex** `stair A x` has the lower vertices `v ∈ A` with `v ≤ x` and the upper vertices `v ∈ A`
with `x ≤ v`.

* `stair_meets`: staircase simplices meet properly.
* `exists_prism_move`: so small moves of the vertices of the prism, in any directions, come from
  piecewise-linear homeomorphisms of space that are affine on each staircase simplex.

**Why they meet properly.** The weights of a point in two staircase simplices have the same sums
`w (v, 0) + w (v, 1)`, because the simplices of the flat complex meet properly, and the same total weight on
the upper vertices, which is the level of the point. If `x < x'` then the first simplex has at least as much upper
weight as the second at each `v`, so the weights agree.
-/

namespace QOU.MathlibExt.PL

open Finset

variable {V : Type} [Fintype V] [LinearOrder V]

/-- The vertices of the prism. -/
def prismPos (p : V → Fin 3 → ℝ) (e : Fin 3 → ℝ) (v : V × Fin 2) : Fin 3 → ℝ :=
  if v.2 = 0 then p v.1 else p v.1 + e

/-- The staircase simplex of `A` at `x`. -/
def stair (A : Finset V) (x : V) : Finset (V × Fin 2) :=
  univ.filter fun v => v.1 ∈ A ∧ if v.2 = 0 then v.1 ≤ x else x ≤ v.1

variable {p : V → Fin 3 → ℝ} {e : Fin 3 → ℝ} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {A B : Finset V} {x x' : V}
  {w w' : V × Fin 2 → ℝ}

lemma stair_low (hw : IsBaryOn (stair A x) w) {v : V} (h : x < v) : w (v, 0) = 0 :=
  hw.2.2 _ fun h' => absurd (mem_filter.1 h').2.2 (not_le.2 h)

lemma stair_up (hw : IsBaryOn (stair A x) w) {v : V} (h : v < x) : w (v, 1) = 0 :=
  hw.2.2 _ fun h' => absurd (mem_filter.1 h').2.2 (not_le.2 h)

omit [LinearOrder V] in
lemma sum_two {M : Type*} [AddCommMonoid M] (g : V × Fin 2 → M) : ∑ v, g v = ∑ v, (g (v, 0) + g (v, 1)) := by
  rw [Fintype.sum_prod_type]
  exact sum_congr rfl fun v _ => Fin.sum_univ_two _

/-- The weights in the flat complex. -/
lemma stair_base (hw : IsBaryOn (stair A x) w) : IsBaryOn A fun v => w (v, 0) + w (v, 1) :=
  ⟨fun v => add_nonneg (hw.1 _) (hw.1 _), by rw [← sum_two w]; exact hw.2.1, fun v hv => by
    change w (v, 0) + w (v, 1) = 0
    rw [hw.2.2 (v, 0) fun h => hv (mem_filter.1 h).2.1, hw.2.2 (v, 1) fun h => hv (mem_filter.1 h).2.1, add_zero]⟩

omit [LinearOrder V] in
lemma realize_prism : realize (prismPos p e) w = realize p (fun v => w (v, 0) + w (v, 1)) + (∑ v, w (v, 1)) • e := by
  unfold realize
  rw [sum_two, sum_smul, ← sum_add_distrib]
  refine sum_congr rfl fun v _ => ?_
  simp only [prismPos, if_true, one_ne_zero, if_false]
  module

lemma eq_of_lt (hw : IsBaryOn (stair A x) w) (hw' : IsBaryOn (stair B x') w') (hx : x ≤ x')
    (h1 : ∀ v, w (v, 0) + w (v, 1) = w' (v, 0) + w' (v, 1)) (h2 : ∑ v, w (v, 1) = ∑ v, w' (v, 1)) : w = w' := by
  have key : ∀ v, w (v, 1) = w' (v, 1) := by
    rcases hx.lt_or_eq with hx | rfl
    · have hle : ∀ v ∈ univ, w' (v, 1) ≤ w (v, 1) := fun v _ => by
        rcases lt_or_ge v x' with h | h
        · rw [stair_up hw' h]; exact hw.1 _
        · have := h1 v
          rw [stair_low hw (hx.trans_le h)] at this
          linarith [hw'.1 (v, 0)]
      exact fun v => ((sum_eq_sum_iff_of_le hle).1 h2.symm v (mem_univ v)).symm
    · have hne : ∀ v, v ≠ x → w (v, 1) = w' (v, 1) := fun v hv => by
        rcases lt_or_gt_of_ne hv with h | h
        · rw [stair_up hw h, stair_up hw' h]
        · have := h1 v
          rw [stair_low hw h, stair_low hw' h] at this
          linarith
      intro v
      by_cases hv : v = x
      · subst hv
        rw [← add_sum_erase _ _ (mem_univ v), ← add_sum_erase (a := v) univ (fun v => w' (v, 1)) (mem_univ v),
          sum_congr rfl fun u hu => hne u (ne_of_mem_erase hu)] at h2
        linarith
      · exact hne v hv
  funext ⟨v, i⟩
  have := h1 v
  have := key v
  fin_cases i
  · change w (v, 0) = w' (v, 0); linarith
  · exact key v

/-- **Staircase simplices meet properly.** -/
theorem stair_meets (hφ : φ e = 1) (hp : ∀ v, φ (p v) = 0) (h : MeetsProperly p A B) :
    MeetsProperly (prismPos p e) (stair A x) (stair B x') := by
  intro w w' hw hw' he
  rw [realize_prism, realize_prism] at he
  have h0 : ∀ u : V → ℝ, φ (realize p u) = 0 := fun u => by
    rw [linear_realize]; exact sum_eq_zero fun v _ => by rw [hp, mul_zero]
  have h2 : ∑ v, w (v, 1) = ∑ v, w' (v, 1) := by
    have := congrArg φ he
    simpa only [map_add, map_smul, h0, hφ, smul_eq_mul, mul_one, zero_add] using this
  rw [h2] at he
  have h1 := congrFun (h _ _ (stair_base hw) (stair_base hw') (add_right_cancel he))
  rcases le_total x x' with hx | hx
  · exact eq_of_lt hw hw' hx h1 h2
  · exact (eq_of_lt hw' hw hx (fun v => (h1 v).symm) h2.symm).symm

/-- **Small moves of the vertices of a prism.** -/
theorem exists_prism_move {κ : Type} [Fintype κ] [Nonempty κ] {A : κ → Finset V} (hφ : φ e = 1)
    (hp : ∀ v, φ (p v) = 0) (h : ∀ i j, MeetsProperly p (A i) (A j)) (d : V × Fin 2 → Fin 3 → ℝ) :
    ∃ δ > 0, ∀ t : ℝ, 0 ≤ t → t < δ → ∃ H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ), IsPLHomeo ℝ H ∧
      ∀ k x, ∀ F ⊆ stair (A k) x, H '' convexHull ℝ (prismPos p e '' (F : Set (V × Fin 2))) =
        convexHull ℝ ((fun v => prismPos p e v + t • d v) '' (F : Set (V × Fin 2))) := by
  rcases isEmpty_or_nonempty V with hV | hV
  · exact ⟨1, one_pos, fun t _ _ => ⟨Equiv.refl _, ⟨IsPL.id ℝ, IsPL.id ℝ⟩, fun k x => isEmptyElim x⟩⟩
  obtain ⟨δ, h0, h⟩ := exists_vector_move (s := fun i : κ × V => stair (A i.1) i.2)
    (fun i j => stair_meets hφ hp (h i.1 j.1)) d
  refine ⟨δ, h0, fun t ht0 ht => ?_⟩
  obtain ⟨H, hH, hb⟩ := h t ht0 ht
  refine ⟨H, hH, fun k x F hF => ?_⟩
  ext y
  rw [mem_hull_iff]
  constructor
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨w, hw, rfl⟩ := mem_hull_iff.1 hz
    exact ⟨w, hw, (hb (k, x) w (hw.mono hF)).symm⟩
  · rintro ⟨w, hw, rfl⟩
    exact ⟨_, mem_hull_iff.2 ⟨w, hw, rfl⟩, hb (k, x) w (hw.mono hF)⟩

end QOU.MathlibExt.PL
