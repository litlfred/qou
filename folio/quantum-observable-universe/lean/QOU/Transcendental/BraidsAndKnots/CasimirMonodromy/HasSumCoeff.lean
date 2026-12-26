import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirCoeff

/-!
# The coefficients of the formal Casimir monodromy sum to the monodromy

`hasSum_casimirCoeff`: a linear functional of the monodromy of `σ_j` is the sum of the power series of its values on the coefficients.

Archimedean step: T3 `hasSum_casimirCoeff`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m : ℕ} {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}

theorem hasSum_casimirCoeff (hx : GLRelations x) (j : Fin m) (κ : ℂ) (φ : Module.End ℂ V →ₗ[ℂ] ℂ) :
    HasSum (fun n => κ ^ n * φ (casimirCoeff hx j n)) (φ (casimirRep hx κ (σ j) : Module.End ℂ V)) :=
  hasSum_apply (casimirBraided hx) κ j φ

end KZHolonomy
