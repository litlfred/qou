import QOU.Transcendental.MathlibExt.StateHeight.Defs
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# The derivatives of the height function

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 hasDerivAt_height
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- On the strip `|Re z| < 1` the first derivative of `height` is `log (2 cos(πz/2))` and the second is
`−(π/2) tan(πz/2)`. -/
theorem hasDerivAt_height {z : ℂ} (hz : |z.re| < 1) :
    2 * cos (Real.pi * z / 2) ∈ slitPlane ∧ HasDerivAt height (heightDer z) z ∧
      HasDerivAt heightDer (-(Real.pi / 2 * tan (Real.pi * z / 2))) z := by
  have pi := Real.pi_pos
  have sl : ∀ z : ℂ, |z.re| < 1 → 2 * cos (Real.pi * z / 2) ∈ slitPlane := fun z hz => by
    obtain ⟨h1, h2⟩ := abs_lt.1 hz
    refine Or.inl ?_
    have e : (Real.pi * z / 2 : ℂ) = ((Real.pi * z.re / 2 : ℝ) : ℂ) + ((Real.pi * z.im / 2 : ℝ) : ℂ) * I := by
      conv_lhs => rw [← re_add_im z]
      push_cast; ring
    rw [e, cos_add_mul_I, ← ofReal_cos, ← ofReal_cosh, ← ofReal_sin, ← ofReal_sinh]
    have c : 0 < Real.cos (Real.pi * z.re / 2) := Real.cos_pos_of_mem_Ioo ⟨by nlinarith, by nlinarith⟩
    have c' := Real.cosh_pos (Real.pi * z.im / 2)
    have := mul_pos c c'
    generalize Real.cos (Real.pi * z.re / 2) = a at *
    generalize Real.cosh (Real.pi * z.im / 2) = b at *
    generalize Real.sin (Real.pi * z.re / 2) = c at *
    generalize Real.sinh (Real.pi * z.im / 2) = d at *
    rw [show (2 * ((a : ℂ) * b - c * d * I)) = ((2 * (a * b) : ℝ) : ℂ) + ((-(2 * (c * d)) : ℝ) : ℂ) * I by push_cast; ring,
      add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]
    linarith
  have d2 : ∀ z : ℂ, |z.re| < 1 → HasDerivAt heightDer (-(Real.pi / 2 * tan (Real.pi * z / 2))) z := fun z hz => by
    have h1 : HasDerivAt (fun w : ℂ => Real.pi * w / 2) (Real.pi * 1 / 2) z :=
      ((hasDerivAt_id z).const_mul _).div_const 2
    refine ((h1.ccos.const_mul 2).clog (sl z hz)).congr_deriv ?_
    have c0 : cos (Real.pi * z / 2) ≠ 0 := fun h => by
      have := slitPlane_ne_zero (sl z hz); rw [h, mul_zero] at this; exact this rfl
    rw [tan]; field_simp
  refine ⟨sl z hz, ?_, d2 z hz⟩
  have oS : IsOpen {z : ℂ | |z.re| < 1} := isOpen_lt (by fun_prop) continuous_const
  have sS : StarConvex ℝ (0 : ℂ) {z : ℂ | |z.re| < 1} := by
    intro w hw s t hs ht hst
    have hw' : |w.re| < 1 := hw
    change |(s • (0 : ℂ) + t • w).re| < 1
    rw [smul_zero, zero_add, real_smul, re_ofReal_mul, abs_mul, abs_of_nonneg ht]
    exact (mul_le_of_le_one_left (abs_nonneg _) (by linarith)).trans_lt hw'
  exact hasDerivAt_radial oS sS (fun w hw => (d2 w hw).differentiableAt.differentiableWithinAt) hz

end Complex.StateHeight
