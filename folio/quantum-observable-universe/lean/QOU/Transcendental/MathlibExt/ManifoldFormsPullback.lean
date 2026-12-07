import QOU.Transcendental.MathlibExt.ManifoldForms
import QOU.Core.AlternatingDomCoprodComp

/-!
# Differential forms on manifolds: pullback along maps, naturality of `d`, wedge product

Builds on `QOU.Transcendental.MathlibExt.ManifoldForms` (pointwise forms `ManifoldForm I M F k`,
chart representations `inChart`, the exterior derivative `ManifoldForm.extDeriv`). That file
lists "no pullback of manifold forms along smooth maps `M → N`, no wedge product" as not built;
this file builds both. It is the generic layer for volume and contact forms on manifolds
(beans qou-jvua, qou-vspi); it does not define any particular form, nor integration.

## What is built (all sorry-free, axioms `propext, Classical.choice, Quot.sound`)

* `ManifoldForm.pullback f ω` for `f : M → N`:
  `(f^* ω) x = (ω (f x)).compContinuousLinearMap (mfderiv I J f x)`.
* Functoriality: `pullback_id` (`id^* ω = ω`), `pullback_comp_apply` / `pullback_comp`
  (`(g ∘ f)^* = f^* ∘ g^*` for `MDifferentiable` `f`, `g`).
* Linearity: `pullback_add`, `pullback_smul`, `pullback_zero`, bundled as `pullbackₗ`.
* Chart formula (boundaryless, `C¹` manifolds): `fderiv_chartRep` (the derivative of
  `φ_{y₀} ∘ f ∘ φ_{x₀}⁻¹` is the composite of manifold derivatives), `inChart_pullback`
  (`(f^* ω).inChart x₀ y = pullback (φ_{y₀} ∘ f ∘ φ_{x₀}⁻¹) (ω.inChart y₀) y` wherever `f` is
  differentiable and maps into the chart at `y₀`), and `inChart_pullback_eventuallyEq` (the germ
  version at `extChartAt I x₀ x₀` along `writtenInExtChartAt I J x₀ f`).
* **Naturality of `d` on manifolds**: `extDeriv_pullback_apply` (pointwise: `f` `C^r` at `x`,
  `minSmoothness 𝕜 2 ≤ r`, `ω.inChart (f x)` differentiable at `f x`) and `extDeriv_pullback`
  (global: `f` `C^r`, `ω` a `C^s` form with `1 ≤ s`): `d (f^* ω) = f^* (d ω)`.
* Wedge product: `ManifoldForms.wedge a b` of a scalar continuous alternating `m`-map and an
  `F`-valued `n`-map (Mathlib's shuffle-sum `AlternatingMap.domCoprod`, values via
  `𝕜 ⊗ F ≃ F`, indices via `Fin m ⊕ Fin n ≃ Fin (m + n)`), continuity proved here;
  `wedge_compContinuousLinearMap` (naturality under precomposition, from the algebraic
  `QOU.Core.AlternatingDomCoprodComp.lidDomCoprod_compLinearMap` over a commutative ring);
  `ManifoldForm.wedge` (pointwise), `pullback_wedge` (`f^* (ω ∧ η) = f^* ω ∧ f^* η`, for every
  `f`), `inChart_wedge`.

## What is NOT built

* The Leibniz rule `d (ω ∧ η) = dω ∧ η + (-1)^m ω ∧ dη`, graded (anti)commutativity and
  associativity of `wedge`, bilinearity lemmas for `wedge`, and a norm bound for `wedge`.
* The wedge of two vector-valued forms (only scalar `∧` `F`-valued).
* `IsSmoothForm` of a pullback (`f^* ω` is `C^m` when `f` is `C^{m+1}` and `ω` is `C^m`).
* Manifolds with boundary/corners (`I.Boundaryless`, `J.Boundaryless` are assumed for the
  chart formula and naturality), the bundled vector-bundle picture, integration, Stokes.
-/

open Filter ContinuousAlternatingMap Set
open scoped Topology Manifold

namespace ManifoldForms

