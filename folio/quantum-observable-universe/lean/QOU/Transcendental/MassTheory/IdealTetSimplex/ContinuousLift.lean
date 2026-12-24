import QOU.Core.HermitianCone
import Mathlib.Analysis.Complex.Basic

/-!
# Ideal tetrahedra as simplices: `continuous_lift`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `continuous_lift`
-/

set_option autoImplicit false

namespace QOU.Core.HermitianCone

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.UnitSphereInversion

theorem continuous_lift : Continuous lift := by
  have h : lift = fun p : Fin 3 → ℝ => (nsq p, (p 0 : ℂ) + (p 1 : ℂ) * I, 1) := by
    funext p; exact Prod.ext rfl (Prod.ext (Complex.ext (by simp [lift]) (by simp [lift])) rfl)
  rw [h]; simp only [nsq]; fun_prop

end QOU.Core.HermitianCone
