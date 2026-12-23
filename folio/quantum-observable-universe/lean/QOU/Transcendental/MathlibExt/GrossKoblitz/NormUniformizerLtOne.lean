import QOU.Transcendental.MathlibExt.GrossKoblitz.NormUniformizerPow

/-!
# Gross–Koblitz formula: `norm_uniformizer_lt_one`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 norm_uniformizer_lt_one
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E]

theorem norm_uniformizer_lt_one {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) : ‖ϖ‖ < 1 := by
  by_contra h
  have h1 := one_le_pow₀ (n := p - 1) (not_lt.mp h)
  rw [norm_uniformizer_pow hϖ] at h1
  exact absurd h1 (not_le.mpr (inv_lt_one_of_one_lt₀ (by exact_mod_cast hp.out.one_lt)))

end MoritaGamma
