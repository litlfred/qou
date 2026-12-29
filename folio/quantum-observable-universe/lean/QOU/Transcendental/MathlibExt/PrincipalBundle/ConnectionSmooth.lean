import QOU.Transcendental.MathlibExt.PrincipalBundle.ConnectionSmooth.IsCkForm
import QOU.Transcendental.MathlibExt.PrincipalBundle.ConnectionSmooth.ContMDiffAd

/-!
# Regularity of a connection in a trivialisation

A `1`-form `A` with values in a normed space is of class `C^m` when `(x, v) ↦ A_x v` is, on the
tangent bundle (`IsCkForm`).

* `contMDiff_divRight`, `contMDiff_Ad`: `ζ ↦ ζ · g⁻¹` on `TG`, and `(g, ξ) ↦ Ad_g ξ`, are `C^m`;
* `isCkForm_iff_pull`: for a principal bundle of class `C^n`, `m + 1 ≤ n`, and a `C^n` section `s`,
  a connection form `ω` is `C^m` if and only if `s^* ω` is.

The steps are in `PrincipalBundle/ConnectionSmooth/`, one analytic statement to a file.

Archimedean step: T3 IsSmoothPrincipalBundle.isCkForm_iff_pull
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
  [MulAction G P]

/-- **Regularity in a trivialisation**: a connection form is `C^m` if and only if its pullback along
a `C^n` section is, `m + 1 ≤ n`. -/
theorem IsSmoothPrincipalBundle.isCkForm_iff_pull [LieGroup I n G] [IsManifold I 1 G]
    [IsManifold IM 1 M] [IsManifold IP 1 P] {q : P → M}
    (hπ : IsSmoothPrincipalBundle (G := G) IM IP I n q) (hm : m + 1 ≤ n) {s : M → P}
    (hs : ContMDiff IM IP n s) (hs' : ∀ x, q (s x) = x)
    {ω : ∀ p : P, TangentSpace IP p →L[ℝ] GroupLieAlgebra I G} (hω : IsConnectionForm IP I ω) :
    IsCkForm IP m (E := E) ω ↔ IsCkForm IM m (E := E) (pull IM ω s) := by
  have hn : 1 ≤ n := le_trans le_add_self hm
  have hn1 : (1 : WithTop ℕ∞) ≤ n := mod_cast hn
  constructor
  · intro h
    exact ContMDiff.comp h (hs.contMDiff_tangentMap (m := m) (mod_cast hm))
  · intro h
    obtain ⟨Φ, hΦ, -⟩ := hπ.exists_diffeomorph hs hs'
    have hΦf : ⇑Φ = fun z : M × G => z.2 • s z.1 := funext fun z => hΦ z.1 z.2
    have tψ := Φ.symm.contMDiff.contMDiff_tangentMap (m := m) (mod_cast hm)
    have t1 := ((contMDiff_fst (I := IM) (J := I) (M := M) (N := G) (n := n)).contMDiff_tangentMap
      (m := m) (mod_cast hm)).comp tψ
    have t2 := ((contMDiff_snd (I := IM) (J := I) (M := M) (N := G) (n := n)).contMDiff_tangentMap
      (m := m) (mod_cast hm)).comp tψ
    have pr : ContMDiff I.tangent I m fun ζ : TangentBundle I G => ζ.1 :=
      Bundle.contMDiff_proj _
    refine ContMDiff.congr (((contMDiff_Ad (I := I) hm).comp
      ((pr.comp t2).prodMk (ContMDiff.comp h t1))).add ((contMDiff_divRight hm).comp t2)) ?_
    intro W
    have dΦ : MDifferentiable (IM.prod I) IP Φ := Φ.contMDiff.mdifferentiable (zero_lt_one.trans_le hn1).ne'
    have dψ : MDifferentiable IP (IM.prod I) Φ.symm := Φ.symm.contMDiff.mdifferentiable (zero_lt_one.trans_le hn1).ne'
    have e : tangentMap (IM.prod I) IP (fun z : M × G => z.2 • s z.1)
        (tangentMap IP (IM.prod I) Φ.symm W) = W := by
      have h1 := tangentMap_comp_at W (dΦ _) (dψ W.1)
      have h2 : ⇑Φ ∘ ⇑Φ.symm = id := funext Φ.apply_symm_apply
      rw [h2, tangentMap_id] at h1
      rw [← hΦf]; exact h1.symm
    have h3 := hπ.form_apply hn hω (hs.mdifferentiable (zero_lt_one.trans_le hn1).ne') (Φ.symm W.1).1 (Φ.symm W.1).2
      (mfderiv IP (IM.prod I) Φ.symm W.1 W.2).1 (mfderiv IP (IM.prod I) Φ.symm W.1 W.2).2
    refine ((congrArg (fun Z : TangentBundle IP P => (ω Z.1 Z.2 : E)) e).symm.trans h3).trans ?_
    have f1 := tangentMap_prodFst (I := IM) (I' := I) (p := tangentMap IP (IM.prod I) Φ.symm W)
    have f2 := tangentMap_prodSnd (I := IM) (I' := I) (p := tangentMap IP (IM.prod I) Φ.symm W)
    change _ = (Ad I (tangentMap _ I Prod.snd (tangentMap IP (IM.prod I) Φ.symm W)).1
      (pull IM ω s (tangentMap _ IM Prod.fst (tangentMap IP (IM.prod I) Φ.symm W)).1
        (tangentMap _ IM Prod.fst (tangentMap IP (IM.prod I) Φ.symm W)).2) +
      divRight I (tangentMap _ I Prod.snd (tangentMap IP (IM.prod I) Φ.symm W)).1
        (tangentMap _ I Prod.snd (tangentMap IP (IM.prod I) Φ.symm W)).2 : E)
    rw [f1, f2]
    rfl

end PrincipalBundle
