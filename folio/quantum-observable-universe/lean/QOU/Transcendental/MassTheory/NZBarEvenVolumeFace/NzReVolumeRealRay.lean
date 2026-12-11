import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Positivity

/-!
# `NZBarEvenVolumeFace`, step 1 of 3: `nzReVolume_real_ray`

Split from `QOU.Transcendental.MassTheory.NZBarEvenVolumeFace` so that each module carries one archimedean step
(issue #12834). The file's overview is in `NZBarEvenVolumeFace.lean`.

Archimedean step: T3 nzReVolume_real_ray
-/

namespace QOU.MassTheory

open Real

/-- The **bar-even Volume-DEVIATION face** of the NZ meridian deformation
(corrected quadrature): `Re 𝔙 − Vol = −(√3/2)·r²·sin(2φ)`. Odd in `φ`;
vanishes identically on the real ray. -/
noncomputable def nzReVolume (r φ : ℝ) : ℝ := -((Real.sqrt 3 / 2) * r ^ 2 * Real.sin (2 * φ))

/-- **Real ray ⇒ Volume-deviation off (corrected).** `sin 0 = 0`: on the real
substrate ray the Volume face is the undeformed `Vol` exactly. The old
`nzReVolume r 0 = (√3/2)r²` (and its `≠ 0` / `> 0` corollaries) belonged to the
CS face. -/
theorem nzReVolume_real_ray (r : ℝ) : nzReVolume r 0 = 0 := by
  dsimp [nzReVolume]
  rw [mul_zero, Real.sin_zero, mul_zero, neg_zero]

end QOU.MassTheory
