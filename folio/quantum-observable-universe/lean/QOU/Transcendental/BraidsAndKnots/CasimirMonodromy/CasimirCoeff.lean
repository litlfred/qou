import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirModule
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HasSumRep

/-!
# The coefficients of the formal monodromy on a finite-dimensional module

`casimirCoeff hx j n` is the coefficient of `hⁿ` in the formal monodromy of `σ_j` on a finite-dimensional `𝔤𝔩_{m+1}`-module.

`hasSum_casimirCoeff`: the numerical monodromy is `Σ_n κⁿ casimirCoeff n`. It is stated for every linear functional, so no norm occurs.

Archimedean step: T3 `hasSum_casimirCoeff`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m : ℕ} {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}

/-- The coefficient of `hⁿ` in the formal monodromy of `σ_j`. -/
noncomputable def casimirCoeff (hx : GLRelations x) (j : Fin m) (n : ℕ) : Module.End ℂ V :=
  PowerSeries.coeff n ((casimirFormalRep hx (σ j) : (PowerSeries (Module.End ℂ V))ˣ) : PowerSeries (Module.End ℂ V))

/-- A linear functional on a finite-dimensional algebra, applied to the series of the monodromy. -/
theorem hasSum_apply {A : Type*} [Ring A] [Algebra ℂ A] [Module.Finite ℂ A] (D : BraidedResidues m A) (κ : ℂ) (j : Fin m) (φ : A →ₗ[ℂ] ℂ) :
    HasSum (fun n => κ ^ n * φ (PowerSeries.coeff n ((D.formalRep (σ j) : (PowerSeries A)ˣ) : PowerSeries A))) (φ (D.monodromyRep κ (σ j) : A)) := by
  have h1 := (D.hasSum_formalRep κ j).map φ.toAddMonoidHom (LinearMap.continuous_of_finiteDimensional φ)
  refine h1.congr_fun fun n => ?_
  exact ((φ.map_smul _ _).trans (smul_eq_mul _ _)).symm

theorem hasSum_casimirCoeff (hx : GLRelations x) (j : Fin m) (κ : ℂ) (φ : Module.End ℂ V →ₗ[ℂ] ℂ) :
    HasSum (fun n => κ ^ n * φ (casimirCoeff hx j n)) (φ (casimirRep hx κ (σ j) : Module.End ℂ V)) :=
  hasSum_apply (casimirBraided hx) κ j φ

end KZHolonomy
