import QOU.Nuclear.UqSU4CasimirFromFullTwist
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

/-!
# The pair sums of a nucleus that count bonds in proportion to its size

Bean `qou-h7mh`. `A` nucleons carry `d` spin-isospin labels (`d = 4`), and their spin-isospin shape
`μ` has rows `μ 0 ≥ μ 1 ≥ ⋯ ≥ μ (d-1)`. A pair term that does not see the labels is `a + b P`, with
`P` the exchange of the two positions. Its sum over all pairs does not depend on the order of the
nucleons. For fermions `P` is minus the exchange `E` of the labels, and the sum of `E` over all pairs
is the content sum `c(μ)` (`NucleonPairSums.shape_of_specht`), so the sum over pairs is
`a A(A-1)/2 - b c(μ)`. `pairSum` is twice this, and nothing is divided.

* `pairSum_add_closed`: adding `m` closed shells to `μ` creates `2 m A (a d - b)` between the shells
  and the rest, besides what each has alone.
* `closed_shell_inert_iff`: this vanishes for every `μ` exactly when `b = d a`.
* `partialTrace_eq`: `b = d a` says that the pair term has zero trace over one of its two nucleons.
* `pairSum_saturating`: then the sum is `a ((d² - 1) A - deficit)`, where `deficit` is the sum of
  `δ (δ + d)` over the differences `δ` of two rows.
* `pairSum_le`, `pairSum_eq_iff`: over an ordered ring the sum is at most `a (d² - 1) A`, with
  equality exactly on closed shells. In units of a pair with even exchange (`a + b = (d + 1) a`) the
  bound is `(d - 1) A / 2` bonds, which is `3 A / 2` at `d = 4`.
* `isobar_pairSum`: on the shape of least isospin the deficit is `4 T (T + 4)`, Wigner's term.
* `twist_mul_closed`: the same combination is the exponent of the full twist, framed so that a closed
  shell multiplies.

The labels `d`, the exchange sign of fermions and equal weights for all pairs are hypotheses of the
model of a pair term. No range enters: the pair sum has no bond between two closed shells.

The inequality between the two strengths that saturation needs is classical (Breit and Wigner,
Phys. Rev. 53 (1938) 998). The statements here are the exact finite form and its equality case.

Refs: [wigner1937].
-/

set_option autoImplicit false

namespace QOU.Nuclear.SaturatingPairSum

open Finset

section Ring

variable {R : Type*} [CommRing R]

/-- The number of cells of a shape with `d` rows. -/
def size (d : ℕ) (μ : ℕ → R) : R := ∑ i ∈ range d, μ i

/-- Twice the content sum of a shape with `d` rows. -/
def content2 (d : ℕ) (μ : ℕ → R) : R := ∑ i ∈ range d, (μ i ^ 2 - (2 * (i : R) + 1) * μ i)

/-- Twice the sum over all pairs of `a + b P`, on fermions of spin-isospin shape `μ`. -/
def pairSum (d : ℕ) (a b : R) (μ : ℕ → R) : R :=
  a * (size d μ * (size d μ - 1)) - b * content2 d μ

/-- The sum of `δ (δ + d)` over the differences `δ` of two rows. -/
def deficit (d : ℕ) (μ : ℕ → R) : R :=
  ∑ i ∈ range d, ∑ j ∈ range i, (μ j - μ i) * (μ j - μ i + d)

theorem size_add_closed (d : ℕ) (μ : ℕ → R) (m : R) :
    size d (fun i => μ i + m) = size d μ + d * m := by
  simp [size, sum_add_distrib]

theorem size_closed (d : ℕ) (m : R) : size d (fun _ => m) = d * m := by simp [size]

theorem content2_add_closed (d : ℕ) (μ : ℕ → R) (m : R) :
    content2 d (fun i => μ i + m) =
      content2 d μ + content2 d (fun _ => m) + 2 * m * size d μ := by
  simp only [content2, size, mul_sum, ← sum_add_distrib]
  exact sum_congr rfl fun i _ => by ring

