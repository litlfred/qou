import QOU.Transcendental.MathlibExt.KillingRigidity.HasFDerivAtForm

/-!
# Step 5 of 8: `killing_deriv`

The overview is in `QOU.Transcendental.MathlibExt.KillingRigidity`.

Archimedean step: T3 `MathlibExt.LocalAction.killing_deriv`
-/

namespace MathlibExt.LocalAction

open Filter Topology Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
  {T : H →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {C : ℝ}

/-- The first derivative of the Killing equation. -/
theorem killing_deriv (hC : 0 < C) (hT : ∀ h v w, |T h v w| ≤ C * ‖h‖ * ‖v‖ * ‖w‖)
    {g : E → H} {Y : E → E} {u : E} (hg : ContDiffAt ℝ 2 g u)
    (hY : ContDiffAt ℝ 2 Y u) (hK : ∀ᶠ u in 𝓝 u, ∀ v w, T (fderiv ℝ g u (Y u)) v w +
      T (g u) (fderiv ℝ Y u v) w + T (g u) v (fderiv ℝ Y u w) = 0) (z v w : E) :
    T (g u) (fderiv ℝ (fderiv ℝ Y) u z v) w + T (g u) v (fderiv ℝ (fderiv ℝ Y) u z w) =
      -(T (fderiv ℝ (fderiv ℝ g) u z (Y u)) v w + T (fderiv ℝ g u (fderiv ℝ Y u z)) v w +
        T (fderiv ℝ g u z) (fderiv ℝ Y u v) w + T (fderiv ℝ g u z) v (fderiv ℝ Y u w)) := by
  have g1 : HasFDerivAt g (fderiv ℝ g u) u := (hg.differentiableAt two_ne_zero).hasFDerivAt
  have g2 : HasFDerivAt (fderiv ℝ g) (fderiv ℝ (fderiv ℝ g) u) u :=
    ((hg.fderiv_right (m := 1) le_rfl).differentiableAt one_ne_zero).hasFDerivAt
  have y1 : HasFDerivAt Y (fderiv ℝ Y u) u := (hY.differentiableAt two_ne_zero).hasFDerivAt
  have y2 : HasFDerivAt (fderiv ℝ Y) (fderiv ℝ (fderiv ℝ Y) u) u :=
    ((hY.fderiv_right (m := 1) le_rfl).differentiableAt one_ne_zero).hasFDerivAt
  have cst := fun x : E => hasFDerivAt_const (𝕜 := ℝ) x u
  obtain ⟨f1, a1, b1⟩ := hasFDerivAt_form hC hT (g2.clm_apply y1) (cst v) (cst w)
  obtain ⟨f2, a2, b2⟩ := hasFDerivAt_form hC hT g1 (y2.clm_apply (cst v)) (cst w)
  obtain ⟨f3, a3, b3⟩ := hasFDerivAt_form hC hT g1 (cst v) (y2.clm_apply (cst w))
  have h := DFunLike.congr_fun (((a1.add a2).add a3).unique
    ((hasFDerivAt_const (0 : ℝ) u).congr_of_eventuallyEq (hK.mono fun u hu => hu v w))) z
  rw [ContinuousLinearMap.add_apply, ContinuousLinearMap.add_apply, b1, b2, b3] at h
  simp at h
  linarith

end MathlibExt.LocalAction
