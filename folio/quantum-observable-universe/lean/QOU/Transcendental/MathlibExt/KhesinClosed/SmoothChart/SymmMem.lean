import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothChart.AlternatingEqDet

/-!
# Charts onto `ℝ³`, and their orientation: `symm_mem`

One step towards `chartDensity_ne_zero`; see `SmoothChart.lean`.

Archimedean step: T2 symm_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ KhesinCorrected.E3 H)
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- A `C¹` diffeomorphism of an open set of `M` onto `ℝ³`. -/
structure SmoothChart (k : OpenPartialHomeomorph M R3) : Prop where
  target : k.target = univ
  smooth : ContMDiffOn I 𝓘(ℝ, R3) 1 k k.source
  smooth_symm : ContMDiff 𝓘(ℝ, R3) I 1 k.symm

variable {I} {k : OpenPartialHomeomorph M R3}

namespace SmoothChart

variable (hk : SmoothChart I k)

include hk

lemma symm_mem (z : R3) : k.symm z ∈ k.source :=
  k.map_target (by rw [hk.target]; exact mem_univ _)

end SmoothChart

end MathlibExt.KhesinClosed
