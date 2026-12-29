import QOU.Transcendental.MathlibExt.FigureEightGrowth.QPochAsymptotics.QPochInfHalfEq

/-!
# Uniform asymptotics of the infinite product: `hasSum_tele`

A step of `QPochAsymptotics`.

Archimedean step: T3 hasSum_tele
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwoCoeff)

namespace MathlibExt.FigureEightGrowth

theorem hasSum_tele (N : ℕ) (hN : 0 < N) :
    HasSum (fun m : ℕ => 4 * (N : ℝ) * (1 / ((N : ℝ) + m) - 1 / ((N : ℝ) + (m + 1 : ℕ)))) 4 := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hz : Tendsto (fun n : ℕ => 1 / ((N : ℝ) + n)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_left _ _ tendsto_natCast_atTop_atTop)
  have h0 : HasSum (fun m : ℕ => 1 / ((N : ℝ) + m) - 1 / ((N : ℝ) + (m + 1 : ℕ))) (1 / N) := by
    rw [hasSum_iff_tendsto_nat_of_nonneg]
    · simp only [Finset.sum_range_sub']
      simpa using (tendsto_const_nhds (x := 1 / ((N : ℝ) + (0:ℕ)))).sub hz
    · intro m; rw [sub_nonneg]; apply one_div_le_one_div_of_le (by positivity); push_cast; linarith
  convert h0.mul_left (4 * (N : ℝ)) using 1
  field_simp

end MathlibExt.FigureEightGrowth
