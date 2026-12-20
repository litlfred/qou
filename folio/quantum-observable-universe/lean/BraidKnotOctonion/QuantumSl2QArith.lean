import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.Group.Int.Units
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Quantum integers, `[n]!`, the R-matrix coefficients and integer powers over a ring

The scalar arithmetic of `U_q(sl₂)` with no matrices, shared by the matrix files
(`QuantumSl2Irrep`, `QuantumSl2RMatrix`, `QuantumSl2RMatrixRing`) and the `Module.End` chain
(`QuantumSl2RepAlgebra` and its importers):

* `qintOf q qi k = Σ_{i<k} q^i qi^(k−1−i)`, the quantum integer with no division
  (`qi` stands for `q⁻¹`), and `qintOf q qi k · (q − qi) = q^k − qi^k`;
* `qfactOf q qi n = [1][2]⋯[n]` and `rcoefOf s si n = s^{n(n−1)} (s² − si²)ⁿ ([n]!)⁻¹`, the
  inverse being `Ring.inverse` (a unit hypothesis, never a field);
* `zpowOf s si hsi n = sⁿ` for `n : ℤ`, `s` a unit with inverse `si`;
* the weight `wt m p = m − 2p` and the truncation order `rOrder m m' = max m m'`;
* the `K^{±1}` eigenvalues as powers of `s` (`irrepKpOf_diag_eq`, `irrepKmOf_diag_eq`).

## Base ring (§7c)

`[CommRing R]`; no field, no ordering.
-/

namespace QOU.Mass.QuantumSl2

/-! ### Weights -/

/-- The weight `m − 2p` of `v_p ∈ V_{m+1}`, as an integer. -/
def wt (m p : ℕ) : ℤ := (m : ℤ) - 2 * p

/-- The truncation order `M = max m m'`, at which both `E` on `V_{m+1}` and `F` on `V_{m'+1}`
are nilpotent. -/
def rOrder (m m' : ℕ) : ℕ := max m m'

section RingForm

variable {R : Type*} [CommRing R]

/-! ### Quantum integers -/

/-- The quantum integer over a commutative ring, `[k] = Σ_{i<k} q^i qi^(k-1-i)`. -/
def qintOf (q qi : R) (k : ℕ) : R := ∑ i ∈ Finset.range k, q ^ i * qi ^ (k - 1 - i)

@[simp] theorem qintOf_zero (q qi : R) : qintOf q qi 0 = 0 := by simp [qintOf]

@[simp] theorem qintOf_one (q qi : R) : qintOf q qi 1 = 1 := by simp [qintOf]

/-- `[k](q − qi) = q^k − qi^k`. -/
theorem qintOf_mul_sub (q qi : R) (k : ℕ) : qintOf q qi k * (q - qi) = q ^ k - qi ^ k :=
  geom_sum₂_mul q qi k

/-- `[p+1] = q^p + qi [p]`. -/
theorem qintOf_succ (q qi : R) (p : ℕ) : qintOf q qi (p + 1) = q ^ p + qi * qintOf q qi p := by
  unfold qintOf
  simp only [Nat.add_sub_cancel]
  exact geom_sum₂_succ_eq q qi

/-- `[k]` is symmetric in `q ↔ qi`. -/
theorem qintOf_comm (q qi : R) (k : ℕ) : qintOf q qi k = qintOf qi q k :=
  geom_sum₂_comm q qi k

/-- `[p+1] = qi^p + q [p]`. -/
theorem qintOf_succ' (q qi : R) (p : ℕ) : qintOf q qi (p + 1) = qi ^ p + q * qintOf q qi p := by
  rw [qintOf_comm, qintOf_succ, qintOf_comm]

/-- **The quantum-integer commutator identity, cleared**:
`(q − qi)([a][p+1] − [p][a+1]) = q^a qi^p − qi^a q^p`. -/
theorem qintOf_commutator (q qi : R) (a p : ℕ) :
    (q - qi) * (qintOf q qi a * qintOf q qi (p + 1) - qintOf q qi p * qintOf q qi (a + 1))
      = q ^ a * qi ^ p - qi ^ a * q ^ p := by
  rw [qintOf_succ q qi p, qintOf_succ q qi a]
  linear_combination q ^ p * qintOf_mul_sub q qi a - q ^ a * qintOf_mul_sub q qi p

/-! ### `[n]!` and `c_n` -/

/-- The quantum factorial over a commutative ring. -/
def qfactOf (q qi : R) (n : ℕ) : R := ∏ k ∈ Finset.range n, qintOf q qi (k + 1)

theorem qfactOf_succ (q qi : R) (n : ℕ) :
    qfactOf q qi (n + 1) = qfactOf q qi n * qintOf q qi (n + 1) :=
  Finset.prod_range_succ _ _

/-- The R-matrix coefficient over a commutative ring, `si` standing for `s⁻¹`. -/
noncomputable def rcoefOf (s si : R) (n : ℕ) : R :=
  s ^ (n * (n - 1)) * (s ^ 2 - si ^ 2) ^ n * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) n)

