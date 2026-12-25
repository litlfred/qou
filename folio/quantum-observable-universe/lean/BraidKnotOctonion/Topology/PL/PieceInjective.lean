-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLPolygonalLink

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Simplicity from an injective piecewise parametrization

A polygon with vertices `v 0, …, v n` is traced by the pieces
`seg i u = (1 - u) • v i + u • v (i + 1)`, `u ∈ [0, 1]`. Each point of the polygon is
`seg i u` for exactly one `(i, u)` with `u ∈ [0, 1)` if and only if the polygon is simple.
This file proves the direction used to build concrete links: **if the half-open pieces are
injective, the polygon is simple**, and the multi-component version gives a polygonal link.

Checking a concrete polygon (a braid closure, the boundary of a surface) this way means one
injectivity argument, usually by decoding `(i, u)` from coordinates, instead of a case split
over every pair of edges.

## What is a DEFINITION here

* `Polygon.seg P i u` — the point at parameter `u` on edge `i`.
* `Polygon.PieceInjective P` — distinct `(i, u)`, `u ∈ [0, 1)`, give distinct points.
* `PolygonalLink.ofPieceInjective` — a polygonal link from components whose half-open pieces
  are jointly injective.

## What is a THEOREM here

* `Polygon.edge_eq_image_seg` — edge `i` is `seg i '' [0, 1]`.
* `Polygon.isSimple_of_pieceInjective` — **injective pieces give a simple polygon.**
* `PolygonalLink.ofPieceInjective_comp`, `PolygonalLink.ofPieceInjective_k`.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [NoZeroSMulDivisors 𝕜 E]

namespace Polygon

variable (P : Polygon 𝕜 E)

/-- The point at parameter `u` on edge `i`. -/
def seg (i : Fin (P.n + 1)) (u : 𝕜) : E := (1 - u) • P.v i + u • P.v (P.next i)

@[simp] lemma seg_zero (i : Fin (P.n + 1)) : P.seg i 0 = P.v i := by simp [seg]

@[simp] lemma seg_one (i : Fin (P.n + 1)) : P.seg i 1 = P.v (P.next i) := by simp [seg]

lemma edge_eq_image_seg (i : Fin (P.n + 1)) : P.edge i = P.seg i '' Icc 0 1 := by
  rw [edge, segment_eq_image]; rfl

lemma mem_edge_iff_seg {i : Fin (P.n + 1)} {z : E} :
    z ∈ P.edge i ↔ ∃ u ∈ Icc (0 : 𝕜) 1, P.seg i u = z := by
  rw [edge_eq_image_seg]; rfl

