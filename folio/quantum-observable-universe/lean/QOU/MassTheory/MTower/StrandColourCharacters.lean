import QOU.MassTheory.MTower.StrandBindingCostDegreeThree
import Mathlib.Data.Finsupp.BigOperators

/-!
# Colours with one number for each bound state, and the ring of the cost

**Human statement.** A strand `Y` of degree `k` has the bound states `Λ¹Y, …, Λ^{k−1}Y`. A simple
object is labelled by how often each occurs at its top: `k − 1` whole numbers. Degree two has one
number, degree three has two.

* `cartan_weight_unique`: a weight per unit of dimension that is multiplicative in the label and
  gives every bound state weight one is `1 / Π (dim Λⁱ)^{lᵢ}`.
* `plucker_dim`: at degree three, `D(a+1, b+1) = S(a+1) S(b+1) − S(a) S(b)`. The subtracted term is
  the unit inside `Y ⊗ Λ²Y`.
* `plucker_cost`: so the cost over both labels is the cost of independent labels minus a term in
  which both labels are shifted by one.

**The ring.** Let `b` be a ring involution with `b q = q⁻¹`.

* `chart_cleared`: with `m` a common multiple of the multiplicities, numerator and denominator of
  the chart have no division.
* `chart_bar`, `chart_bar_fixed`: the chart of the mirror word is `b x`. If the mirror word has the
  same channel traces, then `b x = x`.
* `bar_qIntSym`, `slot_coeff`: quantum integers are fixed by `b`, and the `n`-th coefficient of
  `x f'(x)` is `± 1/[n]`, so it is fixed too.

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandBindingCost

open Finset QStep

variable {R : Type*} [CommRing R] {q qi : R}

/-- **The weight is fixed** by being multiplicative in the label and giving every bound state
weight one. Here `φ l` is the weight divided by the dimension. -/
theorem cartan_weight_unique {ι : Type*} (φ : (ι →₀ ℕ) → R) (d : ι → R) (h0 : φ 0 = 1)
    (hadd : ∀ l m, φ (l + m) = φ l * φ m) (hd : ∀ i, φ (Finsupp.single i 1) * d i = 1)
    (l : ι →₀ ℕ) : φ l * l.prod (fun i n => d i ^ n) = 1 := by
  induction l using Finsupp.induction_linear with
  | zero => simp [h0]
  | add l m hl hm =>
    rw [hadd, Finsupp.prod_add_index' (by simp) (fun i a b => pow_add _ _ _)]
    linear_combination φ m * m.prod (fun i n => d i ^ n) * hl + hm
  | single i n =>
    have e : (Finsupp.single i n).prod (fun i n => d i ^ n) = d i ^ n :=
      Finsupp.prod_single_index (pow_zero _)
    rw [e]
    clear e
    induction n with
    | zero => simp [h0]
    | succ n ih =>
      rw [Finsupp.single_add, hadd, pow_succ]
      linear_combination φ (Finsupp.single i 1) * d i * ih + hd i

/-! ### Degree three -/

theorem qIntSym_shift_product (hqq : q * qi = 1) (hh : IsUnit (q - qi)) (a b : ℕ) :
    qIntSym q qi (a + 3) * qIntSym q qi (b + 3) - qIntSym q qi (a + 1) * qIntSym q qi (b + 1) =
      qIntSym q qi 2 * qIntSym q qi (a + b + 4) := by
  refine (hh.pow 2).mul_left_cancel ?_
  have e : ∀ n, (q - qi) * qIntSym q qi n = q ^ n - qi ^ n := fun n => sub_mul_qIntSym n
  have ha : q ^ a * qi ^ a = 1 := by rw [← mul_pow, hqq, one_pow]
  have hb : q ^ b * qi ^ b = 1 := by rw [← mul_pow, hqq, one_pow]
  have l1 : (q - qi) ^ 2 * (qIntSym q qi (a + 3) * qIntSym q qi (b + 3) -
      qIntSym q qi (a + 1) * qIntSym q qi (b + 1)) =
      (q ^ (a + 3) - qi ^ (a + 3)) * (q ^ (b + 3) - qi ^ (b + 3)) -
        (q ^ (a + 1) - qi ^ (a + 1)) * (q ^ (b + 1) - qi ^ (b + 1)) := by
    rw [← e, ← e, ← e, ← e]; ring
  have l2 : (q - qi) ^ 2 * (qIntSym q qi 2 * qIntSym q qi (a + b + 4)) =
      (q ^ 2 - qi ^ 2) * (q ^ (a + b + 4) - qi ^ (a + b + 4)) := by
    rw [← e, ← e]; ring
  have h3 : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hqq, one_pow]
  have h2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hqq, one_pow]
  rw [l1, l2]
  simp only [pow_add, pow_one]
  linear_combination (-(q ^ a * qi ^ b + qi ^ a * q ^ b)) * h3 +
    (q ^ a * qi ^ b + qi ^ a * q ^ b) * hqq +
    (q ^ a * q ^ b * q ^ 2 + qi ^ a * qi ^ b * qi ^ 2) * h2

