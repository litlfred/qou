import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# `ThreeDividesKBreaks`, step 1 of 8: `two_cos_recursion`

Split from `QOU.Transcendental.MassTheory.ThreeDividesKBreaks` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ThreeDividesKBreaks.lean`.

Archimedean step: T1 two_cos_recursion
-/

namespace QOU.Mass.ThreeDividesKBreaks

open Real

/-! ### 1. The recursion behind `χ_k = 2 cos(k·θ)` -/

/-- **The Chebyshev recursion for `2 cos(k·θ)`.**

`V` is `2×2` with `det V = 1` and `tr V = −1 − x`, so Cayley–Hamilton gives
`χ_{k+2} = (tr V)·χ_{k+1} − χ_k`. The trace sequence `2 cos(k·θ)` satisfies the
same recursion with `2 cos θ = tr V`, which is what identifies the two — and it
is why one cosine can replace the ten separate polynomial identities that
`GammaGammaSelectionTen` carries. -/
theorem two_cos_recursion (θ : ℝ) (k : ℕ) :
    2 * cos ((k + 2) * θ)
      = (2 * cos θ) * (2 * cos ((k + 1) * θ)) - 2 * cos (k * θ) := by
  have h : ((k : ℝ) + 2) * θ = ((k + 1) * θ) + θ := by ring
  have h' : (k : ℝ) * θ = ((k + 1) * θ) - θ := by ring
  rw [h, h', Real.cos_add, Real.cos_sub]
  ring

/-! ### 2. The residue split — where the `3 ∣ k` pattern comes from, and what
becomes of it once `δ > 0` -/

end QOU.Mass.ThreeDividesKBreaks
