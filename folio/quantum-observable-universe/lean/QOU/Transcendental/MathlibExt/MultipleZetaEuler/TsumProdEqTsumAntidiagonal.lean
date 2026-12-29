import QOU.Transcendental.MathlibExt.MultipleZetaEuler.HasSumMzvCons
import QOU.Transcendental.MathlibExt.MultipleZetaReal
import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvTwoTwo

/-!
# `MultipleZetaEuler`, step 2 of 5: `tsum_prod_eq_tsum_antidiagonal`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 tsum_prod_eq_tsum_antidiagonal
-/

namespace MZV
open Finset Filter Topology
open scoped ENNReal

/-- Grouping a double series of `ℝ≥0∞` by antidiagonals. -/
theorem tsum_prod_eq_tsum_antidiagonal (F : ℕ × ℕ → ℝ≥0∞) :
    ∑' p, F p = ∑' j, ∑ p ∈ antidiagonal j, F p := by
  rw [← (Finset.HasAntidiagonal.sigmaAntidiagonalEquivProd (A := ℕ)).tsum_eq, ENNReal.tsum_sigma']
  congr 1
  funext j
  exact Finset.tsum_subtype (antidiagonal j) F
end MZV
