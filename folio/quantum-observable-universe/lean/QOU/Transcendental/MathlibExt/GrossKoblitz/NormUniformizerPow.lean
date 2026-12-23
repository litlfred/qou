import QOU.Transcendental.MathlibExt.GrossKoblitz.SumDworkCoeffEqGammaZp

/-!
# Gross–Koblitz formula: `norm_uniformizer_pow`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 norm_uniformizer_pow
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E]

theorem norm_uniformizer_pow {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) : ‖ϖ‖ ^ (p - 1) = (p : ℝ)⁻¹ := by
  rw [← norm_pow, hϖ, norm_neg, ← map_natCast (algebraMap ℚ_[p] E), norm_algebraMap', Padic.norm_p]

end MoritaGamma
