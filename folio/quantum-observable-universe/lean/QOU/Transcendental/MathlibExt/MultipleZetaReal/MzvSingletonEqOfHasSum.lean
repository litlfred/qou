import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvMul
import QOU.Transcendental.MathlibExt.MultipleZetaReal

/-!
# `MultipleZetaReal`, step 6 of 11: `mzv_singleton_eq_of_hasSum`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mzv_singleton_eq_of_hasSum
-/

namespace MZV

open Finset Filter Topology Real

/-- In depth one, `ζ(s) = ∑_{n ≥ 1} n^{-s}`. -/
theorem mzv_singleton_eq_of_hasSum {s : ℕ} (hs : 2 ≤ s) {a : ℝ}
    (h : HasSum (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ s) a) : mzv [s] = a := by
  refine tendsto_nhds_unique (tendsto_zetaTrunc (admissible_singleton hs)) ?_
  rw [show zetaTrunc [s] = fun N => ∑ n ∈ range N, 1 / ((n : ℝ) + 1) ^ s from
    funext (zetaTrunc_singleton s)]
  exact h.tendsto_sum_nat

end MZV
