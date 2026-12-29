import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LineRe

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 32 of 34: `line_fderiv`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_fderiv`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

variable (X : E6)

theorem line_fderiv {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {f : E6 → F}
    (h : ContDiff ℝ ∞ f) : HasDerivAt (fun t : ℝ => f (0 + t • X)) (fderiv ℝ f 0 X) 0 := by
  have h1 : HasFDerivAt f (fderiv ℝ f 0) (0 + (0 : ℝ) • X) := by
    rw [base_line]; exact (h.differentiable (by simp) 0).hasFDerivAt
  have h2 : HasDerivAt (fun t : ℝ => (0 : E6) + t • X) X 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const X).const_add (0 : E6)
  exact HasFDerivAt.comp_hasDerivAt (f := fun t : ℝ => (0 : E6) + t • X) (0 : ℝ) h1 h2

end QOU.Eightfold.ButruilleNK.Flag
