import QOU.Transcendental.Audit.OldVolumeCarriersRefuted.NotSingleVolumeIrrational
import QOU.Transcendental.Audit.OldVolumeCarriersRefuted
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier

/-!
# `OldVolumeCarriersRefuted`, step 4 of 4: `not_borelZagierQOU`

Split from `QOU.Transcendental.Audit.OldVolumeCarriersRefuted` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `OldVolumeCarriersRefuted.lean`, which holds step 1.

Archimedean step: T3 not_borelZagierQOU
-/

namespace QOU.Audit.ChunkC
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- `BorelZagierQOU` has no instance: `a₁ = vol_5_2`, `a₂ = −vol_4_1`, `a₃ = 0`
    (both rational) is a non-trivial vanishing combination. -/
theorem not_borelZagierQOU (h : BorelZagierQOU) : False := by
  set r₁ : ℚ := 2029883212819307250042405 / 10 ^ 24
  set r₂ : ℚ := 282812208833078 / 10 ^ 14
  have h₁ : vol_4_1 = (r₁ : ℝ) := vol_4_1_eq_rat
  have h₂ : vol_5_2 = (r₂ : ℝ) := vol_5_2_eq_rat
  have := h.linear_independent r₂ (-r₁) 0 (by rw [h₁, h₂]; push_cast; ring)
  have hr : r₂ ≠ 0 := by norm_num [r₂]
  exact hr this.1

end QOU.Audit.ChunkC
