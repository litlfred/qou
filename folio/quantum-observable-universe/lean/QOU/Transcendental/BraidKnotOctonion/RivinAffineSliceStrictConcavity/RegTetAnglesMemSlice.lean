import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.StrictConcaveOnIdealSimplexVolume
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 7 of 17: `regTetAngles_mem_slice`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 regTetAngles_mem_slice
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

theorem regTetAngles_mem_slice :
    regTetAngles ∈ posAngles3 ∩ (tetAngleAffineSlice : Set (Fin 3 → ℝ)) := by
  refine ⟨fun _ => by unfold regTetAngles; linarith [Real.pi_pos], ?_⟩
  rw [SetLike.mem_coe, mem_tetAngleAffineSlice_iff]
  unfold regTetAngles
  ring

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
