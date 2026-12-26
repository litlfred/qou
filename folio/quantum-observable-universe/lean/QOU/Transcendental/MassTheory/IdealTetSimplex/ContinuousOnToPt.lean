import QOU.Transcendental.MassTheory.IdealTetSimplex.ToPt
import Mathlib.Analysis.Complex.Basic

/-!
# Ideal tetrahedra as simplices: `continuousOn_toPt`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `continuousOn_toPt`
-/

set_option autoImplicit false

namespace QOU.Core.HermitianCone

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.UnitSphereInversion

theorem continuousOn_toPt : ContinuousOn toPt {X | X.2.2 ≠ 0} := by
  have hQ : Continuous (Q : ℝ × ℂ × ℝ → ℝ) := by
    have : (Q : ℝ × ℂ × ℝ → ℝ) = fun X => X.1 * X.2.2 - normSq X.2.1 := rfl
    rw [this]; exact (by fun_prop : Continuous fun X : ℝ × ℂ × ℝ => X.1 * X.2.2).sub (continuous_normSq.comp (by fun_prop))
  refine continuousOn_pi.2 fun j => ?_
  have hc : ContinuousOn (fun X : ℝ × ℂ × ℝ => X.2.2) {X | X.2.2 ≠ 0} := by fun_prop
  fin_cases j
  · exact ContinuousOn.div (by fun_prop) hc fun X h => h
  · exact ContinuousOn.div (by fun_prop) hc fun X h => h
  · exact ContinuousOn.div (Real.continuous_sqrt.comp hQ).continuousOn hc fun X h => h

end QOU.Core.HermitianCone
