import QOU.Transcendental.MathlibExt.CompactSurface.ChartDerivative
import QOU.Transcendental.MathlibExt.CompactSurface.DerivOrder
import QOU.Transcendental.MathlibExt.CompactSurface.Values

/-!
# The quotient of a holomorphic 1-form by `dF`

For a function `F` that is not constant, `quotMap F` sends a holomorphic 1-form `η` to the
meromorphic function `η / dF`. `quotMap_injective`: it is injective.

Archimedean step: T3 quotMap_injective
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

/-- A function in the chart at `x`. -/
def inChart (f : X.X → ℂ) (x : X.X) (w : ℂ) : ℂ := f ((chartAt ℂ x).symm w)

theorem meromorphicAt_inChart (f : merFun X.X) (x : X.X) {u : ℂ} (hu : u ∈ (chartAt ℂ x).target) :
    MeromorphicAt (inChart (f : X.X → ℂ) x) u := by
  have hs := (chartAt ℂ x).map_target hu
  have h := (ordAt_eq (mdifferentiable_chart x) (mdifferentiable_chart ((chartAt ℂ x).symm u)) hs
    (mem_chart_source ℂ _) (f.2 ((chartAt ℂ x).symm u))).1
  rw [MerAt, (chartAt ℂ x).right_inv hu] at h
  exact h

theorem regular_mem (F : Mero X.X) : regular F ∈ merFun X.X := fun x =>
  (((rep F).2 x).congr ((eventually_coordinate (mem_chart_source ℂ x)).2
    ((regular_spec F (mk_rep F) x).1.mono fun _ h => h.symm)) :)

theorem mk_regular (F : Mero X.X) : mk ⟨regular F, regular_mem F⟩ = F := by
  conv_rhs => rw [← mk_rep F]
  exact mk_eq.2 fun x => (regular_spec F (mk_rep F) x).1

/-- The derivative of `F` in the chart at `x`. -/
noncomputable def dF (F : Mero X.X) (x : X.X) : ℂ → ℂ := deriv (inChart (regular F) x)

theorem dF_meromorphic (F : Mero X.X) (x : X.X) {u : ℂ} (hu : u ∈ (chartAt ℂ x).target) :
    MeromorphicAt (dF F x) u :=
  meromorphicAt_deriv (meromorphicAt_inChart ⟨regular F, regular_mem F⟩ x hu)

/-- **The order of `dF`**: `ord F - 1` at a pole, and `ord (F - c) - 1` where `F` has the
value `c`. -/
theorem order_dF {F : Mero X.X} (hF : F ∉ Set.range (algebraMap ℂ (Mero X.X))) (x : X.X) :
    ∃ m : ℤ, meromorphicOrderAt (dF F x) (chartAt ℂ x x) = m ∧
      ((ord x F < 0 ∧ m = ord x F - 1) ∨
        ∃ c : ℂ, Near (ord x) 1 (F - algebraMap ℂ _ c) ∧ m = ord x (F - algebraMap ℂ _ c) - 1) := by
  have hF0 : F ≠ 0 := fun h => hF ⟨0, by rw [map_zero, h]⟩
  rcases lt_or_ge (ord x F) 0 with h | h
  · refine ⟨_, ?_, .inl ⟨h, rfl⟩⟩
    exact order_deriv (regular_mem F x) h.ne (ordAt_eq_of_mk (mk_regular F) hF0 x)
  · obtain ⟨c, hc⟩ := hasValues x F (.inr h)
    have h0 : F - algebraMap ℂ _ c ≠ 0 := fun h0 => hF ⟨c, (sub_eq_zero.1 h0).symm⟩
    have h1 := hc.resolve_left h0
    refine ⟨_, ?_, .inr ⟨c, hc, rfl⟩⟩
    set f : merFun X.X := ⟨regular F, regular_mem F⟩ - algebraMap ℂ (merFun X.X) c with hf
    have h2 : mk f = F - algebraMap ℂ _ c := by rw [hf, map_sub, mk_regular, mk.commutes]
    have h3 := order_deriv (f.2 x) (by omega) (ordAt_eq_of_mk h2 h0 x)
    have h4 : deriv (fun w => (f : X.X → ℂ) ((chartAt ℂ x).symm w)) = dF F x := by
      funext w
      exact deriv_sub_const (f := inChart (regular F) x) c
    rwa [h4] at h3

