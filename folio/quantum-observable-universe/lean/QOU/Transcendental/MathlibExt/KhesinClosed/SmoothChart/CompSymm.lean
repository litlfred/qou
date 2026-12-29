import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothChart.SymmComp

/-!
# Charts onto `ℝ³`, and their orientation: `comp_symm`

One step towards `chartDensity_ne_zero`; see `SmoothChart.lean`.

Archimedean step: T2 comp_symm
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

lemma comp_symm (z v : R3) :
    mfderiv I 𝓘(ℝ, R3) k (k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z v) = v := by
  have h1 := hk.mdiff (hk.symm_mem z)
  have h2 := hk.mdiff_symm z
  have h4 := mfderiv_comp z h1 h2
  have h5 : mfderiv 𝓘(ℝ, R3) 𝓘(ℝ, R3) (k ∘ k.symm) z = ContinuousLinearMap.id ℝ R3 := by
    rw [show k ∘ k.symm = id from funext hk.right_inv, mfderiv_id]
    rfl
  exact congrArg (fun T => T v) (h4.symm.trans h5)

end SmoothChart

end MathlibExt.KhesinClosed
