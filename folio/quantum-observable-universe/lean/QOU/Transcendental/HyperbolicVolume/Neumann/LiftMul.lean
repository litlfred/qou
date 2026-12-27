import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftEventually
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftConst

/-!
# A lift of a left translate

Archimedean step: T3 IsLift.mul_left
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoEntries

/-- A lift of a left translate. -/
theorem IsLift.mul_left {u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} {β : (Fin 3 → ℝ) → SL2C} (h : IsLift u p β) (k : SL2C) :
    IsLift (fun q => k * u q) p fun q => k * β q :=
  ⟨fun i j => ((contDiffAt_const.mul (h.contDiffAt 0 j)).add (contDiffAt_const.mul (h.contDiffAt 1 j))).congr_of_eventuallyEq
    (Eventually.of_forall fun q => mul_entry k (β q) i j), h.same.mono fun q hq => hq.mul_left k⟩

end QOU.HyperbolicVolume.Neumann
