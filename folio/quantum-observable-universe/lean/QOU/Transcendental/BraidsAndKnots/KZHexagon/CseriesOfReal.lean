import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.HalfMonodromy
import QOU.Core.KZHalfMonodromy
import QOU.Transcendental.MathlibExt.KZHolonomy.FlatTransport.FlatTransportEqOfEndpoints

/-!
# `KZHexagon`, step 1 of 14: `cseries_ofReal`

Split from `QOU.Transcendental.BraidsAndKnots.KZHexagon` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cseries_ofReal
-/

namespace QOU.KZ.KZHexagon
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy
  _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-! ### Complex solutions restricted to the real segment -/

omit [CompleteSpace R] in
theorem cseries_ofReal (H : ℕ → R) (t : ℝ) : cseries H t = FuchsianAnalytic.series H t := by
  unfold cseries FuchsianAnalytic.series
  congr 1; ext k
  rw [← Complex.ofReal_pow, Complex.coe_smul]
end QOU.KZ.KZHexagon
