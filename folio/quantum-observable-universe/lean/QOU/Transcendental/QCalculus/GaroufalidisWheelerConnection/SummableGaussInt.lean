import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableGauss

/-!
# `GaroufalidisWheelerConnection`, step 12 of 109: `summable_gauss_int`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 summable_gauss_int
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- The two-sided Gaussian sum `Σ_j ρ^{j²} A^{|j|}` converges for `0 < ρ < 1`. -/
theorem summable_gauss_int {ρ A : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) (hA : 0 < A) :
    Summable fun j : ℤ => ρ ^ (j.natAbs ^ 2) * A ^ j.natAbs := by
  refine Summable.of_nat_of_neg ?_ ?_ <;> simpa using summable_gauss h0 h1 hA

end QOU.QCalculus.GaroufalidisWheelerConnection
