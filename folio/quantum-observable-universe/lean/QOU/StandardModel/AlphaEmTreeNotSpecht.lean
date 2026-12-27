import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.GroupWithZero.Commute
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import MathlibExt.QStep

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

open QStep (qIntSym)

open Finset

section Generic

variable {R : Type*} [CommRing R] (q : R)

/-! Over a commutative ring, `q⁻¹` is `Ring.inverse q` and `a / b` is `a * Ring.inverse b`; over
a field these are the usual inverse and quotient. -/

/-- `[10]_q = [2]_q · (q⁸ + q⁴ + 1 + q⁻⁴ + q⁻⁸)`. -/
theorem qint_ten_eq (hq : IsUnit q) :
    qIntSym q (Ring.inverse q) 10 = qIntSym q (Ring.inverse q) 2 * (q ^ 8 + q ^ 4 + 1 + Ring.inverse q ^ 4 + Ring.inverse q ^ 8) := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  simp only [qIntSym, sum_range_succ, sum_range_zero]
  linear_combination ((Ring.inverse q)^6*q + (Ring.inverse q)^5*q^2 + (Ring.inverse q)^5 + (Ring.inverse q)^4*q^3 + (Ring.inverse q)^4*q + (Ring.inverse q)^3*q^4 + (Ring.inverse q)^3*q^2 + (Ring.inverse q)^2*q^5 + (Ring.inverse q)^2*q^3 + (Ring.inverse q)^2*q + (Ring.inverse q)*q^6 + (Ring.inverse q)*q^4 + (Ring.inverse q)*q^2 + (Ring.inverse q) + q^5 + q) * h1

/-- The balanced Gaussian binomial `[10 choose 2]_q`, written as `[9]_q · (q⁸ + q⁴ + 1 + q⁻⁴ + q⁻⁸)`
(equal to `[10][9]/[2]` by `qint_ten_eq`). -/
noncomputable def qbinomTenTwo : R :=
  qIntSym q (Ring.inverse q) 9 * (q ^ 8 + q ^ 4 + 1 + Ring.inverse q ^ 4 + Ring.inverse q ^ 8)

/-- `[2]_q · [10 choose 2]_q = [9]_q [10]_q`. -/
theorem two_mul_qbinom_ten_two (hq : IsUnit q) :
    qIntSym q (Ring.inverse q) 2 * qbinomTenTwo q = qIntSym q (Ring.inverse q) 9 * qIntSym q (Ring.inverse q) 10 := by
  rw [qbinomTenTwo, qint_ten_eq q hq]
  ring

/-- `[8]_q = [4]_q · (q⁴ + q⁻⁴)`. -/
theorem qint_eight_eq (hq : IsUnit q) :
    qIntSym q (Ring.inverse q) 8 = qIntSym q (Ring.inverse q) 4 * (q ^ 4 + Ring.inverse q ^ 4) := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  simp only [qIntSym, sum_range_succ, sum_range_zero]
  ring

theorem qint_one : qIntSym q (Ring.inverse q) 1 = 1 := by
  simp [qIntSym]

/-- Quantum factorial `[n]_q! = [1]_q ⋯ [n]_q`. -/
noncomputable def qfact (n : ℕ) : R := ∏ k ∈ range n, qIntSym q (Ring.inverse q) (k + 1)

/-- Quantum hook-length formula for `λ = (6,4)`, division-free: the hooks are `7,6,5,4,2,1`
(first row) and `4,3,2,1` (second row). -/
theorem qfact_ten_hook_six_four :
    qfact q 10 * (qIntSym q (Ring.inverse q) 4 * qIntSym q (Ring.inverse q) 2) =
      (qIntSym q (Ring.inverse q) 10 * qIntSym q (Ring.inverse q) 9 * qIntSym q (Ring.inverse q) 8) *
        (qIntSym q (Ring.inverse q) 7 * qIntSym q (Ring.inverse q) 6 * qIntSym q (Ring.inverse q) 5 * qIntSym q (Ring.inverse q) 4 * qIntSym q (Ring.inverse q) 2 * qIntSym q (Ring.inverse q) 1 *
          (qIntSym q (Ring.inverse q) 4 * qIntSym q (Ring.inverse q) 3 * qIntSym q (Ring.inverse q) 2 * qIntSym q (Ring.inverse q) 1)) := by
  simp only [qfact, prod_range_succ, prod_range_zero, zero_add, qint_one]
  ring

end Generic

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-! In an ordered commutative ring a positive `q` need not be a unit; the statements below ask
for it (over an ordered field, `0 < q` gives it). -/

theorem inverse_pos {q : R} (hq : 0 < q) (hu : IsUnit q) : 0 < Ring.inverse q :=
  pos_of_mul_pos_right ((Ring.mul_inverse_cancel q hu).symm ▸ one_pos) hq.le

theorem qint_pos {q : R} (hq : 0 < q) (hu : IsUnit q) {k : ℕ} (hk : 0 < k) : 0 < qIntSym q (Ring.inverse q) k := by
  unfold qIntSym
  apply sum_pos
  · intro j _
    have : 0 < Ring.inverse q := inverse_pos hq hu
    positivity
  · exact ⟨0, mem_range.mpr hk⟩

