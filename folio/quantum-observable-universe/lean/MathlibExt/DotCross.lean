import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Tactic

/-!
# The scalar product and the cross product as an invariant form on a Lie algebra

On `R³`, for a commutative ring `R`, the cross product is skew and `(x × y) · z` is cyclic: the
scalar product is an invariant form on the Lie algebra `𝔰𝔬(3)`. Over an ordered ring the scalar
product on `Rⁿ` is positive definite.
-/

namespace MathlibExt.DotCross

/-- The scalar product as a bilinear form. -/
abbrev form (R : Type*) [CommRing R] (n : Type*) [Fintype n] : (n → R) →ₗ[R] (n → R) →ₗ[R] R :=
  dotProductBilin R R

variable {R : Type*} [CommRing R]

theorem form_symm {n : Type*} [Fintype n] (x y : n → R) : form R n x y = form R n y x :=
  dotProduct_comm x y

theorem cross_skew (x y : Fin 3 → R) : crossProduct x y = -crossProduct y x :=
  (cross_anticomm y x).symm

theorem form_cyclic (x y z : Fin 3 → R) :
    form R (Fin 3) (crossProduct x y) z = form R (Fin 3) (crossProduct y z) x := by
  change dotProduct (crossProduct x y) z = dotProduct (crossProduct y z) x
  rw [dotProduct_comm, dotProduct_comm _ x]
  exact triple_product_permutation z x y

variable {n : Type*} [Fintype n] [LinearOrder R] [IsStrictOrderedRing R]

theorem dot_nonneg (u : n → R) : 0 ≤ dotProduct u u :=
  Finset.sum_nonneg fun i _ => mul_self_nonneg (u i)

theorem dot_pos {u : n → R} (hu : u ≠ 0) : 0 < dotProduct u u := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hu
  exact Finset.sum_pos' (fun i _ => mul_self_nonneg (u i)) ⟨i, Finset.mem_univ i, mul_self_pos.2 hi⟩

end MathlibExt.DotCross
