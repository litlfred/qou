import QOU.Transcendental.MathlibExt.PrincipalBundle.Connection.Defs

/-!
# Left multiplication is differentiable

Archimedean step: T3 IsSmoothPrincipalBundle.mdiff_mul_left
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

variable (hn : 1 ≤ n)
include hn

theorem mdiff_mul_left [LieGroup I n G] (a : G) : MDifferentiable I I fun h : G => a * h :=
  (contMDiff_mul_left (I := I) (n := n) (a := a)).mdifferentiable (by norm_cast; rintro rfl; simp at hn)

end IsSmoothPrincipalBundle

end PrincipalBundle
