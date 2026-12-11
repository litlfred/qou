import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence

/-!
# `vol_4_1_eq_rat`

One link of `QOU.Transcendental.Audit.OldVolumeCarriersRefuted`:
The decimal-literal volume carriers cannot hold (conjecture audit, chunk C follow-up).
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 vol_4_1_eq_rat
-/

namespace QOU.Audit.ChunkC
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

theorem vol_4_1_eq_rat : vol_4_1 = ((2029883212819307250042405 / 10 ^ 24 : ℚ) : ℝ) := by
  unfold vol_4_1 QOU.KnotRegistry.figureEightEntry
  simp only [QOU.KnotTheory.vol_figure_eight]
  push_cast; norm_num

end QOU.Audit.ChunkC
