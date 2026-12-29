import QOU.Transcendental.MathlibExt.MfderivEqFderiv
import QOU.Transcendental.MathlibExt.ManifoldForms
import QOU.Transcendental.MathlibExt.ManifoldForms.ManifoldFormExtDerivModelSpace
import QOU.Core.AlternatingFormPullback

/-!
# Differential forms on manifolds: pullback along maps, naturality of `d`, wedge product

Builds on `QOU.Transcendental.MathlibExt.ManifoldForms` (pointwise forms `ManifoldForm I M F k`,
chart representations `inChart`, the exterior derivative `ManifoldForm.extDeriv`). That file
lists "no pullback of manifold forms along smooth maps `M → N`, no wedge product" as not built;
this file builds both. It is the generic layer for volume and contact forms on manifolds
(beans qou-jvua, qou-vspi); it does not define any particular form, nor integration.

Archimedean step: T3 `extDeriv_pullback_eqOn`   naturality of `d` on manifolds (geometric step:
the chain rule for `mfderiv` and the normed-space naturality `ManifoldForms.extDeriv_pullback`,
transported through charts).

## Algebraic side (in Core)

Everything except naturality of `d` is algebra over a commutative ring and lives in
`QOU.Core.AlternatingFormPullback` (with `QOU.Core.AlternatingDomCoprodComp`): pullback of a family
of (continuous) alternating forms along `f` and a fibrewise linear family `D x`, functoriality
given the chain rule as a hypothesis, linearity, the wedge product and its naturality. Here those
are instantiated with `D = mfderiv I J f`, by definition:

* `ManifoldForm.pullback f ω = cpullback f (mfderiv I J f) ω`, so
  `(f^* ω) x v = ω (f x) (mfderiv I J f x ∘ v)` is `cpullback_apply`.
* Functoriality: `id^* ω = ω` is `cpullback_id _ (fun _ ↦ mfderiv_id) ω`;
  `(g ∘ f)^* = f^* ∘ g^*` for `MDifferentiable` `f`, `g` is
  `cpullback_comp f g _ _ _ ω (fun x ↦ mfderiv_comp x (hg (f x)) (hf x))` (the chain rule
  `mfderiv_comp` is the only analytic input), pointwise `cpullback_comp_apply`.
* Linearity: `ManifoldForm.pullbackₗ f = cpullbackₗ f (mfderiv I J f)`.
* Wedge: `ManifoldForms.wedge a b` is the continuous lift of the algebraic
  `QOU.Core.AlternatingFormPullback.wedge` (underlying alternating map equal by `rfl`; its
  continuity is proved in the definition). Hence `f^* (ω ∧ η) = f^* ω ∧ f^* η` for every `f`
  (`ManifoldForm.wedge`) is `cpullback_wedge (fun _ ↦ wedge (E := E)) (fun _ _ _ ↦ rfl)
  (fun _ ↦ wedge (E := E')) (fun _ _ _ ↦ rfl) f (mfderiv I J f) ω η`, and the chart representation of a
  wedge is the wedge of chart representations by `cwedge_compContinuousLinearMap`.

## The archimedean step

`extDeriv_pullback_eqOn`: for `f : M → N` of class `C^r` (`minSmoothness 𝕜 2 ≤ r`) at every point
of a set `S`, between boundaryless `C^r` manifolds, and a form `ω` whose chart representation at
`f x` is differentiable at `f x` for `x ∈ S`, `d (f^* ω) = f^* (d ω)` on `S`. At a point:
`S = {x}`. Globally: `S = univ`, then `funext`; for a `C^s` form (`ω.IsSmoothForm s`, `1 ≤ s`) the
differentiability hypothesis is `((hω (f x)).differentiableOn hs).differentiableAt
((isOpen_extChartAt_target (f x)).mem_nhds (mem_extChartAt_target (f x)))`, as in
`ManifoldForm.extDeriv_add`. The proof transports the normed-space naturality through the chart
formula (`(f^* ω)` in the chart at `x` is the normed-space pullback of `ω` in the chart at `f x`
along `φ_{f x} ∘ f ∘ φ_x⁻¹`, near `φ_x x`), proved inside it.

## What is NOT built

* The Leibniz rule `d (ω ∧ η) = dω ∧ η + (-1)^m ω ∧ dη`, graded (anti)commutativity and
  associativity of `wedge`, and a norm bound for `wedge`.
* The wedge of two vector-valued forms (only scalar `∧` `F`-valued).
* `IsSmoothForm` of a pullback (`f^* ω` is `C^m` when `f` is `C^{m+1}` and `ω` is `C^m`).
* Manifolds with boundary/corners (`I.Boundaryless`, `J.Boundaryless` are assumed for
  naturality), the bundled vector-bundle picture, integration, Stokes.
-/

open Filter ContinuousAlternatingMap Set QOU.Core.AlternatingFormPullback
open scoped Topology Manifold

namespace ManifoldForms