/-- **The Plücker relation in the dimensions.** -/
theorem plucker_dim (hqq : q * qi = 1) (hh : IsUnit (q - qi)) (h2 : IsUnit (qIntSym q qi 2))
    (hu : ∀ j, IsUnit (qIntSym q qi (j + 1))) {S : ℕ → R} (hS : IsOneRow q qi 3 S)
    {D : ℕ → ℕ → R} (hD : IsTwoRow q qi D) (a b : ℕ) :
    D (a + 1) (b + 1) = S (a + 1) * S (b + 1) - S a * S b := by
  refine (h2.pow 2).mul_left_cancel ?_
  have d : qIntSym q qi 2 * D (a + 1) (b + 1) =
      qIntSym q qi (a + 2) * qIntSym q qi (b + 2) * qIntSym q qi (a + b + 4) := by
    rw [hD, show a + 1 + (b + 1) + 2 = a + b + 4 by omega]
  have a0 := oneRow_degree_three hu hS a
  have a1 : qIntSym q qi 2 * S (a + 1) = qIntSym q qi (a + 2) * qIntSym q qi (a + 3) :=
    oneRow_degree_three hu hS (a + 1)
  have b0 := oneRow_degree_three hu hS b
  have b1 : qIntSym q qi 2 * S (b + 1) = qIntSym q qi (b + 2) * qIntSym q qi (b + 3) :=
    oneRow_degree_three hu hS (b + 1)
  have p := qIntSym_shift_product hqq hh a b
  linear_combination qIntSym q qi 2 * d
    - qIntSym q qi (a + 2) * qIntSym q qi (b + 2) * p
    - qIntSym q qi 2 * S (b + 1) * a1 - qIntSym q qi (a + 2) * qIntSym q qi (a + 3) * b1
    + qIntSym q qi 2 * S b * a0 + qIntSym q qi (a + 1) * qIntSym q qi (a + 2) * b0

/-- **The Plücker relation in the cost.** With `D(a, 0) = S a`, `D(0, b) = S b` and the relation
above, the sum over both labels is the sum over independent labels minus a shifted one. Here `z` is
the weight of one bound state per unit of dimension and `c` is the slot cost of a colour. -/
theorem plucker_cost (S : ℕ → R) (D c : ℕ → ℕ → R) (z : R) (ha : ∀ a, D a 0 = S a * S 0)
    (hb : ∀ b, D 0 b = S 0 * S b)
    (hab : ∀ a b, D (a + 1) (b + 1) = S (a + 1) * S (b + 1) - S a * S b) (A B : ℕ) :
    ∑ a ∈ range (A + 1), ∑ b ∈ range (B + 1), D a b * z ^ (a + b) * c a b =
      ∑ a ∈ range (A + 1), ∑ b ∈ range (B + 1), S a * S b * z ^ (a + b) * c a b -
        z ^ 2 * ∑ a ∈ range A, ∑ b ∈ range B, S a * S b * z ^ (a + b) * c (a + 1) (b + 1) := by
  have h0 : ∑ b ∈ range (B + 1), D 0 b * z ^ (0 + b) * c 0 b =
      ∑ b ∈ range (B + 1), S 0 * S b * z ^ (0 + b) * c 0 b :=
    sum_congr rfl fun b _ => by rw [hb]
  have h1 : ∀ a, ∑ b ∈ range (B + 1), D (a + 1) b * z ^ (a + 1 + b) * c (a + 1) b =
      ∑ b ∈ range (B + 1), S (a + 1) * S b * z ^ (a + 1 + b) * c (a + 1) b -
        z ^ 2 * ∑ b ∈ range B, S a * S b * z ^ (a + b) * c (a + 1) (b + 1) := fun a => by
    rw [sum_range_succ', sum_range_succ', ha, mul_sum, add_sub_right_comm, ← sum_sub_distrib]
    congr 1
    refine sum_congr rfl fun b _ => ?_
    rw [hab, show a + 1 + (b + 1) = a + b + 2 by omega, pow_add]
    ring
  rw [sum_range_succ', sum_range_succ' (fun a => ∑ b ∈ range (B + 1), S a * S b * _ * _), h0,
    sum_congr rfl fun a _ => h1 a, sum_sub_distrib, mul_sum]
  ring

