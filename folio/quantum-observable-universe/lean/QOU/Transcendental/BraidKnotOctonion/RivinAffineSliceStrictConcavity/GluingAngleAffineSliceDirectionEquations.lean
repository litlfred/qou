import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.MemGluingAngleAffineSliceIff
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 10 of 17: `gluingAngleAffineSlice_direction_equations`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gluingAngleAffineSlice_direction_equations
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

/-- Any tangent vector `v ∈ (gluingAngleAffineSlice G).direction` at a point of the slice satisfies
the homogeneous per-tetrahedron and edge equations `gluingConstraintLinearMap G v = 0`. -/
theorem gluingAngleAffineSlice_direction_equations {n e : ℕ} (G : GluingData n e)
    {x v : Fin n → Fin 3 → ℝ} (hx : x ∈ gluingAngleAffineSlice G)
    (hv : v ∈ (gluingAngleAffineSlice G).direction) :
    (∀ i : Fin n, v i 0 + v i 1 + v i 2 = 0) ∧
      (∀ k : Fin e, ∑ i : Fin n, ∑ j : Fin 3, (G.exp k i j : ℝ) * v i j = 0) := by
  have hvx_mem : v + x ∈ gluingAngleAffineSlice G :=
    AffineSubspace.vadd_mem_of_mem_direction hv hx
  obtain ⟨hx1, hx2⟩ := (mem_gluingAngleAffineSlice_iff G x).mp hx
  obtain ⟨hvx1, hvx2⟩ := (mem_gluingAngleAffineSlice_iff G (v + x)).mp hvx_mem
  refine ⟨fun i => ?_, fun k => ?_⟩
  · have hi := hvx1 i
    simp only [Pi.add_apply] at hi
    linarith [hx1 i]
  · have hk := hvx2 k
    simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib] at hk
    linarith [hx2 k]

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
