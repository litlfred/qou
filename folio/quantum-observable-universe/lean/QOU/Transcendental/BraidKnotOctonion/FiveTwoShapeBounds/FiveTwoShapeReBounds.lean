import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.EdgeTwo
import QOU.Core.FiveTwoShapeRoot

/-!
# `FiveTwoShapeBounds`, step 4 of 6: `fiveTwoShape_re_bounds`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoShape_re_bounds
-/

namespace QOU.Knot.FiveTwoShapeBounds
open QOU.Knot.FiveTwoVolume

/-! ## §3 — Numeric brackets

Everything below follows from §1 and §2 by monotonicity. The margins are deliberately
loose: the consumer (`VOL_4_1 < VOL_5_2`) has 34 % headroom, so there is no reason to
chase digits — and chasing them is what made item 2 of `qou-f8lit` infeasible. -/

/-- `31/40 < Re(y₁) < 4/5`. -/
theorem fiveTwoShape_re_bounds :
    (31 / 40 : ℝ) < fiveTwoShape.re ∧ fiveTwoShape.re < (4 / 5 : ℝ) := by
  have hlo := fiveTwoRootData.two_lt_five_t
  have hhi := fiveTwoRootData.twenty_t_lt_nine
  dsimp only [fiveTwoRootData] at hlo hhi
  rw [fiveTwoShape_re]
  exact ⟨by linarith, by linarith⟩
end QOU.Knot.FiveTwoShapeBounds