/-! ### The ring of the chart -/

section Bar

variable {ι : Type*} {s : Finset ι} {D dinv t : ι → R} {N x : R}

/-- With `m` a common multiple of the multiplicities, `m / d i = l i`, no division is left. -/
theorem chart_cleared {m : R} {l : ι → R} (hl : ∀ i ∈ s, m * dinv i = l i)
    (hx : IsChart s D dinv t N x) :
    x * (N * ∑ i ∈ s, D i * t i ^ 2 * l i) = m * (∑ i ∈ s, D i * t i) ^ 2 := by
  have e : ∑ i ∈ s, D i * t i ^ 2 * l i = m * ∑ i ∈ s, D i * t i ^ 2 * dinv i := by
    rw [mul_sum]
    exact sum_congr rfl fun i hi => by rw [← hl i hi]; ring
  unfold IsChart at hx
  rw [e]
  linear_combination m * hx

variable (b : R ≃+* R)

/-- The chart of the mirror word. The dimensions and multiplicities are fixed by `b`. -/
theorem chart_bar (hD : ∀ i ∈ s, b (D i) = D i) (hd : ∀ i ∈ s, b (dinv i) = dinv i) (hN : b N = N)
    (hx : IsChart s D dinv t N x) : IsChart s D dinv (fun i => b (t i)) N (b x) := by
  have h1 : b (∑ i ∈ s, D i * t i) = ∑ i ∈ s, D i * b (t i) := by
    rw [map_sum]; exact sum_congr rfl fun i hi => by rw [map_mul, hD i hi]
  have h2 : b (∑ i ∈ s, D i * t i ^ 2 * dinv i) = ∑ i ∈ s, D i * b (t i) ^ 2 * dinv i := by
    rw [map_sum]
    exact sum_congr rfl fun i hi => by rw [map_mul, map_mul, map_pow, hD i hi, hd i hi]
  unfold IsChart at *
  rw [← h1, ← h2, ← map_pow, ← hx, map_mul, map_mul, hN]

/-- If the word and its mirror have the same channel traces, the chart is fixed by `b`. -/
theorem chart_bar_fixed (hD : ∀ i ∈ s, b (D i) = D i) (hd : ∀ i ∈ s, b (dinv i) = dinv i)
    (hN : b N = N) (ht : ∀ i ∈ s, b (t i) = t i)
    (hu : IsUnit (N * ∑ i ∈ s, D i * t i ^ 2 * dinv i)) (hx : IsChart s D dinv t N x) :
    b x = x := by
  have h := chart_bar b hD hd hN hx
  have h1 : ∑ i ∈ s, D i * b (t i) = ∑ i ∈ s, D i * t i :=
    sum_congr rfl fun i hi => by rw [ht i hi]
  have h2 : ∑ i ∈ s, D i * b (t i) ^ 2 * dinv i = ∑ i ∈ s, D i * t i ^ 2 * dinv i :=
    sum_congr rfl fun i hi => by rw [ht i hi]
  unfold IsChart at h hx
  rw [h1, h2, ← hx] at h
  exact hu.mul_right_cancel h

theorem bar_qIntSym (h1 : b q = qi) (h2 : b qi = q) (n : ℕ) :
    b (qIntSym q qi n) = qIntSym q qi n := by
  simp only [qIntSym, map_sum, map_mul, map_pow, h1, h2]
  rw [← sum_range_reflect]
  refine sum_congr rfl fun i hi => ?_
  rw [mem_range] at hi
  rw [show n - 1 - (n - 1 - i) = i by omega, mul_comm]

end Bar

/-- `h` times the `n`-th power sum of the levels is `1/[n]`. -/
theorem slot_coeff {n : ℕ} {P : R} (hP : IsHeckePowerSum q qi n P) :
    (q - qi) * P * qIntSym q qi n = 1 := by
  unfold IsHeckePowerSum at hP
  rw [← hP, ← sub_mul_qIntSym]
  ring

end QOU.MTower.StrandBindingCost
