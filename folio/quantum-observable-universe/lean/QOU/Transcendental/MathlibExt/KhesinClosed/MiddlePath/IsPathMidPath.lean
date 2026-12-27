import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePath.BrkOne

/-!
# Paths through a middle point: `isPath_midPath`

One step towards `link_err`; see `MiddlePath.lean`.

Archimedean step: T1 isPath_midPath
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
variable [MeasurableSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}

section paths

variable (hk : SmoothChart I k) (hρ : Legs I ν k ρ)
include hk hρ

lemma isPath_midPath (A B : R3) (x' x : M) : IsPath I (midPath k ρ A B x' x) x' x := by
  have j1 : brk k ρ A B x' x 1 = rev 1 (ρ x) 0 := by
    rw [brk_one, hρ.symm_tip, rev, sub_zero]
  have j2 : ρ x' 1 = jn (brk k ρ A B x' x) (rev 1 (ρ x)) 0 := by
    rw [jn_left _ _ (by norm_num), mul_zero, brk_zero, hρ.symm_tip]
  refine ⟨?_, ?_, piecewiseC1_jn (hρ.piecewise x') (piecewiseC1_jn (piecewise_brk hk _ _ _ _)
    (piecewiseC1_rev (hρ.piecewise x)) j1) j2⟩
  · rw [midPath, jn_left _ _ (by norm_num), mul_zero, hρ.zero]
  · rw [midPath, jn, if_neg (by norm_num), jn, if_neg (by norm_num), rev]
    norm_num [hρ.zero]

end paths

end

end MathlibExt.KhesinClosed
