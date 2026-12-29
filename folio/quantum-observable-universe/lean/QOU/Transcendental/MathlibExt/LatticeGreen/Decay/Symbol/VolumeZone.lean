import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol.HeatZeroNonneg

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol`: `volume_zone`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem volume_zone : volume.real (zone ι) = (2 * π) ^ Fintype.card ι := by
  rw [zone, measureReal_def, volume_pi_pi]
  simp [ENNReal.toReal_ofReal pi_pos.le, ← two_mul]

end Walk

end LatticeWalk.Decay