variable {𝕜 E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners 𝕜 E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  {H' : Type*} [TopologicalSpace H'] {J : ModelWithCorners 𝕜 E' H'}
  {N : Type*} [TopologicalSpace N] [ChartedSpace H' N]

set_option backward.isDefEq.respectTransparency false in
/-- The exterior (wedge) product `a ∧ b` of a scalar-valued continuous alternating `m`-map and
an `F`-valued continuous alternating `n`-map: the algebraic `QOU.Core.AlternatingFormPullback.wedge`
(Mathlib's shuffle sum `AlternatingMap.domCoprod`, `𝕜 ⊗ F ≃ F`, `Fin m ⊕ Fin n ≃ Fin (m + n)`),
which is continuous: each shuffle summand is a signed product of `a` and `b` evaluated on
coordinates. No `1/(m! n!)` normalisation is involved. -/
noncomputable def wedge {m n : ℕ} (a : E [⋀^Fin m]→L[𝕜] 𝕜) (b : E [⋀^Fin n]→L[𝕜] F) :
    E [⋀^Fin (m + n)]→L[𝕜] F :=
  { QOU.Core.AlternatingFormPullback.wedge a.toAlternatingMap b.toAlternatingMap with
    cont := by
      have h : ⇑(QOU.Core.AlternatingDomCoprodComp.lidDomCoprod a.toAlternatingMap
          b.toAlternatingMap) = fun v ↦
          ∑ σ : Equiv.Perm.ModSumCongr (Fin m) (Fin n), TensorProduct.lid 𝕜 F
            (AlternatingMap.domCoprod.summand a.toAlternatingMap b.toAlternatingMap σ v) := by
        funext v
        simp [QOU.Core.AlternatingDomCoprodComp.lidDomCoprod, AlternatingMap.domCoprod_apply,
          MultilinearMap.sum_apply]
      have hc : Continuous (QOU.Core.AlternatingDomCoprodComp.lidDomCoprod a.toAlternatingMap
          b.toAlternatingMap) := by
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
            MultilinearMap.domCoprod_apply, Units.smul_def, MultilinearMap.smul_apply,
            TensorProduct.lid_tmul, map_zsmul]
      exact hc.comp (continuous_pi fun _ ↦ continuous_apply _) }

namespace ManifoldForm

variable {k : ℕ}

/-- Pullback of a manifold form along a map `f : M → N`:
`(f^* ω) x = (ω (f x)) ∘ (D f x)`, with `D f x = mfderiv I J f x`; the Core pullback of a family
of continuous alternating forms (`QOU.Core.AlternatingFormPullback.cpullback`). -/
noncomputable abbrev pullback (f : M → N) (ω : ManifoldForm J N F k) : ManifoldForm I M F k :=
  cpullback f (mfderiv I J f) ω

/-- Pullback along `f` as a `𝕜`-linear map. -/
noncomputable def pullbackₗ (f : M → N) : ManifoldForm J N F k →ₗ[𝕜] ManifoldForm I M F k :=
  cpullbackₗ f (mfderiv I J f)

/-- The pointwise wedge product of a scalar `m`-form and an `F`-valued `n`-form on `M`. -/
noncomputable def wedge {m n : ℕ} (ω : ManifoldForm I M 𝕜 m) (η : ManifoldForm I M F n) :
    ManifoldForm I M F (m + n) :=
  fun x ↦ ManifoldForms.wedge (E := E) (ω x) (η x)

variable [I.Boundaryless] [J.Boundaryless]

set_option backward.isDefEq.respectTransparency false in
/-- **Naturality of `d` on manifolds.** For `f : M → N` of class `C^r` (`minSmoothness 𝕜 2 ≤ r`)
at every point of `S`, between boundaryless `C^r` manifolds, and a form `ω` on `N` whose chart
representation at `f x` is differentiable at `f x` for every `x ∈ S`,
`d (f^* ω) = f^* (d ω)` on `S`. At a point: `S = {x}`; globally: `S = univ`. -/
theorem extDeriv_pullback_eqOn {r : WithTop ℕ∞} [IsManifold I r M] [IsManifold J r N]
    (hr : minSmoothness 𝕜 2 ≤ r) {f : M → N} {S : Set M}
    (hf : ∀ x ∈ S, ContMDiffAt I J r f x) (ω : ManifoldForm J N F k)
    (hω : ∀ x ∈ S, DifferentiableAt 𝕜 (ω.inChart (f x)) (extChartAt J (f x) (f x))) :
    ∀ x ∈ S, (pullback (I := I) f ω).extDeriv x = pullback (I := I) f ω.extDeriv x := by
  intro x hxS
  have hf := hf x hxS
  have hω := hω x hxS
  have h1r : (1 : WithTop ℕ∞) ≤ r :=
    ((by norm_num : (1 : WithTop ℕ∞) ≤ 2)).trans (le_minSmoothness.trans hr)
  have : IsManifold I 1 M := IsManifold.of_le (n := r) h1r
  have : IsManifold J 1 N := IsManifold.of_le (n := r) h1r
  set φ := extChartAt I x with hφ
  set ψ := extChartAt J (f x) with hψ
  set τ := ψ ∘ f ∘ φ.symm with hτ
  have hφx : φ.symm (φ x) = x := extChartAt_to_inv x
  -- the derivative of the coordinate representation `τ` is the composite of manifold derivatives
  have hchart : ∀ {y : E}, y ∈ φ.target → f (φ.symm y) ∈ ψ.source →
      MDifferentiableAt I J f (φ.symm y) →
      fderiv 𝕜 τ y = (mfderiv J 𝓘(𝕜, E') ψ (f (φ.symm y))).comp
        ((mfderiv I J f (φ.symm y)).comp (mfderiv 𝓘(𝕜, E) I φ.symm y)) := by
    intro y hy _ hfy
    have hsymm : MDifferentiableAt 𝓘(𝕜, E) I φ.symm y := by
      have h := mdifferentiableWithinAt_extChartAt_symm hy
      rwa [ModelWithCorners.Boundaryless.range_eq_univ, mdifferentiableWithinAt_univ] at h
    have hψd : MDifferentiableAt J 𝓘(𝕜, E') ψ (f (φ.symm y)) :=
      mdifferentiableAt_extChartAt (by rwa [← extChartAt_source (I := J)])
    have e := mfderiv_comp y hψd (hfy.comp y hsymm)
    rw [mfderiv_comp y hfy hsymm] at e
    simp only [Function.comp_apply] at e
    rw [← e, mfderiv_eq_fderiv]
    rfl
  -- `f` is differentiable near `x` and maps a neighbourhood of `x` into the chart at `f x`
  have hfd : ∀ᶠ x' in 𝓝 x, MDifferentiableAt I J f x' :=
    ((contMDiffAt_iff_contMDiffAt_nhds (n := 1) (by decide)).1 (hf.of_le h1r)).mono
      fun _ h ↦ h.mdifferentiableAt one_ne_zero
  have hfs : ∀ᶠ x' in 𝓝 x, f x' ∈ ψ.source :=
    hf.continuousAt.preimage_mem_nhds
      ((isOpen_extChartAt_source (f x)).mem_nhds (mem_extChartAt_source (f x)))
  have hT : Tendsto φ.symm (𝓝 (φ x)) (𝓝 x) := by
    have h := (continuousAt_extChartAt_symm (I := I) x).tendsto
    rwa [extChartAt_to_inv] at h
  -- chart formula: near `φ x`, `(f^* ω)` in the chart at `x` is the normed-space pullback of
  -- `ω` in the chart at `f x` along `τ`
  have hev : (pullback (I := I) f ω).inChart x =ᶠ[𝓝 (φ x)]
      ManifoldForms.pullback τ (ω.inChart (f x)) := by
    filter_upwards [(isOpen_extChartAt_target x).mem_nhds (mem_extChartAt_target x),
      hT.eventually hfd, hT.eventually hfs] with y hy hyd hys
    set p := φ.symm y with hp
    have hD := hchart hy hys hyd
    have hBC := mfderivWithin_extChartAt_symm_comp_mfderiv_extChartAt' (I := J) (x := f x) hys
    rw [mfderivWithin_range_eq] at hBC
    have hpt : ψ.symm (ψ (f p)) = f p := ψ.left_inv hys
    have hω' : (ω (ψ.symm (ψ (f p))) : E' [⋀^Fin k]→L[𝕜] F) = ω (f p) := by rw [hpt]
    ext w
    simp only [inChart, ManifoldForms.pullback_apply, compContinuousLinearMap_apply, hD]
    change ω (f p) _ = ω (ψ.symm (ψ (f p))) _
    rw [hω']
    congr 1
    funext i
    exact (DFunLike.congr_fun hBC _).symm
  have hτc : ContDiffAt 𝕜 r τ (φ x) := by
    have h := (contMDiffAt_iff.1 hf).2
    rwa [ModelWithCorners.Boundaryless.range_eq_univ, contDiffWithinAt_univ] at h
  have hτx : τ (φ x) = ψ (f x) := by simp only [hτ, Function.comp_apply, hφx]
  have key := extDeriv_eq_pullback_of_eventuallyEq hev hτc hr (by rw [hτx]; exact hω)
  have hD := hchart (mem_extChartAt_target x)
    (by rw [hφx]; exact mem_extChartAt_source (f x)) (by rw [hφx]; exact hfd.self_of_nhds)
  have hBC := mfderivWithin_extChartAt_symm_comp_mfderiv_extChartAt' (I := I) (x := x)
    (mem_extChartAt_source x)
  rw [mfderivWithin_range_eq] at hBC
  ext v
  rw [extDeriv_apply, key, ManifoldForms.pullback_apply, cpullback_apply, extDeriv_apply, hτx]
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

end ManifoldForm
end ManifoldForms

-- Ref: [leitner2026] standard: Lee, Introduction to Smooth Manifolds, 2nd ed., Ch. 14 (pullback of forms along smooth maps, naturality of d, wedge product)
