import QOU.Transcendental.MassTheory.BorromeanVolumeCatalan.VolB3Eq8Catalan

/-!
# `BorromeanVolumeCatalan`, step 4 of 7: `vol_B3_numerical_bounds_via_catalan`

Split from `QOU.Transcendental.MassTheory.BorromeanVolumeCatalan` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanVolumeCatalan.lean`.

Archimedean step: T3 vol_B3_numerical_bounds_via_catalan
-/

namespace QOU.Archimedean
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.ConstantOffOnePoint

open Real

/-- Corollary: `Vol(𝓑₃) > 7.32 ∧ Vol(𝓑₃) < 7.33`. -/
theorem vol_B3_numerical_bounds_via_catalan :
    vol_B3 > (7.32 : ℝ) ∧ vol_B3 < (7.33 : ℝ) := by
  rw [vol_B3_eq_8_catalan]
  obtain ⟨hlo, hhi⟩ := catalan_G_numerical_bounds
  constructor
  · linarith
  · linarith

/-! ## §5  Corollaries — categorical identities downstream of Vol(𝓑₃) = 8·G -/

end QOU.Archimedean
