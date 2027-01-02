/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.ImageLoop
import QOU.Transcendental.MathlibExt.Rado.Assembly.NormCis

/-!
# The boundary loop of a cycle of arcs: `cis_add_two_pi`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `cis_add_two_pi`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

/-! ### The unit circle as a loop -/

/-- The unit circle run once at constant speed. -/
noncomputable def circleLoop (t : ℝ) : Plane := cplx (cis (2 * Real.pi * t))

theorem cis_add_two_pi (θ : ℝ) : cis (θ + 2 * Real.pi) = cis θ := by
  unfold cis
  rw [Complex.ofReal_add, add_mul, Complex.exp_add, Complex.ofReal_mul, Complex.ofReal_ofNat,
    Complex.exp_two_pi_mul_I, mul_one]

end MathlibExt.Rado
