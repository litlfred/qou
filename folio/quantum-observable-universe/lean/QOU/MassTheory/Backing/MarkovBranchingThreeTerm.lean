import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Group.Units.Hom
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Branching coherence of the two-row Markov weights (`prop:markov-branching-three-term`)

`y_{(n-k,k)} = [n-2k+1]_q / [2]_q^n`, with the symmetric `q`-integer
`[m]_q = (q^m - q^{-m})/(q - q^{-1})` taken at an *integer* index so that the edge case
`n = 2k` (second child `(k,k+1)`, formal weight `[0]_q = 0`) needs no separate treatment.

Proved over any commutative ring `R`, with `q : Rˣ` a unit (so `q^m` makes sense for every
`m : ℤ`) and `[2]_q = q + q⁻¹` a unit (the one hypothesis the statement names). Quotients
are written with `Ring.inverse`: `[m]_q = (q^m - q^{-m}) · (q - q⁻¹)⁻¹`, and
`y = [n-2k+1]_q · ([2]_q⁻¹)^n`.

* the three-term recursion `[m+2]_q + [m]_q = [2]_q [m+1]_q` for every `m : ℤ` (already for
  the numerators `q^m - q^{-m}`, with no hypothesis on `q - q⁻¹`);
* branching coherence `y_{(n+1-k,k)} + y_{(n-k,k+1)} = y_{(n-k,k)}` at every level and shape;
* the clearing identity: the coherence defect times `[2]_q^{n+1}` is exactly the recursion
  defect at `m = n - 2k`, so the two statements are equivalent shape by shape.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/markov-branching-three-term.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.MarkovBranchingThreeTerm

variable {R : Type*} [CommRing R]

/-- The numerator `q^m - q^{-m}` of the symmetric `q`-integer. -/
def qnum (q : Rˣ) (m : ℤ) : R := ((q ^ m : Rˣ) : R) - ((q ^ (-m) : Rˣ) : R)

/-- `[2]_q = q + q⁻¹`. -/
def br2 (q : Rˣ) : R := (q : R) + ((q⁻¹ : Rˣ) : R)

/-- The symmetric `q`-integer at an integer index, `[m]_q = (q^m - q^{-m})/(q - q^{-1})`. -/
noncomputable def qint (q : Rˣ) (m : ℤ) : R :=
  qnum q m * Ring.inverse ((q : R) - ((q⁻¹ : Rˣ) : R))

/-- The two-row Markov weight `y_{(n-k,k)} = [n-2k+1]_q / [2]_q^n`. -/
noncomputable def y (q : Rˣ) (n : ℕ) (k : ℤ) : R :=
  qint q ((n : ℤ) - 2 * k + 1) * Ring.inverse (br2 q) ^ n

/-- The numerators already satisfy `N(m+2) + N(m) = [2]_q N(m+1)`. -/
theorem qnum_three_term (q : Rˣ) (m : ℤ) :
    qnum q (m + 2) + qnum q m = br2 q * qnum q (m + 1) := by
  have e1 : q ^ (m + 2) = q ^ m * q * q := by rw [zpow_add, zpow_two, mul_assoc]
  have e2 : q ^ (-(m + 2)) = q ^ (-m) * q⁻¹ * q⁻¹ := by
    rw [neg_add, zpow_add, zpow_neg q 2, zpow_two, mul_inv_rev, mul_assoc]
  have e3 : q ^ (m + 1) = q ^ m * q := by rw [zpow_add, zpow_one]
  have e4 : q ^ (-(m + 1)) = q ^ (-m) * q⁻¹ := by rw [neg_add, zpow_add, zpow_neg_one]
  have hqr : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  unfold qnum br2
  rw [e1, e2, e3, e4]
  push_cast
  linear_combination (-(((q ^ m : Rˣ) : R) - ((q ^ (-m) : Rˣ) : R))) * hqr

/-- `[m+2]_q + [m]_q = [2]_q [m+1]_q` for every integer `m`. -/
theorem qint_three_term (q : Rˣ) (m : ℤ) :
    qint q (m + 2) + qint q m = br2 q * qint q (m + 1) := by
  unfold qint
  linear_combination Ring.inverse ((q : R) - ((q⁻¹ : Rˣ) : R)) * qnum_three_term q m

