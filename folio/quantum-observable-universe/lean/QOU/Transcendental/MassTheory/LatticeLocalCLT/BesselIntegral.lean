import QOU.Transcendental.MassTheory.LatticeLocalCLT.WallisEven
import QOU.Transcendental.MassTheory.LatticeLocalCLT.WallisOdd
import QOU.Transcendental.MassTheory.QWalkHeatKernel
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# `LatticeLocalCLT`, step 8 of 11: `∫_{−π}^{π} e^{2t cos k} dk = 2π I₀(2t)`

The overview is in `LatticeLocalCLT.lean`.

Expand `exp(2t cos k) = Σ_m (2t cos k)^m / m!` (the divided-power exponential tower), integrate
term by term (dominated by `|2t|^m / m!`), and evaluate with Wallis: the odd terms vanish and
the `2j`-th term is `(2t)^{2j}/(2j)! · 2π(2j)!/(4ʲ(j!)²) = 2π t^{2j}/(j!)²`, which is `2π` times
the `j`-th term of the corpus's `besselI 0 t` (`QWalkHeatKernel`). This is DLMF 10.32.1, proved
here rather than cited.

Archimedean step: T2 integral_exp_two_mul_cos
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace LatticeLocalCLT

open Real MeasureTheory
open scoped Nat
open QOU.Transcendental.MassTheory.QWalkHeatKernel

/-- **Integral representation of `I₀`.** `∫_{−π}^{π} exp(2t cos k) dk = 2π · I₀(2t)`. -/
theorem integral_exp_two_mul_cos (t : ℝ) :
    ∫ k in (-π)..π, exp (2 * t * cos k) = 2 * π * besselI 0 t := by
  have hpi := pi_pos
  have hs : HasSum (fun m : ℕ => ∫ k in (-π)..π, (2 * t * cos k) ^ m / (m ! : ℝ))
      (∫ k in (-π)..π, exp (2 * t * cos k)) := by
    refine intervalIntegral.hasSum_integral_of_dominated_convergence
      (fun m _ => |2 * t| ^ m / (m ! : ℝ)) (fun m => (Continuous.aestronglyMeasurable
        (by fun_prop))) ?_ ?_ ?_ ?_
    · intro m
      refine ae_of_all _ (fun k _ => ?_)
      have hc : |2 * t * cos k| ≤ |2 * t| := by
        rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (abs_cos_le_one k)
      rw [Real.norm_eq_abs, abs_div, abs_pow, Nat.abs_cast]
      exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) hc m) (by positivity)
    · exact ae_of_all _ (fun _ _ => Real.summable_pow_div_factorial _)
    · exact intervalIntegrable_const
    · refine ae_of_all _ (fun k _ => ?_)
      have := NormedSpace.expSeries_div_hasSum_exp (2 * t * cos k)
      rwa [← Real.exp_eq_exp_ℝ] at this
  have hterm : ∀ m : ℕ, ∫ k in (-π)..π, (2 * t * cos k) ^ m / (m ! : ℝ) =
      (2 * t) ^ m / (m ! : ℝ) * ∫ k in (-π)..π, cos k ^ m := by
    intro m
    rw [← intervalIntegral.integral_const_mul]
    congr 1; ext k; rw [mul_pow]; ring
  simp only [hterm] at hs
  have hb : HasSum (fun m : ℕ => (2 * t) ^ m / (m ! : ℝ) * ∫ k in (-π)..π, cos k ^ m)
      (2 * π * besselI 0 t + 0) := by
    refine HasSum.even_add_odd ?_ ?_
    · have := ((summable_besselTerm 0 t).hasSum).mul_left (2 * π)
      convert this using 1
      funext j
      rw [wallis_even]
      unfold besselTerm
      simp only [add_zero]
      rw [mul_pow, pow_mul]
      have h1 : ((2 * j)! : ℝ) ≠ 0 := by positivity
      have h2 : ((j)! : ℝ) ≠ 0 := by positivity
      field_simp
      ring
      try rfl
    · simp only [wallis_odd, mul_zero]; exact hasSum_zero
  rw [add_zero] at hb
  exact hs.unique hb

end LatticeLocalCLT
end QOU.Archimedean
