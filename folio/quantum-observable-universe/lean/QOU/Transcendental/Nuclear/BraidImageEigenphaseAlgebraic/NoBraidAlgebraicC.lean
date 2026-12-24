import QOU.Transcendental.Nuclear.BraidImageEigenphaseAlgebraic.NoLaurentOfAlgebraic
import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion
import QOU.Transcendental.Nuclear.BraidImageEigenphaseExclusion.NoBraidCharacterD
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import QOU.Core.BraidImageEigenphaseAlgebraic

/-!
# `BraidImageEigenphaseAlgebraic`, step 3 of 4: `no_braid_algebraic_C`

Split from `QOU.Transcendental.Nuclear.BraidImageEigenphaseAlgebraic` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 no_braid_algebraic_C
-/

set_option autoImplicit false


namespace QOU.QBeta.BraidImageEigenphase

open Real Polynomial


/-! ## §3 — the two conventions -/

/-- **Branch 1 is closed for convention C, algebraic case included.** -/
theorem no_braid_algebraic_C (p : ℕ → ℝ[X]) (d j₀ : ℕ) (hj₀ : j₀ ≤ d)
    (hne : p j₀ ≠ 0)
    (heq : ∀ s : ℝ, 1 ≤ s →
      ∑ j ∈ Finset.range (d + 1),
        (p j).eval s * (2 * Real.cos (alphaOf zC s)) ^ j = 0) :
    False :=
  hne (coeffs_zero_of_surjective_nonpos _ alphaC_surjective_nonpos p d heq j₀ hj₀)


end QOU.QBeta.BraidImageEigenphase
