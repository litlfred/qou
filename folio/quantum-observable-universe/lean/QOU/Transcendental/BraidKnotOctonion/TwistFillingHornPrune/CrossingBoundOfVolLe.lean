import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune.NzQLeOfVolLe
import QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune
import QOU.Core.TwistFillingQr
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Core.TwistFillingQuadratic

/-!
# `TwistFillingHornPrune`, step 4 of 4: `crossing_bound_of_vol_le`

Split from `QOU.Transcendental.BraidKnotOctonion.TwistFillingHornPrune` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `TwistFillingHornPrune.lean`, which holds step 1.

Archimedean step: T2 crossing_bound_of_vol_le
-/

set_option autoImplicit false
namespace QOU.Transcendental.TwistFillingHornPrune
open Real QOU.Core.TwistFillingQuadratic

/-- Pruning in the crossing number: with `Q = ((2c−3)²+1)/4`, a twist knot of volume `≤ V*`
has `(2c − 3)² + 1 ≤ 4(π² + C/Q₀)/(V∞ − V*)`. -/
theorem crossing_bound_of_vol_le {V : ℤ → ℝ} {Vinf C Q₀ Vstar : ℝ}
    (h : NZDeficit V Vinf C Q₀) (hQ₀ : 0 < Q₀) (hC : 0 ≤ C) {n : ℤ} (hn : n ≠ 0)
    (hQ : Q₀ ≤ Qr n) (hV : V n ≤ Vstar) (hstar : Vstar < Vinf) :
    ((2 * crossing n - 3 : ℤ) : ℝ) ^ 2 + 1 ≤ 4 * ((π ^ 2 + C / Q₀) / (Vinf - Vstar)) := by
  have := nzQ_le_of_vol_le h hQ₀ hC hn hQ hV hstar
  unfold Qr at this
  rw [nzQ_twist n hn] at this
  unfold qOfCrossing at this
  push_cast at this ⊢
  linarith

end QOU.Transcendental.TwistFillingHornPrune
