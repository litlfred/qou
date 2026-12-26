import BraidKnotOctonion.BMWPositivity
import Mathlib.Algebra.Star.Basic
import Mathlib.Algebra.Algebra.Opposite

/-!
# The reversal of words in a free algebra

`rev` reverses the order of the letters. If a representation carries every letter to a self-adjoint
operator, it carries `rev x` to the adjoint of `x` (`adj_rev`).
-/

namespace QOU.KohnoBCD

open LinearMap (BilinForm)

variable {R : Type*} [CommRing R] {X : Type*}

/-- The reversal, as a homomorphism to the opposite algebra. -/
def revHom (R X : Type*) [CommRing R] : FreeAlgebra R X →ₐ[R] (FreeAlgebra R X)ᵐᵒᵖ :=
  FreeAlgebra.lift R (MulOpposite.op ∘ FreeAlgebra.ι R)

/-- The reversal of the letters of a word. -/
def rev (x : FreeAlgebra R X) : FreeAlgebra R X := (revHom R X x).unop

lemma rev_ι (g : X) : rev (FreeAlgebra.ι R g) = FreeAlgebra.ι R g :=
  congrArg MulOpposite.unop (FreeAlgebra.lift_ι_apply _ g)

lemma rev_mul (x y : FreeAlgebra R X) : rev (x * y) = rev y * rev x := by
  rw [rev, map_mul]; rfl

lemma rev_add (x y : FreeAlgebra R X) : rev (x + y) = rev x + rev y := by
  rw [rev, map_add]; rfl

lemma rev_algebraMap (r : R) :
    rev (algebraMap R (FreeAlgebra R X) r) = algebraMap R (FreeAlgebra R X) r := by
  rw [rev, AlgHom.commutes]; rfl

lemma rev_rev (x : FreeAlgebra R X) : rev (rev x) = x := by
  induction x using FreeAlgebra.induction with
  | grade0 r => rw [rev_algebraMap, rev_algebraMap]
  | grade1 g => rw [rev_ι, rev_ι]
  | mul x y hx hy => rw [rev_mul, rev_mul, hx, hy]
  | add x y hx hy => rw [rev_add, rev_add, hx, hy]

/-- The reversal as an involution. -/
@[reducible] def revStarRing (R X : Type*) [CommRing R] : StarRing (FreeAlgebra R X) where
  star := rev
  star_involutive := rev_rev
  star_mul := rev_mul
  star_add := rev_add

/-- A representation by self-adjoint generators carries `rev x` to the adjoint of `x`. -/
theorem adj_rev {W : Type*} [AddCommGroup W] [Module R W] {B : BilinForm R W}
    (φ : FreeAlgebra R X →ₐ[R] Module.End R W)
    (h : ∀ g, Adj B (φ (FreeAlgebra.ι R g)) (φ (FreeAlgebra.ι R g))) (x : FreeAlgebra R X) :
    Adj B (φ x) (φ (rev x)) := by
  induction x using FreeAlgebra.induction with
  | grade0 r =>
    intro u v
    rw [rev_algebraMap, AlgHom.commutes, Module.algebraMap_end_apply, Module.algebraMap_end_apply,
      map_smul, map_smul, LinearMap.smul_apply]
  | grade1 g => rw [rev_ι]; exact h g
  | mul x y hx hy =>
    intro u v
    rw [rev_mul, map_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply, hx, hy]
  | add x y hx hy =>
    intro u v
    rw [rev_add, map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, map_add, map_add,
      LinearMap.add_apply, hx, hy]

end QOU.KohnoBCD
