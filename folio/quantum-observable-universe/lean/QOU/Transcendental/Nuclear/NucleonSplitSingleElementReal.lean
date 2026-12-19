/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.NucleonSplitSingleElement
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Gibbs (`Real.log`) Nucleon Split for a Single Braid Element (`ℝ` Companion)

Logarithmic Gibbs energy-map theorems `gibbs_mass_split_eq` and `gibbs_mass_split_pos` split behind
`QOU/Transcendental/` (`epic qou-dk7p`) while keeping the `[Field R]` FreeAlgebra intertwiner in
`QOU.Nuclear.NucleonSplitSingleElement`.

-- Ref: [leitner2026] docs/audits/2026-11-27-nucleon-split-single-element-theorem.md
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta.NucleonSplitSingleElement

open Matrix

/-- **Gibbs (log) energy map: the split is element-independent.** If `m_N = −E·log τ_N + c₀`,
then `m_n − m_p = E·(2·log q − log(1 − 3c·q))` for every element with positive proton trace. -/
theorem gibbs_mass_split_eq {q c E c₀ : ℝ} (hq1 : 1 < q) (hcq : 3 * c * q < 1)
    (x : FreeAlgebra ℝ (Fin 4)) (hp : 0 < tauP q c x) :
    (-E * Real.log (tauN q c x) + c₀) - (-E * Real.log (tauP q c x) + c₀) =
      E * (2 * Real.log q - Real.log (1 - 3 * c * q)) := by
  have hq0 : q ≠ 0 := by positivity
  have hqpos : 0 < q := by linarith
  have hq2 : q ^ 2 + 1 ≠ 0 := by positivity
  have ht : 0 < trace (rhoA q x) := by
    rw [tauP_eq] at hp
    exact pos_of_mul_pos_right hp hqpos.le
  have hk : 0 < 1 - 3 * c * q := by linarith
  have hN : tauN q c x = q⁻¹ * (1 - 3 * c * q) * trace (rhoA q x) := by
    rw [tauN_eq q c hq0.isUnit hq2.isUnit, Ring.inverse_eq_inv']
    field_simp
  rw [hN, tauP_eq, Real.log_mul (by positivity) ht.ne', Real.log_mul (by positivity) hk.ne',
    Real.log_mul hq0 ht.ne', Real.log_inv]
  ring

/-- The Gibbs split is positive (neutron heavier) on `q > 1`, `0 ≤ c`, `3c·q < 1`, `E > 0`. -/
theorem gibbs_mass_split_pos {q c E c₀ : ℝ} (hq1 : 1 < q) (hc : 0 ≤ c) (hcq : 3 * c * q < 1)
    (hE : 0 < E) (x : FreeAlgebra ℝ (Fin 4)) (hp : 0 < tauP q c x) :
    0 < (-E * Real.log (tauN q c x) + c₀) - (-E * Real.log (tauP q c x) + c₀) := by
  rw [gibbs_mass_split_eq (E := E) (c₀ := c₀) hq1 hcq x hp]
  have hlq : 0 < Real.log q := Real.log_pos hq1
  have hk : Real.log (1 - 3 * c * q) ≤ 0 :=
    Real.log_nonpos (by nlinarith) (by nlinarith)
  have : 0 < 2 * Real.log q - Real.log (1 - 3 * c * q) := by linarith
  positivity

end QOU.QBeta.NucleonSplitSingleElement
