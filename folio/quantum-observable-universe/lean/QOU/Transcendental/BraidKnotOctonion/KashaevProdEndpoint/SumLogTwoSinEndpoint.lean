import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint.KashaevProdEndpoint
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.MathlibExt.RootsOfUnityProduct

/-!
# `KashaevProdEndpoint`, step 3 of 5: `sum_log_two_sin_endpoint`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_log_two_sin_endpoint
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- The same as a statement about `s_k`: `s_{N-1} = −log N`, where
`s_k = −∑_{j=1}^k log(2 sin(jπ/N))`.  This is the value the refined
Euler–Maclaurin expansion must return at `k = N-1`. -/
theorem sum_log_two_sin_endpoint {N : ℕ} (hN : N ≠ 0) :
    ∑ j ∈ Finset.Ico 1 N, Real.log (2 * Real.sin ((j : ℝ) * π / N))
      = Real.log N := by
  have hpos : ∀ j ∈ Finset.Ico 1 N, (0 : ℝ) < 2 * Real.sin ((j : ℝ) * π / N) := by
    intro j hj
    rw [Finset.mem_Ico] at hj
    have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
    have hjpos : (0 : ℝ) < (j : ℝ) * π / N := by
      have : (0 : ℝ) < (j : ℝ) := by exact_mod_cast hj.1
      positivity
    have hjlt : (j : ℝ) * π / N < π := by
      rw [div_lt_iff₀ hNR]
      have : (j : ℝ) < N := by exact_mod_cast hj.2
      nlinarith [Real.pi_pos]
    have := Real.sin_pos_of_pos_of_lt_pi hjpos hjlt
    linarith
  rw [← Real.log_prod _ _ (fun j hj => ne_of_gt (hpos j hj))]
  rw [MathlibExt.prod_two_sin_pi_div N hN]


end QOU.Knot.FigureEightVolume
