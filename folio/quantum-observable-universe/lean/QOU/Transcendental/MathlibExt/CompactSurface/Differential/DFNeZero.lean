import QOU.Transcendental.MathlibExt.CompactSurface.Differential.QuotMem

/-!
# The quotient of a holomorphic 1-form by `dF`: `dF_ne_zero`

One step towards `quotMap_injective`; see `Differential.lean`.

Archimedean step: T3 dF_ne_zero
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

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

end CompactSurface
