import QOU.Transcendental.MathlibExt.LatticeGreen.HeunSquareSum
import QOU.Transcendental.MathlibExt.LatticeGreen.TorusEvalSteps
import QOU.Transcendental.MathlibExt.LatticeGreen.ZoneMeanGeometric
import QOU.Transcendental.MathlibExt.LatticeGreen.ZoneMeanTorusEval

/-!
# The Green function of the face-centred cubic lattice is the square of a Heun function

Guttmann 2010, equation (22), with the last parameter corrected from `1` to `1/2`: with `1` the
formula fails at `z³` (`Heun.sq_fcc_as_printed_false`). The accessory parameter is `0`, so its sign
convention does not matter.

Archimedean step: the integral over the zone for `|z| < 1`. The algebra is in
`QOU/MathlibExt/Heun/`.
-/

namespace LatticeGreen

open Real LatticeWalk Heun

/-- **The lattice Green function of the face-centred cubic lattice**, for every complex `z` with
`|z| < 1`: `(2π)⁻³ ∫ dk / (1 − z λ(k)) = F(−3, 0; 1/2, 1, 1, 1/2; z)²`, where
`λ = (c₁c₂ + c₂c₃ + c₁c₃)/3`.

Cited result: arxiv-1004.1435v1#equation:22 (last parameter corrected) -/
theorem fcc_green {z : ℂ} (hz : ‖z‖ < 1) :
    ((2 * π)⁻¹ : ℂ) ^ 3 * ∫ k in Set.pi Set.univ (fun _ : Fin 3 => Set.Icc (-π) π),
        1 / (1 - z * MathlibExt.CitedLattice.fccLambda k)
      = (∑' n, heunCoeff (-3 : ℂ) 0 (1 / 2) 1 1 (1 / 2) n * z ^ n) ^ 2 := by
  have hc : Continuous MathlibExt.CitedLattice.fccLambda := by unfold MathlibExt.CitedLattice.fccLambda; fun_prop
  have hb (k : Fin 3 → ℝ) : |MathlibExt.CitedLattice.fccLambda k| ≤ 1 := by
    have h (i j : Fin 3) : |cos (k i) * cos (k j)| ≤ 1 := by
      rw [abs_mul]; exact mul_le_one₀ (abs_cos_le_one _) (abs_nonneg _) (abs_cos_le_one _)
    have h1 := abs_le.1 (h 0 1); have h2 := abs_le.1 (h 1 2); have h3 := abs_le.1 (h 0 2)
    unfold MathlibExt.CitedLattice.fccLambda
    rw [abs_le]; constructor <;> linarith
  have hm (n : ℕ) : zoneMean (fun k => (MathlibExt.CitedLattice.fccLambda k : ℂ) ^ n) = ((fccWalks n / 12 ^ n : ℚ) : ℂ) := by
    have e := zoneMean_torusEval (fccSteps ^ n)
    simp only [map_pow, (torusEval_steps _).1, mul_pow, ct_fcc] at e
    rw [zoneMean, MeasureTheory.integral_const_mul, mul_left_comm] at e
    push_cast
    rw [eq_div_iff (pow_ne_zero _ (by norm_num)), mul_comm]; exact e
  obtain ⟨h1, h2⟩ := zoneMean_geometric hc hb hz
  simp only [hm] at h1 h2
  have h3 := tsum_sq (a := -3) (by norm_num) nonneg_fcc coeff_sq_fcc h1
  refine (h2.trans h3).trans ?_
  norm_num

end LatticeGreen
