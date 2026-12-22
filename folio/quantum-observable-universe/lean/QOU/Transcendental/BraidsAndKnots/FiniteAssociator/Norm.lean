import QOU.Transcendental.BraidsAndKnots.KZHexagon
import Mathlib.Analysis.Matrix
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# A complete algebra norm on a finite-dimensional `ℂ`-algebra

Bean `qou-tnz5`. A finite-dimensional `ℂ`-algebra `R` acts faithfully on itself by left
multiplication. Pulling back the operator norm of `End_ℂ(R)`, written in a basis of `R`, gives a
submultiplicative norm for which `R` is complete. The ring and algebra structures are the given
ones, definitionally, so the Knizhnik–Zamolodchikov results for complete normed algebras apply to
`R`. The norm is a definition and not a global instance.

`continuous_algHom`: every algebra map from a finite-dimensional normed algebra is continuous.

Archimedean step: T2 finNormedRing

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe u

namespace QOU.KZ.FiniteAssociator

section Norm

variable (R : Type u) [Ring R] [Algebra ℂ R] [Module.Finite ℂ R]

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- The left regular representation in a basis. -/
noncomputable abbrev regRep :
    R →ₐ[ℂ] Matrix (Fin (Module.finrank ℂ R)) (Fin (Module.finrank ℂ R)) ℂ :=
  Algebra.leftMulMatrix (Module.finBasis ℂ R)

/-- The norm of `R` through its left regular representation. -/
noncomputable abbrev finNormedRing : NormedRing R :=
  NormedRing.induced R _ (regRep R) (Algebra.leftMulMatrix_injective _)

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

end Norm

/-- An algebra map out of a finite-dimensional normed algebra is continuous. -/
theorem continuous_algHom {R S : Type u} [NormedRing R] [NormedAlgebra ℂ R] [Module.Finite ℂ R]
    [NormedRing S] [NormedAlgebra ℂ S] (f : R →ₐ[ℂ] S) : Continuous f :=
  LinearMap.continuous_of_finiteDimensional f.toLinearMap

end QOU.KZ.FiniteAssociator
