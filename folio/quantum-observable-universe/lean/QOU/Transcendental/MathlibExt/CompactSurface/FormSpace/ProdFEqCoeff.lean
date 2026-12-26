import QOU.Transcendental.MathlibExt.CompactSurface.FormSpace.ProdFTendstoCoeff

/-!
# Holomorphic 1-forms as functions with bounded poles: `prodF_eq_coeff`

One step towards `genus_eq_finrank`; see `FormSpace.lean`.

Archimedean step: T3 prodF_eq_coeff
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

theorem prodF_eq_coeff (x : X.X) {u : ℂ} (hu : u ∈ (chartAt ℂ x).target) :
    ∀ᶠ w in 𝓝[≠] u, prodF F h x w = coeff X (formOf F h) x w := by
  filter_upwards [(prodF_meromorphic F h x hu).eventually_analyticAt,
    mem_nhdsWithin_of_mem_nhds ((chartAt ℂ x).open_target.mem_nhds hu)] with w hw hwt
  exact tendsto_nhds_unique (hw.continuousAt.tendsto.mono_left
    (nhdsWithin_le_nhds (s := {w}ᶜ))) (prodF_tendsto_coeff hF hh x hwt)

end surjective

end CompactSurface
