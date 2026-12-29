import QOU.Transcendental.MathlibExt.MedianSum.QSeries.EulerTerm

/-!
# The mean of the two ray integrals of a `q`-series: `through_eq`

A step of `QSeries`.

Archimedean step: T2 through_eq
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The substitution `s = eˣ - 1`. -/
theorem through_eq (G : ℂ → ℂ) (p : ℝ) (w : ℂ) :
    ∫ x in Ioi (0 : ℝ), G (exp x * w) * exp ((p + 1 : ℝ) * (x + log w)) *
      (1 - Real.exp (-x) : ℝ) ^ (p : ℂ) =
    exp ((p + 1) * log w) * ∫ s in Ioi (0 : ℝ), G ((1 + s) * w) * (s : ℂ) ^ (p : ℂ) := by
  have him : (fun x : ℝ => Real.exp x - 1) '' Ioi 0 = Ioi 0 := by
    ext y
    simp only [mem_image, mem_Ioi]
    refine ⟨fun ⟨x, hx, h⟩ => ?_, fun hy => ⟨Real.log (y + 1), Real.log_pos (by linarith), ?_⟩⟩
    · linarith [Real.add_one_lt_exp hx.ne']
    · rw [Real.exp_log (by linarith)]; ring
  have h := integral_image_eq_integral_abs_deriv_smul (s := Ioi (0 : ℝ))
    (f := fun x : ℝ => Real.exp x - 1) (f' := Real.exp) measurableSet_Ioi
    (fun x _ => ((Real.hasDerivAt_exp x).sub_const 1).hasDerivWithinAt)
    (fun x _ y _ hxy => Real.exp_injective (by simpa using hxy))
    fun s : ℝ => G ((1 + s) * w) * (s : ℂ) ^ (p : ℂ)
  rw [him] at h
  rw [h, ← integral_const_mul]
  refine setIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
  have hx0 : 0 ≤ 1 - Real.exp (-x) := by
    have := Real.exp_le_one_iff.2 (neg_nonpos.2 (le_of_lt hx)); linarith
  have e1 : ((Real.exp x - 1 : ℝ) : ℂ) ^ (p : ℂ) =
      exp (p * x) * ((1 - Real.exp (-x) : ℝ) : ℂ) ^ (p : ℂ) := by
    have : Real.exp x - 1 = Real.exp x * (1 - Real.exp (-x)) := by
      rw [mul_sub, ← Real.exp_add]; simp
    rw [this, ofReal_mul, mul_cpow_ofReal_nonneg (Real.exp_pos x).le hx0,
      cpow_def_of_ne_zero (by exact_mod_cast (Real.exp_pos x).ne'), ← ofReal_log (Real.exp_pos
          x).le,
      Real.log_exp, mul_comm (x : ℂ)]
  have e2 : exp ((p + 1 : ℝ) * ((x : ℂ) + log w)) =
      exp ((p + 1) * log w) * (exp x * exp (p * x)) := by
    rw [← exp_add, ← exp_add]; push_cast; ring_nf
  have e3 : (1 + ((Real.exp x - 1 : ℝ) : ℂ)) * w = exp x * w := by push_cast; ring
  simp only [abs_of_pos (Real.exp_pos x), real_smul]
  rw [e1, e2, e3, ofReal_exp]
  ring

end MathlibExt.MedianSum
