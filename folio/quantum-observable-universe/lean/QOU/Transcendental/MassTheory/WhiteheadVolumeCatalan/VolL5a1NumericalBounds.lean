import QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan.VolL5a1NeZero

/-!
# `WhiteheadVolumeCatalan`, step 6 of 7: `vol_L5a1_numerical_bounds`

Split from `QOU.Transcendental.MassTheory.WhiteheadVolumeCatalan` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadVolumeCatalan.lean`.

Archimedean step: T3 vol_L5a1_numerical_bounds
-/

namespace QOU.Archimedean.WhiteheadVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open Real

/-- Numerical bracket: `3.66 < Vol(L5a1) < 3.67` (from `0.915 < G < 0.916`).
    Matches the SnapPy census value `3.663862376708…` for L5a1. -/
theorem vol_L5a1_numerical_bounds :
    vol_L5a1 > (3.66 : ℝ) ∧ vol_L5a1 < (3.67 : ℝ) := by
  rw [vol_L5a1_eq_4_catalan]
  obtain ⟨hlo, hhi⟩ := catalan_G_numerical_bounds
  constructor
  · linarith
  · linarith

end QOU.Archimedean.WhiteheadVolume
