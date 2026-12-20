import QOU.Transcendental.BraidsAndKnots.DrinfeldAssociator.KzPhi
import QOU.Transcendental.BraidsAndKnots.DrinfeldAssociator

/-!
# `DrinfeldAssociator`, step 3 of 3: `kz_ΦN`

Split from `QOU.Transcendental.BraidsAndKnots.DrinfeldAssociator` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.DrinfeldAssociator`. Names and namespaces are unchanged.

Archimedean step: `kz_ΦN`
-/

set_option autoImplicit false

universe u
namespace QOU.KZ.DrinfeldAssociator
open QOU.KZ.FuchsianFormal QOU.KZ.KZ4 QOU.KZ.KZHexagon

/-- For the KZ associator, `ΦN` is `Φ_KZ`. -/
theorem kz_ΦN {R : Type u} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R] (A B : R)
    (hA : NonResonant A) (hB : NonResonant B) : kz.ΦN A B hA hB = KZPentagon.Φ A B hA hB := rfl

end QOU.KZ.DrinfeldAssociator


