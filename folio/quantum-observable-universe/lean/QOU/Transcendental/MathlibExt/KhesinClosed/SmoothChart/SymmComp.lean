import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothChart.MdiffSymm

/-!
# Charts onto `ℝ³`, and their orientation: `symm_comp`

One step towards `chartDensity_ne_zero`; see `SmoothChart.lean`.

Archimedean step: T2 symm_comp
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ KhesinCorrected.E3 H)
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {I} {k : OpenPartialHomeomorph M R3}

namespace SmoothChart

variable (hk : SmoothChart I k)
include hk

/-- The derivatives of the chart and of its inverse are inverse to each other. -/
lemma symm_comp {x : M} (hx : x ∈ k.source) (v : TangentSpace I x) :
    mfderiv 𝓘(ℝ, R3) I k.symm (k x) (mfderiv I 𝓘(ℝ, R3) k x v) = v := by
  have h1 := hk.mdiff hx
  have h2 := hk.mdiff_symm (k x)
  have h3 : (fun y => k.symm (k y)) =ᶠ[𝓝 x] id := by
    filter_upwards [k.open_source.mem_nhds hx] with y hy using k.left_inv hy
  have h4 := mfderiv_comp x h2 h1
  have h5 : mfderiv I I (k.symm ∘ k) x = ContinuousLinearMap.id ℝ (TangentSpace I x) := by
    rw [show k.symm ∘ k = fun y => k.symm (k y) from rfl, h3.mfderiv_eq, mfderiv_id]
    rfl
  have h6 := congrArg (fun T => T v) (h4.symm.trans h5)
  exact h6

end SmoothChart

end MathlibExt.KhesinClosed
