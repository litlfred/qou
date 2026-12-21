import QOU.Transcendental.BraidKnotOctonion.ManifoldVolumePositive
import QOU.Transcendental.BraidKnotOctonion.BlochWignerPositive
import QOU.Transcendental.BraidKnotOctonion.ManifoldVolumeBridge

/-!
# `ManifoldVolumePositive`, step 2 of 4: `vol_pos_of_realises`

Split from `QOU.Transcendental.BraidKnotOctonion.ManifoldVolumePositive` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 vol_pos_of_realises
-/


namespace QOU.MathlibExt.ManifoldVolumePositive

open QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint


/-- **A manifold realised by a nonempty ideal triangulation has strictly positive
volume.**

The general form of `Encounter.FigureEightVolumeBridge.vol_pos_of_realises` and
`Encounter.FiveTwoVolumeBridge.vol_pos_of_realises`, which reached the same conclusion at
their own two shapes through a Clausen special value and through a volume comparison
respectively.  Neither route generalised; this one does not need either. -/
theorem vol_pos_of_realises {M : Type*} [HyperbolicVolumeBridge M] {n : ℕ} (hn : 0 < n)
    (T : IdealTriangulation n) (m : M) (h : HyperbolicVolumeBridge.Realises T m) :
    0 < HyperbolicVolumeBridge.vol m := by
  rw [HyperbolicVolumeBridge.vol_eq_of_realises T m h]
  exact triangulation_volume_pos hn T


end QOU.MathlibExt.ManifoldVolumePositive
