import QOU.Transcendental.BraidKnotOctonion.ButruilleCompact.SpecialUnitary
import QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag.ExistsModelFlag

/-!
# The flag manifold is compact

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleCompact`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.compactSpace_modelFlag`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

/-- **The model `SU(3)/U(1)²` is compact.** -/
theorem compactSpace_modelFlag : CompactSpace modelFlag.X.M := by
  haveI := compactSpace_SU 3
  change CompactSpace (SU 3 ⧸ torusSU3)
  exact Quotient.compactSpace

end QOU.Eightfold.ButruilleNK.Flag