/-- What `m` closed shells and the shape `μ` have together, besides what each has alone. -/
theorem pairSum_add_closed (d : ℕ) (a b : R) (μ : ℕ → R) (m : R) :
    pairSum d a b (fun i => μ i + m) =
      pairSum d a b μ + pairSum d a b (fun _ => m) + 2 * m * size d μ * (a * d - b) := by
  simp only [pairSum, size_add_closed, size_closed, content2_add_closed]
  ring

/-- **A closed shell is inert exactly when `b = d a`.** One nucleon beside one closed shell already
forces it. -/
theorem closed_shell_inert_iff {d : ℕ} (hd : 0 < d) (h2 : IsLeftRegular (2 : R)) (a b : R) :
    (∀ (μ : ℕ → R) (m : R), pairSum d a b (fun i => μ i + m) =
      pairSum d a b μ + pairSum d a b (fun _ => m)) ↔ b = d * a := by
  constructor
  · intro h
    have h1 := h (fun i => if i = 0 then 1 else 0) 1
    rw [pairSum_add_closed] at h1
    have hs : size d (fun i => if i = 0 then (1 : R) else 0) = 1 := by
      simp [size, sum_ite_eq', hd]
    rw [hs] at h1
    have h3 : (2 : R) * (a * d - b) = 2 * 0 := by linear_combination h1
    linear_combination -(h2 h3)
  · rintro rfl μ m
    rw [pairSum_add_closed]
    ring

/-- The kernel of `a + b P` on the labels of two fermions, with `P = -E`. -/
def pairKernel {ι : Type*} [DecidableEq ι] (a b : R) (x y x' y' : ι) : R :=
  a * (if x = x' ∧ y = y' then 1 else 0) - b * (if x = y' ∧ y = x' then 1 else 0)

/-- **The trace over one of the two nucleons** is `a d - b` times the identity on the other, the
factor in `pairSum_add_closed`. -/
theorem partialTrace_eq {ι : Type*} [DecidableEq ι] [Fintype ι] (a b : R) (x x' : ι) :
    ∑ y, pairKernel a b x y x' y = (a * Fintype.card ι - b) * (if x = x' then 1 else 0) := by
  unfold pairKernel
  rw [sum_sub_distrib, ← mul_sum, ← mul_sum]
  have h1 : ∑ y : ι, (if x = x' ∧ y = y then (1 : R) else 0) =
      Fintype.card ι * (if x = x' then 1 else 0) := by
    simp
  have h2 : ∑ y : ι, (if x = y ∧ y = x' then (1 : R) else 0) = if x = x' then 1 else 0 := by
    rw [sum_eq_single x]
    · simp
    · intro y _ hy
      exact if_neg fun h => hy h.1.symm
    · intro h
      exact absurd (mem_univ x) h
  rw [h1, h2]
  ring

theorem sum_row_differences (d : ℕ) (μ : ℕ → R) :
    ∑ i ∈ range d, ∑ j ∈ range i, (μ j - μ i) =
      d * size d μ - ∑ i ∈ range d, (2 * (i : R) + 1) * μ i := by
  induction d with
  | zero => simp [size]
  | succ d ih =>
    simp only [size] at ih ⊢
    rw [sum_range_succ, ih, sum_range_succ (fun i => μ i),
      sum_range_succ (fun i => (2 * (i : R) + 1) * μ i), sum_sub_distrib, sum_const, card_range,
      nsmul_eq_mul]
    push_cast
    ring

theorem sum_sq_row_differences (d : ℕ) (μ : ℕ → R) :
    ∑ i ∈ range d, ∑ j ∈ range i, (μ j - μ i) ^ 2 =
      d * ∑ i ∈ range d, μ i ^ 2 - size d μ ^ 2 := by
  induction d with
  | zero => simp [size]
  | succ d ih =>
    simp only [size] at ih ⊢
    have h : ∑ j ∈ range d, (μ j - μ d) ^ 2 =
        ∑ j ∈ range d, μ j ^ 2 - 2 * μ d * ∑ j ∈ range d, μ j + d * μ d ^ 2 := by
      rw [mul_sum, ← sum_sub_distrib, ← nsmul_eq_mul, ← card_range d, ← sum_const, card_range,
        ← sum_add_distrib]
      exact sum_congr rfl fun i _ => by ring
    rw [sum_range_succ, ih, h, sum_range_succ (fun i => μ i), sum_range_succ (fun i => μ i ^ 2)]
    push_cast
    ring

/-- **The saturating pair sum.** It is linear in the size, less the deficit. -/
theorem pairSum_saturating (d : ℕ) (a : R) (μ : ℕ → R) :
    pairSum d a (d * a) μ = a * (((d : R) ^ 2 - 1) * size d μ - deficit d μ) := by
  have h1 := sum_row_differences d μ
  have h2 := sum_sq_row_differences d μ
  have h3 : deficit d μ = ∑ i ∈ range d, ∑ j ∈ range i, (μ j - μ i) ^ 2 +
      d * ∑ i ∈ range d, ∑ j ∈ range i, (μ j - μ i) := by
    simp only [deficit, mul_sum, ← sum_add_distrib]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  have h4 : content2 d μ = ∑ i ∈ range d, μ i ^ 2 - ∑ i ∈ range d, (2 * (i : R) + 1) * μ i := by
    rw [content2, sum_sub_distrib]
  rw [pairSum, h3, h1, h2, h4]
  ring

/-- **Wigner's term.** With two rows `h + t` and two rows `h - t`, so `4 h` nucleons of isospin
`T = 2 t`, the deficit is `4 T (T + 4)`. -/
theorem isobar_pairSum (a h t : R) :
    pairSum 4 a (4 * a) (fun i => if i < 2 then h + t else h - t) =
      a * (15 * (4 * h) - 4 * ((2 * t) * (2 * t + 4))) := by
  simp [pairSum, size, content2, sum_range_succ]
  ring

/-- Two, three and four nucleons in different labels: one, three and six bonds, in units of
`2 (a + b) = 10 a`. -/
theorem light_pairSums (a : R) :
    pairSum 4 a (4 * a) (fun i => if i < 2 then 1 else 0) = 10 * a ∧
    pairSum 4 a (4 * a) (fun i => if i < 3 then 1 else 0) = 3 * (10 * a) ∧
    pairSum 4 a (4 * a) (fun _ => 1) = 6 * (10 * a) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [pairSum, size, content2, sum_range_succ, sum_range_zero] <;>
    norm_num <;> ring

end Ring

section Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem deficit_nonneg (d : ℕ) {μ : ℕ → R} (hμ : Antitone μ) : 0 ≤ deficit d μ := by
  refine sum_nonneg fun i _ => sum_nonneg fun j hj => ?_
  have h := sub_nonneg.2 (hμ (mem_range.1 hj).le)
  positivity

/-- **The bound.** No shape has more than a closed shell of the same size. -/
theorem pairSum_le (d : ℕ) {a : R} (ha : 0 ≤ a) {μ : ℕ → R} (hμ : Antitone μ) :
    pairSum d a (d * a) μ ≤ a * (((d : R) ^ 2 - 1) * size d μ) := by
  rw [pairSum_saturating]
  exact mul_le_mul_of_nonneg_left (sub_le_self _ (deficit_nonneg d hμ)) ha

/-- **Equality holds exactly on closed shells**: all rows are equal. -/
theorem pairSum_eq_iff {d : ℕ} (hd : 0 < d) {a : R} (ha : 0 < a) {μ : ℕ → R} (hμ : Antitone μ) :
    pairSum d a (d * a) μ = a * (((d : R) ^ 2 - 1) * size d μ) ↔ ∀ i < d, μ i = μ 0 := by
  have hdR : (0 : R) < d := Nat.cast_pos.2 hd
  have hterm : ∀ i, ∀ j ∈ range i, 0 ≤ (μ j - μ i) * (μ j - μ i + d) := fun i j hj => by
    have h := sub_nonneg.2 (hμ (mem_range.1 hj).le)
    positivity
  rw [pairSum_saturating, (mul_right_injective₀ ha.ne').eq_iff, sub_eq_self]
  constructor
  · intro h i hi
    rcases Nat.eq_zero_or_pos i with rfl | h0
    · rfl
    have h1 := (sum_eq_zero_iff_of_nonneg fun i _ => sum_nonneg (hterm i)).1 h i (mem_range.2 hi)
    have h2 := (sum_eq_zero_iff_of_nonneg (hterm i)).1 h1 0 (mem_range.2 h0)
    have h3 := sub_nonneg.2 (hμ (Nat.zero_le i))
    rcases mul_eq_zero.1 h2 with h4 | h4
    · exact (sub_eq_zero.1 h4).symm
    · exact absurd h4 (add_pos_of_nonneg_of_pos h3 hdR).ne'
  · intro h
    refine sum_eq_zero fun i hi => sum_eq_zero fun j hj => ?_
    rw [h i (mem_range.1 hi), h j ((mem_range.1 hj).trans (mem_range.1 hi)), sub_self, zero_mul]

end Order

section Diagram

open UqSU4CasimirFromFullTwist

variable (μ : YoungDiagram) {d : ℕ}

theorem mem_cells_iff_rows (hd : μ.colLen 0 ≤ d) (p : ℕ × ℕ) :
    p ∈ μ.cells ↔ p.1 ∈ range d ∧ p.2 ∈ range (μ.rowLen p.1) := by
  rw [YoungDiagram.mem_cells, mem_range, mem_range, ← YoungDiagram.mem_iff_lt_rowLen]
  refine ⟨fun h => ⟨?_, h⟩, fun h => h.2⟩
  exact (YoungDiagram.mem_iff_lt_colLen.1 (μ.up_left_mem le_rfl (Nat.zero_le _) h)).trans_le hd

/-- The size of a Young diagram with at most `d` rows. -/
theorem card_eq_size (hd : μ.colLen 0 ≤ d) :
    (μ.cells.card : ℤ) = size d fun i => (μ.rowLen i : ℤ) := by
  have h := sum_finset_product μ.cells (range d) (fun i => range (μ.rowLen i))
    (mem_cells_iff_rows μ hd) (f := fun _ => (1 : ℤ))
  simpa [size] using h

/-- Twice the content sum of a Young diagram with at most `d` rows. -/
theorem two_contentSum (hd : μ.colLen 0 ≤ d) :
    2 * contentSum μ = content2 d fun i => (μ.rowLen i : ℤ) := by
  have h := sum_finset_product μ.cells (range d) (fun i => range (μ.rowLen i))
    (mem_cells_iff_rows μ hd) (f := fun p => ((p.2 : ℤ) - (p.1 : ℤ)))
  have hg : ∀ n : ℕ, 2 * ∑ j ∈ range n, (j : ℤ) = (n : ℤ) ^ 2 - n := fun n => by
    induction n with
    | zero => simp
    | succ n ih => rw [sum_range_succ, mul_add, ih]; push_cast; ring
  rw [contentSum, h, mul_sum, content2]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_sub_distrib, mul_sub, hg]
  simp only [sum_const, card_range, nsmul_eq_mul]
  ring

/-- **The full twist, framed for `d` labels.** The scalar `q ^ (2 c(μ))` of the full twist, to the
power `d` and corrected by `q ^ (-A (A - 1))`, is `q` to minus the saturating pair sum. -/
theorem framed_twist (hd : μ.colLen 0 ≤ d) {S : Type*} [CommRing S] (q : Sˣ) :
    (q ^ (2 * contentSum μ)) ^ d * q ^ (-((μ.cells.card : ℤ) * (μ.cells.card - 1))) =
      q ^ (-pairSum (R := ℤ) d 1 (d * 1) fun i => (μ.rowLen i : ℤ)) := by
  rw [← zpow_natCast, ← zpow_mul, ← zpow_add, two_contentSum μ hd, card_eq_size μ hd, pairSum]
  congr 1
  ring

/-- A closed shell multiplies the framed twist. -/
theorem twist_mul_closed (d : ℕ) (ν : ℕ → ℤ) (m : ℤ) {S : Type*} [CommRing S] (q : Sˣ) :
    q ^ (-pairSum (R := ℤ) d 1 (d * 1) fun i => ν i + m) =
      q ^ (-pairSum (R := ℤ) d 1 (d * 1) ν) *
        q ^ (-pairSum (R := ℤ) d 1 (d * 1) fun _ => m) := by
  rw [← zpow_add, pairSum_add_closed]
  congr 1
  ring

end Diagram

end QOU.Nuclear.SaturatingPairSum
