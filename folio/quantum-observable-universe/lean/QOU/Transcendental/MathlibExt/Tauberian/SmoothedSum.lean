import QOU.Transcendental.MathlibExt.Tauberian.Wave
import QOU.Core.Tauberian.VerticalLine
import Mathlib.NumberTheory.LSeries.Convergence

/-!
# The smoothed sum and the Dirichlet series

A sum of the terms `a n n^{-1-σ}`, weighted with a Fourier transform at `log n`, is an integral of the Dirichlet series over the
line `Re s = 1 + σ`.

Archimedean step: T3 `smoothed_eq`
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex FourierTransform Filter Topology Set

variable {a : ℕ → ℝ} {h : ℝ → ℂ}

/-- **The smoothed sum**, written with the Dirichlet series on a line `Re s = 1 + σ`. -/
theorem smoothed_eq (hs : ∀ s : ℂ, 1 < s.re → LSeriesSummable (fun n => (a n : ℂ)) s) (hc : Continuous h)
    (hi : Integrable h) (R : ℝ) {σ : ℝ} (hσ : 0 < σ) (y : ℝ) :
    HasSum (fun n : ℕ => LSeries.term (fun n => (a n : ℂ)) (1 + σ) n * 𝓕 h (R * (Real.log n - y)))
      (∫ t, h t * wave t (-(R * y)) * LSeries (fun n => (a n : ℂ)) (vline (2 * Real.pi * R) σ t)) := by
  have norm_wave : ∀ t x, ‖wave t x‖ = 1 := fun _ _ => norm_exp_ofReal_mul_I _
  have continuous_wave : Continuous fun p : ℝ × ℝ => wave p.1 p.2 := by unfold wave; fun_prop
  have wave_add : ∀ t x y, wave t (x + y) = wave t x * wave t y := fun t x y => by
    rw [wave, wave, wave, ← Complex.exp_add]; congr 1; push_cast; ring
  have hv : ∀ t : ℝ, vline (2 * Real.pi * R) σ t = 1 + σ + 2 * Real.pi * R * t * I := fun t => by
    rw [vline_eq]; push_cast; ring
  simp only [hv]
  -- the terms of the series on a vertical line
  have term_line : ∀ (t : ℝ) (n : ℕ), LSeries.term (fun n => (a n : ℂ)) (1 + σ + 2 * Real.pi * R * t * I) n =
      wave t (R * Real.log n) * LSeries.term (fun n => (a n : ℂ)) (1 + σ) n := fun t n => by
    rcases eq_or_ne n 0 with rfl | hn
    · simp
    have hn' : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hn
    rw [LSeries.term_of_ne_zero hn, LSeries.term_of_ne_zero hn, cpow_add _ _ hn', cpow_def_of_ne_zero hn' (_ * I),
      ← natCast_log, div_mul_eq_div_div, div_eq_mul_inv _ (cexp _), ← Complex.exp_neg, mul_comm, wave]
    congr 2; push_cast; ring
  set b := LSeries.term (fun n => (a n : ℂ)) (1 + σ) with hb
  have hre : ∀ t : ℝ, 1 < (1 + σ + 2 * Real.pi * R * t * I : ℂ).re := fun t => by
    have : (1 + σ + 2 * Real.pi * R * t * I : ℂ) = ((1 + σ : ℝ) : ℂ) + ((2 * Real.pi * R * t : ℝ) : ℂ) * I := by
      push_cast; ring
    rw [this, add_re, ofReal_re, re_ofReal_mul, I_re]; linarith
  have hb1 : Summable b := by
    have := hs (1 + σ) (by rw [← ofReal_one, ← ofReal_add, ofReal_re]; linarith)
    exact this
  let F : ℕ → ℝ → ℂ := fun n t => b n * (wave t (R * (Real.log n - y)) * h t)
  have hFi : ∀ n, Integrable (F n) := fun n =>
    ((hi.norm.mono' (((continuous_wave.comp (continuous_id.prodMk continuous_const)).mul hc).aestronglyMeasurable)
      (Eventually.of_forall fun t => by rw [norm_mul]; simp [norm_wave])).const_mul (b n))
  have hFn : ∀ n, ∫ t, ‖F n t‖ = ‖b n‖ * ∫ t, ‖h t‖ := fun n => by
    rw [← integral_const_mul]
    exact integral_congr_ae (Eventually.of_forall fun t => by simp [F, norm_wave])
  have h1 := hasSum_integral_of_summable_integral_norm (F := F) hFi (by
    simp only [hFn]; exact hb1.norm.mul_right _)
  have h2 : ∀ n, ∫ t, F n t = b n * 𝓕 h (R * (Real.log n - y)) := fun n => by
    rw [fourier_eq, ← integral_const_mul]
  simp only [h2] at h1
  convert h1 using 1
  refine integral_congr_ae (Eventually.of_forall fun t => ?_)
  have h3 : HasSum (fun n : ℕ => wave t (R * Real.log n) * b n)
      (LSeries (fun n => (a n : ℂ)) (1 + σ + 2 * Real.pi * R * t * I)) := by
    have := (hs _ (hre t)).hasSum
    rw [show (fun n : ℕ => wave t (R * Real.log n) * b n) = LSeries.term (fun n => (a n : ℂ))
      (1 + σ + 2 * Real.pi * R * t * I) from funext fun n => (term_line t n).symm]
    exact this
  refine (((h3.mul_left (h t * wave t (-(R * y)))).congr_fun fun n => ?_).tsum_eq).symm
  show b n * (wave t (R * (Real.log n - y)) * h t) = _
  rw [show R * (Real.log n - y) = R * Real.log n + -(R * y) by ring, wave_add]; ring

end Tauberian
