import Mathlib.Geometry.Manifold.VectorField.LieBracket

/-!
# The bracket of vector fields as a commutator of derivations

For a manifold `M` without boundary, differentiable vector fields `V`, `W` and a `C²` map `f` with
values in a normed space, `df([V, W]) = V(W f) - W(V f)` (`mfderiv_mlieBracket`), where
`W f = df(W)` (`dir`). Taking `f` to be a chart gives
the rule `[V, φ W] = φ [V, W] + (V φ) W` (`mlieBracket_smul_right`).
`mlieBracket_eq_zero_of_param`: two fields that are the two partial derivatives of a map
`E₁ × E₂ → M` commute.
-/

set_option autoImplicit false

namespace FothLeitner2003.VectorFields

open VectorField Set Filter
open scoped Manifold Topology ContDiff

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {H : Type*} [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

variable (I) in
/-- The derivative `W f` of a map `f` along a vector field `W`. -/
noncomputable def dir (f : M → F) (W : ∀ x : M, TangentSpace I x) (x : M) : F :=
  mfderiv I 𝓘(ℝ, F) f x (W x)

variable (I) in
/-- A vector field in the chart at `x₀`. -/
noncomputable def loc (x₀ : M) (W : ∀ x : M, TangentSpace I x) : E → E :=
  mpullbackWithin 𝓘(ℝ, E) I (extChartAt I x₀).symm W (range I)

lemma apply_inverse {F₁ F₂ : Type*} [NormedAddCommGroup F₁] [NormedSpace ℝ F₁]
    [NormedAddCommGroup F₂] [NormedSpace ℝ F₂] {T : F₁ →L[ℝ] F₂} (hT : T.IsInvertible) (v : F₂) :
    T (T.inverse v) = v := by
  obtain ⟨A, rfl⟩ := hT
  rw [ContinuousLinearMap.inverse_equiv]
  exact A.apply_symm_apply v

lemma injective_of_isInvertible {F₁ F₂ : Type*} [NormedAddCommGroup F₁] [NormedSpace ℝ F₁]
    [NormedAddCommGroup F₂] [NormedSpace ℝ F₂] {T : F₁ →L[ℝ] F₂} (hT : T.IsInvertible) :
    Function.Injective T := by
  obtain ⟨A, rfl⟩ := hT
  exact A.injective

lemma fderiv_clm_symm {f : E → F} {W : E → E} {u : E} (hf : ContDiffAt ℝ 2 f u)
    (hW : DifferentiableAt ℝ W u) (v : E) :
    DifferentiableAt ℝ (fun u => fderiv ℝ f u (W u)) u ∧
    fderiv ℝ (fun u => fderiv ℝ f u (W u)) u v =
      fderiv ℝ (fderiv ℝ f) u v (W u) + fderiv ℝ f u (fderiv ℝ W u v) := by
  have h1 : DifferentiableAt ℝ (fderiv ℝ f) u :=
    (hf.fderiv_right (m := 1) le_rfl).differentiableAt (by simp)
  refine ⟨h1.clm_apply hW, ?_⟩
  rw [fderiv_clm_apply h1 hW]
  simp [add_comm]

variable [IsManifold I 2 M]

lemma loc_apply {x₀ y : M} (hy : y ∈ (extChartAt I x₀).source) (W : ∀ x : M, TangentSpace I x) :
    loc I x₀ W (extChartAt I x₀ y) = mfderiv I 𝓘(ℝ, E) (extChartAt I x₀) y (W y) := by
  haveI : IsManifold I 1 M := .of_le (n := 2) one_le_two
  have h1 : W y = mpullback I 𝓘(ℝ, E) (extChartAt I x₀) (loc I x₀ W) y := by
    have A : (extChartAt I x₀).symm (extChartAt I x₀ y) = y := (extChartAt I x₀).left_inv hy
    rw [mpullback_apply, loc, mpullbackWithin_apply,
      ← (isInvertible_mfderiv_extChartAt hy).inverse_comp_apply_of_right,
      mfderivWithin_extChartAt_symm_comp_mfderiv_extChartAt' hy, A]
    simp only [ContinuousLinearMap.inverse_id, ContinuousLinearMap.coe_id', id_eq]
  rw [h1, mpullback_apply]
  exact (apply_inverse (F₁ := E) (F₂ := E) (isInvertible_mfderiv_extChartAt hy) _).symm

variable [I.Boundaryless]

omit [IsManifold I 2 M] in
lemma symm_smooth {f : M → F} {x₀ : M} (hf : ContMDiffAt I 𝓘(ℝ, F) 2 f x₀) :
    ContDiffAt ℝ 2 (f ∘ (extChartAt I x₀).symm) (extChartAt I x₀ x₀) := by
  have h := (contMDiffAt_iff.1 hf).2
  rw [I.range_eq_univ, contDiffWithinAt_univ] at h
  simpa using h

/-- `W f` in the chart. -/
lemma dir_eq {f : M → F} {x₀ : M} (hf : ContMDiffAt I 𝓘(ℝ, F) 2 f x₀)
    (W : ∀ x : M, TangentSpace I x) :
    dir I f W =ᶠ[𝓝 x₀] (fun u => fderiv ℝ (f ∘ (extChartAt I x₀).symm) u (loc I x₀ W u)) ∘
      extChartAt I x₀ := by
  haveI : IsManifold I 1 M := .of_le (n := 2) one_le_two
  have h2 : ∀ᶠ u in 𝓝 (extChartAt I x₀ x₀), DifferentiableAt ℝ (f ∘ (extChartAt I x₀).symm) u :=
    ((symm_smooth hf).eventually (by simp)).mono fun u hu => hu.differentiableAt one_le_two
  filter_upwards [(continuousAt_extChartAt (I := I) x₀).eventually h2,
    extChartAt_source_mem_nhds (I := I) x₀, eventually_eventually_nhds.2
      (extChartAt_source_mem_nhds (I := I) x₀)] with y hy hs hs'
  have he : f =ᶠ[𝓝 y] (f ∘ (extChartAt I x₀).symm) ∘ extChartAt I x₀ := by
    filter_upwards [hs'] with z hz
    simp only [Function.comp_apply]
    rw [(extChartAt I x₀).left_inv hz]
  have hd := mdifferentiableAt_extChartAt (I := I) (by rwa [extChartAt_source] at hs)
  rw [dir, he.mfderiv_eq, mfderiv_comp y hy.mdifferentiableAt hd]
  simp only [Function.comp_apply]
  rw [loc_apply hs, ← mfderiv_eq_fderiv]
  rfl

variable [CompleteSpace E]

lemma loc_differentiableAt {x₀ : M} {W : ∀ x : M, TangentSpace I x}
    (hW : MDifferentiableAt I I.tangent (fun x => (W x : TangentBundle I M)) x₀) :
    DifferentiableAt ℝ (loc I x₀ W) (extChartAt I x₀ x₀) := by
  have h := (mdifferentiableWithinAt_univ.2 hW).differentiableWithinAt_mpullbackWithin_vectorField
  rwa [preimage_univ, univ_inter, I.range_eq_univ, differentiableWithinAt_univ, ← I.range_eq_univ] at h

lemma dir_mdifferentiableAt {f : M → F} {x₀ : M} (hf : ContMDiffAt I 𝓘(ℝ, F) 2 f x₀)
    {W : ∀ x : M, TangentSpace I x}
    (hW : MDifferentiableAt I I.tangent (fun x => (W x : TangentBundle I M)) x₀) :
    MDifferentiableAt I 𝓘(ℝ, F) (dir I f W) x₀ := by
  haveI : IsManifold I 1 M := .of_le (n := 2) one_le_two
  refine MDifferentiableAt.congr_of_eventuallyEq ?_ (dir_eq hf W)
  exact (fderiv_clm_symm (symm_smooth hf) (loc_differentiableAt hW) 0).1.mdifferentiableAt.comp x₀
    (mdifferentiableAt_extChartAt (mem_chart_source H x₀))

lemma dir_dir {f : M → F} {x₀ : M} (hf : ContMDiffAt I 𝓘(ℝ, F) 2 f x₀)
    (V : ∀ x : M, TangentSpace I x) {W : ∀ x : M, TangentSpace I x}
    (hW : MDifferentiableAt I I.tangent (fun x => (W x : TangentBundle I M)) x₀) :
    dir I (dir I f W) V x₀ =
      fderiv ℝ (fderiv ℝ (f ∘ (extChartAt I x₀).symm)) (extChartAt I x₀ x₀)
        (loc I x₀ V (extChartAt I x₀ x₀)) (loc I x₀ W (extChartAt I x₀ x₀)) +
      fderiv ℝ (f ∘ (extChartAt I x₀).symm) (extChartAt I x₀ x₀)
        (fderiv ℝ (loc I x₀ W) (extChartAt I x₀ x₀) (loc I x₀ V (extChartAt I x₀ x₀))) := by
  haveI : IsManifold I 1 M := .of_le (n := 2) one_le_two
  have h := fderiv_clm_symm (symm_smooth hf) (loc_differentiableAt hW)
    (loc I x₀ V (extChartAt I x₀ x₀))
  rw [← h.2, dir, (dir_eq hf W).mfderiv_eq, mfderiv_comp x₀ h.1.mdifferentiableAt
    (mdifferentiableAt_extChartAt (mem_chart_source H x₀)), loc_apply (mem_extChartAt_source x₀) V,
    mfderiv_eq_fderiv]
  rfl

/-- **The bracket is the commutator**: `df([V, W]) = V(W f) - W(V f)`. -/
theorem mfderiv_mlieBracket {f : M → F} {x₀ : M} (hf : ContMDiffAt I 𝓘(ℝ, F) 2 f x₀)
    {V W : ∀ x : M, TangentSpace I x}
    (hV : MDifferentiableAt I I.tangent (fun x => (V x : TangentBundle I M)) x₀)
    (hW : MDifferentiableAt I I.tangent (fun x => (W x : TangentBundle I M)) x₀) :
    dir I f (mlieBracket I V W) x₀ = dir I (dir I f W) V x₀ - dir I (dir I f V) W x₀ := by
  haveI : IsManifold I 1 M := .of_le (n := 2) one_le_two
  have hs : IsSymmSndFDerivAt ℝ (f ∘ (extChartAt I x₀).symm) (extChartAt I x₀ x₀) :=
    (symm_smooth hf).isSymmSndFDerivAt (by simp)
  have hb : loc I x₀ (mlieBracket I V W) (extChartAt I x₀ x₀) =
      lieBracket ℝ (loc I x₀ V) (loc I x₀ W) (extChartAt I x₀ x₀) := by
    rw [loc_apply (mem_extChartAt_source x₀), ← lieBracketWithin_univ]
    refine (apply_inverse (F₁ := E) (F₂ := E) (isInvertible_mfderiv_extChartAt (mem_extChartAt_source x₀)) _).trans ?_
    rw [preimage_univ, univ_inter, I.range_eq_univ]
    simp only [loc, I.range_eq_univ]
  rw [dir_dir hf V hW, dir_dir hf W hV, hs.eq (loc I x₀ V _) (loc I x₀ W _), (dir_eq hf _).eq_of_nhds]
  simp only [Function.comp_apply]
  rw [hb, lieBracket_eq, map_sub]
  abel

omit [I.Boundaryless] [CompleteSpace E] in
/-- A vector is determined by the chart. -/
lemma eq_of_chart {x₀ : M} {v w : TangentSpace I x₀}
    (h : mfderiv I 𝓘(ℝ, E) (extChartAt I x₀) x₀ v = mfderiv I 𝓘(ℝ, E) (extChartAt I x₀) x₀ w) :
    v = w := by
  haveI : IsManifold I 1 M := .of_le (n := 2) one_le_two
  exact injective_of_isInvertible (F₁ := E) (F₂ := E) (isInvertible_mfderiv_extChartAt (mem_extChartAt_source x₀)) h

/-- **The rule `[V, φ W] = φ [V, W] + (V φ) W`.** -/
theorem mlieBracket_smul_right {φ : M → ℝ} {x₀ : M} (hφ : MDifferentiableAt I 𝓘(ℝ, ℝ) φ x₀)
    {V W : ∀ x : M, TangentSpace I x}
    (hV : MDifferentiableAt I I.tangent (fun x => (V x : TangentBundle I M)) x₀)
    (hW : MDifferentiableAt I I.tangent (fun x => (W x : TangentBundle I M)) x₀)
    (hφW : MDifferentiableAt I I.tangent (fun x => (⟨x, φ x • W x⟩ : TangentBundle I M)) x₀) :
    mlieBracket I V (fun x => φ x • W x) x₀ =
      φ x₀ • mlieBracket I V W x₀ + dir I φ V x₀ • W x₀ := by
  haveI : IsManifold I 1 M := .of_le (n := 2) one_le_two
  have hf : ContMDiffAt I 𝓘(ℝ, E) 2 (extChartAt I x₀) x₀ := contMDiffAt_extChartAt
  have hm : ∀ (f : M → E) (U : ∀ x : M, TangentSpace I x),
      dir I f (fun x => φ x • U x) = fun x => φ x • dir I f U x := fun f U => funext fun x =>
    (mfderiv I 𝓘(ℝ, E) f x).map_smul (φ x) (U x)
  have hp : dir I (fun x => φ x • dir I (extChartAt I x₀) W x) V x₀ =
      φ x₀ • dir I (dir I (extChartAt I x₀) W) V x₀ +
        dir I φ V x₀ • dir I (extChartAt I x₀) W x₀ := by
    have h0 := (dir_mdifferentiableAt hf hW).hasMFDerivAt
    have h1 := HasMFDerivAt.mfderiv (I' := 𝓘(ℝ, E)) (f := fun x => φ x • dir I (extChartAt I x₀) W x)
      ⟨hφ.continuousAt.smul h0.1, hφ.hasMFDerivAt.2.smul h0.2⟩
    simp only [writtenInExtChartAt, Function.comp_apply, extChartAt_to_inv,
      extChartAt_model_space_eq_id, PartialEquiv.refl_coe, id_eq] at h1
    exact congrArg (fun T : E →L[ℝ] E => T (V x₀)) h1
  refine eq_of_chart ?_
  have h2 := mfderiv_mlieBracket hf hV hφW
  have h3 := mfderiv_mlieBracket hf hV hW
  rw [hm, hp, congrFun (hm _ _) x₀, add_sub_right_comm, ← smul_sub, ← h3] at h2
  refine h2.trans ?_
  rw [map_add, map_smul, map_smul]
  rfl

/-- **Commuting fields.** If along `Φ : E₁ × E₂ → M` the field `V` is the first partial derivative
on the line `{u₀} × E₂`, and `W` is the second partial derivative on the line `E₁ × {v₀}`, then
`[V, W] = 0` at `Φ (u₀, v₀)`. -/
theorem mlieBracket_eq_zero_of_param {E₁ E₂ : Type*} [NormedAddCommGroup E₁] [NormedSpace ℝ E₁]
    [NormedAddCommGroup E₂] [NormedSpace ℝ E₂] {Φ : E₁ × E₂ → M} {u₀ : E₁} {v₀ : E₂}
    (hΦ : ContMDiffAt 𝓘(ℝ, E₁ × E₂) I 2 Φ (u₀, v₀)) {V W : ∀ x : M, TangentSpace I x}
    (hV : MDifferentiableAt I I.tangent (fun x => (V x : TangentBundle I M)) (Φ (u₀, v₀)))
    (hW : MDifferentiableAt I I.tangent (fun x => (W x : TangentBundle I M)) (Φ (u₀, v₀)))
    {a : E₁} {b : E₂}
    (h1 : ∀ᶠ v in 𝓝 v₀, mfderiv 𝓘(ℝ, E₁ × E₂) I Φ (u₀, v) ((a, 0) : E₁ × E₂) = V (Φ (u₀, v)))
    (h2 : ∀ᶠ u in 𝓝 u₀, mfderiv 𝓘(ℝ, E₁ × E₂) I Φ (u, v₀) ((0, b) : E₁ × E₂) = W (Φ (u, v₀))) :
    mlieBracket I V W (Φ (u₀, v₀)) = 0 := by
  haveI : IsManifold I 1 M := .of_le (n := 2) one_le_two
  set x₀ := Φ (u₀, v₀) with hx₀
  set f := extChartAt I x₀ with hf₀
  have hf : ContMDiffAt I 𝓘(ℝ, E) 2 f x₀ := contMDiffAt_extChartAt
  have hF : ContDiffAt ℝ 2 (f ∘ Φ) (u₀, v₀) := (hf.comp (u₀, v₀) hΦ).contDiffAt
  have hF1 : DifferentiableAt ℝ (fderiv ℝ (f ∘ Φ)) (u₀, v₀) :=
    (hF.fderiv_right (m := 1) le_rfl).differentiableAt (by simp)
  have hd : ∀ᶠ z in 𝓝 (u₀, v₀), ∀ w : E₁ × E₂, fderiv ℝ (f ∘ Φ) z w =
      mfderiv I 𝓘(ℝ, E) f (Φ z) (mfderiv 𝓘(ℝ, E₁ × E₂) I Φ z w) := by
    have e1 : ∀ᶠ z in 𝓝 (u₀, v₀), MDifferentiableAt 𝓘(ℝ, E₁ × E₂) I Φ z :=
      ((contMDiffAt_iff_contMDiffAt_nhds (by simp)).1 hΦ).mono
        fun z hz => hz.mdifferentiableAt one_le_two
    have e2 : ∀ᶠ z in 𝓝 (u₀, v₀), MDifferentiableAt I 𝓘(ℝ, E) f (Φ z) :=
      hΦ.continuousAt.eventually (((contMDiffAt_iff_contMDiffAt_nhds (by simp)).1 hf).mono
        fun z hz => hz.mdifferentiableAt one_le_two)
    filter_upwards [e1, e2] with z hz hz' w
    rw [← mfderiv_eq_fderiv, mfderiv_comp z hz' hz]; rfl
  have c1 : ContinuousAt (fun v : E₂ => (u₀, v)) v₀ := by fun_prop
  have c2 : ContinuousAt (fun u : E₁ => (u, v₀)) u₀ := by fun_prop
  have hΦ1 := hΦ.mdifferentiableAt one_le_two
  -- the two second derivatives
  have k1 : dir I (dir I f V) W x₀ = fderiv ℝ (fderiv ℝ (f ∘ Φ)) (u₀, v₀) (0, b) (a, 0) := by
    have d1 : HasFDerivAt (fun v : E₂ => (u₀, v)) (ContinuousLinearMap.inr ℝ E₁ E₂) v₀ :=
      hasFDerivAt_prodMk_right u₀ v₀
    have s1 : (fun v => dir I f V (Φ (u₀, v))) =ᶠ[𝓝 v₀]
        fun v => fderiv ℝ (f ∘ Φ) (u₀, v) (a, 0) := by
      filter_upwards [h1, c1.eventually hd] with v hv hv'
      rw [hv', hv]; rfl
    have s2 : HasFDerivAt (fun v => fderiv ℝ (f ∘ Φ) (u₀, v) (a, 0))
        (((ContinuousLinearMap.apply ℝ E ((a, 0) : E₁ × E₂)).comp
          (fderiv ℝ (fderiv ℝ (f ∘ Φ)) (u₀, v₀))).comp (ContinuousLinearMap.inr ℝ E₁ E₂)) v₀ :=
      ((ContinuousLinearMap.apply ℝ E ((a, 0) : E₁ × E₂)).hasFDerivAt.comp (u₀, v₀)
        hF1.hasFDerivAt).comp v₀ d1
    have s3 := mfderiv_comp (I := 𝓘(ℝ, E₂)) (I' := I) (I'' := 𝓘(ℝ, E)) v₀
      (g := dir I f V) (f := fun v => Φ (u₀, v)) (dir_mdifferentiableAt hf hV)
      (hΦ1.comp v₀ d1.differentiableAt.mdifferentiableAt)
    have s4 := mfderiv_comp (I := 𝓘(ℝ, E₂)) (I' := 𝓘(ℝ, E₁ × E₂)) (I'' := I) v₀
      (g := Φ) (f := fun v => (u₀, v)) hΦ1 d1.differentiableAt.mdifferentiableAt
    have s5 : mfderiv 𝓘(ℝ, E₂) 𝓘(ℝ, E) (dir I f V ∘ fun v => Φ (u₀, v)) v₀ b =
        fderiv ℝ (fderiv ℝ (f ∘ Φ)) (u₀, v₀) (0, b) (a, 0) := by
      rw [mfderiv_eq_fderiv]
      exact congrArg (fun T : E₂ →L[ℝ] E => T b) (s1.fderiv_eq.trans s2.fderiv)
    have s6 : mfderiv 𝓘(ℝ, E₂) I (fun v => Φ (u₀, v)) v₀ b = W x₀ := by
      refine (congrArg (fun T : E₂ →L[ℝ] E => T b) s4).trans (Eq.trans ?_ h2.self_of_nhds)
      rw [mfderiv_eq_fderiv, d1.fderiv]; rfl
    refine Eq.trans ?_ s5
    refine Eq.trans ?_ (congrArg (fun T : E₂ →L[ℝ] E => T b) s3).symm
    exact congrArg (mfderiv I 𝓘(ℝ, E) (dir I f V) x₀) s6.symm
  have k2 : dir I (dir I f W) V x₀ = fderiv ℝ (fderiv ℝ (f ∘ Φ)) (u₀, v₀) (a, 0) (0, b) := by
    have d1 : HasFDerivAt (fun u : E₁ => (u, v₀)) (ContinuousLinearMap.inl ℝ E₁ E₂) u₀ :=
      hasFDerivAt_prodMk_left u₀ v₀
    have s1 : (fun u => dir I f W (Φ (u, v₀))) =ᶠ[𝓝 u₀]
        fun u => fderiv ℝ (f ∘ Φ) (u, v₀) (0, b) := by
      filter_upwards [h2, c2.eventually hd] with v hv hv'
      rw [hv', hv]; rfl
    have s2 : HasFDerivAt (fun u => fderiv ℝ (f ∘ Φ) (u, v₀) (0, b))
        (((ContinuousLinearMap.apply ℝ E ((0, b) : E₁ × E₂)).comp
          (fderiv ℝ (fderiv ℝ (f ∘ Φ)) (u₀, v₀))).comp (ContinuousLinearMap.inl ℝ E₁ E₂)) u₀ :=
      HasFDerivAt.comp (g := fun z => fderiv ℝ (f ∘ Φ) z (0, b)) u₀
        ((ContinuousLinearMap.apply ℝ E ((0, b) : E₁ × E₂)).hasFDerivAt.comp (u₀, v₀)
          hF1.hasFDerivAt) d1
    have s3 := mfderiv_comp (I := 𝓘(ℝ, E₁)) (I' := I) (I'' := 𝓘(ℝ, E)) u₀
      (g := dir I f W) (f := fun u => Φ (u, v₀)) (dir_mdifferentiableAt hf hW)
      (hΦ1.comp u₀ d1.differentiableAt.mdifferentiableAt)
    have s4 := mfderiv_comp (I := 𝓘(ℝ, E₁)) (I' := 𝓘(ℝ, E₁ × E₂)) (I'' := I) u₀
      (g := Φ) (f := fun u => (u, v₀)) hΦ1 d1.differentiableAt.mdifferentiableAt
    have s5 : mfderiv 𝓘(ℝ, E₁) 𝓘(ℝ, E) (dir I f W ∘ fun u => Φ (u, v₀)) u₀ a =
        fderiv ℝ (fderiv ℝ (f ∘ Φ)) (u₀, v₀) (a, 0) (0, b) := by
      rw [mfderiv_eq_fderiv]
      exact congrArg (fun T : E₁ →L[ℝ] E => T a) (s1.fderiv_eq.trans s2.fderiv)
    have s6 : mfderiv 𝓘(ℝ, E₁) I (fun u => Φ (u, v₀)) u₀ a = V x₀ := by
      refine (congrArg (fun T : E₁ →L[ℝ] E => T a) s4).trans (Eq.trans ?_ h1.self_of_nhds)
      rw [mfderiv_eq_fderiv, d1.fderiv]; rfl
    refine Eq.trans ?_ s5
    refine Eq.trans ?_ (congrArg (fun T : E₁ →L[ℝ] E => T a) s3).symm
    exact congrArg (mfderiv I 𝓘(ℝ, E) (dir I f W) x₀) s6.symm
  refine eq_of_chart ?_
  have h3 := mfderiv_mlieBracket hf hV hW
  rw [k1, k2, (hF.isSymmSndFDerivAt (by simp)).eq, sub_self] at h3
  exact h3.trans (map_zero _).symm

end FothLeitner2003.VectorFields
