import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevProjEqIff
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevPtEqIff
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevProjDevSec

/-!
# The developed space of an ideal gluing: `exists_devSec_eq`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `exists_devSec_eq`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Every point over a point `p` of the tetrahedron `i` lies on a developed copy of `i`**, at the
point `p` of that copy. -/
theorem exists_devSec_eq {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions)
    {i : Fin n} (p : ClosedTet D i) (a : DevSpace D) (ha : devProj hC a = Quot.mk _ ⟨i, p⟩) :
    ∃ (h : SL2C) (hr : Reach D.toGluing D.pair 0 i h), devSec hr p = a := by
  obtain ⟨h, hr⟩ := hC.connected i
  obtain ⟨γ, hγ, rfl⟩ := (devProj_eq_iff hC (devSec hr p) a).1 ((devProj_devSec hC hr p).trans ha.symm)
  refine ⟨γ * h, hγ.trans hr, (devPt_eq_iff _ _).2 ⟨Subtype.ext ?_, Relation.EqvGen.refl _⟩⟩
  exact poincareExt_mul_SL _ _ p.1.2

end QOU.Archimedean.IdealPoincareGlobalStep
