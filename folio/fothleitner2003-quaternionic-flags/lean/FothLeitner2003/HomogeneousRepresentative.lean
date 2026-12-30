import FothLeitner2003.InvariantFields

/-!
# The descended field on a homogeneous space as a smooth multivector field

Let a Lie group `G` act smoothly and transitively on `P` from the right, `o ∈ P`, and let
`Λ ∈ ⋀ 𝔤` be invariant under the stabiliser of `o`. The descent `ℵ` of `κ = Λ^ℓ - Λ^r` is given
pointwise in `HomogeneousAction`. Here it is written as an element of `⋀_{C^∞(P)}` of the vector
fields of `P` (`alephVF`), so that its Schouten bracket is defined: with a basis `b_i` of `⋀ 𝔤`,

`ℵ = γ(Λ) - Σ_i f_i γ(b_i)`, `f_i (o·h) = b^i (Ad_{h⁻¹} Λ)`,

where `γ(X)(p)` is the derivative at `1` of `h ↦ p·h` (`actionField`). The manifold structure of `P` enters
through the condition that a function on `P` is smooth when its pull-back to `G` is, which holds for
the quotient of a Lie group by a closed subgroup.
-/

set_option autoImplicit false

namespace FothLeitner2003.QuatrissonAction

open _root_.VectorField Set ExteriorAlgebra VectorFields Multivector
open scoped Manifold Topology ContDiff Bundle

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {HG : Type*} [TopologicalSpace HG]
  {J : ModelWithCorners ℝ E HG} {G : Type*} [TopologicalSpace G] [ChartedSpace HG G] [Group G]
  [LieGroup J ∞ G]
  {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {HP : Type*} [TopologicalSpace HP]
  {I : ModelWithCorners ℝ V HP} {P : Type*} [TopologicalSpace P] [ChartedSpace HP P]
  [IsManifold I ∞ P]

/-! ### The adjoint action -/

/-- `Ad_{h⁻¹}`, the derivative at `1` of `x ↦ h⁻¹ x h`. -/
noncomputable def adInv (J : ModelWithCorners ℝ E HG) (h : G) : E →L[ℝ] E :=
  (dL J h⁻¹ h).comp (dR J h 1)

lemma dL_adInv (h : G) (v : E) : dL J h 1 (adInv J h v) = dR J h 1 v := by
  have h1 := dL_comp J h h⁻¹ h
  rw [inv_mul_cancel, mul_inv_cancel] at h1
  exact (congrArg (fun T : E →L[ℝ] E => T (dR J h 1 v)) h1).trans (dL_one h _)

lemma adInv_eq (h : G) (v : E) :
    adInv J h v = mfderiv J J (fun x : G => h⁻¹ * (x * h)) 1 v := by
  have h1 := mfderiv_comp (I := J) (I' := J) (I'' := J) (1 : G) (g := (h⁻¹ * ·)) (f := (· * h))
    (mdiff_mul_left h⁻¹ (1 * h)) (mdiff_mul_right h 1)
  have h2 : adInv J h v = (dL J h⁻¹ (1 * h)).comp (dR J h 1) v := by rw [one_mul]; rfl
  exact h2.trans (congrArg (fun T : E →L[ℝ] E => T v) h1).symm

/-- A smooth curve of tangent vectors at one point is smooth as a map to the model space. -/
lemma contMDiff_of_const_base {N : Type*} {HN : Type*} [TopologicalSpace HN] {EN : Type*}
    [NormedAddCommGroup EN] [NormedSpace ℝ EN] {JN : ModelWithCorners ℝ EN HN} [TopologicalSpace N]
    [ChartedSpace HN N] {F : N → TangentBundle J G} (hF : ContMDiff JN J.tangent ∞ F) (g : G)
    (hg : ∀ n, (F n).proj = g) : ContMDiff JN 𝓘(ℝ, E) ∞ (fun n => ((F n).2 : E)) := by
  intro n
  have h := (Bundle.contMDiffAt_totalSpace.1 (hF n)).2
  refine h.congr_of_eventuallyEq (Filter.Eventually.of_forall fun m => ?_)
  have hb : (F m).proj = (F n).proj := (hg m).trans (hg n).symm
  dsimp only
  rw [TangentBundle.trivializationAt_apply, ← hb]
  exact (tangentCoordChange_self (I := J) (x := (F m).proj) (v := (F m).2)
    (mem_extChartAt_source _)).symm

lemma contMDiff_adInv (v : GroupLieAlgebra J G) :
    ContMDiff J 𝓘(ℝ, E) ∞ (fun h : G => adInv J h v) := by
  have hm : ContMDiff (J.prod J) J ∞ (fun p : G × G => p.1⁻¹ * (p.2 * p.1)) :=
    contMDiff_fst.inv.mul (contMDiff_snd.mul contMDiff_fst)
  have sfg : ContMDiff J J.tangent ∞ (fun g : G => Bundle.TotalSpace.mk' E g (0 : TangentSpace J g)) :=
    Bundle.contMDiff_zeroSection ℝ _
  have sfv : ContMDiff J J.tangent ∞
      (fun _ : G => Bundle.TotalSpace.mk' E (1 : G) v) := contMDiff_const
  have S₂ : ContMDiff (J.tangent.prod J.tangent) (J.prod J).tangent ∞
      (equivTangentBundleProd J G J G).symm := contMDiff_equivTangentBundleProd_symm
  have S₃ : ContMDiff (J.prod J).tangent J.tangent ∞
      (tangentMap (J.prod J) J (fun p : G × G => p.1⁻¹ * (p.2 * p.1))) :=
    hm.contMDiff_tangentMap (by simp)
  have hd : ∀ p : G × G, MDifferentiableAt (J.prod J) J (fun p : G × G => p.1⁻¹ * (p.2 * p.1)) p :=
    fun p => hm.mdifferentiableAt (by simp)
  have h := contMDiff_of_const_base ((S₃.comp S₂).comp (sfg.prodMk sfv)) 1 (fun n => by
    change n⁻¹ * (1 * n) = 1
    rw [one_mul, inv_mul_cancel])
  refine h.congr fun g => ?_
  simp only [Function.comp_apply, tangentMap]
  refine (adInv_eq (E := E) (J := J) g v).trans ?_
  refine Eq.trans ?_ (mfderiv_prod_eq_add_apply (hd (g, 1))).symm
  simp
  rfl

/-- The coordinates of `Ad_{h⁻¹} Λ` are smooth in `h`. -/
lemma contMDiff_map_adInv [FiniteDimensional ℝ E] (Λ : ExteriorAlgebra ℝ E) :
    ∀ c : Module.Dual ℝ (ExteriorAlgebra ℝ E),
      ContMDiff J 𝓘(ℝ, ℝ) ∞ (fun h : G => c (map (adInv J h).toLinearMap Λ)) := by
  induction Λ using left_induction with
  | alg a =>
    intro c
    simp only [AlgHom.commutes]
    exact contMDiff_const
  | add x y hx hy =>
    intro c
    simp only [map_add]
    exact (hx c).add (hy c)
  | mul u x hx =>
    intro c
    let e := Module.finBasis ℝ E
    have h1 : ∀ h : G, c (map (adInv J h).toLinearMap (ι ℝ u * x)) =
        ∑ j, e.coord j (adInv J h u) *
          (c ∘ₗ LinearMap.mulLeft ℝ (ι ℝ (e j))) (map (adInv J h).toLinearMap x) := fun h => by
      have h2 : ι ℝ (adInv J h u) = ∑ j, e.coord j (adInv J h u) • ι ℝ (e j) := by
        conv_lhs => rw [← e.sum_repr (adInv J h u), map_sum]
        exact Finset.sum_congr rfl fun j _ => map_smul _ _ _
      rw [map_mul, map_apply_ι]
      refine (congrArg (fun z => c (z * _)) h2).trans ?_
      rw [Finset.sum_mul, map_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [smul_mul_assoc, map_smul]; rfl
    simp only [h1]
    refine contMDiff_finset_sum fun j _ => ContMDiff.mul ?_ (hx _)
    exact ((LinearMap.toContinuousLinearMap (e.coord j)).contMDiff).comp (contMDiff_adInv u)

/-! ### The fields of the action -/

omit [IsManifold I ∞ P] in
lemma tangentBundle_ext {z w : TangentBundle I P} (h1 : z.proj = w.proj) (h2 : (z.2 : V) = w.2) :
    z = w := by
  obtain ⟨p, v⟩ := z
  obtain ⟨q, w⟩ := w
  obtain rfl : p = q := h1
  obtain rfl : v = w := h2
  rfl

variable {act : P → G → P}

lemma contMDiff_gamma (hone : ∀ p, act p 1 = p)
    (hs : ContMDiff (I.prod J) I ∞ fun x : P × G => act x.1 x.2) (v : GroupLieAlgebra J G) :
    ContMDiff I I.tangent ∞ (fun p : P => (⟨p, gamma J I act p v⟩ : TangentBundle I P)) := by
  have sfg : ContMDiff I I.tangent ∞ (fun p : P => Bundle.TotalSpace.mk' V p (0 : TangentSpace I p)) :=
    Bundle.contMDiff_zeroSection ℝ _
  have sfv : ContMDiff I J.tangent ∞ (fun _ : P => Bundle.TotalSpace.mk' E (1 : G) v) :=
    contMDiff_const
  have S₂ : ContMDiff (I.tangent.prod J.tangent) (I.prod J).tangent ∞
      (equivTangentBundleProd I P J G).symm := contMDiff_equivTangentBundleProd_symm
  have S₃ : ContMDiff (I.prod J).tangent I.tangent ∞
      (tangentMap (I.prod J) I (fun x : P × G => act x.1 x.2)) := hs.contMDiff_tangentMap (by simp)
  have hd : ∀ x : P × G, MDifferentiableAt (I.prod J) I (fun x : P × G => act x.1 x.2) x :=
    fun x => hs.mdifferentiableAt (by simp)
  refine ((S₃.comp S₂).comp (sfg.prodMk sfv)).congr fun p => tangentBundle_ext (hone p).symm ?_
  simp only [Function.comp_apply, tangentMap]
  refine Eq.trans ?_ (mfderiv_prod_eq_add_apply (hd (p, 1))).symm
  simp
  rfl

/-- The vector field `γ(X)` on `P`: the derivative at `1` of `h ↦ p·h`. -/
noncomputable def actionField (hone : ∀ p, act p 1 = p)
    (hs : ContMDiff (I.prod J) I ∞ fun x : P × G => act x.1 x.2) :
    GroupLieAlgebra J G →ₗ[ℝ] VF I P where
  toFun v := ⟨fun p => gamma J I act p v, contMDiff_gamma hone hs v⟩
  map_add' v w := ContMDiffSection.ext fun p => (gamma J I act p).map_add v w
  map_smul' c v := ContMDiffSection.ext fun p => (gamma J I act p).map_smul c v

omit [LieGroup J ∞ G] [IsManifold I ∞ P] in
/-- A smooth action is differentiable. -/
lemma smoothAction_of (hone : ∀ p, act p 1 = p) (hmul : ∀ p g h, act p (g * h) = act (act p g) h)
    (hs : ContMDiff (I.prod J) I ∞ fun x : P × G => act x.1 x.2) :
    SmoothAction J I Side.right act :=
  ⟨hone, hmul, hs.mdifferentiable (by simp)⟩

variable {o : P}

omit [IsManifold I ∞ P] in
/-- `Ad_{h⁻¹} Λ` depends only on `o·h`, when `Λ` is invariant under the stabiliser of `o`. -/
lemma map_adInv_eq (ha : SmoothAction J I Side.right act)
    {Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)}
    (hΛ : ∀ σ : G, act o σ = o → kappaField J Λ σ = 0) {h h' : G} (hh : act o h = act o h') :
    map (adInv J h).toLinearMap (Λ : ExteriorAlgebra ℝ E) =
      map (adInv J h').toLinearMap (Λ : ExteriorAlgebra ℝ E) := by
  have hσ : act o (h' * h⁻¹) = o :=
    (ha.mul o h' h⁻¹).trans ((congrArg (act · h⁻¹) hh.symm).trans (ha.act_inv o h))
  obtain ⟨σ, rfl⟩ : ∃ σ, h' = σ * h := ⟨h' * h⁻¹, by group⟩
  rw [mul_inv_cancel_right] at hσ
  have h0 : map (dL J σ 1).toLinearMap (Λ : ExteriorAlgebra ℝ E) = map (dR J σ 1).toLinearMap Λ :=
    sub_eq_zero.1 (hΛ σ hσ)
  have e1 : (adInv J (σ * h)) = ((dL J (σ * h)⁻¹ (σ * h)).comp (dR J h σ)).comp (dR J σ 1) := by
    have := dR_comp J σ h 1
    rw [one_mul] at this
    rw [adInv, ← this]; rfl
  have e2 : adInv J h = ((dL J (σ * h)⁻¹ (σ * h)).comp (dR J h σ)).comp (dL J σ 1) := by
    have a1 := dL_dR_comm J σ h 1
    have a2 := dL_comp J (σ * h)⁻¹ σ h
    have a3 : (σ * h)⁻¹ * σ = h⁻¹ := by group
    rw [one_mul, mul_one] at a1
    rw [a3] at a2
    rw [adInv, ← a2, ContinuousLinearMap.comp_assoc, ContinuousLinearMap.comp_assoc, a1]
  have key : ∀ x : ExteriorAlgebra ℝ E, map (dL J σ 1).toLinearMap x = map (dR J σ 1).toLinearMap x →
      map (adInv J h).toLinearMap x = map (adInv J (σ * h)).toLinearMap x := fun x hx => by
    rw [e1, e2, ← map_comp_apply, hx, map_comp_apply]
  exact key Λ h0

/-- The extension of a linear map to the exterior algebra preserves the degree. -/
lemma map_mem_pow {V₁ V₂ : Type*} [AddCommGroup V₁] [Module ℝ V₁] [AddCommGroup V₂] [Module ℝ V₂]
    (T : V₁ →ₗ[ℝ] V₂) {n : ℕ} {x : ExteriorAlgebra ℝ V₁} (hx : x ∈ ⋀[ℝ]^n V₁) :
    map T x ∈ ⋀[ℝ]^n V₂ := by
  refine hom_ind (C := fun n x => map T x ∈ ⋀[ℝ]^n V₂) (fun a => ?_) (fun n x y hx hy => ?_)
    (fun n u w _ ih => ?_) hx
  · rw [AlgHom.commutes]; exact alg_mem a
  · rw [map_add]; exact Submodule.add_mem _ hx hy
  · rw [map_mul, map_apply_ι]; exact ι_mul_mem _ ih

section Aleph

variable [CompleteSpace V] [CompleteSpace E]

omit [CompleteSpace V] in
lemma evalAt_sum (p : P) {m : ℕ} (f : Fin m → Fn I P) (w : Fin m → ExteriorAlgebra (Fn I P) (VF I P)) :
    evalAt p (∑ i, f i • w i) = ∑ i, f i p • evalAt p (w i) := by
  refine (map_sum (evalAt (I := I) p).toAddMonoidHom (fun i => f i • w i) _).trans (Finset.sum_congr rfl fun i _ => ?_)
  refine (congrArg (evalAt (I := I) p) (Algebra.smul_def (f i) (w i))).trans ?_
  refine (RingHom.map_mul (evalAt (I := I) p) (algebraMap _ _ (f i)) (w i)).trans ?_
  rw [evalAt_algebraMap, Algebra.smul_def]

/-- **The field `ℵ` is a smooth multivector field**: if the descent `ℵ` of `κ` is
`ℵ(o·h) = p_* κ(h)`, there is an element of `⋀_{C^∞(P)}` of the vector fields of `P`, of the same degree as
`Λ`, whose value at every point is `ℵ`. -/
theorem exists_alephVF [FiniteDimensional ℝ E] (hone : ∀ p, act p 1 = p)
    (hmul : ∀ p g h, act p (g * h) = act (act p g) h)
    (hs : ContMDiff (I.prod J) I ∞ fun x : P × G => act x.1 x.2)
    (htr : ∀ p, ∃ h, act o h = p)
    (hq : ∀ f : P → ℝ, ContMDiff J 𝓘(ℝ, ℝ) ∞ (fun h => f (act o h)) → ContMDiff I 𝓘(ℝ, ℝ) ∞ f)
    {n : ℕ} {Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)} (hn : Λ ∈ ⋀[ℝ]^n (GroupLieAlgebra J G))
    (hΛ : ∀ σ : G, act o σ = o → kappaField J Λ σ = 0)
    {ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p)}
    (hℵ : ∀ h, (ℵ (act o h) : ExteriorAlgebra ℝ V) =
      map (dOrb (smoothAction_of hone hmul hs) o h).toLinearMap
        (kappaField J Λ h : ExteriorAlgebra ℝ E)) :
    ∃ Z ∈ ⋀[Fn I P]^n (VF I P), ∀ p, evalAt p Z = ℵ p := by
  have ha := smoothAction_of hone hmul hs
  -- a basis of `⋀ⁿ 𝔤` and functionals on `⋀ 𝔤` extending its coordinates
  let b := Module.finBasis ℝ (⋀[ℝ]^n E)
  have hc : ∀ i, ∃ c : Module.Dual ℝ (ExteriorAlgebra ℝ E), c ∘ₗ (⋀[ℝ]^n E).subtype = b.coord i :=
    fun i => LinearMap.exists_extend (b.coord i)
  choose c hc using hc
  choose s hsec using htr
  let f₀ := fun i (p : P) => c i (map (adInv J (s p)).toLinearMap (Λ : ExteriorAlgebra ℝ E))
  have hf₀ : ∀ i h, f₀ i (act o h) = c i (map (adInv J h).toLinearMap (Λ : ExteriorAlgebra ℝ E)) :=
    fun i h => congrArg (c i) (map_adInv_eq ha hΛ (hsec _))
  let f : ∀ _ : Fin (Module.finrank ℝ (⋀[ℝ]^n E)), Fn I P := fun i => ⟨f₀ i, hq _ (by
    simp only [hf₀]
    exact contMDiff_map_adInv (E := E) (J := J) (G := G) Λ (c i))⟩
  let γ := actionField (I := I) hone hs
  refine ⟨ext γ Λ - ∑ i, f i • ext γ (b i : ExteriorAlgebra ℝ E), ?_, fun p => ?_⟩
  · refine Submodule.sub_mem _ (ext_mem γ hn) (Submodule.sum_mem _ fun i _ => ?_)
    exact Submodule.smul_mem _ _ (ext_mem γ (b i).2)
  · obtain ⟨h, rfl⟩ : ∃ h, act o h = p := ⟨s p, hsec p⟩
    let T : E →L[ℝ] V := dOrb ha (act o h) 1
    have hv : ∀ X : ExteriorAlgebra ℝ E, (evalAt (act o h) (ext (A := Fn I P) γ X) :
        ExteriorAlgebra ℝ V) = map T.toLinearMap X :=
      evalAt_ext (J := J) (G := G) γ (act o h) T fun _ => rfl
    have hAd : map (adInv J h).toLinearMap (Λ : ExteriorAlgebra ℝ E) ∈ ⋀[ℝ]^n E :=
      map_mem_pow _ hn
    have hsum : ∑ i, c i (map (adInv J h).toLinearMap (Λ : ExteriorAlgebra ℝ E)) •
        (b i : ExteriorAlgebra ℝ E) = map (adInv J h).toLinearMap Λ := by
      have h1 := congrArg Subtype.val (b.sum_repr ⟨_, hAd⟩)
      rw [AddSubmonoidClass.coe_finset_sum] at h1
      refine Eq.trans (Finset.sum_congr rfl fun i _ => ?_) h1
      exact congrArg (· • _) (DFunLike.congr_fun (hc i) ⟨_, hAd⟩)
    have hT1 : (dOrb ha o h).comp (dL J h 1) = T := by
      have := dOrb_comp_dL ha o h 1
      rwa [mul_one] at this
    have hT2 : T.comp (adInv J h) = (dOrb ha o h).comp (dR J h 1) := by
      rw [← hT1]
      exact ContinuousLinearMap.ext fun v => congrArg (dOrb ha o h) (dL_adInv h v)
    have h2 : (evalAt (act o h) (∑ i, f i • ext γ (b i : ExteriorAlgebra ℝ E)) : ExteriorAlgebra ℝ V) =
        map T.toLinearMap (map (adInv J h).toLinearMap (Λ : ExteriorAlgebra ℝ E)) := by
      refine (evalAt_sum (act o h) f _).trans ?_
      rw [← hsum, map_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [map_smul]
      exact congrArg₂ (fun (r : ℝ) (x : ExteriorAlgebra ℝ V) => r • x) (hf₀ i h) (hv _)
    refine (RingHom.map_sub (evalAt (I := I) (act o h)) (ext γ Λ)
      (∑ i, f i • ext γ (b i : ExteriorAlgebra ℝ E))).trans ?_
    refine (congrArg₂ (fun x y : ExteriorAlgebra ℝ V => x - y) (hv Λ) h2).trans ?_
    refine Eq.trans ?_ (hℵ h).symm
    have key : ∀ x : ExteriorAlgebra ℝ E,
        map T.toLinearMap x - map T.toLinearMap (map (adInv J h).toLinearMap x) =
          map (dOrb ha o h).toLinearMap
            (map (dL J h 1).toLinearMap x - map (dR J h 1).toLinearMap x) := fun x => by
      rw [map_comp_apply, hT2, ← hT1, ← map_comp_apply, ← map_comp_apply, ← map_sub]
    exact key Λ

end Aleph

end FothLeitner2003.QuatrissonAction
