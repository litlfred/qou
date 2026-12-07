import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Branching coherence of the two-row Markov weights (`prop:markov-branching-three-term`)

`y_{(n-k,k)} = [n-2k+1]_q / [2]_q^n`, with the symmetric `q`-integer
`[m]_q = (q^m - q^{-m})/(q - q^{-1})` taken at an *integer* index so that the edge case
`n = 2k` (second child `(k,k+1)`, formal weight `[0]_q = 0`) needs no separate treatment.

Proved over any field with `q ≠ 0` and `[2]_q = q + q⁻¹ ≠ 0` (the one hypothesis the
statement names):

* the three-term recursion `[m+2]_q + [m]_q = [2]_q [m+1]_q` for every `m : ℤ`;
* branching coherence `y_{(n+1-k,k)} + y_{(n-k,k+1)} = y_{(n-k,k)}` at every level and shape;
* the clearing identity: the coherence defect times `[2]_q^{n+1}` is exactly the recursion
  defect at `m = n - 2k`, so the two statements are equivalent shape by shape.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/markov-branching-three-term.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.MarkovBranchingThreeTerm

variable {R : Type*} [Field R]

/-- The symmetric `q`-integer at an integer index, `[m]_q = (q^m - q^{-m})/(q - q^{-1})`. -/
noncomputable def qint (q : R) (m : ℤ) : R := (q ^ m - q ^ (-m)) / (q - q⁻¹)

/-- The two-row Markov weight `y_{(n-k,k)} = [n-2k+1]_q / [2]_q^n`. -/
noncomputable def y (q : R) (n : ℕ) (k : ℤ) : R :=
  qint q ((n : ℤ) - 2 * k + 1) / (q + q⁻¹) ^ n

/-- `[m+2]_q + [m]_q = [2]_q [m+1]_q` for every integer `m`. -/
theorem qint_three_term (q : R) (hq : q ≠ 0) (m : ℤ) :
    qint q (m + 2) + qint q m = (q + q⁻¹) * qint q (m + 1) := by
  unfold qint
  rw [← add_div, mul_div_assoc']
  congr 1
  have e1 : q ^ (m + 2) = q ^ m * q ^ 2 := by rw [zpow_add₀ hq]; norm_cast
  have e2 : q ^ (-(m + 2)) = q ^ (-m) * (q⁻¹) ^ 2 := by
    rw [neg_add, zpow_add₀ hq, zpow_neg q 2]; norm_cast; rw [inv_pow]
  have e3 : q ^ (m + 1) = q ^ m * q := by rw [zpow_add₀ hq, zpow_one]
  have e4 : q ^ (-(m + 1)) = q ^ (-m) * q⁻¹ := by
    rw [neg_add, zpow_add₀ hq, zpow_neg_one]
  have hqr : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  rw [e1, e2, e3, e4]
  linear_combination (-(q ^ m - q ^ (-m))) * hqr

/-- **`prop:markov-branching-three-term`.** For `q ≠ 0` with `[2]_q ≠ 0`:
(i) the three-term recursion holds at every integer `m`;
(ii) `y_{(n+1-k,k)} + y_{(n-k,k+1)} = y_{(n-k,k)}` for every `n` and `k`;
(iii) multiplying the coherence defect by `[2]_q^{n+1}` gives exactly the recursion defect at
`m = n - 2k`, so coherence at `(n,k)` is equivalent to the recursion at `m = n - 2k`. -/
theorem markov_branching_three_term (q : R) (hq : q ≠ 0) (hs : q + q⁻¹ ≠ 0) :
    (∀ m : ℤ, qint q (m + 2) + qint q m = (q + q⁻¹) * qint q (m + 1)) ∧
    (∀ (n : ℕ) (k : ℤ), y q (n + 1) k + y q (n + 1) (k + 1) = y q n k) ∧
    (∀ (n : ℕ) (k : ℤ),
      (y q (n + 1) k + y q (n + 1) (k + 1) - y q n k) * (q + q⁻¹) ^ (n + 1) =
        qint q ((n : ℤ) - 2 * k + 2) + qint q ((n : ℤ) - 2 * k)
          - (q + q⁻¹) * qint q ((n : ℤ) - 2 * k + 1)) ∧
    (∀ (n : ℕ) (k : ℤ),
      (y q (n + 1) k + y q (n + 1) (k + 1) = y q n k ↔
        qint q ((n : ℤ) - 2 * k + 2) + qint q ((n : ℤ) - 2 * k)
          = (q + q⁻¹) * qint q ((n : ℤ) - 2 * k + 1))) := by
  have clear : ∀ (n : ℕ) (k : ℤ),
      (y q (n + 1) k + y q (n + 1) (k + 1) - y q n k) * (q + q⁻¹) ^ (n + 1) =
        qint q ((n : ℤ) - 2 * k + 2) + qint q ((n : ℤ) - 2 * k)
          - (q + q⁻¹) * qint q ((n : ℤ) - 2 * k + 1) := by
    intro n k
    have hp : (q + q⁻¹) ^ n ≠ 0 := pow_ne_zero n hs
    have i1 : ((n + 1 : ℕ) : ℤ) - 2 * k + 1 = (n : ℤ) - 2 * k + 2 := by push_cast; ring
    have i2 : ((n + 1 : ℕ) : ℤ) - 2 * (k + 1) + 1 = (n : ℤ) - 2 * k := by push_cast; ring
    unfold y
    rw [i1, i2, pow_succ]
    generalize q + q⁻¹ = D at hs hp ⊢
    field_simp
  refine ⟨qint_three_term q hq, ?_, clear, ?_⟩
  · intro n k
    have h := clear n k
    have h3 := qint_three_term q hq ((n : ℤ) - 2 * k)
    rw [show (n : ℤ) - 2 * k + 1 = ((n : ℤ) - 2 * k) + 1 from rfl, h3, sub_self] at h
    have hp : (q + q⁻¹) ^ (n + 1) ≠ 0 := pow_ne_zero _ hs
    exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right hp)
  · intro n k
    have h := clear n k
    have hp : (q + q⁻¹) ^ (n + 1) ≠ 0 := pow_ne_zero _ hs
    constructor
    · intro hc
      rw [hc, sub_self, zero_mul] at h
      exact (sub_eq_zero.mp h.symm)
    · intro hr
      rw [hr, sub_self] at h
      exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right hp)

end QOU.MassTheory.Backing.MarkovBranchingThreeTerm
