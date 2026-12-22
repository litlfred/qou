import QOU.BraidsAndKnots.FiniteAssociator
import QOU.Transcendental.BraidsAndKnots.FiniteAssociator.Norm
import QOU.Transcendental.BraidsAndKnots.FiniteAssociator.MapEPi
import QOU.Transcendental.BraidsAndKnots.DrinfeldAssociator

/-!
# The Knizhnik–Zamolodchikov associator on finite-dimensional algebras

Bean `qou-tnz5`. `kz` is the instance over `ℂ` of the algebraic laws of
`QOU/BraidsAndKnots/FiniteAssociator.lean`: the half-twist is `e^{−iπX}` and `Φ` is the KZ
associator, both computed in the norm of `Norm.lean`. Every law is an existing theorem about
`Φ_KZ`. `KzPhi.lean` and `KzHalfTwist.lean` show that the choice of norm does not matter.

Archimedean step: T2 kz

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-/

universe u

namespace QOU.KZ.FiniteAssociator

open QOU.KZ.FuchsianFormal QOU.KZ.KZ4

attribute [local instance] finNormedRing finNormedAlgebra finCompleteSpace

/-- **The Knizhnik–Zamolodchikov associator** on finite-dimensional `ℂ`-algebras.
Admissibility is non-resonance. -/
noncomputable def kz : Associator.{u} ℂ where
  e X := KZHexagon.eπ X
  zero {R} _ _ _ := by simp [KZHexagon.eπ]
  add h := KZHexagonCentral.eπ_add h
  commute h := KZHexagonCentral.commute_eπ h
  map f A := map_eπ f (continuous_algHom f) A
  Adm := fun A => NonResonant A
  adm_of_nonResonant := fun h => h
  Φ := fun A B hA hB => KZPentagon.Φ A B hA hB
  swap_mul := fun A B hA hB => KZShiftPhi.Φ_swap_mul A B hA hB
  zero_left := fun B h0 hB => KZShiftPhi.Φ_zero_left B h0 hB
  shift_right := fun A B z hA hB hBz hzA hzB => KZShiftPhi.Φ_shift_right A B z hA hB hBz hzA hzB
  commute_Φ := fun hA hB hcA hcB => KZHexagonCentral.commute_Φ hA hB hcA hcB
  map_Φ := fun f A B hA hB hfA hfB => KZFunctorial.map_Φ f
    (continuous_algHom f) A B hA hB hfA hfB
  pentagon := fun t h h12 h23 h34 h123 h234 h1213 h2434 h2324 h1323 =>
    KZShiftPhi.pentagon_drinfeld t h h12 h23 h34 h123 h234 h1213 h2434 h2324 h1323
  hexagon := fun A B C' hA hB hC' hC hTA hTB hTC =>
    KZHexagonCentral.hexagon_central A B C' hA hB hC' hC hTA hTB hTC

end QOU.KZ.FiniteAssociator
