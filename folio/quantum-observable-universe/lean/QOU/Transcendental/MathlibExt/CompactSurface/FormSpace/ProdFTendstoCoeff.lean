import QOU.Transcendental.MathlibExt.CompactSurface.FormSpace.ProdFTendsto

/-!
# Holomorphic 1-forms as functions with bounded poles: `prodF_tendsto_coeff`

One step towards `genus_eq_finrank`; see `FormSpace.lean`.

Archimedean step: T3 prodF_tendsto_coeff
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

section surjective

variable (F : Mero X.X) (h : merFun X.X)
variable {F h} (hF : F ∉ Set.range (algebraMap ℂ (Mero X.X))) (hh : mk h ∈ dSpace F)
include hF hh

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

end surjective

end CompactSurface
