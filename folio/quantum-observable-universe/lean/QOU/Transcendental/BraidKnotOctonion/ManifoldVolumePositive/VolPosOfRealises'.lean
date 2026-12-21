import QOU.Transcendental.BraidKnotOctonion.ManifoldVolumePositive.VolNeZeroOfRealises
import QOU.Transcendental.BraidKnotOctonion.BlochWignerPositive
import QOU.Transcendental.BraidKnotOctonion.ManifoldVolumeBridge

/-!
# `ManifoldVolumePositive`, step 4 of 4: `vol_pos_of_realises'`

Split from `QOU.Transcendental.BraidKnotOctonion.ManifoldVolumePositive` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 vol_pos_of_realises'
-/


namespace QOU.MathlibExt.ManifoldVolumePositive

open QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint


/-- **Every realised manifold has strictly positive volume** — the `0 < n` hypothesis
of `vol_pos_of_realises` is now discharged by the bridge's own `realises_nonempty`
field (bean `qou-dx7g`), which excludes the empty-triangulation model that made it
necessary. -/
theorem vol_pos_of_realises' {M : Type*} [HyperbolicVolumeBridge M] {n : ℕ}
    (T : IdealTriangulation n) (m : M) (h : HyperbolicVolumeBridge.Realises T m) :
    0 < HyperbolicVolumeBridge.vol m :=
  vol_pos_of_realises (HyperbolicVolumeBridge.realises_nonempty T m h) T m h


end QOU.MathlibExt.ManifoldVolumePositive
