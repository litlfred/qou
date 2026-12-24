import QOU.Transcendental.MathlibExt.Tauberian.Wave
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The contribution of the pole

The integral of `1 / (s - 1)` over the line `Re s = 1 + σ`, against a wave, is an integral over a half-line.

Archimedean step: T3 `pole_eq`
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex FourierTransform Filter Topology Set

variable {h : ℝ → ℂ}

/-- The contribution of the pole. -/
theorem pole_eq (hc : Continuous h) (hi : Integrable h) (R : ℝ) {σ : ℝ} (hσ : 0 < σ) (y : ℝ) :
    ∫ t, h t * wave t (-(R * y)) * (1 / (σ + (2 * Real.pi * R : ℝ) * t * I)) =
      ∫ v in Ioi (0 : ℝ), Real.exp (-σ * v) * 𝓕 h (R * (v - y)) := by
  have norm_wave : ∀ t x, ‖wave t x‖ = 1 := fun _ _ => norm_exp_ofReal_mul_I _
  have continuous_wave : Continuous fun p : ℝ × ℝ => wave p.1 p.2 := by unfold wave; fun_prop
  have wave_add : ∀ t x y, wave t (x + y) = wave t x * wave t y := fun t x y => by
    rw [wave, wave, wave, ← Complex.exp_add]; congr 1; push_cast; ring
  simp only [ofReal_mul, ofReal_ofNat]
  have hre : ∀ t : ℝ, (-(σ + 2 * Real.pi * R * t * I : ℂ)).re < 0 := fun t => by
    have : (σ + 2 * Real.pi * R * t * I : ℂ) = (σ : ℂ) + ((2 * Real.pi * R * t : ℝ) : ℂ) * I := by push_cast; ring
    rw [this, neg_re, add_re, ofReal_re, re_ofReal_mul, I_re]; linarith
  have h1 : ∀ t : ℝ, (1 / (σ + 2 * Real.pi * R * t * I) : ℂ) =
      ∫ v in Ioi (0 : ℝ), cexp (-(σ + 2 * Real.pi * R * t * I) * v) := fun t => by
    rw [integral_exp_mul_complex_Ioi (hre t), ofReal_zero, mul_zero, Complex.exp_zero, neg_div_neg_eq]
  let f : ℝ → ℝ → ℂ := fun t v => (h t * wave t (R * (v - y))) * (Real.exp (-σ * v) : ℂ)
  have hf : ∀ t v : ℝ, h t * wave t (-(R * y)) * cexp (-(σ + 2 * Real.pi * R * t * I) * v) = f t v := fun t v => by
    simp only [f]
    rw [show R * (v - y) = R * v + -(R * y) by ring, wave_add, ofReal_exp]
    have : cexp (-(σ + 2 * Real.pi * R * t * I) * v) = wave t (R * v) * cexp ((-σ * v : ℝ) : ℂ) := by
      rw [wave, ← Complex.exp_add]; congr 1; push_cast; ring
    rw [this]; ring
  have he : IntegrableOn (fun v => Real.exp (-σ * v)) (Ioi 0) := by
    simpa using integrableOn_exp_mul_Ioi (a := -σ) (by linarith) 0
  have hint : Integrable (Function.uncurry f) (volume.prod (volume.restrict (Ioi 0))) := by
    refine (hi.norm.mul_prod he).mono' ?_ (Eventually.of_forall fun p => ?_)
    · have c1 : Continuous fun p : ℝ × ℝ => h p.1 := hc.comp continuous_fst
      have c2 : Continuous fun p : ℝ × ℝ => (p.1, R * (p.2 - y)) := by fun_prop
      have c3 : Continuous fun p : ℝ × ℝ => (Real.exp (-σ * p.2) : ℂ) := by fun_prop
      exact ((c1.mul (continuous_wave.comp c2)).mul c3).aestronglyMeasurable
    · show ‖(h p.1 * wave p.1 (R * (p.2 - y))) * (Real.exp (-σ * p.2) : ℂ)‖ ≤ ‖h p.1‖ * Real.exp (-σ * p.2)
      rw [norm_mul, norm_mul, norm_wave, mul_one, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
  calc _ = ∫ t, ∫ v in Ioi (0 : ℝ), f t v := by
        refine integral_congr_ae (Eventually.of_forall fun t => ?_)
        show h t * wave t (-(R * y)) * _ = ∫ v in Ioi (0 : ℝ), f t v
        rw [h1, ← integral_const_mul]
        exact integral_congr_ae (Eventually.of_forall fun v => hf t v)
    _ = ∫ v in Ioi (0 : ℝ), ∫ t, f t v := integral_integral_swap hint
    _ = _ := by
        refine integral_congr_ae (Eventually.of_forall fun v => ?_)
        show ∫ t, f t v = (Real.exp (-σ * v) : ℂ) * 𝓕 h (R * (v - y))
        rw [fourier_eq, ← integral_const_mul]
        exact integral_congr_ae (Eventually.of_forall fun t => by simp only [f]; ring)

end Tauberian
