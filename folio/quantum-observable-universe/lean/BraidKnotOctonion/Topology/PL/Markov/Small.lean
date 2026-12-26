/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Cut
import BraidKnotOctonion.Topology.PL.Braided
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Analysis.Convex.Topology

set_option autoImplicit false

/-!
# Cutting the triangle of a Δ-move into small ones

Let a Δ-move of polygonal links in `ℝ³` replace `(a, b)` by `(a, x), (x, b)`, and let no edge have
turn zero about the vertical axis (no edge is coplanar with the axis). To prove that the two links
are related by an equivalence relation `R`, it is enough to know `R` for inserting a point on an
edge, and, near each point of the triangle, for the Δ-moves across small triangles
(`IsDelta.induction_small`, proved behind the analysis boundary). All links met on the way have edges of nonzero turn, and each of their
edges is an old edge other than `(a, b)` or lies in the triangle (`Inside`).

`IsDelta.induction_small_good` is the same for an isotopy step of closed braids: when the three
edges turn positively, every link on the way is a closed braid.

## The proof

Cut the longest side `[p, q]` of the triangle, from the opposite corner `r`, at
`y = (1 - s) p + s q`, `1/4 ≤ s ≤ 3/4`. With `S` the sum of the squares of the sides, each half has
`S' ≤ (7/8) S` (`sides_cut`), by the identity
`|r - y|² = (1 - s) |r - p|² + s |r - q|² - s (1 - s) |p - q|²`. The turn of `[r, y]` is affine in
`s` and not zero at the ends, so some `s ≤ 3/4` keeps it nonzero (`exists_turn_ratio`). After finitely
many cuts every triangle lies in one of the neighbourhoods, by Lebesgue's covering lemma.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology

/-- The square of the Euclidean distance. -/
def sqd (a b : Fin 3 → ℝ) : ℝ := (a 0 - b 0) ^ 2 + (a 1 - b 1) ^ 2 + (a 2 - b 2) ^ 2

/-- The sum of the squares of the sides. -/
def sides (a b x : Fin 3 → ℝ) : ℝ := sqd a b + sqd b x + sqd a x

variable {a b x p q r : Fin 3 → ℝ}

lemma sqd_nonneg (a b : Fin 3 → ℝ) : 0 ≤ sqd a b := by unfold sqd; positivity

lemma sqd_comm (a b : Fin 3 → ℝ) : sqd a b = sqd b a := by unfold sqd; ring

lemma sides_rot (a b x : Fin 3 → ℝ) : sides b x a = sides a b x := by
  unfold sides; rw [sqd_comm x a, sqd_comm b a]; ring

lemma sides_swap (a b x : Fin 3 → ℝ) : sides a x b = sides a b x := by
  unfold sides; rw [sqd_comm x b]; ring

lemma sides_ba (a b x : Fin 3 → ℝ) : sides b a x = sides a b x := by
  unfold sides; rw [sqd_comm b a]; ring

lemma sides_rot' (a b x : Fin 3 → ℝ) : sides x a b = sides a b x := by
  rw [← sides_rot x a b]

lemma sides_nonneg (a b x : Fin 3 → ℝ) : 0 ≤ sides a b x :=
  add_nonneg (add_nonneg (sqd_nonneg _ _) (sqd_nonneg _ _)) (sqd_nonneg _ _)

