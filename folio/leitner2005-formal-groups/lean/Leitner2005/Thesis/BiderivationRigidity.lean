import MathlibExt.SplayPoisson

/-!
# Bi-derivations of a non-commutative algebra are rigid

On a non-commutative algebra the two Leibniz rules of a bi-derivation `π`, applied to
`π(a b, c d)` in either order, give (`commutator_mul_bracket`)

  `[a, c] · π(b, d) = π(a, c) · [b, d]`,

and more generally `[a, c] · u · π(b, d) = π(a, c) · u · [b, d]`
(`commutator_mul_mul_bracket`). So a Poisson structure on the splay algebra `T = ∐ A_i`, in the
sense of [leitner2006] §1, is tied to the commutator of `T`. For `A_i = Dist(H_i)` and a strongly
filtered `π` (Def. 1.1.6 there) it follows, by comparing the terms of highest weight for `u` a
divided power of large weight, that `π = 0`. This is why the bracket is given on letters in
Prop. 6.2.13 (`Leitner2005.Thesis.DistIntegration`).

-- Ref: [leitner2006] F. Leitner, arXiv:math/0602138, §1, Thm. 3.7.
-/

namespace Leitner2005.Thesis.BiderivationRigidity

open FormalGroups

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] (π : PoissonStructure R A)

/-- `[a, c] π(b, d) = π(a, c) [b, d]` for a bi-derivation `π`. -/
theorem commutator_mul_bracket (a b c d : A) :
    (a * c - c * a) * π.bracket b d = π.bracket a c * (b * d - d * b) := by
  have h1 := π.leibniz_left a b (c * d)
  have h2 := π.leibniz_right (a * b) c d
  rw [π.leibniz_right b, π.leibniz_right a] at h1
  rw [π.leibniz_left a b d, π.leibniz_left a b c] at h2
  have h := h1.symm.trans h2
  rw [← sub_eq_zero] at h ⊢
  rw [← h]
  noncomm_ring

/-- `[a, c] u π(b, d) = π(a, c) u [b, d]` for a bi-derivation `π`. -/
theorem commutator_mul_mul_bracket (a b c d u : A) :
    (a * c - c * a) * u * π.bracket b d = π.bracket a c * u * (b * d - d * b) := by
  have h1 := commutator_mul_bracket π a (u * b) c d
  have h2 := commutator_mul_bracket π a u c d
  rw [π.leibniz_left] at h1
  have h3 : (a * c - c * a) * (π.bracket u d * b) = π.bracket a c * (u * d - d * u) * b := by
    rw [← mul_assoc, h2]
  rw [mul_add, h3] at h1
  rw [mul_assoc, ← sub_eq_zero]
  rw [← sub_eq_zero] at h1
  rw [← h1]
  noncomm_ring

end Leitner2005.Thesis.BiderivationRigidity
