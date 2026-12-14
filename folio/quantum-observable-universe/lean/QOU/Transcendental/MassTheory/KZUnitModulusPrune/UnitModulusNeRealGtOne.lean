import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic

/-!
# `KZUnitModulusPrune`, step 1 of 2: `unit_modulus_ne_real_gt_one`

Split from `QOU.Transcendental.MassTheory.KZUnitModulusPrune` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZUnitModulusPrune.lean`.

Archimedean step: T3 unit_modulus_ne_real_gt_one
-/

namespace QOU.Mass.KZUnitModulusPrune

/-- **C-prune.** A monodromy eigenvalue of the form `exp(iθ)` with `θ` real has modulus one, so it
is never a real number greater than one — in particular never the substrate pin `q₀ ≈ 1.11`. -/
theorem unit_modulus_ne_real_gt_one (θ : ℝ) {q : ℝ} (hq : 1 < q) :
    ‖Complex.exp (θ * Complex.I)‖ ≠ q := by
  rw [Complex.norm_exp_ofReal_mul_I]
  exact ne_of_lt hq

end QOU.Mass.KZUnitModulusPrune
