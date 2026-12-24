import QOU.Transcendental.MathlibExt.Tauberian.Wave
import QOU.Transcendental.MathlibExt.Tauberian.LineContinuity
import Mathlib.NumberTheory.LSeries.Convergence
import Mathlib.MeasureTheory.Integral.Bochner.Basic

/-!
# The regular part and the part of the pole

The integral of the Dirichlet series over a line is the sum of the integral of its regular part and that of its pole.

Archimedean step: T3 `split_line`
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex FourierTransform Filter Topology Set

variable {a : ℕ → ℝ} {h : ℝ → ℂ}

/-- The smoothed sum as the sum of the regular part and the part of the pole. -/
theorem split_line {G : ℂ → ℂ} (c : ℝ) (hc : Continuous h) (hsupp : HasCompactSupport h) (hG : ContinuousOn G {s | 1 ≤ s.re}) {A : ℝ}
    (hGe : ∀ s : ℂ, 1 < s.re → G s = LSeries (fun n => (a n : ℂ)) s - A / (s - 1)) {σ : ℝ} (hσ : 0 < σ) (x : ℝ) :
    ∫ t, h t * wave t x * LSeries (fun n => (a n : ℂ)) (vline c σ t) =
      (∫ t, h t * wave t x * G (vline c σ t)) +
        A * ∫ t, h t * wave t x * (1 / (σ + c * t * I)) := by
  have continuous_wave_left : Continuous fun t => wave t x := by unfold wave; fun_prop
  have hv : ∀ t, vline c σ t = 1 + (σ + c * t * I) := fun t => vline_eq c σ t
  have hne : ∀ t : ℝ, (σ + c * t * I : ℂ) ≠ 0 := fun t h1 => by
    have h2 : (vline c σ t).re = 1 + σ := rfl
    rw [hv, h1, add_zero, one_re] at h2
    linarith
  have hw := hc.mul (continuous_wave_left)
  have i1 : Integrable fun t => h t * wave t x * G (vline c σ t) :=
    (hw.mul (continuous_on_vline hG hσ.le)).integrable_of_hasCompactSupport (hsupp.mul_right.mul_right)
  have c2 : Continuous fun t : ℝ => (1 / (σ + c * t * I) : ℂ) :=
    Continuous.div continuous_const (by fun_prop) hne
  have i2 : Integrable fun t => h t * wave t x * (1 / (σ + c * t * I)) :=
    (hw.mul c2).integrable_of_hasCompactSupport (hsupp.mul_right.mul_right)
  rw [← integral_const_mul, ← integral_add i1 (i2.const_mul _)]
  refine integral_congr_ae (Eventually.of_forall fun t => ?_)
  show _ = h t * wave t x * G (vline c σ t) + A * (h t * wave t x * (1 / (σ + c * t * I)))
  rw [hGe _ (show 1 < 1 + σ by linarith), show vline c σ t - 1 = σ + c * t * I by rw [hv]; ring]
  ring

end Tauberian
