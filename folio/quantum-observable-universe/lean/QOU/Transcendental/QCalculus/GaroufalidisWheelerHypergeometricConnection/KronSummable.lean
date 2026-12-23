import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KronBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.SummableNatAbs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 16 of 61: `kron_summable`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kron_summable
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

variable {q : ℂ}

/-- The Kronecker series `Σ_s t^s/(1 − A q^s)` converges absolutely for `|q| < |t| < 1`. -/
theorem kron_summable (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (hA0 : A ≠ 0) (hA : ∀ s : ℤ, 1 - A * q ^ s ≠ 0)
    {t : ℂ} (h1 : ‖q‖ < ‖t‖) (h2 : ‖t‖ < 1) : Summable fun s : ℤ => ‖t ^ s * (1 - A * q ^ s)⁻¹‖ := by
  obtain ⟨C, r, _, hr, hr1, h⟩ := kron_bound hq0 hq hA0 hA h1 h2
  exact Summable.of_nonneg_of_le (fun _ => norm_nonneg _) h ((summable_natAbs hr hr1).mul_left C)

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
