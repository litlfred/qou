import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.M004RegularStrictGlobalMaximizer
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 17 of 17: `cassonRivinVolume_m004RegAngles`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cassonRivinVolume_m004RegAngles
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

theorem cassonRivinVolume_m004RegAngles :
    cassonRivinVolume m004RegAngles = 6 * BlochWignerLobachevsky.Lob (Real.pi / 3) := by
  simp [cassonRivinVolume, idealSimplexVolume, m004RegAngles]
  ring

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
