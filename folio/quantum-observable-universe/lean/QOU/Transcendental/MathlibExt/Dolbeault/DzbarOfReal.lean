import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzEqDzDzbar
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 21 of 23: `dzbar_ofReal`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dzbar_ofReal
-/

open Complex

namespace Dolbeault

/-- For real-valued `φ`, `∂̄φ = conj ∂φ`. -/
theorem dzbar_ofReal {φ : ℂ → ℝ} {z : ℂ} (hφ : DifferentiableAt ℝ φ z) :
    dzbar (fun w => (φ w : ℂ)) z = (starRingEnd ℂ) (dz (fun w => (φ w : ℂ)) z) := by
  have H := ofRealCLM.hasFDerivAt.comp z hφ.hasFDerivAt
  rw [(dz_dzbar_of_hasFDerivAt (f := fun w => (φ w : ℂ)) H).2,
    (dz_dzbar_of_hasFDerivAt (f := fun w => (φ w : ℂ)) H).1]
  simp only [ContinuousLinearMap.comp_apply, ofRealCLM_apply, map_div₀, map_sub, map_mul,
    conj_ofReal, conj_I, map_ofNat]
  ring

end Dolbeault
