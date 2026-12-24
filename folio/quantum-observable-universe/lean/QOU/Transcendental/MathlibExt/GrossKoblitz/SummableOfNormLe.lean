import QOU.Transcendental.MathlibExt.GrossKoblitz.NormDworkSeriesLeSq

/-!
# Gross–Koblitz formula: `summable_of_norm_le`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 summable_of_norm_le
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E] [CompleteSpace E] [IsUltrametricDist E]

theorem summable_of_norm_le {f : ℕ → E} {g : ℕ → ℝ} (h : ∀ n, ‖f n‖ ≤ g n)
    (hg : Tendsto g atTop (𝓝 0)) : Summable f := by
  refine NonarchimedeanAddGroup.summable_of_tendsto_cofinite_zero ?_
  rw [Nat.cofinite_eq_atTop, tendsto_zero_iff_norm_tendsto_zero]
  exact squeeze_zero (fun _ => norm_nonneg _) h hg

end MoritaGamma
