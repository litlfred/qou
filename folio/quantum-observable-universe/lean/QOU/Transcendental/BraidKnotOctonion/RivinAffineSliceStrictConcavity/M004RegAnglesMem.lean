import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.UniqueMaximizerTriangulationAngleSlice
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 15 of 17: `m004RegAngles_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 m004RegAngles_mem
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

theorem m004RegAngles_mem :
    m004RegAngles ∈
      posTriangulationAngles 2 ∩ (gluingAngleAffineSlice m004GluingData : Set (Fin 2 → Fin 3 → ℝ)) := by
  refine ⟨fun _ _ => by unfold m004RegAngles; linarith [Real.pi_pos], ?_⟩
  rw [SetLike.mem_coe, mem_gluingAngleAffineSlice_iff]
  refine ⟨fun _ => by unfold m004RegAngles; ring, fun k => ?_⟩
  fin_cases k <;>
    simp [m004GluingData, m004RegAngles, Fin.sum_univ_two, Fin.sum_univ_three] <;>
    ring

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
