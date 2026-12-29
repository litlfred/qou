import QOU.Transcendental.MathlibExt.CompactSurface.Differential.DFNeZero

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
  exact (congrArg (η.1 x : ℂ →L[ℂ] ℂ) (mul_one (M := ℂ) v).symm).trans
    (h10.trans ((congrArg (fun z : ℂ => @HMul.hMul ℂ ℂ ℂ _ v z) h9).trans (mul_zero (M₀ := ℂ) v)))

end CompactSurface
