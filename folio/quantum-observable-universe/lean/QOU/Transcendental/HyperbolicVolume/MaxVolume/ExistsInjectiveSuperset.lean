import QOU.Transcendental.HyperbolicVolume.MaxVolume.ExistsInjectiveSupersetAux

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `exists_injective_superset`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `exists_injective_superset`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-- Every ideal tetrahedron, degenerate or not, lies in one with four distinct vertices. -/
theorem exists_injective_superset (v : Fin 4 → Option ℂ) :
    ∃ w : Fin 4 → Option ℂ, Function.Injective w ∧ idealTet v ⊆ idealTet w :=
  exists_injective_superset_aux 4 v (by omega)

end QOU.HyperbolicVolume
