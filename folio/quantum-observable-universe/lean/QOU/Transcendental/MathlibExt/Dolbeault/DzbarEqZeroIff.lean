import QOU.Transcendental.MathlibExt.Dolbeault.DzDzbarOfHasFDerivAt
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 4 of 23: `dzbar_eq_zero_iff`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzbar_eq_zero_iff
-/

open Complex

namespace Dolbeault

/-- **Cauchy–Riemann.** `∂̄f(z) = 0` iff `f` is complex-differentiable at `z`. -/
theorem dzbar_eq_zero_iff {f : ℂ → ℂ} {z : ℂ} (hf : DifferentiableAt ℝ f z) :
    dzbar f z = 0 ↔ DifferentiableAt ℂ f z := by
  constructor
  · intro h
    refine (differentiableAt_iff_restrictScalars ℝ hf).2 ⟨dz f z • ContinuousLinearMap.id ℂ ℂ, ?_⟩
    ext w
    simp only [ContinuousLinearMap.coe_restrictScalars', ContinuousLinearMap.coe_smul',
      ContinuousLinearMap.coe_id', Pi.smul_apply, id_eq, smul_eq_mul]
    rw [fderiv_eq_dz_add_dzbar, h, zero_mul, add_zero]
  · intro h
    have hL := h.hasFDerivAt.restrictScalars ℝ
    rw [(dz_dzbar_of_hasFDerivAt hL).2]
    simp only [ContinuousLinearMap.coe_restrictScalars']
    rw [show (fderiv ℂ f z) I = I * fderiv ℂ f z 1 by
      rw [← smul_eq_mul, ← map_smul, smul_eq_mul, mul_one]]
    ring_nf
    rw [I_sq]
    ring

end Dolbeault
