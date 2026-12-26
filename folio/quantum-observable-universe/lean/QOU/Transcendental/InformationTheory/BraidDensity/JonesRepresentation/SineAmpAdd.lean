import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.SineAmpPos

/-!
# sineAmp add

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `sineAmp_add`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Amplitudes

variable (r : ℕ)

theorem sineAmp_add (c : ℕ) : sineAmp r c + sineAmp r (c + 2) = 2 * Real.cos (Real.pi / r) * sineAmp r (c + 1) := by
  have h1 : Real.pi * c / r = Real.pi * (c + 1 : ℕ) / r - Real.pi / r := by push_cast; ring
  have h2 : Real.pi * (c + 2 : ℕ) / r = Real.pi * (c + 1 : ℕ) / r + Real.pi / r := by
    push_cast; ring
  rw [sineAmp, sineAmp, sineAmp, h1, h2, Real.sin_sub, Real.sin_add]; ring

end Amplitudes

end QOU.PathTower
