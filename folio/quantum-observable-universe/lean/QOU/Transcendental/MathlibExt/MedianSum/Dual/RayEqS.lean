import QOU.Transcendental.MathlibExt.MedianSum.Dual.IntegralEqExpNeg

/-!
# Ray integrals of a function with a second expansion at `0`: `ray_eq_s`

A step of `Dual`.

Archimedean step: T2 ray_eq_s
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The ray integral in the coordinate `s = 1/t`. -/
theorem ray_eq_s (G : ℂ → ℂ) (p q β : ℝ) (n : ℕ) (w : ℂ) :
    ray G (p + 1 - n) q β w = ∫ s in Ioi (0 : ℝ), G (exp (zs β s)) * exp ((p + 2) * zs β s) *
      (exp (-(β * I)) * (exp (-(β * I)) * s) ^ n * (1 - w * (exp (-(β * I)) * s)) ^ (q : ℂ)) := by
  rw [← integral_eq_exp_neg, ray]
  refine integral_congr_ae (.of_forall fun x => ?_)
  have h1 : zs β (Real.exp (-x)) = x + β * I := by simp [zs]
  have h2 : exp (-(β * I)) * (Real.exp (-x) : ℝ) = exp (-(x + β * I)) := by
    rw [← exp_neg_zs (Real.exp_pos _), h1]
  simp only [intg]
  rw [h1, h2, ← exp_nat_mul]
  have h3 : exp (((p + 1 - n : ℝ) : ℂ) * (x + β * I)) =
      (Real.exp (-x) : ℝ) * (exp ((p + 2) * (x + β * I)) * (exp (-(β * I)) *
        exp (n * -(x + β * I)))) := by
    rw [ofReal_exp, ← exp_add, ← exp_add, ← exp_add]; congr 1; push_cast; ring
  rw [h3]; ring

end MathlibExt.MedianSum
