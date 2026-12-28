import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra.Rep
import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorChart

/-!
# The action of `Sp(2)` near the base point as a function of the linear map

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.eventually_coord`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology
open Filter MathlibExt.TwistorFrame
open MathlibExt.FlagFrame (funext3)
open Flag (C3 ofC toC ofCL toCL toC_ofC ofC_toC toC_zero)

/-- The coordinates of the tangent space. -/
noncomputable def coordT : E6 ≃L[ℝ] C3 :=
  ContinuousLinearEquiv.equivOfInverse toCL ofCL ofC_toC toC_ofC

theorem coordT_apply (v : E6) : coordT v = toC v := rfl

/-- The image of the base point. -/
noncomputable def mvPt (A : End4) : C3 := actZ (A : C4 →ₗ[ℂ] C4) (A e0 0)⁻¹ 0

/-- The differential at the base point. -/
noncomputable def mvDiff (A : End4) : C3 →ₗ[ℝ] C3 where
  toFun := dactZ (A : C4 →ₗ[ℂ] C4) (A e0 0)⁻¹ 0
  map_add' := dact_add
  map_smul' c := dact_smul (c : ℂ)

theorem ptZ_zero : ptZ (0 : C3) = e0 := by
  refine funext4 ?_ ?_ ?_ ?_ <;> rfl

/-- **Near the identity the action in the chart is given by `mvPt` and `mvDiff`.** -/
theorem eventually_coord : ∀ᶠ A in 𝓝 (1 : End4), ∀ g, rep4 g = A →
    g • charted.o ∈ charted.φ.source ∧ coordT (charted.move g 0) = mvPt A ∧
      ∀ v, coordT (fderiv ℝ (charted.move g) 0 v) = mvDiff A (coordT v) := by
  have c : Continuous fun A : End4 => A e0 0 :=
    (continuous_apply (0 : Fin 4)).comp (ContinuousLinearMap.apply ℂ C4 e0).continuous
  have h1 : ∀ᶠ A in 𝓝 (1 : End4), A e0 0 ≠ 0 := c.continuousAt.eventually_ne (by
    change (e0 : C4) 0 ≠ 0
    exact one_ne_zero)
  filter_upwards [h1] with A hA g hg
  subst hg
  have h2 : denZ g 0 = rep4 g e0 0 := by
    rw [denZ, toC_zero, ptZ_zero]; rfl
  have h3 : denZ g 0 ≠ 0 := by rw [h2]; exact hA
  refine ⟨?_, ?_, fun v => ?_⟩
  · have := (mem_source g 0).mpr h3
    rwa [symm_zero] at this
  · rw [coordT_apply, toC_move, moveC, h2, toC_zero]; rfl
  · rw [coordT_apply, toC_fderiv_move g h3, h2, toC_zero]; rfl

end QOU.Eightfold.ButruilleNK.Twistor
