import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LineNfQ

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 26 of 34: `line_fac`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_fac`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

variable (X : E6)

theorem line_fac : HasDerivAt (fun t : ℝ => facA (0 + t • X)) 0 0 ∧
    HasDerivAt (fun t : ℝ => facB (0 + t • X)) 0 0 ∧
    HasDerivAt (fun t : ℝ => facC (0 + t • X)) 0 0 :=
  ⟨((line_lenQ X).mul ((line_nfP X).mul (line_nfP X))).congr_deriv (by simp),
    ((line_nfP X).mul (line_nfQ X)).congr_deriv (by simp),
    ((line_lenP X).mul ((line_nfQ X).mul (line_nfQ X))).congr_deriv (by simp)⟩

end QOU.Eightfold.ButruilleNK.Flag
