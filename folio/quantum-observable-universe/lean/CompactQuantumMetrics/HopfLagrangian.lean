import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.CategoryTheory.Monoidal.Hopf_

/-!
# The categorical Lagrangian of a Hopf object with an integral

For a Hopf object `A` in an `R`-linear braided category, a map `I : A ⟶ ∅`, a map `∇ : A ⟶ A ⊗ Ω`, an interior product
`ι : Ω ⟶ A`, an endomorphism `N` of `A`, a unit `q` and a state `ψ : ∅ ⟶ A`, the costate, the Dirac operator and the
Lagrangian are the maps given by the formulas of the paper. No Frobenius form and no invariance of `I` is used.

`QOU.CategoricalLagrangian` (`QOU/Core/QDifferentialGeometry.lean`) is the version for a Frobenius object.

LaTeX: `prop:categorical-lagrangian-exists`.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory MonObj

namespace QOU.HopfLagrangian

universe u v w

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [Preadditive C] [Linear R C] (A : C) [HopfObj A]

/-- The adjoint section `ψ*(a) = I(S(ψ) a)` of a state. -/
def adjointSection (I : A ⟶ 𝟙_ C) (ψ : 𝟙_ C ⟶ A) : A ⟶ 𝟙_ C :=
  (λ_ A).inv ≫ ((ψ ≫ HopfObj.antipode) ▷ A) ≫ μ[A] ≫ I

/-- The Dirac operator `q⁻¹ N + (1 - q⁻¹) P` with `P = μ ∘ (1 ⊗ ι) ∘ ∇`. -/
def dirac {Ω : C} (nabla : A ⟶ A ⊗ Ω) (iota : Ω ⟶ A) (N : A ⟶ A) (q : Rˣ) : A ⟶ A :=
  ((q⁻¹ : Rˣ) : R) • N + (1 - ((q⁻¹ : Rˣ) : R)) • (nabla ≫ (A ◁ iota) ≫ μ[A])

/-- **Existence of the categorical Lagrangian** `𝒟² + ψ* ⊗ 𝒟ψ`, as an endomorphism of `A`. -/
theorem exists_lagrangian (I : A ⟶ 𝟙_ C) {Ω : C} (nabla : A ⟶ A ⊗ Ω) (iota : Ω ⟶ A) (N : A ⟶ A) (q : Rˣ)
    (ψ : 𝟙_ C ⟶ A) :
    ∃! L : A ⟶ A, L = (dirac A nabla iota N q ≫ dirac A nabla iota N q +
      adjointSection A I ψ ≫ ψ ≫ dirac A nabla iota N q : A ⟶ A) :=
  ⟨_, rfl, fun _ h => h⟩

end QOU.HopfLagrangian
