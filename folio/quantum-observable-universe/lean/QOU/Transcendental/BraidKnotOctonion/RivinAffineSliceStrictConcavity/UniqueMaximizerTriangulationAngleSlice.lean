import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.StrictConcaveOnTriangulationAngleSlice
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 14 of 17: `unique_maximizer_triangulationAngleSlice`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 unique_maximizer_triangulationAngleSlice
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

/-- **Uniqueness of the Volume-Maximizing Angle Structure on `gluingAngleAffineSlice G`:** -/
theorem unique_maximizer_triangulationAngleSlice {n e : ℕ} (G : GluingData n e)
    {p q : Fin n → Fin 3 → ℝ}
    (hpG : p ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)))
    (hp : ∀ z ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)),
      cassonRivinVolume z ≤ cassonRivinVolume p)
    (hqG : q ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)))
    (hq : ∀ z ∈ posTriangulationAngles n ∩ (gluingAngleAffineSlice G : Set (Fin n → Fin 3 → ℝ)),
      cassonRivinVolume z ≤ cassonRivinVolume q) :
    p = q :=
  unique_maximizer_on_affine_slice (strictConcaveOn_triangulationAngleSlice G) hpG hp hqG hq

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
