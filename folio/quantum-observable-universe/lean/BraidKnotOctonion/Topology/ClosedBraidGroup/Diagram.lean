/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.BraidClosure
import Mathlib.Topology.Order.Lattice

set_option autoImplicit false

/-!
# The closed braid over the plane

A `Shape` records a braid diagram: the number `n` of strands, the number `m` of crossings, and for the crossing `s` its
place `g s` and its sign `e s`.  `Shape.L` is the closed braid of the diagram in `(ℝ × ℝ) × ℝ`.  In the strip
`0 < x < m`, `y < 0`, the crossing `s` lies over `s ≤ x ≤ s + 1`; outside of the strip the strand `j` runs flat along the
level line `ρ = j` of the distance `ρ` from the axis.

The functions `Shape.R j` on the plane are continuous, and the strand at the place `j` runs over `R j = ρ`.  So the plane
without the projection of the braid is the set `Shape.W` where no `R j` is equal to `ρ`.
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology

open QOU.MathlibExt.PL.GeomBraid (closureLevel)

/-- The shape of a braid diagram: `m` crossings on the strands `1, …, n`; the crossing `s` is between the strands
at the places `g s + 1` and `g s + 2`, and `e s` is the height of the first one. -/
structure Shape where
  n : ℕ
  m : ℕ
  g : ℕ → ℕ
  e : ℕ → ℝ
  g_le : ∀ s < m, g s + 2 ≤ n
  e_eq : ∀ s, e s = 1 ∨ e s = -1

namespace Shape

variable (B : Shape)

/-- The distance of the strand `q` from the axis in the crossing `s`. -/
def Y (s : ℕ) (ξ : ℝ) (q : ℕ) : ℝ := if q = B.g s + 1 then q + ξ else if q = B.g s + 2 then q - ξ else q

/-- The height of the strand `q` in the crossing `s`. -/
def Z (s : ℕ) (ξ : ℝ) (q : ℕ) : ℝ :=
  if q = B.g s + 1 then B.e s * min (2 * ξ) (2 - 2 * ξ) else if q = B.g s + 2 then -(B.e s * min (2 * ξ) (2 - 2 * ξ)) else 0

/-- The inside of the strip. -/
def Strip : Set (ℝ × ℝ) := {q | 0 < q.1 ∧ q.1 < B.m ∧ q.2 < 0}

/-- The distance from the axis. -/
noncomputable def ρ (q : ℝ × ℝ) : ℝ := closureLevel B.m q

/-- The closed braid. -/
def L : Set ((ℝ × ℝ) × ℝ) :=
  {p | ∃ s < B.m, ∃ ξ ∈ Icc (0 : ℝ) 1, ∃ q ∈ Icc 1 B.n, p = (((s : ℝ) + ξ, -B.Y s ξ q), B.Z s ξ q)} ∪
    {p | p.1 ∉ B.Strip ∧ p.2 = 0 ∧ ∃ q ∈ Icc 1 B.n, B.ρ p.1 = q}

variable {B}

/-- In the strip the distance from the axis is `-y`. -/
theorem ρ_strip {q : ℝ × ℝ} (h0 : 0 ≤ q.1) (h1 : q.1 ≤ B.m) (hy : q.2 < 0) : B.ρ q = -q.2 := by
  unfold ρ closureLevel
  rw [abs_of_neg hy, max_eq_right]
  exact max_le (by linarith) (by linarith)

/-- The strands keep the distance `1` from the axis. -/
theorem one_le_Y {s : ℕ} {ξ : ℝ} (h : ξ ∈ Icc (0 : ℝ) 1) {q : ℕ} (hq : 1 ≤ q) : 1 ≤ B.Y s ξ q := by
  obtain ⟨h0, h1⟩ := h
  have hq' : (1 : ℝ) ≤ q := by exact_mod_cast hq
  unfold Y; split_ifs with a b
  · linarith
  · have : (q : ℝ) = B.g s + 2 := by exact_mod_cast b
    have : (0 : ℝ) ≤ B.g s := Nat.cast_nonneg _
    linarith
  · exact hq'

