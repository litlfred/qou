import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.Audit.OldVolumeCarriersRefuted.Vol41EqRat

/-!
# `not_irrational_vol_4_1`

One link of `QOU.Transcendental.Audit.OldVolumeCarriersRefuted`:
The decimal-literal volume carriers cannot hold (conjecture audit, chunk C follow-up).
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 not_irrational_vol_4_1
-/

namespace QOU.Audit.ChunkC
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- `vol_4_1` is a rational number. -/
theorem not_irrational_vol_4_1 : ¬ Irrational vol_4_1 := by
  rw [vol_4_1_eq_rat]; exact fun h => h.ne_rat _ rfl

end QOU.Audit.ChunkC
