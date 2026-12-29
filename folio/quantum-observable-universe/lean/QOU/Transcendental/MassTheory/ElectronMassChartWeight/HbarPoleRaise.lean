import QOU.Observations.ElectronMassChartWeight
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic
import Mathlib.Analysis.Calculus.Deriv.Add

/-!
# `ElectronMassChartWeight`, step 1 of 5: `hbar_pole_raise`

Split from `QOU.Transcendental.MassTheory.ElectronMassChartWeight` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hbar_pole_raise
-/

namespace QOU.Transcendental.MassTheory.ElectronMassChartWeight
open QOU.Observations.ElectronWeightAdditivity QOU.Observations.ElectronMassChartWeight

/-- **Each `q ∂_q` raises the pole of `ℏ_q⁻ⁿ` by one:**
`q · d/dq (1 − q⁻¹)⁻ⁿ = −n q⁻¹ (1 − q⁻¹)^{−(n+1)}`. -/
theorem hbar_pole_raise (n : ℕ) (q : ℝ) (hq : q ≠ 0) (hq1 : q ≠ 1) :
    HasDerivAt (fun x : ℝ => ((1 - x⁻¹) ^ n)⁻¹)
      (-(n * (1 - q⁻¹) ^ (n - 1) * (q ^ 2)⁻¹) / ((1 - q⁻¹) ^ n) ^ 2) q ∧
    q * (-(n * (1 - q⁻¹) ^ (n - 1) * (q ^ 2)⁻¹) / ((1 - q⁻¹) ^ n) ^ 2) =
      -(n : ℝ) * q⁻¹ * ((1 - q⁻¹) ^ (n + 1))⁻¹ := by
  have hh : 1 - q⁻¹ ≠ 0 := by
    intro h; apply hq1
    have : q⁻¹ = 1 := by linarith
    simpa using congrArg (·⁻¹) this
  have hinv : HasDerivAt (fun x : ℝ => 1 - x⁻¹) ((q ^ 2)⁻¹) q := by
    exact ((hasDerivAt_inv hq).const_sub 1).congr_deriv (neg_neg _)
  have hpow := hinv.pow n
  refine ⟨?_, ?_⟩
  · have := hpow.inv (pow_ne_zero n hh)
    convert this using 1
  · rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    · obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      simp only [Nat.add_sub_cancel]
      generalize 1 - q⁻¹ = h at hh ⊢
      field_simp
      ring
end QOU.Transcendental.MassTheory.ElectronMassChartWeight
