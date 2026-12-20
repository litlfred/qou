import QOU.Transcendental.BraidsAndKnots.KZHexagon.CseriesOfReal

/-!
# `KZHexagon`, step 2 of 14: `cpowA_ofReal`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cpowA_ofReal
-/

namespace QOU.KZ.KZHexagon
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
  _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem cpowA_ofReal (A : R) {t : ℝ} (ht : 0 < t) : cpowA A t = FuchsianAnalytic.tpow A t := by
  unfold cpowA FuchsianAnalytic.tpow
  rw [← Complex.ofReal_log ht.le, Complex.coe_smul, NormedSpace.exp_eq_exp ℝ ℂ R]
end QOU.KZ.KZHexagon
