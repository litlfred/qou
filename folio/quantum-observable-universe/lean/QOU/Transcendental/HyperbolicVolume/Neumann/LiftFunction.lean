import QOU.Transcendental.HyperbolicVolume.Neumann.LiftBasic

/-!
# A quantity that depends on the germ of a lift is a function of the point

Archimedean step: T3 exists_of_lift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoEntries

/-- A quantity that depends on the germ of a lift, and not on the sign, is a function of the point. -/
theorem exists_of_lift {u : (Fin 3 → ℝ) → SL2C} {S : Set (Fin 3 → ℝ)} (hu : ∀ p ∈ S, ∃ β, IsLift u p β) {Y : Type*} [Nonempty Y]
    (F : ((Fin 3 → ℝ) → SL2C) → (Fin 3 → ℝ) → Y) (hF : ∀ p β β', ((∀ᶠ q in 𝓝 p, β' q = β q) ∨ ∀ᶠ q in 𝓝 p, β' q = -β q) → F β' p = F β p) :
    ∃ W : (Fin 3 → ℝ) → Y, ∀ p ∈ S, ∀ β, IsLift u p β → W p = F β p := by
  choose! b hb using hu
  exact ⟨fun p => F (b p) p, fun p hp β hβ => hF p β (b p) (hβ.eq_or_neg (hb p hp))⟩

end QOU.HyperbolicVolume.Neumann
