import QOU.Transcendental.MathlibExt.CompactSurface.Differential

/-!
# Holomorphic 1-forms as functions with bounded poles

`genus_eq_finrank`: the genus, defined as the dimension of the space of holomorphic 1-forms, is the
dimension of the space of the functions `h` for which `h dF` has no poles.

Archimedean step: T3 genus_eq_finrank
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

/-- The functions `h` for which `h dF` has no poles. -/
def dSpace (F : Mero X.X) : Submodule ℂ (Mero X.X) where
  carrier := {h | ∀ x, ∀ m : ℤ, meromorphicOrderAt (dF F x) (chartAt ℂ x x) = m →
    Near (ord x) (-m) h}
  zero_mem' := fun _ _ _ => .inl rfl
  add_mem' := fun h h' x m hm => Near.add (ord_mem x).1 (h x m hm) (h' x m hm)
  smul_mem' := fun c F h x m hm => by
    rw [Algebra.smul_def]
    exact Near.mul_left (ord_mem x).1 (Near.const (ord_mem x).1 (ord_mem x).2.2 c) (h x m hm)

/-- The coefficient of `h dF` in the chart at `x`. -/
noncomputable def prodF (F : Mero X.X) (h : merFun X.X) (x : X.X) (w : ℂ) : ℂ :=
  inChart (h : X.X → ℂ) x w * dF F x w

theorem prodF_meromorphic (F : Mero X.X) (h : merFun X.X) (x : X.X) {u : ℂ}
    (hu : u ∈ (chartAt ℂ x).target) : MeromorphicAt (prodF F h x) u :=
  (meromorphicAt_inChart h x hu).mul (dF_meromorphic F x hu)

theorem quotMap_mem {F : Mero X.X} (hF : F ∉ Set.range (algebraMap ℂ (Mero X.X)))
    (η : holomorphicForms X) : quotMap F η ∈ dSpace F := fun x m hm => by
  by_cases h0 : quotMap F η = 0
  · exact .inl h0
  refine .inr ?_
  have hx := mem_chart_target ℂ x
  set q : merFun X.X := ⟨quot F η.1, quot_mem F η.2⟩ with hq
  have h1 : ordAt (chartAt ℂ x) q x = (ord x (quotMap F η) : ℤ) := ordAt_eq_of_mk rfl h0 x
  have h2 : ∀ᶠ w in 𝓝[≠] (chartAt ℂ x x), prodF F q x w = coeff X η.1 x w := by
    filter_upwards [quot_eventually F η.1 x, dF_ne_zero hF x] with w h3 h4
    change quot F η.1 ((chartAt ℂ x).symm w) * _ = _
    rw [h3, div_mul_cancel₀ _ h4]
  have h3 := meromorphicOrderAt_congr h2
  have h4 := meromorphicOrderAt_mul (meromorphicAt_inChart q x hx) (dF_meromorphic F x hx)
  have h5 := (coeff_analytic η.2 x hx).meromorphicOrderAt_nonneg
  have h6 : meromorphicOrderAt (inChart (q : X.X → ℂ) x) (chartAt ℂ x x) =
    (ord x (quotMap F η) : ℤ) := h1
  rw [← h3] at h5
  change 0 ≤ meromorphicOrderAt (inChart (q : X.X → ℂ) x * dF F x) _ at h5
  rw [h4, h6, hm] at h5
  have : (0 : ℤ) ≤ ord x (quotMap F η) + m := by exact_mod_cast h5
  omega

section surjective

variable (F : Mero X.X) (h : merFun X.X)

/-- The value of `h dF` at the point, in its own chart. -/
noncomputable def formValue (y : X.X) : ℂ := limUnder (𝓝[≠] (chartAt ℂ y y)) (prodF F h y)

/-- The form `h dF`. -/
noncomputable def formOf (y : X.X) : TangentSpace 𝓘(ℂ) y →L[ℂ] ℂ :=
  (formValue F h y • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)

variable {F h} (hF : F ∉ Set.range (algebraMap ℂ (Mero X.X))) (hh : mk h ∈ dSpace F)
include hF hh

theorem prodF_tendsto (y : X.X) :
    Tendsto (prodF F h y) (𝓝[≠] (chartAt ℂ y y)) (𝓝 (formValue F h y)) := by
  have hy := mem_chart_target ℂ y
  refine tendsto_nhds_limUnder ((tendsto_nhds_iff_meromorphicOrderAt_nonneg
    (prodF_meromorphic F h y hy)).2 ?_)
  have h4 := meromorphicOrderAt_mul (meromorphicAt_inChart h y hy) (dF_meromorphic F y hy)
  change 0 ≤ meromorphicOrderAt (inChart (h : X.X → ℂ) y * dF F y) _
  obtain ⟨m, hm, -⟩ := order_dF hF y
  rw [h4, hm]
  by_cases h0 : mk h = 0
  · have : meromorphicOrderAt (inChart (h : X.X → ℂ) y) (chartAt ℂ y y) = ⊤ :=
      meromorphicOrderAt_eq_top_iff.2 ((eventually_coordinate (mem_chart_source ℂ y)
        (p := fun y => (h : X.X → ℂ) y = 0)).2 (mk_eq_zero.1 h0 y))
    rw [this]; simp
  · have h1 : meromorphicOrderAt (inChart (h : X.X → ℂ) y) (chartAt ℂ y y) = (ord y (mk h) : ℤ) :=
      ordAt_eq_of_mk rfl h0 y
    have h2 := (hh y m hm).resolve_left h0
    rw [h1]
    exact_mod_cast (by omega : 0 ≤ ord y (mk h) + m)

/-- In the chart at `x`, the coefficient of the form is the limit of `h dF`. -/
theorem prodF_tendsto_coeff (x : X.X) {u : ℂ} (hu : u ∈ (chartAt ℂ x).target) :
    Tendsto (prodF F h x) (𝓝[≠] u) (𝓝 (coeff X (formOf F h) x u)) := by
  set y := (chartAt ℂ x).symm u with hy
  have hs : y ∈ (chartAt ℂ x).source := (chartAt ℂ x).map_target hu
  have hys := mem_chart_source ℂ y
  have hcu : change X x y u = chartAt ℂ y y := rfl
  have hc1 : coeff X (formOf F h) x u = deriv (change X x y) u * formValue F h y := by
    rw [coeff_eq _ hu]
    congr 1
    change formValue F h y • (1 : ℂ) = _
    rw [smul_eq_mul, mul_one]
  have hd : ∀ᶠ w in 𝓝 u, w ∈ (chartAt ℂ x).target ∧
      (chartAt ℂ x).symm w ∈ (chartAt ℂ y).source := by
    filter_upwards [(chartAt ℂ x).open_target.mem_nhds hu,
      ((chartAt ℂ x).continuousAt_symm hu).eventually ((chartAt ℂ y).open_source.mem_nhds hys)]
      with w h1 h2 using ⟨h1, h2⟩
  have han : AnalyticAt ℂ (change X x y) u :=
    Complex.analyticAt_iff_eventually_differentiableAt.2
      (hd.mono fun w hw => change_differentiableAt hw.1 hw.2)
  have hct : Tendsto (change X x y) (𝓝[≠] u) (𝓝[≠] (chartAt ℂ y y)) := by
    have h1 := tendsto_coordinate_symm (e := chartAt ℂ x) hs
    rw [show chartAt ℂ x y = u from (chartAt ℂ x).right_inv hu] at h1
    exact (tendsto_coordinate hys).comp h1
  have h2 := (han.deriv.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {u}ᶜ))).mul
    ((prodF_tendsto hF hh y).comp hct)
  rw [hc1]
  refine h2.congr' ?_
  filter_upwards [mem_nhdsWithin_of_mem_nhds hd, eventually_holomorphic F x hu,
    hct.eventually (eventually_holomorphic F y (mem_chart_target ℂ y))] with w hw hw2 hw3
  have h4 : (chartAt ℂ y).symm (change X x y w) = (chartAt ℂ x).symm w :=
    (chartAt ℂ y).left_inv hw.2
  have h5 : dF F x w = deriv (change X x y) w * dF F y (change X x y w) := by
    refine deriv_coordinate hw.1 hw.2 ?_
    exact differentiableAt_coordinate (mdifferentiable_chart y) hw.2
      (regular_mdifferentiableAt hw2.2)
  change deriv (change X x y) w * (inChart _ y (change X x y w) * _) = inChart _ x w * _
  rw [h5, inChart, inChart, h4]
  ring

