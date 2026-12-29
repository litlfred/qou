import QOU.Transcendental.MathlibExt.PrincipalBundle.ConnectionSmooth.AdEq
import QOU.Transcendental.MathlibExt.PrincipalBundle.ConnectionSmooth.ContMDiffDivRight
import QOU.Transcendental.MathlibExt.PrincipalBundle.ConnectionSmooth.ContMDiffMkFibre

/-!
# The adjoint action is smooth

Archimedean step: T3 contMDiff_Ad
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

/-- `(g, ξ) ↦ Ad_g ξ` is `C^m`. -/
theorem contMDiff_Ad :
    ContMDiff (M' := E) (I.prod 𝓘(ℝ, E)) 𝓘(ℝ, E) m fun z : G × E => Ad I z.1 z.2 := by
  have hn1 : (1 : WithTop ℕ∞) ≤ n := mod_cast le_trans le_add_self hm
  have z : ContMDiff (I.prod 𝓘(ℝ, E)) I.tangent m
      fun z : G × E => (⟨z.1, 0⟩ : TangentBundle I G) :=
    (contMDiff_zeroSection ℝ (TangentSpace I : G → Type _)).comp contMDiff_fst
  have w : ContMDiff (I.prod 𝓘(ℝ, E)) I.tangent m
      fun z : G × E => (⟨1, z.2⟩ : TangentBundle I G) :=
    (contMDiff_mk_fibre (1 : G)).comp contMDiff_snd
  have key : ∀ z : G × E, tangentMap (I.prod I) I (fun p : G × G => p.1 * p.2)
      ((equivTangentBundleProd I G I G).symm (⟨z.1, 0⟩, ⟨1, z.2⟩)) =
      ⟨z.1 * 1, mfderiv I I (fun h : G => z.1 * h) 1 z.2⟩ := fun z => by
    refine congrArg (TotalSpace.mk (z.1 * 1)) ?_
    refine (mfderiv_prod_eq_add_apply (f := fun p : G × G => p.1 * p.2) (p := (z.1, 1))
      ((contMDiff_mul I n).mdifferentiableAt (lt_of_lt_of_le zero_lt_one hn1).ne')).trans ?_
    exact (congrArg (· + _) (map_zero _)).trans (zero_add _)
  refine ((contMDiff_divRight hm).comp
    ((contMDiff_tangentMul (I := I) (G := G) hm).comp (z.prodMk w))).congr fun z => ?_
  refine (Ad_eq hm z.1 z.2).trans ?_
  exact (congrArg (fun w : TangentBundle I G => (divRight I w.1 w.2 : E)) (key z)).symm

end PrincipalBundle
