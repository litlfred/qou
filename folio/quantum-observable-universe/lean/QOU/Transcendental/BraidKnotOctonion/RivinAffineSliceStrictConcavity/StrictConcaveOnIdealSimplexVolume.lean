import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity.MemTetAngleAffineSliceDirectionIff
import QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity

/-!
# `RivinAffineSliceStrictConcavity`, step 6 of 17: `strictConcaveOn_idealSimplexVolume`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinAffineSliceStrictConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 strictConcaveOn_idealSimplexVolume
-/

set_option autoImplicit false

namespace QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice

open Real Set QOU.MathlibExt QOU.Knot.Rivin
open scoped BigOperators

/-- **Strict Concavity of `idealSimplexVolume` on `posAngles3 ∩ tetAngleAffineSlice` (`mlgp` Gap 3):**
Proved directly via `strictConcaveOn_of_line_deriv2_neg`, `hasDerivAt_tetVolLine`, and
`deriv2_tetVolLine_neg` (`Λ'' = -cot` + `cot_quadratic_pos`). -/
theorem strictConcaveOn_idealSimplexVolume :
    StrictConcaveOn ℝ (posAngles3 ∩ (tetAngleAffineSlice : Set (Fin 3 → ℝ)))
      idealSimplexVolume := by
  refine strictConcaveOn_of_line_deriv2_neg convex_posAngles3 tetAngleAffineSlice ?_ ?_
  · intro x hx v hv _ hxv
    have hsum : x 0 + x 1 + x 2 = Real.pi := (mem_tetAngleAffineSlice_iff x).mp hx.2
    have htan : v 0 + v 1 + v 2 = 0 := (mem_tetAngleAffineSlice_direction_iff v).mp hv
    have hfun : (fun t : ℝ => idealSimplexVolume (x + t • v)) =
        tetVolLine (x 0) (x 1) (x 2) (v 0) (v 1) (v 2) := by
      funext t
      simp [idealSimplexVolume, tetVolLine]
    rw [hfun]
    intro t ht
    exact ((hasDerivAt_tetVolLine hsum htan
      (mem_tetLineDomain_of_posAngles3 hx.1 hxv.1 ht)).continuousAt).continuousWithinAt
  · intro x hx v hv hv_ne hxv t ht
    have hsum : x 0 + x 1 + x 2 = Real.pi := (mem_tetAngleAffineSlice_iff x).mp hx.2
    have htan : v 0 + v 1 + v 2 = 0 := (mem_tetAngleAffineSlice_direction_iff v).mp hv
    have hne01 : ¬ (v 0 = 0 ∧ v 1 = 0) := not_both_zero_of_sum_zero_ne_zero htan hv_ne
    have hfun : (fun s : ℝ => idealSimplexVolume (x + s • v)) =
        tetVolLine (x 0) (x 1) (x 2) (v 0) (v 1) (v 2) := by
      funext s
      simp [idealSimplexVolume, tetVolLine]
    rw [hfun]
    exact deriv2_tetVolLine_neg hsum htan hne01
      (mem_tetLineDomain_of_posAngles3 hx.1 hxv.1 ⟨ht.1.le, ht.2.le⟩)

end QOU.Transcendental.BraidKnotOctonion.RivinAffineSlice