/-- **Cutting the longest side** makes the triangle smaller. -/
lemma sides_cut {s : ℝ} (h0 : 1 / 4 ≤ s) (h1 : s ≤ 3 / 4) (h : sqd r p ≤ sqd p q)
    (h' : sqd r q ≤ sqd p q) : sides r p ((1 - s) • p + s • q) ≤ 7 / 8 * sides r p q ∧
      sides r ((1 - s) • p + s • q) q ≤ 7 / 8 * sides r p q := by
  have e1 : sqd r ((1 - s) • p + s • q) =
      (1 - s) * sqd r p + s * sqd r q - s * (1 - s) * sqd p q := by
    simp only [sqd, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  have e2 : sqd p ((1 - s) • p + s • q) = s ^ 2 * sqd p q := by
    simp only [sqd, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  have e3 : sqd ((1 - s) • p + s • q) q = (1 - s) ^ 2 * sqd p q := by
    simp only [sqd, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  have n1 := sqd_nonneg r p
  have n2 := sqd_nonneg r q
  have n3 := sqd_nonneg p q
  have q1 : 0 ≤ (s - 1 / 4) * (3 / 4 - s) := mul_nonneg (by linarith) (by linarith)
  unfold sides
  rw [e1, e2, e3]
  constructor
  · nlinarith [mul_nonneg q1 n3, mul_nonneg (show 0 ≤ 9 / 8 - s by linarith) (sub_nonneg.2 h),
      mul_nonneg (show 0 ≤ 7 / 8 - s by linarith) n2]
  · nlinarith [mul_nonneg q1 n3, mul_nonneg (show 0 ≤ 1 / 8 + s by linarith) (sub_nonneg.2 h'),
      mul_nonneg (show 0 ≤ s - 1 / 8 by linarith) n1]

lemma turn_lin (r p q : Fin 3 → ℝ) (s : ℝ) :
    turn r ((1 - s) • p + s • q) = (1 - s) * turn r p + s * turn r q := by
  simp only [turn, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

lemma turn_self (p : Fin 3 → ℝ) : turn p p = 0 := by unfold turn; ring

/-- **A cut whose new side has nonzero turn.** -/
lemma exists_turn_ratio (h : turn r p ≠ 0) :
    ∃ s : ℝ, 1 / 4 ≤ s ∧ s ≤ 3 / 4 ∧ turn r ((1 - s) • p + s • q) ≠ 0 := by
  by_contra hc
  push_neg at hc
  have h1 := hc (1 / 4) le_rfl (by norm_num)
  have h2 := hc (3 / 4) (by norm_num) le_rfl
  rw [turn_lin] at h1 h2
  exact h (by linarith)

/-- **A triangle with short sides is small.** -/
lemma dist_lt_of_sides {η ε : ℝ} (hε : 0 < ε) (hη : η < ε ^ 2) (h : sides a b x ≤ η) :
    ∀ u ∈ ({a, b, x} : Set (Fin 3 → ℝ)), dist u a < ε := by
  have key : ∀ u : Fin 3 → ℝ, sqd a u ≤ η → dist u a < ε := by
    intro u hu
    rw [dist_pi_lt_iff hε]
    intro i
    rw [Real.dist_eq]
    refine abs_lt_of_sq_lt_sq ?_ hε.le
    have hi : (u i - a i) ^ 2 ≤ sqd a u := by
      unfold sqd
      fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;>
        nlinarith [sq_nonneg (a 0 - u 0), sq_nonneg (a 1 - u 1), sq_nonneg (a 2 - u 2)]
    linarith
  have n1 := sqd_nonneg a b
  have n2 := sqd_nonneg b x
  have n3 := sqd_nonneg a x
  unfold sides at h
  rintro u (rfl | rfl | rfl)
  · simpa using hε
  · exact key _ (by linarith)
  · exact key _ (by linarith)

/-- Every edge has nonzero turn, and is an edge of `N` or lies in `T`. -/
def Inside (N : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (T : Set (Fin 3 → ℝ))
    (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  ∀ e ∈ L.dedges, turn e.1 e.2 ≠ 0 ∧ (e ∈ N ∨ e.1 ∈ T ∧ e.2 ∈ T)

variable {N : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {T : Set (Fin 3 → ℝ)}
  {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma Inside.step (h : Inside N T L) (hd : IsDelta L L' a b x) (ha : a ∈ T) (hb : b ∈ T)
    (hx : x ∈ T) (h1 : turn a x ≠ 0) (h2 : turn x b ≠ 0) : Inside N T L' := by
  intro e he
  rcases hd.cases he with h' | rfl | rfl
  · exact h e h'.1
  · exact ⟨h1, Or.inr ⟨ha, hx⟩⟩
  · exact ⟨h2, Or.inr ⟨hx, hb⟩⟩

lemma turn_ne_symm (h : turn a b ≠ 0) : turn b a ≠ 0 := by rw [turn_swap]; exact neg_ne_zero.2 h

/-- Every edge turns positively, and is an edge of `N` or lies in `T`. -/
def GoodInside (N : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (T : Set (Fin 3 → ℝ))
    (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  ∀ e ∈ L.dedges, 0 < turn e.1 e.2 ∧ (e ∈ N ∨ e.1 ∈ T ∧ e.2 ∈ T)

lemma GoodInside.step (h : GoodInside N T L) (hd : IsDelta L L' a b x) (ha : a ∈ T) (hb : b ∈ T)
    (hx : x ∈ T) (h1 : 0 < turn a x) (h2 : 0 < turn x b) : GoodInside N T L' := by
  intro e he
  rcases hd.cases he with h' | rfl | rfl
  · exact h e h'.1
  · exact ⟨h1, Or.inr ⟨ha, hx⟩⟩
  · exact ⟨h2, Or.inr ⟨hx, hb⟩⟩

end QOU.MathlibExt.PL
