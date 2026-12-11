import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.Audit.OldVolumeCarriersRefuted.Vol41EqRat
import QOU.Transcendental.Audit.OldVolumeCarriersRefuted.NotIrrationalVol41

/-!
# `not_singleVolumeIrrational`

One link of `QOU.Transcendental.Audit.OldVolumeCarriersRefuted`:
The decimal-literal volume carriers cannot hold (conjecture audit, chunk C follow-up).
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 not_singleVolumeIrrational
-/

namespace QOU.Audit.ChunkC
open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- `SingleVolumeIrrational` has no instance. -/
theorem not_singleVolumeIrrational (h : SingleVolumeIrrational) : False :=
  not_irrational_vol_4_1 h.vol_4_1_irrational

end QOU.Audit.ChunkC
