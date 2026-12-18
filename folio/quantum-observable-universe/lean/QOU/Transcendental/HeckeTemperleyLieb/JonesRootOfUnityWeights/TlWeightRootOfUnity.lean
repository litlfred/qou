import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.SinPiDivPos
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `JonesRootOfUnityWeights`, step 3 of 8: `tlWeight_rootOfUnity`

Split from `QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `JonesRootOfUnityWeights.lean`, which holds step 1.

Archimedean step: T2 tlWeight_rootOfUnity
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
open TemperleyLieb.JonesPositivity Real

/-- The weight at `q = e^{iπ/m}` is the quantum integer `sin((k+1)π/m) / sin(π/m)`. -/
theorem tlWeight_rootOfUnity {m : ℕ} (hm : 2 ≤ m) (k : ℕ) :
    tlWeight (2 * cos (π / m)) k = sin ((k + 1) * (π / m)) / sin (π / m) := by
  rw [eq_div_iff (sin_pi_div_pos hm).ne', tlWeight_two_cos_mul_sin]

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
