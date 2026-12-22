import QOU.BraidsAndKnots.InterNucleonChannelColorTube
import QOU.Transcendental.BraidsAndKnots.BringFiberActionInstance
import QOU.Transcendental.BraidsAndKnots.BringFiberActionInstance.ReebCosDimSqWeightedSumZero

/-!
# Transcendental companion for `QOU.BraidsAndKnots.InterNucleonChannelColorTube`

Isolates the `ℝ` `arccos((1 + √5) / 6)` fiber-angle identity of the icosahedral
`BringFiberAction` instance behind `QOU/Transcendental/` (bean `qou-dk7p`), keeping
`QOU.BraidsAndKnots.InterNucleonChannelColorTube` and its downstream consumers
(`CFromColorFlavorSwap`, `ColourTubeMirrorReading`) untainted.
-/

namespace QOU.BraidsAndKnots

/-- **The color-sheet fiber rotation is the icosahedral Reeb phase.**  Under
    the discharged `bringFiberAction_icosahedral` instance, the T₁ (color
    sheet) fiber rotation angle is pinned to `arccos((1+√5)/6) = arccos(φ/3)`
    — the concrete SO(3)-fiber datum over Bring that the conjectural weight
    tensor `W_{c₁c₂}` must derive from. -/
theorem colorSheet_fiber_rotation_angle :
    (bringFiberAction_icosahedral.irrepToRotation A5Irrep.T₁).asSO3.angle
      = Real.arccos ((1 + Real.sqrt 5) / 6) := rfl

end QOU.BraidsAndKnots
