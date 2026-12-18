import QOU.Observations.ElectronRingMassReading
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `ElectronRingMassReading`, step 1 of 2: `hasDerivAt_massE`

Split from `QOU.Transcendental.MassTheory.ElectronRingMassReading` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectronRingMassReading.lean`.

Archimedean step: T3 hasDerivAt_massE
-/

namespace QOU.Transcendental.MassTheory.ElectronRingMassReading

open QOU.Observations.ElectronRingMassReading

/-- **`dMassE` is the derivative of the ring mass `[4]/q³`.** -/
theorem hasDerivAt_massE (q : ℝ) (hq : q ≠ 0) :
    HasDerivAt (fun x : ℝ => qInt4 x / x ^ 3) (dMassE q) q := by
  have hasDerivAt_qInt4 (q : ℝ) (hq : q ≠ 0) :
      HasDerivAt (fun x : ℝ => qInt4 x) (3 * q ^ 2 + 1 - (q ^ 2)⁻¹ - 3 * (q ^ 4)⁻¹) q := by
    have h1 : HasDerivAt (fun x : ℝ => x ^ 3) (3 * q ^ 2) q := by simpa using hasDerivAt_pow 3 q
    have h2 : HasDerivAt (fun x : ℝ => x) 1 q := hasDerivAt_id q
    have h3 : HasDerivAt (fun x : ℝ => x⁻¹) (-(q ^ 2)⁻¹) q := hasDerivAt_inv hq
    have h4 : HasDerivAt (fun x : ℝ => x⁻¹ ^ 3) (3 * q⁻¹ ^ 2 * (-(q ^ 2)⁻¹)) q := by
      exact (h3.pow 3).congr_deriv (by norm_num)
    have := ((h1.add h2).add h3).add h4
    unfold qInt4
    simp only [Ring.inverse_eq_inv]
    convert this using 1
    field_simp
    ring
  have hn := hasDerivAt_qInt4 q hq
  have hd : HasDerivAt (fun x : ℝ => x ^ 3) (3 * q ^ 2) q := by simpa using hasDerivAt_pow 3 q
  have := hn.div hd (pow_ne_zero 3 hq)
  unfold dMassE
  simp only [Ring.inverse_eq_inv]
  exact this

end QOU.Transcendental.MassTheory.ElectronRingMassReading
