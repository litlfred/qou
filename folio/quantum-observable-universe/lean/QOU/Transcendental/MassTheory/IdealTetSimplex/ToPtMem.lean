import QOU.Transcendental.MassTheory.IdealTetSimplex.ToPt

/-!
# Ideal tetrahedra as simplices: `toPt_mem`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `toPt_mem`
-/

set_option autoImplicit false

namespace QOU.Core.HermitianCone

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.UnitSphereInversion

theorem toPt_mem {X : ℝ × ℂ × ℝ} (hQ : 0 < Q X) (hc : 0 < X.2.2) : toPt X ∈ (upperHalf : Set (Fin 3 → ℝ)) :=
  div_pos (Real.sqrt_pos.2 hQ) hc

end QOU.Core.HermitianCone
