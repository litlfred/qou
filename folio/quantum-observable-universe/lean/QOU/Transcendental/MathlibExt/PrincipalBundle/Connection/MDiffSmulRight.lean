import QOU.Transcendental.MathlibExt.PrincipalBundle.Connection.MDiffSmul

/-!
# The orbit map of a point is differentiable

Archimedean step: T3 IsSmoothPrincipalBundle.mdiff_smul_right
-/

set_option autoImplicit false

namespace PrincipalBundle

open Set Topology Manifold

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
  [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
  {EP HP P : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
  [TopologicalSpace HP] {IP : ModelWithCorners ℝ EP HP} [TopologicalSpace P] [ChartedSpace HP P]
  {E H G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [TopologicalSpace G] [ChartedSpace H G] [Group G]
  [MulAction G P] {n : ℕ∞}

namespace IsSmoothPrincipalBundle

variable {π : P → M} (hπ : IsSmoothPrincipalBundle (G := G) IM IP I n π) (hn : 1 ≤ n)
include hπ hn

theorem mdiff_smul_right (p : P) : MDifferentiable I IP fun g : G => g • p := fun g =>
  (hπ.mdiff_smul hn (g, p)).comp g (mdifferentiableAt_id.prodMk mdifferentiableAt_const)

end IsSmoothPrincipalBundle

end PrincipalBundle
