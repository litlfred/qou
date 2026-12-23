import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Analysis.Normed.Operator.NormedSpace
import Mathlib.Analysis.Complex.Basic

/-!
# A finite-dimensional complex algebra has a complete algebra norm

Bean `qou-tnz5`. `finNorm B` is the operator norm of the left multiplications in a basis. The ring and
algebra structures are the given ones.

Archimedean step: T3 finNorm
-/

namespace QOU.KZ.FiniteAlgebra

variable (B : Type*) [Ring B] [Algebra ℂ B] [Module.Finite ℂ B]

/-- The left multiplications, as operators on `ℂ^n`. -/
noncomputable def leftMul :
    B →ₐ[ℂ] ((Fin (Module.finrank ℂ B) → ℂ) →L[ℂ] (Fin (Module.finrank ℂ B) → ℂ)) :=
  ((Module.End.toContinuousLinearMap (𝕜 := ℂ) (Fin (Module.finrank ℂ B) → ℂ)).toAlgHom.comp
    ((Module.finBasis ℂ B).equivFun.algConj ℂ).toAlgHom).comp (Algebra.lmul ℂ B)

lemma leftMul_injective : Function.Injective (leftMul B) :=
  ((Module.End.toContinuousLinearMap (𝕜 := ℂ) _).injective.comp
    ((Module.finBasis ℂ B).equivFun.algConj ℂ).injective).comp Algebra.lmul_injective

/-- The norm. -/
noncomputable abbrev finNorm : NormedRing B :=
  NormedRing.induced B _ (leftMul B) (leftMul_injective B)

/-- The norm is an algebra norm. -/
noncomputable abbrev finAlg : @NormedAlgebra ℂ B _ (finNorm B).toSeminormedRing :=
  NormedAlgebra.induced ℂ B _ (leftMul B)

end QOU.KZ.FiniteAlgebra
