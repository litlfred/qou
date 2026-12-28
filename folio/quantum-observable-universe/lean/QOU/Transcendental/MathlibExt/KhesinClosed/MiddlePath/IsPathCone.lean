import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePath.LegsPiecewise

/-!
# Paths through a middle point: `isPath_cone`

One step towards `link_err`; see `MiddlePath.lean`.

Archimedean step: T1 isPath_cone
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

lemma isPath_cone (z : R3) (x : M) : IsPath I (cone k ρ z x) x (k.symm z) := by
  refine ⟨?_, ?_, piecewiseC1_jn (hρ.piecewise x) (piecewiseC1_cseg hk _ _) ?_⟩
  · rw [cone, jn_left _ _ (by norm_num), mul_zero, hρ.zero]
  · rw [cone, jn, if_neg (by norm_num)]; norm_num [cseg_one]
  · rw [cseg_zero, hρ.symm_tip]

end paths

end

end MathlibExt.KhesinClosed
