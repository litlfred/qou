import QOU.Transcendental.MassTheory.ElectronMassChartWeight.ElectronEnergyReadingOne
import QOU.Observations.ElectronMassChartWeight
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# `ElectronMassChartWeight`, step 4 of 5: `hasDerivAt_inv_sq_mul`

Split from `QOU.Transcendental.MassTheory.ElectronMassChartWeight` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_inv_sq_mul
-/

namespace QOU.Transcendental.MassTheory.ElectronMassChartWeight
open QOU.Observations.ElectronWeightAdditivity QOU.Observations.ElectronMassChartWeight

/-- The `q⁻²` factor has derivative `−2q⁻³`, so the `np_cell_energy_reading` numerator is the
true derivative of `q⁻²·ε_p` (product rule). -/
theorem hasDerivAt_inv_sq_mul (q e e' : ℝ) (hq : q ≠ 0) (εp : ℝ → ℝ)
    (hε : HasDerivAt εp e' q) (hv : εp q = e) :
    HasDerivAt (fun x => x⁻¹ ^ 2 * εp x) (-(2 * q⁻¹ ^ 3) * e + q⁻¹ ^ 2 * e') q := by
  have hi : HasDerivAt (fun x : ℝ => x⁻¹ ^ 2) (2 * q⁻¹ * (-(q ^ 2)⁻¹)) q :=
    ((hasDerivAt_inv hq).pow 2).congr_deriv (by norm_num)
  have := hi.mul hε
  rw [hv] at this
  convert this using 1
  field_simp

end QOU.Transcendental.MassTheory.ElectronMassChartWeight
