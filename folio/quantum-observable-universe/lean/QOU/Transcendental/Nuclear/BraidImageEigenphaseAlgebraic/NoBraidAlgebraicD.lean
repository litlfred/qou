import QOU.Transcendental.Nuclear.BraidImageEigenphaseAlgebraic.NoBraidAlgebraicC
import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion
import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion.NoBraidCharacterD
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import QOU.Core.BraidImageEigenphaseAlgebraic

/-!
# `BraidImageEigenphaseAlgebraic`, step 4 of 4: `no_braid_algebraic_D`

Split from `QOU.Transcendental.Nuclear.BraidImageEigenphaseAlgebraic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 no_braid_algebraic_D
-/

set_option autoImplicit false


namespace QOU.QBeta.BraidImageEigenphase

open Real Polynomial


/-- **Branch 1 is closed for convention D — the canonical one — algebraic case
included.**  `cos` is even, so the negated phase carries the argument. -/
theorem no_braid_algebraic_D (p : ℕ → ℝ[X]) (d j₀ : ℕ) (hj₀ : j₀ ≤ d)
    (hne : p j₀ ≠ 0)
    (heq : ∀ s : ℝ, 1 ≤ s →
      ∑ j ∈ Finset.range (d + 1),
        (p j).eval s * (2 * Real.cos (alphaOf zD s)) ^ j = 0) :
    False := by
  refine hne (coeffs_zero_of_surjective_nonpos (fun t => -(alphaOf zD t))
    alphaD_neg_surjective_nonpos p d ?_ j₀ hj₀)
  intro s hs
  simpa [Real.cos_neg] using heq s hs


end QOU.QBeta.BraidImageEigenphase
