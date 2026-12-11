import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The colour tail as a cut (mass-tower open question Q8, thread M3)

The nucleon colour tower is `M = Σ_k f(1/r_k)`, `r_k = J^fr_k / J^fr_{k−1}`, with the slot
`f(x) = −Li₂^q(−x) = Σ_{n ≥ 1} (−1)^{n+1} x^n / (n [n])`. This file gives the tail after `K` colours as
a two-sided cut, with no limit taken. Base ring (§7c): an ordered commutative ring; inverses are
`Ring.inverse` of elements assumed to be units (automatic over an ordered field).

* `alt_sum_bounds`: for an antitone non-negative sequence `a`, every alternating partial sum
  `Σ_{n<N} (−1)^n a_n` lies in `[0, a_0]`.
* `qint`: the symmetric `q`-integer by its division-free recursion `[n+1] = q [n] + q^{−n}`;
  positive and non-decreasing for `q ≥ 1` (`qint_pos`, `qint_mono`).
* `slot_partial_bounds`: for `q ≥ 1`, `0 ≤ x ≤ 1`, and the denominators `n [n]` units, every partial
  sum of the slot series lies in `[0, x]`.
* `tail_cut`: if the slot values `F k` lie in `[0, y_k]` and `y_k ≤ C ρ^k` for `K < k`
  (`0 ≤ ρ < 1`; the growth hypothesis `1/r_k ≤ C ρ^k`), then every finite tail `T` after `K` colours
  satisfies `0 ≤ T` and `(1 − ρ) T ≤ C ρ^{K+1}`.

So the tower after `K` colours is the cut `[S_K, S_K + C ρ^{K+1}/(1 − ρ)]`. The growth hypothesis is
the one input not proved here: it is checked with the fusion engine
(`computations/probes/mtower/m3_fusion/tower_tail.py`), where `1/r_k` falls by a factor rising to
`q^{−14}` per colour for both nucleons.

No `sorry`, no axiom, no field.
-/

set_option autoImplicit false

namespace QOU.MTower.ColourTailCut

open Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Alternating partial sums of an antitone non-negative sequence lie in `[0, a 0]`. -/
theorem alt_sum_bounds (N : ℕ) : ∀ a : ℕ → K, Antitone a → (∀ n, 0 ≤ a n) →
    0 ≤ ∑ n ∈ range N, (-1) ^ n * a n ∧ ∑ n ∈ range N, (-1) ^ n * a n ≤ a 0 := by
  induction N with
  | zero => intro a _ h0; simp [h0 0]
  | succ N ih =>
    intro a ha h0
    obtain ⟨l, u⟩ := ih (fun n => a (n + 1)) (fun i j hij => ha (by omega)) (fun n => h0 _)
    have e : ∑ n ∈ range (N + 1), (-1) ^ n * a n =
        a 0 - ∑ n ∈ range N, (-1) ^ n * a (n + 1) := by
      rw [sum_range_succ']
      simp only [pow_succ, mul_neg, mul_one, neg_mul, sum_neg_distrib, pow_zero, one_mul]
      ring
    have h01 : a 1 ≤ a 0 := ha (by norm_num)
    simp only [zero_add] at u
    rw [e]
    constructor <;> linarith

/-- `0 < x` and `x` a unit give `0 < x⁻¹`. -/
theorem inverse_pos {x : K} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  have e := Ring.mul_inverse_cancel x hu
  by_contra h
  push_neg at h
  have : x * Ring.inverse x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hx.le h
  rw [e] at this; linarith

/-- Inversion is antitone on positive units. -/
theorem inverse_anti {a b : K} (ha : 0 < a) (hab : a ≤ b) (hua : IsUnit a) (hub : IsUnit b) :
    Ring.inverse b ≤ Ring.inverse a := by
  have ea := Ring.mul_inverse_cancel a hua
  have eb := Ring.mul_inverse_cancel b hub
  have e : Ring.inverse a - Ring.inverse b = Ring.inverse a * Ring.inverse b * (b - a) := by
    linear_combination (-(Ring.inverse a)) * eb + Ring.inverse b * ea
  have : 0 ≤ Ring.inverse a * Ring.inverse b * (b - a) :=
    mul_nonneg (mul_nonneg (inverse_pos ha hua).le (inverse_pos (ha.trans_le hab) hub).le)
      (by linarith)
  linarith

/-- The symmetric `q`-integer, division-free: `[0] = 0`, `[n+1] = q [n] + q^{−n}`. -/
def qint (q : Kˣ) : ℕ → K
  | 0 => 0
  | n + 1 => (q : K) * qint q n + (↑q⁻¹ : K) ^ n

theorem qinv_pos {q : Kˣ} (hq : 1 ≤ (q : K)) : 0 < (↑q⁻¹ : K) := by
  have e : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  by_contra h; push_neg at h
  have : (q : K) * ↑q⁻¹ ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) h
  rw [e] at this; linarith

