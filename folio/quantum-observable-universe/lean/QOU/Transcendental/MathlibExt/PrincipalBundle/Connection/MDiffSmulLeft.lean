import QOU.Transcendental.MathlibExt.PrincipalBundle.Connection.MDiffSmul

/-!
# Each group element acts differentiably

Archimedean step: T3 IsSmoothPrincipalBundle.mdiff_smul_left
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

theorem mdiff_smul_left (g : G) : MDifferentiable IP IP fun q : P => g • q := fun q =>
  (hπ.mdiff_smul hn (g, q)).comp q (mdifferentiableAt_const.prodMk mdifferentiableAt_id)

end IsSmoothPrincipalBundle

end PrincipalBundle
