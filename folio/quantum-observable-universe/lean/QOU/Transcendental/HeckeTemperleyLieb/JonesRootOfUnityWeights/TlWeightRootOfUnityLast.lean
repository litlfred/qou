import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightRootOfUnityVanish
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `JonesRootOfUnityWeights`, step 6 of 8: `tlWeight_rootOfUnity_last`

Split from `QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `JonesRootOfUnityWeights.lean`, which holds step 1.

Archimedean step: T2 tlWeight_rootOfUnity_last
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
open TemperleyLieb.JonesPositivity Real

/-- **One step past the level:** `d_m(2 cos(π/m)) = -1`. -/
theorem tlWeight_rootOfUnity_last {m : ℕ} (hm : 2 ≤ m) :
    tlWeight (2 * cos (π / m)) m = -1 := by
  rw [tlWeight_rootOfUnity hm]
  have : ((m : ℝ) + 1) * (π / m) = π / m + π := by
    field_simp; ring
  rw [this, sin_add_pi, neg_div, div_self (sin_pi_div_pos hm).ne']

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
