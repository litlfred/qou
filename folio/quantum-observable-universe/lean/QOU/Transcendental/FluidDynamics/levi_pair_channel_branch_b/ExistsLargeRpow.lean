import QOU.Transcendental.FluidDynamics.levi_growth_trichotomy

/-!
# `levi_pair_channel_branch_b`, step 1 of 3: `exists_large_rpow`

Split from `QOU.Transcendental.FluidDynamics.levi_pair_channel_branch_b` so that each module carries one archimedean step
(issue #12834). The file's overview is in `levi_pair_channel_branch_b.lean`.

Archimedean step: T3 exists_large_rpow
-/

namespace QOU.FluidDynamics

open Real

/-- **Every positive level is eventually exceeded by `n^e`, `e > 0`** — the
    one archimedean fact all three growth arguments below need, factored out
    so each of them is bookkeeping.  Returns an index that is also `≥ M`. -/
theorem exists_large_rpow (c : ℝ) (hc : 0 ≤ c) (e : ℝ) (he : 0 < e) (M : ℕ) :
    ∃ n : ℕ, M ≤ n ∧ c < (n : ℝ) ^ e := by
  obtain ⟨n, hn⟩ := exists_nat_gt (max (c ^ (1 / e)) (M : ℝ))
  have hMn : (M : ℝ) < (n : ℝ) := lt_of_le_of_lt (le_max_right _ _) hn
  have hMn' : M ≤ n := by exact_mod_cast hMn.le
  refine ⟨n, hMn', ?_⟩
  have hcn : c ^ (1 / e) < (n : ℝ) := lt_of_le_of_lt (le_max_left _ _) hn
  have hc0 : (0 : ℝ) ≤ c ^ (1 / e) := Real.rpow_nonneg hc _
  have hstep : (c ^ (1 / e)) ^ e < (n : ℝ) ^ e := Real.rpow_lt_rpow hc0 hcn he
  rwa [← Real.rpow_mul hc, show 1 / e * e = 1 by field_simp, Real.rpow_one] at hstep

end QOU.FluidDynamics
