import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.SineAmpZero

/-!
# sineAmp self

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `sineAmp_self`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Amplitudes

variable (r : ℕ)

theorem sineAmp_self (hr : 0 < r) : sineAmp r r = 0 := by
  have : (r : ℝ) ≠ 0 := by exact_mod_cast hr.ne'
  rw [sineAmp, mul_div_assoc, div_self this, mul_one, Real.sin_pi]

end Amplitudes

end QOU.PathTower
