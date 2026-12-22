import QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal.AmplitudeSecond
import BraidKnotOctonion.KeystoneLRModulusFold
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `KeystoneLRAmplitudeReal`, step 7 of 11: `sin_sq_three_pi_div_five`

Split from `QOU.Transcendental.BraidKnotOctonion.KeystoneLRAmplitudeReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sin_sq_three_pi_div_five
-/

namespace QOU.BraidKnot.KeystoneLRAmplitudeReal
open Real

/-! ## The colored amplitude at the remaining Ê₈ nodes (first flat connection)

The colored Lawrence–Rozansky amplitude at node `λ` (mark `α`) is
`A_m(α) = (2/√5)·sin(αmπ/5)`, factoring as `|A_m(α)| = |A_m(1)|·|[α]_{ζ^m}|` with
the color character `[α]_{ζ¹} = sin(απ/5)/sin(π/5)` (= the Chebyshev-folded
quantum integer `qi φ α`, `φ = (1+√5)/2`).  At `m = 1` the node's `sin²(απ/5)`
reduces by the reflection `sin(π − x) = sin x` to one of the two vacuum values:
`α ∈ {1,4}` (marks with `[α] = 1`) → `(10−2√5)/16`; `α ∈ {2,3}`
(marks with `[α] = φ`) → `(10+2√5)/16`; `α = 5` → `0`.  So the full colored
amplitude closes at every Ê₈ node from the two `sin²` values already proved. -/

/-- `sin²(3π/5) = (10 + 2√5)/16` — by reflection `sin(3π/5) = sin(2π/5)`
(the mark-3 node, `[3] = φ`). -/
theorem sin_sq_three_pi_div_five :
    Real.sin (3 * π / 5) ^ 2 = (10 + 2 * Real.sqrt 5) / 16 := by
  have h : (3 : ℝ) * π / 5 = π - 2 * π / 5 := by ring
  rw [h, Real.sin_pi_sub]; exact sin_sq_two_pi_div_five
end QOU.BraidKnot.KeystoneLRAmplitudeReal
