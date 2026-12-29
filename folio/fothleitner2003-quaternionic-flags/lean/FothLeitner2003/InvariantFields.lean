import FothLeitner2003.HomogeneousAction
import FothLeitner2003.InvariantBracket
import FothLeitner2003.VectorFieldRinehart

/-!
# Invariant multivector fields on a Lie group and Proposition 4.1 of [fothleitner2003]

Let `G` be a real Lie group with Lie algebra `𝔤 = T_1 G`. The left- and right-invariant fields of
`X ∈ 𝔤` are the smooth vector fields `X^ℓ(g) = (L_g)_* X` (`leftField`) and `X^r(g) = (R_g)_* X`
(`rightField`). For the bracket of vector fields

* `[X^ℓ, Y^ℓ] = [X, Y]^ℓ` (`lie_left`),
* `[X^r, Y^r] = -[X, Y]^r` (`lie_right`), since the inversion of `G` takes `X^ℓ` to `-X^r`,
* `[X^ℓ, Y^r] = 0` (`lie_left_right`), since the two fields are the partial derivatives of
  `(a, b) ↦ a g b`.

For `Λ ∈ ⋀ 𝔤` let `κ = Λ^ℓ - Λ^r` (`kappaVF`), a multivector field on `G` whose value at `g` is
`kappaField` (`evalAt_kappaVF`). Then `[κ, κ] = [Λ, Λ]^ℓ - [Λ, Λ]^r` (`br_kappaVF`) and `[κ, κ] = 0`
when `Λ` is a product of four vectors (`br_kappaVF_four`).

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §4, Proposition 4.1.
-/

set_option autoImplicit false

namespace FothLeitner2003.QuatrissonAction

open _root_.VectorField Set ExteriorAlgebra VectorFields Multivector
open scoped Manifold Topology ContDiff Bundle

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {HG : Type*} [TopologicalSpace HG]
  {J : ModelWithCorners ℝ E HG} {G : Type*} [TopologicalSpace G] [ChartedSpace HG G] [Group G]
  [LieGroup J ∞ G]

instance lieGroup_three : LieGroup J (minSmoothness ℝ 3) G := .of_le (n := ∞) three_le

section Fields

variable (J G)

