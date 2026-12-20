import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.CriticalMaximizerUniqueOnAffineSlice
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 4 of 17: `mem_tetAngleAffineSlice_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mem_tetAngleAffineSlice_iff
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

theorem mem_tetAngleAffineSlice_iff (θ : Fin 3 → ℝ) :
    θ ∈ tetAngleAffineSlice ↔ θ 0 + θ 1 + θ 2 = Real.pi := by
  rw [tetAngleAffineSlice, AffineSubspace.mem_mk', LinearMap.mem_ker]
  unfold angleSum3LinearMap regTetAngles
  simp only [LinearMap.coe_mk, AddHom.coe_mk, vsub_eq_sub, Pi.sub_apply]
  constructor <;> intro h <;> linarith

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
