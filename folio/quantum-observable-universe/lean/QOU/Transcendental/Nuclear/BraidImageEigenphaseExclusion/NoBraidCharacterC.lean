import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion.NoLaurentOfSurjectiveNonpos
import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion

/-!
# `BraidImageEigenphaseExclusion`, step 6 of 7: `no_braid_character_C`

Split from `QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 no_braid_character_C
-/

set_option autoImplicit false

namespace QOU.QBeta.BraidImageEigenphase

open Real Polynomial

/-- **Branch 1 is closed for convention C.** -/
theorem no_braid_character_C (P : ℝ[X]) (N : ℕ)
    (heq : ∀ s : ℝ, 1 ≤ s → 2 * Real.cos (alphaOf zC s) = P.eval s / s ^ N) :
    False :=
  no_laurent_of_surjective_nonpos (alphaOf zC) alphaC_surjective_nonpos P N heq

end QOU.QBeta.BraidImageEigenphase
