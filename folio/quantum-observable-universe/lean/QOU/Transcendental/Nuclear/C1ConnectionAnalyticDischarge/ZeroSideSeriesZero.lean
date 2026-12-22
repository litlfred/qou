import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Meromorphic.Basic
import QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville.ConstOfDifferentiableOnComplZeroMulPeriodic
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus.QThetaCAnalyticOrderAtNegZpow
import QOU.Transcendental.Nuclear.C1SeriesConvergence
import QOU.Transcendental.Nuclear.C1SeriesConvergence.SummableZeroSideCoeff
import QOU.Transcendental.Nuclear.C1ConnectionAlgebraicIdentities
import QOU.Transcendental.Nuclear.C1ConnectionAlgebraicIdentities.LacunarySlopeKCoeffOrderLESharp

/-!
# `C1ConnectionAnalyticDischarge`, step 1 of 33: `zeroSideSeries_zero`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 zeroSideSeries_zero
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-! ## §1. Analyticity, Parity, and Exact Operator Brackets of the `0`- and `∞`-Side Series -/

/-- Convergent `0`-side power series `G_t(z) = ∑_{k=0}^∞ g_k(t) z^k`. -/
noncomputable def zeroSideSeries (p q t z : ℂ) : ℂ :=
  ∑' k : ℕ, zeroSideCoeff p q t k * z ^ k

/-- Entire `∞`-side power series `H_T(u) = ∑_{k=0}^∞ h_k(T) u^k` in `u = z⁻¹`. -/
noncomputable def infSideSeries (p T u : ℂ) : ℂ :=
  ∑' k : ℕ, infSideCoeff p T k * u ^ k

/-- Normalization `G_t(0) = 1` at the regular singular origin. -/
@[simp] theorem zeroSideSeries_zero (p q t : ℂ) : zeroSideSeries p q t 0 = 1 := by
  rw [zeroSideSeries, tsum_eq_single 0]
  · simp [zeroSideCoeff]
  · intro k hk; simp [zero_pow hk]

end QOU.QBeta.C1Analytic
