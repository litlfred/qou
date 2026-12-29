import QOU.Transcendental.MassTheory.IdealGluingDeveloped.Atlas

/-!
# Complete hyperbolic structures

Definition only.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.HyperbolicVolume QOU.FluidDynamics Topology

/-- **A hyperbolic structure is complete** if it is a quotient of `ℍ³`: there is a covering by `ℍ³` whose
fibres are orbits of isometries, and which in the charts of the structure is near each point an
isometry. -/
def IsCompleteAtlas {X : Type*} [TopologicalSpace X] (A : Set (OpenPartialHomeomorph X H3)) : Prop :=
  ∃ q : H3 → X, IsHyperbolicCover q ∧ ∀ e ∈ A, ∀ y, q y ∈ e.source →
    ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ z in 𝓝 y, e (q z) = g z

end QOU.HyperbolicVolume.Angled
