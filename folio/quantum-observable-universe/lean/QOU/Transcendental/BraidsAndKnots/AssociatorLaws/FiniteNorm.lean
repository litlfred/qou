import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# A complete algebra norm on a finite-dimensional `ℂ`-algebra

Bean `qou-tnz5`. A finite-dimensional `ℂ`-algebra `R` acts faithfully on itself by left
multiplication. In coordinates this embeds `R` in the bounded operators on `ℂⁿ`, and the operator
norm restricts to a complete algebra norm. The ring and algebra structures are the given ones,
definitionally. The norm is a definition and not a global instance.

Archimedean step: T2 finCompleteSpace

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe u

namespace QOU.KZ.AssociatorLaws

variable (R : Type u) [Ring R] [Algebra ℂ R] [Module.Finite ℂ R]

/-- The left regular representation, as bounded operators on `ℂⁿ`. -/
noncomputable def regRep : R →ₐ[ℂ]
    ((Fin (Module.finrank ℂ R) → ℂ) →L[ℂ] (Fin (Module.finrank ℂ R) → ℂ)) :=
  ((Module.End.toContinuousLinearMap (Fin (Module.finrank ℂ R) → ℂ)).toAlgHom.comp
    ((Module.finBasis ℂ R).equivFun.algConj ℂ).toAlgHom).comp (Algebra.lmul ℂ R)

theorem regRep_injective : Function.Injective (regRep R) := by
  intro x y h
  have h' := ((Module.finBasis ℂ R).equivFun.algConj ℂ).injective
    ((Module.End.toContinuousLinearMap (Fin (Module.finrank ℂ R) → ℂ)).injective h)
  simpa using LinearMap.congr_fun h' 1

/-- The norm of `R` through its left regular representation. -/
noncomputable abbrev finNormedRing : NormedRing R :=
  NormedRing.induced R _ (regRep R) (regRep_injective R)

/-- The norm is a `ℂ`-algebra norm for the given algebra structure. -/
noncomputable abbrev finNormedAlgebra :
    @NormedAlgebra ℂ R _ (finNormedRing R).toSeminormedRing :=
  letI := finNormedRing R
  NormedAlgebra.induced ℂ R _ (regRep R)

theorem finCompleteSpace :
    @CompleteSpace R (finNormedRing R).toPseudoMetricSpace.toUniformSpace :=
  letI := finNormedRing R
  letI := finNormedAlgebra R
  FiniteDimensional.complete ℂ R

end QOU.KZ.AssociatorLaws
