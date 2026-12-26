import QOU.Transcendental.MathlibExt.PrincipalBundle.Connection.Defs

/-!
# The action of the group is differentiable

Archimedean step: T3 IsSmoothPrincipalBundle.mdiff_smul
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

theorem mdiff_smul : MDifferentiable (I.prod IP) IP fun z : G × P => z.1 • z.2 :=
  hπ.contMDiff_smul.mdifferentiable (by norm_cast; rintro rfl; simp at hn)

end IsSmoothPrincipalBundle

end PrincipalBundle
