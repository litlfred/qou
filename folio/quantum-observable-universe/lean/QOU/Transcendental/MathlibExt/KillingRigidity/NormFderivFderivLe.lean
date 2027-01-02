import QOU.Transcendental.MathlibExt.KillingRigidity.EventuallyNormLt

/-!
# Step 7 of 8: `norm_fderiv_fderiv_le`

The overview is in `QOU.Transcendental.MathlibExt.KillingRigidity`.

Archimedean step: T3 `MathlibExt.LocalAction.norm_fderiv_fderiv_le`
-/

namespace MathlibExt.LocalAction

open Filter Topology Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
  {T : H →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {C : ℝ}

/-- The second derivative of a Killing field is bounded by the field and its first derivative. -/
theorem norm_fderiv_fderiv_le (hC : 0 < C) (hT : ∀ h v w, |T h v w| ≤ C * ‖h‖ * ‖v‖ * ‖w‖)
    {g : E → H} {Y : E → E} {u : E} {c B n : ℝ} (hc : 0 < c) (k1 : ContDiffAt ℝ 2 Y u)
    (k2 : ContDiffAt ℝ 2 g u) (k3 : ∀ᶠ u in 𝓝 u, ∀ v w, T (fderiv ℝ g u (Y u)) v w +
      T (g u) (fderiv ℝ Y u v) w + T (g u) v (fderiv ℝ Y u w) = 0)
    (k4 : ∀ w, c * ‖w‖ ^ 2 ≤ T (g u) w w) (k5 : ‖fderiv ℝ g u‖ < B)
    (k6 : ‖fderiv ℝ (fderiv ℝ g) u‖ < B) (k7 : ∀ v w, T (g u) v w = T (g u) w v)
    (n1 : ‖Y u‖ ≤ n) (n2 : ‖fderiv ℝ Y u‖ ≤ n) :
    ‖fderiv ℝ (fderiv ℝ Y) u‖ ≤ 3 * (4 * (C * B)) / (2 * c) * n := by
  have n0 : 0 ≤ n := (norm_nonneg _).trans n1
  have hB : 0 ≤ B := (norm_nonneg _).trans k5.le
  have hS : ∀ z v, fderiv ℝ (fderiv ℝ Y) u z v = fderiv ℝ (fderiv ℝ Y) u v z :=
    (k1.isSymmSndFDerivAt (by simp)).eq
  have hY' : ∀ z, ‖fderiv ℝ Y u z‖ ≤ n * ‖z‖ := fun z =>
    (ContinuousLinearMap.le_opNorm _ _).trans (by gcongr)
  have b2 := norm_le_of_symm k7 hc k4 (N := 4 * (C * B) * n) hS fun z v w => by
    rw [killing_deriv hC hT k2 k1 k3, abs_neg]
    have h1 : ‖fderiv ℝ (fderiv ℝ g) u z (Y u)‖ ≤ B * ‖z‖ * n :=
      (ContinuousLinearMap.le_opNorm₂ _ _ _).trans (by gcongr)
    have h2 : ∀ z, ‖fderiv ℝ g u z‖ ≤ B * ‖z‖ := fun z =>
      (ContinuousLinearMap.le_opNorm _ _).trans (by gcongr)
    have h3 : ‖fderiv ℝ g u (fderiv ℝ Y u z)‖ ≤ B * (n * ‖z‖) :=
        (h2 _).trans (by gcongr; exact hY' z)
    have e1 : |T (fderiv ℝ (fderiv ℝ g) u z (Y u)) v w| ≤ C * B * n * ‖z‖ * ‖v‖ * ‖w‖ :=
      (hT _ _ _).trans (by
        calc _ ≤ C * (B * ‖z‖ * n) * ‖v‖ * ‖w‖ := by gcongr
          _ = _ := by ring)
    have e2 : |T (fderiv ℝ g u (fderiv ℝ Y u z)) v w| ≤ C * B * n * ‖z‖ * ‖v‖ * ‖w‖ :=
      (hT _ _ _).trans (by
        calc _ ≤ C * (B * (n * ‖z‖)) * ‖v‖ * ‖w‖ := by gcongr
          _ = _ := by ring)
    have e3 : |T (fderiv ℝ g u z) (fderiv ℝ Y u v) w| ≤ C * B * n * ‖z‖ * ‖v‖ * ‖w‖ :=
      (hT _ _ _).trans (by
        calc _ ≤ C * (B * ‖z‖) * (n * ‖v‖) * ‖w‖ := by gcongr; exacts [h2 z, hY' v]
          _ = _ := by ring)
    have e4 : |T (fderiv ℝ g u z) v (fderiv ℝ Y u w)| ≤ C * B * n * ‖z‖ * ‖v‖ * ‖w‖ :=
      (hT _ _ _).trans (by
        calc _ ≤ C * (B * ‖z‖) * ‖v‖ * (n * ‖w‖) := by gcongr; exacts [h2 z, hY' w]
          _ = _ := by ring)
    rw [abs_le] at *
    constructor <;> linarith [e1.1, e1.2, e2.1, e2.2, e3.1, e3.2, e4.1, e4.2]
  exact ContinuousLinearMap.opNorm_le_bound₂ _ (by positivity) fun z v =>
    (b2 z v).trans_eq (by ring)

end MathlibExt.LocalAction
