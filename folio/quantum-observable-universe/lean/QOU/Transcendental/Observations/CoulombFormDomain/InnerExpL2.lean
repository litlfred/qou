import QOU.Transcendental.Observations.CoulombFormDomain.ExpIntBoundary

/-!
# CoulombFormDomain: `inner_expL2`

One archimedean statement of `QOU.Transcendental.Observations.CoulombFormDomain`.

Archimedean step: T3 inner_expL2
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

theorem inner_expL2 {p q : ℝ} (hp : 0 < p) (hq : 0 < q) (P Q : ℝ[X]) :
    ⟪expL2 hp P, expL2 hq Q⟫ = (expInt (add_pos hp hq) (P * Q) : ℂ) := by
  rw [L2.inner_def, expInt_eq, ← integral_complex_ofReal]
  refine integral_congr_ae ?_
  filter_upwards [(expPoly_memLp hp P).coeFn_toLp, (expPoly_memLp hq Q).coeFn_toLp] with r h1 h2
  rw [expL2, expL2, h1, h2, ← expPoly_mul]
  simp [mul_comm]

end QOU.Transcendental.Observations.CoulombFormDomain
