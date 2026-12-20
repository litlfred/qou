import QOU.Transcendental.MathlibExt.Dolbeault.DzbarMulHolo
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 17 of 23: `hasFDerivAt_fderiv_apply`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasFDerivAt_fderiv_apply
-/

open Complex

namespace Dolbeault

/-- The real derivative of `z ↦ L_z(v)`, `L = fderiv f`, as the flip of the second derivative. -/
theorem hasFDerivAt_fderiv_apply {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f : ℂ → F} {z : ℂ}
    (hf : DifferentiableAt ℝ (fderiv ℝ f) z) (v : ℂ) :
    HasFDerivAt (fun z => fderiv ℝ f z v) ((fderiv ℝ (fderiv ℝ f) z).flip v) z := by
  have := hf.hasFDerivAt.clm_apply (hasFDerivAt_const v z)
  simpa using this

end Dolbeault
