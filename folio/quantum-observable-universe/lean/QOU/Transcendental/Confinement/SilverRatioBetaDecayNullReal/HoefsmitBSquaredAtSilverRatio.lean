import QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal.SilverRatioPolynomialRoot
import QOU.Confinement.silver_ratio_beta_decay_null
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `SilverRatioBetaDecayNullReal`, step 2 of 6: `hoefsmit_b_squared_at_silver_ratio`

Split from `QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hoefsmit_b_squared_at_silver_ratio
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.ParticleInteractions.SilverRatioBetaDecayNull

/-- **At silver ratio, `b²` (Hoefsmit coupling squared) = `7/8` exactly.** -/
theorem hoefsmit_b_squared_at_silver_ratio :
    let q : ℝ := 1 + Real.sqrt 2
    (q^4 + q^2 + 1) / (q^2 + 1)^2 = 7/8 :=
  hoefsmit_b_squared_of_sq
    (Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2))
    (by norm_num)
    (by positivity)
end QOU.ParticleInteractions.SilverRatioBetaDecayNull
