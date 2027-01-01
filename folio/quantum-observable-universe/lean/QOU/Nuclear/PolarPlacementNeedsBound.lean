/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Union
import Mathlib.Data.Finset.Prod
import Mathlib.Order.Interval.Finset.Basic
import Mathlib.Data.Int.Interval
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Algebra.Ring.Int.Parity

/-!
# The polar placement rule needs a distance bound

Nucleons are added one at a time to a finite set of face-centred cubic sites. Each new one takes,
among the free sites bonded to an occupied one, a site with the least value of
`(2x-1)² + (2y-1)² - 2(2z-1)²`. Write `key` for this number.

* `exists_lower`: every site is bonded to a site with a smaller `key`.
* `key_lt_of_placed`: so each new site has a smaller `key` than every site already occupied.
* `leaves_every_ball`: the added sites leave every ball, so the rule needs a bound on the
  distance.
* `key_axes_sum`: the same number taken along the three axes sums to `0`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.PolarPlacementNeedsBound

/-- Integer coordinates of a point. -/
abbrev Site : Type := ℤ × ℤ × ℤ

/-- The points of the face-centred cubic lattice. -/
def IsFcc (p : Site) : Prop := Even (p.1 + p.2.1 + p.2.2)

/-- Two sites are bonded when their squared distance is `2`. -/
def Bonded (p q : Site) : Prop :=
  (p.1 - q.1) ^ 2 + (p.2.1 - q.2.1) ^ 2 + (p.2.2 - q.2.2) ^ 2 = 2

instance (p : Site) : Decidable (IsFcc p) := by unfold IsFcc; infer_instance

instance (p q : Site) : Decidable (Bonded p q) := by unfold Bonded; infer_instance

/-- The number that the polar rule makes least. -/
def key (p : Site) : ℤ := (2 * p.1 - 1) ^ 2 + (2 * p.2.1 - 1) ^ 2 - 2 * (2 * p.2.2 - 1) ^ 2

/-- Four times the squared distance from the centre `(1/2, 1/2, 1/2)`. -/
def dist4 (p : Site) : ℤ := (2 * p.1 - 1) ^ 2 + (2 * p.2.1 - 1) ^ 2 + (2 * p.2.2 - 1) ^ 2

/-- The key along the three axes sums to zero. -/
theorem key_axes_sum (x y z : ℤ) : key (x, y, z) + key (y, z, x) + key (z, x, y) = 0 := by
  simp only [key]; ring

/-- **Every site is bonded to one with a smaller key.** -/
theorem exists_lower (p : Site) (hp : IsFcc p) : ∃ q, IsFcc q ∧ Bonded p q ∧ key q < key p := by
  obtain ⟨x, y, z⟩ := p
  obtain ⟨m, hm⟩ := hp
  simp only at hm
  have hx : ∃ d : ℤ, (d = 1 ∨ d = -1) ∧ (2 * (x + d) - 1) ^ 2 ≤ (2 * x - 1) ^ 2 := by
    rcases le_or_gt x 0 with h | h
    · exact ⟨1, Or.inl rfl, by nlinarith⟩
    · exact ⟨-1, Or.inr rfl, by nlinarith⟩
  have hz : ∃ e : ℤ, (e = 1 ∨ e = -1) ∧ (2 * z - 1) ^ 2 < (2 * (z + e) - 1) ^ 2 := by
    rcases le_or_gt z 0 with h | h
    · exact ⟨-1, Or.inr rfl, by nlinarith⟩
    · exact ⟨1, Or.inl rfl, by nlinarith⟩
  obtain ⟨d, hd, hd'⟩ := hx
  obtain ⟨e, he, he'⟩ := hz
  refine ⟨(x + d, y, z + e), ?_, ?_, ?_⟩
  · unfold IsFcc
    rcases hd with rfl | rfl <;> rcases he with rfl | rfl
    · exact ⟨m + 1, by simp only; omega⟩
    · exact ⟨m, by simp only; omega⟩
    · exact ⟨m, by simp only; omega⟩
    · exact ⟨m - 1, by simp only; omega⟩
  · unfold Bonded
    rcases hd with rfl | rfl <;> rcases he with rfl | rfl <;> ring
  · simp only [key]; linarith