/-- **Injective half-open pieces**: each point is `seg i u` for at most one `(i, u)` with
`u ∈ [0, 1)`. -/
def PieceInjective : Prop :=
  ∀ (i j : Fin (P.n + 1)) (u u' : 𝕜), u ∈ Ico (0 : 𝕜) 1 → u' ∈ Ico (0 : 𝕜) 1 →
    P.seg i u = P.seg j u' → i = j ∧ u = u'

omit [NoZeroSMulDivisors 𝕜 E] in
lemma next_val (i : Fin (P.n + 1)) :
    (P.next i).val = if i.val = P.n then 0 else i.val + 1 := by
  simp only [next, coe_finRotate, Fin.ext_iff, Fin.val_last]

lemma next_next_ne (i : Fin (P.n + 1)) : P.next (P.next i) ≠ i := by
  intro h
  have h2 := P.two_le
  have hi := i.isLt
  have := congrArg Fin.val h
  rw [next_val, next_val] at this
  split_ifs at this <;> omega

/-- Normal form of a closed-piece parameter: `(i, 1)` is the same point as `(next i, 0)`. -/
private lemma normalize (i : Fin (P.n + 1)) {u : 𝕜} (hu : u ∈ Icc (0 : 𝕜) 1) :
    (u < 1 ∧ P.seg i u = P.seg i u) ∨ (u = 1 ∧ P.seg i u = P.seg (P.next i) 0) := by
  rcases hu.2.lt_or_eq with h | h
  · exact Or.inl ⟨h, rfl⟩
  · subst h; exact Or.inr ⟨rfl, by simp⟩

/-- **Injective pieces give a simple polygon.** -/
theorem isSimple_of_pieceInjective (h : P.PieceInjective) : P.IsSimple := by
  have h01 : (0 : 𝕜) ∈ Ico (0 : 𝕜) 1 := ⟨le_rfl, one_pos⟩
  refine P.isSimple_of (fun i j hij => ?_) (fun i => ?_) (fun i j hij hj hi => ?_)
  · exact (h i j 0 0 h01 h01 (by simpa using hij)).1
  · ext z
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hz1, hz2⟩
      obtain ⟨u, hu, rfl⟩ := (P.mem_edge_iff_seg).1 hz1
      obtain ⟨u', hu', hu'z⟩ := (P.mem_edge_iff_seg).1 hz2
      rcases hu.2.lt_or_eq with hu1 | rfl
      · exfalso
        rcases hu'.2.lt_or_eq with hu'1 | rfl
        · exact P.next_ne i (h _ _ _ _ ⟨hu'.1, hu'1⟩ ⟨hu.1, hu1⟩ hu'z).1
        · rw [seg_one, ← seg_zero] at hu'z
          exact P.next_next_ne i (h _ _ _ _ h01 ⟨hu.1, hu1⟩ hu'z).1
      · simp
    · rintro rfl
      exact ⟨(P.mem_edge_iff_seg).2 ⟨1, ⟨zero_le_one, le_rfl⟩, by simp⟩,
        (P.mem_edge_iff_seg).2 ⟨0, ⟨le_rfl, zero_le_one⟩, by simp⟩⟩
  · rw [Set.disjoint_left]
    intro z hz1 hz2
    obtain ⟨u, hu, rfl⟩ := (P.mem_edge_iff_seg).1 hz1
    obtain ⟨u', hu', hu'z⟩ := (P.mem_edge_iff_seg).1 hz2
    rcases hu.2.lt_or_eq with hu1 | rfl <;> rcases hu'.2.lt_or_eq with hu'1 | rfl
    · exact hij (h _ _ _ _ ⟨hu.1, hu1⟩ ⟨hu'.1, hu'1⟩ hu'z.symm).1
    · rw [seg_one, ← seg_zero] at hu'z
      exact hi (h _ _ _ _ ⟨hu.1, hu1⟩ h01 hu'z.symm).1
    · rw [seg_one, ← seg_zero] at hu'z
      exact hj (h _ _ _ _ h01 ⟨hu'.1, hu'1⟩ hu'z.symm).1.symm
    · rw [seg_one, seg_one, ← seg_zero, ← seg_zero (i := P.next i)] at hu'z
      exact hij ((P.next_injective) (h _ _ _ _ h01 h01 hu'z.symm).1)

end Polygon

/-- **A polygonal link from jointly injective pieces.** If no two half-open pieces of the
components (in the same or in different components) share a point, the components form a
polygonal link. -/
def PolygonalLink.ofPieceInjective (k : ℕ) (C : Fin k → Polygon 𝕜 E)
    (h : ∀ (a b : Fin k) (i : Fin ((C a).n + 1)) (j : Fin ((C b).n + 1)) (u u' : 𝕜),
      u ∈ Ico (0 : 𝕜) 1 → u' ∈ Ico (0 : 𝕜) 1 → (C a).seg i u = (C b).seg j u' → a = b) :
    (hC : ∀ a, (C a).PieceInjective) → PolygonalLink 𝕜 E := fun hC =>
  { k := k
    comp := C
    simple := fun a => (C a).isSimple_of_pieceInjective (hC a)
    disjoint := by
      intro a b hab
      rw [Set.disjoint_left]
      intro z hz1 hz2
      obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hz1
      obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hz2
      obtain ⟨u, hu, rfl⟩ := ((C a).mem_edge_iff_seg).1 hi
      obtain ⟨u', hu', hu'z⟩ := ((C b).mem_edge_iff_seg).1 hj
      have h01 : (0 : 𝕜) ∈ Ico (0 : 𝕜) 1 := ⟨le_rfl, one_pos⟩
      rcases hu.2.lt_or_eq with hu1 | rfl <;> rcases hu'.2.lt_or_eq with hu'1 | rfl
      · exact hab (h a b i j u u' ⟨hu.1, hu1⟩ ⟨hu'.1, hu'1⟩ hu'z.symm)
      · rw [Polygon.seg_one, ← Polygon.seg_zero] at hu'z
        exact hab (h a b _ _ _ _ ⟨hu.1, hu1⟩ h01 hu'z.symm)
      · rw [Polygon.seg_one, ← Polygon.seg_zero] at hu'z
        exact hab (h a b _ _ _ _ h01 ⟨hu'.1, hu'1⟩ hu'z.symm)
      · rw [Polygon.seg_one, Polygon.seg_one, ← Polygon.seg_zero,
          ← Polygon.seg_zero (P := C a) (i := (C a).next i)] at hu'z
        exact hab (h a b _ _ _ _ h01 h01 hu'z.symm) }

end QOU.MathlibExt.PL