/-- For `q > 1`, `q⁴ + q⁻⁴ > q + q⁻¹`, since `q⁴(q⁴ + q⁻⁴ − q − q⁻¹) = (q⁵ − 1)(q³ − 1)`. -/
theorem four_gt_one {q : R} (hq : 1 < q) (hu : IsUnit q) :
    q + Ring.inverse q < q ^ 4 + Ring.inverse q ^ 4 := by
  have h1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hu
  have h5 : 0 < q ^ 5 - 1 := by
    have : 1 < q ^ 5 := one_lt_pow₀ hq (by norm_num)
    linarith
  have h3 : 0 < q ^ 3 - 1 := by
    have : 1 < q ^ 3 := one_lt_pow₀ hq (by norm_num)
    linarith
  have key : q ^ 4 * ((q ^ 4 + Ring.inverse q ^ 4) - (q + Ring.inverse q)) =
      (q ^ 5 - 1) * (q ^ 3 - 1) := by
    linear_combination ((Ring.inverse q)^3*q^3 + (Ring.inverse q)^2*q^2 + (Ring.inverse q)*q - q^3 + 1) * h1
  have hprod : 0 < q ^ 4 * ((q ^ 4 + Ring.inverse q ^ 4) - (q + Ring.inverse q)) := by
    rw [key]; exact mul_pos h5 h3
  have hq4 : 0 < q ^ 4 := by have : (0 : R) < q := by linarith
                             positivity
  have := (pos_iff_pos_of_mul_pos hprod).mp hq4
  linarith

/-- **P1.** For `q > 1`, `d_q(6,4) = [10][9][8]/([4][2])` is not `[9]_q [10]_q`. Here `q` and
`[4]_q [2]_q` are units (automatic over an ordered field). -/
theorem dq_six_four_ne_tree {q : R} (hq : 1 < q) (hu : IsUnit q)
    (hd : IsUnit (qIntSym q (Ring.inverse q) 4 * qIntSym q (Ring.inverse q) 2)) :
    qIntSym q (Ring.inverse q) 10 * qIntSym q (Ring.inverse q) 9 * qIntSym q (Ring.inverse q) 8 * Ring.inverse (qIntSym q (Ring.inverse q) 4 * qIntSym q (Ring.inverse q) 2) ≠
      qIntSym q (Ring.inverse q) 9 * qIntSym q (Ring.inverse q) 10 := by
  have h0 : 0 < q := by linarith
  have hD : qIntSym q (Ring.inverse q) 4 * qIntSym q (Ring.inverse q) 2 * Ring.inverse (qIntSym q (Ring.inverse q) 4 * qIntSym q (Ring.inverse q) 2) = 1 :=
    Ring.mul_inverse_cancel _ hd
  have p2 := qint_pos h0 hu (k := 2) (by norm_num)
  have p4 := qint_pos h0 hu (k := 4) (by norm_num)
  have p9 := qint_pos h0 hu (k := 9) (by norm_num)
  have p10 := qint_pos h0 hu (k := 10) (by norm_num)
  have h2 : qIntSym q (Ring.inverse q) 2 = q + Ring.inverse q := by
    simp only [qIntSym, sum_range_succ, sum_range_zero]; ring
  intro h
  have h' : qIntSym q (Ring.inverse q) 10 * qIntSym q (Ring.inverse q) 9 * qIntSym q (Ring.inverse q) 8 = qIntSym q (Ring.inverse q) 9 * qIntSym q (Ring.inverse q) 10 * (qIntSym q (Ring.inverse q) 4 * qIntSym q (Ring.inverse q) 2) := by
    linear_combination (qIntSym q (Ring.inverse q) 4 * qIntSym q (Ring.inverse q) 2) * h - qIntSym q (Ring.inverse q) 10 * qIntSym q (Ring.inverse q) 9 * qIntSym q (Ring.inverse q) 8 * hD
  rw [qint_eight_eq q hu] at h'
  have hne := four_gt_one hq hu
  have : qIntSym q (Ring.inverse q) 9 * qIntSym q (Ring.inverse q) 10 * qIntSym q (Ring.inverse q) 4 * ((q ^ 4 + Ring.inverse q ^ 4) - qIntSym q (Ring.inverse q) 2) = 0 := by
    linear_combination h'
  rw [h2] at this
  have hpos : 0 < qIntSym q (Ring.inverse q) 9 * qIntSym q (Ring.inverse q) 10 * qIntSym q (Ring.inverse q) 4 *
      ((q ^ 4 + Ring.inverse q ^ 4) - (q + Ring.inverse q)) := by
    have : 0 < (q ^ 4 + Ring.inverse q ^ 4) - (q + Ring.inverse q) := by linarith
    positivity
  exact absurd this (ne_of_gt hpos)

end Ordered

end QOU.StandardModel.AlphaEmTreeNotSpecht
