import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion.NoBraidCharacterC
import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion

/-!
# `BraidImageEigenphaseExclusion`, step 7 of 7: `no_braid_character_D`

Split from `QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 no_braid_character_D
-/

set_option autoImplicit false

namespace QOU.QBeta.BraidImageEigenphase

open Real Polynomial

/-- **Branch 1 is closed for convention D** — the canonical one. -/
theorem no_braid_character_D (P : ℝ[X]) (N : ℕ)
    (heq : ∀ s : ℝ, 1 ≤ s → 2 * Real.cos (alphaOf zD s) = P.eval s / s ^ N) :
    False := by
  refine no_laurent_of_surjective_nonpos (fun t => -(alphaOf zD t))
    alphaD_neg_surjective_nonpos P N ?_
  intro s hs
  rw [Real.cos_neg]
  exact heq s hs

end QOU.QBeta.BraidImageEigenphase
