import Mathlib.LinearAlgebra.Charpoly.BaseChange
import Mathlib.LinearAlgebra.TensorProduct.Pi

/-!
# Extension of scalars of an endomorphism of `ι → R`

For an `R`-algebra `A` and a finite index type `ι`, an endomorphism `f` of `ι → R` extends to an
endomorphism of `ι → A` with the same coordinates: the image of the `i`-th standard vector is
`f (single i 1)` with each coordinate mapped into `A`. The extension is functorial and its
determinant is the image of `det f`. It is the base change `A ⊗[R] (ι → R)`, read through the
canonical isomorphism with `ι → A`.
-/

namespace LinearMap

open TensorProduct

variable {R : Type*} (A : Type*) [CommRing R] [CommRing A] [Algebra R A] {ι : Type*} [Fintype ι]
  [DecidableEq ι]

/-- The extension of scalars of an endomorphism of `ι → R` to `ι → A`. -/
noncomputable def extendPi (f : (ι → R) →ₗ[R] ι → R) : (ι → A) →ₗ[A] ι → A :=
  (piScalarRight R A A ι).conj (f.baseChange A)

theorem extendPi_single (f : (ι → R) →ₗ[R] ι → R) (i : ι) :
    extendPi A f (Pi.single i 1) = fun j => algebraMap R A (f (Pi.single i 1) j) := by
  rw [extendPi, LinearEquiv.conj_apply_apply, piScalarRight_symm_single, baseChange_tmul,
    piScalarRight_apply, piScalarRightHom_tmul]
  funext j
  rw [Algebra.smul_def, mul_one]

theorem extendPi_comp (f g : (ι → R) →ₗ[R] ι → R) :
    extendPi A (f ∘ₗ g) = extendPi A f ∘ₗ extendPi A g := by
  rw [extendPi, extendPi, extendPi, baseChange_comp, LinearEquiv.conj_comp]

theorem extendPi_id : extendPi A (LinearMap.id : (ι → R) →ₗ[R] ι → R) = LinearMap.id := by
  rw [extendPi, baseChange_id, LinearEquiv.conj_id]

/-- The determinant of the extension is the image of the determinant. -/
theorem det_extendPi (f : (ι → R) →ₗ[R] ι → R) :
    LinearMap.det (extendPi A f) = algebraMap R A (LinearMap.det f) := by
  rw [extendPi, LinearEquiv.conj_apply, LinearMap.comp_assoc, LinearMap.det_conj,
    LinearMap.det_baseChange]

end LinearMap
