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

/-! ## §2b — The bridge to the Core root data

`QOU.Core.FiveTwoShapeRoot` restates the shape through its cubic and a formal square root
`s` of `3t² − 4t + 8`, over any ordered commutative ring. This is the one place where that
root is realised: `s := Real.sqrt (…)`, with `s ^ 2 = …` from `Real.sq_sqrt`. With
`fiveTwoShape_re`/`fiveTwoShape_im`, `y₁ = (2 − t)/2 + (s/2)·i` for this data. -/

/-- **The bridge**: the 5₂ root data realised in `ℝ`, `t := realRoot`,
`s := √(3t² − 4t + 8)`. -/
noncomputable def fiveTwoRootData : QOU.Core.FiveTwoShapeRoot.RootData ℝ where
  t := realRoot
  s := Real.sqrt (3 * realRoot ^ 2 - 4 * realRoot + 8)
  cubic := realRoot_cubic
  t_pos := realRoot_pos
  t_lt_one := realRoot_lt_one
  s_nonneg := Real.sqrt_nonneg _
  s_sq := Real.sq_sqrt (by nlinarith [sq_nonneg (3 * realRoot - 2)])

/-! ## §3 — Numeric brackets

Everything below follows from §1 and §2 by monotonicity. The margins are deliberately
loose: the consumer (`VOL_4_1 < VOL_5_2`) has 34 % headroom, so there is no reason to
chase digits — and chasing them is what made item 2 of `qou-f8lit` infeasible. -/

/-- `31/40 < Re(y₁) < 4/5`. -/
theorem fiveTwoShape_re_bounds :
    (31 / 40 : ℝ) < fiveTwoShape.re ∧ fiveTwoShape.re < (4 / 5 : ℝ) := by
  rw [fiveTwoShape_re]
  constructor
  · linarith [realRoot_lt]
  · linarith [realRoot_gt]
end QOU.Knot.FiveTwoShapeBounds
