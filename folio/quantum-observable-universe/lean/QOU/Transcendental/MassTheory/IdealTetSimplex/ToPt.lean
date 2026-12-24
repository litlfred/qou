import QOU.Core.HermitianCone
import Mathlib.Data.Real.Sqrt

/-!
# Ideal tetrahedra as simplices: the point of a Hermitian matrix

A definition; the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.
-/

set_option autoImplicit false

namespace QOU.Core.HermitianCone

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.UnitSphereInversion

/-- The point of the upper half-space with the given positive definite Hermitian matrix, up to scale. -/
noncomputable def toPt (X : ℝ × ℂ × ℝ) : Fin 3 → ℝ := ![X.2.1.re / X.2.2, X.2.1.im / X.2.2, Real.sqrt (Q X) / X.2.2]

end QOU.Core.HermitianCone