variable {𝕜 E E' E'' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  [NormedAddCommGroup E''] [NormedSpace 𝕜 E'']
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners 𝕜 E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  {H' : Type*} [TopologicalSpace H'] {J : ModelWithCorners 𝕜 E' H'}
  {N : Type*} [TopologicalSpace N] [ChartedSpace H' N]
  {H'' : Type*} [TopologicalSpace H''] {K : ModelWithCorners 𝕜 E'' H''}
  {P : Type*} [TopologicalSpace P] [ChartedSpace H'' P]

/-! ### The wedge product of continuous alternating maps -/

section Wedge

open QOU.Core.AlternatingDomCoprodComp

theorem continuous_lidDomCoprod {m n : ℕ} (a : E [⋀^Fin m]→L[𝕜] 𝕜) (b : E [⋀^Fin n]→L[𝕜] F) :
    Continuous (lidDomCoprod a.toAlternatingMap b.toAlternatingMap) := by
  have h : ⇑(lidDomCoprod a.toAlternatingMap b.toAlternatingMap) = fun v ↦
      ∑ σ : Equiv.Perm.ModSumCongr (Fin m) (Fin n), TensorProduct.lid 𝕜 F
        (AlternatingMap.domCoprod.summand a.toAlternatingMap b.toAlternatingMap σ v) := by
    funext v
    simp [lidDomCoprod, AlternatingMap.domCoprod_apply, MultilinearMap.sum_apply]
  rw [h]
  refine continuous_finset_sum _ fun σ _ ↦ ?_
  induction σ using Quotient.inductionOn' with
  | h σ =>
    have hc : ∀ (ι : Type) (g : ι → Fin m ⊕ Fin n),
        Continuous fun v : Fin m ⊕ Fin n → E ↦ fun i ↦ v (σ (g i)) :=
      fun _ _ ↦ continuous_pi fun _ ↦ continuous_apply _
    have hab := (a.cont.comp (hc _ Sum.inl)).smul (b.cont.comp (hc _ Sum.inr))
    refine (hab.const_smul ((Equiv.Perm.sign σ : ℤ))).congr fun v ↦ ?_
    simp [AlternatingMap.domCoprod.summand_mk'', MultilinearMap.domDomCongr_apply,
      MultilinearMap.domCoprod_apply, Units.smul_def]

/-- The exterior (wedge) product `a ∧ b` of a scalar-valued continuous alternating `m`-map and
an `F`-valued continuous alternating `n`-map: Mathlib's `AlternatingMap.domCoprod` (a signed
sum over `(m, n)`-shuffles), with `𝕜 ⊗ F ≃ F` on values and `Fin m ⊕ Fin n ≃ Fin (m + n)` on
indices. No `1/(m! n!)` normalisation is involved: the sum is over shuffles. -/
noncomputable def wedge {m n : ℕ} (a : E [⋀^Fin m]→L[𝕜] 𝕜) (b : E [⋀^Fin n]→L[𝕜] F) :
    E [⋀^Fin (m + n)]→L[𝕜] F :=
  { (lidDomCoprod a.toAlternatingMap b.toAlternatingMap).domDomCongr finSumFinEquiv with
    cont := (continuous_lidDomCoprod a b).comp
      (continuous_pi fun _ ↦ continuous_apply _) }

theorem wedge_apply {m n : ℕ} (a : E [⋀^Fin m]→L[𝕜] 𝕜) (b : E [⋀^Fin n]→L[𝕜] F)
    (v : Fin (m + n) → E) :
    wedge a b v = lidDomCoprod a.toAlternatingMap b.toAlternatingMap (v ∘ finSumFinEquiv) :=
  rfl

/-- **The wedge product is natural**: `(L^* a) ∧ (L^* b) = L^* (a ∧ b)`. -/
theorem wedge_compContinuousLinearMap {m n : ℕ} (a : E' [⋀^Fin m]→L[𝕜] 𝕜)
    (b : E' [⋀^Fin n]→L[𝕜] F) (L : E →L[𝕜] E') :
    wedge (a.compContinuousLinearMap L) (b.compContinuousLinearMap L) =
      (wedge a b).compContinuousLinearMap L := by
  ext v
  rw [wedge_apply, compContinuousLinearMap_apply, wedge_apply]
  exact DFunLike.congr_fun (lidDomCoprod_compLinearMap a.toAlternatingMap b.toAlternatingMap
    L.toLinearMap) (v ∘ finSumFinEquiv)

end Wedge

namespace ManifoldForm

variable {k : ℕ}

/-- Pullback of a manifold form along a map `f : M → N`:
`(f^* ω) x = (ω (f x)) ∘ (D f x)`, with `D f x = mfderiv I J f x`. -/
noncomputable def pullback (f : M → N) (ω : ManifoldForm J N F k) : ManifoldForm I M F k :=
  fun x ↦ (ω (f x)).compContinuousLinearMap (mfderiv I J f x)

theorem pullback_apply (f : M → N) (ω : ManifoldForm J N F k) (x : M)
    (v : Fin k → TangentSpace I x) :
    pullback (I := I) f ω x v = ω (f x) (fun i ↦ mfderiv I J f x (v i)) := rfl

/-! ### Functoriality and linearity -/

/-- `id^* ω = ω`. -/
theorem pullback_id (ω : ManifoldForm I M F k) : pullback (I := I) id ω = ω := by
  funext x
  ext v
  simp [pullback_apply, mfderiv_id]

/-- `(g ∘ f)^* ω = f^* (g^* ω)` at `x`, for `f` differentiable at `x` and `g` at `f x`. -/
theorem pullback_comp_apply {f : M → N} {g : N → P} (ω : ManifoldForm K P F k) {x : M}
    (hg : MDifferentiableAt J K g (f x)) (hf : MDifferentiableAt I J f x) :
    pullback (I := I) (g ∘ f) ω x = pullback (I := I) f (pullback (I := J) g ω) x := by
  ext v
  simp only [pullback_apply, mfderiv_comp x hg hf]
  rfl

/-- `(g ∘ f)^* = f^* ∘ g^*` for differentiable `f` and `g`. -/
theorem pullback_comp {f : M → N} {g : N → P} (ω : ManifoldForm K P F k)
    (hg : MDifferentiable J K g) (hf : MDifferentiable I J f) :
    pullback (I := I) (g ∘ f) ω = pullback (I := I) f (pullback (I := J) g ω) :=
  funext fun x ↦ pullback_comp_apply ω (hg (f x)) (hf x)

theorem pullback_add (f : M → N) (ω₁ ω₂ : ManifoldForm J N F k) :
    pullback (I := I) f (ω₁ + ω₂) = pullback (I := I) f ω₁ + pullback (I := I) f ω₂ := by
  funext x; ext v; rfl

theorem pullback_smul (f : M → N) (c : 𝕜) (ω : ManifoldForm J N F k) :
    pullback (I := I) f (c • ω) = c • pullback (I := I) f ω := by
  funext x; ext v; rfl

theorem pullback_zero (f : M → N) : pullback (I := I) f (0 : ManifoldForm J N F k) = 0 := by
  funext x; ext v; rfl

/-- Pullback along `f` as a `𝕜`-linear map. -/
noncomputable def pullbackₗ (f : M → N) : ManifoldForm J N F k →ₗ[𝕜] ManifoldForm I M F k where
  toFun := pullback f
  map_add' := pullback_add f
  map_smul' c ω := pullback_smul f c ω

/-! ### The chart formula -/

section Chart

variable [I.Boundaryless] [J.Boundaryless] [IsManifold I 1 M] [IsManifold J 1 N]

omit [J.Boundaryless] in
/-- The derivative of the coordinate representation `τ = φ_{y₀} ∘ f ∘ φ_{x₀}⁻¹` of `f` is the
composite of the manifold derivatives. -/
theorem fderiv_chartRep {f : M → N} (x₀ : M) (y₀ : N) {y : E}
    (hy : y ∈ (extChartAt I x₀).target)
    (hfy : f ((extChartAt I x₀).symm y) ∈ (extChartAt J y₀).source)
    (hf : MDifferentiableAt I J f ((extChartAt I x₀).symm y)) :
    fderiv 𝕜 (extChartAt J y₀ ∘ f ∘ (extChartAt I x₀).symm) y =
      (mfderiv J 𝓘(𝕜, E') (extChartAt J y₀) (f ((extChartAt I x₀).symm y))).comp
        ((mfderiv I J f ((extChartAt I x₀).symm y)).comp
          (mfderiv 𝓘(𝕜, E) I (extChartAt I x₀).symm y)) := by
  have hsymm : MDifferentiableAt 𝓘(𝕜, E) I (extChartAt I x₀).symm y := by
    have h := mdifferentiableWithinAt_extChartAt_symm hy
    rwa [ModelWithCorners.Boundaryless.range_eq_univ, mdifferentiableWithinAt_univ] at h
  have hψ : MDifferentiableAt J 𝓘(𝕜, E') (extChartAt J y₀) (f ((extChartAt I x₀).symm y)) :=
    mdifferentiableAt_extChartAt (by rwa [← extChartAt_source (I := J)])
  rw [← mfderiv_eq_fderiv, mfderiv_comp y hψ (hf.comp y hsymm), mfderiv_comp y hf hsymm]
  rfl

/-- **Chart formula for the pullback.** In the chart at `x₀` on `M` and the chart at `y₀` on
`N`, the local representation of `f^* ω` is the normed-space pullback of the local
representation of `ω` along the coordinate representation `φ_{y₀} ∘ f ∘ φ_{x₀}⁻¹` of `f`,
at every point of the chart target that `f` maps into the chart at `y₀` and where `f` is
differentiable. -/
theorem inChart_pullback {f : M → N} (ω : ManifoldForm J N F k) (x₀ : M) (y₀ : N) {y : E}
    (hy : y ∈ (extChartAt I x₀).target)
    (hfy : f ((extChartAt I x₀).symm y) ∈ (extChartAt J y₀).source)
    (hf : MDifferentiableAt I J f ((extChartAt I x₀).symm y)) :
    (pullback (I := I) f ω).inChart x₀ y =
      ManifoldForms.pullback (extChartAt J y₀ ∘ f ∘ (extChartAt I x₀).symm)
        (ω.inChart y₀) y := by
  set p := (extChartAt I x₀).symm y with hp
  have hD := fderiv_chartRep (I := I) (J := J) x₀ y₀ hy hfy hf
  have hBC := mfderivWithin_extChartAt_symm_comp_mfderiv_extChartAt' (I := J) (x := y₀) hfy
  rw [mfderivWithin_range_eq] at hBC
  have hpt : (extChartAt J y₀).symm (extChartAt J y₀ (f p)) = f p :=
    (extChartAt J y₀).left_inv hfy
  have hω : (ω ((extChartAt J y₀).symm (extChartAt J y₀ (f p))) : E' [⋀^Fin k]→L[𝕜] F) =
      ω (f p) := by rw [hpt]
  ext w
  simp only [inChart, ManifoldForms.pullback_apply, compContinuousLinearMap_apply, hD]
  change ω (f p) _ = ω ((extChartAt J y₀).symm (extChartAt J y₀ (f p))) _
  rw [hω]
  congr 1
  funext i
  exact (DFunLike.congr_fun hBC _).symm

/-- The chart formula as an equality of germs: near `extChartAt I x₀ x₀`, the chart-`x₀`
representation of `f^* ω` is the normed-space pullback of the chart-`f x₀` representation of `ω`
along `writtenInExtChartAt I J x₀ f`, for `f` continuous at `x₀` and differentiable near `x₀`. -/
theorem inChart_pullback_eventuallyEq {f : M → N} (ω : ManifoldForm J N F k) (x₀ : M)
    (hfc : ContinuousAt f x₀) (hfd : ∀ᶠ x' in 𝓝 x₀, MDifferentiableAt I J f x') :
    (pullback (I := I) f ω).inChart x₀ =ᶠ[𝓝 (extChartAt I x₀ x₀)]
      ManifoldForms.pullback (writtenInExtChartAt I J x₀ f) (ω.inChart (f x₀)) := by
  have hfs : ∀ᶠ x' in 𝓝 x₀, f x' ∈ (extChartAt J (f x₀)).source :=
    hfc.preimage_mem_nhds
      ((isOpen_extChartAt_source (f x₀)).mem_nhds (mem_extChartAt_source (f x₀)))
  have hT : Tendsto (extChartAt I x₀).symm (𝓝 (extChartAt I x₀ x₀)) (𝓝 x₀) := by
    have h := (continuousAt_extChartAt_symm (I := I) x₀).tendsto
    rwa [extChartAt_to_inv] at h
  filter_upwards [(isOpen_extChartAt_target x₀).mem_nhds (mem_extChartAt_target x₀),
    hT.eventually hfd, hT.eventually hfs] with y hy hyd hys
  exact inChart_pullback ω x₀ (f x₀) hy hys hyd

end Chart

/-! ### Naturality of `d` -/

section Naturality

variable [I.Boundaryless] [J.Boundaryless]

/-- **Naturality of `d` on manifolds** (pointwise). For `f : M → N` of class `C^r` at `x`
(`minSmoothness 𝕜 2 ≤ r`) between boundaryless `C^r` manifolds, and a form `ω` on `N` whose
chart representation at `f x` is differentiable at `f x`,
`d (f^* ω) = f^* (d ω)` at `x`. -/
theorem extDeriv_pullback_apply {r : WithTop ℕ∞} [IsManifold I r M] [IsManifold J r N]
    (hr : minSmoothness 𝕜 2 ≤ r) {f : M → N} {x : M} (hf : ContMDiffAt I J r f x)
    (ω : ManifoldForm J N F k)
    (hω : DifferentiableAt 𝕜 (ω.inChart (f x)) (extChartAt J (f x) (f x))) :
    (pullback (I := I) f ω).extDeriv x = pullback (I := I) f ω.extDeriv x := by
  have h1r : (1 : WithTop ℕ∞) ≤ r :=
    ((by norm_num : (1 : WithTop ℕ∞) ≤ 2)).trans (le_minSmoothness.trans hr)
  have : IsManifold I 1 M := IsManifold.of_le (n := r) h1r
  have : IsManifold J 1 N := IsManifold.of_le (n := r) h1r
  set φ := extChartAt I x with hφ
  set ψ := extChartAt J (f x) with hψ
  set τ := ψ ∘ f ∘ φ.symm with hτ
  have hφx : φ.symm (φ x) = x := extChartAt_to_inv x
  -- `f` is differentiable near `x` and maps a neighbourhood of `x` into the chart at `f x`
  have hfd : ∀ᶠ x' in 𝓝 x, MDifferentiableAt I J f x' :=
    ((contMDiffAt_iff_contMDiffAt_nhds (n := 1) (by decide)).1 (hf.of_le h1r)).mono
      fun _ h ↦ h.mdifferentiableAt le_rfl
  have hev : (pullback (I := I) f ω).inChart x =ᶠ[𝓝 (φ x)]
      ManifoldForms.pullback τ (ω.inChart (f x)) :=
    inChart_pullback_eventuallyEq ω x hf.continuousAt hfd
  have hτc : ContDiffAt 𝕜 r τ (φ x) := by
    have h := (contMDiffAt_iff.1 hf).2
    rwa [ModelWithCorners.Boundaryless.range_eq_univ, contDiffWithinAt_univ] at h
  have hτx : τ (φ x) = ψ (f x) := by simp only [hτ, Function.comp_apply, hφx]
  have key := extDeriv_eq_pullback_of_eventuallyEq hev hτc hr (by rw [hτx]; exact hω)
  have hD := fderiv_chartRep (I := I) (J := J) (f := f) x (f x) (mem_extChartAt_target x)
    (by rw [hφx]; exact mem_extChartAt_source (f x)) (by rw [hφx]; exact hfd.self_of_nhds)
  have hBC := mfderivWithin_extChartAt_symm_comp_mfderiv_extChartAt' (I := I) (x := x)
    (mem_extChartAt_source x)
  rw [mfderivWithin_range_eq] at hBC
  ext v
  rw [extDeriv_apply, key, ManifoldForms.pullback_apply, pullback_apply, extDeriv_apply, hτx]
  congr 1
  funext i
  rw [hD]
  change mfderiv J 𝓘(𝕜, E') ψ (f (φ.symm (φ x))) (mfderiv I J f (φ.symm (φ x))
    (mfderiv 𝓘(𝕜, E) I φ.symm (φ x) (mfderiv I 𝓘(𝕜, E) φ x (v i)))) = _
  have h3 : mfderiv 𝓘(𝕜, E) I φ.symm (φ x) (mfderiv I 𝓘(𝕜, E) φ x (v i)) = v i :=
    DFunLike.congr_fun hBC (v i)
  rw [h3]
  generalize hq : φ.symm (φ x) = q at *
  subst hφx
  rfl

/-- **Naturality of `d` on manifolds.** For a `C^r` map `f : M → N` between boundaryless `C^r`
manifolds (`minSmoothness 𝕜 2 ≤ r`) and a `C^s` form `ω` on `N` (`1 ≤ s`),
`d (f^* ω) = f^* (d ω)`. -/
theorem extDeriv_pullback {r s : WithTop ℕ∞} [IsManifold I r M] [IsManifold J r N]
    (hr : minSmoothness 𝕜 2 ≤ r) {f : M → N} (hf : ContMDiff I J r f)
    {ω : ManifoldForm J N F k} (hω : ω.IsSmoothForm s) (hs : 1 ≤ s) :
    (pullback (I := I) f ω).extDeriv = pullback (I := I) f ω.extDeriv := by
  funext x
  refine extDeriv_pullback_apply hr (hf x) ω ?_
  exact ((hω (f x)).differentiableOn hs).differentiableAt
    ((isOpen_extChartAt_target (f x)).mem_nhds (mem_extChartAt_target (f x)))

end Naturality

/-! ### The wedge product of manifold forms -/

section WedgeForms

/-- The pointwise wedge product of a scalar `m`-form and an `F`-valued `n`-form on `M`. -/
noncomputable def wedge {m n : ℕ} (ω : ManifoldForm I M 𝕜 m) (η : ManifoldForm I M F n) :
    ManifoldForm I M F (m + n) :=
  fun x ↦ ManifoldForms.wedge (E := E) (ω x) (η x)

/-- **Pullback commutes with the wedge product**: `f^* (ω ∧ η) = f^* ω ∧ f^* η`, for every map
`f` (no differentiability needed: both sides use the same `mfderiv`). -/
theorem pullback_wedge {m n : ℕ} (f : M → N) (ω : ManifoldForm J N 𝕜 m)
    (η : ManifoldForm J N F n) :
    pullback (I := I) f (wedge ω η) = wedge (pullback (I := I) f ω) (pullback (I := I) f η) := by
  funext x
  exact (ManifoldForms.wedge_compContinuousLinearMap (E := E) (E' := E') (ω (f x)) (η (f x))
    (mfderiv I J f x)).symm

/-- The chart representation of a wedge product is the wedge product of chart
representations. -/
theorem inChart_wedge {m n : ℕ} (ω : ManifoldForm I M 𝕜 m) (η : ManifoldForm I M F n)
    (x₀ : M) (y : E) :
    (wedge ω η).inChart x₀ y = ManifoldForms.wedge (ω.inChart x₀ y) (η.inChart x₀ y) :=
  (ManifoldForms.wedge_compContinuousLinearMap (E := E) (E' := E)
    (ω ((extChartAt I x₀).symm y)) (η ((extChartAt I x₀).symm y))
    (mfderiv 𝓘(𝕜, E) I (extChartAt I x₀).symm y)).symm

end WedgeForms

end ManifoldForm
end ManifoldForms

-- Ref: [leitner2026] standard: Lee, Introduction to Smooth Manifolds, 2nd ed., Ch. 14 (pullback of forms along smooth maps, naturality of d, wedge product)
