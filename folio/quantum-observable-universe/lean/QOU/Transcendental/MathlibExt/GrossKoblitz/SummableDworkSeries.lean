import QOU.Transcendental.MathlibExt.GrossKoblitz.SummableOfNormLe

/-!
# Gross–Koblitz formula: `summable_dworkSeries`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 summable_dworkSeries
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E] [CompleteSpace E] [IsUltrametricDist E]

theorem summable_dworkSeries (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) (x : ℤ_[p]) :
    Summable fun n => dworkSeries p ϖ n * algebraMap ℚ_[p] E x ^ n := by
  refine summable_of_norm_le (fun n => ?_) (tendsto_coeffBound (p := p) hp2)
  rw [norm_mul, norm_pow, norm_algebraMap', padic_norm_e_of_padicInt]
  refine (mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) (norm_le_one x))).trans
    ((norm_dworkSeries_le hp2 hϖ n).trans (mul_le_of_le_one_left (norm_nonneg _)
      (pow_le_one₀ (norm_nonneg _) (norm_uniformizer_lt_one hϖ).le)))

end MoritaGamma
