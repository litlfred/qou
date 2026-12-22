import QOU.Confinement.silver_ratio_beta_decay_null
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `SilverRatioBetaDecayNullReal`, step 1 of 6: `silver_ratio_polynomial_root`

Split from `QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 silver_ratio_polynomial_root
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.ParticleInteractions.SilverRatioBetaDecayNull

/-- The silver ratio conjugates `1 ± √2` are roots of `q² - 2q - 1 = 0`. -/
theorem silver_ratio_polynomial_root :
    let q_plus : ℝ := 1 + Real.sqrt 2
    let q_minus : ℝ := 1 - Real.sqrt 2
    q_plus^2 - 2*q_plus - 1 = 0 ∧ q_minus^2 - 2*q_minus - 1 = 0 :=
  silver_ratio_polynomial_root_of_sq (Real.mul_self_sqrt (by norm_num : (0 : ℝ) ≤ 2))
end QOU.ParticleInteractions.SilverRatioBetaDecayNull
