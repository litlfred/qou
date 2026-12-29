import QOU.Transcendental.MathlibExt.StateAxis.PhaseDeriv
import QOU.Transcendental.QCalculus.FiveTwoResurgence.CritDefs

/-!
# The second derivative at the real critical point

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 third_second
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open Complex.StateAxis in
/-- **The second derivative** of the exponent at `r = −1 + ic` is `−π(2p + 3)/(2p)`. -/
theorem third_second {p c : ℝ} (hp : p ^ 3 = p + 1) (p1 : 1.32 < p) (hc : c = 3 / Real.pi * Real.log p) (c0 : 0 < c) :
    HasDerivAt (upperDer 2 (-1)) ((-(Real.pi * (2 * p + 3) / (2 * p)) : ℝ) : ℂ) (-1 + c * I) := by
  have pi := Real.pi_pos
  have p0 : 0 < p := by linarith
  have e : exp (Real.pi * I * (-1 + c * I)) = -((p : ℂ) + 1)⁻¹ := by
    have r : Real.exp (-(Real.pi * c)) = (p + 1)⁻¹ := by
      rw [Real.exp_neg, hc, show Real.pi * (3 / Real.pi * Real.log p) = (3 : ℕ) * Real.log p by push_cast; field_simp, Real.exp_nat_mul,
        Real.exp_log p0, hp]
    rw [show (Real.pi * I * (-1 + c * I) : ℂ) = ((-(Real.pi * c) : ℝ) : ℂ) + -(Real.pi * I) by
      push_cast; linear_combination (Real.pi * c : ℂ) * I_sq, exp_add, exp_neg (Real.pi * I), exp_pi_mul_I, ← ofReal_exp, r]
    push_cast; norm_num
  have h := (phase_deriv 2 (-1) (z := -1 + c * I) (by simpa using c0)).2.1
  rw [e] at h
  refine h.congr_deriv ?_
  have pc : (p : ℂ) ≠ 0 := by exact_mod_cast p0.ne'
  have pc1 : (p : ℂ) + 1 ≠ 0 := by exact_mod_cast (by linarith : p + 1 ≠ 0)
  rw [show 1 + -((p : ℂ) + 1)⁻¹ = p / (p + 1) by field_simp; ring]
  push_cast; field_simp; ring

end QOU.QCalculus.FiveTwoResurgence
