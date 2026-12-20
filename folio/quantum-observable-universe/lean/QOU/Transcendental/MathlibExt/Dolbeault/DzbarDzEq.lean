import QOU.Transcendental.MathlibExt.Dolbeault.HasFDerivAtFderivApply
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 18 of 23: `dzbar_dz_eq`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzbar_dz_eq
-/

open Complex

namespace Dolbeault

/-- The second-derivative form of `∂̄∂f` and `∂∂̄f`. -/
theorem dzbar_dz_eq {f : ℂ → ℂ} {z : ℂ} (hf : DifferentiableAt ℝ (fderiv ℝ f) z) :
    dzbar (dz f) z = (fderiv ℝ (fderiv ℝ f) z 1 1 + I * fderiv ℝ (fderiv ℝ f) z I 1
      - I * fderiv ℝ (fderiv ℝ f) z 1 I + fderiv ℝ (fderiv ℝ f) z I I) / 4 := by
  have H : HasFDerivAt (dz f) ((1 / 2 : ℂ) • ((fderiv ℝ (fderiv ℝ f) z).flip 1
      - I • (fderiv ℝ (fderiv ℝ f) z).flip I)) z := by
    have := ((hasFDerivAt_fderiv_apply hf 1).sub
      ((hasFDerivAt_fderiv_apply hf I).const_mul I)).const_mul (1 / 2 : ℂ)
    convert this using 1
    funext w; simp only [dz, Pi.sub_apply]; ring
  rw [(dz_dzbar_of_hasFDerivAt H).2]
  simp only [ContinuousLinearMap.sub_apply,
    ContinuousLinearMap.smul_apply, ContinuousLinearMap.flip_apply, smul_eq_mul]
  ring_nf
  rw [I_sq]
  ring

end Dolbeault
