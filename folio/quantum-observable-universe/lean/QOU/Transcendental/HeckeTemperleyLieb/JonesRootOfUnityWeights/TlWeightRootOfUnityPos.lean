import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnity
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `JonesRootOfUnityWeights`, step 4 of 8: `tlWeight_rootOfUnity_pos`

Split from `QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `JonesRootOfUnityWeights.lean`, which holds step 1.

Archimedean step: T2 tlWeight_rootOfUnity_pos
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
open TemperleyLieb.JonesPositivity Real

/-- **Positivity below the level:** `d_k(2 cos(π/m)) > 0` for `k + 1 < m`. -/
theorem tlWeight_rootOfUnity_pos {m : ℕ} (hm : 2 ≤ m) {k : ℕ} (hk : k + 1 < m) :
    0 < tlWeight (2 * cos (π / m)) k := by
  rw [tlWeight_rootOfUnity hm]
  apply div_pos _ (sin_pi_div_pos hm)
  have hm0 : (0 : ℝ) < m := by positivity
  apply sin_pos_of_pos_of_lt_pi (by positivity)
  have : ((k : ℝ) + 1) < m := by exact_mod_cast hk
  rw [mul_div_assoc', div_lt_iff₀ hm0]
  nlinarith [pi_pos]

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
