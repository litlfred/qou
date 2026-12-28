import QOU.Transcendental.MathlibExt.StateAxis.BentLe
import QOU.Transcendental.MathlibExt.StateAxis.AxisDiffShift

/-!
# The two sides of the corner in the coordinate z

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 bent_corner_eq
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- **The path near its corner.** In the coordinate `z` with `2bw = 1 + b² + z` the two sides of the corner are the segments from
`r = −1 + ic` in the directions `1 − i` and `−1 − i`. -/
theorem bent_corner_eq {G : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) {t : ℝ} (ht : 0 < t) (t1 : 2 * Real.pi * t ≤ 1) {b : ℂ} (hr : 0 < b.re)
    (hb : b ^ 2 = t * I) {c : ℝ} (c0 : 1 / 4 < c) (c1 : c < 1 / 2) {s₀ : ℝ} (s0 : 0 < s₀) (s1 : s₀ ≤ 1 / 4) {h₁ h₂ : ℝ}
    (e1 : h₁ = (t + c - 1 / 2) / (4 * b.re)) (e2 : h₂ = (t + c) / (4 * b.re)) {F : ℂ → ℂ}
    (hF : ∀ z, F z = powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) ((1 + b ^ 2 + z) / (2 * b)))
    (p0 : IntegrableOn (fun y : ℝ => powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + y * I)) (Iic (h₂ - s₀ / (2 * b.re)))) :
    G (-b⁻¹) b = (∫ y in Iic (h₂ - s₀ / (2 * b.re)), powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + y * I)) +
      (∫ y in Ioi h₂, powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₁ + y * I)) +
      I * (∫ x in h₁..(h₂ - s₀ / (2 * b.re)), powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (x + h₂ * I)) +
      (1 + I) / (4 * b.re) * ((1 - I) * (∫ s in (0 : ℝ)..s₀, F (-1 + c * I + s * (1 - I))) -
        (-1 - I) * (∫ s in (0 : ℝ)..s₀, F (-1 + c * I + s * (-1 - I)))) := by
  obtain ⟨eb, et⟩ := axis_root ht hb
  have b0 : b ≠ 0 := by rintro rfl; simp at hr
  have ker : ∀ w : ℂ, powKernel 2 1 b 0 w * exp (-(2 * Real.pi * I * b⁻¹) * w) = powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) w := by
    intro w
    rw [powKernel, powKernel, mul_zero, zero_mul, exp_zero, mul_one]; congr 2; push_cast; ring
  have Fw : ∀ w z : ℂ, 2 * b * w = 1 + b ^ 2 + z → powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) w = F z := fun w z h => by
    rw [hF, ← h]; congr 1; field_simp
  have val := bent_eq hG ht t1 hr hb c0 c1 e1 e2
  rw [Complex.HalfStrip.broken] at val
  simp only [ker] at val
  obtain ⟨β, hβ⟩ : ∃ β, β = b.re := ⟨_, rfl⟩
  have hr' := hr
  rw [← hβ] at e1 e2 eb et hr p0 ⊢
  have f1 : 4 * β * h₁ = t + c - 1 / 2 := by rw [e1]; field_simp
  have f2 : 4 * β * h₂ = t + c := by rw [e2]; field_simp
  have f2' : 4 * (β : ℂ) * h₂ = t + c := by have := congrArg (fun x : ℝ => (x : ℂ)) f2; push_cast at this; exact this
  have h20 : 0 < h₂ := by rw [e2]; positivity
  have βc : (β : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  obtain ⟨u, hu⟩ : ∃ u, u = s₀ / (2 * β) := ⟨_, rfl⟩
  have u0 : 0 < u := by rw [hu]; positivity
  have uh : h₁ ≤ h₂ - u := by
    have : 4 * β * u = 2 * s₀ := by rw [hu]; field_simp; ring
    have : 4 * β * h₁ ≤ 4 * β * (h₂ - u) := by rw [mul_sub]; linarith
    exact le_of_mul_le_mul_left this (by positivity)
  -- the two sides of the corner
  have w1 : ∀ s : ℝ, powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + ((h₂ - s / (2 * β) : ℝ) : ℂ) * I) = F (-1 + c * I + s * (1 - I)) := fun s => by
    refine Fw _ _ ?_
    rw [hb, eb]; push_cast; field_simp
    linear_combination (2 * β * (h₂ : ℂ) - s) * I_sq + I * f2'
  have w2 : ∀ s : ℝ, powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (((h₂ - s / (2 * β) : ℝ) : ℂ) + h₂ * I) = F (-1 + c * I + s * (-1 - I)) := fun s => by
    refine Fw _ _ ?_
    rw [hb, eb]; push_cast; field_simp
    linear_combination (2 * β * (h₂ : ℂ)) * I_sq + I * f2'
  have i1 : ∫ y in (h₂ - u)..h₂, powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + y * I) =
      (2 * β : ℂ)⁻¹ * ∫ s in (0 : ℝ)..s₀, F (-1 + c * I + s * (1 - I)) := by
    simp_rw [← w1]
    rw [intervalIntegral.integral_comp_sub_div (fun y : ℝ => powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + y * I)) (by positivity),
      real_smul, ← hu, zero_div, sub_zero, show ((2 * β : ℝ) : ℂ) = 2 * (β : ℂ) by push_cast; ring,
      inv_mul_cancel_left₀ (mul_ne_zero two_ne_zero βc)]
  have i2 : ∫ x in (h₂ - u)..h₂, powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (x + h₂ * I) =
      (2 * β : ℂ)⁻¹ * ∫ s in (0 : ℝ)..s₀, F (-1 + c * I + s * (-1 - I)) := by
    simp_rw [← w2]
    rw [intervalIntegral.integral_comp_sub_div (fun x : ℝ => powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (x + h₂ * I)) (by positivity),
      real_smul, ← hu, zero_div, sub_zero, show ((2 * β : ℝ) : ℂ) = 2 * (β : ℂ) by push_cast; ring,
      inv_mul_cancel_left₀ (mul_ne_zero two_ne_zero βc)]
  have co1 : Continuous fun y : ℝ => powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + y * I) := by
    refine continuous_iff_continuousAt.2 fun y => ?_
    have := (axis_diff_shift 2 1 (((-1 : ℝ) : ℂ) / b) ht hb hr' (w := h₂ + y * I) (Or.inl (by simpa using h20))).continuousAt
    exact this.comp (f := fun y : ℝ => (h₂ + y * I : ℂ)) (by fun_prop)
  have co2 : ContinuousOn (fun x : ℝ => powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (x + h₂ * I)) (Icc h₁ h₂) := fun x hx => by
    have a1 : 4 * β * h₁ ≤ 4 * β * x := mul_le_mul_of_nonneg_left hx.1 (by positivity)
    have := (axis_diff_shift 2 1 (((-1 : ℝ) : ℂ) / b) ht hb hr' (w := x + h₂ * I) (Or.inr (by
      rw [← hβ]; simp; linarith))).continuousAt
    exact (this.comp (f := fun x : ℝ => (x + h₂ * I : ℂ)) (by fun_prop)).continuousWithinAt
  have sp1 := intervalIntegral.integral_Iic_sub_Iic (f := fun y : ℝ => powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + y * I)) (μ := volume)
    (a := h₂ - u) (b := h₂) (hu ▸ p0) (by
      rw [← Iic_union_Ioc_eq_Iic (show h₂ - u ≤ h₂ by linarith)]
      exact (hu ▸ p0).union ((co1.integrableOn_Icc (a := h₂ - u) (b := h₂)).mono_set Ioc_subset_Icc_self))
  have sp2 := intervalIntegral.integral_add_adjacent_intervals (μ := volume)
    (f := fun x : ℝ => powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (x + h₂ * I)) (a := h₁) (b := h₂ - u) (c := h₂)
    ((co2.mono (Icc_subset_Icc_right (by linarith))).intervalIntegrable_of_Icc uh)
    ((co2.mono (Icc_subset_Icc_left uh)).intervalIntegrable_of_Icc (by linarith))
  rw [← hu]
  rw [i1] at sp1
  rw [i2] at sp2
  rw [val, ← sp2, eq_add_of_sub_eq sp1]
  generalize (∫ s in (0 : ℝ)..s₀, F (-1 + c * I + s * (1 - I))) = A₁
  generalize (∫ s in (0 : ℝ)..s₀, F (-1 + c * I + s * (-1 - I))) = A₂
  generalize (∫ y in Iic (h₂ - u), powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₂ + y * I)) = L
  generalize (∫ y in Ioi h₂, powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (h₁ + y * I)) = U
  generalize (∫ x in h₁..(h₂ - u), powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) (x + h₂ * I)) = S
  field_simp
  linear_combination 2 * (A₁ - A₂) * I_sq

end Complex.StateAxis
