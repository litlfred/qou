import QOU.Transcendental.MathlibExt.BesselAiryReal.OneLeGammaOfTwoLe
import QOU.Transcendental.MathlibExt.BesselAiryReal
import MathlibExt.BesselAiry
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `BesselAiryReal`, step 4 of 9: `besselJ_hasSum`

Split from `QOU.Transcendental.MathlibExt.BesselAiryReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 besselJ_hasSum
-/

namespace MathlibExt.BesselAiry
open Real Filter Topology
open scoped Nat

/-- **Bessel function of the first kind**, `J_ν(t) = Σ_m (−1)^m (t/2)^{2m+ν}/(m! Γ(m+ν+1))`,
for real order `ν` and argument `t > 0` (where `(t/2)^ν` is the real power). -/
noncomputable def besselJ (ν t : ℝ) : ℝ := (t / 2) ^ ν * besselSeries ν (-(t / 2) ^ 2)

/-- `J_ν(t)` is the sum of the classical termwise series. -/
theorem besselJ_hasSum (ν t : ℝ) :
    HasSum (fun m : ℕ => (t / 2) ^ ν * besselSeriesTerm ν (-(t / 2) ^ 2) m) (besselJ ν t) :=
  (besselSeries_summable ν _).hasSum.mul_left _
end MathlibExt.BesselAiry