/-- **`prop:markov-branching-three-term`.** For a unit `q` with `[2]_q` a unit:
(i) the three-term recursion holds at every integer `m`;
(ii) `y_{(n+1-k,k)} + y_{(n-k,k+1)} = y_{(n-k,k)}` for every `n` and `k`;
(iii) multiplying the coherence defect by `[2]_q^{n+1}` gives exactly the recursion defect at
`m = n - 2k`, so coherence at `(n,k)` is equivalent to the recursion at `m = n - 2k`. -/
theorem markov_branching_three_term (q : Rˣ) (hs : IsUnit (br2 q)) :
    (∀ m : ℤ, qint q (m + 2) + qint q m = br2 q * qint q (m + 1)) ∧
    (∀ (n : ℕ) (k : ℤ), y q (n + 1) k + y q (n + 1) (k + 1) = y q n k) ∧
    (∀ (n : ℕ) (k : ℤ),
      (y q (n + 1) k + y q (n + 1) (k + 1) - y q n k) * br2 q ^ (n + 1) =
        qint q ((n : ℤ) - 2 * k + 2) + qint q ((n : ℤ) - 2 * k)
          - br2 q * qint q ((n : ℤ) - 2 * k + 1)) ∧
    (∀ (n : ℕ) (k : ℤ),
      (y q (n + 1) k + y q (n + 1) (k + 1) = y q n k ↔
        qint q ((n : ℤ) - 2 * k + 2) + qint q ((n : ℤ) - 2 * k)
          = br2 q * qint q ((n : ℤ) - 2 * k + 1))) := by
  have hinv : Ring.inverse (br2 q) * br2 q = 1 := Ring.inverse_mul_cancel _ hs
  have hpow : ∀ j : ℕ, Ring.inverse (br2 q) ^ j * br2 q ^ j = 1 := fun j => by
    rw [← mul_pow, hinv, one_pow]
  have hp : ∀ j : ℕ, IsUnit (br2 q ^ j) := fun j => hs.pow j
  have clear : ∀ (n : ℕ) (k : ℤ),
      (y q (n + 1) k + y q (n + 1) (k + 1) - y q n k) * br2 q ^ (n + 1) =
        qint q ((n : ℤ) - 2 * k + 2) + qint q ((n : ℤ) - 2 * k)
          - br2 q * qint q ((n : ℤ) - 2 * k + 1) := by
    intro n k
    have i1 : ((n + 1 : ℕ) : ℤ) - 2 * k + 1 = (n : ℤ) - 2 * k + 2 := by push_cast; ring
    have i2 : ((n + 1 : ℕ) : ℤ) - 2 * (k + 1) + 1 = (n : ℤ) - 2 * k := by push_cast; ring
    unfold y
    rw [i1, i2]
    generalize Ring.inverse (br2 q) = I at hinv hpow ⊢
    generalize br2 q = D at hinv hpow ⊢
    linear_combination
      (qint q ((n : ℤ) - 2 * k + 2) + qint q ((n : ℤ) - 2 * k)) * hpow (n + 1)
        - D * qint q ((n : ℤ) - 2 * k + 1) * hpow n
  have cancel : ∀ (n : ℕ) (a : R), a * br2 q ^ (n + 1) = 0 → a = 0 := fun n a h =>
    (hp (n + 1)).mul_left_eq_zero.mp h
  refine ⟨qint_three_term q, ?_, clear, ?_⟩
  · intro n k
    have h := clear n k
    have h3 := qint_three_term q ((n : ℤ) - 2 * k)
    rw [show (n : ℤ) - 2 * k + 1 = ((n : ℤ) - 2 * k) + 1 from rfl, h3, sub_self] at h
    exact sub_eq_zero.mp (cancel n _ h)
  · intro n k
    have h := clear n k
    constructor
    · intro hc
      rw [hc, sub_self, zero_mul] at h
      exact (sub_eq_zero.mp h.symm)
    · intro hr
      rw [hr, sub_self] at h
      exact sub_eq_zero.mp (cancel n _ h)

end QOU.MassTheory.Backing.MarkovBranchingThreeTerm
