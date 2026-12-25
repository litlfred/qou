import QOU.Transcendental.MathlibExt.MultipleZetaReal
import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvTwoTwo

/-!
# `MultipleZetaEuler`, step 1 of 5: `hasSum_mzv_cons`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasSum_mzv_cons
-/

namespace MZV

open Finset Filter Topology
open scoped ENNReal

/-- A multiple zeta value of an admissible word as the sum of its outermost series. -/
theorem hasSum_mzv_cons {s : ℕ} {l : List ℕ} (h : Admissible (s :: l)) :
    HasSum (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ s * zetaTrunc l n) (mzv (s :: l)) := by
  rw [hasSum_iff_tendsto_nat_of_nonneg
    (fun n => mul_nonneg (by positivity) (zetaTrunc_nonneg l n))]
  have : (fun N => ∑ n ∈ range N, 1 / ((n : ℝ) + 1) ^ s * zetaTrunc l n) = zetaTrunc (s :: l) :=
    funext fun N => (zetaTrunc_cons s l N).symm
  rw [this]
  exact tendsto_zetaTrunc h
end MZV
