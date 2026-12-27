import QOU.Transcendental.MathlibExt.MedianSum.QSeries.RayAddRayQseriesPos

/-!
# The mean of the two ray integrals of a `q`-series

For `G(t) = Σ_{n ≥ 1} c_n e^{2πi n t}` and `p` half an odd integer, the sum of the ray integrals of
`G(t) (t - w)^p` on the two sides of `w` is a constant times the Eichler integral
`Σ c_n n^{-(p+1)} e^{2πi n w}`. For `p > 0` this is Euler's integral, term by term. The derivative
in `w` lowers `p` by `1`, and this gives all the other `p`.

Archimedean step: T2 ray_add_ray_qseries
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- **The sum of the two ray integrals of a `q`-series**, for every `p` which is half an odd
integer. -/
theorem ray_add_ray_qseries {G : ℂ → ℂ} (hG : RayDecay G) {c : ℕ → ℂ} (hc : QCoeff c)
    (hs : ∀ t : ℂ, 0 < t.im → HasSum (fun n : ℕ => c n * exp (2 * Real.pi * I * n * t)) (G t))
    {p : ℝ} (hcos : Real.cos (Real.pi * p) = 0) {w : ℂ} (hw : 0 < w.im) {b₁ b₂ : ℝ}
    (h1 : 0 < b₁) (h2 : b₁ < w.arg) (h3 : w.arg < b₂) (h4 : b₂ < Real.pi) :
    ray G (p + 1) p b₁ w + ray G (p + 1) p b₂ w = medConst p * qser c (p + 1) w := by
  obtain ⟨k, hk⟩ := exists_nat_gt (-p)
  have key : ∀ (k : ℕ) (p : ℝ), 0 < p + k → Real.cos (Real.pi * p) = 0 → ∀ w : ℂ, 0 < w.im →
      b₁ < w.arg → w.arg < b₂ →
      ray G (p + 1) p b₁ w + ray G (p + 1) p b₂ w = medConst p * qser c (p + 1) w := by
    intro k
    induction k with
    | zero => exact fun p hp hcos w hw h2 h3 =>
        ray_add_ray_qseries_pos hG hc hs (by simpa using hp) hcos hw h1 h2 h3 h4
    | succ k ih =>
      intro p hp hcos w hw h2 h3
      have hcos' : Real.cos (Real.pi * (p + 1)) = 0 := by
        rw [mul_add, mul_one, Real.cos_add_pi, hcos, neg_zero]
      have hp1 : p + 1 ≠ 0 := fun h => by simp [h] at hcos'
      have hw0 : w ≠ 0 := fun h0 => by simp [h0] at hw
      have hsl : w ∈ slitPlane := .inr hw.ne'
      have hev : ∀ᶠ z in 𝓝 w, ray G (p + 1 + 1) (p + 1) b₁ z + ray G (p + 1 + 1) (p + 1) b₂ z =
          medConst (p + 1) * qser c (p + 1 + 1) z := by
        have e1 := (continuous_im.tendsto w).eventually (lt_mem_nhds hw)
        have e2 := (continuousAt_arg hsl).eventually (lt_mem_nhds h2)
        have e3 := (continuousAt_arg hsl).eventually (gt_mem_nhds h3)
        filter_upwards [e1, e2, e3] with z g1 g2 g3
        exact ih (p + 1) (by push_cast at hp; linarith) hcos' z g1 g2 g3
      have d1 := hasDerivAt_ray hG (p + 1 + 1) (p + 1) (β := b₁) (w₀ := w)
        (Real.sin_pos_of_pos_of_lt_pi h1 (by linarith))
        (neg_factor_mem hw0 (Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)).ne')
      have d2 := hasDerivAt_ray hG (p + 1 + 1) (p + 1) (β := b₂) (w₀ := w)
        (Real.sin_pos_of_pos_of_lt_pi (by linarith) h4)
        (neg_factor_mem hw0 (Real.sin_neg_of_neg_of_neg_pi_lt (by linarith) (by linarith)).ne)
      have d3 := (hasDerivAt_qser hc (p + 1 + 1) hw).const_mul (medConst (p + 1))
      have d4 := (d1.add d2).unique (d3.congr_of_eventuallyEq hev)
      have h5 := medConst_step hp1
      simp only [add_sub_cancel_right] at d4 h5
      have h6 : ((p + 1 : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.2 hp1
      refine mul_left_cancel₀ (neg_ne_zero.2 h6) ?_
      linear_combination d4 + qser c (p + 1) w * h5
  exact key k p (by linarith) hcos w hw h2 h3

end MathlibExt.MedianSum
