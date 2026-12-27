import QOU.Transcendental.HyperbolicVolume.Neumann.Lift

/-!
# A lift near a point is a lift near every close point

Archimedean step: T3 IsLift.eventually
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoEntries

theorem IsLift.eventually {u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} {β : (Fin 3 → ℝ) → SL2C} (h : IsLift u p β) :
    ∀ᶠ q in 𝓝 p, IsLift u q β := by
  have h1 : ∀ᶠ q in 𝓝 p, ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) q :=
    eventually_all.2 fun i => eventually_all.2 fun j => (h.contDiffAt i j).eventually (by simp)
  filter_upwards [h1, h.same.eventually_nhds] with q h2 h3 using ⟨h2, h3⟩

end QOU.HyperbolicVolume.Neumann
