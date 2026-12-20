import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.MemTetAngleAffineSliceIff
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 5 of 17: `mem_tetAngleAffineSlice_direction_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mem_tetAngleAffineSlice_direction_iff
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

theorem mem_tetAngleAffineSlice_direction_iff (v : Fin 3 → ℝ) :
    v ∈ tetAngleAffineSlice.direction ↔ v 0 + v 1 + v 2 = 0 := by
  rw [tetAngleAffineSlice, AffineSubspace.direction_mk', LinearMap.mem_ker]
  rfl

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
