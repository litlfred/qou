import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.Transcendental.Realisation.OldVolumeDecimalRealisation

/-!
# The decimal-literal volume carriers cannot hold (conjecture audit, chunk C follow-up)

`QOU.Archimedean.SingleVolumeIrrational` and `QOU.Archimedean.BorelZagierQOU`
(`HyperbolicVolumeTranscendence.lean`) state irrationality and ℚ-linear
independence for `vol_4_1` and `vol_5_2`.  Both of those are decimal literals,
`2.029883212819307250042405` and `2.82812208833078`, hence rational numbers.
So `vol_4_1` is not irrational, and `vol_5_2 · vol_4_1 − vol_4_1 · vol_5_2 = 0`
is a non-trivial rational relation.  Neither class can have an instance.

The well-posed statements are `QOU.Transcendental.Volumes.QOUVolumesIrrational`
and `QOUVolumesLinIndep`, which use exact numbers (`2 Cl₂(π/3)` as a series,
`3 D(z)` with `z³ − z² + 1 = 0`, and `8G`).  Their `catalanConstant` is the same
series as `catalan_G` here, so the Borromean entries agree; the bridge is not
stated in Lean because `VolumeIrrationalityStatements` (through
`ClausenFunctionMathlibFiller`) and this module's import cone both declare
`ClausenFunctionMathlibFiller.Vol_Borromean`, so they cannot be imported together.

Archimedean step: T3 vol_4_1_eq_rat

The other archimedean statements of this file are one per module in the `OldVolumeCarriersRefuted/` chain; import `QOU.Transcendental.Audit.OldVolumeCarriersRefuted.NotBorelZagierQOU` for all of them.
-/

namespace QOU.Audit.ChunkC
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

theorem vol_4_1_eq_rat : vol_4_1 = ((2029883212819307250042405 / 10 ^ 24 : ℚ) : ℝ) := by
  unfold vol_4_1 QOU.KnotRegistry.figureEightEntry
  simp only [QOU.KnotTheory.vol_figure_eight]
  push_cast; norm_num

/- `vol_5_2_eq_rat` is proved in `QOU.Core.OldVolumeDecimalCarriers` (same namespace,
re-exported via `HyperbolicVolumeTranscendence`). -/

end QOU.Audit.ChunkC