/-- `F` is holomorphic near each point, outside the point. -/
theorem eventually_holomorphic (F : Mero X.X) (x : X.X) {u : ℂ} (hu : u ∈ (chartAt ℂ x).target) :
    ∀ᶠ w in 𝓝[≠] u, w ∈ (chartAt ℂ x).target ∧ 0 ≤ ord ((chartAt ℂ x).symm w) F := by
  have hs := (chartAt ℂ x).map_target hu
  have h1 : ∀ᶠ y in 𝓝[≠] ((chartAt ℂ x).symm u), 0 ≤ ord y F := by
    by_cases h0 : F = 0
    · exact Eventually.of_forall fun y => by rw [h0, ord_zero]
    · exact (eventually_ord_eq_zero h0 _).mono fun y hy => hy.ge
  have h2 := (eventually_coordinate hs (p := fun y => 0 ≤ ord y F)).2 h1
  rw [(chartAt ℂ x).right_inv hu] at h2
  filter_upwards [mem_nhdsWithin_of_mem_nhds ((chartAt ℂ x).open_target.mem_nhds hu), h2]
    with w h3 h4 using ⟨h3, h4⟩

/-- The change of chart for `dF`. -/
theorem dF_change {F : Mero X.X} {x : X.X} {u : ℂ} (hu : u ∈ (chartAt ℂ x).target)
    (h : 0 ≤ ord ((chartAt ℂ x).symm u) F) :
    dF F x u = deriv (change X x ((chartAt ℂ x).symm u)) u *
      dF F ((chartAt ℂ x).symm u) (chartAt ℂ ((chartAt ℂ x).symm u) ((chartAt ℂ x).symm u)) :=
  deriv_coordinate hu (mem_chart_source ℂ _)
    ((regular_spec F (mk_rep F) ((chartAt ℂ x).symm u)).2 h).differentiableAt

