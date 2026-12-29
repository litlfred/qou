/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Meromorphic.Order

/-!
# The order of vanishing from the meromorphic order

For an analytic function the order of vanishing is its order as a meromorphic function
(`natOrder_of_meromorphicOrder`).

Archimedean step: T3 natOrder_of_meromorphicOrder
-/

set_option autoImplicit false

namespace MathlibExt.RiemannSphere

/-- The order of vanishing of an analytic function, from its order as a meromorphic function. -/
theorem natOrder_of_meromorphicOrder {𝕜 : Type*} [NontriviallyNormedField 𝕜] {g : 𝕜 → 𝕜}
    {z : 𝕜} {n : ℤ} (hg : AnalyticAt 𝕜 g z)
    (h : meromorphicOrderAt g z = (n : WithTop ℤ)) : (analyticOrderNatAt g z : ℤ) = n := by
  rw [hg.meromorphicOrderAt_eq] at h
  unfold analyticOrderNatAt
  cases h0 : analyticOrderAt g z with
  | top => rw [h0] at h; exact absurd h.symm (WithTop.coe_ne_top)
  | coe m =>
    rw [h0] at h
    exact WithTop.coe_injective h

end MathlibExt.RiemannSphere
