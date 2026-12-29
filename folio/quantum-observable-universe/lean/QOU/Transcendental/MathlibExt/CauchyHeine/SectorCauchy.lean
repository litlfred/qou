import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Cauchy's theorem on a sector

One step of the chain in `CauchyHeine.lean`.

Let `h` be bounded and holomorphic on the closed sector `0 < ρ ≤ r`, `α ≤ θ ≤ β`, without its vertex.
Its integral over the boundary of the sector is `0`.

*Why.* In the coordinate `log τ` the sector is a half strip. Cauchy's theorem holds on the rectangle
`log ε ≤ x ≤ log r`, and the arc of radius `ε` contributes at most a constant times `ε`.

Archimedean step: T3 sector_cauchy
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set

/-- **Cauchy's theorem on a sector**, with a bounded singularity at the vertex. -/
theorem sector_cauchy {h : ℂ → ℂ} {α β r C : ℝ} (hr : 0 < r) (hαβ : α ≤ β)
    (hd : ∀ ρ ∈ Ioc 0 r, ∀ θ ∈ Icc α β, DifferentiableAt ℂ h (ρ * exp (θ * I)))
    (hC : ∀ ρ ∈ Ioc 0 r, ∀ θ ∈ Icc α β, ‖h (ρ * exp (θ * I))‖ ≤ C) :
    (∫ ρ in (0 : ℝ)..r, h (ρ * exp (α * I)) * exp (α * I)) +
      (∫ θ in α..β, h (r * exp (θ * I)) * (r * exp (θ * I) * I)) =
      ∫ ρ in (0 : ℝ)..r, h (ρ * exp (β * I)) * exp (β * I) := by
  have hα : α ∈ Icc α β := left_mem_Icc.2 hαβ
  have hβ : β ∈ Icc α β := right_mem_Icc.2 hαβ
  have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC r (right_mem_Ioc.2 hr) α hα)
  -- a ray is continuous and bounded
  have ray : ∀ θ ∈ Icc α β, ContinuousOn (fun ρ : ℝ => h (ρ * exp (θ * I)) * exp (θ * I)) (Ioc 0 r) :=
    fun θ hθ ρ hρ => (((hd ρ hρ θ hθ).continuousAt.comp (f := fun ρ : ℝ => (ρ : ℂ) * exp (θ * I))
      (by fun_prop)).mul continuousAt_const).continuousWithinAt
  have nray : ∀ θ ∈ Icc α β, ∀ ρ ∈ Ioc 0 r, ‖h (ρ * exp (θ * I)) * exp (θ * I)‖ ≤ C := fun θ hθ ρ hρ => by
    rw [norm_mul, norm_exp_ofReal_mul_I, mul_one]; exact hC ρ hρ θ hθ
  have iray : ∀ θ ∈ Icc α β, ∀ a ∈ Icc 0 r, ∀ b ∈ Icc 0 r, a ≤ b →
      IntervalIntegrable (fun ρ : ℝ => h (ρ * exp (θ * I)) * exp (θ * I)) volume a b := by
    intro θ hθ a ha b hb hab
    have : IntegrableOn (fun ρ : ℝ => h (ρ * exp (θ * I)) * exp (θ * I)) (Ioc 0 r) :=
      (integrableOn_const (C := C) (by simp)).mono' ((ray θ hθ).aestronglyMeasurable measurableSet_Ioc)
        ((ae_restrict_iff' measurableSet_Ioc).2 (Filter.Eventually.of_forall (nray θ hθ)))
    exact (intervalIntegrable_iff_integrableOn_Ioc_of_le hab).2
      (this.mono_set (Ioc_subset_Ioc ha.1 hb.2))
  -- Cauchy on the rectangle
  have rect : ∀ ε ∈ Ioo 0 r, (∫ ρ in ε..r, h (ρ * exp (α * I)) * exp (α * I)) +
      (∫ θ in α..β, h (r * exp (θ * I)) * (r * exp (θ * I) * I)) -
      (∫ ρ in ε..r, h (ρ * exp (β * I)) * exp (β * I)) =
      ∫ θ in α..β, h (ε * exp (θ * I)) * (ε * exp (θ * I) * I) := by
    intro ε hε
    have hl : Real.log ε ≤ Real.log r := Real.log_le_log hε.1 hε.2.le
    have ex : ∀ x θ : ℝ, exp (x + θ * I) = (Real.exp x : ℝ) * exp (θ * I) := fun x θ => by
      rw [exp_add, ofReal_exp]
    have mem : ∀ x ∈ Icc (Real.log ε) (Real.log r), Real.exp x ∈ Icc ε r := fun x hx =>
      ⟨(Real.log_le_iff_le_exp hε.1).1 hx.1, (Real.le_log_iff_exp_le hr).1 hx.2⟩
    have R := integral_boundary_rect_eq_zero_of_differentiableOn (fun w => h (exp w) * exp w)
      (Real.log ε + α * I) (Real.log r + β * I) (by
        intro w hw
        simp only [mem_reProdIm, add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one,
          sub_self, add_zero, add_im, mul_im, zero_add, uIcc_of_le hl, uIcc_of_le hαβ] at hw
        have h1 := mem w.re hw.1
        have h2 : exp w = (Real.exp w.re : ℝ) * exp (w.im * I) := by rw [← ex, re_add_im]
        have h3 := hd (Real.exp w.re) ⟨hε.1.trans_le h1.1, h1.2⟩ w.im hw.2
        rw [← h2] at h3
        exact ((h3.comp w differentiable_exp.differentiableAt).mul
          differentiable_exp.differentiableAt).differentiableWithinAt)
    simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self,
      add_zero, add_im, mul_im, zero_add, smul_eq_mul, ex] at R
    have sub : ∀ θ ∈ Icc α β, ∫ x in Real.log ε..Real.log r,
        h (Real.exp x * exp (θ * I)) * (Real.exp x * exp (θ * I)) =
        ∫ ρ in ε..r, h (ρ * exp (θ * I)) * exp (θ * I) := by
      intro θ hθ
      have := intervalIntegral.integral_deriv_smul_comp' (a := Real.log ε) (b := Real.log r)
        (f := Real.exp) (f' := Real.exp) (g := fun ρ : ℝ => h (ρ * exp (θ * I)) * exp (θ * I))
        (fun x _ => Real.hasDerivAt_exp x) Real.continuous_exp.continuousOn (by
          refine (ray θ hθ).mono ?_
          rintro _ ⟨x, hx, rfl⟩
          rw [uIcc_of_le hl] at hx
          exact ⟨Real.exp_pos x, (mem x hx).2⟩)
      rw [Real.exp_log hε.1, Real.exp_log hr] at this
      rw [← this]
      refine intervalIntegral.integral_congr fun x _ => ?_
      simp only [Function.comp, real_smul]
      ring
    rw [sub α hα, sub β hβ, Real.exp_log hr, Real.exp_log hε.1] at R
    have m : ∀ c : ℝ, I * ∫ θ in α..β, h (c * exp (θ * I)) * (c * exp (θ * I)) =
        ∫ θ in α..β, h (c * exp (θ * I)) * (c * exp (θ * I) * I) := fun c => by
      rw [← intervalIntegral.integral_const_mul]
      exact intervalIntegral.integral_congr fun θ _ => by ring
    rw [m, m] at R
    linear_combination R
  -- let `ε` tend to `0`
  rw [← sub_eq_zero, ← norm_eq_zero]
  refine le_antisymm (le_of_forall_pos_le_add fun δ hδ => ?_) (norm_nonneg _)
  set M := 2 * C + C * (β - α) + 1
  have hM : 0 < M := by have := mul_nonneg hC0 (sub_nonneg.2 hαβ); positivity
  set ε := min (r / 2) (δ / M)
  have hε : ε ∈ Ioo 0 r := ⟨lt_min (by linarith) (by positivity), (min_le_left _ _).trans_lt (by linarith)⟩
  have hεM : M * ε ≤ δ := by
    calc M * ε ≤ M * (δ / M) := by gcongr; exact min_le_right _ _
      _ = δ := by field_simp
  have h0 : (0 : ℝ) ∈ Icc 0 r := left_mem_Icc.2 hr.le
  have hrr : r ∈ Icc 0 r := right_mem_Icc.2 hr.le
  have hεr : ε ∈ Icc 0 r := ⟨hε.1.le, hε.2.le⟩
  have b1 : ∀ θ ∈ Icc α β, ‖∫ ρ in (0 : ℝ)..ε, h (ρ * exp (θ * I)) * exp (θ * I)‖ ≤ C * ε := fun θ hθ => by
    have := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := ε)
      (f := fun ρ : ℝ => h (ρ * exp (θ * I)) * exp (θ * I)) (C := C) (fun ρ hρ => by
        rw [uIoc_of_le hε.1.le] at hρ; exact nray θ hθ ρ ⟨hρ.1, hρ.2.trans hε.2.le⟩)
    rwa [sub_zero, abs_of_pos hε.1] at this
  have b2 : ‖∫ θ in α..β, h (ε * exp (θ * I)) * (ε * exp (θ * I) * I)‖ ≤ C * ε * (β - α) := by
    have := intervalIntegral.norm_integral_le_of_norm_le_const (a := α) (b := β)
      (f := fun θ : ℝ => h (ε * exp (θ * I)) * (ε * exp (θ * I) * I)) (C := C * ε) (fun θ hθ => by
        rw [uIoc_of_le hαβ] at hθ
        rw [norm_mul, norm_mul, norm_mul, norm_exp_ofReal_mul_I, norm_I, norm_real,
          Real.norm_of_nonneg hε.1.le, mul_one, mul_one]
        exact mul_le_mul_of_nonneg_right (hC ε ⟨hε.1, hε.2.le⟩ θ ⟨hθ.1.le, hθ.2⟩) hε.1.le)
    rwa [abs_of_nonneg (sub_nonneg.2 hαβ)] at this
  rw [← intervalIntegral.integral_add_adjacent_intervals (iray α hα 0 h0 ε hεr hε.1.le)
      (iray α hα ε hεr r hrr hε.2.le),
    ← intervalIntegral.integral_add_adjacent_intervals (iray β hβ 0 h0 ε hεr hε.1.le)
      (iray β hβ ε hεr r hrr hε.2.le)]
  have R := rect ε hε
  rw [show ∀ a b c d e : ℂ, a + b + c - (d + e) = a - d + (b + c - e) from fun a b c d e => by ring, R,
    zero_add]
  calc _ ≤ C * ε + C * ε + C * ε * (β - α) := by
        refine (norm_add_le _ _).trans (add_le_add ((norm_sub_le _ _).trans (add_le_add (b1 α hα) (b1 β hβ))) b2)
    _ ≤ M * ε := by simp only [M]; nlinarith [hε.1]
    _ ≤ δ := hεM

end Complex.CauchyHeine
