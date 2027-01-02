/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.QuantumPlaneIrreducible
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Dressing by the strands `V` and `W`, and what a transition can give

`V` is the strand of degree 2 and `W` the strand of degree 3. `M` is a group of classes of graded states, `s` adds one letter, and `m` is an
additive mass in which a letter weighs `p`. A state `B` is dressed freely by the symmetric powers of a strand of degree `d` when the exact
Koszul row of that strand holds on classes.

* `row_V`: the row `0 → Λ²V⊗A → V⊗A → A → B → 0` gives `(1 − p)² · m A = m B`.
* `row_W`: the row of `W` gives `(1 − p)³ · m C = m A`.
* `rows_VW`: both together give `(1 − p)⁵ · m C = m B`.
* `row_V_count`, `row_W_count`: the rows with any value for a letter. The plain count and the loop value both fit.
* `loop_factor_V_at_inv`, `loop_factor_V_at_one`, `loop_factor_W_at_one`, `loop_dressed_neg`: what the loop values give.
* `exists_counts`: every count of a letter occurs, with every undressed mass.
* `exists_dressings`: both dressings exist over the same undressed state, for every undressed mass. So the rows do not say which strands dress.
* `dressing_lt`: for `0 < p < 1` and a positive undressed mass the two dressed masses differ.
* `colour_neutral_sum`: if only states without colour are kept, and no positive power of `W` contains such a state, the sum over the letters
  of `V` and `W` is the sum over the letters of `V`.
* `all_neutral_sum`: the same condition asked of `V` as well leaves the undressed state only.
* `two_mul_transition`, `sq_transition`: a transition value that is the same in both directions is no difference of masses unless it is
  2-torsion, and no ratio of masses unless it squares to 1.

* `dressing_not_fixed`: the statements about the letters of `V` and `W` in one theorem, with the cut-off of the quantum plane at any degree.

Assumptions are hypotheses of each theorem. No measured value enters.
-/

namespace QOU.MassTheory.MuonDressingRows

section Rows

variable {M R : Type*} [AddCommGroup M] [CommRing R]

/-- **The row of `V`.** -/
theorem row_V (s : M →+ M) (m : M →+ R) {p : R} (hs : ∀ x, m (s x) = p * m x) {A B : M}
    (h : A - (2 : ℤ) • s A + s (s A) = B) : (1 - p) ^ 2 * m A = m B := by
  rw [← h, map_add, map_sub, map_zsmul, hs, hs, hs, zsmul_eq_mul]
  push_cast
  ring

/-- **The row of `W`.** -/
theorem row_W (s : M →+ M) (m : M →+ R) {p : R} (hs : ∀ x, m (s x) = p * m x) {A C : M}
    (h : C - (3 : ℤ) • s C + (3 : ℤ) • s (s C) - s (s (s C)) = A) : (1 - p) ^ 3 * m C = m A := by
  rw [← h, map_sub, map_add, map_sub, map_zsmul, map_zsmul, hs, hs, hs, hs, hs, hs, zsmul_eq_mul, zsmul_eq_mul]
  push_cast
  ring

/-- **Both rows.** -/
theorem rows_VW (s : M →+ M) (m : M →+ R) {p : R} (hs : ∀ x, m (s x) = p * m x) {A B C : M}
    (hV : A - (2 : ℤ) • s A + s (s A) = B) (hW : C - (3 : ℤ) • s C + (3 : ℤ) • s (s C) - s (s (s C)) = A) :
    (1 - p) ^ 5 * m C = m B := by
  rw [← row_V s m hs hV, ← row_W s m hs hW]
  ring

/-- **The rows do not choose the strands.** Over every undressed mass `b` there are a state `A` dressed by `V` alone and a state `C` dressed by
`V` and `W`, with one shift and one additive mass. -/
theorem exists_dressings {p : R} (hu : IsUnit (1 - p)) (b : R) :
    ∃ (s m : R →+ R) (A B C : R), (∀ x, m (s x) = p * m x) ∧ A - (2 : ℤ) • s A + s (s A) = B ∧
      C - (3 : ℤ) • s C + (3 : ℤ) • s (s C) - s (s (s C)) = A ∧ m B = b := by
  obtain ⟨u, hu⟩ := hu
  have e : (1 - p) * (↑u⁻¹ : R) = 1 := by rw [← hu, Units.mul_inv]
  refine ⟨AddMonoidHom.mulLeft p, AddMonoidHom.id R, (↑u⁻¹ : R) ^ 2 * b, b, (↑u⁻¹ : R) ^ 5 * b, fun x => rfl, ?_, ?_, rfl⟩
  · have e2 : ((1 - p) * (↑u⁻¹ : R)) ^ 2 = 1 := by rw [e, one_pow]
    simp only [AddMonoidHom.coe_mulLeft, zsmul_eq_mul]
    push_cast
    linear_combination b * e2
  · have e3 : ((1 - p) * (↑u⁻¹ : R)) ^ 3 = 1 := by rw [e, one_pow]
    simp only [AddMonoidHom.coe_mulLeft, zsmul_eq_mul]
    push_cast
    linear_combination (↑u⁻¹ : R) ^ 2 * b * e3

