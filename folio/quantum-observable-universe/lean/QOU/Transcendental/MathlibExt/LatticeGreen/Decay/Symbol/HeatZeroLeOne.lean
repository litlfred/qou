import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol.VolumeZone

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol`: `heat_zero_le_one`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

theorem heat_zero_le_one {t : ℝ} (ht : 0 ≤ t) : W.heat t 0 ≤ 1 := by
  have h : ∫ θ in zone ι, exp (-(t * W.symb θ)) * cos (dot (0 : ι → ℤ) θ) ≤
      ∫ _ in zone ι, (1 : ℝ) := by
    refine setIntegral_mono_on ((Continuous.continuousOn (by fun_prop)).integrableOn_compact
      isCompact_zone) (integrableOn_const isCompact_zone.measure_lt_top.ne) measurableSet_zone
      fun θ _ => ?_
    simp [dot]; exact mul_nonneg ht (W.symb_nonneg θ)
  rw [setIntegral_const, volume_zone, smul_eq_mul, mul_one] at h
  rw [heat, inv_mul_le_iff₀ (by positivity), mul_one]
  exact h

end Walk

end LatticeWalk.Decay
