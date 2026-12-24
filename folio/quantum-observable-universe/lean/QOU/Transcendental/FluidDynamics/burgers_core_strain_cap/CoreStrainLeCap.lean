import QOU.Transcendental.FluidDynamics.burgers_core_strain_cap
import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# `burgers_core_strain_cap`, step 2 of 3: `coreStrain_le_cap`

Split from `QOU.Transcendental.FluidDynamics.burgers_core_strain_cap` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 coreStrain_le_cap
-/


namespace QOU.FluidDynamics.BurgersStrainCap

open Real


/-- **The finite-core strain cap**: for every distance `r > 0` the
    Gaussian-core strain is at most `Γ/(4πa²)`.  From
    `1 − e^{−x} ≤ x` (Mathlib `Real.add_one_le_exp`) applied at
    `x = r²/(2a²)` — the `r`-dependence cancels exactly.  This is the
    saturation: the approach can no longer amplify the strain once the
    separation is inside the core. -/
theorem coreStrain_le_cap (Γ a2 r : ℝ) (hΓ : 0 ≤ Γ) (ha : 0 < a2)
    (hr : 0 < r) :
    coreStrain Γ a2 r ≤ Γ / (4 * π * a2) := by
  have hπ := Real.pi_pos
  unfold coreStrain
  have hexp : 1 - Real.exp (-(r ^ 2 / (2 * a2))) ≤ r ^ 2 / (2 * a2) := by
    have h := Real.add_one_le_exp (-(r ^ 2 / (2 * a2)))
    linarith
  have hpos : 0 ≤ Γ / (2 * π * r ^ 2) := by positivity
  calc Γ / (2 * π * r ^ 2) * (1 - Real.exp (-(r ^ 2 / (2 * a2))))
      ≤ Γ / (2 * π * r ^ 2) * (r ^ 2 / (2 * a2)) :=
        mul_le_mul_of_nonneg_left hexp hpos
    _ = Γ / (4 * π * a2) := by
        field_simp
        ring


end QOU.FluidDynamics.BurgersStrainCap
