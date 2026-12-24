import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.Group.Units.Hom
import Mathlib.Algebra.Ring.Int.Parity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# QOU.Core.QPochhammerThetaTerm — finite q-Pochhammer symbols and theta summands

Algebraic part of `QOU.Transcendental.MathlibExt.QPochhammerTheta` (per-theorem
transcendental strangler, owner 2026-12-04). Nothing here uses a limit:

* `qPochFinRing x q N = ∏_{n<N} (1 − x qⁿ)` over any commutative ring, with the shift
  `qPochFinRing_succ_left`: `(x; q)_{N+1} = (1 − x)(xq; q)_N`;
* the triangular exponent `tri k = k(k+1)/2 ∈ ℤ` (`two_mul_tri`, `tri_sub_one`,
  `tri_neg_sub_one`, `tri_natCast`) and the involution `negSubOne : k ↦ −k−1`;
* the theta summand `jacobiThetaTermField t q k = (−1)ᵏ q^{tri k} tᵏ`, a Laurent monomial in a
  commutative division monoid with negation (a field, or the units of a ring), with the
  termwise functional shift `jacobiThetaTermField_div_q` (units `t`, `q`) and the reflection
  `jacobiThetaTermField_negSubOne`; `neg_one_zpow_neg_sub_one`:
  `(−1)^{−k−1} = −(−1)ᵏ`.

The infinite product `(x; q)_∞`, the theta series and their summability stay in the
Transcendental file: summing the tower at `|q| < 1` is its one archimedean step.

-- Ref: [garoufalidis-wheeler-modular] §2.1, eqs. (46)–(47).

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.Core.QPochhammerThetaTerm

open Finset

/-- Finite `q`-Pochhammer symbol `(x; q)_N = ∏_{n < N} (1 - x q^n)` over any commutative ring `R`. -/
def qPochFinRing {R : Type*} [CommRing R] (x q : R) (N : ℕ) : R :=
  ∏ n ∈ range N, (1 - x * q ^ n)

