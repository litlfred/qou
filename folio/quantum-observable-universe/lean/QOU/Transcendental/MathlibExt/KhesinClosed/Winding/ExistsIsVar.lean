import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.ExpSurj

/-!
# The variation of the angle along a curve in the circle: `exists_isVar`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 exists_isVar
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

/-- The variation exists. -/
lemma exists_isVar (hst : s ≤ t) (hf : ContinuousOn f (Icc s t)) : ∃ w, IsVar f s t w := by
  rcases hst.eq_or_lt with rfl | hlt
  · obtain ⟨θ, hθ⟩ := exp_surj (f s)
    refine ⟨0, fun _ => θ, continuousOn_const, fun u hu => ?_, sub_self _⟩
    rw [hθ, le_antisymm hu.2 hu.1]
  have hp : 0 < t - s := sub_pos.2 hlt
  let F : C(unitInterval, Circle) := ⟨fun u => f (s + (t - s) * u),
    hf.comp_continuous (by fun_prop) fun u => ⟨by nlinarith [u.2.1], by nlinarith [u.2.2]⟩⟩
  obtain ⟨e, he⟩ := exp_surj (F 0)
  obtain ⟨Γ, h1, -⟩ := isCoveringMap_circleExp.exists_path_lifts F e he.symm
  have hu : ∀ u ∈ Icc s t, (u - s) / (t - s) ∈ Icc (0 : ℝ) 1 := fun u hu =>
    ⟨div_nonneg (sub_nonneg.2 hu.1) hp.le, (div_le_one hp).2 (by linarith [hu.2])⟩
  refine ⟨_, fun u => Γ (projIcc 0 1 zero_le_one ((u - s) / (t - s))),
    (Γ.continuous.comp (continuous_projIcc.comp (by fun_prop))).continuousOn, fun u h => ?_, rfl⟩
  have h2 := congrFun h1 (projIcc 0 1 zero_le_one ((u - s) / (t - s)))
  rw [Function.comp_apply] at h2
  rw [h2]
  change f u = f _
  rw [projIcc_of_mem zero_le_one (hu u h)]
  congr 1
  field_simp
  ring

end MathlibExt.KhesinClosed
