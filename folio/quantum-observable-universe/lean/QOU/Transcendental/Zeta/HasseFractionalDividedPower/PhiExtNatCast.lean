import QOU.Transcendental.Zeta.HasseFractionalDividedPower.DeltaEqIntegralDividedPower
import QOU.Transcendental.Zeta.HasseFractionalDividedPower
import QOU.Transcendental.Zeta.HasseFractionalDividedPower.HasDerivAtSub

/-!
# `HasseFractionalDividedPower`, step 4 of 5: `phiExt_natCast`

Split from `QOU.Transcendental.Zeta.HasseFractionalDividedPower` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HasseFractionalDividedPower.lean`, which holds step 1.

Archimedean step: T3 phiExt_natCast
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower
open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

theorem phiExt_natCast (n m : ℕ) : phiExt n m = (HasseNewton.d n m : ℂ) := by
  rw [← neg_neg (m : ℂ), phiExt]
  exact (delta_neg_nat n m).1

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
