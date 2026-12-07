import QOU.MassTheory.MTower.LocalityRenewal
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Exact tails of the observation law and the slot

Archimedean step: T1 QOU.MassTheory.MTower.RenewalTail.obs_tail_le

`QOU.MassTheory.MTower.LocalityRenewal` gives the part of a mass-tower sum beyond depth `N` as
the same sum again, rescaled (`observation_renewal`, `slot_renewal`). Over an ordered field this
gives a rational bound on that part, so a truncated sum is a located cut: the partial sum to
depth `N` and a remainder that is a closed form in `N`.

* `geom_weight_sum`: `Σ_{r<j} (1 − ρ) ρʳ = 1 − ρʲ`.
* `obs_tail_le`: for `0 ≤ ρ ≤ 1` and `|c_r| ≤ B`, `|S_{N+j} − S_N| ≤ ρᴺ (1 − ρʲ) B ≤ ρᴺ B`.
* `slot_tail_le`: for `0 ≤ qi < 1` and `|F(y)| ≤ K |y|`,
  `(1 − qi²) |f_{N+j}(x) − f_N(x)| ≤ |h| K |x| qi^{2N+1}`.

Everything is over an ordered commutative ring: no division is needed.

No `sorry`, no axiom, no measured value.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.RenewalTail

open Finset QOU.MassTheory.MTower.LocalityRenewal

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The observation weights sum to `1 − ρʲ`. -/
theorem geom_weight_sum (ρ : R) (j : ℕ) : ∑ r ∈ range j, (1 - ρ) * ρ ^ r = 1 - ρ ^ j := by
  induction j with
  | zero => simp
  | succ j ih => rw [sum_range_succ, ih, pow_succ]; ring

/-- `|S_j(c)| ≤ (1 − ρʲ) B` for `0 ≤ ρ ≤ 1`, `|c_r| ≤ B`. -/
theorem abs_obs_le {ρ : R} (hρ0 : 0 ≤ ρ) (hρ1 : ρ ≤ 1) (c : ℕ → R) {B : R}
    (hB : ∀ r, |c r| ≤ B) (j : ℕ) : |obs ρ c j| ≤ (1 - ρ ^ j) * B := by
  unfold obs
  refine (abs_sum_le_sum_abs _ _).trans ?_
  rw [← geom_weight_sum, sum_mul]
  refine sum_le_sum fun r _ => ?_
  have hw : 0 ≤ (1 - ρ) * ρ ^ r := mul_nonneg (by linarith) (pow_nonneg hρ0 r)
  rw [abs_mul, abs_of_nonneg hw]
  exact mul_le_mul_of_nonneg_left (hB r) hw

/-- **The observation tail, exactly bounded.** -/
theorem obs_tail_le {ρ : R} (hρ0 : 0 ≤ ρ) (hρ1 : ρ ≤ 1) (c : ℕ → R) {B : R}
    (hB : ∀ r, |c r| ≤ B) (N j : ℕ) :
    |obs ρ c (N + j) - obs ρ c N| ≤ ρ ^ N * ((1 - ρ ^ j) * B) := by
  rw [observation_renewal, add_sub_cancel_left, abs_mul, abs_of_nonneg (pow_nonneg hρ0 N)]
  exact mul_le_mul_of_nonneg_left (abs_obs_le hρ0 hρ1 _ (fun r => hB (N + r)) j)
    (pow_nonneg hρ0 N)

/-- The uniform form: `|S_{N+j} − S_N| ≤ ρᴺ B`. -/
theorem obs_tail_le' {ρ : R} (hρ0 : 0 ≤ ρ) (hρ1 : ρ ≤ 1) (c : ℕ → R) {B : R}
    (hB : ∀ r, |c r| ≤ B) (N j : ℕ) : |obs ρ c (N + j) - obs ρ c N| ≤ ρ ^ N * B := by
  have hB0 : 0 ≤ B := (abs_nonneg _).trans (hB 0)
  refine (obs_tail_le hρ0 hρ1 c hB N j).trans (mul_le_mul_of_nonneg_left ?_ (pow_nonneg hρ0 N))
  nlinarith [pow_nonneg hρ0 j]

/-- A geometric partial sum times `1 − r` is at most `1`. -/
theorem geom_sum_mul_le {r : R} (hr0 : 0 ≤ r) (j : ℕ) :
    (∑ m ∈ range j, r ^ m) * (1 - r) ≤ 1 := by
  have h2 : (∑ m ∈ range j, r ^ m) * (1 - r) = 1 - r ^ j := by
    rw [← geom_weight_sum r j, sum_mul]; exact sum_congr rfl fun m _ => mul_comm _ _
  rw [h2]
  linarith [pow_nonneg hr0 j]

/-- **The slot tail, exactly bounded:** `(1 − qi²) |f_{N+j}(x) − f_N(x)| ≤ |h| K |x| qi^{2N+1}`. -/
theorem slot_tail_le (h qi : R) (F : R → R) {K : R} (hF : ∀ y, |F y| ≤ K * |y|) (x : R)
    (hq0 : 0 ≤ qi) (hq1 : qi < 1) (N j : ℕ) :
    (1 - qi ^ 2) * |slot h qi F x (N + j) - slot h qi F x N|
      ≤ |h| * K * |x| * qi ^ (2 * N + 1) := by
  have hK : 0 ≤ K := by
    have := (abs_nonneg _).trans (hF 1)
    simpa using this
  have hq2 : 0 ≤ 1 - qi ^ 2 := by nlinarith
  rw [slot_renewal, add_sub_cancel_left]
  unfold slot
  have hterm : ∀ m ∈ range j, |F (qi ^ (2 * N) * x * qi ^ (2 * m + 1))|
      ≤ K * |x| * qi ^ (2 * N + 1) * (qi ^ 2) ^ m := fun m _ => by
    refine (hF _).trans (le_of_eq ?_)
    rw [abs_mul, abs_mul, abs_of_nonneg (pow_nonneg hq0 _), abs_of_nonneg (pow_nonneg hq0 _)]
    rw [← pow_mul]
    ring_nf
  have hsum : |∑ m ∈ range j, F (qi ^ (2 * N) * x * qi ^ (2 * m + 1))|
      ≤ K * |x| * qi ^ (2 * N + 1) * ∑ m ∈ range j, (qi ^ 2) ^ m := by
    rw [mul_sum]; exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum hterm)
  have hc : 0 ≤ K * |x| * qi ^ (2 * N + 1) :=
    mul_nonneg (mul_nonneg hK (abs_nonneg x)) (pow_nonneg hq0 _)
  have hg := geom_sum_mul_le (r := qi ^ 2) (by positivity) j
  rw [abs_mul]
  calc (1 - qi ^ 2) * (|h| * |∑ m ∈ range j, F (qi ^ (2 * N) * x * qi ^ (2 * m + 1))|)
      ≤ (1 - qi ^ 2) * (|h| * (K * |x| * qi ^ (2 * N + 1) * ∑ m ∈ range j, (qi ^ 2) ^ m)) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hsum (abs_nonneg h)) hq2
    _ = |h| * (K * |x| * qi ^ (2 * N + 1)) * ((∑ m ∈ range j, (qi ^ 2) ^ m) * (1 - qi ^ 2)) := by
        ring
    _ ≤ |h| * (K * |x| * qi ^ (2 * N + 1)) * 1 :=
        mul_le_mul_of_nonneg_left hg (mul_nonneg (abs_nonneg h) hc)
    _ = |h| * K * |x| * qi ^ (2 * N + 1) := by ring

end QOU.MassTheory.MTower.RenewalTail
