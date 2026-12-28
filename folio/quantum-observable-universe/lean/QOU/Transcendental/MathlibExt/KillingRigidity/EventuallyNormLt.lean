import QOU.Transcendental.MathlibExt.KillingRigidity.KillingDeriv

/-!
# Step 6 of 8: `eventually_norm_lt`

The overview is in `QOU.Transcendental.MathlibExt.KillingRigidity`.

Archimedean step: T3 `MathlibExt.LocalAction.eventually_norm_lt`
-/

namespace MathlibExt.LocalAction

open Filter Topology Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
  {T : H →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {C : ℝ}

omit [NormedSpace ℝ E] [NormedSpace ℝ F] in
theorem eventually_norm_lt {f : E → F} {o : E} {B : ℝ} (hf : ContinuousAt f o) (h : ‖f o‖ < B) :
    ∀ᶠ u in 𝓝 o, ‖f u‖ < B :=
  hf.norm.eventually (gt_mem_nhds h)

end MathlibExt.LocalAction
