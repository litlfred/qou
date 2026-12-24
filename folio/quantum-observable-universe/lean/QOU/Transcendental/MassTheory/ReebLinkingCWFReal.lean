import QOU.Transcendental.MassTheory.ReebLinkingCWFReal.EllCriticality

/-!
# The CWF linking functional at `ℝ` (Transcendental companion)

Split from `QOU.MassTheory.ReebLinkingCWF` (bean `qou-dk7p`). That file works with
the norm as a symbol `r`, `r² = 1 + z²`. This file sets `r := √(1+z²)` and keeps
the original names `ell`, `ellDirect` and their theorems.

The earlier steps of this file are a chain of modules under `ReebLinkingCWFReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 ell_eq_exchange_unit_component
-/

namespace QOU.MassTheory.ReebLinkingCWF

theorem ell_eq_exchange_unit_component (z : ℝ) :
    ell z = z * (Real.sqrt (1 + z ^ 2))⁻¹ :=
  (ellOf_eq_exchange_unit_component _ z).trans (by rw [ellDirectOf, Ring.inverse_eq_inv'])

end QOU.MassTheory.ReebLinkingCWF
