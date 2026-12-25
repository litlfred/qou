import QOU.Transcendental.MathlibExt.CompactSurface.FormSpace.ProdFEqCoeff

/-!
# Holomorphic 1-forms as functions with bounded poles: `formOf_mem`

One step towards `genus_eq_finrank`; see `FormSpace.lean`.

Archimedean step: T3 formOf_mem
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

theorem formOf_mem : formOf F h ∈ holomorphicForms X := fun x u hu => by
  refine DifferentiableAt.differentiableWithinAt ?_
  have h1 := prodF_tendsto_coeff hF hh x hu
  have h2 := prodF_eq_coeff hF hh x hu
  have hc : ContinuousAt (coeff X (formOf F h) x) u :=
    continuousAt_iff_punctured_nhds.2 (h1.congr' h2)
  exact (((prodF_meromorphic F h x hu).congr h2).analyticAt hc).differentiableAt

end surjective

end CompactSurface
