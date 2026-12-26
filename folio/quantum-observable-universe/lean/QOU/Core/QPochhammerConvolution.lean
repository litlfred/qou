import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Group.AddChar
import Mathlib.Tactic.LinearCombination
import QOU.Core.QGammaTower
import QOU.Core.QPochhammerThetaTerm

/-!
# QOU.Core.QPochhammerConvolution — `q`-factorials and exponent bookkeeping

Algebraic part of the proof of the connection formula of Garoufalidis–Wheeler, Theorem 1.7(a)
(`QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection`). Nothing here uses a limit or a
field:

* `(q;q)_k` over a commutative ring, one factor at a time and as `∏_{i<k} (1 − q·qⁱ)`;
* the triangular exponents of `(r²)^{k(k+1)/2}` and `(r⁴)^{k(k+1)/2}` as powers of `r`, in a
  commutative division monoid;
* powers of the values of an additive character of a ring.

-- Ref: [garoufalidis-wheeler-modular] §1.4, Theorem 1.7(a) and Appendix A, eqs. (203)–(204).
-/

set_option autoImplicit false

namespace QOU.Core.QPochhammerConvolution

open Finset QOU.Core.QGammaTower QOU.Core.QPochhammerThetaTerm

section Ring

variable {R : Type*} [CommRing R]

/-- `(q;q)_{k+1} = (q;q)_k (1 − q^{k+1})`. -/
theorem qPoch_succ (q : R) (k : ℕ) : qPoch q (k + 1) = qPoch q k * (1 - q ^ (k + 1)) := by
  unfold qPoch; rw [prod_range_succ]

/-- `∏_{i<k} (1 − q·qⁱ) = (q;q)_k`. -/
theorem prod_one_sub_mul_pow (q : R) (k : ℕ) : ∏ i ∈ range k, (1 - q * q ^ i) = qPoch q k := by
  unfold qPoch; exact prod_congr rfl fun i _ => by rw [pow_succ']

/-- `ψ(x)ⁿ = ψ(nx)` for an additive character of a ring. -/
theorem addChar_pow {M : Type*} [Monoid M] (ψ : AddChar R M) (x : R) (n : ℕ) :
    ψ x ^ n = ψ (n * x) := by
  rw [← nsmul_eq_mul, AddChar.map_nsmul_eq_pow]

end Ring

section Exponents

variable {M : Type*} [DivisionCommMonoid M]

/-- `(r⁴)ⁿ = r^{4n}`. -/
theorem pow_four_zpow {r : M} (n : ℤ) : (r ^ 4) ^ n = r ^ (4 * n) := by
  rw [← zpow_natCast r 4, ← zpow_mul]; rfl

/-- `(r²)^{k(k+1)/2} = r^{k²+k}`. -/
theorem sq_zpow_tri {r : M} (k : ℤ) : (r ^ 2) ^ tri k = r ^ (k ^ 2 + k) := by
  have := two_mul_tri k
  rw [← zpow_natCast r 2, ← zpow_mul]; congr 1; push_cast; linarith

/-- `(r⁴)^{k(k+1)/2} = r^{2k²+2k}`. -/
theorem pow_four_zpow_tri {r : M} (k : ℤ) : (r ^ 4) ^ tri k = r ^ (2 * k ^ 2 + 2 * k) := by
  have := two_mul_tri k
  rw [← zpow_natCast r 4, ← zpow_mul]; congr 1; push_cast; linarith

/-- The same for a natural exponent. -/
theorem pow_four_pow_tri {r : M} (k : ℕ) :
    (r ^ 4) ^ (k * (k + 1) / 2) = r ^ (2 * (k : ℤ) ^ 2 + 2 * k) := by
  rw [← pow_four_zpow_tri, tri_natCast, zpow_natCast]

/-- The theta summand at the base `r⁴`. -/
theorem theta_summand_pow_four [HasDistribNeg M] (r x : M) (k : ℤ) :
    (-1) ^ k * (r ^ 4) ^ tri k * x ^ k = (-1) ^ k * r ^ (2 * k ^ 2 + 2 * k) * x ^ k := by
  rw [pow_four_zpow_tri]

end Exponents

end QOU.Core.QPochhammerConvolution
