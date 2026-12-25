import QOU.Transcendental.MathlibExt.CompactSurface.FormSpace.ProdFMeromorphic

/-!
# Holomorphic 1-forms as functions with bounded poles: `quotMap_mem`

One step towards `genus_eq_finrank`; see `FormSpace.lean`.

Archimedean step: T3 quotMap_mem
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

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

end CompactSurface
