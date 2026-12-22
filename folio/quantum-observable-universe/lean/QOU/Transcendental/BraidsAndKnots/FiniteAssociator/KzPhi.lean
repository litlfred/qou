import QOU.Transcendental.BraidsAndKnots.FiniteAssociator.Kz

/-!
# `FiniteAssociator.kz` agrees with `Φ_KZ` for every complete norm

Bean `qou-tnz5`. The norm used to build `FiniteAssociator.kz` does not matter: the identity map
between two complete algebra norms on a finite-dimensional algebra is a continuous algebra map.

Archimedean step: T2 kz_Φ

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe u

namespace QOU.KZ.FiniteAssociator

open QOU.KZ.FuchsianFormal

/-- `Φ` of the instance `kz` is the KZ associator of any complete algebra norm on `R`. -/
theorem kz_Φ (R : Type u) [i₁ : NormedRing R] [i₂ : NormedAlgebra ℂ R]
    [i₃ : CompleteSpace R] [Module.Finite ℂ R] (A B : R) (hA : NonResonant A)
    (hB : NonResonant B) : kz.Φ A B hA hB = KZPentagon.Φ A B hA hB :=
  @KZFunctorial.map_Φ R R (finNormedRing R) (finNormedAlgebra R) (finCompleteSpace R) i₁ i₂ i₃
    (AlgHom.id ℂ R)
    (@continuous_algHom R R (finNormedRing R) (finNormedAlgebra R) _ i₁ i₂ (AlgHom.id ℂ R))
    A B hA hB hA hB

end QOU.KZ.FiniteAssociator
