import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SheetOfLift.ExistsSheetOfLift

/-!
# A smooth choice of the sign on an open set from local lifts

Archimedean step: T1 exists_sheet_of_lift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- A smooth choice of the sign on an open set is a lift at every point. -/
theorem IsSheet.isLift {u : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)} {β : (Fin 3 → ℝ) → SL2C} (h : IsSheet u U β) {p : Fin 3 → ℝ} (hp : p ∈ U) :
    IsLift u p β :=
  ⟨fun i j => (h.smooth i j).contDiffAt (h.isOpen.mem_nhds hp), (h.isOpen.eventually_mem hp).mono h.same⟩

end QOU.HyperbolicVolume.Neumann
