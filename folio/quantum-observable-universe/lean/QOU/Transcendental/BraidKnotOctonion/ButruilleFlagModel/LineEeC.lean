import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LineFac

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 27 of 34: `line_eeC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_eeC`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

variable (X : E6)

theorem line_eeC (i : Fin 3) : HasDerivAt (fun t : ℝ => eeC (0 + t • X) i)
    ((![-star (toC X 2), 0, star (toC X 0)] : C3) i) 0 := by
  have sQ (j : Fin 3) := line_star (line_ptQ 0 X j)
  have sC (j : Fin 3) := line_star (line_toC 0 X j)
  fin_cases i
  · refine ((line_cast (line_nfQ X)).mul
      ((sQ 1).sub ((sQ 0).mul (line_toC 0 X 0)))).congr_deriv ?_
    simp [nfQ_zero, toC_zero]
  · refine ((line_cast (line_nfQ X)).mul
      ((sQ 2).sub ((sQ 0).mul (line_toC 0 X 1)))).congr_deriv ?_
    simp [nfQ_zero, toC_zero]
  · refine ((line_cast (line_nfP X)).mul
      ((sC 0).add ((sC 1).mul (line_toC 0 X 2)))).congr_deriv ?_
    simp [nfP_zero, toC_zero]

end QOU.Eightfold.ButruilleNK.Flag
