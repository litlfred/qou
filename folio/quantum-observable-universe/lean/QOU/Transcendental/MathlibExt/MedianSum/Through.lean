import QOU.Transcendental.MathlibExt.MedianSum.Through.RayEqThrough

/-!
# The mean of the ray integrals on the two sides of `w`

For `p > 0` the ray integral has a limit when the ray tends to the ray through `w`. The two
one-sided
limits differ on the segment from `0` to `w` by the factor `e^{2πip}`. If `p` is half an odd
integer,
this factor is `-1`, and the two contributions of the segment cancel in the sum.

Archimedean step: T2 ray_add_ray
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- **The mean of the two ray integrals.** If `p > 0` and `e^{2πip} = -1`, the contributions of the
segment from `0` to `w` cancel. -/
theorem ray_add_ray {G : ℂ → ℂ} (hG : RayDecay G) (a : ℝ) {p : ℝ} (hp : 0 < p)
    (hc : Real.cos (Real.pi * p) = 0) {w : ℂ} (hw : 0 < w.im) {b₁ b₂ : ℝ} (h1 : 0 < b₁)
    (h2 : b₁ < w.arg) (h3 : w.arg < b₂) (h4 : b₂ < Real.pi) :
    ray G a p b₁ w + ray G a p b₂ w = 2 * ∫ x in Ioi (0 : ℝ),
      G (exp x * w) * exp (a * (x + log w)) * (1 - Real.exp (-x) : ℝ) ^ (p : ℂ) := by
  obtain ⟨e1, i1⟩ := ray_eq_through hG a hp hw (σ := -1) (.inr rfl) h1 (by linarith) (by linarith)
  obtain ⟨e2, i2⟩ := ray_eq_through hG a hp hw (σ := 1) (.inl rfl) (by linarith) h4 (by linarith)
  rw [e1, e2, ← integral_add i1 i2, ← integral_const_mul, ← integral_indicator measurableSet_Ioi]
  refine integral_congr_ae (.of_forall fun x => ?_)
  change _ = _
  by_cases hx : 0 < x
  · rw [indicator_of_mem (mem_Ioi.2 hx)]; simp only [kern, if_pos hx]; ring
  · rw [indicator_of_notMem (by simpa using hx)]; simp only [kern, if_neg hx]
    have h5 : exp ((-1 : ℝ) * Real.pi * p * I) + exp ((1 : ℝ) * Real.pi * p * I) = 0 := by
      have h6 : cos ((Real.pi * p : ℝ) : ℂ) = 0 := by rw [← ofReal_cos, hc, ofReal_zero]
      rw [cos] at h6
      have h7 : ((-1 : ℝ) : ℂ) * Real.pi * p * I = -((Real.pi * p : ℝ) : ℂ) * I := by
        push_cast; ring
      have h8 : ((1 : ℝ) : ℂ) * Real.pi * p * I = ((Real.pi * p : ℝ) : ℂ) * I := by
        push_cast; ring
      rw [h7, h8]
      linear_combination 2 * h6
    linear_combination G (exp x * w) * exp (a * (x + log w)) *
      ((Real.exp (-x) - 1 : ℝ) : ℂ) ^ (p : ℂ) * h5

end MathlibExt.MedianSum
