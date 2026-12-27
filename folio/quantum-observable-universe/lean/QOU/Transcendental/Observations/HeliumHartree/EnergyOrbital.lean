import QOU.Transcendental.Observations.HeliumHartree.OrbitalRepulsion

/-!
# `HeliumHartree`, step 9 of 10: `energy_orbital`

Split from `QOU.Transcendental.Observations.HeliumHartree` so that each module carries one archimedean step.
The file's overview is in `HeliumHartree.lean`. Statement and proof unchanged.

Archimedean step: T3 energy_orbital
-/

open MeasureTheory Set Real Module
namespace QOU.Observations.HeliumHartree
open QOU.Nuclear.FccBallCoulombLimit.Newton QOU.Observations.HeliumScaleBalance
  QOU.Observations.RydbergContentLadder
variable {c : ℝ}

/-- The energy of the orbital of scale `s` is the scale balance with `J = 5/8`. -/
theorem energy_orbital (τ κ Z : ℝ) {s : ℝ} (hs : 0 < s) :
    energy τ κ Z (orbital s⁻¹) = heliumEnergy τ κ Z (5 / 8) s := by
  have hc : 0 < s⁻¹ := inv_pos.2 hs
  rw [energy, (orbital_kinetic hc).2, (orbital_attraction hc).2, (orbital_repulsion hc).2,
    heliumEnergy, scaleEnergy, Ring.inverse_eq_inv']
  field_simp; ring

end QOU.Observations.HeliumHartree
