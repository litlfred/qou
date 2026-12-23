-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.GenBraid.LevelClosure
import BraidKnotOctonion.Topology.PL.Braided

set_option autoImplicit false

/-!
# When a level closure is braided

A polygonal link is braided about the vertical axis when each of its directed edges turns
positively about the axis, so braidedness can be read off the set of directed edges. The edges
of a level closure are its strip pieces and the five sides of each closing rectangle. The
rectangle at level `a` spans `[-a, m + a] × [-a, a]` and is run counterclockwise, so each of
its sides turns positively about the axis through the origin as soon as `0 ≤ m` and `0 < a`.
The level closure is then braided exactly when every strip piece turns positively.

## What is a THEOREM here

* `PolygonalLink.isBraided_iff_dedges` — a link is braided iff every directed edge turns
  positively.
* `PolygonalLink.isBraided_of_edgeSet` — a link whose directed edges form an edge set of positive
  turns is braided.
* `LevelClosure.turn_arc` — each side of a closing rectangle turns positively.
* `LevelClosure.turn_pos` — if every strip piece turns positively, every edge of the level
  closure does.
* `LevelClosure.distinct_shift` — moving every strand by the same amount keeps the strands
  apart.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (closureRect)

namespace PolygonalLink

/-- **A link is braided iff every directed edge turns positively about the vertical axis.** -/
theorem isBraided_iff_dedges (L : PolygonalLink ℝ (Fin 3 → ℝ)) :
    L.IsBraided ↔ ∀ e ∈ L.dedges, 0 < turn e.1 e.2 := by
  constructor
  · rintro h _ ⟨i, j, rfl⟩
    exact h i j
  · intro h i j
    exact h _ ⟨i, j, rfl⟩

/-- A link whose directed edges are the edges `s i → t i`, each turning positively, is
braided. -/
theorem isBraided_of_edgeSet {I : Type*} {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    {s t : I → Fin 3 → ℝ} (hL : L.dedges = edgeSet s t) (h : ∀ i, 0 < turn (s i) (t i)) :
    L.IsBraided := by
  rw [isBraided_iff_dedges, hL]
  rintro _ ⟨i, rfl⟩
  exact h i

end PolygonalLink

namespace LevelClosure

variable {n K : ℕ}

/-- **Each side of a closing rectangle turns positively about the axis.** -/
lemma turn_arc {m a : ℝ} (hm : 0 ≤ m) (ha : 0 < a) (j : Fin 5) (z : ℝ) :
    0 < turn ![(closureRect m a j 0).1, (closureRect m a j 0).2, z]
      ![(closureRect m a j 1).1, (closureRect m a j 1).2, z] := by
  have h1 := mul_pos ha ha
  have h2 := mul_nonneg hm ha.le
  fin_cases j <;> simp [turn, closureRect] <;> nlinarith

/-- **A level closure turns positively on every edge** once each strip piece does. -/
theorem turn_pos {x : Fin (K + 1) → ℝ} {P : Fin n → Fin (K + 1) → ℝ × ℝ} {lam ζ : Fin n → ℝ}
    (hm : 0 ≤ x (Fin.last K)) (hlam : ∀ r, 0 < lam r)
    (hstrip : ∀ p (k : Fin K),
      0 < x k.castSucc * (P p k.succ).1 - (P p k.castSucc).1 * x k.succ) :
    ∀ i, 0 < turn (lS x P lam ζ i) (lT x P lam ζ i) := by
  rintro (⟨p, k⟩ | ⟨r, j⟩)
  · simpa [lS, lT, turn] using hstrip p k
  · exact turn_arc hm (hlam r) j (ζ r)

/-- **Moving every strand by the same amount keeps the strands apart.** -/
lemma distinct_shift {P : Fin n → Fin (K + 1) → ℝ × ℝ} (hD : Distinct P) (c : ℝ) :
    Distinct fun p j => ((P p j).1 - c, (P p j).2) := by
  intro j u hu p p' h
  apply hD j u hu
  simp only [lerpYZ, Prod.mk.injEq] at h ⊢
  exact ⟨by linear_combination h.1, h.2⟩

end LevelClosure

end QOU.MathlibExt.PL
