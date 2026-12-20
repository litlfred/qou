import QOU.Transcendental.Nuclear.BondWordOptionsReal.LogDropCupcap
import QOU.Transcendental.Nuclear.BondWordOptionsReal
import QOU.Nuclear.BondWordOptions
import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount

/-!
# `BondWordOptionsReal`, step 3 of 7: `logDrop_Tz`

Split from `QOU.Transcendental.Nuclear.BondWordOptionsReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logDrop_Tz
-/


namespace QOU.Nuclear.BondWordOptions

open Equiv Equiv.Perm _root_.OrbitCount QOU.MassTheory.ClassicalLogBindingCycleCount


/-- **Option C exactly: `L₂(T) = log [2]_q − log (1 + h²/2)`** for real `q > 0`. -/
theorem logDrop_Tz {q : ℝ} (hq : 0 < q) :
    -Real.log (tr2 q (-(q - q⁻¹) / 2) 1) =
      Real.log (q + q⁻¹) - Real.log (1 + (q - q⁻¹) ^ 2 / 2) := by
  have h2 : (0 : ℝ) < q ^ 2 + 1 := by positivity
  have hqq : 0 < q + q⁻¹ := by positivity
  have hx : 0 < 1 + (q - q⁻¹) ^ 2 / 2 := by positivity
  have key : tr2 q (-(q - q⁻¹) / 2) 1 = (1 + (q - q⁻¹) ^ 2 / 2) / (q + q⁻¹) := by
    have h := (tr2_Tz (isUnit_iff_ne_zero.mpr hq.ne') (isUnit_iff_ne_zero.mpr h2.ne')
      (isUnit_iff_ne_zero.mpr two_ne_zero)).1
    simp only [Ring.inverse_eq_inv'] at h
    rw [show -(q - q⁻¹) / 2 = -(q - q⁻¹) * 2⁻¹ by ring, h]; field_simp; ring
  rw [key, Real.log_div hx.ne' hqq.ne']; ring


end QOU.Nuclear.BondWordOptions