/-- The heights of the strands are at most `1` in absolute value. -/
theorem abs_Z_le {s : ℕ} {ξ : ℝ} (h : ξ ∈ Icc (0 : ℝ) 1) (q : ℕ) : |B.Z s ξ q| ≤ 1 := by
  obtain ⟨h0, h1⟩ := h
  have h2 : 0 ≤ min (2 * ξ) (2 - 2 * ξ) := le_min (by linarith) (by linarith)
  have h3 : min (2 * ξ) (2 - 2 * ξ) ≤ 1 := by
    rcases le_total ξ (1 / 2) with h | h
    · exact (min_le_left _ _).trans (by linarith)
    · exact (min_le_right _ _).trans (by linarith)
  unfold Z; rw [abs_le]
  rcases B.e_eq s with e | e <;> rw [e] <;> split_ifs <;> constructor <;> linarith

/-- At the ends of a crossing the strands are at whole levels, at height `0`. -/
theorem ends {s : ℕ} (hs : s < B.m) {ξ : ℝ} (h : ξ = 0 ∨ ξ = 1) {q : ℕ} (hq : q ∈ Icc 1 B.n) :
    B.Z s ξ q = 0 ∧ ∃ q' ∈ Icc 1 B.n, B.Y s ξ q = q' := by
  have hg := B.g_le s hs
  obtain ⟨q1, q2⟩ := hq
  constructor
  · rcases h with rfl | rfl <;> unfold Z <;> norm_num
  · rcases h with rfl | rfl
    · exact ⟨q, ⟨q1, q2⟩, by unfold Y; split_ifs <;> simp⟩
    · unfold Y; split_ifs with a b
      · exact ⟨q + 1, ⟨by omega, by omega⟩, by push_cast; ring⟩
      · exact ⟨q - 1, ⟨by omega, by omega⟩, by push_cast [show 1 ≤ q from q1]; ring⟩
      · exact ⟨q, ⟨q1, q2⟩, rfl⟩

/-- All whole levels occur at the ends of a crossing. -/
theorem ends_surj {s : ℕ} (hs : s < B.m) {ξ : ℝ} (h : ξ = 0 ∨ ξ = 1) {q : ℕ} (hq : q ∈ Icc 1 B.n) :
    ∃ q' ∈ Icc 1 B.n, B.Y s ξ q' = q ∧ B.Z s ξ q' = 0 := by
  have hg := B.g_le s hs
  obtain ⟨q1, q2⟩ := hq
  rcases h with rfl | rfl
  · exact ⟨q, ⟨q1, q2⟩, by unfold Y; split_ifs <;> simp, (ends hs (Or.inl rfl) ⟨q1, q2⟩).1⟩
  · by_cases a : q = B.g s + 1
    · have : q + 1 ∈ Icc 1 B.n := ⟨by omega, by omega⟩
      exact ⟨q + 1, this, by unfold Y; rw [if_neg (by omega), if_pos (by omega)]; push_cast; ring,
        (ends hs (Or.inr rfl) this).1⟩
    by_cases b : q = B.g s + 2
    · have : q - 1 ∈ Icc 1 B.n := ⟨by omega, by omega⟩
      exact ⟨q - 1, this, by unfold Y; rw [if_pos (by omega)]; push_cast [show 1 ≤ q from q1]; ring,
        (ends hs (Or.inr rfl) this).1⟩
    · exact ⟨q, ⟨q1, q2⟩, by unfold Y; rw [if_neg a, if_neg b], (ends hs (Or.inr rfl) ⟨q1, q2⟩).1⟩

/-- The points of the closed braid over a point outside the strip. -/
theorem outer_fibre {q : ℝ × ℝ} (hq : q ∉ B.Strip) (z : ℝ) :
    (q, z) ∈ B.L ↔ z = 0 ∧ ∃ j ∈ Icc 1 B.n, B.ρ q = j := by
  refine ⟨?_, fun h => Or.inr ⟨hq, h⟩⟩
  rintro (⟨s, hs, ξ, hξ, j, hj, e⟩ | h)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    have hY := one_le_Y (B := B) (s := s) hξ hj.1
    have hsm : (s : ℝ) + 1 ≤ B.m := by exact_mod_cast hs
    have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
    obtain ⟨h0, h1⟩ := hξ
    have hξ' : ξ = 0 ∨ ξ = 1 := by
      by_contra hc
      push_neg at hc
      refine hq ⟨?_, ?_, ?_⟩ <;> simp only
      · have := lt_of_le_of_ne h0 hc.1.symm; linarith
      · have := lt_of_le_of_ne h1 hc.2; linarith
      · linarith
    obtain ⟨e1, j', hj', e2⟩ := ends hs hξ' hj
    refine ⟨e1, j', hj', ?_⟩
    rw [ρ_strip (by simp only; linarith) (by simp only; linarith) (by simp only; linarith)]
    simp only [neg_neg, e2]
  · exact h.2

