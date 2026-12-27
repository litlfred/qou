import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivLift

/-!
# The density does not depend on the sign of the lift

Archimedean step: T3 density_of_lift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoForm
open QOU.Core.SlTwoEntries

theorem density_of_lift (p : Fin 3 → ℝ) (β β' : (Fin 3 → ℝ) → SL2C) (h : (∀ᶠ q in 𝓝 p, β' q = β q) ∨ ∀ᶠ q in 𝓝 p, β' q = -β q) :
    density β' p = density β p := by
  rw [density_eq_tri, density_eq_tri, logDeriv_of_lift p β β' h]

end QOU.HyperbolicVolume.Neumann
