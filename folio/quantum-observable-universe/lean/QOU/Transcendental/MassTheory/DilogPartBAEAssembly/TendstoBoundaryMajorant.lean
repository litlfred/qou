import QOU.Transcendental.MassTheory.DilogPartBAEAssembly.EpsBCSummable
import QOU.Transcendental.MathlibExt.DilogPartBBoundarySeed
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.PSeries

/-!
# `DilogPartBAEAssembly`, step 6 of 6: `tendsto_boundary_majorant`

Split from `QOU.Transcendental.MassTheory.DilogPartBAEAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_boundary_majorant
-/

set_option autoImplicit false

namespace QOU.Archimedean

open _root_.DilogPartBBoundarySeed
open Filter Topology

/-- **Boundary-term majorant vanishes.**  `(q_m − 1)·(−log((ε_m/4)(q_m−1))) → 0`.  Since
    `ε_m = (q_m−1)²`, the argument is `(q_m−1)³/4`, so with `w := q_m−1 → 0⁺`,
    `w·(−log(w³/4)) = w·log 4 − 3·(w·log w) → 0` by the `t·log t → 0` seed. -/
theorem tendsto_boundary_majorant :
    Tendsto (fun m : ℕ => (qSeqBC m - 1) * (-Real.log (epsBC m / 4 * (qSeqBC m - 1))))
      atTop (𝓝 0) := by
  have hwlog : Tendsto (fun m : ℕ => (qSeqBC m - 1) * Real.log (qSeqBC m - 1)) atTop (𝓝 0) :=
    tendsto_mul_log_nhdsWithin_zero.comp tendsto_qSeqBC_sub_one_nhdsGT
  have hw4 : Tendsto (fun m : ℕ => (qSeqBC m - 1) * Real.log 4) atTop (𝓝 0) := by
    have := tendsto_qSeqBC_sub_one.mul_const (Real.log 4); simpa using this
  have hcombo : Tendsto (fun m : ℕ =>
      (qSeqBC m - 1) * Real.log 4 - 3 * ((qSeqBC m - 1) * Real.log (qSeqBC m - 1)))
      atTop (𝓝 (0 - 3 * 0)) := hw4.sub (hwlog.const_mul 3)
  rw [mul_zero, sub_zero] at hcombo
  refine hcombo.congr (fun m => ?_)
  have hw : 0 < qSeqBC m - 1 := qSeqBC_sub_one_pos m
  have harg : epsBC m / 4 * (qSeqBC m - 1) = (qSeqBC m - 1) ^ 3 / 4 := by
    rw [epsBC_eq_sq]; ring
  rw [harg, Real.log_div (pow_ne_zero 3 (ne_of_gt hw)) (by norm_num), Real.log_pow]
  push_cast
  ring


end QOU.Archimedean
