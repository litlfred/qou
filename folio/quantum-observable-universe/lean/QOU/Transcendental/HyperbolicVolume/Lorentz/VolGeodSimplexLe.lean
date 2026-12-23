import QOU.Transcendental.HyperbolicVolume.Lorentz.GeodSimplexSubsetIdealTet
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `vol_geodSimplex_le`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `vol_geodSimplex_le`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

/-- **Every geodesic simplex in `H³` has volume at most `v₃`**, the volume of the regular
ideal tetrahedron, whatever its vertices in `H³ ∪ ∂H³`. -/
theorem vol_geodSimplex_le (P : Fin 4 → H3 ⊕ Option ℂ) :
    H3.vol (geodSimplex P) ≤ ENNReal.ofReal (blochD ωReg) := by
  obtain ⟨v, hv⟩ := geodSimplex_subset_idealTet P
  exact (measure_mono hv).trans (vol_idealTet_le v)

end QOU.HyperbolicVolume
