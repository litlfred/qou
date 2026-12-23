import QOU.Transcendental.HyperbolicVolume.Straightening.RangeStrSubset
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Straightening of singular simplices: `vol_range_str_le`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `vol_range_str_le`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

/-- **(5) A straight 3-simplex has volume at most `v₃ = Cl₂(π/3)`.** -/
theorem vol_range_str_le (σ : C(Bary (Fin 4), H3)) :
    H3.vol (range (str σ)) ≤ ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  rw [← blochD_ω_eq_Cl_2]
  exact (measure_mono (range_str_subset σ)).trans (vol_geodSimplex_le _)

end QOU.HyperbolicVolume
