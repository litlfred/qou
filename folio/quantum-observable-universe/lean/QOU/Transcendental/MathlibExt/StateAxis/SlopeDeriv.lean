import QOU.Transcendental.MathlibExt.StateAxis.HasDerivUpper

/-!
# The second derivative of the exponent along a diagonal

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 slope_deriv
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **The derivative of the slope of `upper` along `z₀ + sV`**, when `V² = ±2i` or another imaginary number: it is a negative multiple
of `Im V² · sin(π Re z)`. -/
theorem slope_deriv (A : ℕ) (m : ℝ) {z₀ V : ℂ} (hV : (V ^ 2).re = 0) {s : ℝ} (y : 0 < (z₀ + s * V).im) :
    ∃ κ > 0, HasDerivAt (fun s : ℝ => (V * upperDer A m (z₀ + s * V)).re)
      (-(κ * ((V ^ 2).im * Real.sin (Real.pi * (z₀ + s * V).re)))) s := by
  have pi := Real.pi_pos
  have l : HasDerivAt (fun s : ℂ => z₀ + s * V) V (s : ℂ) := by
    simpa using ((hasDerivAt_id (s : ℂ)).mul_const V).const_add z₀
  obtain ⟨z, hz⟩ : ∃ z, z = z₀ + s * V := ⟨_, rfl⟩
  rw [← hz] at y ⊢
  obtain ⟨E, hE⟩ : ∃ E, E = exp (Real.pi * I * z) := ⟨_, rfl⟩
  have ez : (Real.pi * I * z : ℂ) = ((-(Real.pi * z.im) : ℝ) : ℂ) + ((Real.pi * z.re : ℝ) : ℂ) * I := by
    conv_lhs => rw [← re_add_im z]
    push_cast; linear_combination Real.pi * z.im * I_sq
  have nE : ‖E‖ < 1 := by
    rw [hE, norm_exp, ez, add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero, Real.exp_lt_one_iff]
    nlinarith
  have iE : E.im = Real.exp (-(Real.pi * z.im)) * Real.sin (Real.pi * z.re) := by
    rw [hE, ez, exp_add, ← ofReal_exp, im_ofReal_mul, exp_ofReal_mul_I_im]
  have sl : 1 + E ∈ slitPlane := mem_slitPlane_of_norm_lt_one nE
  have ne : 1 + E ≠ 0 := slitPlane_ne_zero sl
  have dE : HasDerivAt (fun z : ℂ => log (1 + exp (Real.pi * I * z))) (Real.pi * I * (E / (1 + E))) z := by
    have e : HasDerivAt (fun z : ℂ => 1 + exp (Real.pi * I * z)) (E * (Real.pi * I)) z := by
      rw [hE]; simpa using (((hasDerivAt_id z).const_mul (Real.pi * I : ℂ)).cexp).const_add 1
    refine (e.clog (by rw [← hE]; exact sl)).congr_deriv ?_
    rw [← hE]; ring
  have dU : HasDerivAt (upperDer A m) (3 * Real.pi / 2 * (E / (1 + E)) - A * Real.pi / 2) z := by
    refine (((dE.const_mul (3 / 2 * I : ℂ)).neg.sub ((hasDerivAt_id z).const_mul (A * Real.pi / 2 : ℂ))).add_const _).congr_deriv ?_
    linear_combination (-(3 / 2 * Real.pi * (E / (1 + E)))) * I_sq
  have n0 : 0 < normSq (1 + E) := normSq_pos.2 ne
  refine ⟨3 * Real.pi / 2 * (Real.exp (-(Real.pi * z.im)) / normSq (1 + E)), by positivity, ?_⟩
  have dV : HasDerivAt (fun z => V * upperDer A m z) (V * (3 * Real.pi / 2 * (E / (1 + E)) - A * Real.pi / 2)) (z₀ + s * V) := by
    rw [← hz]; exact dU.const_mul V
  refine ((HasDerivAt.comp (h₂ := fun z => V * upperDer A m z) (h := fun s : ℂ => z₀ + s * V) (s : ℂ)
    dV l).real_of_complex).congr_deriv ?_
  have im : (E / (1 + E)).im = E.im / normSq (1 + E) := by
    rw [div_im, add_im, add_re, one_im, one_re]; ring
  have V2 : V ^ 2 = ((V ^ 2).im : ℂ) * I := by
    conv_lhs => rw [← re_add_im (V ^ 2), hV]
    simp
  rw [show V * (3 * Real.pi / 2 * (E / (1 + E)) - A * Real.pi / 2) * V =
      V ^ 2 * (3 * Real.pi / 2 * (E / (1 + E)) - A * Real.pi / 2) by ring, V2,
    show ((V ^ 2).im : ℂ) * I * (3 * Real.pi / 2 * (E / (1 + E)) - A * Real.pi / 2) =
      (((V ^ 2).im * (3 * Real.pi / 2) : ℝ) : ℂ) * (I * (E / (1 + E))) + ((-((V ^ 2).im * (A * Real.pi / 2)) : ℝ) : ℂ) * I by
        push_cast; ring, add_re, re_ofReal_mul, re_ofReal_mul, I_re, mul_zero, add_zero, I_mul_re, im, iE]
  simp only [mul_im, ofReal_re, ofReal_im, I_re, I_im, mul_zero, mul_one, zero_mul, add_zero]
  ring

end Complex.StateAxis
