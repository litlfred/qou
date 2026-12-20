import QOU.Transcendental.MathlibExt.Dolbeault.DzConstMul
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 14 of 23: `dzbar_const_mul`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzbar_const_mul
-/

open Complex

namespace Dolbeault

theorem dzbar_const_mul {f : ℂ → ℂ} {z : ℂ} (hf : DifferentiableAt ℝ f z) (c : ℂ) :
    dzbar (fun w => c * f w) z = c * dzbar f z := by
  simp only [dzbar, fderiv_const_mul hf c, ContinuousLinearMap.smul_apply, smul_eq_mul]; ring

end Dolbeault