/-- **The count of a letter is free.** The row of a strand of degree 2 uses only that `Λ²V = ∅`. If tensoring with `V` multiplies the mass by
any `v`, the factor is `1 − v p + p²`. The plain count is `v = 2`, the loop value is `v = q + q⁻¹`. -/
theorem row_V_count (s t : M →+ M) (m : M →+ R) {p v : R} (hs : ∀ x, m (s x) = p * m x) (ht : ∀ x, m (t x) = v * m x) {A B : M}
    (h : A - s (t A) + s (s A) = B) : (1 - v * p + p ^ 2) * m A = m B := by
  rw [← h, map_add, map_sub, hs, ht, hs, hs]
  ring

/-- Every count `v` and every letter weight `p` occur, with every undressed mass, as long as `1 − v p + p²` is a unit. -/
theorem exists_counts {p v : R} (hu : IsUnit (1 - v * p + p ^ 2)) (b : R) :
    ∃ (s t m : R →+ R) (A B : R), (∀ x, m (s x) = p * m x) ∧ (∀ x, m (t x) = v * m x) ∧ A - s (t A) + s (s A) = B ∧ m B = b := by
  obtain ⟨u, hu⟩ := hu
  have e : (1 - v * p + p ^ 2) * (↑u⁻¹ : R) = 1 := by rw [← hu, Units.mul_inv]
  refine ⟨AddMonoidHom.mulLeft p, AddMonoidHom.mulLeft v, AddMonoidHom.id R, (↑u⁻¹ : R) * b, b, fun x => rfl, fun x => rfl, ?_, rfl⟩
  simp only [AddMonoidHom.coe_mulLeft]
  linear_combination b * e

