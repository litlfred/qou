import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftEventually

/-!
# The negative of a lift

Archimedean step: T3 IsLift.neg
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoEntries

theorem IsLift.neg {u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} {β : (Fin 3 → ℝ) → SL2C} (h : IsLift u p β) :
    IsLift u p fun q => -β q :=
  ⟨fun i j => (h.contDiffAt i j).neg, h.same.mono fun q hq => hq.trans (.inr (neg_neg _).symm)⟩

end QOU.HyperbolicVolume.Neumann
