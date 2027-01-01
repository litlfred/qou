import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.NfQMove

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 7 of 34: `coords_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.coords_move`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

/-- **The coordinates of a tangent vector change by factors.** -/
theorem coords_move (h0 : den0 g u ≠ 0) (h2 : den2 g u ≠ 0) (v : E6) :
    saL (charted.move g u) (fderiv ℝ (charted.move g) u v) =
        den2 g u * (den0 g u)⁻¹ * (den0 g u)⁻¹ * saL u v ∧
      beL (charted.move g u) (fderiv ℝ (charted.move g) u v) =
        (den0 g u)⁻¹ * (den2 g u)⁻¹ * beL u v ∧
      tcL (charted.move g u) (fderiv ℝ (charted.move g) u v) =
        den0 g u * (den2 g u)⁻¹ * (den2 g u)⁻¹ * tcL u v := by
  have h := coords_dact (cross_lin g) (cross_lin' g) (dot_lin g) (inv_mul_cancel₀ h0)
    (inv_mul_cancel₀ h2) (star_lin g) (nfP_eq u) (nfQ_eq u) (toC v)
  simp only [saL_apply, beL_apply, tcL_apply]
  rw [toC_fderiv_move g h0 h2, nfP_move g h0, nfQ_move g h0 h2,
    cast_normSq, cast_normSq, toC_move]
  exact h

end QOU.Eightfold.ButruilleNK.Flag
