import QOU.Transcendental.HyperbolicVolume.MaxVolume.VolIdealTetLeOfInjective
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `vol_idealTet_le`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `vol_idealTet_le`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-- **Every ideal tetrahedron in `H³` has volume at most `v₃ = D(e^{iπ/3}) = Cl₂(π/3)`**, for
any four vertices in `ℂ ∪ {∞}`, coincident ones included. -/
theorem vol_idealTet_le (v : Fin 4 → Option ℂ) :
    H3.vol (idealTet v) ≤ ENNReal.ofReal (blochD ωReg) := by
  obtain ⟨w, hw, hsub⟩ := exists_injective_superset v
  exact (measure_mono hsub).trans (vol_idealTet_le_of_injective hw)

end QOU.HyperbolicVolume
