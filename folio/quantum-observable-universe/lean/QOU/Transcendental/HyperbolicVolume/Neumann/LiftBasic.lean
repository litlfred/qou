import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftEventually
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftConst
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftMul

/-!
# Two lifts at the same point agree up to one sign

Archimedean step: T3 IsLift.eq_or_neg
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoEntries

theorem IsLift.eq_or_neg {u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} {β β' : (Fin 3 → ℝ) → SL2C} (h : IsLift u p β) (h' : IsLift u p β') :
    (∀ᶠ q in 𝓝 p, β' q = β q) ∨ ∀ᶠ q in 𝓝 p, β' q = -β q :=
  eventually_eq_or_neg (fun i j => (h'.contDiffAt i j).continuousAt) (fun i j => (h.contDiffAt i j).continuousAt)
    (by filter_upwards [h.same, h'.same] with q h1 h2 using h2.symm.trans h1)

end QOU.HyperbolicVolume.Neumann
