import QOU.Core.SphereForm

/-!
# Conjugation of quaternions: algebra over a commutative ring

`rotVec k x` is the imaginary part of `k⁻¹ x k` for a unit quaternion `k`. It does not depend on the real part of `x`.
-/

set_option autoImplicit false

namespace QOU.Core.SphereForm

open QOU.Core.SlTwoForm

variable {R : Type*} [CommRing R]

/-- The imaginary part of the conjugate. -/
def rotVec (k x : Fin 4 → R) : Fin 3 → R :=
  ![(k 0 ^ 2 + k 1 ^ 2 - k 2 ^ 2 - k 3 ^ 2) * x 1 - 2 * ((k 0 * k 2 - k 1 * k 3) * x 3 - (k 0 * k 3 + k 1 * k 2) * x 2),
    -(2 * (k 0 * k 3 - k 1 * k 2)) * x 1 + (k 0 ^ 2 - k 1 ^ 2 + k 2 ^ 2 - k 3 ^ 2) * x 2 + 2 * (k 0 * k 1 + k 2 * k 3) * x 3,
    2 * (k 0 * k 2 + k 1 * k 3) * x 1 + 2 * (k 2 * k 3 - k 0 * k 1) * x 2 + (k 0 ^ 2 - k 1 ^ 2 - k 2 ^ 2 + k 3 ^ 2) * x 3]

/-- The coordinates of the conjugate are linear. -/
theorem rotVec_linear (k x : Fin 4 → R) (i : Fin 3) : rotVec k x i =
    rotVec k ![0, 1, 0, 0] i * x 1 + rotVec k ![0, 0, 1, 0] i * x 2 + rotVec k ![0, 0, 0, 1] i * x 3 := by
  have h1 : ∀ a b c d : R, (![a, b, c, d] : Fin 4 → R) 1 = b ∧ (![a, b, c, d] : Fin 4 → R) 2 = c ∧ (![a, b, c, d] : Fin 4 → R) 3 = d :=
    fun a b c d => ⟨rfl, rfl, rfl⟩
  have h2 : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2 := by decide
  rcases h2 i with rfl | rfl | rfl <;>
    simp only [rotVec, vec_zero, vec_one, vec_two, (h1 _ _ _ _).1, (h1 _ _ _ _).2.1, (h1 _ _ _ _).2.2] <;> ring

/-- Conjugation keeps the volume. -/
theorem tri_rotVec {k : Fin 4 → R} (h : dot k k = 1) (x y z : Fin 4 → R) :
    tri (rotVec k x) (rotVec k y) (rotVec k z) = tri (tail x) (tail y) (tail z) := by
  have e : tri (rotVec k x) (rotVec k y) (rotVec k z) = dot k k ^ 3 * tri (tail x) (tail y) (tail z) := by
    simp only [tri, rotVec, tail, dot, vec_zero, vec_one, vec_two]; ring
  rw [e, h, one_pow, one_mul]

end QOU.Core.SphereForm
