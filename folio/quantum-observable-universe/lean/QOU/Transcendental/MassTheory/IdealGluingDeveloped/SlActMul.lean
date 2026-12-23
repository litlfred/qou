import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Defs

/-!
# The action of `SL(2, ℂ)` on `ℍ³`: `slAct_mul`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `slAct_mul`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- `SL(2, ℂ)` acts on `ℍ³`. -/
theorem slAct_mul (g h : SL2C) (y : ↥(upperHalf : Set (Fin 3 → ℝ))) :
    slAct (g * h) y = slAct g (slAct h y) := Subtype.ext (poincareExt_mul_SL g h y.2)

end QOU.Archimedean.IdealPoincareGlobalStep
