import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnityPos
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `JonesRootOfUnityWeights`, step 5 of 8: `tlWeight_rootOfUnity_vanish`

Split from `QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `JonesRootOfUnityWeights.lean`, which holds step 1.

Archimedean step: T2 tlWeight_rootOfUnity_vanish
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
open TemperleyLieb.JonesPositivity Real

/-- **The first negligible weight:** `d_{m-1}(2 cos(π/m)) = 0`. -/
theorem tlWeight_rootOfUnity_vanish {m : ℕ} (hm : 2 ≤ m) :
    tlWeight (2 * cos (π / m)) (m - 1) = 0 := by
  rw [tlWeight_rootOfUnity hm]
  have : ((m - 1 : ℕ) : ℝ) + 1 = m := by
    rw [Nat.cast_sub (by omega)]; push_cast; ring
  rw [this, mul_div_cancel₀ _ (by positivity : (m : ℝ) ≠ 0), sin_pi, zero_div]

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
