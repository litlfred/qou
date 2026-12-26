import QOU.Core.TripleLinking.RotatingCircle

/-!
# Conjugation of the elements `c + s G` of the quaternions

-- Ref: standard algebra of quaternions over a commutative ring.
-/

set_option autoImplicit false

open scoped Quaternion

namespace QOU.TripleLinking

variable {R : Type*} [CommRing R]

lemma conj_circ {w : ℍ[R]} (hw : w * star w = 1) (c s : R) (g : ℍ[R]) : w * circ c s g * star w = circ c s (w * g * star w) := by
  simp only [circ, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, hw]

lemma circ_comm (c s : R) (g : ℍ[R]) : circ c s g * g = g * circ c s g := by
  simp only [circ, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul]

end QOU.TripleLinking
