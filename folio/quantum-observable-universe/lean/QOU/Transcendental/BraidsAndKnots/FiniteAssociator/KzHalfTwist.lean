import QOU.Transcendental.BraidsAndKnots.FiniteAssociator.Kz

/-!
# The half-twist of `FiniteAssociator.kz` is `e^{−iπX}` for every complete norm

Bean `qou-tnz5`. The norm used to build `FiniteAssociator.kz` does not matter: the identity map
between two complete algebra norms on a finite-dimensional algebra is a continuous algebra map.

Archimedean step: T2 kz_e

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe u

namespace QOU.KZ.FiniteAssociator

open QOU.KZ.FuchsianFormal

/-- The half-twist of the instance `kz` is `e^{−iπX}` in any complete algebra norm on `R`. -/
theorem kz_e (R : Type u) [i₁ : NormedRing R] [i₂ : NormedAlgebra ℂ R]
    [i₃ : CompleteSpace R] [Module.Finite ℂ R] (A : R) :
    kz.e A = KZHexagon.eπ A :=
  @map_eπ R R (finNormedRing R) (finNormedAlgebra R) (finCompleteSpace R) i₁ i₂ i₃
    (AlgHom.id ℂ R)
    (@continuous_algHom R R (finNormedRing R) (finNormedAlgebra R) _ i₁ i₂ (AlgHom.id ℂ R)) A

end QOU.KZ.FiniteAssociator
