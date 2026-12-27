import QOU.Transcendental.MathlibExt.PrincipalBundle.Connection

/-!
# The adjoint action as a left and a right translation

Archimedean step: T3 Ad_eq
-/

set_option autoImplicit false

namespace PrincipalBundle

open Set Topology Manifold Bundle

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
  [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
  {EP HP P : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
  [TopologicalSpace HP] {IP : ModelWithCorners ℝ EP HP} [TopologicalSpace P] [ChartedSpace HP P]
  {E H G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [TopologicalSpace G] [ChartedSpace H G]
  {n m : ℕ∞} [Group G]
  [LieGroup I n G] (hm : m + 1 ≤ n)
include hm

/-- `Ad_g ξ = (g · ξ) · g⁻¹`. -/
theorem Ad_eq (g : G) (ξ : GroupLieAlgebra I G) :
    (Ad I g ξ : E) = divRight I (g * 1) (mfderiv I I (fun h : G => g * h) 1 ξ) := by
  have hn : 1 ≤ n := le_trans le_add_self hm
  have e : (fun h : G => g * h * g⁻¹) = (fun h => h * (g * 1)⁻¹) ∘ fun h => g * h :=
    funext fun h => by simp
  rw [Ad, e]
  exact mfderiv_comp_apply (g := fun h : G => h * (g * 1)⁻¹) (1 : G) (IsSmoothPrincipalBundle.mdiff_mul_right hn _ _)
    (IsSmoothPrincipalBundle.mdiff_mul_left hn g 1) ξ

end PrincipalBundle
