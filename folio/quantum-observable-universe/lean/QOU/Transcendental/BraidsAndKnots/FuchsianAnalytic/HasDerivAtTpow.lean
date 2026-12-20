import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.SummableNormNSeries
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# `FuchsianAnalytic`, step 5 of 13: `hasDerivAt_tpow`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 hasDerivAt_tpow
-/

namespace QOU.KZ.FuchsianAnalytic
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- `exp(log t · A)`, i.e. `t^A` for `t > 0`. -/
noncomputable def tpow (A : R) (t : ℝ) : R := NormedSpace.exp ℝ (Real.log t • A)

theorem hasDerivAt_tpow (A : R) {t : ℝ} (ht : 0 < t) :
    HasDerivAt (tpow A) (t⁻¹ • (A * tpow A t)) t :=
  (hasDerivAt_exp_smul_const' (𝕂 := ℝ) A (Real.log t)).scomp t (Real.hasDerivAt_log ht.ne')
end QOU.KZ.FuchsianAnalytic
