import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights.TlWeightNegBetween
import QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
import MathlibExt.JonesTLPositivity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `JonesRootOfUnityWeights`, step 8 of 8: `tl2_trace_pos_rootOfUnity`

Split from `QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `JonesRootOfUnityWeights.lean`, which holds step 1.

Archimedean step: T2 tl2_trace_pos_rootOfUnity
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
open TemperleyLieb.JonesPositivity Real

/-- **Jones positivity on `TL₂` at `q = e^{iπ/m}`, `m ≥ 3`.** -/
theorem tl2_trace_pos_rootOfUnity {m : ℕ} (hm : 3 ≤ m) (x : TL2 ℝ) :
    0 ≤ TL2.tr (2 * cos (π / m)) (TL2.mul (2 * cos (π / m)) x x) := by
  have hm2 : 2 ≤ m := by omega
  have hδ : 0 < 2 * cos (π / m) := by
    have := tlWeight_rootOfUnity_pos hm2 (k := 1) (by omega)
    simpa using this
  refine (TL2.tl2_trace_pos_iff _ hδ (IsUnit.mk0 _ hδ.ne')).2 ?_ x
  rcases Nat.lt_or_ge 3 m with h | h
  · exact (tlWeight_rootOfUnity_pos hm2 (k := 2) h).le
  · have : m = 3 := by omega
    subst this
    have := tlWeight_rootOfUnity_vanish (m := 3) (by norm_num)
    simp at this
    simp [this]

end QOU.Transcendental.HeckeTemperleyLieb.JonesRootOfUnityWeights
