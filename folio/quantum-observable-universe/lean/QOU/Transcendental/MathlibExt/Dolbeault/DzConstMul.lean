import QOU.Transcendental.MathlibExt.Dolbeault.DzbarAdd
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 13 of 23: `dz_const_mul`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dz_const_mul
-/

open Complex

namespace Dolbeault

theorem dz_const_mul {f : ℂ → ℂ} {z : ℂ} (hf : DifferentiableAt ℝ f z) (c : ℂ) :
    dz (fun w => c * f w) z = c * dz f z := by
  simp only [dz, fderiv_const_mul hf c, ContinuousLinearMap.smul_apply, smul_eq_mul]; ring

end Dolbeault
