import QOU.Transcendental.MathlibExt.CompactSurface.FormSpace.FormOfMem

/-!
# Holomorphic 1-forms as functions with bounded poles: `quotMap_formOf`

One step towards `genus_eq_finrank`; see `FormSpace.lean`.

Archimedean step: T3 quotMap_formOf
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

theorem quotMap_formOf : quotMap F ⟨formOf F h, formOf_mem hF hh⟩ = mk h := by
  refine mk_eq.2 fun x => ?_
  refine (eventually_coordinate (mem_chart_source ℂ x)
    (p := fun y => quot F (formOf F h) y = (h : X.X → ℂ) y)).1 ?_
  filter_upwards [quot_eventually F (formOf F h) x, dF_ne_zero hF x,
    prodF_eq_coeff hF hh x (mem_chart_target ℂ x)] with w h1 h2 h3
  rw [h1, ← h3, prodF, mul_div_cancel_right₀ _ h2]
  rfl

end surjective

end CompactSurface
