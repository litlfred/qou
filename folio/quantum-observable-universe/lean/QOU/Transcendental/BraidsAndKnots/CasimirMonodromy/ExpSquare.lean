import QOU.Transcendental.MathlibExt.ConvergentSeries.Unit
import QOU.Transcendental.MathlibExt.ConvergentSeries.Exp
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.SCMul

/-!
# The power series `e^{2πih}`

`ev_sS`: the power series `s = e^{2πih}` and `s⁻¹ = e^{−2πih}` have the values `e^{2πiκ}` and `e^{−2πiκ}` at `κ`.

Archimedean step: T3 `ev_sS`
-/

set_option autoImplicit false

namespace ConvergentSeries

open KZHolonomy.Cabling

/-- `s = e^{2πih}`. -/
noncomputable def sS (r : ℝ) (hr : 0 ≤ r) : Conv r hr := expS r hr (2 * (Real.pi * Complex.I))

/-- `s⁻¹ = e^{−2πih}`. -/
noncomputable def siS (r : ℝ) (hr : 0 ≤ r) : Conv r hr := expS r hr (-(2 * (Real.pi * Complex.I)))

theorem ev_sS {r : ℝ} (hr : 0 ≤ r) {κ : ℂ} (hκ : ‖κ‖ ≤ r) : ev hr hκ (sS r hr) = sC (2 * κ) ∧ ev hr hκ (siS r hr) = (sC (2 * κ))⁻¹ := by
  refine ⟨?_, ?_⟩
  · rw [sS, ev_expS, sC]; exact congrArg _ (by ring)
  · rw [siS, ev_expS, sC, ← Complex.exp_neg]; exact congrArg _ (by ring)

end ConvergentSeries
