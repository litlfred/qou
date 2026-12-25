import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.M004RegAnglesMem
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 16 of 17: `m004_regular_strict_global_maximizer`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 m004_regular_strict_global_maximizer
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

/-- **The Regular Angle Structure `θ_{i,j} = π / 3` Is the Unique Strict Global Maximizer of
Casson–Rivin Volume on the `m004` (`4_1`) Gluing Affine Slice (`mlgp` Gap 3):**
Every distinct feasible angle structure `θ ≠ m004RegAngles` on the 3-dimensional `m004`
Casson–Rivin polytope has strictly smaller hyperbolic volume `cassonRivinVolume θ < 6 Λ(π/3)`. -/
theorem m004_regular_strict_global_maximizer
    {θ : Fin 2 → Fin 3 → ℝ}
    (hθ : θ ∈ posTriangulationAngles 2 ∩
      (gluingAngleAffineSlice m004GluingData : Set (Fin 2 → Fin 3 → ℝ)))
    (hne : θ ≠ m004RegAngles) :
    cassonRivinVolume θ < cassonRivinVolume m004RegAngles := by
  refine strict_max_of_line_deriv_zero_on_affine_slice
    (strictConcaveOn_triangulationAngleSlice m004GluingData) m004RegAngles_mem
    (fun v hv _ _ => ?_) hθ hne
  have hsum := ((mem_gluingAngleAffineSlice_iff m004GluingData m004RegAngles).mp
    m004RegAngles_mem.2).1
  have htan := (gluingAngleAffineSlice_direction_equations m004GluingData
    m004RegAngles_mem.2 hv).1
  have ht0 : ∀ i : Fin 2, (0 : ℝ) ∈ tetLineDomain (m004RegAngles i 0) (m004RegAngles i 1)
      (m004RegAngles i 2) (v i 0) (v i 1) (v i 2) := by
    intro i
    unfold tetLineDomain m004RegAngles
    simp only [Set.mem_setOf_eq, zero_mul, add_zero]
    exact ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
  have hd := hasDerivAt_cassonRivinVolume_line hsum htan ht0
  have hzero :
      (∑ i : Fin 2,
        (-Real.log (2 * Real.sin (m004RegAngles i 0 + 0 * v i 0)) * v i 0 +
         -Real.log (2 * Real.sin (m004RegAngles i 1 + 0 * v i 1)) * v i 1 +
         -Real.log (2 * Real.sin (m004RegAngles i 2 + 0 * v i 2)) * v i 2)) = 0 := by
    refine Finset.sum_eq_zero fun i _ => ?_
    simp only [m004RegAngles, zero_mul, add_zero]
    linear_combination (-Real.log (2 * Real.sin (Real.pi / 3))) * (htan i)
  rwa [hzero] at hd

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
