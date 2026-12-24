import QOU.Transcendental.MassTheory.NZBarEvenVolumeFace.NzReVolumeRealRay

/-!
# `NZBarEvenVolumeFace`, step 2 of 3: `nzReVolume_phase_odd`

Split from `QOU.Transcendental.MassTheory.NZBarEvenVolumeFace` so that each module carries one archimedean step
(issue #12834). The file's overview is in `NZBarEvenVolumeFace.lean`.

Archimedean step: T1 nzReVolume_phase_odd
-/

namespace QOU.MassTheory

open Real

/-- The Volume-deviation face is **odd** in the phase (the CS face is the even
one) — the quadrature signature that identifies which face is which. -/
theorem nzReVolume_phase_odd (r φ : ℝ) : nzReVolume r (-φ) = -nzReVolume r φ := by
  dsimp [nzReVolume]
  rw [mul_neg, Real.sin_neg, mul_neg]

end QOU.MassTheory
