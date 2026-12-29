import QOU.Transcendental.MathlibExt.PrincipalBundle.ConnectionSmooth.ContMDiffFibre
import QOU.Transcendental.MathlibExt.PrincipalBundle.ConnectionSmooth.ContMDiffTangentMul

/-!
# `ζ ↦ ζ · g⁻¹` is smooth on the tangent bundle

Archimedean step: T3 contMDiff_divRight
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

/-- `ζ ↦ ζ · g⁻¹` is `C^m` on `TG`. -/
theorem contMDiff_divRight :
    ContMDiff (M' := E) I.tangent 𝓘(ℝ, E) m
      fun ζ : TangentBundle I G => divRight I ζ.1 ζ.2 := by
  have hn1 : (1 : WithTop ℕ∞) ≤ n := mod_cast le_trans le_add_self hm
  have hmn : (m : WithTop ℕ∞) ≤ n := mod_cast le_trans le_self_add hm
  have p : ContMDiff I.tangent I m fun ζ : TangentBundle I G => ζ.1 := contMDiff_proj _
  have z : ContMDiff I.tangent I.tangent m
      fun ζ : TangentBundle I G => (⟨ζ.1⁻¹, 0⟩ : TangentBundle I G) :=
    (contMDiff_zeroSection ℝ (TangentSpace I : G → Type _)).comp
      (((contMDiff_inv I n).of_le hmn).comp p)
  have key : ∀ ζ : TangentBundle I G, tangentMap (I.prod I) I (fun p : G × G => p.1 * p.2)
      ((equivTangentBundleProd I G I G).symm (ζ, ⟨ζ.1⁻¹, 0⟩)) =
      ⟨ζ.1 * ζ.1⁻¹, mfderiv I I (fun h : G => h * ζ.1⁻¹) ζ.1 ζ.2⟩ := fun ζ => by
    refine congrArg (TotalSpace.mk (ζ.1 * ζ.1⁻¹)) ?_
    refine (mfderiv_prod_eq_add_apply (f := fun p : G × G => p.1 * p.2) (p := (ζ.1, ζ.1⁻¹))
      ((contMDiff_mul I n).mdifferentiableAt (lt_of_lt_of_le zero_lt_one hn1).ne')).trans ?_
    exact (congrArg (_ + ·) (map_zero _)).trans (add_zero _)
  have c := (contMDiff_tangentMul (I := I) (G := G) hm).comp (contMDiff_id.prodMk z)
  exact (contMDiff_fibre c (b := 1) fun ζ => mul_inv_cancel ζ.1).congr fun ζ =>
    (congrArg (fun w : TangentBundle I G => (w.2 : E)) (key ζ)).symm

end PrincipalBundle