/-- The sites occupied before step `n`: the core `C` and the sites added so far. -/
def occupied (C : Finset Site) (s : ℕ → Site) (n : ℕ) : Finset Site :=
  C ∪ (Finset.range n).image s

/-- The polar rule without a distance bound. -/
structure IsPolarPlacement (C : Finset Site) (s : ℕ → Site) : Prop where
  fcc : ∀ n, IsFcc (s n)
  free : ∀ n, s n ∉ occupied C s n
  touch : ∀ n, ∃ p ∈ occupied C s n, Bonded p (s n)
  least : ∀ n, ∀ q, IsFcc q → q ∉ occupied C s n → (∃ p ∈ occupied C s n, Bonded p q) →
    key (s n) ≤ key q

/-- **Each new site has a smaller key than every occupied one.** -/
theorem key_lt_of_placed {C : Finset Site} {s : ℕ → Site} (h : IsPolarPlacement C s)
    (hCf : ∀ p ∈ C, IsFcc p) (n : ℕ) {p : Site} (hp : p ∈ occupied C s n) :
    key (s n) < key p := by
  have hne : (occupied C s n).Nonempty := ⟨p, hp⟩
  obtain ⟨m, hm, hmin⟩ := (occupied C s n).exists_min_image key hne
  have hmf : IsFcc m := by
    rcases Finset.mem_union.mp hm with h1 | h1
    · exact hCf m h1
    · obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp h1
      exact h.fcc k
  obtain ⟨q, hqf, hmq, hlt⟩ := exists_lower m hmf
  have hq : q ∉ occupied C s n := fun hq => absurd (hmin q hq) (not_le.mpr hlt)
  exact ((h.least n q hqf hq ⟨m, hm, hmq⟩).trans_lt hlt).trans_le (hmin p hp)

theorem key_le_sub {C : Finset Site} {s : ℕ → Site} (h : IsPolarPlacement C s)
    (hCf : ∀ p ∈ C, IsFcc p) (n : ℕ) : key (s n) ≤ key (s 0) - n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 : key (s (n + 1)) < key (s n) := key_lt_of_placed h hCf (n + 1)
      (Finset.mem_union_right _ (Finset.mem_image_of_mem s (Finset.self_mem_range_succ n)))
    push_cast
    linarith

/-- The candidate sites around `p`. -/
def around (p : Site) : Finset Site :=
  (Finset.Icc (-1) 1 ×ˢ Finset.Icc (-1) 1 ×ˢ Finset.Icc (-1) 1).image
    fun d : Site => (p.1 + d.1, p.2.1 + d.2.1, p.2.2 + d.2.2)

theorem mem_around {p q : Site} (h : Bonded p q) : q ∈ around p := by
  unfold Bonded at h
  refine Finset.mem_image.mpr ⟨(q.1 - p.1, q.2.1 - p.2.1, q.2.2 - p.2.2), ?_, ?_⟩
  · simp only [Finset.mem_product, Finset.mem_Icc]
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;>
      nlinarith [sq_nonneg (p.1 - q.1), sq_nonneg (p.2.1 - q.2.1), sq_nonneg (p.2.2 - q.2.2)]
  · ext <;> simp

