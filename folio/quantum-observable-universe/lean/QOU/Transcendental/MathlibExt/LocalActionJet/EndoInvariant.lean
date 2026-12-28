import QOU.Transcendental.MathlibExt.LocalActionJet.FderivUnit

/-!
# The vector fields of a local group action at one point, step 9 of 11: `endo_invariant`

The overview is in `QOU.Transcendental.MathlibExt.LocalActionJet`.

Archimedean step: T3 `MathlibExt.LocalAction.endo_invariant`
-/

namespace MathlibExt.LocalAction

open Filter Topology

variable {V E F : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {A : V × E → E} {m : V × V → V} {o : E}

/-- **An invariant field of endomorphisms.** -/
theorem endo_invariant (hA : ContDiffAt ℝ 2 A (0, o)) (h0 : ∀ᶠ u in 𝓝 o, A (0, u) = u)
    {J : E → E →L[ℝ] E} (hJ : DifferentiableAt ℝ J o)
    (hinv : ∀ᶠ g in 𝓝 (0 : V), ∀ v, J (A (g, o)) (fderiv ℝ A (g, o) (0, v)) =
      fderiv ℝ A (g, o) (0, J o v)) (a : V) (v : E) :
    fderiv ℝ J o (field A a o) v = fieldDeriv A o a (J o v) - J o (fieldDeriv A o a v) := by
  have ho : A (0, o) = o := h0.self_of_nhds
  have h1 := (hasFDerivAt_comp_orbit hA ho hJ).clm_apply (hasFDerivAt_partial hA v)
  have h2 := h1.unique ((hasFDerivAt_partial hA (J o v)).congr_of_eventuallyEq
    (hinv.mono fun g hg => hg v))
  have h3 : J (A (0, o)) (fderiv ℝ (fderiv ℝ A) (0, o) (a, 0) (0, v)) +
      fderiv ℝ J o (fderiv ℝ A (0, o) (a, 0)) (fderiv ℝ A (0, o) (0, v)) =
        fderiv ℝ (fderiv ℝ A) (0, o) (a, 0) (0, J o v) := DFunLike.congr_fun h2 a
  rw [fderiv_unit hA h0, ho] at h3
  rw [fieldDeriv_eq hA, fieldDeriv_eq hA, ← h3, field]
  abel

end MathlibExt.LocalAction
