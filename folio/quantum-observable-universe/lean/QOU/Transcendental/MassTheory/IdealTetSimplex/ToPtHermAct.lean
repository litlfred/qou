import QOU.Transcendental.MassTheory.IdealTetSimplex.LiftToPt
import QOU.Transcendental.MassTheory.IdealTetSimplex.ToPtSmulLift
import QOU.Transcendental.MassTheory.IdealTetSimplex.ToPtMem

/-!
# Ideal tetrahedra as simplices: `toPt_hermAct`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `toPt_hermAct`
-/

set_option autoImplicit false

namespace QOU.Core.HermitianCone

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.UnitSphereInversion

/-- `toPt` carries the action on Hermitian matrices to the Poincaré extension. -/
theorem toPt_hermAct (g : SL2C) {X : ℝ × ℂ × ℝ} (hQ : 0 < Q X) (hc : 0 < X.2.2) :
    toPt (hermAct (ent (ofSL g)) X) = poincareExt g (toPt X) := by
  have hm := toPt_mem hQ hc
  obtain ⟨N, hN, h⟩ := hermAct_lift g hm
  have hX : X = X.2.2 • lift (toPt X) := by rw [lift_toPt hQ.le hc.ne', smul_inv_smul₀ hc.ne']
  conv_lhs => rw [hX, hermAct_smul, h, smul_smul]
  exact toPt_smul_lift (mul_pos hc hN) (poincareExt_mapsTo g.2 hm)

end QOU.Core.HermitianCone