theorem prodF_eq_coeff (x : X.X) {u : ℂ} (hu : u ∈ (chartAt ℂ x).target) :
    ∀ᶠ w in 𝓝[≠] u, prodF F h x w = coeff X (formOf F h) x w := by
  filter_upwards [(prodF_meromorphic F h x hu).eventually_analyticAt,
    mem_nhdsWithin_of_mem_nhds ((chartAt ℂ x).open_target.mem_nhds hu)] with w hw hwt
  exact tendsto_nhds_unique (hw.continuousAt.tendsto.mono_left
    (nhdsWithin_le_nhds (s := {w}ᶜ))) (prodF_tendsto_coeff hF hh x hwt)

theorem formOf_mem : formOf F h ∈ holomorphicForms X := fun x u hu => by
  refine DifferentiableAt.differentiableWithinAt ?_
  have h1 := prodF_tendsto_coeff hF hh x hu
  have h2 := prodF_eq_coeff hF hh x hu
  have hc : ContinuousAt (coeff X (formOf F h) x) u :=
    continuousAt_iff_punctured_nhds.2 (h1.congr' h2)
  exact (((prodF_meromorphic F h x hu).congr h2).analyticAt hc).differentiableAt

theorem quotMap_formOf : quotMap F ⟨formOf F h, formOf_mem hF hh⟩ = mk h := by
  refine mk_eq.2 fun x => ?_
  refine (eventually_coordinate (mem_chart_source ℂ x)
    (p := fun y => quot F (formOf F h) y = (h : X.X → ℂ) y)).1 ?_
  filter_upwards [quot_eventually F (formOf F h) x, dF_ne_zero hF x,
    prodF_eq_coeff hF hh x (mem_chart_target ℂ x)] with w h1 h2 h3
  rw [h1, ← h3, prodF, mul_div_cancel_right₀ _ h2]
  rfl

end surjective

/-- **Holomorphic forms are the products `h dF` without poles.** -/
theorem genus_eq_finrank {F : Mero X.X} (hF : F ∉ Set.range (algebraMap ℂ (Mero X.X))) :
    genus X = Module.finrank ℂ (dSpace F) := by
  refine (LinearEquiv.ofBijective ((quotMap F).codRestrict (dSpace F) (quotMap_mem hF))
    ⟨fun a b hab => quotMap_injective hF (congrArg Subtype.val hab), fun h => ?_⟩).finrank_eq
  obtain ⟨g, hg⟩ := mk_surjective h.1
  have hh : mk g ∈ dSpace F := by rw [hg]; exact h.2
  exact ⟨⟨formOf F g, formOf_mem hF hh⟩, Subtype.ext ((quotMap_formOf hF hh).trans hg)⟩

end CompactSurface