theorem qint_nonneg {q : Kˣ} (hq : 1 ≤ (q : K)) (n : ℕ) : 0 ≤ qint q n := by
  induction n with
  | zero => simp [qint]
  | succ n ih =>
    simp only [qint]
    have := qinv_pos hq
    have : 0 ≤ (↑q⁻¹ : K) ^ n := pow_nonneg this.le n
    nlinarith

theorem qint_pos {q : Kˣ} (hq : 1 ≤ (q : K)) (n : ℕ) : 0 < qint q (n + 1) := by
  simp only [qint]
  have := qint_nonneg hq n
  have : 0 < (↑q⁻¹ : K) ^ n := pow_pos (qinv_pos hq) n
  nlinarith

theorem qint_mono {q : Kˣ} (hq : 1 ≤ (q : K)) (n : ℕ) : qint q n ≤ qint q (n + 1) := by
  simp only [qint]
  have := qint_nonneg hq n
  have : 0 ≤ (↑q⁻¹ : K) ^ n := pow_nonneg (qinv_pos hq).le n
  nlinarith

/-- The slot denominator `(n+1) [n+1]` (0-indexed). -/
def slotDen (q : Kˣ) (n : ℕ) : K := ((n : K) + 1) * qint q (n + 1)

theorem slotDen_pos {q : Kˣ} (hq : 1 ≤ (q : K)) (n : ℕ) : 0 < slotDen q n := by
  unfold slotDen
  have := qint_pos hq n
  have : (0 : K) < (n : K) + 1 := by positivity
  positivity

theorem slotDen_mono {q : Kˣ} (hq : 1 ≤ (q : K)) (n : ℕ) : slotDen q n ≤ slotDen q (n + 1) := by
  unfold slotDen
  have h1 := qint_pos hq n
  have h2 := qint_mono hq (n + 1)
  push_cast
  have : (0 : K) ≤ (n : K) := Nat.cast_nonneg n
  nlinarith

/-- The `n`-th slot term `x^{n+1} / ((n+1) [n+1])` (0-indexed). -/
noncomputable def slotTerm (q : Kˣ) (x : K) (n : ℕ) : K := x ^ (n + 1) * Ring.inverse (slotDen q n)

theorem slotTerm_nonneg {q : Kˣ} {x : K} (hq : 1 ≤ (q : K)) (hx0 : 0 ≤ x)
    (hu : ∀ n, IsUnit (slotDen q n)) (n : ℕ) : 0 ≤ slotTerm q x n :=
  mul_nonneg (pow_nonneg hx0 _) (inverse_pos (slotDen_pos hq n) (hu n)).le

