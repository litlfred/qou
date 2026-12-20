import QOU.Transcendental.MathlibExt.Dolbeault.DzCompHolo
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 8 of 23: `dzbar_comp_holo`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzbar_comp_holo
-/

open Complex

namespace Dolbeault

/-- **Pullback of `∂̄`** along a holomorphic map. -/
theorem dzbar_comp_holo {f g : ℂ → ℂ} {g' z : ℂ} (hf : DifferentiableAt ℝ f (g z))
    (hg : HasDerivAt g g' z) :
    dzbar (fun w => f (g w)) z = dzbar f (g z) * (starRingEnd ℂ) g' := by
  rw [(dz_dzbar_of_hasFDerivAt (hasFDerivAt_comp_holo hf hg)).2]
  simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.coe_restrictScalars',
    ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.one_apply, smul_eq_mul, one_mul,
    fderiv_eq_dz_add_dzbar f (g z), map_mul, conj_I]
  ring_nf
  rw [I_sq]
  ring

end Dolbeault