/-- `T_1 G × G → T (G × G)`: a vector at the identity in one factor, zero in the other. -/
lemma smooth_translate (v : GroupLieAlgebra J G) :
    ContMDiff J J.tangent ∞ (fun g : G => (⟨g, dL J g 1 v⟩ : TangentBundle J G)) ∧
    ContMDiff J J.tangent ∞ (fun g : G => (⟨g, dR J g 1 v⟩ : TangentBundle J G)) := by
  have hm : ContMDiff (J.prod J) J ∞ (fun p : G × G => p.1 * p.2) := contMDiff_mul J ∞
  have sfg : ContMDiff J J.tangent ∞ (fun g : G => Bundle.TotalSpace.mk' E g (0 : TangentSpace J g)) :=
    Bundle.contMDiff_zeroSection ℝ _
  have sfv : ContMDiff J J.tangent ∞ (fun _ : G => Bundle.TotalSpace.mk' E (1 : G) v) :=
    contMDiff_const
  have S₂ : ContMDiff (J.tangent.prod J.tangent) (J.prod J).tangent ∞
      (equivTangentBundleProd J G J G).symm := contMDiff_equivTangentBundleProd_symm
  have S₃ : ContMDiff (J.prod J).tangent J.tangent ∞
      (tangentMap (J.prod J) J (fun p : G × G => p.1 * p.2)) := hm.contMDiff_tangentMap (by simp)
  have hd : ∀ p : G × G, MDifferentiableAt (J.prod J) J (fun p : G × G => p.1 * p.2) p :=
    fun p => hm.mdifferentiableAt (by simp)
  have he : ∀ {a b : G} {x y : E}, a = b → x = y →
      (⟨a, x⟩ : TangentBundle J G) = ⟨b, y⟩ := by
    rintro a _ x _ rfl rfl; rfl
  constructor
  · convert (S₃.comp S₂).comp (sfg.prodMk sfv) with g
    refine he (mul_one g).symm ?_
    refine ((mfderiv_prod_eq_add_apply (hd (g, 1)) (v := ((0, v) : E × E))).trans ?_).symm
    exact (congrArg (· + (dL J g 1 v : E)) (map_zero (dR J 1 g))).trans (zero_add _)
  · convert (S₃.comp S₂).comp (sfv.prodMk sfg) with g
    refine he (one_mul g).symm ?_
    refine ((mfderiv_prod_eq_add_apply (hd (1, g)) (v := ((v, 0) : E × E))).trans ?_).symm
    exact (congrArg ((dR J g 1 v : E) + ·) (map_zero (dL J 1 g))).trans (add_zero _)

/-- The left-invariant field of a vector. -/
noncomputable def leftField : GroupLieAlgebra J G →ₗ[ℝ] VF J G where
  toFun v := ⟨fun g => dL J g 1 v, (smooth_translate J G v).1⟩
  map_add' v w := ContMDiffSection.ext fun g => (dL J g 1).map_add v w
  map_smul' c v := ContMDiffSection.ext fun g => (dL J g 1).map_smul c v

/-- The right-invariant field of a vector. -/
noncomputable def rightField : GroupLieAlgebra J G →ₗ[ℝ] VF J G where
  toFun v := ⟨fun g => dR J g 1 v, (smooth_translate J G v).2⟩
  map_add' v w := ContMDiffSection.ext fun g => (dR J g 1).map_add v w
  map_smul' c v := ContMDiffSection.ext fun g => (dR J g 1).map_smul c v

end Fields

lemma leftField_apply (v : GroupLieAlgebra J G) (g : G) : leftField J G v g = dL J g 1 v := rfl

lemma rightField_apply (v : GroupLieAlgebra J G) (g : G) : rightField J G v g = dR J g 1 v := rfl

lemma mdiff_inv (g : G) : MDifferentiableAt J J (fun x : G => x⁻¹) g :=
  (contMDiff_inv J ∞).mdifferentiableAt (by simp)

/-- The derivative of the inversion, in the model space. -/
noncomputable def dInv (J : ModelWithCorners ℝ E HG) (g : G) : E →L[ℝ] E :=
  mfderiv J J (fun x : G => x⁻¹) g

omit [LieGroup J ∞ G] in
lemma dR_one (x : G) (v : E) : dR J 1 x v = v := by
  have h : (· * (1 : G)) = id := funext fun z => mul_one z
  rw [dR, h]
  exact congrArg (fun T : E →L[ℝ] E => T v) (mfderiv_id (I := J) (x := x))

omit [LieGroup J ∞ G] in
lemma dL_one (x : G) (v : E) : dL J 1 x v = v := by
  have h : ((1 : G) * ·) = id := funext fun z => one_mul z
  rw [dL, h]
  exact congrArg (fun T : E →L[ℝ] E => T v) (mfderiv_id (I := J) (x := x))

lemma dInv_one (v : E) : dInv (G := G) J 1 v = -v := by
  have hm : MDifferentiableAt (J.prod J) J (fun p : G × G => p.1 * p.2) (1, (1 : G)⁻¹) :=
    (contMDiff_mul J ∞).mdifferentiableAt (by simp)
  have hp : MDifferentiableAt J (J.prod J) (fun x : G => (x, x⁻¹)) 1 :=
    mdifferentiableAt_id.prodMk (mdiff_inv 1)
  have h1 := mfderiv_comp (I := J) (I' := J.prod J) (I'' := J) (1 : G)
    (g := fun p : G × G => p.1 * p.2) (f := fun x : G => (x, x⁻¹)) hm hp
  have h2 : (fun p : G × G => p.1 * p.2) ∘ (fun x : G => (x, x⁻¹)) = fun _ => 1 :=
    funext fun x => mul_inv_cancel x
  rw [h2, mfderiv_const] at h1
  have h3 : (0 : E) = v + dInv (G := G) J 1 v := by
    have h4 : mfderiv J (J.prod J) (fun x : G => (x, x⁻¹)) 1 v = ((v, dInv (G := G) J 1 v) : E × E) := by
      refine (congrArg (fun T : E →L[ℝ] E × E => T v) (MDifferentiableAt.mfderiv_prod (I := J)
        (I' := J) (I'' := J) (f := @id G) mdifferentiableAt_id (mdiff_inv (1 : G)))).trans ?_
      refine Prod.ext ?_ rfl
      exact congrArg (fun T : E →L[ℝ] E => T v) (mfderiv_id (I := J) (x := (1 : G)))
    have h5 := mfderiv_prod_eq_add_apply hm (v := ((v, dInv (G := G) J 1 v) : E × E))
    have h6 : dR J (1 : G)⁻¹ (1 : G) v = v := by rw [inv_one, dR_one]
    have h7 : dL J (1 : G) (1 : G)⁻¹ (dInv (G := G) J 1 v) = dInv (G := G) J 1 v := dL_one _ _
    refine (congrArg (fun T : E →L[ℝ] E => T v) h1).trans ?_
    exact (congrArg (mfderiv (J.prod J) J (fun p : G × G => p.1 * p.2) (1, (1 : G)⁻¹)) h4).trans
      (h5.trans (congrArg₂ (fun x y : E => x + y) h6 h7))
  exact (neg_eq_of_add_eq_zero_right h3.symm).symm

lemma dInv_dR (g : G) (v : E) : dInv J g (dR J g 1 v) = -dL J g⁻¹ 1 v := by
  have h1 := mfderiv_comp (I := J) (I' := J) (I'' := J) (1 : G) (g := fun x : G => x⁻¹)
    (f := (· * g)) (mdiff_inv (1 * g)) (mdiff_mul_right g 1)
  have h2 := mfderiv_comp (I := J) (I' := J) (I'' := J) (1 : G) (g := (g⁻¹ * ·))
    (f := fun x : G => x⁻¹) (mdiff_mul_left g⁻¹ (1 : G)⁻¹) (mdiff_inv 1)
  have h3 : (fun x : G => x⁻¹) ∘ (· * g) = (g⁻¹ * ·) ∘ (fun x : G => x⁻¹) :=
    funext fun x => mul_inv_rev x g
  rw [h3, h2] at h1
  have h4 : dL J g⁻¹ (1 : G)⁻¹ (dInv (G := G) J 1 v) = dInv J (1 * g) (dR J g 1 v) :=
    congrArg (fun T : E →L[ℝ] E => T v) h1
  rw [one_mul, inv_one, dInv_one, map_neg] at h4
  exact h4.symm

lemma dInv_dInv (g : G) : (dInv J g⁻¹).comp (dInv J g) = ContinuousLinearMap.id ℝ E := by
  have h1 := mfderiv_comp (I := J) (I' := J) (I'' := J) g (g := fun x : G => x⁻¹)
    (f := fun x : G => x⁻¹) (mdiff_inv g⁻¹) (mdiff_inv g)
  have h2 : (fun x : G => x⁻¹) ∘ (fun x : G => x⁻¹) = id := funext fun x => inv_inv x
  rw [h2, mfderiv_id] at h1
  exact h1.symm

/-- The inversion takes `X^ℓ` to `-X^r`. -/
lemma mpullback_leftField (v : GroupLieAlgebra J G) :
    mpullback J J (fun x : G => x⁻¹) (leftField J G v) = rightField J G (-v) := by
  funext g
  have h1 := dInv_dInv (J := J) g
  have h2 := dInv_dInv (J := J) g⁻¹
  rw [inv_inv] at h2
  have h3 : (dInv J g).inverse = dInv J g⁻¹ := ContinuousLinearMap.inverse_eq h2 h1
  have h4 : dL J g⁻¹ 1 v = dInv J g (dR J g 1 (-v)) := by
    have key : ∀ w : E, dL J g⁻¹ 1 w = dInv J g (dR J g 1 (-w)) := fun w => by
      rw [map_neg, map_neg, dInv_dR, neg_neg]
    exact key v
  change (dInv J g).inverse (dL J g⁻¹ 1 v) = dR J g 1 (-v)
  rw [h3, h4]
  exact congrArg (fun T : E →L[ℝ] E => T (dR J g 1 (-v))) h1

variable [J.Boundaryless] [CompleteSpace E]

omit [J.Boundaryless] in
/-- **`[X^ℓ, Y^ℓ] = [X, Y]^ℓ`.** -/
theorem lie_left (v w : GroupLieAlgebra J G) :
    ⁅leftField J G v, leftField J G w⁆ = leftField J G ⁅v, w⁆ :=
  ContMDiffSection.ext fun g => (congrFun (mulInvariantVector_mlieBracket v w) g).symm

omit [J.Boundaryless] in
/-- **`[X^r, Y^r] = -[X, Y]^r`.** -/
theorem lie_right (v w : GroupLieAlgebra J G) :
    ⁅rightField J G v, rightField J G w⁆ = -rightField J G ⁅v, w⁆ := by
  haveI : IsManifold J (minSmoothness ℝ 2) G := .of_le (n := ∞) two_le
  refine ContMDiffSection.ext fun g => ?_
  have h1 := mpullback_mlieBracket (I := J) (I' := J) (f := fun x : G => x⁻¹) (x₀ := g) (n := ∞)
    ((leftField J G (-v)).md g⁻¹) ((leftField J G (-w)).md g⁻¹)
    (contMDiff_inv J ∞ g) two_le
  have h2 : mlieBracket J (leftField J G (-v)) (leftField J G (-w)) = leftField J G ⁅v, w⁆ := by
    have h := lie_left (-v) (-w)
    rw [neg_lie, lie_neg, neg_neg] at h
    exact congrArg (fun X : VF J G => (X : ∀ g, TangentSpace J g)) h
  rw [h2, mpullback_leftField, mpullback_leftField, mpullback_leftField, neg_neg, neg_neg,
    map_neg] at h1
  exact h1.symm

omit [CompleteSpace E] in
/-- A local parametrisation of `G` near the identity. -/
lemma exists_param : ∃ (ψ : E → G) (u₀ : E), ψ u₀ = 1 ∧ ContMDiffAt 𝓘(ℝ, E) J 2 ψ u₀ ∧
    ∀ w : E, ∃ a : E, mfderiv 𝓘(ℝ, E) J ψ u₀ a = w := by
  have hinv : (extChartAt J (1 : G)).symm (extChartAt J (1 : G) 1) = 1 := extChartAt_to_inv 1
  have hs : ContMDiffAt 𝓘(ℝ, E) J 2 (extChartAt J (1 : G)).symm (extChartAt J (1 : G) 1) := by
    have h := contMDiffWithinAt_extChartAt_symm_range_self (I := J) (n := 2) (1 : G)
    rwa [J.range_eq_univ, contMDiffWithinAt_univ] at h
  refine ⟨(extChartAt J (1 : G)).symm, extChartAt J (1 : G) 1, hinv, hs, fun w => ?_⟩
  have hf : MDifferentiableAt J 𝓘(ℝ, E) (extChartAt J (1 : G)) 1 :=
    mdifferentiableAt_extChartAt (mem_chart_source HG 1)
  have h1 := mfderiv_comp (I := J) (I' := 𝓘(ℝ, E)) (I'' := J) (1 : G)
    (hs.mdifferentiableAt two_ne_zero) hf
  have h2 : (extChartAt J (1 : G)).symm ∘ extChartAt J (1 : G) =ᶠ[𝓝 1] id := by
    filter_upwards [extChartAt_source_mem_nhds (I := J) (1 : G)] with y hy
    exact (extChartAt J (1 : G)).left_inv hy
  rw [h2.mfderiv_eq, mfderiv_id] at h1
  exact ⟨mfderiv J 𝓘(ℝ, E) (extChartAt J (1 : G)) 1 w,
    (congrArg (fun T : E →L[ℝ] E => T w) h1).symm⟩

/-- **`[X^r, Y^ℓ] = 0`**, at every point. -/
lemma mlie_right_left (v w : GroupLieAlgebra J G) (g : G) :
    mlieBracket J (rightField J G v) (leftField J G w) g = 0 := by
  obtain ⟨ψ, u₀, h0, hψ, hsurj⟩ := exists_param (J := J) (G := G)
  obtain ⟨a, ha⟩ := hsurj v
  obtain ⟨b, hb⟩ := hsurj w
  have hψ' : ∀ᶠ u in 𝓝 u₀, MDifferentiableAt 𝓘(ℝ, E) J ψ u :=
    ((contMDiffAt_iff_contMDiffAt_nhds (by simp)).1 hψ).mono fun u hu =>
      hu.mdifferentiableAt two_ne_zero
  let Φ : E × E → G := fun z => ψ z.1 * g * ψ z.2
  have hΦd : ∀ u v', MDifferentiableAt 𝓘(ℝ, E) J ψ u → MDifferentiableAt 𝓘(ℝ, E) J ψ v' →
      MDifferentiableAt 𝓘(ℝ, E × E) J Φ (u, v') := fun u v' hu hv => by
    have m1 : MDifferentiableAt 𝓘(ℝ, E × E) 𝓘(ℝ, E) (Prod.fst : E × E → E) (u, v') :=
      differentiableAt_fst.mdifferentiableAt
    have m2 : MDifferentiableAt 𝓘(ℝ, E × E) 𝓘(ℝ, E) (Prod.snd : E × E → E) (u, v') :=
      differentiableAt_snd.mdifferentiableAt
    have hmul : ∀ p : G × G, MDifferentiableAt (J.prod J) J (fun p : G × G => p.1 * p.2) p :=
      fun p => (contMDiff_mul J ∞).mdifferentiableAt (by simp)
    exact (hmul _).comp (u, v') (((mdiff_mul_right g (ψ u)).comp (u, v') (hu.comp (u, v') m1)).prodMk
      (hv.comp (u, v') m2))
  have hΦ : ContMDiffAt 𝓘(ℝ, E × E) J 2 Φ (u₀, u₀) := by
    haveI : ContMDiffMul J 2 G := .of_le (n := ∞) (WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤))
    have m1 : ContMDiffAt 𝓘(ℝ, E × E) 𝓘(ℝ, E) 2 (Prod.fst : E × E → E) (u₀, u₀) :=
      contDiffAt_fst.contMDiffAt
    have m2 : ContMDiffAt 𝓘(ℝ, E × E) 𝓘(ℝ, E) 2 (Prod.snd : E × E → E) (u₀, u₀) :=
      contDiffAt_snd.contMDiffAt
    exact ((ContMDiffAt.comp (u₀, u₀) (g := ψ) hψ m1).mul contMDiffAt_const).mul
      (ContMDiffAt.comp (u₀, u₀) (g := ψ) hψ m2)
  have hz : Φ (u₀, u₀) = g := by simp only [Φ, h0, one_mul, mul_one]
  have key := mlieBracket_eq_zero_of_param (I := J) hΦ ((rightField J G v).md _)
    ((leftField J G w).md _) (a := a) (b := b) ?_ ?_
  · rwa [hz] at key
  · filter_upwards [hψ'] with u hu
    have i1 : HasFDerivAt (fun x : E => (x, u)) (ContinuousLinearMap.inl ℝ E E) u₀ :=
      hasFDerivAt_prodMk_left u₀ u
    have c1 := mfderiv_comp (I := 𝓘(ℝ, E)) (I' := 𝓘(ℝ, E × E)) (I'' := J) u₀ (g := Φ)
      (hΦd u₀ u hψ'.self_of_nhds hu) i1.differentiableAt.mdifferentiableAt
    have c2 := mfderiv_comp (I := 𝓘(ℝ, E)) (I' := J) (I'' := J) u₀ (g := (· * (g * ψ u))) (f := ψ)
      (mdiff_mul_right _ _) hψ'.self_of_nhds
    have c3 : Φ ∘ (fun x : E => (x, u)) = (· * (g * ψ u)) ∘ ψ := funext fun x => mul_assoc _ _ _
    rw [c3, c2, mfderiv_eq_fderiv, i1.fderiv] at c1
    have c4 : dR J (g * ψ u) (ψ u₀) (mfderiv 𝓘(ℝ, E) J ψ u₀ a) =
        mfderiv 𝓘(ℝ, E × E) J Φ (u₀, u) ((a, 0) : E × E) :=
      congrArg (fun T : E →L[ℝ] E => T a) c1
    have c5 : Φ (u₀, u) = g * ψ u := by simp only [Φ, h0, one_mul]
    refine c4.symm.trans ?_
    rw [ha, h0]
    change dR J (g * ψ u) 1 v = dR J (Φ (u₀, u)) 1 v
    rw [c5]
  · filter_upwards [hψ'] with u hu
    have i1 : HasFDerivAt (fun x : E => (u, x)) (ContinuousLinearMap.inr ℝ E E) u₀ :=
      hasFDerivAt_prodMk_right u u₀
    have c1 := mfderiv_comp (I := 𝓘(ℝ, E)) (I' := 𝓘(ℝ, E × E)) (I'' := J) u₀ (g := Φ)
      (hΦd u u₀ hu hψ'.self_of_nhds) i1.differentiableAt.mdifferentiableAt
    have c2 := mfderiv_comp (I := 𝓘(ℝ, E)) (I' := J) (I'' := J) u₀ (g := (ψ u * g * ·)) (f := ψ)
      (mdiff_mul_left _ _) hψ'.self_of_nhds
    have c3 : Φ ∘ (fun x : E => (u, x)) = (ψ u * g * ·) ∘ ψ := rfl
    rw [c3, c2, mfderiv_eq_fderiv, i1.fderiv] at c1
    have c4 : dL J (ψ u * g) (ψ u₀) (mfderiv 𝓘(ℝ, E) J ψ u₀ b) =
        mfderiv 𝓘(ℝ, E × E) J Φ (u, u₀) ((0, b) : E × E) :=
      congrArg (fun T : E →L[ℝ] E => T b) c1
    have c5 : Φ (u, u₀) = ψ u * g := by simp only [Φ, h0, mul_one]
    refine c4.symm.trans ?_
    rw [hb, h0]
    change dL J (ψ u * g) 1 w = dL J (Φ (u, u₀)) 1 w
    rw [c5]

/-- **`[X^ℓ, Y^r] = 0`.** -/
theorem lie_left_right (v w : GroupLieAlgebra J G) :
    ⁅leftField J G v, rightField J G w⁆ = 0 := by
  rw [← lie_skew, neg_eq_zero]
  exact ContMDiffSection.ext fun g => mlie_right_left w v g

/-! ### The field `κ` -/

section Values

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {HP : Type*} [TopologicalSpace HP]
  {I : ModelWithCorners ℝ V HP} {P : Type*} [TopologicalSpace P] [ChartedSpace HP P]
  [IsManifold I ∞ P]

instance : IsScalarTower ℝ (Fn I P) (VF I P) :=
  ⟨fun c f X => ContMDiffSection.ext fun p => smul_assoc c (f p) (X p)⟩

omit [J.Boundaryless] in
/-- The value at `p` of the extension of a linear map `𝔤 → VF I P` to multivectors. -/
lemma evalAt_ext [CompleteSpace V] (φ : GroupLieAlgebra J G →ₗ[ℝ] VF I P) (p : P) (T : E →L[ℝ] V)
    (h : ∀ v : GroupLieAlgebra J G, φ v p = T v) (Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)) :
    (evalAt p (ext (A := Fn I P) φ Λ) : ExteriorAlgebra ℝ V) = map T.toLinearMap Λ := by
  induction Λ using left_induction with
  | alg a =>
    rw [AlgHom.commutes, algebraMap_tower]
    exact (evalAt_algebraMap p _).trans (AlgHom.commutes (map T.toLinearMap) a).symm
  | add x y hx hy => rw [map_add, RingHom.map_add, hx, hy]; exact (map_add _ _ _).symm
  | mul u x hx =>
    rw [map_mul, RingHom.map_mul, hx, ext_ι, evalAt_ι, h]
    exact ((map_mul (map T.toLinearMap) (ι ℝ u) x).trans
      (congrArg (· * _) (map_apply_ι T.toLinearMap u))).symm

end Values

/-- **The multivector field `κ = Λ^ℓ - Λ^r` on `G`**, an element of `⋀_{C^∞(G)}` of the vector
fields. -/
noncomputable def kappaVF (Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)) :
    ExteriorAlgebra (Fn J G) (VF J G) :=
  ext (leftField J G) Λ - ext (rightField J G) Λ

omit [J.Boundaryless] in
/-- Its value at `g` is `(L_g)_* Λ - (R_g)_* Λ`. -/
theorem evalAt_kappaVF (Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)) (g : G) :
    evalAt g (kappaVF Λ) = kappaField J Λ g := by
  refine (RingHom.map_sub (evalAt g) (ext (leftField J G) Λ) (ext (rightField J G) Λ)).trans ?_
  exact congrArg₂ (fun x y : ExteriorAlgebra ℝ E => x - y)
    (evalAt_ext (leftField J G) g (dL J g 1) (fun _ => rfl) Λ)
    (evalAt_ext (rightField J G) g (dR J g 1) (fun _ => rfl) Λ)

/-- **`[κ, κ] = [Λ, Λ]^ℓ - [Λ, Λ]^r`** for the Schouten bracket of multivector fields on `G`. The
bracket `[Λ, Λ]` is that of `⋀ 𝔤`. -/
theorem br_kappaVF (Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)) :
    letI := lieAlgebraLieRinehart ℝ (GroupLieAlgebra J G)
    br ℝ (A := Fn J G) (L := VF J G) (kappaVF Λ) (kappaVF Λ) = kappaVF (br ℝ Λ Λ) :=
  letI := lieAlgebraLieRinehart ℝ (GroupLieAlgebra J G)
  br_kappa lie_left lie_right lie_left_right Λ

/-- **Proposition 4.1, the field on the group**: `[κ, κ] = 0` when `Λ` is a product of four
vectors. -/
theorem br_kappaVF_four [FiniteDimensional ℝ E] (x : Fin 4 → GroupLieAlgebra J G) :
    br ℝ (A := Fn J G) (L := VF J G) (kappaVF (ιMulti ℝ 4 x)) (kappaVF (ιMulti ℝ 4 x)) = 0 :=
  haveI : Module.Finite ℝ (GroupLieAlgebra J G) := inferInstanceAs (Module.Finite ℝ E)
  br_kappa_four (Module.finBasis ℝ (GroupLieAlgebra J G)) lie_left lie_right lie_left_right x

end FothLeitner2003.QuatrissonAction
