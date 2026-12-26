import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# Left and right multiplication have the same determinant for a Frobenius algebra

Let `A` be an algebra over a commutative ring, free of finite rank, with a linear form `τ` such that
`x ↦ (y ↦ τ(x y))` is an isomorphism of `A` with its dual.  Then right
multiplication by `x` is the transpose of left multiplication by `x`, so the two maps have the same
determinant.

* `TraceDeterminant.det_dualMap`: a map and its transpose have the same determinant.
* `TraceDeterminant.det_mulRight`: the statement.
-/

namespace MathlibExt.TraceDeterminant

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] [Module.Free R A] [Module.Finite R A]

/-- A map and its transpose have the same determinant. -/
theorem det_dualMap {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) : LinearMap.det f.dualMap = LinearMap.det f := by
  have : DecidableEq (Module.Free.ChooseBasisIndex R M) := (Fintype.equivFin _).decidableEq
  let b := Module.Free.chooseBasis R M
  rw [← LinearMap.det_toMatrix b, ← LinearMap.det_toMatrix b.dualBasis,
    ← (LinearMap.toMatrix b.dualBasis b.dualBasis f.dualMap).det_transpose]
  refine congrArg _ (funext fun i => funext fun j => ?_)
  change LinearMap.toMatrix b.dualBasis b.dualBasis f.dualMap j i = _
  rw [LinearMap.toMatrix_apply, LinearMap.toMatrix_apply,
    Module.Basis.dualBasis_repr, Module.Basis.coe_dualBasis, LinearMap.dualMap_apply]
  rfl

/-- **Left and right multiplication have the same determinant.** -/
theorem det_mulRight {τ : A →ₗ[R] R}
    (hn : Function.Bijective ((LinearMap.mul R A).compr₂ τ)) (x : A) :
    LinearMap.det (LinearMap.mulRight R x) = LinearMap.det (LinearMap.mulLeft R x) := by
  let e : A ≃ₗ[R] Module.Dual R A := LinearEquiv.ofBijective _ hn
  have h : LinearMap.mulRight R x =
      (e.symm : Module.Dual R A →ₗ[R] A) ∘ₗ (LinearMap.mulLeft R x).dualMap ∘ₗ (e : A →ₗ[R] _) := by
    refine LinearMap.ext fun a => e.injective ?_
    refine Eq.trans (LinearMap.ext fun b => ?_) (e.apply_symm_apply _).symm
    change τ (a * x * b) = τ (a * (x * b))
    rw [mul_assoc]
  rw [h, ← det_dualMap (LinearMap.mulLeft R x)]
  exact LinearMap.det_conj (LinearMap.mulLeft R x).dualMap e.symm

end MathlibExt.TraceDeterminant
