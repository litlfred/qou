import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.Deriv2CassonRivinVolumeLineNeg
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 13 of 17: `strictConcaveOn_triangulationAngleSlice`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 strictConcaveOn_triangulationAngleSlice
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

/-- **Strict Concavity of Casson–Rivin Hyperbolic Volume on the Affine Gluing Slice (`mlgp` Gap 3):**
For any ideal-triangulation gluing datum `G : GluingData n e`, `cassonRivinVolume` is strictly
concave on `posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set _)`, proved directly from
`strictConcaveOn_of_line_deriv2_neg` and `deriv2_cassonRivinVolume_line_neg`. -/
theorem strictConcaveOn_triangulationAngleSlice {n e : ℕ} (G : GluingData n e) :
    StrictConcaveOn ℝ
      (posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)))
      cassonRivinVolume := by
  refine strictConcaveOn_of_line_deriv2_neg (convex_posTriangulationAngles n)
    (gluingAngleAffineSlice G) ?_ ?_
  · intro θ hθ v hv _ hθv t ht
    have hsum := ((mem_gluingAngleAffineSlice_iff G θ).mp hθ.2).1
    have htan := (gluingAngleAffineSlice_direction_equations G hθ.2 hv).1
    have hdom : ∀ i : Fin n,
        t ∈ tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2) := fun i =>
      mem_tetLineDomain_of_posAngles3 (fun j => hθ.1 i j) (fun j => hθv.1 i j) ht
    exact ((hasDerivAt_cassonRivinVolume_line hsum htan hdom).continuousAt).continuousWithinAt
  · intro θ hθ v hv hv_ne hθv t ht
    have hsum := ((mem_gluingAngleAffineSlice_iff G θ).mp hθ.2).1
    have htan := (gluingAngleAffineSlice_direction_equations G hθ.2 hv).1
    have hdom : ∀ i : Fin n,
        t ∈ tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2) := fun i =>
      mem_tetLineDomain_of_posAngles3 (fun j => hθ.1 i j) (fun j => hθv.1 i j) ⟨ht.1.le, ht.2.le⟩
    exact deriv2_cassonRivinVolume_line_neg hsum htan hv_ne hdom

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
