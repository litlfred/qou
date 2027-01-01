import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.MetMove

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 9 of 34: `cpx_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.cpx_move`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

/-- **The endomorphism is invariant.** -/
theorem cpx_move (h0 : den0 g u ≠ 0) (h2 : den2 g u ≠ 0) (v : E6) :
    cpxE T (charted.move g u) (fderiv ℝ (charted.move g) u v) =
      fderiv ℝ (charted.move g) u (cpxE T u v) := by
  obtain ⟨a1, a2, a3⟩ := coords_move g h0 h2 v
  have hl := inv_mul_cancel₀ h0
  have hk := inv_mul_cancel₀ h2
  have he : eeC (charted.move g u) = ee ((nfP u : ℂ) * (den0 g u * star (den0 g u)))
      ((nfQ u : ℂ) * (den2 g u * star (den2 g u)))
      (act (lin g) (lin' g) (den0 g u)⁻¹ (den2 g u)⁻¹ (toC u)) := by
    rw [eeC, nfP_move g h0, nfQ_move g h0 h2, cast_normSq, cast_normSq, toC_move]; rfl
  have k1 : dact (lin g) (lin' g) (den0 g u)⁻¹ (den2 g u)⁻¹ (toC u) (ff (toC u)) =
      (den2 g u * (den0 g u)⁻¹ * (den0 g u)⁻¹) • ff (moveC g u) := dact_ff (cross_lin g) hl hk
  have k2 : dact (lin g) (lin' g) (den0 g u)⁻¹ (den2 g u)⁻¹ (toC u) (eeC u) =
      ((den0 g u)⁻¹ * (den2 g u)⁻¹) • eeC (charted.move g u) := by
    rw [he]; exact dact_ee (dot_lin g) hl hk (star_lin g) (nfP_eq u) (nfQ_eq u)
  have k3 : dact (lin g) (lin' g) (den0 g u)⁻¹ (den2 g u)⁻¹ (toC u) gg =
      (den0 g u * (den2 g u)⁻¹ * (den2 g u)⁻¹) • gg := dact_gg (cross_lin' g) hk
  have h : toC (cpxE T (charted.move g u) (fderiv ℝ (charted.move g) u v)) =
      toC (fderiv ℝ (charted.move g) u (cpxE T u v)) := by
    rw [toC_fderiv_move g h0 h2, cpx_apply, cpx_apply, dact_comb, k1, k2, k3, a1, a2, a3, toC_move]
    module
  rw [← ofC_toC (cpxE T _ _), h, ofC_toC]

end QOU.Eightfold.ButruilleNK.Flag