/-- `c_{n+1} [n+1] = c_n q^n (q − qi)` over a commutative ring, when `[n+1]!` is a unit. -/
theorem rcoefOf_succ (s si : R) (n : ℕ) (hn : IsUnit (qfactOf (s ^ 2) (si ^ 2) (n + 1))) :
    rcoefOf s si (n + 1) * qintOf (s ^ 2) (si ^ 2) (n + 1)
      = rcoefOf s si n * (s ^ 2) ^ n * (s ^ 2 - si ^ 2) := by
  rw [qfactOf_succ] at hn
  have h1 : IsUnit (qintOf (s ^ 2) (si ^ 2) (n + 1)) := isUnit_of_mul_isUnit_right hn
  have hQ := Ring.inverse_mul_cancel _ h1
  unfold rcoefOf
  rw [qfactOf_succ, Ring.mul_inverse_rev]
  have e : (n + 1) * (n + 1 - 1) = n * (n - 1) + 2 * n := by
    cases n with
    | zero => rfl
    | succ k => simp only [Nat.add_sub_cancel]; ring
  rw [e, pow_add, pow_succ, ← pow_mul]
  linear_combination (s ^ (n * (n - 1)) * s ^ (2 * n) * (s ^ 2 - si ^ 2) ^ n * (s ^ 2 - si ^ 2)
    * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) n)) * hQ

/-! ### Integer powers of a unit -/

/-- `sⁿ` for `n : ℤ` over a commutative ring: the power of the unit `s` with inverse `si`. -/
def zpowOf (s si : R) (hsi : s * si = 1) (n : ℤ) : R := ((Units.mkOfMulEqOne s si hsi ^ n : Rˣ) : R)

theorem zpowOf_add (s si : R) (hsi : s * si = 1) (a b : ℤ) :
    zpowOf s si hsi (a + b) = zpowOf s si hsi a * zpowOf s si hsi b := by
  simp only [zpowOf, zpow_add, Units.val_mul]

theorem zpowOf_natCast (s si : R) (hsi : s * si = 1) (n : ℕ) :
    zpowOf s si hsi n = s ^ n := by
  simp only [zpowOf, zpow_natCast, Units.val_pow_eq_pow_val, Units.val_mkOfMulEqOne]

end RingForm

section Cartan

variable {R : Type*} [CommRing R] (s si : R) (hsi : s * si = 1)

theorem zpowOf_neg_natCast (n : ℕ) : zpowOf s si hsi (-(n : ℤ)) = si ^ n := by
  rw [zpowOf, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
  rfl

include hsi in
/-- The `K` eigenvalue `q^{m−2p}`, `q = s²`, as `s^{2(m−2p)}`. -/
theorem irrepKpOf_diag_eq {m p : ℕ} (hp : p ≤ m) :
    (s ^ 2) ^ (m - p) * (si ^ 2) ^ p = zpowOf s si hsi (2 * wt m p) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hp
  unfold wt
  rw [Nat.add_sub_cancel_left,
    show (2 : ℤ) * (((p + k : ℕ) : ℤ) - 2 * p) = ((2 * k : ℕ) : ℤ) + -((2 * p : ℕ) : ℤ) by
      push_cast; ring,
    zpowOf_add, zpowOf_natCast, zpowOf_neg_natCast, ← pow_mul, ← pow_mul]

include hsi in
/-- The `K⁻¹` eigenvalue as `s^{−2(m−2p)}`. -/
theorem irrepKmOf_diag_eq {m p : ℕ} (hp : p ≤ m) :
    (si ^ 2) ^ (m - p) * (s ^ 2) ^ p = zpowOf s si hsi (-(2 * wt m p)) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hp
  unfold wt
  rw [Nat.add_sub_cancel_left,
    show -((2 : ℤ) * (((p + k : ℕ) : ℤ) - 2 * p)) = ((2 * p : ℕ) : ℤ) + -((2 * k : ℕ) : ℤ) by
      push_cast; ring,
    zpowOf_add, zpowOf_natCast, zpowOf_neg_natCast, ← pow_mul, ← pow_mul, mul_comm]

end Cartan

end QOU.Mass.QuantumSl2
