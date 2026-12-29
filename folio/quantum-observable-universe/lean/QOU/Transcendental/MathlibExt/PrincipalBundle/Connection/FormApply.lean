import QOU.Transcendental.MathlibExt.PrincipalBundle.Connection.MDiffSmulLeft
import QOU.Transcendental.MathlibExt.PrincipalBundle.Connection.MDiffSmulRight
import QOU.Transcendental.MathlibExt.PrincipalBundle.Connection.MDiffMulRight

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A connection form on the derivative of the trivialisation

Archimedean step: T3 IsSmoothPrincipalBundle.form_apply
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

/-- The value of a connection form on the derivative of `(x, g) ↦ g • s x`. -/
theorem form_apply [LieGroup I n G] {ω : ∀ p : P, TangentSpace IP p →L[ℝ] GroupLieAlgebra I G}
    (hω : IsConnectionForm IP I ω) {s : M → P} (hs : MDifferentiable IM IP s) (x : M) (g : G)
    (v : TangentSpace IM x) (ζ : TangentSpace I g) :
    ω (g • s x) (mfderiv (IM.prod I) IP (fun z : M × G => z.2 • s z.1) (x, g) (v, ζ)) =
      Ad I g (pull IM ω s x v) + divRight I g ζ := by
  have d : MDifferentiableAt (IM.prod I) IP (fun z : M × G => z.2 • s z.1) (x, g) :=
    MDifferentiableAt.comp (x, g) (hπ.mdiff_smul hn (g, s x))
      (mdifferentiableAt_snd.prodMk ((hs x).comp (x, g) mdifferentiableAt_fst))
  have e1 : mfderiv IM IP (fun y => g • s y) x v =
      mfderiv IP IP (fun q : P => g • q) (s x) (mfderiv IM IP s x v) :=
    mfderiv_comp_apply (g := fun q : P => g • q) x (hπ.mdiff_smul_left hn g _) (hs x) v
  have e2 : mfderiv I IP (fun h : G => h • s x) g ζ =
      mfderiv I IP (fun h : G => h • (g • s x)) 1 (divRight I g ζ) := by
    have h1 : (fun h : G => h • s x) = (fun h : G => h • (g • s x)) ∘ fun h => h * g⁻¹ :=
      funext fun h => by simp [smul_smul]
    rw [h1]
    exact mfderiv_comp_apply_of_eq (g := fun h : G => h • (g • s x)) g
      (hπ.mdiff_smul_right hn _ 1) (mdiff_mul_right hn _ g) (mul_inv_cancel g) ζ
  rw [mfderiv_prod_eq_add_apply d]
  refine (map_add (ω (g • s x)) _ _).trans (congrArg₂ (· + ·) ?_ ?_)
  · exact (congrArg (ω (g • s x)) e1).trans (hω.equivariant g (s x) _)
  · exact (congrArg (ω (g • s x)) e2).trans (hω.vertical _ _)

end IsSmoothPrincipalBundle

end PrincipalBundle
