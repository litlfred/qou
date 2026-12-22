import QOU.Transcendental.Nuclear.C1ThetaZeroLocus.QThetaCZerosAnnulus
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus

/-!
# `C1ThetaZeroLocus`, step 10 of 14: `two_pi_I_ne_zero`

Split from `QOU.Transcendental.Nuclear.C1ThetaZeroLocus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_pi_I_ne_zero
-/

open scoped Real

open Metric Filter Topology

namespace QOU.QBeta.C1Poles

/-- `2πi ≠ 0`, so the winding count can be cancelled. -/
theorem two_pi_I_ne_zero : (2 * (Real.pi : ℂ) * Complex.I) ≠ 0 :=
  mul_ne_zero (mul_ne_zero two_ne_zero (by exact_mod_cast Real.pi_ne_zero)) Complex.I_ne_zero

end QOU.QBeta.C1Poles
