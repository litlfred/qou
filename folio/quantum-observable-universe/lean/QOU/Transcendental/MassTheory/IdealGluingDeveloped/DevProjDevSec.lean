import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Defs

/-!
# The developed space of an ideal gluing: `devProj_devSec`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `devProj_devSec`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- The projection of a developed point of a tetrahedron is the point itself. -/
theorem devProj_devSec {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions)
    {i : Fin n} {h : SL2C} (hr : Reach D.toGluing D.pair 0 i h) (p : ClosedTet D i) :
    devProj hC (devSec hr p) = Quot.mk _ ⟨i, p⟩ :=
  congrArg (Quot.mk _) (Sigma.ext rfl (heq_of_eq (Subtype.ext (Subtype.ext
    (poincareExt_inv_apply h p.1.2)))))

end QOU.Archimedean.IdealPoincareGlobalStep