theorem slotTerm_antitone {q : Kˣ} {x : K} (hq : 1 ≤ (q : K)) (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
    (hu : ∀ n, IsUnit (slotDen q n)) : Antitone (slotTerm q x) := by
  apply antitone_nat_of_succ_le
  intro n
  unfold slotTerm
  have i1 := inverse_anti (slotDen_pos hq n) (slotDen_mono hq n) (hu n) (hu (n + 1))
  have i0 := (inverse_pos (slotDen_pos hq (n + 1)) (hu (n + 1))).le
  have xle : x ^ (n + 1 + 1) ≤ x ^ (n + 1) := pow_le_pow_of_le_one hx0 hx1 (by omega)
  calc x ^ (n + 1 + 1) * Ring.inverse (slotDen q (n + 1))
      ≤ x ^ (n + 1) * Ring.inverse (slotDen q (n + 1)) := mul_le_mul_of_nonneg_right xle i0
    _ ≤ x ^ (n + 1) * Ring.inverse (slotDen q n) :=
        mul_le_mul_of_nonneg_left i1 (pow_nonneg hx0 _)

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem slotTerm_zero (q : Kˣ) (x : K) : slotTerm q x 0 = x := by
  have h : slotDen q 0 = 1 := by simp [slotDen, qint]
  simp [slotTerm, h]

/-- **Slot bound.** For `q ≥ 1`, `0 ≤ x ≤ 1`, every partial sum of `f(x) = −Li₂^q(−x)` lies in `[0, x]`. -/
theorem slot_partial_bounds {q : Kˣ} {x : K} (hq : 1 ≤ (q : K)) (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
    (hu : ∀ n, IsUnit (slotDen q n)) (N : ℕ) :
    0 ≤ ∑ n ∈ range N, (-1) ^ n * slotTerm q x n ∧ ∑ n ∈ range N, (-1) ^ n * slotTerm q x n ≤ x := by
  have h := alt_sum_bounds N (slotTerm q x) (slotTerm_antitone hq hx0 hx1 hu)
    (slotTerm_nonneg hq hx0 hu)
  rwa [slotTerm_zero] at h

/-- **Tail cut.** Slot values in `[0, y_k]` with `y_k ≤ C ρ^k` for `K < k`, `0 ≤ ρ < 1`: every finite
tail `T` after `K` colours has `0 ≤ T` and `(1 − ρ) T ≤ C ρ^{K+1}`. -/
theorem tail_cut (F y : ℕ → K) (C ρ : K) (Kc : ℕ) (hρ0 : 0 ≤ ρ) (hρ1 : ρ < 1) (hC : 0 ≤ C)
    (hF : ∀ k, Kc < k → 0 ≤ F k ∧ F k ≤ y k) (hy : ∀ k, Kc < k → y k ≤ C * ρ ^ k) (M : ℕ) :
    0 ≤ ∑ i ∈ range M, F (Kc + 1 + i) ∧
      (1 - ρ) * ∑ i ∈ range M, F (Kc + 1 + i) ≤ C * ρ ^ (Kc + 1) := by
  constructor
  · exact sum_nonneg fun i _ => (hF _ (by omega)).1
  · have hpos : 0 ≤ 1 - ρ := by linarith
    have hle : ∑ i ∈ range M, F (Kc + 1 + i) ≤ C * ρ ^ (Kc + 1) * ∑ i ∈ range M, ρ ^ i := by
      rw [mul_sum]
      exact sum_le_sum fun i _ => by
        rw [mul_assoc, ← pow_add]; exact ((hF _ (by omega)).2).trans (hy _ (by omega))
    have hg : (∑ i ∈ range M, ρ ^ i) * (1 - ρ) ≤ 1 := by
      have := geom_sum_mul_neg ρ M
      have : 0 ≤ ρ ^ M := pow_nonneg hρ0 M
      linarith
    have hc : 0 ≤ C * ρ ^ (Kc + 1) := mul_nonneg hC (pow_nonneg hρ0 _)
    calc (1 - ρ) * ∑ i ∈ range M, F (Kc + 1 + i)
        ≤ (1 - ρ) * (C * ρ ^ (Kc + 1) * ∑ i ∈ range M, ρ ^ i) := mul_le_mul_of_nonneg_left hle hpos
      _ = C * ρ ^ (Kc + 1) * ((∑ i ∈ range M, ρ ^ i) * (1 - ρ)) := by ring
      _ ≤ C * ρ ^ (Kc + 1) * 1 := mul_le_mul_of_nonneg_left hg hc
      _ = C * ρ ^ (Kc + 1) := mul_one _

end QOU.MTower.ColourTailCut
