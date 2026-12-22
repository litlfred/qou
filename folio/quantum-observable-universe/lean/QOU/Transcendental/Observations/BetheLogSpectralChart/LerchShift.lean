import QOU.Observations.BetheLogSpectralChart
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Analysis.Complex.Basic

/-!
# Bethe-log chart: the Lerch shift for the sums

The archimedean half of `QOU.Observations.BetheLogSpectralChart`, kept behind `QOU/Transcendental/` (transcendental boundary,
owner 2026-11-27): one archimedean step per module.

Archimedean step: T2 lerch_shift
-/

namespace QOU.Observations.BetheLogSpectralChart

open Finset

/-- Lerch functional equation for the sums: if `Σ z^k/(k+1+a)` has sum `S`,
then `Σ z^k/(k+a)` has sum `1/a + z S`. -/
theorem lerch_shift (z a S : ℂ) (h : HasSum (fun k : ℕ => z ^ k / (k + 1 + a)) S) :
    HasSum (fun k : ℕ => z ^ k / (k + a)) (1 / a + z * S) := by
  refine (hasSum_nat_add_iff' 1).mp ?_
  have e : (1 / a + z * S) - ∑ i ∈ range 1, z ^ i / ((i : ℂ) + a) = z * S := by simp
  rw [e]
  convert h.mul_left z using 1
  funext k; push_cast; ring

end QOU.Observations.BetheLogSpectralChart
