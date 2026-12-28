import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra.Rep
import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor

/-!
# The action of `SU(3)` near the base point as a function of the linear map

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.eventually_coord`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology
open Filter MathlibExt.FlagFrame

/-- The coordinates of the tangent space. -/
noncomputable def coordT : E6 ≃L[ℝ] C3 :=
  ContinuousLinearEquiv.equivOfInverse toCL ofCL ofC_toC toC_ofC

theorem coordT_apply (v : E6) : coordT v = toC v := rfl

/-- The complex conjugate of a linear map. -/
def conj3 (A : End3) : C3 →ₗ[ℂ] C3 where
  toFun x := star (A (star x))
  map_add' x y := by rw [star_add, map_add, star_add]
  map_smul' c x := by rw [star_smul, map_smul, star_smul, star_star]; rfl

theorem conj3_apply (A : End3) (x : C3) (i : Fin 3) : conj3 A x i = star (A (star x) i) := rfl

theorem conj3_rep (g : SU 3) : conj3 (rep3 g) = lin' g := LinearMap.ext fun x =>
  (star_lin g (star x)).trans (by rw [star_star])

/-- The image of the base point. -/
noncomputable def mvPt (A : End3) : C3 :=
  act (A : C3 →ₗ[ℂ] C3) (conj3 A) (A b0 0)⁻¹ (conj3 A b2 2)⁻¹ 0

/-- The differential at the base point. -/
noncomputable def mvDiff (A : End3) : C3 →ₗ[ℝ] C3 where
  toFun := dact (A : C3 →ₗ[ℂ] C3) (conj3 A) (A b0 0)⁻¹ (conj3 A b2 2)⁻¹ 0
  map_add' v w := by
    have := dact_comb (B := (A : C3 →ₗ[ℂ] C3)) (B' := conj3 A) (l := (A b0 0)⁻¹)
      (k := (conj3 A b2 2)⁻¹) (u := 0) v w 0 1 1 0
    simpa only [one_smul, zero_smul, add_zero] using this
  map_smul' c v := by
    have := dact_comb (B := (A : C3 →ₗ[ℂ] C3)) (B' := conj3 A) (l := (A b0 0)⁻¹)
      (k := (conj3 A b2 2)⁻¹) (u := 0) v 0 0 (c : ℂ) 0 0
    simp only [zero_smul, add_zero] at this
    exact this

theorem ptP_zero : ptP (0 : C3) = b0 := funext3 rfl rfl rfl

theorem ptQ_zero : ptQ (0 : C3) = b2 := by
  refine funext3 ?_ ?_ ?_ <;> simp [ptQ, b2]

/-- **Near the identity the action in the chart is given by `mvPt` and `mvDiff`.** -/
theorem eventually_coord : ∀ᶠ A in 𝓝 (1 : End3), ∀ g, rep3 g = A →
    g • charted.o ∈ charted.φ.source ∧ coordT (charted.move g 0) = mvPt A ∧
      ∀ v, coordT (fderiv ℝ (charted.move g) 0 v) = mvDiff A (coordT v) := by
  have c (x : C3) (i : Fin 3) : Continuous fun A : End3 => A x i :=
    (continuous_apply i).comp (ContinuousLinearMap.apply ℂ C3 x).continuous
  have h1 : ∀ᶠ A in 𝓝 (1 : End3), A b0 0 ≠ 0 := (c b0 0).continuousAt.eventually_ne (by
    change (b0 : C3) 0 ≠ 0
    exact one_ne_zero)
  have h2 : ∀ᶠ A in 𝓝 (1 : End3), conj3 A b2 2 ≠ 0 :=
    (c (star b2) 2).star.continuousAt.eventually_ne (by
      change star (star (b2 : C3)) 2 ≠ 0
      rw [star_star]
      exact one_ne_zero)
  filter_upwards [h1, h2] with A hA hA' g hg
  subst hg
  have k0 : den0 g 0 = rep3 g b0 0 := by rw [den0, toC_zero, ptP_zero]; rfl
  have k2 : den2 g 0 = conj3 (rep3 g) b2 2 := by rw [den2, toC_zero, ptQ_zero, conj3_rep]
  have n0 : den0 g 0 ≠ 0 := by rw [k0]; exact hA
  have n2 : den2 g 0 ≠ 0 := by rw [k2]; exact hA'
  refine ⟨?_, ?_, fun v => ?_⟩
  · have := (mem_source g 0).mpr ⟨n0, n2⟩
    rwa [symm_zero] at this
  · rw [coordT_apply, toC_move, moveC, k0, k2, toC_zero, mvPt, conj3_rep]; rfl
  · rw [coordT_apply, toC_fderiv_move g n0 n2, k0, k2, toC_zero]
    change _ = dact _ (conj3 (rep3 g)) _ _ 0 _
    rw [conj3_rep]; rfl

end QOU.Eightfold.ButruilleNK.Flag
