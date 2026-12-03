import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# The α_EM tree term `[9]_q [10]_q` is not the q-dimension of the Specht module `(6,4)`

Proposal P1 of `docs/audits/2026-12-02-adversarial-gaps-doc-review.md` (issue #10854).

Balanced quantum integers `[k]_q = q^{k-1} + q^{k-3} + ⋯ + q^{-(k-1)}`, written without division
as a sum of `q^(k-1-j) · (q⁻¹)^j`.

What is proved here:

* `qint_ten_eq` : `[10]_q = [2]_q · (q⁸ + q⁴ + 1 + q⁻⁴ + q⁻⁸)`, so the balanced Gaussian
  binomial `[10 choose 2]_q = [10][9]/[2]` equals `[9]_q · (q⁸ + q⁴ + 1 + q⁻⁴ + q⁻⁸)` and
  `[2]_q · [10 choose 2]_q = [9]_q [10]_q` (`two_mul_qbinom_ten_two`). This identity is trivial;
  it is recorded because it gives the reading `dim_q V_{1/2} · dim_q Λ²_q(V₁₀)`, which is an
  interpretation, not a derivation of the tree term.
* `qfact_ten_hook_six_four` : the quantum hook-length formula for `λ = (6,4) ⊢ 10` (hook lengths
  `7,6,5,4,2,1` and `4,3,2,1`) in division-free form: `[10]_q! · [4]_q[2]_q = [10][9][8] · ∏ [h]_q`.
  Hence `d_q(6,4) = [10][9][8] / ([4][2])`.
* `qint_eight_eq` : `[8]_q = [4]_q · (q⁴ + q⁻⁴)`.
* `dq_six_four_ne_tree` : for `1 < q` in an ordered field, `[10][9][8] / ([4][2]) ≠ [9][10]`.

Scope (stated, not proved here). `(6,4)` and its conjugate `(2⁴,1²)` are the only partitions of
`9` or `10` with classical dimension `f^λ = 90 = [9]_1[10]_1`; the conjugate has the same hook
multiset, hence the same `d_q`. That enumeration is checked exactly in
`computations/probes/adversarial_gaps_review/adversarial_gaps_review_checks.py` (check G7b), not in
Lean. With it, no Specht module of `H₉(q)` or `H₁₀(q)` has q-dimension `[9]_q[10]_q`.
-/

namespace QOU.StandardModel.AlphaEmTreeNotSpecht

open Finset

/-- Balanced quantum integer `[k]_q = Σ_{j<k} q^(k-1-j) (q⁻¹)^j`. -/
def qint {R : Type*} [Field R] (q : R) (k : ℕ) : R :=
  ∑ j ∈ range k, q ^ (k - 1 - j) * q⁻¹ ^ j

section Generic

variable {R : Type*} [Field R] (q : R)

/-- `[10]_q = [2]_q · (q⁸ + q⁴ + 1 + q⁻⁴ + q⁻⁸)`. -/
theorem qint_ten_eq (hq : q ≠ 0) :
    qint q 10 = qint q 2 * (q ^ 8 + q ^ 4 + 1 + q⁻¹ ^ 4 + q⁻¹ ^ 8) := by
  simp only [qint, sum_range_succ, sum_range_zero]
  field_simp
  ring

/-- The balanced Gaussian binomial `[10 choose 2]_q`, written as `[9]_q · (q⁸ + q⁴ + 1 + q⁻⁴ + q⁻⁸)`
(equal to `[10][9]/[2]` by `qint_ten_eq`). -/
def qbinomTenTwo : R := qint q 9 * (q ^ 8 + q ^ 4 + 1 + q⁻¹ ^ 4 + q⁻¹ ^ 8)

/-- `[2]_q · [10 choose 2]_q = [9]_q [10]_q`. -/
theorem two_mul_qbinom_ten_two (hq : q ≠ 0) :
    qint q 2 * qbinomTenTwo q = qint q 9 * qint q 10 := by
  rw [qbinomTenTwo, qint_ten_eq q hq]
  ring

/-- `[8]_q = [4]_q · (q⁴ + q⁻⁴)`. -/
theorem qint_eight_eq (hq : q ≠ 0) :
    qint q 8 = qint q 4 * (q ^ 4 + q⁻¹ ^ 4) := by
  simp only [qint, sum_range_succ, sum_range_zero]
  field_simp
  ring

theorem qint_one : qint q 1 = 1 := by
  simp [qint]

/-- Quantum factorial `[n]_q! = [1]_q ⋯ [n]_q`. -/
def qfact (n : ℕ) : R := ∏ k ∈ range n, qint q (k + 1)

/-- Quantum hook-length formula for `λ = (6,4)`, division-free: the hooks are `7,6,5,4,2,1`
(first row) and `4,3,2,1` (second row). -/
theorem qfact_ten_hook_six_four :
    qfact q 10 * (qint q 4 * qint q 2) =
      (qint q 10 * qint q 9 * qint q 8) *
        (qint q 7 * qint q 6 * qint q 5 * qint q 4 * qint q 2 * qint q 1 *
          (qint q 4 * qint q 3 * qint q 2 * qint q 1)) := by
  simp only [qfact, prod_range_succ, prod_range_zero, zero_add, qint_one]
  ring

end Generic

section Ordered

variable {R : Type*} [Field R] [LinearOrder R] [IsStrictOrderedRing R]

theorem qint_pos {q : R} (hq : 0 < q) {k : ℕ} (hk : 0 < k) : 0 < qint q k := by
  unfold qint
  apply sum_pos
  · intro j _
    have : 0 < q⁻¹ := inv_pos.mpr hq
    positivity
  · exact ⟨0, mem_range.mpr hk⟩

/-- For `q > 1`, `q⁴ + q⁻⁴ > q + q⁻¹`, since `q⁴(q⁴ + q⁻⁴ − q − q⁻¹) = (q⁵ − 1)(q³ − 1)`. -/
theorem four_gt_one {q : R} (hq : 1 < q) : q + q⁻¹ < q ^ 4 + q⁻¹ ^ 4 := by
  have h0 : 0 < q := by linarith
  have hq0 : q ≠ 0 := ne_of_gt h0
  have h5 : 0 < q ^ 5 - 1 := by
    have : 1 < q ^ 5 := one_lt_pow₀ hq (by norm_num)
    linarith
  have h3 : 0 < q ^ 3 - 1 := by
    have : 1 < q ^ 3 := one_lt_pow₀ hq (by norm_num)
    linarith
  have key : q ^ 4 * ((q ^ 4 + q⁻¹ ^ 4) - (q + q⁻¹)) = (q ^ 5 - 1) * (q ^ 3 - 1) := by
    field_simp
    ring
  have hprod : 0 < q ^ 4 * ((q ^ 4 + q⁻¹ ^ 4) - (q + q⁻¹)) := by
    rw [key]; exact mul_pos h5 h3
  have hq4 : 0 < q ^ 4 := by positivity
  have := (pos_iff_pos_of_mul_pos hprod).mp hq4
  linarith

/-- **P1.** For `q > 1`, `d_q(6,4) = [10][9][8]/([4][2])` is not `[9]_q [10]_q`. -/
theorem dq_six_four_ne_tree {q : R} (hq : 1 < q) :
    qint q 10 * qint q 9 * qint q 8 / (qint q 4 * qint q 2) ≠ qint q 9 * qint q 10 := by
  have h0 : 0 < q := by linarith
  have hq0 : q ≠ 0 := ne_of_gt h0
  have p2 := qint_pos h0 (k := 2) (by norm_num)
  have p4 := qint_pos h0 (k := 4) (by norm_num)
  have p9 := qint_pos h0 (k := 9) (by norm_num)
  have p10 := qint_pos h0 (k := 10) (by norm_num)
  have h2 : qint q 2 = q + q⁻¹ := by
    simp only [qint, sum_range_succ, sum_range_zero]; ring
  intro h
  rw [div_eq_iff (by positivity), qint_eight_eq q hq0] at h
  have hne := four_gt_one hq
  have : qint q 9 * qint q 10 * qint q 4 * ((q ^ 4 + q⁻¹ ^ 4) - qint q 2) = 0 := by
    linear_combination h
  rw [h2] at this
  have hpos : 0 < qint q 9 * qint q 10 * qint q 4 * ((q ^ 4 + q⁻¹ ^ 4) - (q + q⁻¹)) := by
    have : 0 < (q ^ 4 + q⁻¹ ^ 4) - (q + q⁻¹) := by linarith
    positivity
  exact absurd this (ne_of_gt hpos)

end Ordered

end QOU.StandardModel.AlphaEmTreeNotSpecht
