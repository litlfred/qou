import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `JonesRootOfUnityWeights`, step 2 of 8: `sin_pi_div_pos`

Split from `QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `JonesRootOfUnityWeights.lean`, which holds step 1.

Archimedean step: T2 sin_pi_div_pos
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
open TemperleyLieb.JonesPositivity Real

lemma sin_pi_div_pos {m : ℕ} (hm : 2 ≤ m) : 0 < sin (π / m) := by
  have hm0 : (0 : ℝ) < m := by positivity
  apply sin_pos_of_pos_of_lt_pi (by positivity)
  rw [div_lt_iff₀ hm0]
  have : (2 : ℝ) ≤ m := by exact_mod_cast hm
  nlinarith [pi_pos]

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
