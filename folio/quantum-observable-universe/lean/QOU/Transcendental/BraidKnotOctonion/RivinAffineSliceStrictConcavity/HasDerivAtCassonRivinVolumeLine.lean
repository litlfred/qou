import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.GluingAngleAffineSliceDirectionEquations
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 11 of 17: `hasDerivAt_cassonRivinVolume_line`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_cassonRivinVolume_line
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

/-- **First Derivative of `cassonRivinVolume` Along Any Tangent Line in the Gluing Slice:** -/
theorem hasDerivAt_cassonRivinVolume_line {n : ℕ} {θ v : Fin n → Fin 3 → ℝ}
    (hsum : ∀ i : Fin n, θ i 0 + θ i 1 + θ i 2 = Real.pi)
    (htan : ∀ i : Fin n, v i 0 + v i 1 + v i 2 = 0)
    {t : ℝ} (ht : ∀ i : Fin n, t ∈ tetLineDomain (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2)) :
    HasDerivAt (fun s : ℝ => cassonRivinVolume (θ + s • v))
      (∑ i : Fin n,
        (-Real.log (2 * Real.sin (θ i 0 + t * v i 0)) * v i 0 +
         -Real.log (2 * Real.sin (θ i 1 + t * v i 1)) * v i 1 +
         -Real.log (2 * Real.sin (θ i 2 + t * v i 2)) * v i 2)) t := by
  have hfun : (fun s : ℝ => cassonRivinVolume (θ + s • v)) =
      ∑ i : Fin n, tetVolLine (θ i 0) (θ i 1) (θ i 2) (v i 0) (v i 1) (v i 2) := by
    ext s
    simp [cassonRivinVolume, idealSimplexVolume, tetVolLine]
  rw [hfun]
  exact HasDerivAt.sum fun i _ => hasDerivAt_tetVolLine (hsum i) (htan i) (ht i)

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
