import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.SineAmpAdd

/-!
# sineAmp zero

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `sineAmp_zero`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Amplitudes

variable (r : ℕ)

theorem sineAmp_zero : sineAmp r 0 = 0 := by simp [sineAmp]

end Amplitudes

end QOU.PathTower
