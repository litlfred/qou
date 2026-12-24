import QOU.Transcendental.MathlibExt.GrossKoblitz.NormPowMulDworkCoeffLe

/-!
# Gross–Koblitz formula: `norm_rising_le`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 norm_rising_le
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

theorem norm_rising_le (k : ℕ) (x : ℤ_[p]) : ‖rising k x‖ ≤ ‖(k.factorial : ℚ_[p])‖ := by
  have := norm_ascPochhammer_le k x
  rwa [← padic_norm_e_of_padicInt, ← padic_norm_e_of_padicInt, PadicInt.coe_natCast] at this

end MoritaGamma
