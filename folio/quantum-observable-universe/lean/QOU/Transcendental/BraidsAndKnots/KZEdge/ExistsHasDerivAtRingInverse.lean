import QOU.Transcendental.BraidsAndKnots.KZEdge.GaugeZero

/-!
# `KZEdge`, step 12 of 13: `exists_hasDerivAt_ringInverse`

Split from `QOU.Transcendental.BraidsAndKnots.KZEdge` so that each module carries one archimedean step.
The file's overview is in `KZEdge.lean`. Statement and proof unchanged.

Archimedean step: T3 exists_hasDerivAt_ringInverse
-/

namespace QOU.KZ.KZEdge
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

theorem exists_hasDerivAt_ringInverse {f : ℝ → R} {f' : R} {x : ℝ} (hf : HasDerivAt f f' x)
    (hu : IsUnit (f x)) : ∃ d, HasDerivAt (fun t => Ring.inverse (f t)) d x := by
  obtain ⟨u, hu⟩ := hu
  have hI : HasFDerivAt Ring.inverse (-ContinuousLinearMap.mulLeftRight ℝ R ↑u⁻¹ ↑u⁻¹) (f x) := by
    rw [← hu]; exact hasFDerivAt_ringInverse u
  exact ⟨_, hI.comp_hasDerivAt x hf⟩

end QOU.KZ.KZEdge
