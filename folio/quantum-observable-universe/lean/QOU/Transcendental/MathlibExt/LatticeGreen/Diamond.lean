import QOU.Transcendental.MathlibExt.LatticeGreen.HeunSquareSum
import QOU.Transcendental.MathlibExt.LatticeGreen.TorusEvalSteps
import QOU.Transcendental.MathlibExt.LatticeGreen.ZoneMeanGeometric
import QOU.Transcendental.MathlibExt.LatticeGreen.ZoneMeanTorusEval

/-!
# The Green function of the diamond lattice is the square of a Heun function

Guttmann 2010, equation (23). The source writes the accessory parameter as `−1/2`; here the equation
has `αβz − q`, so `q = 1/2`.

Archimedean step: the integral over the zone for `|z| < 1`. The algebra is in
`QOU/MathlibExt/Heun/`.
-/

namespace LatticeGreen

open Real LatticeWalk Heun

/-- **The lattice Green function of the diamond lattice**, for every complex `z` with `|z| < 1`:
`(2π)⁻³ ∫ dk / (1 − z² (1 + c₁c₂ + c₁c₃ + c₂c₃)/4) = F(4, 1/2; 1/2, 1/2, 1, 1/2; z²)²` (Guttmann
2010, equation (23)). -/
theorem diamond_green {z : ℂ} (hz : ‖z‖ < 1) :
    ((2 * π)⁻¹ : ℂ) ^ 3 * ∫ k in Set.pi Set.univ (fun _ : Fin 3 => Set.Icc (-π) π), 1 / (1 - z ^ 2 * diamondLambda k)
      = (∑' n, heunCoeff (4 : ℂ) (1 / 2) (1 / 2) (1 / 2) 1 (1 / 2) n * (z ^ 2) ^ n) ^ 2 := by
  have hc : Continuous diamondLambda := by unfold diamondLambda; fun_prop
  have hb (k : Fin 3 → ℝ) : |diamondLambda k| ≤ 1 := by
    have h (i j : Fin 3) : |cos (k i) * cos (k j)| ≤ 1 := by
      rw [abs_mul]; exact mul_le_one₀ (abs_cos_le_one _) (abs_nonneg _) (abs_cos_le_one _)
    have h1 := abs_le.1 (h 0 1); have h2 := abs_le.1 (h 1 2); have h3 := abs_le.1 (h 0 2)
    unfold diamondLambda
    rw [abs_le]; constructor <;> linarith
  have hm (n : ℕ) : zoneMean (fun k => (diamondLambda k : ℂ) ^ n) = ((diamondWalks n / 16 ^ n : ℚ) : ℂ) := by
    have e := zoneMean_torusEval ((bonds 1 * bonds (-1)) ^ n)
    rw [ct_diamond] at e
    simp only [map_pow, (torusEval_steps _).2.2.2] at e
    simp only [mul_pow] at e
    rw [zoneMean, MeasureTheory.integral_const_mul, mul_left_comm] at e
    push_cast
    rw [eq_div_iff (pow_ne_zero _ (by norm_num)), mul_comm]; exact e
  obtain ⟨h1, h2⟩ := zoneMean_geometric hc hb (z := z ^ 2) (by rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hz two_ne_zero)
  simp only [hm] at h1 h2
  have h3 := tsum_sq (a := 4) (by norm_num) nonneg_diamond coeff_sq_diamond h1
  refine (h2.trans h3).trans ?_
  norm_num

end LatticeGreen
