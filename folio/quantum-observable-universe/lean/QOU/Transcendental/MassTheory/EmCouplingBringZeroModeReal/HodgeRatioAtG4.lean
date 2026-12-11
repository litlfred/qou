import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.MassTheory.EmCouplingBringZeroMode

/-!
# `EmCouplingBringZeroModeReal`, step 1 of 6: `hodgeRatio_at_g4`

Split from `QOU.Transcendental.MassTheory.EmCouplingBringZeroModeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `EmCouplingBringZeroModeReal.lean`.

Archimedean step: T1 hodgeRatio_at_g4
-/

set_option autoImplicit false
namespace QOU.Archimedean

/-- Carrier for the additive Bring zero-mode contribution at `g = 4`: `2/(3π)`. -/
-- Ref: [leitner2026] prop:em-coupling-bring-zero-mode
noncomputable def bringZeroModeValue : ℝ := 2 / (3 * Real.pi)

/-- Genus-Hodge form `2g / (4π(g - 1))` on `ℝ`. -/
-- Ref: [leitner2026] prop:em-coupling-bring-zero-mode
noncomputable def hodgeRatio (g : ℝ) : ℝ := 2 * g / (4 * Real.pi * (g - 1))

theorem hodgeRatio_at_g4 : hodgeRatio 4 = bringZeroModeValue :=
  hodgeRatioP_at_g4 Real.pi_ne_zero

end QOU.Archimedean
