/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckR3.NormBound
import QOU.Transcendental.FluidDynamics.DeTurckGluckR3.Measurability
import Mathlib.MeasureTheory.Function.L2Space

/-!
# DeTurck–Gluck, Theorem 7 on `ℝ³`: the bound for the helicity

`|H(V)| ≤ R |V|²` on a compact `Ω ⊂ ℝ³` with the volume of a ball of radius `R`. The norm bound
for the Biot–Savart operator (`deTurckGluckR3`) gives this by the Cauchy–Schwarz inequality.

-- Ref: [0406276v1] D. DeTurck, H. Gluck, §13, Thm 7.

Archimedean step: T3 `abs_helicity_le`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real

/-- **DeTurck–Gluck Thm 7, the helicity bound on `ℝ³`**: `|H(V)| ≤ R |V|²_{L²(Ω)}`.

Cited result: 0406276v1#theorem:7 (part; missing:
that S^3 and H^3 satisfy the axioms assumed here) -/
theorem abs_helicity_le {Ω : Set E3} (hΩ : IsCompact Ω) {R : ℝ} (hR : 0 < R)
    (hvol : volume (Metric.ball (0 : E3) R) = volume Ω) {V : E3 → E3} (hV : ContinuousOn V Ω) :
    |helicity volume Ω (biotSavart Ω V) V| ≤ R * l2sq volume Ω V := by
  have hm : MeasurableSet Ω := hΩ.measurableSet
  have hVm : AEStronglyMeasurable V (volume.restrict Ω) := hV.aestronglyMeasurable hm
  have hΩ0 : 0 < volume Ω := hvol ▸ Metric.measure_ball_pos volume 0 hR
  haveI : IsFiniteMeasure (volume.restrict Ω) := ⟨by simpa using hΩ.measure_lt_top⟩
  have hBm : AEStronglyMeasurable (biotSavart Ω V) (volume.restrict Ω) :=
    aestronglyMeasurable_biotSavart hVm
  have hVL : MemLp V 2 (volume.restrict Ω) :=
    (memLp_two_iff_integrable_sq_norm hVm).mpr ((hV.norm.pow 2).integrableOn_compact hΩ)
  have hBL : MemLp (biotSavart Ω V) 2 (volume.restrict Ω) := by
    refine ⟨hBm, ?_⟩
    rw [eLpNorm_lt_top_iff_lintegral_rpow_enorm_lt_top (by norm_num) (by norm_num)]
    refine lt_of_le_of_lt ?_ (lt_of_le_of_lt (lintegral_sq_biotSavart_le hΩ hR hvol hV)
      ENNReal.ofReal_lt_top)
    refine le_of_eq (lintegral_congr fun x => ?_)
    simp
  exact helicity_bound_of_norm_bound hR.le hBL hVL (deTurckGluckR3 Ω hΩ hΩ0 R hR hvol V hV)

end QOU.FluidDynamics.DeTurckGluck
