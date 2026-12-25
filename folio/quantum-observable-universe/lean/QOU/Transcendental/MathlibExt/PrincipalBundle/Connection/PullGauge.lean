import QOU.Transcendental.MathlibExt.PrincipalBundle.Connection.FormApply

/-!
# The change of trivialisation of a connection form

Archimedean step: T3 IsSmoothPrincipalBundle.pull_gauge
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

/-- **Change of trivialisation**: `(g • s)^* ω = Ad_g (s^* ω) + dg · g⁻¹`. -/
theorem pull_gauge [LieGroup I n G] {ω : ∀ p : P, TangentSpace IP p →L[ℝ] GroupLieAlgebra I G}
    (hω : IsConnectionForm IP I ω) {s : M → P} (hs : MDifferentiable IM IP s) {g : M → G}
    (hg : MDifferentiable IM I g) (x : M) (v : TangentSpace IM x) :
    pull IM ω (fun y => g y • s y) x v =
      Ad I (g x) (pull IM ω s x v) + divRight I (g x) (mfderiv IM I g x v) := by
  have d : MDifferentiableAt (IM.prod I) IP (fun z : M × G => z.2 • s z.1) (x, g x) :=
    MDifferentiableAt.comp (x, g x) (hπ.mdiff_smul hn (g x, s x))
      (mdifferentiableAt_snd.prodMk ((hs x).comp (x, g x) mdifferentiableAt_fst))
  rw [← hπ.form_apply hn hω hs]
  refine congrArg (ω (g x • s x)) ?_
  refine (mfderiv_comp_apply (g := fun z : M × G => z.2 • s z.1) (f := fun y => (y, g y)) x d
    (mdifferentiableAt_id.prodMk (hg x)) v).trans ?_
  refine congrArg (mfderiv (IM.prod I) IP (fun z : M × G => z.2 • s z.1) (x, g x)) ?_
  change mfderiv IM (IM.prod I) (fun y => (id y, g y)) x v = _
  rw [mdifferentiableAt_id.mfderiv_prod (hg x), mfderiv_id]
  rfl

end IsSmoothPrincipalBundle

end PrincipalBundle