/-- The quotient `η / dF` of a form. -/
noncomputable def quot (F : Mero X.X) (η : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (y : X.X) : ℂ :=
  (η y : ℂ →L[ℂ] ℂ) (1 : ℂ) / dF F y (chartAt ℂ y y)

/-- In every chart, `η / dF` is the quotient of the coefficients. -/
theorem quot_eq {F : Mero X.X} (η : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) {x : X.X} {u : ℂ}
    (hu : u ∈ (chartAt ℂ x).target) (h : 0 ≤ ord ((chartAt ℂ x).symm u) F) :
    quot F η ((chartAt ℂ x).symm u) = coeff X η x u / dF F x u := by
  rw [coeff_eq η hu, dF_change hu h, quot,
    mul_div_mul_left _ _ (change_deriv_ne_zero hu (mem_chart_source ℂ _))]

theorem coeff_analytic {η : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} (hη : η ∈ holomorphicForms X)
    (x : X.X) {u : ℂ} (hu : u ∈ (chartAt ℂ x).target) : AnalyticAt ℂ (coeff X η x) u :=
  (hη x).analyticAt ((chartAt ℂ x).open_target.mem_nhds hu)

theorem quot_eventually (F : Mero X.X) (η : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (x : X.X) :
    ∀ᶠ w in 𝓝[≠] (chartAt ℂ x x),
      quot F η ((chartAt ℂ x).symm w) = coeff X η x w / dF F x w :=
  (eventually_holomorphic F x (mem_chart_target ℂ x)).mono fun _ hw => quot_eq η hw.1 hw.2

theorem quot_mem (F : Mero X.X) {η : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ}
    (hη : η ∈ holomorphicForms X) : quot F η ∈ merFun X.X := fun x =>
  (((coeff_analytic hη x (mem_chart_target ℂ x)).meromorphicAt.div
    (dF_meromorphic F x (mem_chart_target ℂ x))).congr
      ((quot_eventually F η x).mono fun _ h => h.symm) :)

/-- **The map `η ↦ η / dF`.** -/
noncomputable def quotMap (F : Mero X.X) : holomorphicForms X →ₗ[ℂ] Mero X.X :=
  mk.toLinearMap ∘ₗ
  { toFun := fun η => ⟨quot F η.1, quot_mem F η.2⟩
    map_add' := fun η η' => Subtype.ext (funext fun y => by
      change ((η.1 y + η'.1 y : ℂ →L[ℂ] ℂ) (1 : ℂ)) / _ = _ / _ + _ / _
      rw [ContinuousLinearMap.add_apply, add_div])
    map_smul' := fun c η => Subtype.ext (funext fun y => by
      change ((c • (η.1 y) : ℂ →L[ℂ] ℂ) (1 : ℂ)) / _ = c * (_ / _)
      rw [ContinuousLinearMap.smul_apply, smul_eq_mul, mul_div_assoc]) }

/-- `dF` does not vanish near a point, outside the point. -/
theorem dF_ne_zero {F : Mero X.X} (hF : F ∉ Set.range (algebraMap ℂ (Mero X.X))) (x : X.X) :
    ∀ᶠ w in 𝓝[≠] (chartAt ℂ x x), dF F x w ≠ 0 := by
  obtain ⟨m, hm, -⟩ := order_dF hF x
  exact (meromorphicOrderAt_ne_top_iff_eventually_ne_zero
    (dF_meromorphic F x (mem_chart_target ℂ x))).1 (by rw [hm]; exact WithTop.coe_ne_top)

theorem quotMap_injective {F : Mero X.X} (hF : F ∉ Set.range (algebraMap ℂ (Mero X.X))) :
    Function.Injective (quotMap F) := by
  refine (injective_iff_map_eq_zero _).2 fun η hη => Subtype.ext (funext fun x => ?_)
  have h1 : (⟨quot F η.1, quot_mem F η.2⟩ : merFun X.X) ∈ nullIdeal X.X := mk_eq_zero.1 hη
  have h2 := (eventually_coordinate (mem_chart_source ℂ x) (p := fun y => quot F η.1 y = 0)).2
      (h1 x)
  have h3 : ∀ᶠ w in 𝓝[≠] (chartAt ℂ x x), coeff X η.1 x w = 0 := by
    filter_upwards [h2, quot_eventually F η.1 x, dF_ne_zero hF x] with w h4 h5 h6
    rw [h4] at h5
    exact (div_eq_zero_iff.1 h5.symm).resolve_right h6
  have h7 : coeff X η.1 x (chartAt ℂ x x) = 0 := by
    have h8 := (coeff_analytic η.2 x (mem_chart_target ℂ x)).continuousAt.tendsto.mono_left
      (nhdsWithin_le_nhds (s := {chartAt ℂ x x}ᶜ))
    exact tendsto_nhds_unique (h8.congr' h3) tendsto_const_nhds
  rw [coeff_eq η.1 (mem_chart_target ℂ x)] at h7
  have h9 := (mul_eq_zero.1 h7).resolve_left
    (change_deriv_ne_zero (mem_chart_target ℂ x) (mem_chart_source ℂ _))
  rw [(chartAt ℂ x).left_inv (mem_chart_source ℂ x)] at h9
  refine ContinuousLinearMap.ext fun v => ?_
  have h10 := (η.1 x : ℂ →L[ℂ] ℂ).map_smul (v : ℂ) (1 : ℂ)
  rw [h9, smul_zero, smul_eq_mul, mul_one] at h10
  exact h10

end CompactSurface