/-- The points of the closed braid over a point of the strip. -/
theorem strip_fibre {s : ℕ} (hs : s < B.m) {ξ : ℝ} (hξ : ξ ∈ Icc (0 : ℝ) 1) {y : ℝ} (hy : y < 0) (z : ℝ) :
    (((s : ℝ) + ξ, y), z) ∈ B.L ↔ ∃ j ∈ Icc 1 B.n, -y = B.Y s ξ j ∧ z = B.Z s ξ j := by
  have hsm : (s : ℝ) + 1 ≤ B.m := by exact_mod_cast hs
  have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  constructor
  · rintro (⟨s', hs', ξ', hξ', j, hj, e⟩ | ⟨h, hz, j, hj, e⟩)
    · obtain ⟨e1, e2⟩ := Prod.mk.inj e
      obtain ⟨e3, e4⟩ := Prod.mk.inj e1
      rcases lt_trichotomy s s' with h | h | h
      · have : (s : ℝ) + 1 ≤ s' := by exact_mod_cast h
        have a1 : ξ' = 0 := by linarith [hξ.2, hξ'.1]
        have a2 : ξ = 1 := by linarith [hξ.2, hξ'.1]
        obtain ⟨f1, j', hj', f2⟩ := ends hs' (Or.inl a1) hj
        obtain ⟨j'', hj'', f3, f4⟩ := ends_surj hs (Or.inr a2) hj'
        exact ⟨j'', hj'', by linarith, by rw [e2, f1, f4]⟩
      · subst h
        have : ξ = ξ' := by linarith
        subst this
        exact ⟨j, hj, by linarith, e2⟩
      · have : (s' : ℝ) + 1 ≤ s := by exact_mod_cast h
        have a1 : ξ' = 1 := by linarith [hξ'.2, hξ.1]
        have a2 : ξ = 0 := by linarith [hξ'.2, hξ.1]
        obtain ⟨f1, j', hj', f2⟩ := ends hs' (Or.inr a1) hj
        obtain ⟨j'', hj'', f3, f4⟩ := ends_surj hs (Or.inl a2) hj'
        exact ⟨j'', hj'', by linarith, by rw [e2, f1, f4]⟩
    · simp only at h hz e
      have hξ' : ξ = 0 ∨ ξ = 1 := by
        by_contra hc
        push_neg at hc
        have h1 := lt_of_le_of_ne hξ.1 hc.1.symm
        have h2 := lt_of_le_of_ne hξ.2 hc.2
        exact h ⟨by simp only; linarith, by simp only; linarith, hy⟩
      rw [ρ_strip (by simp only; linarith [hξ.1]) (by simp only; linarith [hξ.2]) hy] at e
      obtain ⟨j', hj', f3, f4⟩ := ends_surj hs hξ' hj
      exact ⟨j', hj', by rw [f3]; exact e, by rw [f4, hz]⟩
  · rintro ⟨j, hj, e1, e2⟩
    exact Or.inl ⟨s, hs, ξ, hξ, j, hj, by rw [← e1, neg_neg, e2]⟩

/-- Every point of the strip lies in a crossing. -/
theorem exists_slab {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ B.m) (hm : B.m ≠ 0) :
    ∃ s < B.m, ∃ ξ ∈ Icc (0 : ℝ) 1, x = s + ξ := by
  rcases h1.lt_or_eq with h | h
  · exact ⟨⌊x⌋₊, (Nat.floor_lt h0).2 h, x - ⌊x⌋₊, ⟨by linarith [Nat.floor_le h0], by linarith [Nat.lt_floor_add_one x]⟩, by ring⟩
  · refine ⟨B.m - 1, by omega, 1, ⟨by norm_num, le_rfl⟩, ?_⟩
    rw [h]; push_cast [Nat.one_le_iff_ne_zero.2 hm]; ring

/-- The closed braid lies between the heights `-1` and `1`. -/
theorem abs_height_le {p : (ℝ × ℝ) × ℝ} (h : p ∈ B.L) : |p.2| ≤ 1 := by
  rcases h with ⟨s, hs, ξ, hξ, q, hq, rfl⟩ | ⟨-, h, -⟩
  · exact abs_Z_le hξ q
  · rw [h]; norm_num

/-- The closed braid is a closed set. -/
theorem isClosed_L : IsClosed B.L := by
  refine IsClosed.union ?_ ?_
  · have : {p : (ℝ × ℝ) × ℝ | ∃ s < B.m, ∃ ξ ∈ Icc (0 : ℝ) 1, ∃ q ∈ Icc 1 B.n, p = (((s : ℝ) + ξ, -B.Y s ξ q), B.Z s ξ q)}
        = ⋃ s ∈ Iio B.m, ⋃ q ∈ Icc 1 B.n, (fun ξ : ℝ => (((s : ℝ) + ξ, -B.Y s ξ q), B.Z s ξ q)) '' Icc 0 1 := by
      ext p; simp only [mem_iUnion, mem_image, mem_setOf_eq, mem_Iio]
      constructor
      · rintro ⟨s, hs, ξ, hξ, q, hq, e⟩; exact ⟨s, hs, q, hq, ξ, hξ, e.symm⟩
      · rintro ⟨s, hs, q, hq, ξ, hξ, e⟩; exact ⟨s, hs, ξ, hξ, q, hq, e.symm⟩
    rw [this]
    refine (finite_Iio _).isClosed_biUnion fun s _ => (finite_Icc _ _).isClosed_biUnion fun q _ => ?_
    refine (isCompact_Icc.image ?_).isClosed
    unfold Y Z
    split_ifs <;> fun_prop
  · have h1 : IsClosed {p : (ℝ × ℝ) × ℝ | p.1 ∉ B.Strip} := by
      have : IsOpen B.Strip := (isOpen_lt continuous_const continuous_fst).inter
        ((isOpen_lt continuous_fst continuous_const).inter (isOpen_lt continuous_snd continuous_const))
      exact (this.preimage continuous_fst).isClosed_compl
    have h2 : IsClosed {p : (ℝ × ℝ) × ℝ | ∃ q ∈ Icc 1 B.n, B.ρ p.1 = q} := by
      have : {p : (ℝ × ℝ) × ℝ | ∃ q ∈ Icc 1 B.n, B.ρ p.1 = q} = ⋃ q ∈ Icc 1 B.n, {p | B.ρ p.1 = q} := by ext; simp
      rw [this]
      refine (finite_Icc _ _).isClosed_biUnion fun q _ => isClosed_eq ?_ continuous_const
      unfold ρ closureLevel; fun_prop
    exact h1.inter ((isClosed_eq continuous_snd continuous_const).inter h2)

/-! ### The levels as functions on the plane -/

variable (B) in
/-- The bend of the strands at the crossing `s`. -/
noncomputable def bend (s : ℕ) (q : ℝ × ℝ) : ℝ := min (max 0 (min (q.1 - s) (s + 1 - q.1))) (max 0 (-q.2))

variable (B) in
/-- The distance from the axis of the strand at the place `j`, counted from the axis. -/
noncomputable def R (j : ℕ) (q : ℝ × ℝ) : ℝ :=
  j + ∑ s ∈ Finset.range B.m, if j = B.g s + 1 then bend s q else if j = B.g s + 2 then -bend s q else 0

/-- Outside of the strip the strand `j` has the level `j`. -/
theorem R_outer {q : ℝ × ℝ} (hq : q ∉ B.Strip) (j : ℕ) : B.R j q = j := by
  have hb : ∀ s ∈ Finset.range B.m, bend s q = 0 := by
    intro s hs
    have hsm : (s : ℝ) + 1 ≤ B.m := by exact_mod_cast Finset.mem_range.1 hs
    have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
    unfold bend
    by_cases h : 0 < q.1 ∧ q.1 < B.m
    · have hy : 0 ≤ q.2 := not_lt.1 fun hy => hq ⟨h.1, h.2, hy⟩
      rw [max_eq_left (a := (0 : ℝ)) (b := -q.2) (by linarith)]
      exact min_eq_right (le_max_left _ _)
    · rw [max_eq_left (a := (0 : ℝ)) (b := min _ _)]
      · exact min_eq_left (le_max_left _ _)
      · by_cases h' : 0 < q.1
        · have : (B.m : ℝ) ≤ q.1 := not_lt.1 fun h'' => h ⟨h', h''⟩
          exact (min_le_right _ _).trans (by linarith)
        · exact (min_le_left _ _).trans (by linarith)
  unfold R
  rw [Finset.sum_eq_zero, add_zero]
  intro s hs
  rw [hb s hs]; split_ifs <;> simp

/-- The level of a strand in a crossing. -/
theorem R_strip {s : ℕ} (hs : s < B.m) {ξ : ℝ} (hξ : ξ ∈ Icc (0 : ℝ) 1) {y : ℝ} (hy : y < 0) (j : ℕ) :
    B.R j ((s : ℝ) + ξ, y) = j + if j = B.g s + 1 then min (min ξ (1 - ξ)) (-y) else
      if j = B.g s + 2 then -min (min ξ (1 - ξ)) (-y) else 0 := by
  obtain ⟨h0, h1⟩ := hξ
  unfold R
  congr 1
  have e0 : bend s ((s : ℝ) + ξ, y) = min (min ξ (1 - ξ)) (-y) := by
    unfold bend
    simp only
    rw [max_eq_right (a := (0 : ℝ)) (b := -y) (by linarith), show (s : ℝ) + ξ - s = ξ by ring,
      show (s : ℝ) + 1 - (s + ξ) = 1 - ξ by ring, max_eq_right (le_min h0 (by linarith))]
  rw [Finset.sum_eq_single s, e0]
  · intro s' _ hne
    have : bend s' ((s : ℝ) + ξ, y) = 0 := by
      unfold bend
      rw [max_eq_left (a := (0 : ℝ)) (b := min _ _)]
      · exact min_eq_left (le_max_left _ _)
      · rcases lt_or_gt_of_ne hne with h | h
        · have : (s' : ℝ) + 1 ≤ s := by exact_mod_cast h
          exact (min_le_right _ _).trans (by simp only; linarith)
        · have : (s : ℝ) + 1 ≤ s' := by exact_mod_cast h
          exact (min_le_left _ _).trans (by simp only; linarith)
    rw [this]; split_ifs <;> simp
  · intro h; exact absurd (Finset.mem_range.2 hs) h

variable (B) in
/-- The regions: the points of the plane over which there is no point of the closed braid. -/
def W : Set (ℝ × ℝ) := {q | ∀ j ∈ Icc 1 B.n, B.R j q ≠ B.ρ q}

/-- A point of the plane is outside of the strip or over a crossing. -/
theorem mem_strip_cases (q : ℝ × ℝ) : q ∉ B.Strip ∨ ∃ s < B.m, ∃ ξ ∈ Icc (0 : ℝ) 1, ∃ y < 0, q = ((s : ℝ) + ξ, y) := by
  by_cases h : q ∈ B.Strip
  · obtain ⟨h0, h1, h2⟩ := h
    have hm : B.m ≠ 0 := by rintro e; rw [e, Nat.cast_zero] at h1; linarith
    obtain ⟨s, hs, ξ, hξ, e⟩ := exists_slab h0.le h1.le hm
    exact Or.inr ⟨s, hs, ξ, hξ, q.2, h2, by rw [← e]⟩
  · exact Or.inl h

/-- `W` is the plane without the projection of the closed braid. -/
theorem mem_W_iff {q : ℝ × ℝ} : q ∈ B.W ↔ ∀ z, (q, z) ∉ B.L := by
  rcases mem_strip_cases (B := B) q with h | ⟨s, hs, ξ, hξ, y, hy, rfl⟩
  · unfold W
    simp only [mem_setOf_eq, R_outer h, outer_fibre h]
    exact ⟨fun H z hz => by obtain ⟨-, j, hj, e⟩ := hz; exact H j hj e.symm, fun H j hj e => H 0 ⟨rfl, j, hj, e.symm⟩⟩
  · have hsm : (s : ℝ) + 1 ≤ B.m := by exact_mod_cast hs
    have hs0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
    have hg0 : (0 : ℝ) ≤ B.g s := Nat.cast_nonneg _
    have hg := B.g_le s hs
    unfold W
    simp only [mem_setOf_eq, R_strip hs hξ hy, strip_fibre hs hξ hy,
      ρ_strip (B := B) (q := ((s : ℝ) + ξ, y)) (by simp only; linarith [hξ.1]) (by simp only; linarith [hξ.2]) hy]
    obtain ⟨h0, h1⟩ := hξ
    have m1 : B.g s + 1 ∈ Icc 1 B.n := ⟨by omega, by omega⟩
    have m2 : B.g s + 2 ∈ Icc 1 B.n := ⟨by omega, by omega⟩
    have n1 : B.g s + 2 ≠ B.g s + 1 := by omega
    constructor
    · rintro H z ⟨j, hj, e1, -⟩
      have i1 := H _ m1
      have i2 := H _ m2
      have i3 := H j hj
      rw [if_pos rfl] at i1
      rw [if_neg n1, if_pos rfl] at i2
      push_cast at i1 i2
      unfold Y at e1
      have hj1 : (1 : ℝ) ≤ j := by exact_mod_cast hj.1
      split_ifs at e1 i3 with a b
      · have a' : (j : ℝ) = B.g s + 1 := by exact_mod_cast a
        rcases le_total ξ (1 - ξ) with h | h
        · rw [min_eq_left h, min_eq_left (by linarith)] at i1; exact i1 (by linarith)
        · rw [min_eq_right h, min_eq_left (by linarith)] at i2; exact i2 (by linarith)
      · have b' : (j : ℝ) = B.g s + 2 := by exact_mod_cast b
        rcases le_total ξ (1 - ξ) with h | h
        · rw [min_eq_left h, min_eq_left (by linarith)] at i2; exact i2 (by linarith)
        · rw [min_eq_right h, min_eq_left (by linarith)] at i1; exact i1 (by linarith)
      · exact i3 (by linarith)
    · intro H j hj e
      have hj1 : (1 : ℝ) ≤ j := by exact_mod_cast hj.1
      have i1 := fun h => H _ ⟨_, m1, h, rfl⟩
      have i2 := fun h => H _ ⟨_, m2, h, rfl⟩
      have i3 := fun h => H _ ⟨j, hj, h, rfl⟩
      unfold Y at i1 i2 i3
      rw [if_pos rfl] at i1
      rw [if_neg n1, if_pos rfl] at i2
      push_cast at i1 i2
      have hm := min_le_left (min ξ (1 - ξ)) (-y)
      split_ifs at e i3 with a b
      · have a' : (j : ℝ) = B.g s + 1 := by exact_mod_cast a
        rcases min_cases (min ξ (1 - ξ)) (-y) with ⟨c, -⟩ | ⟨c, -⟩ <;> rw [c] at e
        · rcases min_cases ξ (1 - ξ) with ⟨d, -⟩ | ⟨d, -⟩ <;> rw [d] at e
          · exact i1 (by linarith)
          · exact i2 (by linarith)
        · linarith
      · have b' : (j : ℝ) = B.g s + 2 := by exact_mod_cast b
        rcases min_cases (min ξ (1 - ξ)) (-y) with ⟨c, c'⟩ | ⟨c, c'⟩ <;> rw [c] at e
        · rcases min_cases ξ (1 - ξ) with ⟨d, -⟩ | ⟨d, -⟩ <;> rw [d] at e
          · exact i2 (by linarith)
          · exact i1 (by linarith)
        · have := min_le_left ξ (1 - ξ); have := min_le_right ξ (1 - ξ); linarith
      · exact i3 (by linarith)

end Shape
end BraidKnotOctonion.ClosedBraidPlane
