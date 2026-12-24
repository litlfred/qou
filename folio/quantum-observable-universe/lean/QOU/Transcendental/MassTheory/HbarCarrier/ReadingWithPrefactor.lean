/-
# Reading with the Kashaev prefactor

Archimedean step: T3 `hbarReading_withPrefactor`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md` and
`docs/audits/2026-12-06-hbar-derivative-reading-conditional.md`. No measured value enters;
nothing is wired.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QOU.Transcendental.MassTheory.HbarCarrier.Defs

namespace QOU.Transcendental.MassTheory.HbarCarrier


theorem hbarReading_withPrefactor (V c : ℝ) {h : ℝ} (hh : 0 < h) :
    hbarReading (withPrefactor V c) h = V / h ^ 2 + 3 / (2 * h) := by
  have h1 : HasDerivAt (fun x : ℝ => V / x - 3 / 2 * Real.log x + c)
      (-(V / h ^ 2) - 3 / 2 * h⁻¹) h := by
    have a := ((hasDerivAt_inv hh.ne').const_mul V)
    have b := (Real.hasDerivAt_log hh.ne').const_mul (3 / 2 : ℝ)
    have := (a.sub b).add_const c
    have e : -(V / h ^ 2) - 3 / 2 * h⁻¹ = V * (-(h ^ 2)⁻¹) - 3 / 2 * h⁻¹ := by field_simp
    rw [e]
    simpa [div_eq_mul_inv] using this
  unfold hbarReading withPrefactor
  rw [h1.deriv]; field_simp; ring

end QOU.Transcendental.MassTheory.HbarCarrier
