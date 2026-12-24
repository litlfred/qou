import QOU.Transcendental.BraidKnotOctonion.ManifoldVolumePositive.VolPosOfRealises
import QOU.Transcendental.BraidKnotOctonion.BlochWignerPositive
import QOU.Transcendental.BraidKnotOctonion.ManifoldVolumeBridge

/-!
# `ManifoldVolumePositive`, step 3 of 4: `vol_ne_zero_of_realises`

Split from `QOU.Transcendental.BraidKnotOctonion.ManifoldVolumePositive` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 vol_ne_zero_of_realises
-/


namespace QOU.MathlibExt.ManifoldVolumePositive

open QOU.MathlibExt QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint


/-- **The volume of such a manifold is nonzero**, hence the realisation is not
degenerate. -/
theorem vol_ne_zero_of_realises {M : Type*} [HyperbolicVolumeBridge M] {n : ℕ} (hn : 0 < n)
    (T : IdealTriangulation n) (m : M) (h : HyperbolicVolumeBridge.Realises T m) :
    HyperbolicVolumeBridge.vol m ≠ 0 :=
  ne_of_gt (vol_pos_of_realises hn T m h)


end QOU.MathlibExt.ManifoldVolumePositive
