import QOU.MassTheory.PhotonIRZeroMode
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# `PhotonIRZeroModeReal`, step 1 of 7: `area_eq_neg_two_pi_chi`

Split from `QOU.Transcendental.MassTheory.PhotonIRZeroModeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhotonIRZeroModeReal.lean`.

Archimedean step: T1 area_eq_neg_two_pi_chi
-/

namespace QOU.Archimedean.PhotonIRZeroMode

/-- Hyperbolic area of a genus-`g` (`g ≥ 2`) surface at curvature `-1`, via
    Gauss–Bonnet: `Area = -2π·χ = 4π(g-1)`. -/
noncomputable def area (g : ℕ) : ℝ := 4 * Real.pi * ((g : ℝ) - 1)

/-- Photon IR zero-mode shift `= (harmonic 1-form count) / Area = b₁/Area`. -/
noncomputable def photonZeroModeShift (g : ℕ) : ℝ := (betti1 g : ℝ) / area g

/-- **Gauss–Bonnet**: `Area = -2π·χ`. -/
theorem area_eq_neg_two_pi_chi (g : ℕ) :
    area g = -(2 * Real.pi) * (eulerChar g : ℝ) := by
  unfold area eulerChar
  push_cast
  ring

end QOU.Archimedean.PhotonIRZeroMode
