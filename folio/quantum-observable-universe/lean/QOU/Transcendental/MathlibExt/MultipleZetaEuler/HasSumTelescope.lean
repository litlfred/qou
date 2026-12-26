import QOU.Transcendental.MathlibExt.MultipleZetaEuler
import QOU.Transcendental.MathlibExt.MultipleZetaReal
import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvTwoTwo

/-!
# `MultipleZetaEuler`, step 4 of 5: `hasSum_telescope`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasSum_telescope
-/

namespace MZV
open Finset Filter Topology
open scoped ENNReal

/-- `∑_{k ≥ 0} 1 / ((n+1)(k+1)(n+k+2)) = H_{n+1} / (n+1)²`. -/
theorem hasSum_telescope (n : ℕ) :
    HasSum (fun k : ℕ => 1 / (((n : ℝ) + 1) * ((k : ℝ) + 1) * ((n : ℝ) + k + 2)))
      (zetaTrunc [1] (n + 1) / ((n : ℝ) + 1) ^ 2) := by
  rw [hasSum_iff_tendsto_nat_of_nonneg (fun k => by positivity)]
  simp only [sum_telescope]
  have hS : Tendsto (fun K : ℕ => ∑ i ∈ range (n + 1), 1 / ((K : ℝ) + i + 1)) atTop (𝓝 0) := by
    have := tendsto_finset_sum (range (n + 1)) fun (i : ℕ) _ =>
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat i))
    simpa [Function.comp_def, Nat.cast_add] using this
  simpa using (tendsto_const_nhds.sub hS).div_const (((n : ℝ) + 1) ^ 2)
end MZV
