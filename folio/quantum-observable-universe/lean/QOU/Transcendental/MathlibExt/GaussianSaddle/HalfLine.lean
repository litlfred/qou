import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic

/-!
# `GaussianSaddle`: from the saddle to an endpoint in the right half-plane

One step of `QOU.Transcendental.MathlibExt.GaussianSaddle`; the overview is in that file.

Archimedean step: T3 norm_primitive_sub_le
-/

namespace GaussianSaddle

open Filter Topology MeasureTheory Set Complex

/-- Let `F` be a primitive of `exp (-N z²)` and `0 < Re B`. Then `F B - F 0` is `½ √(π/N)` up to
`exp (-N Re B²) / (2 N Re B)`. The error is the integral over the horizontal ray from `B`. -/
theorem norm_primitive_sub_le {N : ℝ} (hN : 0 < N) {F : ℂ → ℂ}
    (hF : ∀ z, HasDerivAt F (cexp (-N * z ^ 2)) z) {B : ℂ} (hB : 0 < B.re) :
    ‖F B - F 0 - (Real.sqrt (Real.pi / N) / 2 : ℝ)‖
      ≤ Real.exp (-N * (B ^ 2).re) / (2 * N * B.re) := by
  -- derivative along horizontal lines
  have hline : ∀ (A : ℂ) (t : ℝ), HasDerivAt (fun t : ℝ => F (A + t)) (cexp (-N * (A + t) ^ 2)) t := by
    intro A t
    have h1 : HasDerivAt (fun t : ℝ => A + (t : ℂ)) 1 t := by
      simpa using (Complex.ofRealCLM.hasDerivAt (x := t)).const_add A
    simpa [Function.comp_def] using (hF (A + t)).comp t h1
  have hcont : ∀ A : ℂ, Continuous fun t : ℝ => cexp (-N * (A + t) ^ 2) := fun A => by fun_prop
  have hnorm : ∀ (A : ℂ) (t : ℝ), ‖cexp (-N * (A + t) ^ 2)‖
      = Real.exp (-N * (A ^ 2).re) * (Real.exp (-(2 * N * A.re) * t) * Real.exp (-N * t ^ 2)) := by
    intro A t
    rw [Complex.norm_exp, ← Real.exp_add, ← Real.exp_add]
    congr 1
    simp [sq]; ring
  have hle : ∀ t : ℝ, 0 ≤ t → ‖cexp (-N * (B + t) ^ 2)‖
      ≤ Real.exp (-N * (B ^ 2).re) * Real.exp (-(2 * N * B.re) * t) := by
    intro t _
    rw [hnorm]
    refine mul_le_mul_of_nonneg_left (mul_le_of_le_one_right (Real.exp_pos _).le ?_) (Real.exp_pos _).le
    rw [Real.exp_le_one_iff]; nlinarith [sq_nonneg t]
  have hc : 0 < 2 * N * B.re := by positivity
  have hdom : IntegrableOn (fun t : ℝ => Real.exp (-N * (B ^ 2).re) * Real.exp (-(2 * N * B.re) * t))
      (Ioi 0) := (integrableOn_exp_mul_Ioi (neg_lt_zero.2 hc) 0).const_mul _
  have hint : IntegrableOn (fun t : ℝ => cexp (-N * (B + t) ^ 2)) (Ioi 0) := by
    refine Integrable.mono' hdom (hcont B).aestronglyMeasurable ?_
    exact (ae_restrict_mem measurableSet_Ioi).mono fun t ht => hle t (le_of_lt ht)
  -- limit along the real axis
  have hreal : Tendsto (fun t : ℝ => F t) atTop (𝓝 (F 0 + (Real.sqrt (Real.pi / N) / 2 : ℝ))) := by
    have hi : IntegrableOn (fun t : ℝ => cexp (-N * (0 + t) ^ 2)) (Ioi 0) := by
      have := (integrable_cexp_neg_mul_sq (b := N) (by simpa using hN)).integrableOn (s := Ioi 0)
      simpa using this
    have h1 := intervalIntegral_tendsto_integral_Ioi 0 hi tendsto_id
    have h2 : ∀ R : ℝ, ∫ t in (0:ℝ)..R, cexp (-N * (0 + t) ^ 2) = F R - F 0 := by
      intro R
      have := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hline 0 t)
        ((hcont 0).intervalIntegrable 0 R)
      simpa using this
    have h3 : ∫ t in Ioi (0:ℝ), cexp (-N * (0 + t) ^ 2) = (Real.sqrt (Real.pi / N) / 2 : ℝ) := by
      rw [← integral_gaussian_Ioi N, ← integral_complex_ofReal]
      simp
    rw [h3] at h1
    simp only [id, h2] at h1
    simpa using h1.const_add (F 0)
  -- vertical shift is negligible
  have hshift : Tendsto (fun t : ℝ => F (B + t) - F ((B.re + t : ℝ) : ℂ)) atTop (𝓝 0) := by
    have hb : ∀ t : ℝ, ‖F (B + t) - F ((B.re + t : ℝ) : ℂ)‖
        ≤ Real.exp (N * B.im ^ 2) * Real.exp (-N * (B.re + t) ^ 2) * |B.im| := by
      intro t
      have hseg := (convex_segment (𝕜 := ℝ) ((B.re + t : ℝ) : ℂ) (B + t)).norm_image_sub_le_of_norm_hasDerivWithin_le
        (f := F) (f' := fun z => cexp (-N * z ^ 2))
        (C := Real.exp (N * B.im ^ 2) * Real.exp (-N * (B.re + t) ^ 2))
        (fun z _ => (hF z).hasDerivWithinAt) ?_ (left_mem_segment ℝ _ _) (right_mem_segment ℝ _ _)
      · refine hseg.trans (le_of_eq ?_)
        congr 1
        have : B + t - ((B.re + t : ℝ) : ℂ) = B.im * I := by
          apply Complex.ext <;> simp
        rw [this]; simp
      · rintro z hz
        rw [segment_eq_image'] at hz
        obtain ⟨θ, ⟨h0, h1⟩, rfl⟩ := hz
        have e : ((B.re + t : ℝ) : ℂ) + θ • (B + t - ((B.re + t : ℝ) : ℂ))
            = ((B.re + t : ℝ) : ℂ) + ((θ * B.im : ℝ) : ℂ) * I := by
          apply Complex.ext <;> simp
        simp only [e]
        rw [Complex.norm_exp, ← Real.exp_add, Real.exp_le_exp]
        have : (-(N : ℂ) * (((B.re + t : ℝ) : ℂ) + ((θ * B.im : ℝ) : ℂ) * I) ^ 2).re
            = -N * (B.re + t) ^ 2 + N * (θ * B.im) ^ 2 := by
          simp [sq]; ring
        rw [this]
        have : (θ * B.im) ^ 2 ≤ B.im ^ 2 := by
          rw [mul_pow]; exact mul_le_of_le_one_left (sq_nonneg _) (pow_le_one₀ h0 h1)
        nlinarith
    refine squeeze_zero_norm hb ?_
    have h1 : Tendsto (fun t : ℝ => (B.re + t) ^ 2) atTop atTop :=
      (tendsto_pow_atTop two_ne_zero).comp (tendsto_atTop_add_const_left _ _ tendsto_id)
    have h2 : Tendsto (fun t : ℝ => Real.exp (-N * (B.re + t) ^ 2)) atTop (𝓝 0) :=
      Real.tendsto_exp_atBot.comp (h1.const_mul_atTop_of_neg (neg_lt_zero.2 hN))
    simpa using (h2.const_mul (Real.exp (N * B.im ^ 2))).mul_const |B.im|
  have hlim : Tendsto (fun t : ℝ => F (B + t)) atTop (𝓝 (F 0 + (Real.sqrt (Real.pi / N) / 2 : ℝ))) := by
    have h1 := hreal.comp (tendsto_atTop_add_const_left atTop B.re tendsto_id)
    have := hshift.add h1
    simpa [Function.comp_def] using this
  have hI : ∫ t in Ioi (0:ℝ), cexp (-N * (B + t) ^ 2)
      = (F 0 + (Real.sqrt (Real.pi / N) / 2 : ℝ)) - F B := by
    have := integral_Ioi_of_hasDerivAt_of_tendsto' (a := (0:ℝ)) (fun t _ => hline B t) hint hlim
    simpa using this
  rw [show F B - F 0 - (Real.sqrt (Real.pi / N) / 2 : ℝ)
      = -∫ t in Ioi (0:ℝ), cexp (-N * (B + t) ^ 2) by rw [hI]; ring, norm_neg]
  refine (norm_integral_le_of_norm_le hdom
    ((ae_restrict_mem measurableSet_Ioi).mono fun t ht => hle t (le_of_lt ht))).trans (le_of_eq ?_)
  rw [integral_const_mul, integral_exp_mul_Ioi (neg_lt_zero.2 hc)]
  simp [div_eq_mul_inv]

end GaussianSaddle
