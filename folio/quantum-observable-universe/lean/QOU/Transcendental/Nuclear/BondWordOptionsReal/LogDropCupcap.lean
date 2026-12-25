import QOU.Transcendental.Nuclear.BondWordOptionsReal
import QOU.Nuclear.BondWordOptions
import QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount

/-!
# `BondWordOptionsReal`, step 2 of 7: `logDrop_cupcap`

Split from `QOU.Transcendental.Nuclear.BondWordOptionsReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logDrop_cupcap
-/


namespace QOU.Nuclear.BondWordOptions

open Equiv Equiv.Perm _root_.OrbitCount QOU.MassTheory.ClassicalLogBindingCycleCount


/-- **Option D exactly: `L₂(e) = log [2]_q`** for real `q > 0`. -/
theorem logDrop_cupcap {q : ℝ} (hq : 0 < q) :
    -Real.log (tr2 q q (-1)) = Real.log (q + q⁻¹) := by
  rw [tr2_cupcap (isUnit_iff_ne_zero.mpr hq.ne') (isUnit_iff_ne_zero.mpr (by positivity)),
    Ring.inverse_eq_inv', Real.log_inv, neg_neg]


end QOU.Nuclear.BondWordOptions
