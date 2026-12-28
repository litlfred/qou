import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LineFderiv

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 33 of 34: `fderiv_metE`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.fderiv_metE`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

variable (X : E6)

/-- **The first derivative of the metric** at the base point. -/
theorem fderiv_metE (v w : E6) : fderiv ℝ (metE T) 0 X v w =
    T.x * (star (toC X 2) * toC v 1 * star (toC w 0) +
        toC v 0 * star (star (toC X 2) * toC w 1)).re +
      T.y * (-(toC X 2 * toC v 0) * star (toC w 1) + toC v 1 * star (-(toC X 2 * toC w 0))).re +
      T.z * (-(star (toC X 0) * toC v 1) * star (toC w 2) +
        toC v 2 * star (-(star (toC X 0) * toC w 1))).re := by
  have h1 := line_fderiv X (contDiff_metE T)
  have h2 : HasDerivAt (fun t : ℝ => metE T (0 + t • X) v w) (fderiv ℝ (metE T) 0 X v w) 0 :=
    ((h1.clm_apply (hasDerivAt_const 0 v)).clm_apply (hasDerivAt_const 0 w)).congr_deriv (by simp)
  simp only [met_apply] at h2
  obtain ⟨fA, fB, fC⟩ := line_fac X
  have h3 := (((fA.const_mul T.x).mul (line_re (line_saL X v) (line_saL X w))).add
    ((fB.const_mul T.y).mul (line_re (line_beL X v) (line_beL X w)))).add
    ((fC.const_mul T.z).mul (line_re (line_tcL X v) (line_tcL X w)))
  refine (h2.unique h3).trans ?_
  simp only [base_line, saL_zero, beL_zero, tcL_zero, fac_zero.1, fac_zero.2.1, fac_zero.2.2]
  ring

end QOU.Eightfold.ButruilleNK.Flag
