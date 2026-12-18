import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune.DeficitPosOfNzDeficit
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune
import QOU.Core.TwistFillingQr
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Core.TwistFillingQuadratic

/-!
# `TwistFillingHornPrune`, step 3 of 4: `nzQ_le_of_vol_le`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingHornPrune.lean`, which holds step 1.

Archimedean step: T2 nzQ_le_of_vol_le
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingHornPrune
open Real QOU.Core.TwistFillingQuadratic

/-- **Census pruning.** A twist knot of volume at most `V* < V∞` has
`Q(1, n) ≤ (π² + C/Q₀)/(V∞ − V*)`. -/
theorem nzQ_le_of_vol_le {V : ℤ → ℝ} {Vinf C Q₀ Vstar : ℝ} (h : NZDeficit V Vinf C Q₀)
    (hQ₀ : 0 < Q₀) (hC : 0 ≤ C) {n : ℤ} (hn : n ≠ 0) (hQ : Q₀ ≤ Qr n)
    (hV : V n ≤ Vstar) (hstar : Vstar < Vinf) :
    Qr n ≤ (π ^ 2 + C / Q₀) / (Vinf - Vstar) := by
  have hq := Qr_pos n hn
  have h2 := (abs_le.mp (h n hn hQ)).2
  have hCQ : C / Qr n ^ 2 ≤ (C / Q₀) / Qr n := by
    rw [div_div, pow_two]
    apply div_le_div_of_nonneg_left hC (by positivity)
    exact mul_le_mul_of_nonneg_right hQ hq.le
  have hdef : Vinf - Vstar ≤ (π ^ 2 + C / Q₀) / Qr n := by
    rw [add_div]; linarith
  have hpos : 0 < Vinf - Vstar := by linarith
  rw [le_div_iff₀ hpos]
  rw [le_div_iff₀ hq] at hdef
  linarith

end QOU.Transcendental.TwistFillingHornPrune
