import QOU.Transcendental.MassTheory.ElectronMassChartWeight.HbarPoleRaise
import QOU.Observations.ElectronMassChartWeight
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# `ElectronMassChartWeight`, step 2 of 5: `electron_energy_reading`

Split from `QOU.Transcendental.MassTheory.ElectronMassChartWeight` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 electron_energy_reading
-/

namespace QOU.Transcendental.MassTheory.ElectronMassChartWeight
open QOU.Observations.ElectronWeightAdditivity QOU.Observations.ElectronMassChartWeight

/-- **The electron's energy reading is `w_e`:** `q·τ_e'/τ_e = w_e` for `q > 0`. -/
theorem electron_energy_reading (q : ℝ) (hq : 0 < q) :
    q * deriv tauE q / tauE q = wE q := by
  /- `τ_e` has derivative `dTauE` everywhere on `ℝ`. -/
  have hasDerivAt_tauE (q : ℝ) : HasDerivAt tauE (dTauE q) q := by
    have hnum : HasDerivAt (fun x : ℝ => x ^ 3 * (x ^ 4 + 1))
        (3 * q ^ 2 * (q ^ 4 + 1) + q ^ 3 * (4 * q ^ 3)) q := by
      have h3 : HasDerivAt (fun x : ℝ => x ^ 3) (3 * q ^ 2) q := by
        simpa using hasDerivAt_pow 3 q
      have h4 : HasDerivAt (fun x : ℝ => x ^ 4 + 1) (4 * q ^ 3) q := by
        simpa using (hasDerivAt_pow 4 q).add_const 1
      exact h3.mul h4
    have hden : HasDerivAt (fun x : ℝ => (x ^ 2 + 1) ^ 2) (2 * (q ^ 2 + 1) * (2 * q)) q := by
      have h2 : HasDerivAt (fun x : ℝ => x ^ 2 + 1) (2 * q) q := by
        simpa using (hasDerivAt_pow 2 q).add_const 1
      have := h2.pow 2
      (have hsf := this; simp [mul_comm, mul_assoc, mul_left_comm] at hsf ⊢; exact hsf)
    have hd : (q ^ 2 + 1) ^ 2 ≠ 0 := by positivity
    have := hnum.fun_div hden hd
    unfold tauE dTauE
    simp only [Ring.inverse_eq_inv]
    convert this using 1
    · funext y; rw [div_eq_mul_inv]
    · field_simp
  rw [(hasDerivAt_tauE q).deriv,
    q_mul_dTauE q (isUnit_iff_ne_zero.mpr (by positivity)) (isUnit_iff_ne_zero.mpr (by positivity))]
  have := (tauE_pos q hq).ne'
  field_simp
end QOU.Transcendental.MassTheory.ElectronMassChartWeight
