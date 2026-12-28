import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6
import QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra.Rep

/-!
# The action of `G₂` near the base point as a function of the linear map

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS6Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.eventually_coord`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology
open Filter MathlibExt.CrossSeven

/-- The image of the base point. -/
noncomputable def mvPt (A : End7) : E6 := proj (A e1)

/-- The differential at the base point. -/
noncomputable def mvDiff (A : End7) : E6 →ₗ[ℝ] E6 :=
  dproj (A e1) ∘ₗ (A : V7 ℝ →ₗ[ℝ] V7 ℝ) ∘ₗ ins

theorem aff_zero_eq : aff 0 = e1 := by rw [aff, map_zero, add_zero]

/-- **Near the identity the action in the chart is given by `mvPt` and `mvDiff`.** -/
theorem eventually_coord : ∀ᶠ A in 𝓝 (1 : End7), ∀ g, rep7 g = A →
    g • charted.o ∈ charted.φ.source ∧
      ContinuousLinearEquiv.refl ℝ E6 (charted.move g 0) = mvPt A ∧
      ∀ v, ContinuousLinearEquiv.refl ℝ E6 (fderiv ℝ (charted.move g) 0 v) =
        mvDiff A (ContinuousLinearEquiv.refl ℝ E6 v) := by
  have c : Continuous fun A : End7 => A e1 0 :=
    (continuous_apply (0 : Fin 7)).comp (ContinuousLinearMap.apply ℝ (V7 ℝ) e1).continuous
  have h1 : ∀ᶠ A in 𝓝 (1 : End7), 0 < A e1 0 :=
    (isOpen_lt continuous_const c).mem_nhds (by
      change 0 < e1 0
      simp [e1])
  filter_upwards [h1] with A hA g hg
  subst hg
  have h2 : G2.lin g (aff 0) 0 = rep7 g e1 0 := by rw [aff_zero_eq]; rfl
  refine ⟨hA, ?_, fun v => ?_⟩
  · change charted.move g 0 = _
    rw [move_mv, mv, aff_zero_eq]; rfl
  · change fderiv ℝ (charted.move g) 0 v = _
    rw [move_mv, (hasFDerivAt_mv g (u := 0) (by rw [h2]; exact hA.ne')).fderiv, aff_zero_eq]; rfl

end QOU.Eightfold.ButruilleNK.S6
