import QOU.Transcendental.MathlibExt.StateAxis.PhaseDefs
import QOU.Transcendental.MathlibExt.StateAxis.HasDerivUpper

/-!
# The derivatives of the complex exponent

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 phase_deriv
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open QOU.MathlibExt (cLiTwo hasDerivAt_cLiTwoExt' cLiTwoExt_eq_cLiTwo) in
/-- **The first two derivatives of the complex exponent** above the real axis, and its real part. -/
theorem phase_deriv (A : ℕ) (m : ℝ) {z : ℂ} (hz : 0 < z.im) : HasDerivAt (phase A m) (upperDer A m z) z ∧
    HasDerivAt (upperDer A m) (3 * Real.pi / 2 * (exp (Real.pi * I * z) / (1 + exp (Real.pi * I * z))) - A * Real.pi / 2) z ∧
    (phase A m z).re = upper A m z := by
  have pi := Real.pi_pos
  have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast pi.ne'
  obtain ⟨E, hE⟩ : ∃ E, E = exp (Real.pi * I * z) := ⟨_, rfl⟩
  have nE : ‖E‖ < 1 := by
    rw [hE, norm_exp, Real.exp_lt_one_iff, show (Real.pi * I * z : ℂ) = ((Real.pi : ℝ) : ℂ) * (I * z) by ring, re_ofReal_mul,
      I_mul_re]
    nlinarith
  have sl : 1 + E ∈ slitPlane := mem_slitPlane_of_norm_lt_one nE
  have e : HasDerivAt (fun z : ℂ => exp (Real.pi * I * z)) (E * (Real.pi * I)) z := by
    rw [hE]; simpa using ((hasDerivAt_id z).const_mul (Real.pi * I : ℂ)).cexp
  have sq : HasDerivAt (fun z : ℂ => z ^ 2) (2 * z) z := by simpa using hasDerivAt_pow 2 z
  rw [← hE]
  refine ⟨?_, ?_, ?_⟩
  · have e0 : -E ≠ 0 := by rw [hE]; exact neg_ne_zero.2 (exp_ne_zero _)
    have h1 : ‖-E‖ < 1 := by rwa [norm_neg]
    have d := (hasDerivAt_cLiTwoExt' (w := -E) (Or.inr ((le_abs_self _).trans_lt ((abs_re_le_norm _).trans_lt h1))) e0).congr_of_eventuallyEq
      (Filter.eventuallyEq_of_mem (Metric.isOpen_ball.mem_nhds (mem_ball_zero_iff.2 h1))
        fun y hy => (cLiTwoExt_eq_cLiTwo (mem_ball_zero_iff.1 hy)).symm)
    rw [hE] at d
    have k := HasDerivAt.comp (h₂ := cLiTwo) (h := fun z => -exp (Real.pi * I * z)) z d e.neg
    have F := ((k.const_mul (3 / (2 * Real.pi) : ℂ)).sub ((sq.sub_const 1).const_mul (A * Real.pi / 4 : ℂ))).add
      (((hasDerivAt_id z).const_add 1).const_mul (Real.pi * m : ℂ))
    refine F.congr_deriv ?_
    rw [← hE, sub_neg_eq_add, upperDer, ← hE]
    have E0 : E ≠ 0 := neg_ne_zero.1 e0
    field_simp; ring
  · have dE := (e.const_add 1).clog (by rw [← hE]; exact sl)
    refine (((dE.const_mul (3 / 2 * I : ℂ)).neg.sub ((hasDerivAt_id z).const_mul (A * Real.pi / 2 : ℂ))).add_const _).congr_deriv ?_
    rw [← hE]
    linear_combination (-(3 / 2 * Real.pi * (E / (1 + E)))) * I_sq
  · rw [phase, upper, show (3 / (2 * Real.pi) * cLiTwo (-exp (Real.pi * I * z)) - A * Real.pi / 4 * (z ^ 2 - 1) + Real.pi * m * (1 + z) : ℂ) =
      ((3 / (2 * Real.pi) : ℝ) : ℂ) * cLiTwo (-exp (Real.pi * I * z)) - ((A * Real.pi / 4 : ℝ) : ℂ) * (z ^ 2 - 1) +
        ((Real.pi * m : ℝ) : ℂ) * (1 + z) by push_cast; ring, add_re, sub_re, re_ofReal_mul, re_ofReal_mul, re_ofReal_mul, sub_re, add_re,
      one_re]

end Complex.StateAxis
