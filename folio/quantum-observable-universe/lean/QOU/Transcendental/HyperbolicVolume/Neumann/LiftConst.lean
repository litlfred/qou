import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftEventually
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftNeg

/-!
# Where a map is constant up to sign, the constant is a lift

Archimedean step: T3 IsLift.const
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoEntries

/-- Where `u` is constant up to sign, the constant is a lift. -/
theorem IsLift.const {u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} {e : SL2C} (h : ∀ᶠ q in 𝓝 p, SameFrame (u q) e) :
    IsLift u p fun _ => e :=
  ⟨fun _ _ => contDiffAt_const, h⟩

end QOU.HyperbolicVolume.Neumann
