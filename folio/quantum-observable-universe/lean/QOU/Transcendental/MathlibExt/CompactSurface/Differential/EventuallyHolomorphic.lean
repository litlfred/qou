import QOU.Transcendental.MathlibExt.CompactSurface.Differential.OrderDF

/-!
# The quotient of a holomorphic 1-form by `dF`: `eventually_holomorphic`

One step towards `quotMap_injective`; see `Differential.lean`.

Archimedean step: T3 eventually_holomorphic
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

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

end CompactSurface
