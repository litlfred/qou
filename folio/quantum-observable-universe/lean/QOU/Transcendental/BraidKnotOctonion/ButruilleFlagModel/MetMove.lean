import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.CoordsMove

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 8 of 34: `met_move`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.met_move`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

/-- **The metric is invariant.** -/
theorem met_move (h0 : den0 g u ≠ 0) (h2 : den2 g u ≠ 0) (v w : E6) :
    metE T (charted.move g u) (fderiv ℝ (charted.move g) u v) (fderiv ℝ (charted.move g) u w) =
      metE T u v w := by
  obtain ⟨a1, a2, a3⟩ := coords_move g h0 h2 v
  obtain ⟨b1, b2, b3⟩ := coords_move g h0 h2 w
  have ha := (Complex.normSq_pos.mpr h0).ne'
  have hb := (Complex.normSq_pos.mpr h2).ne'
  have e1 := lenP_move g h0
  have e2 := lenQ_move g h0 h2
  rw [met_apply, met_apply, a1, a2, a3, b1, b2, b3, re_factor, re_factor, re_factor, facA, facB,
    facC, nfP_move g h0, nfQ_move g h0 h2]
  simp only [Complex.normSq_mul, Complex.normSq_inv]
  set a := Complex.normSq (den0 g u)
  set b := Complex.normSq (den2 g u)
  have ia : a * a⁻¹ = 1 := mul_inv_cancel₀ ha
  have ib : b * b⁻¹ = 1 := mul_inv_cancel₀ hb
  have eA : lenQ (toC (charted.move g u)) *
      (nfP u * a * (nfP u * a)) * (b * a⁻¹ * a⁻¹) = facA u := by
    rw [facA, ← e2]
    linear_combination lenQ (toC (charted.move g u)) * nfP u * nfP u * b * (a * a⁻¹ + 1) * ia
  have eB : nfP u * a * (nfQ u * b) * (a⁻¹ * b⁻¹) = facB u := by
    rw [facB]
    linear_combination nfP u * nfQ u * (b * b⁻¹ * ia + ib)
  have eC : lenP (toC (charted.move g u)) *
      (nfQ u * b * (nfQ u * b)) * (a * b⁻¹ * b⁻¹) = facC u := by
    rw [facC, ← e1]
    linear_combination lenP (toC (charted.move g u)) * nfQ u * nfQ u * a * (b * b⁻¹ + 1) * ib
  rw [← eA, ← eB, ← eC]
  ring

end QOU.Eightfold.ButruilleNK.Flag
