import QOU.Transcendental.MathlibExt.PrincipalBundle.Connection

/-!
# The derivative of the multiplication of a Lie group is smooth

Archimedean step: T3 contMDiff_tangentMul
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
  [LieGroup I n G] [IsManifold I 1 G] (hm : m + 1 ≤ n)
include hm

/-- The derivative of the multiplication, on pairs of tangent vectors. -/
theorem contMDiff_tangentMul : ContMDiff (I.tangent.prod I.tangent) I.tangent m
    fun z : TangentBundle I G × TangentBundle I G =>
      tangentMap (I.prod I) I (fun p : G × G => p.1 * p.2)
        ((equivTangentBundleProd I G I G).symm z) :=
  ((contMDiff_mul I n).contMDiff_tangentMap (m := m) (mod_cast hm)).comp
    contMDiff_equivTangentBundleProd_symm

end PrincipalBundle
