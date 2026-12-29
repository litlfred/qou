import QOU.Transcendental.MathlibExt.KillingRigidity.NormLeOfSymm

/-!
# Step 4 of 8: `hasFDerivAt_form`

The overview is in `QOU.Transcendental.MathlibExt.KillingRigidity`.

Archimedean step: T3 `MathlibExt.LocalAction.hasFDerivAt_form`
-/

namespace MathlibExt.LocalAction

open Filter Topology Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
  {T : H →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {C : ℝ}

/-- The derivative of the metric applied to two vector fields. -/
theorem hasFDerivAt_form (hC : 0 < C) (hT : ∀ h v w, |T h v w| ≤ C * ‖h‖ * ‖v‖ * ‖w‖)
    {h : E → H} {v w : E → E} {h' : E →L[ℝ] H} {v' w' : E →L[ℝ] E} {u : E}
    (hh : HasFDerivAt h h' u) (hv : HasFDerivAt v v' u) (hw : HasFDerivAt w w' u) :
    ∃ f' : E →L[ℝ] ℝ, HasFDerivAt (fun u => T (h u) (v u) (w u)) f' u ∧
      ∀ z, f' z = T (h' z) (v u) (w u) + T (h u) (v' z) (w u) + T (h u) (v u) (w' z) := by
  have hb : IsBoundedBilinearMap ℝ (fun p : H × E => T p.1 p.2) :=
    { add_left := fun x y z => by simp
      smul_left := fun c x y => by simp
      add_right := fun x y z => by simp
      smul_right := fun c x y => by simp
      bound := ⟨C, hC, fun x y => ContinuousLinearMap.opNorm_le_bound _ (by positivity)
        fun w => hT x y w⟩ }
  have h2 := ((hb.hasFDerivAt (h u, v u)).comp u (hh.prodMk hv)).clm_apply hw
  refine ⟨_, h2, fun z => ?_⟩
  simp
  ring

end MathlibExt.LocalAction
