import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.RegTetAnglesMemSlice
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 8 of 17: `regular_strict_max_idealSimplexVolume`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 regular_strict_max_idealSimplexVolume
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

/-- **Regular Ideal Tetrahedron `(π/3, π/3, π/3)` Strictly Maximizes `idealSimplexVolume`:**
At `regTetAngles`, all three coordinates share `Λ'(π/3) = -log(2 sin(π/3))`, so the directional
derivative along every tangent vector `v₀ + v₁ + v₂ = 0` vanishes identically. -/
theorem regular_strict_max_idealSimplexVolume {θ : Fin 3 → ℝ}
    (hθ : θ ∈ posAngles3 ∩ (tetAngleAffineSlice : Set (Fin 3 → ℝ)))
    (hne : θ ≠ regTetAngles) :
    idealSimplexVolume θ < idealSimplexVolume regTetAngles := by
  refine strict_max_of_line_deriv_zero_on_affine_slice strictConcaveOn_idealSimplexVolume
    regTetAngles_mem_slice (fun v hv _ _ => ?_) hθ hne
  have hsum : regTetAngles 0 + regTetAngles 1 + regTetAngles 2 = Real.pi :=
    (mem_tetAngleAffineSlice_iff regTetAngles).mp regTetAngles_mem_slice.2
  have htan : v 0 + v 1 + v 2 = 0 := (mem_tetAngleAffineSlice_direction_iff v).mp hv
  have ht0 : (0 : ℝ) ∈ tetLineDomain (regTetAngles 0) (regTetAngles 1) (regTetAngles 2)
      (v 0) (v 1) (v 2) := by
    unfold tetLineDomain regTetAngles
    simp only [Set.mem_setOf_eq, zero_mul, add_zero]
    exact ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩
  have hd := hasDerivAt_tetVolLine hsum htan ht0
  have hfun : (fun t : ℝ => idealSimplexVolume (regTetAngles + t • v)) =
      tetVolLine (regTetAngles 0) (regTetAngles 1) (regTetAngles 2) (v 0) (v 1) (v 2) := by
    funext t
    simp [idealSimplexVolume, tetVolLine]
  have hzero :
      -Real.log (2 * Real.sin (regTetAngles 0 + 0 * v 0)) * v 0 +
        -Real.log (2 * Real.sin (regTetAngles 1 + 0 * v 1)) * v 1 +
        -Real.log (2 * Real.sin (regTetAngles 2 + 0 * v 2)) * v 2 = 0 := by
    simp only [regTetAngles, zero_mul, add_zero]
    linear_combination (-Real.log (2 * Real.sin (Real.pi / 3))) * htan
  rw [hfun]
  rwa [hzero] at hd

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
