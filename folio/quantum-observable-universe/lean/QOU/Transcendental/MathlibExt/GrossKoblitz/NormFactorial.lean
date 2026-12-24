import QOU.Transcendental.MathlibExt.GrossKoblitz.NormGammaDiffLe

/-!
# Gross–Koblitz formula: `norm_factorial`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 norm_factorial
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

theorem norm_factorial (k : ℕ) :
    ‖(k.factorial : ℚ_[p])‖ = ‖(p : ℚ_[p])‖ ^ padicValNat p k.factorial := by
  rw [Padic.norm_eq_zpow_neg_valuation (Nat.cast_ne_zero.mpr k.factorial_ne_zero),
    Padic.valuation_natCast, Padic.norm_p, inv_pow, zpow_neg, zpow_natCast]

end MoritaGamma
