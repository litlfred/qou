import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune
import QOU.Core.TwistFillingQr
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Core.TwistFillingQuadratic

/-!
# `TwistFillingHornPrune`, step 2 of 4: `deficit_pos_of_nzDeficit`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingHornPrune.lean`, which holds step 1.

Archimedean step: T2 deficit_pos_of_nzDeficit
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingHornPrune
open Real QOU.Core.TwistFillingQuadratic

/-- The deficit is positive once `Q > C/π²`. -/
theorem deficit_pos_of_nzDeficit {V : ℤ → ℝ} {Vinf C Q₀ : ℝ} (h : NZDeficit V Vinf C Q₀)
    {n : ℤ} (hn : n ≠ 0) (hQ : Q₀ ≤ Qr n) (hC : C < π ^ 2 * Qr n) : V n < Vinf := by
  have hq := Qr_pos n hn
  have h1 := (abs_le.mp (h n hn hQ)).1
  have key : C / Qr n ^ 2 < π ^ 2 / Qr n := by
    rw [div_lt_div_iff₀ (by positivity) hq]
    nlinarith
  linarith

end QOU.Transcendental.TwistFillingHornPrune