/-- Multiplicative shift `(x; q)_{N+1} = (1 - x) · (x q; q)_N` over any commutative ring `R`. -/
theorem qPochFinRing_succ_left {R : Type*} [CommRing R] (x q : R) (N : ℕ) :
    qPochFinRing x q (N + 1) = (1 - x) * qPochFinRing (x * q) q N := by
  unfold qPochFinRing
  rw [prod_range_succ']
  simp only [pow_zero, mul_one, mul_comm _ (1 - x)]
  congr 1
  refine prod_congr rfl fun n _ => ?_
  rw [pow_succ']
  ring

/-- The triangular exponent `k(k+1)/2 ∈ ℤ` (exact since `k(k+1)` is even). -/
def tri (k : ℤ) : ℤ := k * (k + 1) / 2

/-- Exact doubling identity `2 · tri k = k(k + 1)`. -/
theorem two_mul_tri (k : ℤ) : 2 * tri k = k * (k + 1) := by
  unfold tri
  have : 2 ∣ k * (k + 1) := by
    rcases Int.even_or_odd k with ⟨m, rfl⟩ | ⟨m, rfl⟩
    · exact ⟨m * (m + m + 1), by ring⟩
    · exact ⟨(2 * m + 1) * (m + 1), by ring⟩
  exact Int.mul_ediv_cancel' this

/-- Backward step `tri (k - 1) = tri k - k`. -/
theorem tri_sub_one (k : ℤ) : tri (k - 1) = tri k - k := by
  have h1 := two_mul_tri (k - 1); have h2 := two_mul_tri k
  have : 2 * tri (k - 1) = 2 * (tri k - k) := by rw [h1, mul_sub, h2]; ring
  omega

/-- Reflection symmetry `tri (-k - 1) = tri k`. -/
theorem tri_neg_sub_one (k : ℤ) : tri (-k - 1) = tri k := by
  have h1 := two_mul_tri (-k - 1); have h2 := two_mul_tri k
  have : 2 * tri (-k - 1) = 2 * tri k := by rw [h1, h2]; ring
  omega

/-- On `ℕ`, `tri (n : ℤ) = ((n * (n + 1) / 2 : ℕ) : ℤ)`. -/
theorem tri_natCast (n : ℕ) : tri (n : ℤ) = ((n * (n + 1) / 2 : ℕ) : ℤ) := by
  have h1 := two_mul_tri (n : ℤ)
  have hev : 2 ∣ n * (n + 1) := Nat.even_mul_succ_self n |>.two_dvd
  have h2 : 2 * (n * (n + 1) / 2) = n * (n + 1) := Nat.mul_div_cancel' hev
  have h2z : (2 : ℤ) * ((n * (n + 1) / 2 : ℕ) : ℤ) = (n : ℤ) * ((n : ℤ) + 1) := by
    exact_mod_cast h2
  omega

/-- The involution `k ↦ −k − 1` of `ℤ`. -/
def negSubOne : ℤ ≃ ℤ where
  toFun k := -k - 1
  invFun k := -k - 1
  left_inv k := by ring
  right_inv k := by ring

/-- `(-1)^(-k-1) = -(-1)^k` in a group with distributive negation (the units of a ring). -/
theorem neg_one_zpow_neg_sub_one_group {G : Type*} [Group G] [HasDistribNeg G] (k : ℤ) :
    (-1 : G) ^ (-k - 1) = -(-1) ^ k := by
  have h2 : ((-1 : G) ^ k) * (-1) ^ k = 1 := by
    rw [← zpow_add, ← two_mul, zpow_mul, zpow_ofNat, neg_one_sq, one_zpow]
  rw [zpow_sub, zpow_neg, zpow_one, inv_eq_of_mul_eq_one_left h2, inv_neg_one, mul_neg_one]

/-- `(-1)^(-k-1) = -(-1)^k` in any division monoid with distributive negation (a field,
or the units of a commutative ring): `-1` is a unit, so this is the group statement. -/
theorem neg_one_zpow_neg_sub_one {M : Type*} [DivisionMonoid M] [HasDistribNeg M] (k : ℤ) :
    (-1 : M) ^ (-k - 1) = -(-1) ^ k := by
  have h := congrArg Units.val (neg_one_zpow_neg_sub_one_group (G := Mˣ) k)
  simpa [Units.val_zpow_eq_zpow_val] using h

/-- The Jacobi theta summand `(-1)^k q^{tri k} t^k`, a Laurent monomial: it lives in any
commutative division monoid with distributive negation (a field, or the units of a
commutative ring). The name is kept from its former field-only statement. -/
def jacobiThetaTermField {M : Type*} [DivisionCommMonoid M] [HasDistribNeg M] (t q : M)
    (k : ℤ) : M :=
  (-1) ^ k * q ^ tri k * t ^ k

/-- Termwise shift identity `term(q⁻¹ t, q, k + 1) = -t · term(t, q, k)`, for `t`, `q` in a
commutative group with distributive negation (units `t`, `q` of a ring or a field). -/
theorem jacobiThetaTermField_div_q {G : Type*} [CommGroup G] [HasDistribNeg G]
    (t q : G) (k : ℤ) :
    jacobiThetaTermField (q⁻¹ * t) q (k + 1) = -t * jacobiThetaTermField t q k := by
  unfold jacobiThetaTermField
  have hk : tri k = tri (k + 1) - (k + 1) := by
    have := tri_sub_one (k + 1); simp only [add_sub_cancel_right] at this; omega
  have h1 : (-1 : G) ^ (k + 1) = -((-1 : G) ^ k) := by
    rw [zpow_add, zpow_one, mul_neg_one]
  have h2 : (q⁻¹ * t) ^ (k + 1) = (q ^ (k + 1))⁻¹ * (t ^ k * t) := by
    rw [mul_zpow, inv_zpow, zpow_add t, zpow_one]
  have h3 : q ^ tri k = q ^ tri (k + 1) * (q ^ (k + 1))⁻¹ := by
    rw [hk, zpow_sub]
  rw [h1, h2, h3]
  simp only [neg_mul, neg_inj]
  simp only [mul_comm, mul_left_comm, mul_assoc]

/-- Reflection `term(t⁻¹, q, −k − 1) = −t · term(t, q, k)` for a unit `t`. At `t = 1` it is the
antisymmetry behind `θ(1; q) = 0`. -/
theorem jacobiThetaTermField_negSubOne {M : Type*} [DivisionCommMonoid M] [HasDistribNeg M]
    {t : M} (ht : IsUnit t) (q : M) (k : ℤ) :
    jacobiThetaTermField t⁻¹ q (negSubOne k) = -t * jacobiThetaTermField t q k := by
  have h : t⁻¹ ^ (-k - 1) = t * t ^ k := by
    obtain ⟨u, rfl⟩ := ht
    rw [inv_zpow', neg_sub, sub_neg_eq_add]
    simpa [Units.val_zpow_eq_zpow_val] using congrArg Units.val (zpow_one_add u k)
  unfold jacobiThetaTermField negSubOne
  simp only [Equiv.coe_fn_mk, tri_neg_sub_one, neg_one_zpow_neg_sub_one, h, neg_mul, neg_inj]
  rw [mul_left_comm]

end QOU.Core.QPochhammerThetaTerm