/-- The same for a strand of degree 3, with `v` for `W` and `w` for `Λ²W`. -/
theorem row_W_count (s t t' : M →+ M) (m : M →+ R) {p v w : R} (hs : ∀ x, m (s x) = p * m x) (ht : ∀ x, m (t x) = v * m x)
    (ht' : ∀ x, m (t' x) = w * m x) {A B : M} (h : A - s (t A) + s (s (t' A)) - s (s (s A)) = B) :
    (1 - v * p + w * p ^ 2 - p ^ 3) * m A = m B := by
  rw [← h, map_sub, map_add, map_sub, hs, ht, hs, hs, ht', hs, hs, hs]
  ring

end Rows

section Loop

variable {R : Type*} [CommRing R]

/-- Loop values, strand of degree 2: the factor splits. `u` is the inverse of `q`. -/
theorem loop_factor_V {q u : R} (h : q * u = 1) (p : R) : 1 - (q + u) * p + p ^ 2 = (1 - q * p) * (1 - u * p) := by
  linear_combination (-p ^ 2) * h

/-- Loop values, strand of degree 3, with `[3] = q² + 1 + q⁻²`. -/
theorem loop_factor_W {q u : R} (h : q * u = 1) (p : R) :
    1 - (q ^ 2 + 1 + u ^ 2) * p + (q ^ 2 + 1 + u ^ 2) * p ^ 2 - p ^ 3 = (1 - q ^ 2 * p) * (1 - p) * (1 - u ^ 2 * p) := by
  linear_combination (-(q * u + 1) * p ^ 2 * (1 - p)) * h

/-- At the letter weight `q⁻¹` the loop factor of `V` is zero: a free dressing would force a massless undressed state. -/
theorem loop_factor_V_at_inv {q u : R} (h : q * u = 1) : 1 - (q + u) * u + u ^ 2 = 0 := by
  linear_combination (-1 : R) * h

/-- With no letter weight the loop factor of `V` is `−q (1 − q⁻¹)²`: the double pole, with another coefficient. -/
theorem loop_factor_V_at_one {q u : R} (h : q * u = 1) : 1 - (q + u) * 1 + 1 ^ 2 = -(q * (1 - u) ^ 2) := by
  linear_combination (u - 2) * h

/-- With no letter weight the loop factor of `W` is zero, because `Λ²W` is dual to `W` and both have the same loop value `w`. -/
theorem loop_factor_W_at_one (w : R) : 1 - w * 1 + w * 1 ^ 2 - 1 ^ 3 = 0 := by ring

end Loop

section LoopOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Loop values without a letter weight give masses of opposite sign.** For `q > 0`, `q ≠ 1`, a positive undressed mass has a negative dressed
mass. -/
theorem loop_dressed_neg {q u a b : R} (h : q * u = 1) (hq : 0 < q) (hq1 : q ≠ 1) (hb : 0 < b)
    (hab : (1 - (q + u) * 1 + 1 ^ 2) * a = b) : a < 0 := by
  rw [loop_factor_V_at_one h] at hab
  have hu : 1 - u ≠ 0 := by
    intro h0
    have : u = 1 := (sub_eq_zero.1 h0).symm
    exact hq1 (by simpa [this] using h)
  have hc : 0 < q * (1 - u) ^ 2 := mul_pos hq (by positivity)
  by_contra ha
  have := mul_nonneg hc.le (not_lt.1 ha)
  linarith

end LoopOrdered

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The dressing by `V` and `W` is heavier than the dressing by `V`. -/
theorem dressing_lt {p a b c : R} (h0 : 0 < p) (h1 : p < 1) (hb : 0 < b) (ha : (1 - p) ^ 2 * a = b) (hc : (1 - p) ^ 3 * c = a) :
    a < c := by
  have hp : 0 < 1 - p := sub_pos.2 h1
  have ha0 : 0 < a := pos_of_mul_pos_right (ha ▸ hb) (pow_nonneg hp.le 2)
  have hc0 : 0 < c := pos_of_mul_pos_right (hc ▸ ha0) (pow_nonneg hp.le 3)
  have h3 : (1 - p) ^ 3 < 1 := pow_lt_one₀ hp.le (sub_lt_self _ h0) three_ne_zero
  calc a = (1 - p) ^ 3 * c := hc.symm
    _ < 1 * c := mul_lt_mul_of_pos_right h3 hc0
    _ = c := one_mul c

end Ordered

section Neutral

open Finset

variable {R : Type*} [CommSemiring R]

/-- **Colour neutrality removes the letters of `W`.** `a j` counts the states of degree `j` in the letters of `V`, and `c k` the states without
colour in the `k`-th symmetric power of `W`. -/
theorem colour_neutral_sum (p : R) (a c : ℕ → R) (h0 : c 0 = 1) (hc : ∀ k, k ≠ 0 → c k = 0) (n : ℕ) :
    ∑ j ∈ range (n + 1), ∑ k ∈ range (n + 1), a j * c k * p ^ (j + k) = ∑ j ∈ range (n + 1), a j * p ^ j := by
  refine sum_congr rfl fun j _ => ?_
  rw [sum_eq_single 0 (fun k _ hk => by rw [hc k hk, mul_zero, zero_mul]) (fun h => absurd (mem_range.2 n.succ_pos) h), h0, mul_one,
    add_zero]

/-- The same condition on both strands leaves the undressed state only. -/
theorem all_neutral_sum (p : R) (a c : ℕ → R) (ha0 : a 0 = 1) (ha : ∀ j, j ≠ 0 → a j = 0) (h0 : c 0 = 1)
    (hc : ∀ k, k ≠ 0 → c k = 0) (n : ℕ) :
    ∑ j ∈ range (n + 1), ∑ k ∈ range (n + 1), a j * c k * p ^ (j + k) = 1 := by
  rw [colour_neutral_sum p a c h0 hc, sum_eq_single 0 (fun j _ hj => by rw [ha j hj, zero_mul])
    (fun h => absurd (mem_range.2 n.succ_pos) h), ha0, one_mul, pow_zero]

end Neutral

section Transition

variable {P : Type*}

/-- A value of the step from `x` to `y` that adds up along steps, as a difference of masses does, and is the same in both directions, as a
volume is, has twice its value equal to zero. -/
theorem two_mul_transition {G : Type*} [AddCommGroup G] (t : P → P → G) (hadd : ∀ x y z, t x y + t y z = t x z)
    (hsymm : ∀ x y, t x y = t y x) (x y : P) : (2 : ℕ) • t x y = 0 := by
  have hx : t x x = 0 := by simpa using hadd x x x
  rw [two_nsmul]
  nth_rewrite 2 [hsymm x y]
  rw [hadd, hx]

/-- A value of the step that multiplies along steps, as a ratio of masses does, and is the same in both directions squares to 1. -/
theorem sq_transition {G : Type*} [Group G] (t : P → P → G) (hmul : ∀ x y z, t x y * t y z = t x z)
    (hsymm : ∀ x y, t x y = t y x) (x y : P) : t x y ^ 2 = 1 := by
  have hx : t x x = 1 := by simpa using hmul x x x
  rw [pow_two]
  nth_rewrite 2 [hsymm x y]
  rw [hmul, hx]

end Transition

/-! ## What the rows leave open -/

universe u v

/-- **What the dressing does not fix**, the five items of `prop:muon-dressing-not-fixed`: the factors of `V` and of `V` with `W`; every letter
weight and every undressed mass occur with both dressings; every count of a letter occurs; loop values without a letter weight make the
dressed mass negative; the letters can stop at any degree. -/
theorem dressing_not_fixed :
    (∀ (M : Type u) (R : Type v) [AddCommGroup M] [CommRing R] (s : M →+ M) (m : M →+ R) (p : R), (∀ x, m (s x) = p * m x) →
      ∀ A B : M, A - (2 : ℤ) • s A + s (s A) = B → (1 - p) ^ 2 * m A = m B ∧
        ∀ C : M, C - (3 : ℤ) • s C + (3 : ℤ) • s (s C) - s (s (s C)) = A → (1 - p) ^ 5 * m C = m B) ∧
    (∀ (R : Type v) [CommRing R] (p : R), IsUnit (1 - p) → ∀ b : R, ∃ (s m : R →+ R) (A B C : R), (∀ x, m (s x) = p * m x) ∧
      A - (2 : ℤ) • s A + s (s A) = B ∧ C - (3 : ℤ) • s C + (3 : ℤ) • s (s C) - s (s (s C)) = A ∧ m B = b) ∧
    (∀ (R : Type v) [CommRing R] (p v : R), IsUnit (1 - v * p + p ^ 2) → ∀ b : R, ∃ (s t m : R →+ R) (A B : R),
      (∀ x, m (s x) = p * m x) ∧ (∀ x, m (t x) = v * m x) ∧ A - s (t A) + s (s A) = B ∧ m B = b) ∧
    (∀ (R : Type v) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q u a b : R), q * u = 1 → 0 < q → q ≠ 1 → 0 < b →
      (1 - (q + u) * 1 + 1 ^ 2) * a = b → a < 0) ∧
    (∀ (R : Type v) [CommRing R] (q qi : R) (k : ℕ), ∃ I : AddSubgroup (QuantumPlane.QPlane q),
      (∀ x ∈ I, (∀ c : R, c • x ∈ I) ∧ (∀ i, QuantumPlane.gen q i * x ∈ I) ∧ QuantumPlane.opE q qi x ∈ I ∧ QuantumPlane.opF q qi x ∈ I) ∧
      (∀ n < k, ∀ x ∈ I, x ∈ QuantumPlane.deg q n → x = 0) ∧ ∀ n, k ≤ n → ∀ x ∈ QuantumPlane.deg q n, x ∈ I) :=
  ⟨fun _ _ _ _ s m _ hs _ _ hV => ⟨row_V s m hs hV, fun _ hW => rows_VW s m hs hV hW⟩, fun _ _ _ hu b => exists_dressings hu b,
   fun _ _ _ _ hu b => exists_counts hu b, fun _ _ _ _ _ _ _ _ h hq hq1 hb hab => loop_dressed_neg h hq hq1 hb hab,
   fun _ _ q qi k => by
    obtain ⟨I, hI, hlow, hhigh⟩ := QuantumPlane.exists_cutoff q qi k
    refine ⟨I.toAddSubgroup, fun x hx => ⟨fun c => I.smul_mem c hx, fun i => hI.mul_mem i x hx, hI.opE_mem x hx, hI.opF_mem x hx⟩,
      fun n hn x hx hx' => ?_, fun n hn x hx => hhigh n hn hx⟩
    have h : x ∈ I ⊓ QuantumPlane.deg q n := ⟨hx, hx'⟩
    rw [hlow n hn] at h
    simpa using h⟩

end QOU.MassTheory.MuonDressingRows
