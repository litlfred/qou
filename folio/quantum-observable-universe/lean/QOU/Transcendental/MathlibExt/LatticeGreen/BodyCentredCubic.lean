import QOU.Transcendental.MathlibExt.LatticeGreen.HeunSquareSum
import QOU.Transcendental.MathlibExt.LatticeGreen.TorusEvalSteps
import QOU.Transcendental.MathlibExt.LatticeGreen.ZoneMeanGeometric
import QOU.Transcendental.MathlibExt.LatticeGreen.ZoneMeanTorusEval
import QOU.Transcendental.MathlibExt.LatticeGreen.EvenSeries

/-!
# The Green function of the body-centred cubic lattice is the square of a hypergeometric function

Guttmann 2010, equation (21), prints `₂F₁(1/4, −1/4; 1; z²)²`; the correct function is
`₂F₁(1/4, 1/4; 1; z²)²`, written here as the Heun function `F(−1, −1/16; 1/4, 1/4, 1, 1/2)`, which
satisfies the hypergeometric equation (`Heun.IsHeun.gauss`).

Archimedean step: the integral over the zone for `|z| < 1`. The algebra is in
`QOU/MathlibExt/Heun/`.
-/

namespace LatticeGreen

open Real LatticeWalk Heun

/-- **The lattice Green function of the body-centred cubic lattice**, for every complex `z` with
`|z| < 1`: `(2π)⁻³ ∫ dk / (1 − z c₁c₂c₃) = ₂F₁(1/4, 1/4; 1; z²)²` (Guttmann 2010, equation (21),
corrected). -/
theorem bcc_green {z : ℂ} (hz : ‖z‖ < 1) :
    ((2 * π)⁻¹ : ℂ) ^ 3 * ∫ k in Set.pi Set.univ (fun _ : Fin 3 => Set.Icc (-π) π), 1 / (1 - z * bccLambda k)
      = (∑' n, heunCoeff (-1 : ℂ) (-1 / 16) (1 / 4) (1 / 4) 1 (1 / 2) n * (z ^ 2) ^ n) ^ 2 := by
  have hc : Continuous bccLambda := by unfold bccLambda; fun_prop
  have hb (k : Fin 3 → ℝ) : |bccLambda k| ≤ 1 := by
    unfold bccLambda
    rw [abs_mul, abs_mul]
    exact mul_le_one₀ (mul_le_one₀ (abs_cos_le_one _) (abs_nonneg _) (abs_cos_le_one _)) (abs_nonneg _) (abs_cos_le_one _)
  have hm (n : ℕ) : zoneMean (fun k => (bccLambda k : ℂ) ^ n) = (ct (bccSteps ^ n) : ℂ) / 8 ^ n := by
    have e := zoneMean_torusEval (bccSteps ^ n)
    simp only [map_pow, (torusEval_steps _).2.2.1, mul_pow] at e
    rw [zoneMean, MeasureTheory.integral_const_mul, mul_left_comm] at e
    rw [eq_div_iff (pow_ne_zero _ (by norm_num)), mul_comm]; exact e
  obtain ⟨h1, h2⟩ := zoneMean_geometric hc hb hz
  obtain ⟨h3, h4⟩ := tsum_even (w := fun n => ((bccWalks n / 64 ^ n : ℚ) : ℂ)) h1
    (fun n => by rw [hm, ct_bcc, pow_mul]; push_cast; norm_num) (fun n => by rw [hm, ct_bcc_odd]; simp)
  have h5 := tsum_sq (a := -1) (by norm_num) nonneg_bcc coeff_sq_bcc h3
  refine (h2.trans (h4.trans h5)).trans ?_
  norm_num

end LatticeGreen
