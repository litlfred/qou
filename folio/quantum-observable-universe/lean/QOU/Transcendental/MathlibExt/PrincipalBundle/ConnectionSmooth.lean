import QOU.Transcendental.MathlibExt.PrincipalBundle.Connection

/-!
# Regularity of a connection in a trivialisation

A `1`-form `A` with values in a normed space is of class `C^m` when `(x, v) ↦ A_x v` is, on the
tangent bundle (`IsCkForm`).

* `contMDiff_divRight`, `contMDiff_Ad`: `ζ ↦ ζ · g⁻¹` on `TG`, and `(g, ξ) ↦ Ad_g ξ`, are `C^m`;
* `isCkForm_iff_pull`: for a principal bundle of class `C^n`, `m + 1 ≤ n`, and a `C^n` section `s`,
  a connection form `ω` is `C^m` if and only if `s^* ω` is.

Archimedean step: T3 isCkForm_iff_pull
-/

set_option autoImplicit false

namespace PrincipalBundle

open Set Topology Manifold Bundle

section Form

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
  [TopologicalSpace HM] (IM : ModelWithCorners ℝ EM HM) [TopologicalSpace M] [ChartedSpace HM M]
  [IsManifold IM 1 M] {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The `1`-form `A` is of class `C^m`. -/
def IsCkForm (m : ℕ∞) (A : ∀ x : M, TangentSpace IM x →L[ℝ] E) : Prop :=
  ContMDiff IM.tangent 𝓘(ℝ, E) m fun v : TangentBundle IM M => A v.1 v.2

end Form

variable {EM HM M : Type*} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
  [TopologicalSpace HM] {IM : ModelWithCorners ℝ EM HM} [TopologicalSpace M] [ChartedSpace HM M]
  {EP HP P : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
  [TopologicalSpace HP] {IP : ModelWithCorners ℝ EP HP} [TopologicalSpace P] [ChartedSpace HP P]
  {E H G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [TopologicalSpace G] [ChartedSpace H G]
  {n m : ℕ∞}

section Fibre

variable [IsManifold I 1 G]

theorem trivializationAt_same (z w : TangentBundle I G) (h : w.1 = z.1) :
    (trivializationAt E (TangentSpace I : G → Type _) z.1 w).2 = (w.2 : E) := by
  obtain ⟨b, z⟩ := z
  obtain ⟨c, w⟩ := w
  obtain rfl : c = b := h
  exact (tangentBundleCore I G).coordChange_self (achart H c) c (mem_chart_source H c) w

/-- The fibre component of a `C^m` map into one fibre of `TG`. -/
theorem contMDiff_fibre {f : M → TangentBundle I G} (hf : ContMDiff IM I.tangent m f) {b : G}
    (hb : ∀ x, (f x).1 = b) : ContMDiff IM 𝓘(ℝ, E) m fun x => ((f x).2 : E) := fun x => by
  refine (contMDiffAt_totalSpace.1 (hf x)).2.congr_of_eventuallyEq (.of_forall fun y => ?_)
  exact (trivializationAt_same (f x) (f y) ((hb y).trans (hb x).symm)).symm

/-- The inclusion of a fibre in `TG` is `C^m`. -/
theorem contMDiff_mk_fibre (b : G) :
    ContMDiff 𝓘(ℝ, E) I.tangent m fun ξ : E => (⟨b, ξ⟩ : TangentBundle I G) := fun ξ => by
  refine contMDiffAt_totalSpace.2 ⟨contMDiffAt_const, ?_⟩
  exact contMDiffAt_id.congr_of_eventuallyEq
    (.of_forall fun η => trivializationAt_same (⟨b, ξ⟩ : TangentBundle I G) ⟨b, η⟩ rfl)

end Fibre

variable [Group G] [MulAction G P]

section Group

variable [LieGroup I n G] [IsManifold I 1 G] (hm : m + 1 ≤ n)
include hm

theorem one_le_of_add_one_le : 1 ≤ n := le_trans le_add_self hm

/-- The derivative of the multiplication, on pairs of tangent vectors. -/
theorem contMDiff_tangentMul : ContMDiff (I.tangent.prod I.tangent) I.tangent m
    fun z : TangentBundle I G × TangentBundle I G =>
      tangentMap (I.prod I) I (fun p : G × G => p.1 * p.2)
        ((equivTangentBundleProd I G I G).symm z) :=
  ((contMDiff_mul I n).contMDiff_tangentMap (m := m) (mod_cast hm)).comp
    contMDiff_equivTangentBundleProd_symm

/-- `ζ ↦ ζ · g⁻¹` is `C^m` on `TG`. -/
theorem contMDiff_divRight :
    ContMDiff (M' := E) I.tangent 𝓘(ℝ, E) m
      fun ζ : TangentBundle I G => divRight I ζ.1 ζ.2 := by
  have hn1 : (1 : WithTop ℕ∞) ≤ n := mod_cast one_le_of_add_one_le hm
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
      ((contMDiff_mul I n).mdifferentiableAt (zero_lt_one.trans_le hn1).ne')).trans ?_
    exact (congrArg (_ + ·) (map_zero _)).trans (add_zero _)
  have c := (contMDiff_tangentMul (I := I) (G := G) hm).comp (contMDiff_id.prodMk z)
  exact (contMDiff_fibre c (b := 1) fun ζ => mul_inv_cancel ζ.1).congr fun ζ =>
    (congrArg (fun w : TangentBundle I G => (w.2 : E)) (key ζ)).symm

omit [IsManifold I 1 G] in
/-- `Ad_g ξ = (g · ξ) · g⁻¹`. -/
theorem Ad_eq (g : G) (ξ : GroupLieAlgebra I G) :
    (Ad I g ξ : E) = divRight I (g * 1) (mfderiv I I (fun h : G => g * h) 1 ξ) := by
  have hn : 1 ≤ n := one_le_of_add_one_le hm
  have e : (fun h : G => g * h * g⁻¹) = (fun h => h * (g * 1)⁻¹) ∘ fun h => g * h :=
    funext fun h => by simp
  rw [Ad, e]
  exact mfderiv_comp_apply (g := fun h : G => h * (g * 1)⁻¹) (1 : G) (IsSmoothPrincipalBundle.mdiff_mul_right hn _ _)
    (IsSmoothPrincipalBundle.mdiff_mul_left hn g 1) ξ

/-- `(g, ξ) ↦ Ad_g ξ` is `C^m`. -/
theorem contMDiff_Ad :
    ContMDiff (M' := E) (I.prod 𝓘(ℝ, E)) 𝓘(ℝ, E) m fun z : G × E => Ad I z.1 z.2 := by
  have hn1 : (1 : WithTop ℕ∞) ≤ n := mod_cast one_le_of_add_one_le hm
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
      ((contMDiff_mul I n).mdifferentiableAt (zero_lt_one.trans_le hn1).ne')).trans ?_
    exact (congrArg (· + _) (map_zero _)).trans (zero_add _)
  refine ((contMDiff_divRight hm).comp
    ((contMDiff_tangentMul (I := I) (G := G) hm).comp (z.prodMk w))).congr fun z => ?_
  refine (Ad_eq hm z.1 z.2).trans ?_
  exact (congrArg (fun w : TangentBundle I G => (divRight I w.1 w.2 : E)) (key z)).symm

end Group

/-- **Regularity in a trivialisation**: a connection form is `C^m` if and only if its pullback along
a `C^n` section is, `m + 1 ≤ n`. -/
theorem IsSmoothPrincipalBundle.isCkForm_iff_pull [LieGroup I n G] [IsManifold I 1 G]
    [IsManifold IM 1 M] [IsManifold IP 1 P] {q : P → M}
    (hπ : IsSmoothPrincipalBundle (G := G) IM IP I n q) (hm : m + 1 ≤ n) {s : M → P}
    (hs : ContMDiff IM IP n s) (hs' : ∀ x, q (s x) = x)
    {ω : ∀ p : P, TangentSpace IP p →L[ℝ] GroupLieAlgebra I G} (hω : IsConnectionForm IP I ω) :
    IsCkForm IP m (E := E) ω ↔ IsCkForm IM m (E := E) (pull IM ω s) := by
  have hn : 1 ≤ n := one_le_of_add_one_le hm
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
