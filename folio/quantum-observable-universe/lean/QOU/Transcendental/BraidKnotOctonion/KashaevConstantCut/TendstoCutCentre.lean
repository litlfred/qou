import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut.Vol41MemConstantCut
import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut
import QOU.Core.KashaevSaddleFloor
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant

/-!
# `KashaevConstantCut`, step 10 of 10: `tendsto_cutCentre`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevConstantCut.lean`, which holds step 1.

Archimedean step: T2 tendsto_cutCentre
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- The centre tends to `−¼·log 3`, so the cut closes on the constant. -/
theorem tendsto_cutCentre : Tendsto cutCentre atTop (𝓝 (-(Real.log 3 / 4))) := by
  have hpi := Real.pi_pos
  have h3 : 0 < π * Real.sqrt 3 := by positivity
  have hl := ((Real.continuousAt_log (by positivity : π / (π * Real.sqrt 3) ≠ 0)).tendsto).comp
    ((tendsto_const_nhds (x := π)).div tendsto_N_mul_gaussCoeff h3.ne')
  have h := (tendsto_bandCentre_sub_log.add tendsto_tilt_sq_div_gaussCoeff).add (hl.div_const 2)
  have hv : (0 : ℝ) + 0 + Real.log (π / (π * Real.sqrt 3)) / 2 = -(Real.log 3 / 4) := by
    rw [show π / (π * Real.sqrt 3) = (Real.sqrt 3)⁻¹ by field_simp, Real.log_inv,
      Real.log_sqrt (by norm_num)]
    ring
  rw [hv] at h
  exact h

end QOU.Knot.FigureEightVolume
