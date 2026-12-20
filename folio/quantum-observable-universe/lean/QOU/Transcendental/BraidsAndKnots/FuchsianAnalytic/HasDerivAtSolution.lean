import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.SummableNormOfBounded
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.HasDerivAtTpow
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.GaugeSeries
import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# `FuchsianAnalytic`, step 11 of 13: `hasDerivAt_solution`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 hasDerivAt_solution
-/

namespace QOU.KZ.FuchsianAnalytic
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-- **The local solution at a regular singular point.** If `H` is the normalised formal solution
and both `M` and `H` converge on `|t| < r`, then `G(t) = H(t) t^A` satisfies
`G'(t) = t⁻¹ M(t) G(t)` on `(0, r)`. -/
theorem hasDerivAt_solution {M H : ℕ → R} {r : ℝ} (hbM : BoundedOn M r) (hbH : BoundedOn H r)
    (hH : IsFormalGauge M H) {t : ℝ} (ht0 : 0 < t) (ht : t < r) :
    HasDerivAt (fun u => series H u * tpow (M 0) u)
      (t⁻¹ • (series M t * (series H t * tpow (M 0) t))) t := by
  have hta : |t| < r := by rwa [abs_of_pos ht0]
  have hd := (hasDerivAt_series hbH hta).mul (hasDerivAt_tpow (M 0) ht0)
  convert hd using 1
  have hg := gauge_series hbM hbH hH hta
  rw [← smul_deriv_series] at hg
  rw [← mul_assoc, ← hg, add_mul, smul_add, smul_mul_assoc, smul_smul, inv_mul_cancel₀ ht0.ne',
    one_smul, mul_smul_comm, mul_assoc]
end QOU.KZ.FuchsianAnalytic
