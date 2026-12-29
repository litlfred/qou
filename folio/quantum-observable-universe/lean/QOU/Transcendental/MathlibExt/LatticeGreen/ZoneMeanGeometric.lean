import Mathlib.MeasureTheory.Integral.DominatedConvergence
import QOU.Transcendental.MathlibExt.LatticeGreen.Basic

/-!
# The Green function is the generating function of the moments

Archimedean step: the geometric series is integrated term by term.
-/

namespace LatticeGreen

open Real MeasureTheory

/-- **The mean of `1/(1 − z λ)` is the generating function of the moments of `λ`**, for a continuous
`λ` with values in `[−1, 1]` and `|z| < 1`; the series converges absolutely. -/
theorem zoneMean_geometric {l : (Fin 3 → ℝ) → ℝ} (hl : Continuous l) (hl1 : ∀ k, |l k| ≤ 1) {z : ℂ} (hz : ‖z‖ < 1) :
    Summable (fun n : ℕ => ‖zoneMean (fun k => (l k : ℂ) ^ n) * z ^ n‖)
      ∧ zoneMean (fun k => 1 / (1 - z * l k)) = ∑' n : ℕ, zoneMean (fun k => (l k : ℂ) ^ n) * z ^ n := by
  set S := Set.pi Set.univ (fun _ : Fin 3 => Set.Icc (-π) π)
  have hS : IsCompact S := isCompact_univ_pi fun _ => isCompact_Icc
  haveI : IsFiniteMeasure (volume.restrict S) := ⟨by rw [Measure.restrict_apply_univ]; exact hS.measure_lt_top⟩
  have hle (n : ℕ) (k : Fin 3 → ℝ) : ‖(l k : ℂ) ^ n‖ ≤ 1 := by
    rw [norm_pow, Complex.norm_real, norm_eq_abs]; exact pow_le_one₀ (abs_nonneg _) (hl1 k)
  have hc (n : ℕ) : Continuous fun k => (l k : ℂ) ^ n := by fun_prop
  have hgeo := summable_geometric_of_lt_one (norm_nonneg z) hz
  have hlt (k : Fin 3 → ℝ) : ‖z * l k‖ < 1 := by
    have := hle 1 k; rw [pow_one] at this
    rw [norm_mul]; nlinarith [norm_nonneg z]
  constructor
  · refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun n => ?_)
      (hgeo.mul_left (‖((2 * π)⁻¹ : ℂ) ^ 3‖ * volume.real S))
    rw [norm_mul, norm_pow, zoneMean, norm_mul]
    refine mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)) (by positivity)
    have := norm_setIntegral_le_of_norm_le_const (μ := volume) (C := 1) hS.measure_lt_top fun k _ => hle n k
    rwa [one_mul] at this
  · have h := hasSum_integral_of_dominated_convergence (μ := volume.restrict S) (F := fun n k => (l k : ℂ) ^ n * z ^ n)
      (f := fun k => 1 / (1 - z * l k)) (fun n _ => ‖z‖ ^ n)
      (fun n => ((hc n).mul continuous_const).aestronglyMeasurable)
      (fun n => Filter.Eventually.of_forall fun k => by
        rw [norm_mul, norm_pow z]; exact mul_le_of_le_one_left (by positivity) (hle n k))
      (Filter.Eventually.of_forall fun _ => hgeo) (integrable_const _)
      (Filter.Eventually.of_forall fun k => by
        have := hasSum_geometric_of_norm_lt_one (hlt k)
        (try dsimp only); rw [one_div]; simpa only [mul_pow, mul_comm] using this)
    simp only [integral_mul_const] at h
    simp only [zoneMean]
    rw [← h.tsum_eq, ← tsum_mul_left]
    exact tsum_congr fun n => by ring

end LatticeGreen
