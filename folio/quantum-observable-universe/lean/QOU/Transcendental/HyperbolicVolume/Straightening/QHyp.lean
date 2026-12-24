import QOU.Transcendental.HyperbolicVolume.Moebius
import QOU.Transcendental.HyperbolicVolume.Lorentz
import Mathlib.Topology.Homotopy.Basic

set_option autoImplicit false

/-!
# Straightening of singular simplices: `Q_hyp`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `Q_hyp`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

/-! ### The hyperboloid vector of a point -/

/-- The point `p` as a unit future timelike vector, `liftH p / t` (so `Q = 1`). -/
noncomputable def hypVec (p : H3) : ℝ × ℂ × ℝ := p.t⁻¹ • liftH p

theorem Q_hyp (p : H3) : Q (hypVec p) = 1 := by
  rw [hypVec, Q_smul, Q_liftH]; have := p.pos; field_simp

end QOU.HyperbolicVolume
