import QOU.Transcendental.MathlibExt.StateAxis.Defs
import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv.HasDerivAtCLiTwoExtPrime

/-!
# The derivative of the two exponents along a line

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 hasDerivAt_upper
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open QOU.MathlibExt in
/-- The derivatives of `upper` and of `lower` along the line `z₀ + sV`. -/
theorem hasDerivAt_upper (A : ℕ) (m : ℝ) {z₀ V : ℂ} {s : ℝ} :
    (0 < (z₀ + s * V).im → HasDerivAt (fun s : ℝ => upper A m (z₀ + s * V)) (V * upperDer A m (z₀ + s * V)).re s) ∧
    ((z₀ + s * V).im < 0 → HasDerivAt (fun s : ℝ => lower A m (z₀ + s * V)) (V * lowerDer A m (z₀ + s * V)).re s) := by
  have pi := Real.pi_pos
  have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast pi.ne'
  have l : HasDerivAt (fun s : ℂ => z₀ + s * V) V (s : ℂ) := by
    simpa using ((hasDerivAt_id (s : ℂ)).mul_const V).const_add z₀
  -- the dilogarithm of an exponential
  have key : ∀ (c z : ℂ), ‖exp (c * z)‖ < 1 →
      HasDerivAt (fun z => cLiTwo (-exp (c * z))) (-(c * log (1 + exp (c * z)))) z := by
    intro c z h
    have e0 : -exp (c * z) ≠ 0 := neg_ne_zero.2 (exp_ne_zero _)
    have h1 : ‖-exp (c * z)‖ < 1 := by rwa [norm_neg]
    have d := (hasDerivAt_cLiTwoExt' (w := -exp (c * z)) (Or.inr ((le_abs_self _).trans_lt ((abs_re_le_norm _).trans_lt h1))) e0).congr_of_eventuallyEq
      (Filter.eventuallyEq_of_mem (Metric.isOpen_ball.mem_nhds (mem_ball_zero_iff.2 h1))
        fun y hy => (cLiTwoExt_eq_cLiTwo (mem_ball_zero_iff.1 hy)).symm)
    have i : HasDerivAt (fun z => -exp (c * z)) (-(exp (c * z) * c)) z := by
      simpa using (((hasDerivAt_id z).const_mul c).cexp).fun_neg
    refine (HasDerivAt.comp (h₂ := cLiTwo) (h := fun z => -exp (c * z)) z d i).congr_deriv ?_
    rw [sub_neg_eq_add]; field_simp
  have sq : ∀ z : ℂ, HasDerivAt (fun z : ℂ => z ^ 2) (2 * z) z := fun z => by simpa using hasDerivAt_pow 2 z
  constructor
  · intro h
    have k := key (Real.pi * I) (z₀ + s * V) (by
      rw [norm_exp, Real.exp_lt_one_iff, show (Real.pi * I * (z₀ + s * V) : ℂ) = ((Real.pi : ℝ) : ℂ) * (I * (z₀ + s * V)) by ring,
        re_ofReal_mul, I_mul_re]
      nlinarith)
    have F := ((k.const_mul (3 / (2 * Real.pi) : ℂ)).sub ((sq (z₀ + s * V)).const_mul (A * Real.pi / 4 : ℂ))).add
      ((hasDerivAt_id (z₀ + s * V)).const_mul (Real.pi * m : ℂ))
    have G := (HasDerivAt.comp (h₂ := fun z => 3 / (2 * Real.pi) * cLiTwo (-exp (Real.pi * I * z)) - A * Real.pi / 4 * z ^ 2 +
      Real.pi * m * z) (h := fun s : ℂ => z₀ + s * V) (s : ℂ) F l).real_of_complex
    refine ((G.add_const (A * Real.pi / 4 + Real.pi * m)).congr_deriv ?_).congr_of_eventuallyEq
      (Eventually.of_forall fun x => ?_)
    · congr 1; rw [upperDer]; field_simp; ring
    · simp only [Function.comp, upper]
      generalize z₀ + (x : ℂ) * V = z
      rw [show (3 / (2 * Real.pi) * cLiTwo (-exp (Real.pi * I * z)) - A * Real.pi / 4 * z ^ 2 +
        Real.pi * m * z : ℂ) = ((3 / (2 * Real.pi) : ℝ) : ℂ) * cLiTwo (-exp (Real.pi * I * z)) +
          ((-(A * Real.pi / 4) : ℝ) : ℂ) * z ^ 2 + ((Real.pi * m : ℝ) : ℂ) * z by push_cast; ring,
        add_re, add_re, re_ofReal_mul, re_ofReal_mul, re_ofReal_mul]
      ring
  · intro h
    have k := key (-(Real.pi * I)) (z₀ + s * V) (by
      rw [norm_exp, Real.exp_lt_one_iff, show (-(Real.pi * I) * (z₀ + s * V) : ℂ) =
        ((-Real.pi : ℝ) : ℂ) * (I * (z₀ + s * V)) by push_cast; ring, re_ofReal_mul, I_mul_re]
      nlinarith)
    simp only [neg_mul] at k
    have F := ((k.const_mul (-(3 / (2 * Real.pi)) : ℂ)).add ((sq (z₀ + s * V)).const_mul (A * Real.pi / 4 : ℂ))).add
      ((hasDerivAt_id (z₀ + s * V)).const_mul (Real.pi * m : ℂ))
    have G := (HasDerivAt.comp (h₂ := fun z => -(3 / (2 * Real.pi)) * cLiTwo (-exp (-(Real.pi * I * z))) +
      A * Real.pi / 4 * z ^ 2 + Real.pi * m * z) (h := fun s : ℂ => z₀ + s * V) (s : ℂ) F l).real_of_complex
    refine ((G.add_const (-(A * Real.pi / 4) + Real.pi / 2 + Real.pi * m)).congr_deriv ?_).congr_of_eventuallyEq
      (Eventually.of_forall fun x => ?_)
    · congr 1; rw [lowerDer]; field_simp; ring
    · simp only [Function.comp, lower]
      generalize z₀ + (x : ℂ) * V = z
      rw [show (-(3 / (2 * Real.pi)) * cLiTwo (-exp (-(Real.pi * I * z))) + A * Real.pi / 4 * z ^ 2 +
        Real.pi * m * z : ℂ) = ((-(3 / (2 * Real.pi)) : ℝ) : ℂ) * cLiTwo (-exp (-(Real.pi * I * z))) +
          ((A * Real.pi / 4 : ℝ) : ℂ) * z ^ 2 + ((Real.pi * m : ℝ) : ℂ) * z by push_cast; ring,
        add_re, add_re, re_ofReal_mul, re_ofReal_mul, re_ofReal_mul]
      ring

end Complex.StateAxis
