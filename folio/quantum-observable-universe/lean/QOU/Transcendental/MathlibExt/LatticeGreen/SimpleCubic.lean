import QOU.Transcendental.MathlibExt.LatticeGreen.HeunSquareSum
import QOU.Transcendental.MathlibExt.LatticeGreen.TorusEvalSteps
import QOU.Transcendental.MathlibExt.LatticeGreen.ZoneMeanGeometric
import QOU.Transcendental.MathlibExt.LatticeGreen.ZoneMeanTorusEval
import QOU.Transcendental.MathlibExt.LatticeGreen.EvenSeries

/-!
# The Green function of the simple cubic lattice is the square of a Heun function

Guttmann 2010, equation (20). The source writes the accessory parameter as `−3/4`; here the equation
has `αβz − q`, so `q = 3/4`.

Archimedean step: the integral over the zone for `|z| < 1`. The algebra is in
`QOU/MathlibExt/Heun/`.
-/

namespace LatticeGreen

open Real LatticeWalk Heun

/-- **The lattice Green function of the simple cubic lattice**, for every complex `z` with
`|z| < 1`: `(2π)⁻³ ∫ dk / (1 − z (c₁ + c₂ + c₃)/3) = F(9, 3/4; 1/4, 3/4, 1, 1/2; z²)²` (Guttmann
2010, equation (20)). -/
theorem sc_green {z : ℂ} (hz : ‖z‖ < 1) :
    ((2 * π)⁻¹ : ℂ) ^ 3 * ∫ k in Set.pi Set.univ (fun _ : Fin 3 => Set.Icc (-π) π), 1 / (1 - z * scLambda k)
      = (∑' n, heunCoeff (9 : ℂ) (3 / 4) (1 / 4) (3 / 4) 1 (1 / 2) n * (z ^ 2) ^ n) ^ 2 := by
  have hc : Continuous scLambda := by unfold scLambda; fun_prop
  have hb (k : Fin 3 → ℝ) : |scLambda k| ≤ 1 := by
    have h (i : Fin 3) := abs_le.1 (abs_cos_le_one (k i))
    unfold scLambda
    rw [abs_le]; constructor <;> linarith [h 0, h 1, h 2, (h 0).1, (h 0).2, (h 1).1, (h 1).2, (h 2).1, (h 2).2]
  have hm (n : ℕ) : zoneMean (fun k => (scLambda k : ℂ) ^ n) = (ct (scSteps ^ n) : ℂ) / 6 ^ n := by
    have e := zoneMean_torusEval (scSteps ^ n)
    simp only [map_pow, (torusEval_steps _).2.1, mul_pow] at e
    rw [zoneMean, MeasureTheory.integral_const_mul, mul_left_comm] at e
    rw [eq_div_iff (pow_ne_zero _ (by norm_num)), mul_comm]; exact e
  obtain ⟨h1, h2⟩ := zoneMean_geometric hc hb hz
  obtain ⟨h3, h4⟩ := tsum_even (w := fun n => ((scWalks n / 36 ^ n : ℚ) : ℂ)) h1
    (fun n => by rw [hm, ct_sc, pow_mul]; push_cast; norm_num) (fun n => by rw [hm, ct_sc_odd]; simp)
  have h5 := tsum_sq (a := 9) (by norm_num) nonneg_sc coeff_sq_sc h3
  refine (h2.trans (h4.trans h5)).trans ?_
  norm_num

end LatticeGreen
