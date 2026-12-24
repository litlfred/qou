import MathlibExt.NestedSums
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.Ring

/-!
# The summand of the `q`-deformed polylogarithms

`qTerm q n z k = z^k / (1 - q^k)^n` in a commutative ring; an inverse of a non-unit is `0`.

-- Ref: [schlesinger2001] https://arxiv.org/abs/math/0111022 (§2, the definition)
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QPolylog

variable {A : Type*} [CommRing A]

/-- The summand of depth one, extended by `0` to the index `0`. -/
noncomputable def qTerm (q : A) (n : ℕ) (z : A) (k : ℕ) : A :=
  if k = 0 then 0 else z ^ k * Ring.inverse (1 - q ^ k) ^ n

/-- The product of two summands is a summand: the exponents add and the arguments multiply. -/
theorem qTerm_mul (q : A) (n n' : ℕ) (z z' : A) :
    qTerm q n z * qTerm q n' z' = qTerm q (n + n') (z * z') := by
  funext k
  simp only [Pi.mul_apply, qTerm]
  split_ifs
  · simp
  · ring

end QOU.SpecialFunctions.QPolylog
