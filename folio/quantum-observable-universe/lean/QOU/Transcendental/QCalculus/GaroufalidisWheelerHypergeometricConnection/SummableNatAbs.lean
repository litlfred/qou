import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.Defs

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 15 of 61: `summable_natAbs`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 summable_natAbs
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

/-- The two-sided geometric series `Σ_{s ∈ ℤ} r^{|s|}` converges. -/
theorem summable_natAbs {r : ℝ} (h0 : 0 ≤ r) (h1 : r < 1) : Summable fun s : ℤ => r ^ s.natAbs := by
  refine Summable.of_nat_of_neg ?_ ?_ <;>
    simpa using summable_geometric_of_lt_one h0 h1

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
