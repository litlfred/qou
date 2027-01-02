import QOU.Transcendental.MathlibExt.Dolbeault.DzbarConst
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 16 of 23: `dzbar_mul_holo`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzbar_mul_holo
-/

open Complex

namespace Dolbeault

/-- **Leibniz against a holomorphic factor:** `∂̄(f·h) = (∂̄f)·h` when `h` is holomorphic. -/
theorem dzbar_mul_holo {f h : ℂ → ℂ} {h' z : ℂ} (hf : DifferentiableAt ℝ f z)
    (hh : HasDerivAt h h' z) : dzbar (fun w => f w * h w) z = dzbar f z * h z := by
  have H := hf.hasFDerivAt.mul (hh.hasFDerivAt.restrictScalars ℝ)
  rw [(dz_dzbar_of_hasFDerivAt (f := fun w => f w * h w) H).2]
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.coe_restrictScalars', ContinuousLinearMap.smulRight_apply,
    ContinuousLinearMap.one_apply, ContinuousLinearMap.toSpanSingleton_apply, smul_eq_mul, one_mul, fderiv_eq_dz_add_dzbar f z, map_one,
    conj_I]
  ring_nf
  rw [I_sq]
  ring

end Dolbeault
