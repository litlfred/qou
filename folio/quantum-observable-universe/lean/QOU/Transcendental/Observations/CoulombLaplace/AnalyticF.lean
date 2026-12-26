import QOU.Transcendental.Observations.CoulombLaplace.IsOpenH

/-!
# CoulombLaplace: `analytic_F`

One archimedean statement of `QOU.Transcendental.Observations.CoulombLaplace`.

Archimedean step: T3 analytic_F
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLaplace

open MeasureTheory Set Filter Topology Polynomial InnerProductSpace
open QOU.Transcendental.Observations.CoulombFormDomain

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {u : L2}

theorem analytic_F (u : L2) (k : ℕ) : AnalyticOnNhd ℂ (lapl u k) H :=
  DifferentiableOn.analyticOnNhd
    (fun _ hz => (hasDerivAt_F u k hz).differentiableAt.differentiableWithinAt) isOpen_H

end QOU.Transcendental.Observations.CoulombLaplace
