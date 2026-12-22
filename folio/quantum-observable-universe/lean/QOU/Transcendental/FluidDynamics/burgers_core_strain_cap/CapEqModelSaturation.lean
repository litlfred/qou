import QOU.Transcendental.FluidDynamics.burgers_core_strain_cap.CoreStrainLeCap
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# `burgers_core_strain_cap`, step 3 of 3: `cap_eq_model_saturation`

Split from `QOU.Transcendental.FluidDynamics.burgers_core_strain_cap` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cap_eq_model_saturation
-/


namespace QOU.FluidDynamics.BurgersStrainCap

open Real


/-- **The cap is the model's saturation value**: under the two-regime
    model's stretching normalization `V₁ = 4a²`, the derived cap
    `Γ/(4πa²)` reads exactly `Γ/(π·V₁)` — the phase-2 strain of
    `rem:hyperbolic-overlap-saturation`.  The saturation *value* is
    thereby derived from the Gaussian (exact-NS) profile up to this
    normalization convention. -/
theorem cap_eq_model_saturation (Γ a2 V1 : ℝ) (hV : V1 = 4 * a2) :
    Γ / (4 * π * a2) = Γ / (π * V1) := by
  subst hV
  ring_nf


end QOU.FluidDynamics.BurgersStrainCap
