import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.CpxApply

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 12 of 36: `contDiff_met`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.contDiff_met`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

-- Lean v4.35 port: Mathlib's own value; `IsBoundedSMul ℝ (E6 →L[ℝ] E6 →L[ℝ] ℝ)` needs it.
set_option maxSynthPendingDepth 3 in
theorem contDiff_met : ContDiff ℝ ∞ metE := by
  have h := contDiff_fac.mul contDiff_fac
  exact (h.smul contDiff_const).sub ((h.mul h).smul
    (dotE.contDiff.smulRight dotE.contDiff))

end QOU.Eightfold.ButruilleNK.S6
