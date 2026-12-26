import QOU.Transcendental.Observations.CoulombDipoleResolvent.CoupledState
import Mathlib.Analysis.Calculus.Deriv.Basic

/-!
# The two dipole channels of the 2p state: the definitions

The 2p state of scale `p` is `u = r² e^{−pr}`, at the coupling `4p/r` and the energy `−p²`. Its
gradient has an S part `u′ + u/r = (3r − pr²) e^{−pr}` and a D part `u′ − 2u/r = −pr² e^{−pr}`,
with angular weights `1/3` and `2/3`. Both resolvents are built from the P wave one, `resC` at the
coupling `2p/κ`, by one ladder step.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory Set

/-- The S part of the gradient of the 2p state. -/
noncomputable def gradS (p r : ℝ) : ℝ := (3 * r - p * r ^ 2) * exp (-(p * r))

/-- The D part of the gradient of the 2p state. -/
noncomputable def gradD (p r : ℝ) : ℝ := -(p * r ^ 2) * exp (-(p * r))

/-- The ladder step from the P wave to the S wave, on `resC`. -/
noncomputable def liftS (p κ r : ℝ) : ℝ :=
  -deriv (resC (2 * p / κ) p κ) r + (2 * p - 1 / r) * resC (2 * p / κ) p κ r

/-- The ladder step from the P wave to the D wave, on `resC`. -/
noncomputable def liftD (p κ r : ℝ) : ℝ :=
  -deriv (resC (2 * p / κ) p κ) r + (2 / r - p) * resC (2 * p / κ) p κ r

/-- The resolvent on `gradS`: the solution of `−u″ − 4pu/r + κ²u = gradS p`. The factor
`1/(3p² − k)`, `k = κ² − p²`, is the 1s level, below 2p. -/
noncomputable def resPS (p κ r : ℝ) : ℝ :=
  1 / (κ ^ 2 - p ^ 2) * gradS p r + 2 * p / (4 * p ^ 2 - κ ^ 2)
    * (liftS p κ r - 3 * p / (κ ^ 2 - p ^ 2) * (r * exp (-(p * r))))

/-- The resolvent on `gradD`: the solution of `−u″ + 6u/r² − 4pu/r + κ²u = gradD p`. -/
noncomputable def resPD (p κ r : ℝ) : ℝ :=
  1 / (κ ^ 2 - p ^ 2) * (gradD p r + 4 * p * liftD p κ r)

/-- The matrix element of the S channel. -/
noncomputable def matPS (p κ : ℝ) : ℝ := ∫ r in Ioi (0:ℝ), gradS p r * resPS p κ r

/-- The matrix element of the D channel. -/
noncomputable def matPD (p κ : ℝ) : ℝ := ∫ r in Ioi (0:ℝ), gradD p r * resPD p κ r

end QOU.Observations.CoulombDipoleResolvent
