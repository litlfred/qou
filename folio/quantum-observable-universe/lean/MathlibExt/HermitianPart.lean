import Mathlib.Algebra.GroupWithZero.Invertible
import Mathlib.Algebra.Star.Module

/-!
# Squares and inverses of self-adjoint elements

Let `A` be an algebra with involution over a commutative ring `R` with trivial involution in
which `2` is invertible.  The square of a self-adjoint element, and its inverse if it is a unit,
are self-adjoint.  Here they are defined on all of the self-adjoint elements through the
projection `a ↦ (a + a*)/2`, so that they are visibly composites of a linear map with the
operations of `A`.
-/

namespace MathlibExt.HermitianSquares

variable {R A : Type*} [CommRing R] [StarRing R] [TrivialStar R] [Invertible (2 : R)] [Ring A]
  [StarRing A] [Algebra R A] [StarModule R A]

instance : One (selfAdjoint.submodule R A) := ⟨⟨1, IsSelfAdjoint.one A⟩⟩

omit [Invertible (2 : R)] in
theorem coe_one : ((1 : selfAdjoint.submodule R A) : A) = 1 := rfl

/-- The square of a self-adjoint element. -/
def sq (a : selfAdjoint.submodule R A) : selfAdjoint.submodule R A :=
  selfAdjointPart R ((a : A) * a)

theorem coe_sq (a : selfAdjoint.submodule R A) : (sq a : A) = a * a :=
  IsSelfAdjoint.coe_selfAdjointPart_apply R (by
    change star ((a : A) * a) = a * a
    rw [star_mul, show star (a : A) = a from a.2])

/-- The inverse of a self-adjoint element that is a unit. -/
noncomputable def inv (a : selfAdjoint.submodule R A) : selfAdjoint.submodule R A :=
  selfAdjointPart R (Ring.inverse (a : A))

theorem coe_inv {a : selfAdjoint.submodule R A} {u : Aˣ} (h : (u : A) = a) :
    (inv a : A) = (u⁻¹ : Aˣ) := by
  have hu : star u = u := Units.ext (by rw [Units.coe_star, h]; exact a.2)
  unfold inv
  rw [← h, Ring.inverse_unit]
  refine IsSelfAdjoint.coe_selfAdjointPart_apply R ?_
  change star ((u⁻¹ : Aˣ) : A) = (u⁻¹ : Aˣ)
  rw [← Units.coe_star, star_inv, hu]

end MathlibExt.HermitianSquares
