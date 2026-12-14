import QOU.Transcendental.QCalculus.CyclicDilogPentagon.RatioIbPeriodic

/-!
# `CyclicDilogPentagon`, step 2 of 4: `phi_binv_quasiperiod`

Split from `QOU.Transcendental.QCalculus.CyclicDilogPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CyclicDilogPentagon.lean`.

Archimedean step: T1 phi_binv_quasiperiod
-/

namespace QOU.QBeta.CyclicDilogPentagon
open scoped BigOperators
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm

/-- **Dual quasi-periodicity under the full `i/b`-shift** (the `1/b`-shift applied
at `z + i/(2b)`), guarded off the dual pole lattice — the modular-dual companion
of `phi_b_quasiperiod`:
`Φ_b(z) = (1 + e^{2π(z + i/(2b))/b})·Φ_b(z + i/b)`. -/
theorem phi_binv_quasiperiod {b : ℂ} {Φ : ℂ → ℂ} [h : FaddeevPhi b Φ] (z : ℂ)
    (hpre : (1 : ℂ) + Complex.exp (2 * (Real.pi : ℂ) * (z + I / (2 * b)) / b) ≠ 0) :
    Φ z = (1 + Complex.exp (2 * (Real.pi : ℂ) * (z + I / (2 * b)) / b)) * Φ (z + I / b) := by
  have key := h.shift_binv (z + I / (2 * b)) hpre
  have e1 : (z + I / (2 * b)) - I / (2 * b) = z := by ring
  have e2 : (z + I / (2 * b)) + I / (2 * b) = z + I / b := by ring
  rw [e1, e2] at key
  exact key

end QOU.QBeta.CyclicDilogPentagon
