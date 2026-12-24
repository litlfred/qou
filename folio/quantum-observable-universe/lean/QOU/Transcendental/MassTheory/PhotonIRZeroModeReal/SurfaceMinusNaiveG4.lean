import QOU.Transcendental.MassTheory.PhotonIRZeroModeReal.PhotonZeroModeShiftAtG4

/-!
# `PhotonIRZeroModeReal`, step 4 of 7: `surface_minus_naive_g4`

Split from `QOU.Transcendental.MassTheory.PhotonIRZeroModeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhotonIRZeroModeReal.lean`.

Archimedean step: T1 surface_minus_naive_g4
-/

namespace QOU.Archimedean.PhotonIRZeroMode

/-- The naive `M × S¹` shift: `b₁(M×S¹) = 2g+1` over `Vol = Area·2π = 8π²(g-1)`.
    At `g = 4` this is `9/(24π²) ≈ 0.038`, strictly below the surface value
    `2/(3π) ≈ 0.212` — the recorded failed attempt. The strict inequality
    reduces to `π > 9/16` (true), and is witnessed numerically in
    `photon-ir-zero-mode-bring.witness.json` (the π-lower-bound import is
    outside this file's dependency cone). -/
noncomputable def naiveCrossS1Shift (g : ℕ) : ℝ :=
  (2 * (g : ℝ) + 1) / (8 * Real.pi ^ 2 * ((g : ℝ) - 1))

/-- The difference surface-minus-naive at `g=4` has the closed form
    `(16π-9)/(24π²)` — positive for `π > 9/16` (the surface value
    dominates the naive `M×S¹` value). Pure algebra, no `π`-bound needed. -/
theorem surface_minus_naive_g4 :
    photonZeroModeShift 4 - naiveCrossS1Shift 4
      = (16 * Real.pi - 9) / (24 * Real.pi ^ 2) := by
  rw [photonZeroModeShift_at_g4]
  unfold naiveCrossS1Shift
  have hπne : Real.pi ≠ 0 := Real.pi_ne_zero
  push_cast
  field_simp
  ring

end QOU.Archimedean.PhotonIRZeroMode
