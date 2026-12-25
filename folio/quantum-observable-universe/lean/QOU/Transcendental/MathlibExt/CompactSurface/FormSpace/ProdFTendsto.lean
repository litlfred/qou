import QOU.Transcendental.MathlibExt.CompactSurface.FormSpace.QuotMapMem

/-!
# Holomorphic 1-forms as functions with bounded poles: `prodF_tendsto`

One step towards `genus_eq_finrank`; see `FormSpace.lean`.

Archimedean step: T3 prodF_tendsto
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

/-- The value of `h dF` at the point, in its own chart. -/
noncomputable def formValue (y : X.X) : ℂ :=
  toMeromorphicNFAt (prodF F h y) (chartAt ℂ y y) (chartAt ℂ y y)

/-- The form `h dF`. -/
noncomputable def formOf (y : X.X) : TangentSpace 𝓘(ℂ) y →L[ℂ] ℂ :=
  (formValue F h y • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)

variable {F h} (hF : F ∉ Set.range (algebraMap ℂ (Mero X.X))) (hh : mk h ∈ dSpace F)

include hF hh

theorem prodF_tendsto (y : X.X) :
    Tendsto (prodF F h y) (𝓝[≠] (chartAt ℂ y y)) (𝓝 (formValue F h y)) := by
  have hy := mem_chart_target ℂ y
  refine tendsto_normalForm (prodF_meromorphic F h y hy) ?_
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

end surjective

end CompactSurface
