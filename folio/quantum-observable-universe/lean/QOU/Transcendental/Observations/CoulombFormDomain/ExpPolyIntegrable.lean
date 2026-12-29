import QOU.Transcendental.Observations.CoulombFormDomain.ExpPolyMul

/-!
# CoulombFormDomain: `expPoly_integrable`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 expPoly_integrable
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

theorem expPoly_integrable {q : ℝ} (hq : 0 < q) (Q : ℝ[X]) :
    Integrable (expPoly q Q) (volume.restrict (Ioi 0)) := by
  have := integrableOn_eval (a := 0) (by norm_num) hq Q
  (have hsf := this; simp [expPoly, IntegrableOn] at hsf ⊢; exact hsf)

end QOU.Transcendental.Observations.CoulombFormDomain
