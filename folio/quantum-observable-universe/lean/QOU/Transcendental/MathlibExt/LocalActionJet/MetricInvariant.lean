import QOU.Transcendental.MathlibExt.LocalActionJet.EndoInvariant

/-!
# The vector fields of a local group action at one point, step 10 of 11: `metric_invariant`

The overview is in `QOU.Transcendental.MathlibExt.LocalActionJet`.

Archimedean step: T3 `MathlibExt.LocalAction.metric_invariant`
-/

namespace MathlibExt.LocalAction

open Filter Topology

variable {V E F : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {A : V × E → E} {m : V × V → V} {o : E}

/-- **An invariant metric.** -/
theorem metric_invariant (hA : ContDiffAt ℝ 2 A (0, o)) (h0 : ∀ᶠ u in 𝓝 o, A (0, u) = u)
    {g : E → E →L[ℝ] E →L[ℝ] ℝ} (hg : DifferentiableAt ℝ g o)
    (hinv : ∀ᶠ h in 𝓝 (0 : V), ∀ v w, g (A (h, o)) (fderiv ℝ A (h, o) (0, v))
      (fderiv ℝ A (h, o) (0, w)) = g o v w) (a : V) (v w : E) :
    fderiv ℝ g o (field A a o) v w + g o (fieldDeriv A o a v) w + g o v (fieldDeriv A o a w) =
      0 := by
  have ho : A (0, o) = o := h0.self_of_nhds
  have h0' := hasFDerivAt_comp_orbit (F := E →L[ℝ] E →L[ℝ] ℝ) hA ho hg
  have h1' := HasFDerivAt.clm_apply h0' (hasFDerivAt_partial hA v)
  have h1 := HasFDerivAt.clm_apply h1' (hasFDerivAt_partial hA w)
  have h2 := h1.unique ((hasFDerivAt_const (g o v w) (0 : V)).congr_of_eventuallyEq
    (hinv.mono fun h hh => hh v w))
  have h3 : g (A (0, o)) (fderiv ℝ A (0, o) (0, v))
      (fderiv ℝ (fderiv ℝ A) (0, o) (a, 0) (0, w)) +
      (g (A (0, o)) (fderiv ℝ (fderiv ℝ A) (0, o) (a, 0) (0, v)) +
        fderiv ℝ g o (fderiv ℝ A (0, o) (a, 0)) (fderiv ℝ A (0, o) (0, v)))
        (fderiv ℝ A (0, o) (0, w)) = 0 := DFunLike.congr_fun h2 a
  rw [fderiv_unit hA h0, fderiv_unit hA h0, ho, ContinuousLinearMap.add_apply] at h3
  rw [fieldDeriv_eq hA, fieldDeriv_eq hA, field]
  linarith

end MathlibExt.LocalAction
