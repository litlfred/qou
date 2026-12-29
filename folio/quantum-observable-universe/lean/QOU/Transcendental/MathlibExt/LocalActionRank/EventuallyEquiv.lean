import QOU.Transcendental.MathlibExt.LocalActionRank.ContinuousAtCompRight

/-!
# The orbit map of a local group action has constant rank, step 3 of 4: `eventually_equiv`

The overview is in `QOU.Transcendental.MathlibExt.LocalActionRank`.

Archimedean step: T3 `MathlibExt.LocalAction.eventually_equiv`
-/

namespace MathlibExt.LocalAction

open Filter Topology Module

variable {V E : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] {A : V × E → E} {m : V × V → V} {o : E}

omit [NormedSpace ℝ V] in
theorem eventually_equiv [CompleteSpace E] {B : V → E →L[ℝ] E} (hB : ContinuousAt B 0)
    (h0 : B 0 = ContinuousLinearMap.id ℝ E) :
    ∀ᶠ a in 𝓝 0, ∃ u : E ≃L[ℝ] E, (u : E →L[ℝ] E) = B a :=
  hB.eventually (by rw [h0]; exact ContinuousLinearEquiv.nhds (ContinuousLinearEquiv.refl ℝ E))

end MathlibExt.LocalAction
