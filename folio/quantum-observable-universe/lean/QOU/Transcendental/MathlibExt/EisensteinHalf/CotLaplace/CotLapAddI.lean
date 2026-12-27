import QOU.Transcendental.MathlibExt.EisensteinHalf.CotLaplace.HasSumCotLap

/-!
# The Laplace integral of the cotangent: `cotLap_add_I`

A step of `CotLaplace`.

Archimedean step: T2 cotLap_add_I
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

section

variable {e : ℂ} (hn : ‖e‖ = 1) (he : e.im < 0)

include hn he in
/-- **The functional equation** of the Laplace integral. -/
theorem cotLap_add_I {b : ℂ} (hb : b ∈ cutImag) (h0 : 0 < (b * e).re) :
    cotLap e (b + I) - cotLap e b = tau b := by
  have h1 : 0 < ((b + I) * e).re := by rw [add_mul, add_re, I_mul_re]; linarith
  obtain ⟨-, hb0, hb1, -⟩ := hasDerivAt_log_ray hb zero_le_one
  rw [ofReal_one, mul_one] at hb1
  have he0 : e ≠ 0 := fun h => by simp [h] at he
  obtain ⟨i1, e1⟩ := frullani hb h0 h1
  obtain ⟨i2, e2⟩ := integral_exp_ray h0
  obtain ⟨i3, e3⟩ := integral_exp_ray h1
  rw [cotLap, cotLap, ← integral_sub (integrable_phi hn he h1) (integrable_phi hn he h0)]
  have key : ∀ s ∈ Ioi (0 : ℝ), exp (-((b + I) * e * s)) * phi (s * e) * e -
      exp (-(b * e * s)) * phi (s * e) * e =
      (I * e / 2 * exp (-(b * e * s)) + I * e / 2 * exp (-((b + I) * e * s))) -
        (exp (-(b * e * s)) - exp (-((b + I) * e * s))) / s := fun s hs => by
    have h2 := (exp_ray_ne he hs).2
    have h3 : (s : ℂ) ≠ 0 := by exact_mod_cast (ne_of_gt hs)
    have h4 : exp (-(b * e * s)) = exp (-((b + I) * e * s)) * exp (I * (s * e)) := by
      rw [← exp_add]; congr 1; ring
    rw [h4, phi]
    generalize exp (I * (s * e)) = E at h2 ⊢
    field_simp
    ring
  have i4 : IntegrableOn (fun s : ℝ => I * e / 2 * exp (-(b * e * s)) +
      I * e / 2 * exp (-((b + I) * e * s))) (Ioi 0) := (i2.const_mul _).add (i3.const_mul _)
  rw [setIntegral_congr_fun measurableSet_Ioi key, integral_sub i4 i1,
    integral_add (i2.const_mul _) (i3.const_mul _), integral_const_mul,
    integral_const_mul, e1, e2, e3, tau]
  field_simp

end

end MathlibExt.EisensteinHalf