/-- Around every finite non-empty occupied set there is a free site that the rule may take. -/
theorem exists_least (P : Finset Site) (hP : P.Nonempty) (hPf : ∀ p ∈ P, IsFcc p) :
    ∃ q, IsFcc q ∧ q ∉ P ∧ (∃ p ∈ P, Bonded p q) ∧
      ∀ q', IsFcc q' → q' ∉ P → (∃ p ∈ P, Bonded p q') → key q ≤ key q' := by
  let T := (P.biUnion around).filter fun q => IsFcc q ∧ q ∉ P ∧ ∃ p ∈ P, Bonded p q
  have hT : ∀ q, q ∈ T ↔ IsFcc q ∧ q ∉ P ∧ ∃ p ∈ P, Bonded p q := by
    intro q
    refine ⟨fun h => (Finset.mem_filter.mp h).2, fun h => Finset.mem_filter.mpr ⟨?_, h⟩⟩
    obtain ⟨p, hp, hb⟩ := h.2.2
    exact Finset.mem_biUnion.mpr ⟨p, hp, mem_around hb⟩
  obtain ⟨m, hm, hmin⟩ := P.exists_min_image key hP
  obtain ⟨q, hqf, hmq, hlt⟩ := exists_lower m (hPf m hm)
  have hne : T.Nonempty :=
    ⟨q, (hT q).mpr ⟨hqf, fun hq => absurd (hmin q hq) (not_le.mpr hlt), m, hm, hmq⟩⟩
  obtain ⟨t, ht, htmin⟩ := T.exists_min_image key hne
  obtain ⟨h1, h2, h3⟩ := (hT t).mp ht
  exact ⟨t, h1, h2, h3, fun q' a b c => htmin q' ((hT q').mpr ⟨a, b, c⟩)⟩

/-- **The rule can always be carried out**: every finite non-empty core has a polar placement. -/
theorem exists_isPolarPlacement (C : Finset Site) (hC : C.Nonempty) (hCf : ∀ p ∈ C, IsFcc p) :
    ∃ s, IsPolarPlacement C s := by
  choose g g1 g2 g3 g4 using fun P : {P : Finset Site // P.Nonempty ∧ ∀ p ∈ P, IsFcc p} =>
    exists_least P.1 P.2.1 P.2.2
  let next : {P : Finset Site // P.Nonempty ∧ ∀ p ∈ P, IsFcc p} →
      {P : Finset Site // P.Nonempty ∧ ∀ p ∈ P, IsFcc p} := fun P =>
    ⟨insert (g P) P.1, Finset.insert_nonempty _ _, fun p hp => by
      rcases Finset.mem_insert.mp hp with rfl | h
      · exact g1 P
      · exact P.2.2 p h⟩
  let P : ℕ → {P : Finset Site // P.Nonempty ∧ ∀ p ∈ P, IsFcc p} :=
    fun n => Nat.rec ⟨C, hC, hCf⟩ (fun _ Q => next Q) n
  have hocc : ∀ n, occupied C (fun k => g (P k)) n = (P n).1 := by
    intro n
    induction n with
    | zero => simp [occupied, P]
    | succ n ih =>
      have e : (P (n + 1)).1 = insert (g (P n)) (P n).1 := rfl
      rw [e, ← ih]
      simp [occupied, Finset.range_add_one, Finset.image_insert, Finset.union_insert]
  refine ⟨fun k => g (P k), ⟨fun n => g1 (P n), fun n => by rw [hocc]; exact g2 (P n),
    fun n => by rw [hocc]; exact g3 (P n), fun n q hq hn hb => ?_⟩⟩
  rw [hocc] at hn hb
  exact g4 (P n) q hq hn hb

/-- **Without a distance bound the added sites leave every ball.** -/
theorem leaves_every_ball {C : Finset Site} {s : ℕ → Site} (h : IsPolarPlacement C s)
    (hCf : ∀ p ∈ C, IsFcc p) (D : ℤ) : ∃ N : ℕ, ∀ n ≥ N, D < dist4 (s n) := by
  refine ⟨(key (s 0) + 2 * |D| + 1).toNat, fun n hn => ?_⟩
  have h1 := key_le_sub h hCf n
  have h2 : key (s 0) + 2 * |D| + 1 ≤ n := Int.toNat_le.mp hn
  have h3 : -2 * dist4 (s n) ≤ key (s n) := by
    simp only [dist4, key]
    nlinarith [sq_nonneg (2 * (s n).1 - 1), sq_nonneg (2 * (s n).2.1 - 1)]
  have h4 := le_abs_self D
  linarith

/-- **The unbounded rule can be carried out, and every way of doing so leaves every ball.** -/
theorem polar_placement_needs_bound (C : Finset Site) (hC : C.Nonempty)
    (hCf : ∀ p ∈ C, IsFcc p) :
    (∃ s, IsPolarPlacement C s) ∧
    (∀ s, IsPolarPlacement C s → (∀ n, ∀ p ∈ occupied C s n, key (s n) < key p) ∧
      ∀ D : ℤ, ∃ N : ℕ, ∀ n ≥ N, D < dist4 (s n)) ∧
    ∀ x y z : ℤ, key (x, y, z) + key (y, z, x) + key (z, x, y) = 0 :=
  ⟨exists_isPolarPlacement C hC hCf,
    fun _ h => ⟨fun n _ hp => key_lt_of_placed h hCf n hp, leaves_every_ball h hCf⟩, key_axes_sum⟩

end QOU.Nuclear.PolarPlacementNeedsBound
